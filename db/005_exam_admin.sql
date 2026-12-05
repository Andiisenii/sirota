-- =====================================================================
-- Sirota - 005_exam_admin.sql
-- Examet e certifikimit + mesazhet e kontaktit + paneli i organizatës.
--
-- DB     : PostgreSQL 15+ (Supabase) · skema public
-- Rendi  : pas 001_schema.sql dhe 002_rls.sql
--
-- Idempotent: TABELA ... if not exists + drop/create policy.
--
-- RREGULLAT:
--   * exam_questions        -> publike nëse kursi është i publikuar
--   * exam_attempts/answers -> shkruhet VETËM nga serveri (service key);
--                               përdoruesi i sheh vetëm rreshtat e vet
--   * contact_messages      -> insert publik (formular), lexim/vetëm admin
-- =====================================================================


-- =====================================================================
-- 1. TABELAT E EXAMIT
-- =====================================================================

-- 1.1 Pyetjet e examit (pool për kurs, të ndara nga kuizi i leksionit)
create table if not exists public.exam_questions (
  id          uuid primary key default gen_random_uuid(),
  course_id   uuid not null references public.courses(id) on delete cascade,
  type        text default 'single'
                check (type in ('single','multi','scenario','true_false')),
  points      int default 10,
  sort_order  int default 0,
  created_at  timestamptz default now()
);

comment on table public.exam_questions is
  'Pyetjet e examit te certifikimit (per kurs). is_correct nuk lejohet te lexohet nga klienti.';

-- 1.2 Përkthimet e pyetjeve
create table if not exists public.exam_question_translations (
  id          uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.exam_questions(id) on delete cascade,
  lang        text not null check (lang in ('sq','en','mk')),
  prompt      text not null,
  scenario_md text,
  explanation text,
  unique (question_id, lang)
);

-- 1.3 Opsionet
create table if not exists public.exam_options (
  id          uuid primary key default gen_random_uuid(),
  question_id uuid not null references public.exam_questions(id) on delete cascade,
  is_correct  bool default false,
  sort_order  int default 0
);

-- 1.4 Përkthimet e opsioneve
create table if not exists public.exam_option_translations (
  id        uuid primary key default gen_random_uuid(),
  option_id uuid not null references public.exam_options(id) on delete cascade,
  lang      text not null check (lang in ('sq','en','mk')),
  label     text not null,
  unique (option_id, lang)
);

-- 1.5 Përpjekjet e examit
create table if not exists public.exam_attempts (
  id              uuid primary key default gen_random_uuid(),
  user_id         uuid not null references auth.users(id) on delete cascade,
  course_id       uuid not null references public.courses(id) on delete cascade,
  status          text default 'in_progress'
                    check (status in ('in_progress','submitted','passed','failed','invalidated','approved','declined')),
  started_at      timestamptz default now(),
  expires_at      timestamptz not null,
  submitted_at    timestamptz,
  score           int,
  total_questions int,
  correct_answers int,
  passed          bool,
  time_limit_min  int default 60,
  violations      jsonb default '[]'::jsonb,
  reviewed_by     uuid references auth.users(id) on delete set null,
  reviewed_at     timestamptz,
  review_note     text,
  certificate_id  uuid references public.certificates(id) on delete set null,
  created_at      timestamptz default now()
);

comment on table public.exam_attempts is
  'Nje perpjekje exami. Shkruar nga serveri (service key): shkeljet, koha, vleresimi.';

create index if not exists exam_attempts_user_idx on public.exam_attempts (user_id, course_id);
create index if not exists exam_attempts_status_idx on public.exam_attempts (status);

-- 1.6 Përgjigjet (me shenja shkeljesh: copy/paste, ndërrim tabi)
create table if not exists public.exam_answers (
  id          uuid primary key default gen_random_uuid(),
  attempt_id  uuid not null references public.exam_attempts(id) on delete cascade,
  question_id uuid not null references public.exam_questions(id) on delete cascade,
  chosen      jsonb default '[]'::jsonb,
  is_correct  bool,
  answered_at timestamptz default now(),
  unique (attempt_id, question_id)
);

