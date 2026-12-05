-- =====================================================================
-- Sirota — 001_schema.sql
-- Skema e bazës së të dhënave: tabela, kufizime, indekse, triggerë.
--
-- DB     : PostgreSQL 15+ (Supabase)
-- Skema : public
-- Rendi  : ekzekutohet i pari — 001 -> 002 -> 003
--
-- Idempotent: mund të ekzekutohet më shumë se një herë pa gabime
-- (CREATE TABLE IF NOT EXISTS / CREATE INDEX IF NOT EXISTS /
--  CREATE OR REPLACE FUNCTION / DROP TRIGGER IF EXISTS).
-- Kujdes: nuk fshin asnjë tabelë ekzistuese — njësia e të dhënave nuk preket.
--
-- Extensions: përdor vetëm atë që ekziston në Supabase.
--   * gen_random_uuid() -> vjen nga pgcrypto (i instancuar nga default në Supabase)
--   * NUK përdoret uuid-ossp (nuk ekziston në Supabase)
-- =====================================================================


-- ---------------------------------------------------------------------
-- 0. Funksion ndihmës: mbush updated_at para çdo UPDATE
-- ---------------------------------------------------------------------
create or replace function public.update_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = public, pg_temp
as $$
begin
  new.updated_at := now();
  return new;
end;
$$;

comment on function public.update_updated_at() is
  'Trigger funksion: vendos updated_at = now() para çdo UPDATE.';


-- =====================================================================
-- 1. ORGANIZATAT
--    Një organizatë = klienti (platforma), sponsori i kursit ose dhomës.
-- =====================================================================
create table if not exists public.organizations (
  id            uuid primary key default gen_random_uuid(),
  name          text not null,
  slug          text unique not null,
  country       text,
  plan          text default 'free',
  seats_total   int default 0,
  seats_used    int default 0,
  invoice_email text,
  is_sponsor    bool default false,
  logo_url      text,
  created_at    timestamptz default now()
);

comment on table public.organizations is
  'Organizatat (klientë/sponsorë). seats_total = kapaciteti i licencës, seats_used = përdoruesit aktivë.';

create index if not exists idx_organizations_slug         on public.organizations (slug);
create index if not exists idx_organizations_is_sponsor   on public.organizations (is_sponsor);
create index if not exists idx_organizations_plan        on public.organizations (plan);
create index if not exists idx_organizations_created_at   on public.organizations (created_at);


-- =====================================================================
-- 2. PROFILAT E PËRDORUESVE
--    1 rresht për përdorues (lidhet me auth.users). Roli: learner /
--    org_admin (administrator i organizatës) / platform_admin.
-- =====================================================================
create table if not exists public.profiles (
  id                 uuid primary key references auth.users(id) on delete cascade,
  full_name          text,
  email              text,
  role               text default 'learner'
                       check (role in ('learner','org_admin','platform_admin')),
  organization_id    uuid references public.organizations(id) on delete set null,
  locale             text default 'sq',
  is_minor           bool default false,
  is_suspended       bool default false,
  suspended_reason   text,
  guardian_email     text,
  guardian_consent_at timestamptz,
  created_at         timestamptz default now()
);

comment on table public.profiles is
  'Profili i përdoruesit. Roli dhe organizata vendosen nga platform_admin / org_admin (RLS + trigger).';

create index if not exists idx_profiles_organization_id on public.profiles (organization_id);
create index if not exists idx_profiles_role           on public.profiles (role);
create index if not exists idx_profiles_email          on public.profiles (email);
create index if not exists idx_profiles_created_at     on public.profiles (created_at);


-- =====================================================================
-- 3. PËRMBAJTJA E KURSEVE
--    courses -> modules -> lessons (me përkthime në 3 gjuhë)
-- =====================================================================
create table if not exists public.courses (
  id                uuid primary key default gen_random_uuid(),
  slug              text unique not null,
  audience          text not null default 'employees'
                      check (audience in ('employees','parents','teachers','kids_6_10','kids_11_14')),
  level             text default 'basics'
                      check (level in ('basics','intermediate','advanced')),
  duration_min      int default 0,
  is_published      bool default false,
  sort_order        int default 0,
  cert_valid_months int default 12,
  created_at        timestamptz default now()
);

