-- =====================================================================
-- Sirota — 002_rls.sql
-- Row Level Security: RLS i DETYRUESHËM (në nivel DB, jo vetëm në kod).
--
-- DB     : PostgreSQL 15+ (Supabase)
-- Skema : public
-- Rendi  : ekzekutohet pas 001_schema.sql
--
-- Idempotent: DROP POLICY IF EXISTS + CREATE POLICY, CREATE OR REPLACE FUNCTION.
--
-- ZBATIMI I RREGULLAVE (përmbledhje):
--   * anon          -> lexim publik i përmbajtjes së publikuar
--   * authenticated-> pronari i rreshtit, org_admin i asaj orgje, platform_admin
--   * service_role  -> BYPASSRLS (i gjithë hyrja e ndërprerë)
--
-- RREGULL I RINDE: politikat janë permissive dhe bashkohen me OR,
--   ndaj çdo rol duhet të ketë politikën e vet që e lejon veprimin.
--   P.sh. një 'for all' + një 'for select' = lejohet nëse TË DYJA janë të vërteta
--   (OR) — prandaj rregulli i leximit duhet të jetë më i ngushtë se ai i shkrimit.
--
-- PËR T'Ë ARRITUR FUNKSIONET E NDALIMIT: kryeshtar duhet të jenë pronarë
--   (postgres), që ka BYPASSRLS dhe i shpërfilon RLS-et brenda tyre.
--   Bëhet automatikisht kur skripti ekzekutohet nga SQL Editor i Supabase.
-- =====================================================================


-- =====================================================================
-- 1. FUNKSIONET NDIHMËS (SECURITY DEFINER + search_path i sigurt)
--    Këto funksione i lexojnë profilet pa u ndikuar nga RLS,
--    prandaj nuk ka rekursion mes politikave.
-- =====================================================================

-- 1.1 Roli i përdoruesit aktual
--     Vërejtje: 'role' (GUC) nuk ndryshohet nga SECURITY DEFINER, ndaj këtu
--     shihet roli i sesionit: service_role / postgres / anon.
--     Për përdoruesit e autentikuar, roli i aplikacionit lexohet nga profili.
create or replace function public.current_role()
returns text
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select case
           when current_setting('role', true) in ('service_role','postgres','supabase_admin')
             then 'platform_admin'
           when current_setting('role', true) = 'anon'
             then 'anon'
           else coalesce(
                  (select p.role from public.profiles p where p.id = auth.uid()),
                  'anon'
                )
         end;
$$;

comment on function public.current_role() is
  'Roli i përdoruesit aktual: learner | org_admin | platform_admin | anon.';

-- 1.2 A është përdoruesi aktual platform_admin?
create or replace function public.is_platform_admin()
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select public.current_role() = 'platform_admin';
$$;

comment on function public.is_platform_admin() is
  'true nëse përdoruesi aktual është platform_admin.';

-- 1.3 A është përdoruesi aktual org_admin?
create or replace function public.is_org_admin()
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select public.current_role() = 'org_admin';
$$;