create index if not exists exam_answers_attempt_idx on public.exam_answers (attempt_id);


-- =====================================================================
-- 2. TABELAT E ADMINIT / KONTAKTIT
-- =====================================================================

-- 2.1 Mesazhet nga formulari i kontaktit
create table if not exists public.contact_messages (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  surname     text,
  email       text not null,
  category    text not null default 'other'
                check (category in ('sign_in','sign_up','certificate','course','organization','billing','bug','other')),
  subject     text,
  message     text not null,
  status      text default 'new' check (status in ('new','in_progress','resolved','spam')),
  admin_reply text,
  replied_at  timestamptz,
  created_at  timestamptz default now()
);

comment on table public.contact_messages is
  'Mesazhet nga faqja Kontakt. Admini i sheh, pergjigjet dhe i mbyll.';

create index if not exists contact_messages_status_idx on public.contact_messages (status, created_at desc);

-- 2.2 Veprimet e adminit (audit i lehtë, ndërsa audit_events është hash-chain)
create table if not exists public.admin_actions (
  id          uuid primary key default gen_random_uuid(),
  actor_id    uuid references auth.users(id) on delete set null,
  action      text not null,
  entity      text not null,
  entity_id   uuid,
  meta        jsonb default '{}'::jsonb,
  created_at  timestamptz default now()
);

create index if not exists admin_actions_created_idx on public.admin_actions (created_at desc);


-- =====================================================================
-- 3. FUNKSIONET NDIHMES
-- =====================================================================

-- 3.1 A është kursi i publikuar? (për leximin e pyetjeve të examit)
create or replace function public.course_exam_visible(course_id uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1 from public.courses c
     where c.id = course_id and c.is_published
  );
$$;

comment on function public.course_exam_visible(uuid) is
  'Kursi eshte i publikuar (lexim publik i pyetjeve te examit).';

-- 3.2 A ka përdoruesi një përpjekje aktive? (serveri kontrollon para se të fillojë)
create or replace function public.has_active_exam(target_user uuid, target_course uuid)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1 from public.exam_attempts a
     where a.user_id = target_user
       and a.course_id = target_course
       and a.status = 'in_progress'
       and a.expires_at > now()
  );
$$;

-- 3.3 Koha e lejuar (minuta) sipas nivelit të kursit
create or replace function public.exam_time_limit(course_id uuid)
returns int
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select case
           when c.level = 'advanced' then 180
           when c.level = 'intermediate' then 120
           else 60
         end
    from public.courses c
   where c.id = course_id;
$$;

comment on function public.exam_time_limit(uuid) is
  'Koha e lejuar e examit ne minuta: 60 (fillestar) / 120 (mesatar) / 180 (i avancuar).';


-- =====================================================================
-- 4. RLS
-- =====================================================================

alter table public.exam_questions enable row level security;
alter table public.exam_question_translations enable row level security;
alter table public.exam_options enable row level security;
alter table public.exam_option_translations enable row level security;
alter table public.exam_attempts enable row level security;
alter table public.exam_answers enable row level security;
alter table public.contact_messages enable row level security;
alter table public.admin_actions enable row level security;

-- 4.1 Pyetjet e examit: lexim publik nëse kursi është i publikuar
drop policy if exists exam_questions_select on public.exam_questions;
create policy exam_questions_select on public.exam_questions
  for select to anon, authenticated
  using (public.course_exam_visible(course_id) or public.is_platform_admin());

drop policy if exists exam_questions_write on public.exam_questions;
create policy exam_questions_write on public.exam_questions
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 4.2 Përkthimet e pyetjeve
drop policy if exists exam_question_translations_select on public.exam_question_translations;
create policy exam_question_translations_select on public.exam_question_translations
  for select to anon, authenticated
  using (
    exists (select 1 from public.exam_questions q where q.id = question_id and public.course_exam_visible(q.course_id))
    or public.is_platform_admin()
  );