comment on table public.courses is
  'Kurset trajnuese. is_published=false e mban jashtë listimit publik.';

create table if not exists public.course_translations (
  id         uuid primary key default gen_random_uuid(),
  course_id  uuid not null references public.courses(id) on delete cascade,
  lang       text not null check (lang in ('sq','en','mk')),
  title      text not null,
  summary    text,
  description_md text,
  unique (course_id, lang)
);

comment on table public.course_translations is
  'Përkthimet e kursit (sq/en/mk) — një rresht për çdo gjuhë.';

create table if not exists public.modules (
  id         uuid primary key default gen_random_uuid(),
  course_id  uuid not null references public.courses(id) on delete cascade,
  sort_order int default 0,
  created_at timestamptz default now()
);

comment on table public.modules is
  'Modulet e kursit (5 module për kursin standard).';

create table if not exists public.module_translations (
  id        uuid primary key default gen_random_uuid(),
  module_id uuid not null references public.modules(id) on delete cascade,
  lang      text not null check (lang in ('sq','en','mk')),
  title     text not null,
  intro_md  text,
  unique (module_id, lang)
);

comment on table public.module_translations is
  'Përkthimet e modulit (sq/en/mk).';

create table if not exists public.lessons (
  id            uuid primary key default gen_random_uuid(),
  module_id     uuid not null references public.modules(id) on delete cascade,
  slug          text not null,
  sort_order    int default 0,
  duration_min  int default 5,
  passing_score int default 80,
  is_kids       bool default false,
  is_required   bool default true,
  content_status text default 'draft'
                  check (content_status in ('draft','review','published')),
  created_at    timestamptz default now(),
  unique (module_id, slug)
);

comment on table public.lessons is
  'Leksionet brenda modulit. content_status=draft/review nuk duhet të shfaqet publikisht.';

create table if not exists public.lesson_translations (
  id           uuid primary key default gen_random_uuid(),
  lesson_id    uuid not null references public.lessons(id) on delete cascade,
  lang         text not null check (lang in ('sq','en','mk')),
  title        text not null,
  body_md      text,
  objectives_md text,
  source_refs  text,
  reviewed_by  text,
  updated_at   timestamptz default now(),
  unique (lesson_id, lang)
);

comment on table public.lesson_translations is
  'Përkthimet e leksionit (sq/en/mk). updated_at mbahet automatikisht nga triggeri.';

-- Triggeri: çdo UPDATE vendos updated_at = now()
drop trigger if exists trg_lesson_translations_updated_at on public.lesson_translations;
create trigger trg_lesson_translations_updated_at
  before update on public.lesson_translations
  for each row
  execute function public.update_updated_at();


-- =====================================================================
-- 4. KUIZET
--    quiz_questions -> quiz_options (me përkthime)
--    Vërejtje: is_correct dhe explanation_key janë "përgjigjet" —
--    mbrohen me privilegje kolone (shih 002_rls.sql).
-- =====================================================================
create table if not exists public.quiz_questions (
  id             uuid primary key default gen_random_uuid(),
  lesson_id      uuid not null references public.lessons(id) on delete cascade,
  type           text default 'single'
                   check (type in ('single','multi','scenario','true_false')),
  sort_order     int default 0,
  points         int default 10,
  case_image_url text,
  explanation_key text,
  created_at     timestamptz default now()
);

comment on table public.quiz_questions is
  'Pyetjet e kuizit. explanation_key = përgjigjja e shkruar (e fshehur nga klientët).';

create table if not exists public.quiz_question_translations (
  id          uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.quiz_questions(id) on delete cascade,
  lang        text not null check (lang in ('sq','en','mk')),
  prompt      text not null,
  scenario_md text,
  explanation text,
  unique (question_id, lang)
);

comment on table public.quiz_question_translations is
  'Teksti i pyetjeve në tri gjuhë (sq/en/mk).';

create table if not exists public.quiz_options (
  id          uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.quiz_questions(id) on delete cascade,
  is_correct  bool default false,
  sort_order  int default 0
);

comment on table public.quiz_options is
  'Opsionet e përgjigjes. is_correct nuk lejohet të lexohet nga klientët.';