-- 1.4 Organizata e përdoruesit aktual (NULL nëse s'e ka)
create or replace function public.current_org_id()
returns uuid
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select (select p.organization_id from public.profiles p where p.id = auth.uid());
$$;

comment on function public.current_org_id() is
  'organization_id e profilit të përdoruesit aktual (NULL nëse nuk i ka).';

-- 1.5 A i takon përdoruesi i dhënë të njëjtit organizate me përdoruesin aktual?
create or replace function public.same_org(target_user_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select public.is_org_admin()
     and public.current_org_id() is not null
     and exists (
           select 1
             from public.profiles p
            where p.id = target_user_id
              and p.organization_id is not null
              and p.organization_id = public.current_org_id()
         );
$$;

comment on function public.same_org(uuid) is
  'true nëse org_admin-i aktual dhe përdoruesi i dhënë janë në të njëjtin organizim.';

-- 1.6 A është përdoruesi aktual admin i organizatës së dhënë?
create or replace function public.org_admin_of(target_org_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select target_org_id is not null
     and public.is_org_admin()
     and public.current_org_id() = target_org_id;
$$;

comment on function public.org_admin_of(uuid) is
  'true nëse përdoruesi aktual është org_admin i asaj organize.';

-- 1.7 A është publikueshme kursi?
create or replace function public.course_published(course_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1 from public.courses c
     where c.id = course_id
       and c.is_published
  );
$$;

-- 1.8 A është publikueshëm moduli?
create or replace function public.module_visible(module_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1
      from public.modules m
      join public.courses c on c.id = m.course_id
     where m.id = module_id
       and c.is_published
  );
$$;

-- 1.9 A është publikueshëm leksioni (kursi i publikuar + content_status=published)?
create or replace function public.lesson_visible(lesson_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1
      from public.lessons l
      join public.modules m on m.id = l.module_id
      join public.courses c on c.id = m.course_id
     where l.id = lesson_id
       and l.content_status = 'published'
       and c.is_published
  );
$$;

-- 1.10 A është e dukshme pyetja (leksioni i saj është publik)?
create or replace function public.question_visible(question_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1
      from public.quiz_questions q
      join public.lessons l on l.id = q.lesson_id
     where q.id = question_id
       and l.content_status = 'published'
       and exists (
             select 1
               from public.modules m
               join public.courses c on c.id = m.course_id
              where m.id = l.module_id
                and c.is_published
           )
  );
$$;

-- 1.11 A është e dukshme opsioni (pyetja e saj është publik)?
create or replace function public.option_visible(option_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1
      from public.quiz_options o
      join public.quiz_questions q on q.id = o.question_id
     where o.id = option_id
       and public.question_visible(q.id)
  );
$$;

-- 1.12 Organizata e një kuponi (për politikat e voucher_redemptions)
create or replace function public.voucher_org(voucher_id uuid)
returns uuid
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select (select v.organization_id from public.vouchers v where v.id = voucher_id);
$$;

-- 1.13 A mund të krijohet tani profili i një përdoruesi të ri?
--     Përdoret nga politika e regjistrimit (anon): lejohet VETËM nëse
--     - përdoruesi ekziston realisht në auth.users me të njëjtin email dhe
--     - nuk ka ende profil (asnjë rresht për id-në e tij).
--     Kjo mbulon regjistrimin nga serveri (anon key pa sesion) pa i lënë
--     askujt tjetër të shkruajë në tabelën e profileve.
create or replace function public.can_create_learner_profile(target_id uuid, target_email text)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1
      from auth.users u
     where u.id = target_id
       and lower(u.email) = lower(coalesce(target_email, ''))
       and not exists (select 1 from public.profiles p where p.id = u.id)
  );
$$;

comment on function public.can_create_learner_profile(uuid, text) is
  'true vetëm për përdorues të ri të auth.users që nuk ka ende profil.';


-- =====================================================================
-- 2. AKTIVIZIMI I RLS NË TË GJITHA TABELAT
--    (RLS pa asnjë politikë = asnjë qasje për rolet e zakonshme)
-- =====================================================================
alter table public.organizations           enable row level security;
alter table public.profiles               enable row level security;
alter table public.courses                enable row level security;
alter table public.course_translations    enable row level security;
alter table public.modules                enable row level security;
alter table public.module_translations    enable row level security;
alter table public.lessons                enable row level security;
alter table public.lesson_translations    enable row level security;
alter table public.quiz_questions         enable row level security;
alter table public.quiz_question_translations enable row level security;
alter table public.quiz_options           enable row level security;
alter table public.quiz_option_translations enable row level security;
alter table public.enrollments            enable row level security;
alter table public.lesson_progress        enable row level security;
alter table public.quiz_attempts          enable row level security;
alter table public.certificates           enable row level security;
alter table public.orders                 enable row level security;
alter table public.vouchers               enable row level security;
alter table public.voucher_redemptions    enable row level security;
alter table public.audit_events           enable row level security;

-- Përse NUK përdoret FORCE ROW LEVEL SECURITY:
--   FORCE e bën pronarin e tabelës (postgres) të nënshtrohet edhe RLS-et,
--   prandaj triggerët SECURITY DEFINER (sync_org_seats, voucher_guard) do të
--   bllokohen në UPDATE. Këto funksione duhet të shpërfilin RLS-in, prandaj
--   mbeten me ENABLE RLS vetëm.
--   Nëse kërkohet edhe kjo mbrojtje, aktivizohet VETËM pasi të konfirmohet
--   se 'postgres' ka BYPASSRLS:
--     select rolname, rolbypassrls, rolsuper from pg_roles
--      where rolname in ('postgres','service_role','supabase_admin');


-- =====================================================================
-- 3. POLITIKAT — PROFILES
--    Përdoruesi: vetëm rreshti i vet.
--    org_admin: përdoruesit e të njëjtit organization_id.
--    platform_admin: të gjitha.
-- =====================================================================
drop policy if exists profiles_select on public.profiles;
create policy profiles_select on public.profiles
  for select to authenticated
  using (
    id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(id)
  );

drop policy if exists profiles_insert on public.profiles;
create policy profiles_insert on public.profiles
  for insert to authenticated
  with check (
    public.is_platform_admin()
    or (id = auth.uid() and role = 'learner')
  );

-- Regjistrimi nga serveri me anon key (pa sesion): lejohet vetëm profili i
-- përdoruesit që sapo u krijua në auth.users dhe që nuk ka ende profil.
drop policy if exists profiles_insert_signup on public.profiles;
create policy profiles_insert_signup on public.profiles
  for insert to anon
  with check (
    role = 'learner'
    and public.can_create_learner_profile(id, email)
  );

drop policy if exists profiles_update on public.profiles;
create policy profiles_update on public.profiles
  for update to authenticated
  using (
    id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(id)
  )
  with check (
    id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(id)
  );

drop policy if exists profiles_delete on public.profiles;
create policy profiles_delete on public.profiles
  for delete to authenticated
  using (
    id = auth.uid()
    or public.is_platform_admin()
  );


-- =====================================================================
-- 4. POLITIKAT — ORGANIZATIONS
--    Lexim: i gjithë publiku (katalogu + organizatat sponsorizuese).
--    Shkrim: vetëm org_admin i asaj orgje ose platform_admin.
-- =====================================================================
drop policy if exists organizations_select on public.organizations;
create policy organizations_select on public.organizations
  for select to anon, authenticated
  using (true);

drop policy if exists organizations_write on public.organizations;
create policy organizations_write on public.organizations
  for all to authenticated
  using (
    public.is_platform_admin()
    or (public.is_org_admin() and id = public.current_org_id())
  )
  with check (
    public.is_platform_admin()
    or (public.is_org_admin() and id = public.current_org_id())
  );


-- =====================================================================
-- 5. POLITIKAT — PËRMBAJTJA E KURSEVE (publike, shkrim vetëm admin)
--    courses, course_translations, modules, module_translations,
--    lessons, lesson_translations, quiz_questions,
--    quiz_question_translations, quiz_options, quiz_option_translations
-- =====================================================================

-- 5.1 Kurse
drop policy if exists courses_select on public.courses;
create policy courses_select on public.courses
  for select to anon, authenticated
  using (is_published or public.is_platform_admin());

drop policy if exists courses_write on public.courses;
create policy courses_write on public.courses
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.2 Përkthimet e kursit
drop policy if exists course_translations_select on public.course_translations;
create policy course_translations_select on public.course_translations
  for select to anon, authenticated
  using (
    public.course_published(course_id)
    or public.is_platform_admin()
  );

drop policy if exists course_translations_write on public.course_translations;
create policy course_translations_write on public.course_translations
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.3 Modulet
drop policy if exists modules_select on public.modules;
create policy modules_select on public.modules
  for select to anon, authenticated
  using (
    public.course_published(course_id)
    or public.is_platform_admin()
  );

drop policy if exists modules_write on public.modules;
create policy modules_write on public.modules
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.4 Përkthimet e modulit
drop policy if exists module_translations_select on public.module_translations;
create policy module_translations_select on public.module_translations
  for select to anon, authenticated
  using (
    public.module_visible(module_id)
    or public.is_platform_admin()
  );

drop policy if exists module_translations_write on public.module_translations;
create policy module_translations_write on public.module_translations
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.5 Leksionet
drop policy if exists lessons_select on public.lessons;
create policy lessons_select on public.lessons
  for select to anon, authenticated
  using (
    public.lesson_visible(id)
    or public.is_platform_admin()
  );

drop policy if exists lessons_write on public.lessons;
create policy lessons_write on public.lessons
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.6 Përkthimet e leksionit
drop policy if exists lesson_translations_select on public.lesson_translations;
create policy lesson_translations_select on public.lesson_translations
  for select to anon, authenticated
  using (
    public.lesson_visible(lesson_id)
    or public.is_platform_admin()
  );

drop policy if exists lesson_translations_write on public.lesson_translations;
create policy lesson_translations_write on public.lesson_translations
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.7 Pyetjet e kuizit
drop policy if exists quiz_questions_select on public.quiz_questions;
create policy quiz_questions_select on public.quiz_questions
  for select to anon, authenticated
  using (
    public.lesson_visible(lesson_id)
    or public.is_platform_admin()
  );

drop policy if exists quiz_questions_write on public.quiz_questions;
create policy quiz_questions_write on public.quiz_questions
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.8 Përkthimet e pyetjeve
drop policy if exists quiz_question_translations_select on public.quiz_question_translations;
create policy quiz_question_translations_select on public.quiz_question_translations
  for select to anon, authenticated
  using (
    public.question_visible(question_id)
    or public.is_platform_admin()
  );

drop policy if exists quiz_question_translations_write on public.quiz_question_translations;
create policy quiz_question_translations_write on public.quiz_question_translations
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.9 Opsionet e përgjigjes
drop policy if exists quiz_options_select on public.quiz_options;
create policy quiz_options_select on public.quiz_options
  for select to anon, authenticated
  using (
    public.question_visible(question_id)
    or public.is_platform_admin()
  );

drop policy if exists quiz_options_write on public.quiz_options;
create policy quiz_options_write on public.quiz_options
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 5.10 Përkthimet e opsioneve
drop policy if exists quiz_option_translations_select on public.quiz_option_translations;
create policy quiz_option_translations_select on public.quiz_option_translations
  for select to anon, authenticated
  using (
    public.option_visible(option_id)
    or public.is_platform_admin()
  );

drop policy if exists quiz_option_translations_write on public.quiz_option_translations;
create policy quiz_option_translations_write on public.quiz_option_translations
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());


-- =====================================================================
-- 6. POLITIKAT — TË DHËNAT E PËRDORUESIT
--    enrollments, lesson_progress, quiz_attempts, certificates
--    Pronari i rreshtit (auth.uid() = user_id) + org_admin i asaj orgje
--    + platform_admin.
-- =====================================================================

-- 6.1 Regjistrimet në kurs
drop policy if exists enrollments_select on public.enrollments;
create policy enrollments_select on public.enrollments
  for select to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.org_admin_of(organization_id)
    or public.org_admin_of(sponsor_org_id)
  );