drop policy if exists exam_question_translations_write on public.exam_question_translations;
create policy exam_question_translations_write on public.exam_question_translations
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 4.3 Opsionet (is_correct: vetëm serveri me service key e lexon)
drop policy if exists exam_options_select on public.exam_options;
create policy exam_options_select on public.exam_options
  for select to anon, authenticated
  using (
    exists (select 1 from public.exam_questions q where q.id = question_id and public.course_exam_visible(q.course_id))
    or public.is_platform_admin()
  );

drop policy if exists exam_options_write on public.exam_options;
create policy exam_options_write on public.exam_options
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 4.4 Përkthimet e opsioneve
drop policy if exists exam_option_translations_select on public.exam_option_translations;
create policy exam_option_translations_select on public.exam_option_translations
  for select to anon, authenticated
  using (
    exists (
      select 1 from public.exam_options o
      join public.exam_questions q on q.id = o.question_id
      where o.id = option_id and public.course_exam_visible(q.course_id)
    )
    or public.is_platform_admin()
  );

drop policy if exists exam_option_translations_write on public.exam_option_translations;
create policy exam_option_translations_write on public.exam_option_translations
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 4.5 Përpjekjet: përdoruesi sheh vetëm të vetin, admini të gjitha
drop policy if exists exam_attempts_select on public.exam_attempts;
create policy exam_attempts_select on public.exam_attempts
  for select to authenticated
  using (user_id = auth.uid() or public.is_platform_admin());

-- Nuk ka politikë insert/update për përdoruesin: shkruar vetëm serveri (service key).
drop policy if exists exam_attempts_write on public.exam_attempts;
create policy exam_attempts_write on public.exam_attempts
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 4.6 Përgjigjet
drop policy if exists exam_answers_select on public.exam_answers;
create policy exam_answers_select on public.exam_answers
  for select to authenticated
  using (
    exists (select 1 from public.exam_attempts a where a.id = attempt_id and (a.user_id = auth.uid() or public.is_platform_admin()))
  );

drop policy if exists exam_answers_write on public.exam_answers;
create policy exam_answers_write on public.exam_answers
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 4.7 Mesazhet e kontaktit: publik mund të dërgojë, vetëm admini i sheh
drop policy if exists contact_messages_insert on public.contact_messages;
create policy contact_messages_insert on public.contact_messages
  for insert to anon, authenticated
  with check (length(trim(message)) between 5 and 5000);

drop policy if exists contact_messages_select on public.contact_messages;
create policy contact_messages_select on public.contact_messages
  for select to authenticated
  using (public.is_platform_admin());

drop policy if exists contact_messages_update on public.contact_messages;
create policy contact_messages_update on public.contact_messages
  for update to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());

-- 4.8 Veprimet e adminit
drop policy if exists admin_actions_select on public.admin_actions;
create policy admin_actions_select on public.admin_actions
  for select to authenticated
  using (public.is_platform_admin());

drop policy if exists admin_actions_write on public.admin_actions;
create policy admin_actions_write on public.admin_actions
  for all to authenticated
  using (public.is_platform_admin())
  with check (public.is_platform_admin());


-- =====================================================================
-- 5. TRIGGER: audit i veprimeve te adminit + mbrojtje e audit_events
-- =====================================================================

create or replace function public.log_admin_action()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  insert into public.admin_actions (actor_id, action, entity, entity_id, meta)
  values (
    auth.uid(),
    tg_op,
    tg_table_name,
    coalesce(new.id, old.id),
    coalesce(to_jsonb(new) - 'answers' - 'violations', to_jsonb(old))
  );
  return coalesce(new, old);
end;
$$;

drop trigger if exists trg_certificates_admin_log on public.certificates;
create trigger trg_certificates_admin_log
  after insert or update or delete on public.certificates
  for each row execute function public.log_admin_action();

drop trigger if exists trg_exam_attempts_admin_log on public.exam_attempts;
create trigger trg_exam_attempts_admin_log
  after insert or update or delete on public.exam_attempts
  for each row execute function public.log_admin_action();

drop trigger if exists trg_contact_messages_admin_log on public.contact_messages;
create trigger trg_contact_messages_admin_log
  after insert or update or delete on public.contact_messages
  for each row execute function public.log_admin_action();