create table if not exists public.quiz_option_translations (
  id        uuid primary key default gen_random_uuid(),
  option_id uuid not null references public.quiz_options(id) on delete cascade,
  lang      text not null check (lang in ('sq','en','mk')),
  label     text not null,
  unique (option_id, lang)
);

comment on table public.quiz_option_translations is
  'Teksti i opsioneve në tri gjuhë (sq/en/mk).';


-- =====================================================================
-- 5. PJESËMARRJA, PROGRESI DHE KUIZI I PËRDORUESIT
-- =====================================================================
create table if not exists public.enrollments (
  id              uuid primary key default gen_random_uuid(),
  user_id         uuid not null references auth.users(id) on delete cascade,
  course_id       uuid not null references public.courses(id) on delete cascade,
  organization_id uuid references public.organizations(id) on delete set null,
  source          text default 'free'
                    check (source in ('free','sponsor','purchase')),
  sponsor_org_id  uuid references public.organizations(id) on delete set null,
  expires_at      timestamptz,
  created_at      timestamptz default now(),
  unique (user_id, course_id)
);

comment on table public.enrollments is
  'Regjistrimi i përdoruesit në kurs. source: free / sponsor / purchase.';

create table if not exists public.lesson_progress (
  user_id       uuid not null references auth.users(id) on delete cascade,
  lesson_id     uuid not null references public.lessons(id) on delete cascade,
  started_at    timestamptz default now(),
  completed_at  timestamptz,
  score         int,
  attempts      int default 0,
  last_position int default 0,
  primary key (user_id, lesson_id)
);

comment on table public.lesson_progress is
  'Progresi për leksion (pozicioni i fundit, përfundimi, rezultati).';

create table if not exists public.quiz_attempts (
  id         uuid primary key default gen_random_uuid(),
  user_id    uuid not null references auth.users(id) on delete cascade,
  lesson_id  uuid not null references public.lessons(id) on delete cascade,
  score      int,
  passed     bool default false,
  answers    jsonb default '{}'::jsonb,
  created_at timestamptz default now()
);

comment on table public.quiz_attempts is
  'Përpjekjet e kuizit. Rezultati vendoset nga serveri (service key), jo nga klienti.';


-- =====================================================================
-- 6. CERTIFIKATAT
--    code = kodi i printuar, verify_slug = slug për URL-në e verifikimit
-- =====================================================================
create table if not exists public.certificates (
  id              uuid primary key default gen_random_uuid(),
  code            text unique not null,
  verify_slug     text unique not null,
  user_id         uuid not null references auth.users(id) on delete cascade,
  course_id       uuid not null references public.courses(id) on delete restrict,
  organization_id uuid references public.organizations(id) on delete set null,
  sponsor_org_id  uuid references public.organizations(id) on delete set null,
  issued_at       timestamptz default now(),
  expires_at      timestamptz,
  status          text default 'valid'
                    check (status in ('valid','revoked','expired')),
  revoked_reason  text,
  pdf_path        text,
  score           int,
  hash            text
);

comment on table public.certificates is
  'Certifikatat e lëshuara. Verifikimi publik bëhet nga serveri (service key).';

-- profiles.id == auth.users.id, kështu PostgREST mund ta bëjë embed 'profiles(...)'
-- te certificates (pa këtë FK, PostgREST kthen PGRST200 dhe verifikimi bie te demo).
alter table public.certificates
  drop constraint if exists certificates_user_id_profiles_fkey;
alter table public.certificates
  add constraint certificates_user_id_profiles_fkey
  foreign key (user_id) references public.profiles(id) on delete cascade;


-- =====================================================================
-- 7. BIZNESI: POROSITË, KUPONAT, KUPOLET E FAMILJES
-- =====================================================================
create table if not exists public.orders (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid references public.organizations(id) on delete set null,
  product         text not null
                    check (product in ('certificates','audit_pack','seats')),
  quantity        int default 0,
  amount          numeric(12,2) default 0,
  currency        text default 'EUR',
  status          text default 'pending'
                    check (status in ('pending','paid','cancelled','refunded')),
  invoice_no      text,
  provider        text default 'manual',
  provider_ref    text,
  paid_at         timestamptz,
  created_at      timestamptz default now()
);

comment on table public.orders is
  'Porositë (certifikata, audit pack, vende seansi).';

