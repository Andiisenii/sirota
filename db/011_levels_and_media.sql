-- =============================================================================
-- Sirota — migrimi: nivele (basic/mesatar/avancuar) + media (ilustrim + video)
-- =============================================================================
-- 1) Niveli te modulet dhe leksionet (kurset ekzistuese + te femijet)
-- 2) Kolona 'illustration' te lessons (ruta e SVG-se)
-- 3) Tabela lesson_videos (video per leksion + gjuhë, me poster)
-- 4) RLS: lexim i lehtë për të gjithë, shkrim vetëm nga service key
-- =============================================================================

alter table public.modules
  add column if not exists level text not null default 'basics';

alter table public.lessons
  add column if not exists level text not null default 'basics';

alter table public.lessons
  add column if not exists illustration text;

comment on column public.lessons.level is 'basics | intermediate | advanced';
comment on column public.modules.level is 'basics | intermediate | advanced';
comment on column public.lessons.illustration is 'Ruta e ilustrimit (svg/png) brenda static/media/';

-- ---------------------------------------------------------------- video
create table if not exists public.lesson_videos (
  id uuid primary key default gen_random_uuid(),
  lesson_id uuid not null references public.lessons(id) on delete cascade,
  lang text not null default 'sq',
  url text not null,
  poster text,
  duration_s integer,
  title text,
  storyboard jsonb,
  created_at timestamptz not null default now(),
  unique (lesson_id, lang)
);

comment on table public.lesson_videos is 'Video (mp4) per leksion; storyboard jsonb = panelet me narracion.';

-- ---------------------------------------------------------------- RLS
alter table public.lesson_videos enable row level security;

drop policy if exists "lesson_videos read" on public.lesson_videos;
create policy "lesson_videos read" on public.lesson_videos
  for select using (true);

drop policy if exists "lesson_videos write" on public.lesson_videos;
create policy "lesson_videos write" on public.lesson_videos
  for all using (auth.role() = 'service_role') with check (auth.role() = 'service_role');