-- Vetëm regjistrim falas mund të bëhet vetë; 'sponsor'/'purchase' nga adminët.
-- Përdoruesi nuk mund të regjistrohet në një organizatë që s'është e tijë
-- (kështu nuk konsumohen vende seansi të sponsorit).
drop policy if exists enrollments_insert on public.enrollments;
create policy enrollments_insert on public.enrollments
  for insert to authenticated
  with check (
    public.is_platform_admin()
    or public.org_admin_of(sponsor_org_id)
    or (
      user_id = auth.uid()
      and source = 'free'
      and sponsor_org_id is null
      and (organization_id is null or organization_id = public.current_org_id())
    )
  );

-- Regjistrimi nuk ndryshohet nga pronari (shtrirja e afatit = punë e serverit)
drop policy if exists enrollments_update on public.enrollments;
create policy enrollments_update on public.enrollments
  for update to authenticated
  using (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
    or public.org_admin_of(sponsor_org_id)
  )
  with check (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
    or public.org_admin_of(sponsor_org_id)
  );

drop policy if exists enrollments_delete on public.enrollments;
create policy enrollments_delete on public.enrollments
  for delete to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.org_admin_of(organization_id)
    or public.org_admin_of(sponsor_org_id)
  );

-- 6.2 Progresi i leksionit
drop policy if exists lesson_progress_select on public.lesson_progress;
create policy lesson_progress_select on public.lesson_progress
  for select to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(user_id)
  );