create table if not exists public.vouchers (
  id              uuid primary key default gen_random_uuid(),
  code            text unique not null,
  organization_id uuid references public.organizations(id) on delete cascade,
  quantity        int default 1,
  used_count      int default 0,
  expires_at      timestamptz,
  created_by      uuid,
  created_at      timestamptz default now()
);

comment on table public.vouchers is
  'Kuponat e regjistrimit. created_by = uuid i përdoruesit krijues (pa FK, sipas specifikimit).';

create table if not exists public.voucher_redemptions (
  id          uuid primary key default gen_random_uuid(),
  voucher_id  uuid not null references public.vouchers(id) on delete cascade,
  user_id     uuid not null references auth.users(id) on delete cascade,
  redeemed_at timestamptz default now(),
  unique (voucher_id, user_id)
);

comment on table public.voucher_redemptions is
  'Kush e ka përdorur kuponin. Rreshti është vetëm-append (trigger për limitin).';


-- =====================================================================
-- 8. REGJISTRI I AUDITIT (append-only)
--    prev_hash + hash = zinxhir hashesh për falsifikim të vështirë
--    (hash-in llogaritet nga aplikacioni, jo nga triggeri).
-- =====================================================================
create table if not exists public.audit_events (
  id         uuid primary key default gen_random_uuid(),
  actor_id   uuid,
  action     text not null,
  entity     text,
  entity_id  uuid,
  meta       jsonb default '{}'::jsonb,
  prev_hash  text,
  hash       text,
  created_at timestamptz default now()
);

comment on table public.audit_events is
  'Regjistri i auditit — vetëm INSERT (pa UPDATE/DELETE).';


-- =====================================================================
-- 9. INDEKSET
--    (user_id, course_id, lesson_id, slug, code, verify_slug, created_at)
-- =====================================================================

-- Kursi / moduli / leksioni
create index if not exists idx_courses_slug             on public.courses (slug);
create index if not exists idx_courses_published        on public.courses (is_published, sort_order);
create index if not exists idx_courses_created_at       on public.courses (created_at);

create index if not exists idx_course_translations_course on public.course_translations (course_id);
create index if not exists idx_course_translations_lang   on public.course_translations (lang);

create index if not exists idx_modules_course            on public.modules (course_id, sort_order);
create index if not exists idx_modules_course_id         on public.modules (course_id);

create index if not exists idx_module_translations_module on public.module_translations (module_id);
create index if not exists idx_module_translations_lang   on public.module_translations (lang);

create index if not exists idx_lessons_module             on public.lessons (module_id, sort_order);
create index if not exists idx_lessons_module_id          on public.lessons (module_id);
create index if not exists idx_lessons_slug               on public.lessons (slug);
create index if not exists idx_lessons_status             on public.lessons (content_status);

create index if not exists idx_lesson_translations_lesson on public.lesson_translations (lesson_id);
create index if not exists idx_lesson_translations_lang   on public.lesson_translations (lang);

-- Kuizi
create index if not exists idx_quiz_questions_lesson      on public.quiz_questions (lesson_id, sort_order);
create index if not exists idx_quiz_questions_lesson_id   on public.quiz_questions (lesson_id);
create index if not exists idx_quiz_question_translations_question
  on public.quiz_question_translations (question_id);
create index if not exists idx_quiz_options_question       on public.quiz_options (question_id, sort_order);
create index if not exists idx_quiz_options_question_id    on public.quiz_options (question_id);
create index if not exists idx_quiz_option_translations_option
  on public.quiz_option_translations (option_id);

-- Regjistrimet dhe progresi
create index if not exists idx_enrollments_user           on public.enrollments (user_id);
create index if not exists idx_enrollments_course         on public.enrollments (course_id);
create index if not exists idx_enrollments_org            on public.enrollments (organization_id);
create index if not exists idx_enrollments_sponsor        on public.enrollments (sponsor_org_id);
create index if not exists idx_enrollments_created_at     on public.enrollments (created_at);

create index if not exists idx_lesson_progress_user       on public.lesson_progress (user_id);
create index if not exists idx_lesson_progress_lesson     on public.lesson_progress (lesson_id);
create index if not exists idx_lesson_progress_completed  on public.lesson_progress (completed_at);

