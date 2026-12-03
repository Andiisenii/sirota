-- =====================================================================
-- Sirota — 003_seed.sql
-- Të dhëna fillestare: 1 organizatë sponsorizuese + 1 kurs (cyber-hygiene)
-- me përkthimet e tij në sq / en / mk.
--
-- PËRMBAJTJA (modulet, leksionet, kuizet) është te 004_content_seed.sql,
-- i gjeneruar automatikisht nga services/demo_content.py — mos e shkruaj
-- me dorë, ekzekuto:  python tools/gen_content_seed.py
--
-- DB     : PostgreSQL 15+ (Supabase)
-- Skema : public
-- Rendi  : ekzekutohet pas 001_schema.sql dhe 002_rls.sql
--
-- Idempotent: on conflict ... do update / do nothing. Mund të ekzekutohet
-- më shumë se një herë pa krijuar rreshta të dyfishtë.
--
-- UUID-të e përdorura për modulet janë fikse (deterministe) që seed-i të
-- jetë i ripërsëritshëm edhe kur modulet nuk kanë kufizim UNIQUE natyror.
--
-- Përmbajtja e kursit mbetet 'draft' dhe kursi 'is_published = false':
-- asgjë nuk del publik para se administratori ta publikojë.
-- =====================================================================


-- ---------------------------------------------------------------------
-- 1. Organizata sponsorizuese
-- ---------------------------------------------------------------------
insert into public.organizations
  (name, slug, country, plan, seats_total, seats_used, invoice_email, is_sponsor, logo_url)
values
  ('MKD-CIRT', 'mkd-cirt', 'North Macedonia', 'sponsor', 100, 0, 'sirota@mkd-cirt.mk', true, null)
on conflict (slug) do update
  set name          = excluded.name,
      country       = excluded.country,
      plan          = excluded.plan,
      seats_total   = excluded.seats_total,
      is_sponsor    = excluded.is_sponsor,
      invoice_email = excluded.invoice_email;
-- seats_used nuk prekiet: mbahet nga triggri sync_org_seats.


-- ---------------------------------------------------------------------
-- 2. Kursi "Higjiena Kibernetike"
--    is_published = false (i pasur vetëm pasi të shqyrtohet përmbajtja).
-- ---------------------------------------------------------------------
insert into public.courses
  (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)
values
  ('0b000000-0000-4000-8000-000000000001', 'cyber-hygiene', 'employees', 'basics', 45, false, 1, 12)
on conflict (slug) do update
  set audience          = excluded.audience,
      level             = excluded.level,
      duration_min      = excluded.duration_min,
      sort_order        = excluded.sort_order,
      cert_valid_months = excluded.cert_valid_months;


-- ---------------------------------------------------------------------
-- 3. Përkthimet e kursit (sq / en / mk)
-- ---------------------------------------------------------------------
insert into public.course_translations (course_id, lang, title, summary)
select c.id, v.lang, v.title, v.summary
from (values
  ('sq', 'Higjiena Kibernetike',
      'Kursi bazë për të gjithë punonjësit: si të mbrohesh nga phishing-i, si të krijosh fjalëkalime të forta dhe si të raportosh një incident.'),
  ('en', 'Cyber Hygiene',
      'The basics for every employee: how to spot phishing, build strong passwords and report an incident.'),
  ('mk', 'Сајбер хигиена',
      'Основите за секој вработен: како да го препознаете фишингот, да создадете силни лозинки и да пријавите инцидент.')
) as v(lang, title, summary)
cross join (select id from public.courses where slug = 'cyber-hygiene') c
on conflict (course_id, lang) do update
  set title   = excluded.title,
      summary = excluded.summary;


-- ---------------------------------------------------------------------
-- 7. Kontroll i shpejtë (opsional)
-- ---------------------------------------------------------------------
-- select c.slug, count(distinct m.id) as module, count(distinct l.id) as leksione
--   from public.courses c
--   join public.modules m on m.course_id = c.id
--   join public.lessons l on l.module_id = m.id
--  where c.slug = 'cyber-hygiene'
--  group by c.slug;
--
-- Pas shqyrtimit të përmbajtjes, publikimi bëhet nga platform_admin:
--   update public.lessons set content_status = 'published'
--    where module_id in (select id from public.modules
--                         where course_id = (select id from public.courses where slug='cyber-hygiene'));
--   update public.courses set is_published = true where slug = 'cyber-hygiene';