drop policy if exists lesson_progress_insert on public.lesson_progress;
create policy lesson_progress_insert on public.lesson_progress
  for insert to authenticated
  with check (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(user_id)
  );

drop policy if exists lesson_progress_update on public.lesson_progress;
create policy lesson_progress_update on public.lesson_progress
  for update to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(user_id)
  )
  with check (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(user_id)
  );

drop policy if exists lesson_progress_delete on public.lesson_progress;
create policy lesson_progress_delete on public.lesson_progress
  for delete to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(user_id)
  );

-- 6.3 Përpjekjet e kuizit
--     Përdoruesi krijon përpjekjen bosh; rezultatin e vendos serveri
--     (service key) — kështu nuk mund të "veten" vetë për të kaluar.
drop policy if exists quiz_attempts_select on public.quiz_attempts;
create policy quiz_attempts_select on public.quiz_attempts
  for select to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(user_id)
  );

drop policy if exists quiz_attempts_insert on public.quiz_attempts;
create policy quiz_attempts_insert on public.quiz_attempts
  for insert to authenticated
  with check (
    public.is_platform_admin()
    or (user_id = auth.uid() and passed = false and score is null)
  );

drop policy if exists quiz_attempts_update on public.quiz_attempts;
create policy quiz_attempts_update on public.quiz_attempts
  for update to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

