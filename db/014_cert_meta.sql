-- 014: metadata e certifikatës (kohë trajnimi, lloj, nr. serial) + politika audit
-- 2026-12-07

alter table public.certificates add column if not exists duration_min int default 0;
alter table public.certificates add column if not exists certificate_type text default 'completion';
alter table public.certificates add column if not exists serial text;

comment on column public.certificates.duration_min is 'Koha e trajnimit (minuta) e kursit në momentin e lëshimit.';
comment on column public.certificates.certificate_type is 'completion | distinction (>=90%)';
comment on column public.certificates.serial is 'Numri serial i certifikatës (SR-{vite}-{kod}).';

-- Backfill: certifikatat ekzistuese marrin serial nga kodi + llojin sipas rezultatit
update public.certificates
set serial = 'SR-' || to_char(coalesce(issued_at, now()), 'YYYY') || '-' || replace(coalesce(code, ''), 'SIROTA-', '')
where serial is null and code is not null;

update public.certificates
set certificate_type = case when coalesce(score, 0) >= 90 then 'distinction' else 'completion' end
where certificate_type is null;

create unique index if not exists certificates_serial_unique
  on public.certificates (serial)
  where serial is not null;

-- Audit trail: vetëm shkrim nga serveri (service key), lexim vetëm për adminin
alter table public.audit_events enable row level security;

drop policy if exists "audit_events_select_admin" on public.audit_events;
create policy "audit_events_select_admin" on public.audit_events
  for select to authenticated
  using (exists (
    select 1 from public.profiles p
    where p.id = auth.uid() and p.role = 'platform_admin'
  ));

drop policy if exists "audit_events_insert_service" on public.audit_events;
create policy "audit_events_insert_service" on public.audit_events
  for insert to service_role
  with check (true);
