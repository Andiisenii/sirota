-- =====================================================================
-- Sirota — kërkesat për rivendosje të fjalëkalimit (forgot password)
--
-- Si funksionon:
--   1. Përdoruesi kërkon "harruat fjalëkalimin" te /forgot-password.
--   2. Admini e sheh kërkesën te /admin/password-resets (me shenjë nëse
--      email-i është i regjistruar) dhe dërgon linkun.
--   3. Përdoruesi hap /reset-password?token=..., vendos fjalëkalimin e ri
--      dhe hyn me të — asgjë nuk humbet (progresi, certifikatat, roli).
-- =====================================================================

create table if not exists public.password_resets (
  id            uuid primary key default gen_random_uuid(),
  email         text not null,
  user_id       uuid references auth.users(id) on delete cascade,
  token         text unique,
  status        text default 'pending'
                  check (status in ('pending','sent','done','cancelled','expired')),
  requested_at  timestamptz default now(),
  sent_at       timestamptz,
  completed_at  timestamptz,
  expires_at    timestamptz,
  note          text,
  sent_by       uuid references auth.users(id) on delete set null
);

create index if not exists idx_password_resets_status on public.password_resets (status);
create index if not exists idx_password_resets_email on public.password_resets (email);

alter table public.password_resets enable row level security;

-- Përdoruesi sheh vetëm kërkesat e tij; admini sheh nga serveri (service key).
drop policy if exists "password_resets_read_own" on public.password_resets;
create policy "password_resets_read_own"
  on public.password_resets for select to authenticated
  using (user_id = auth.uid());