drop policy if exists quiz_attempts_delete on public.quiz_attempts;
create policy quiz_attempts_delete on public.quiz_attempts
  for delete to authenticated
  using (public.is_platform_admin());

-- 6.4 Certifikatat
drop policy if exists certificates_select on public.certificates;
create policy certificates_select on public.certificates
  for select to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.same_org(user_id)
  );

-- Lëshimi i certifikatës bëhet nga serveri (service key) ose nga platform_admin
drop policy if exists certificates_insert on public.certificates;
create policy certificates_insert on public.certificates
  for insert to authenticated
  with check (public.is_platform_admin());

-- Revokimi: vetëm adminët (shih edhe triggerun append-only te audit)
drop policy if exists certificates_update on public.certificates;
create policy certificates_update on public.certificates
  for update to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

drop policy if exists certificates_delete on public.certificates;
create policy certificates_delete on public.certificates
  for delete to authenticated
  using (public.is_platform_admin());


-- =====================================================================
-- 7. POLITIKAT — BIZNESI
--    orders, vouchers, voucher_redemptions
--    org_admin i asaj orgje + platform_admin.
-- =====================================================================
drop policy if exists orders_select on public.orders;
create policy orders_select on public.orders
  for select to authenticated
  using (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
  );

drop policy if exists orders_write on public.orders;
create policy orders_write on public.orders
  for all to authenticated
  using (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
  )
  with check (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
  );

drop policy if exists vouchers_select on public.vouchers;
create policy vouchers_select on public.vouchers
  for select to authenticated
  using (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
  );

drop policy if exists vouchers_write on public.vouchers;
create policy vouchers_write on public.vouchers
  for all to authenticated
  using (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
  )
  with check (
    public.is_platform_admin()
    or public.org_admin_of(organization_id)
  );

drop policy if exists voucher_redemptions_select on public.voucher_redemptions;
create policy voucher_redemptions_select on public.voucher_redemptions
  for select to authenticated
  using (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.org_admin_of(public.voucher_org(voucher_id))
  );

-- Përdoruesi e kthen kuponin vetë; limiti kontrollohet nga triggeri
drop policy if exists voucher_redemptions_insert on public.voucher_redemptions;
create policy voucher_redemptions_insert on public.voucher_redemptions
  for insert to authenticated
  with check (
    user_id = auth.uid()
    or public.is_platform_admin()
    or public.org_admin_of(public.voucher_org(voucher_id))
  );

drop policy if exists voucher_redemptions_delete on public.voucher_redemptions;
create policy voucher_redemptions_delete on public.voucher_redemptions
  for delete to authenticated
  using (public.is_platform_admin());


-- =====================================================================
-- 8. POLITIKAT — AUDIT (vetëm INSERT, append-only)
-- =====================================================================
drop policy if exists audit_events_select on public.audit_events;
create policy audit_events_select on public.audit_events
  for select to authenticated
  using (public.is_platform_admin());

drop policy if exists audit_events_insert on public.audit_events;
create policy audit_events_insert on public.audit_events
  for insert to authenticated
  with check (public.is_platform_admin());

-- Nuk ka politikë UPDATE/DELETE -> të dyja janë të ndaluara për rolet e zakonshme.
-- Edhe service_role (BYPASSRLS) nuk mund ta bëjë, sepse privelegjet hiqen:
revoke update, delete on public.audit_events from anon, authenticated;
revoke update, delete on public.audit_events from service_role;

-- Trigger: edhe service_role nuk mund ta ndryshojë regjistrin (append-only).
create or replace function public.audit_events_append_only()
returns trigger
language plpgsql
security invoker
set search_path = public, pg_temp
as $$
begin
  -- Vetëm pronari i bazës (postgres) lejohet ta korrigjë një regjistër të gabuar;
  -- service_role NUK lejohet (edhe pse kalon RLS, nuk ka privilegj UPDATE/DELETE).
  if current_setting('role', true) in ('postgres','supabase_admin') then
    return coalesce(new, old);
  end if;

  raise exception 'audit_events është append-only: % ndalohet', tg_op
    using errcode = '42501';
end;
$$;

drop trigger if exists trg_audit_events_append_only on public.audit_events;
create trigger trg_audit_events_append_only
  before update or delete on public.audit_events
  for each row
  execute function public.audit_events_append_only();