create index if not exists idx_quiz_attempts_user         on public.quiz_attempts (user_id);
create index if not exists idx_quiz_attempts_lesson       on public.quiz_attempts (lesson_id);
create index if not exists idx_quiz_attempts_user_lesson  on public.quiz_attempts (user_id, lesson_id);
create index if not exists idx_quiz_attempts_created_at   on public.quiz_attempts (created_at);

-- Certifikatat
create index if not exists idx_certificates_user          on public.certificates (user_id);
create index if not exists idx_certificates_course        on public.certificates (course_id);
create index if not exists idx_certificates_org           on public.certificates (organization_id);
create index if not exists idx_certificates_sponsor       on public.certificates (sponsor_org_id);
create index if not exists idx_certificates_code          on public.certificates (code);
create index if not exists idx_certificates_verify_slug   on public.certificates (verify_slug);
create index if not exists idx_certificates_issued_at     on public.certificates (issued_at);

-- Biznesi
create index if not exists idx_orders_org                 on public.orders (organization_id);
create index if not exists idx_orders_status              on public.orders (status);
create index if not exists idx_orders_created_at          on public.orders (created_at);

create index if not exists idx_vouchers_code              on public.vouchers (code);
create index if not exists idx_vouchers_org               on public.vouchers (organization_id);
create index if not exists idx_vouchers_expires_at        on public.vouchers (expires_at);

create index if not exists idx_voucher_redemptions_voucher on public.voucher_redemptions (voucher_id);
create index if not exists idx_voucher_redemptions_user    on public.voucher_redemptions (user_id);
create index if not exists idx_voucher_redemptions_redeemed_at
  on public.voucher_redemptions (redeemed_at);

-- Audit + përdorues
create index if not exists idx_audit_events_created_at    on public.audit_events (created_at);
create index if not exists idx_audit_events_entity        on public.audit_events (entity, entity_id);
create index if not exists idx_audit_events_actor         on public.audit_events (actor_id);


-- =====================================================================
-- 10. TRIGGERË SHTESË (integriteti i biznesit)
-- =====================================================================

-- 10.1 seats_used mbahet në sinkron me numrin e regjistrimeve të organizatës.
create or replace function public.sync_org_seats()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_org uuid;
begin
  v_org := case when tg_op = 'DELETE' then old.organization_id else new.organization_id end;

  if v_org is not null then
    update public.organizations o
       set seats_used = (
             select count(*) from public.enrollments e where e.organization_id = o.id
           )
     where o.id = v_org;
  end if;

  -- nëse ndryshoi organizata, sinkronizo edhe të vjetren
  if tg_op = 'UPDATE' and old.organization_id is distinct from new.organization_id
     and old.organization_id is not null then
    update public.organizations o
       set seats_used = (
             select count(*) from public.enrollments e where e.organization_id = o.id
           )
     where o.id = old.organization_id;
  end if;

  return null;
end;
$$;

drop trigger if exists trg_enrollments_sync_seats on public.enrollments;
create trigger trg_enrollments_sync_seats
  after insert or update or delete on public.enrollments
  for each row
  execute function public.sync_org_seats();

-- 10.2 Kuponat: kredibiliteti i kodit kontrollohet në trigger (bllokim i garat),
--     dhe përdorimi rritet vetëm pasi të ketë kaluar kontrolli.
create or replace function public.voucher_guard()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_voucher public.vouchers%rowtype;
begin
  select * into v_voucher
    from public.vouchers
   where id = new.voucher_id
     for update;

  if not found then
    raise exception 'Kuponi nuk ekziston: %', new.voucher_id using errcode = '23503';
  end if;

  if v_voucher.expires_at is not null and v_voucher.expires_at <= now() then
    raise exception 'Kuponi % ka skaduar', v_voucher.code using errcode = '22023';
  end if;

  if v_voucher.used_count >= v_voucher.quantity then
    raise exception 'Kuponi % ka arritur limitin e përdorimeve', v_voucher.code using errcode = '22023';
  end if;

  update public.vouchers
     set used_count = used_count + 1
   where id = new.voucher_id;

  return new;
end;
$$;

drop trigger if exists trg_voucher_redemptions_guard on public.voucher_redemptions;
create trigger trg_voucher_redemptions_guard
  before insert on public.voucher_redemptions
  for each row
  execute function public.voucher_guard();