-- =====================================================================
-- 9. MBROJTJE SHTESË (e detyrueshme, jo vetëm "politika")
-- =====================================================================

-- 9.1 Përgjigjet e sakta të kuizit NUK duhet të lexohen nga klientët.
--     Hiqet privilegji i tabelës, jepet vetëm kolonat e sigurta.
--     Kodi i aplikacionit e lexon përgjigjen me service key (server-side).
revoke select on public.quiz_options from anon, authenticated;
grant  select (id, question_id, sort_order) on public.quiz_options to anon, authenticated;

revoke select on public.quiz_questions from anon, authenticated;
grant  select (id, lesson_id, type, sort_order, points, case_image_url)
  on public.quiz_questions to anon, authenticated;

-- 9.2 Roli dhe organizata e profilit nuk mund të ndryshohen nga vetë përdoruesi.
--     Triggeri i poshtëm e zbaton këtë (roli -> vetëm platform_admin).
create or replace function public.profiles_guard()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_role  text := public.current_role();
  v_is_admin boolean := v_role in ('platform_admin','service_role','postgres','supabase_admin');
begin
  if v_is_admin then
    return new;
  end if;

  -- 9.2.a Roli: në INSERT vetëm 'learner'; në UPDATE vetëm platform_admin e ndryshon.
  if tg_op = 'INSERT' then
    if new.role is distinct from 'learner' then
      raise exception 'Përdoruesi nuk mund të krijojë vetë rolin %', new.role
        using errcode = '42501';
    end if;
  elsif new.role is distinct from old.role then
    raise exception 'Ndryshimi i rolit bëhet vetëm nga platform_admin'
      using errcode = '42501';
  end if;

  -- 9.2.b Organizata: anëtarësimi në një organizatë sponsor kërkon leje
  --       administratori (org_admin i asaj orgje ose platform_admin).
  if tg_op = 'INSERT' then
    if new.organization_id is not null
       and not exists (select 1 from public.organizations o
                        where o.id = new.organization_id and o.is_sponsor = false)
       and not public.org_admin_of(new.organization_id) then
      raise exception 'Anëtarësimi në organizatë sponsor kërkon leje administratori'
        using errcode = '42501';
    end if;
  elsif new.organization_id is distinct from old.organization_id then
    if not public.org_admin_of(new.organization_id) then
      raise exception 'Ndryshimi i organizatës kërkon leje administratori'
        using errcode = '42501';
    end if;
  end if;

  return new;
end;
$$;

drop trigger if exists trg_profiles_guard on public.profiles;
create trigger trg_profiles_guard
  before insert or update on public.profiles
  for each row
  execute function public.profiles_guard();


-- =====================================================================
-- 10. ZOTËRIMI I FUNKSIONEVE (BYPASSRLS)
--     Duhen të jenë pronarë nga 'postgres' që të shpërfilin RLS-et brenda tyre.
--     Në SQL Editor-in e Supabase kjo është automatikisht; blloku më poshtë
--     është vetëm siguri për rastet kur skripti ekzekutohet me rol tjetër.
-- =====================================================================
do $$
declare
  v_func text;
  v_list text[] := array[
    'public.current_role()',
    'public.is_platform_admin()',
    'public.is_org_admin()',
    'public.current_org_id()',
    'public.same_org(uuid)',
    'public.org_admin_of(uuid)',
    'public.course_published(uuid)',
    'public.module_visible(uuid)',
    'public.lesson_visible(uuid)',
    'public.question_visible(uuid)',
    'public.option_visible(uuid)',
    'public.voucher_org(uuid)'
  ];
begin
  foreach v_func in array v_list loop
    begin
      execute format('alter function %s owner to postgres', v_func);
    exception when others then
      raise notice 'Funksioni %s nuk u ndryshua pronari: %', v_func, sqlerrm;
    end;
  end loop;
end;
$$;


-- =====================================================================
-- 11. KONTROLL (opsional — ekzekutohet manualisht për verifikim)
-- =====================================================================
-- Të gjitha tabelat me RLS aktiv:
--   select tablename, rowsecurity from pg_tables
--    where schemaname = 'public' order by 1;
-- Politikat ekzistuese:
--   select tablename, policyname, cmd, roles, qual, with_check
--     from pg_policies where schemaname = 'public' order by tablename, policyname;
-- Funksionet:
--   select proname, prosecdef, proconfig from pg_proc
--    where pronamespace = 'public'::regnamespace and proname like '%admin%'
--       or proname like '%_org%';
