-- =====================================================================
-- Sirota — 003_seed.sql
-- Të dhëna fillestare: 1 organizatë sponsorizuese + 1 kurs me 5 module,
-- 17 leksione dhe përkthime në sq / en / mk.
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
with course as (
  insert into public.courses
    (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)
  values
    ('0b000000-0000-4000-8000-000000000001', 'cyber-hygiene', 'employees', 'basics', 45, false, 1, 12)
  on conflict (slug) do update
    set audience          = excluded.audience,
        level             = excluded.level,
        duration_min      = excluded.duration_min,
        sort_order        = excluded.sort_order,
        cert_valid_months = excluded.cert_valid_months
  returning id
)
insert into public.modules (id, course_id, sort_order)
select v.id, course.id, v.sort_order
from (values
  ('0c000000-0000-4000-8000-000000000001'::uuid, 1),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 2),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 3),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 4),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 5)
) as v(id, sort_order)
cross join course
on conflict (id) do update
  set course_id  = excluded.course_id,
      sort_order = excluded.sort_order;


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
-- 4. Përkthimet e moduleve (sq / en / mk)
-- ---------------------------------------------------------------------
insert into public.module_translations (module_id, lang, title)
select m.id, v.lang, v.title
from (values
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'sq', 'Fjalëkalimet dhe MFA'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'en', 'Passwords and MFA'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'mk', 'Лозинки и MFA'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'sq', 'Phishing dhe mashtrimet'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'en', 'Phishing and scams'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'mk', 'Фишинг и измами'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'sq', 'Pajisjet, update-t dhe backup'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'en', 'Devices, updates and backups'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'mk', 'Уреди, ажурирања и резервни копии'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'sq', 'WiFi, puna në distancë dhe rrjetet publike'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'en', 'Wi-Fi, remote work and public networks'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'mk', 'Wi-Fi, работа од далечина и јавни мрежи'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'sq', 'Mbrojtja e të dhënave dhe raportimi i incidenteve'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'en', 'Data protection and incident reporting'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'mk', 'Заштита на податоците и пријавување инциденти')
) as v(module_id, lang, title)
join public.modules m on m.id = v.module_id
on conflict (module_id, lang) do update
  set title = excluded.title;


-- ---------------------------------------------------------------------
-- 5. Leksionet (17 gjithsej: 4 + 3 + 4 + 3 + 3)
--    content_status = 'draft' — do të dalin publikisht vetëm pasi të
--    shqyrtohen dhe të publikohen nga platform_admin.
-- ---------------------------------------------------------------------
insert into public.lessons
  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status)
select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, v.passing_score, false, true, 'draft'
from (values
  -- Moduli 1 — Fjalëkalimet dhe MFA
  ('0d000001-0000-4000-8000-000000000001'::uuid, '0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-forte',     1,  5, 80),
  ('0d000001-0000-4000-8000-000000000002'::uuid, '0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalime-unike',     2,  5, 80),
  ('0d000001-0000-4000-8000-000000000003'::uuid, '0c000000-0000-4000-8000-000000000001'::uuid, 'mfa-dy-faktor',         3,  6, 80),
  ('0d000001-0000-4000-8000-000000000004'::uuid, '0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-i-vidur',   4,  5, 80),
  -- Moduli 2 — Phishing dhe mashtrimet
  ('0d000002-0000-4000-8000-000000000001'::uuid, '0c000000-0000-4000-8000-000000000002'::uuid, 'email-phishing',        1,  6, 80),
  ('0d000002-0000-4000-8000-000000000002'::uuid, '0c000000-0000-4000-8000-000000000002'::uuid, 'mashtrimet-telefonike', 2,  5, 80),
  ('0d000002-0000-4000-8000-000000000003'::uuid, '0c000000-0000-4000-8000-000000000002'::uuid, 'urgjence-e-rreme',      3,  5, 80),
  -- Moduli 3 — Pajisjet, update-t dhe backup
  ('0d000003-0000-4000-8000-000000000001'::uuid, '0c000000-0000-4000-8000-000000000003'::uuid, 'pajisjet-personale',    1,  6, 80),
  ('0d000003-0000-4000-8000-000000000002'::uuid, '0c000000-0000-4000-8000-000000000003'::uuid, 'perditesimet',          2,  5, 80),
  ('0d000003-0000-4000-8000-000000000003'::uuid, '0c000000-0000-4000-8000-000000000003'::uuid, 'backup-et',             3,  8, 80),
  ('0d000003-0000-4000-8000-000000000004'::uuid, '0c000000-0000-4000-8000-000000000003'::uuid, 'kriptimi',              4,  6, 80),
  -- Moduli 4 — WiFi, puna në distancë dhe rrjetet publike
  ('0d000004-0000-4000-8000-000000000001'::uuid, '0c000000-0000-4000-8000-000000000004'::uuid, 'wi-fi-i-sigurt',        1,  5, 80),
  ('0d000004-0000-4000-8000-000000000002'::uuid, '0c000000-0000-4000-8000-000000000004'::uuid, 'vpn-dhe-distanca',      2,  6, 80),
  ('0d000004-0000-4000-8000-000000000003'::uuid, '0c000000-0000-4000-8000-000000000004'::uuid, 'rrjetet-publike',       3,  5, 80),
  -- Moduli 5 — Mbrojtja e të dhënave dhe raportimi i incidenteve
  ('0d000005-0000-4000-8000-000000000001'::uuid, '0c000000-0000-4000-8000-000000000005'::uuid, 'te-dhenat-personale',   1,  6, 80),
  ('0d000005-0000-4000-8000-000000000002'::uuid, '0c000000-0000-4000-8000-000000000005'::uuid, 'ndarja-e-informacionit',2,  5, 80),
  ('0d000005-0000-4000-8000-000000000003'::uuid, '0c000000-0000-4000-8000-000000000005'::uuid, 'raportimi-i-incidenteve',3, 5, 80)
) as v(id, module_id, slug, sort_order, duration_min, passing_score)
on conflict (module_id, slug) do update
  set sort_order    = excluded.sort_order,
      duration_min  = excluded.duration_min,
      passing_score = excluded.passing_score;


-- ---------------------------------------------------------------------
-- 6. Përkthimet e leksioneve (sq / en / mk) — titull + 1 paragraf shpjegues
-- ---------------------------------------------------------------------
insert into public.lesson_translations (lesson_id, lang, title, body_md)
select l.id, v.lang, v.title, v.body_md
from (values
  -- M1L1 — fjalekalimi-forte
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-forte', 'sq', 'Çfarë është fjalëkalimi i fortë?',
      'Fjalëkalimi i fortë është i gjatë, i papërsëritshëm dhe nuk përdoret në asnjë vend tjetër.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-forte', 'en', 'What makes a strong password?',
      'A strong password is long, unique, and never reused anywhere else.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-forte', 'mk', 'Што прави лозинката да е силна?',
      'Силната лозинка е долга, единствена и никогаш не се користи повторно.'),
  -- M1L2 — fjalekalime-unike
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalime-unike', 'sq', 'Menaxhimi i fjalëkalimeve unike',
      'Përdorni një menaxher fjalëkalimesh për të gjeneruar dhe ruajtur një fjalëkalim të ndryshëm për çdo lologari.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalime-unike', 'en', 'Managing unique passwords',
      'Use a password manager to generate and store a different password for every account.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalime-unike', 'mk', 'Управување со уникатни лозинки',
      'Користете менаџер на лозинки за да создадете различна лозинка за секоја сметка.'),
  -- M1L3 — mfa-dy-faktor
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'mfa-dy-faktor', 'sq', 'Autentikimi në dy faktorë (MFA)',
      'MFA shton një shtresë të dytë: edhe nëse fjalëkalimi vidhet, hyni vetëm me kodin e dytë.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'mfa-dy-faktor', 'en', 'Two-factor authentication (MFA)',
      'MFA adds a second layer: even if the password leaks, you still need the second factor.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'mfa-dy-faktor', 'mk', 'Двофакторна авентикација (MFA)',
      'MFA додава втор слој: дури и ако лозинката се украде, сепак ви потребен е вториот фактор.'),
  -- M1L4 — fjalekalimi-i-vidur
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-i-vidur', 'sq', 'Nëse fjalëkalimi juaj vidhet',
      'Ndryshoni menjëherë fjalëkalimin, revokoni sesionet e hapura dhe kontrolloni aktivitetin e llogarisë.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-i-vidur', 'en', 'If your password is stolen',
      'Change the password immediately, revoke open sessions, and check your account activity.'),
  ('0c000000-0000-4000-8000-000000000001'::uuid, 'fjalekalimi-i-vidur', 'mk', 'Ако вашата лозинка е украдена',
      'Веднаш изменете ја лозинката, откажете отворените сесии и проверете ја активноста на сметката.'),
  -- M2L1 — email-phishing
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'email-phishing', 'sq', 'Si të njihni një email phishing',
      'Kontrolloni domenin e vërtetë të dërguesit, mos klikoni linqe të çuditëshme dhe konfirmoni përmes një kanali tjetër.'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'email-phishing', 'en', 'How to spot a phishing email',
      'Check the sender''s real domain, avoid unexpected links, and confirm through another channel.'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'email-phishing', 'mk', 'Како да препознаете фишинг имејл',
      'Проверете ја вистинската домена на испраќачот, избегнувајте неочекувани линкови и потврдете преку друг канал.'),
  -- M2L2 — mashtrimet-telefonike
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'mashtrimet-telefonike', 'sq', 'Mashtrimet telefonike dhe me SMS',
      'Asnjë organizatë e ligjshme nuk kërkon fjalëkalimin, PIN-in ose kodin OTP në telefon.'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'mashtrimet-telefonike', 'en', 'Phone and SMS scams',
      'No legitimate organisation asks for your password, PIN, or OTP code over the phone.'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'mashtrimet-telefonike', 'mk', 'Телефонски и SMS измами',
      'Ниту една легитимна организација не го бара вашата лозинка, PIN или OTP код по телефон.'),
  -- M2L3 — urgjence-e-rreme
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'urgjence-e-rreme', 'sq', 'Urgjenca e rreme dhe presioni',
      'Mashtrimet krijojnë nxitim për të vepruar shpejt ("vetëm 10 minuta"); ndaluni dhe verifikoni përmes një kanali tjetër.'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'urgjence-e-rreme', 'en', 'False urgency and pressure',
      'Scammers create urgency ("only 10 minutes"); stop and verify through another channel.'),
  ('0c000000-0000-4000-8000-000000000002'::uuid, 'urgjence-e-rreme', 'mk', 'Лажна итност и притисок',
      'Измамниците создаваат итност ("само 10 минути"); застанете и проверете преку друг канал.'),
  -- M3L1 — pajisjet-personale
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'pajisjet-personale', 'sq', 'Mbrojtja e pajisjeve personale',
      'Aktivizoni çizimin e ekranit, mbani sistemin e përditësuar dhe mos e lini telefonin pa kujdes.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'pajisjet-personale', 'en', 'Protecting personal devices',
      'Lock your screen, keep the system updated, and never leave your phone unattended.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'pajisjet-personale', 'mk', 'Заштита на личните уреди',
      'Заклучувајте го екранот, ажурирајте го системот и никогаш не оставајте го телефонот без надзор.'),
  -- M3L2 — perditesimet
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'perditesimet', 'sq', 'Përditësimet e sistemit',
      'Përditësimet rregullojnë dobësitë e njohura; instaloni ato brenda një ore nga njoftimi.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'perditesimet', 'en', 'System updates',
      'Updates fix known weaknesses; install them within an hour of the notification.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'perditesimet', 'mk', 'Системски ажурирања',
      'Ажурирања ги поправуваат познатите слабости; инсталирајте ги во рок од еден саат.'),
  -- M3L3 — backup-et
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'backup-et', 'sq', 'Kopjet e rezervë',
      'Ruani një kopie të rezervë në një vend tjetër dhe kontrolloni herë në të që mund të rikthehet.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'backup-et', 'en', 'Backups',
      'Keep a backup in a second location and check that you can actually restore it.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'backup-et', 'mk', 'Резервни копии',
      'Чувајте резервна копија на друго место и проверете дали навистина можете да ја вратите.'),
  -- M3L4 — kriptimi
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'kriptimi', 'sq', 'Kriptimi i diskut dhe të dhënave',
      'Kriptimi e bën të padukshme të dhënat edhe nëse pajisja është e humbur ose vihet në dorë.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'kriptimi', 'en', 'Disk and data encryption',
      'Encryption makes data unreadable even if the device is lost or stolen.'),
  ('0c000000-0000-4000-8000-000000000003'::uuid, 'kriptimi', 'mk', 'Шифрирање на дискот и податоците',
      'Шифрирањето ги прави податоците нечитливи дури и ако уредот се изгуби или украде.'),
  -- M4L1 — wi-fi-i-sigurt
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'wi-fi-i-sigurt', 'sq', 'Siguria e rrjetit Wi-Fi',
      'Në rrjetin e shtëpisë përdorni fjalëkalim të fortë me WPA2/WPA3 dhe mos ndani fjalëkalimin askujt.'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'wi-fi-i-sigurt', 'en', 'Wi-Fi safety',
      'On your home network use a strong password with WPA2/WPA3, and never share it.'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'wi-fi-i-sigurt', 'mk', 'Безбедност на Wi-Fi мрежата',
      'На вашата домашна мрежа користете јака лозинка со WPA2/WPA3 и никогаш не ја делете.'),
  -- M4L2 — vpn-dhe-distanca
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'vpn-dhe-distanca', 'sq', 'VPN dhe puna në distancë',
      'Përdorni VPN-në e kompanisë dhe pajisje personale vetëm me miratimin e ekipit të IT-së.'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'vpn-dhe-distanca', 'en', 'VPN and remote work',
      'Use the company VPN and personal devices only with IT''s approval.'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'vpn-dhe-distanca', 'mk', 'VPN и работа од далечина',
      'Користете ја на компанијата VPN и лични уреди само со одобрение од IT тимот.'),
  -- M4L3 — rrjetet-publike
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'rrjetet-publike', 'sq', 'Rrjetet publike dhe hotspotet',
      'Në hotspotet e kafeterive shmangni pagesat bankare dhe lidhuni përmes VPN-së.'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'rrjetet-publike', 'en', 'Public networks and hotspots',
      'Avoid online banking on café hotspots and connect through a VPN.'),
  ('0c000000-0000-4000-8000-000000000004'::uuid, 'rrjetet-publike', 'mk', 'Јавни мрежи и точки',
      'На точките во кафете избегнувајте плаќање на сметки и поврзувајте се преку VPN.'),
  -- M5L1 — te-dhenat-personale
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'te-dhenat-personale', 'sq', 'Të dhënat personale dhe GDPR',
      'Mblidhni vetëm të dhënat që ju nevojiten dhe njoftoni përdoruesit pse mblidhen.'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'te-dhenat-personale', 'en', 'Personal data and GDPR',
      'Collect only the data you need and tell people why it is collected.'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'te-dhenat-personale', 'mk', 'Лични податоци и GDPR',
      'Собирајте само податоците што ви се потребни и кажете им зошто се собираат.'),
  -- M5L2 — ndarja-e-informacionit
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'ndarja-e-informacionit', 'sq', 'Klasifikimi i informacionit',
      'Shënojini dokumentet si publik, të brendshëm ose të kufizuar dhe kontrolloni kush i sheh.'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'ndarja-e-informacionit', 'en', 'Classifying information',
      'Mark documents as public, internal or restricted, and control who can see them.'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'ndarja-e-informacionit', 'mk', 'Класификација на информациите',
      'Означете ги документите како јавни, внатрешни или ограничени и контролирајте кој ги гледа.'),
  -- M5L3 — raportimi-i-incidenteve
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'raportimi-i-incidenteve', 'sq', 'Si raportohet një incident',
      'Njoftoni menjëherë ekipin e sigurisë, mos fshini gjurmët dhe ruani provat.'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'raportimi-i-incidenteve', 'en', 'How to report an incident',
      'Notify the security team immediately, do not wipe traces, and keep the evidence.'),
  ('0c000000-0000-4000-8000-000000000005'::uuid, 'raportimi-i-incidenteve', 'mk', 'Како да пријавите инцидент',
      'Веднаш го известувате тимот за безбедност, не бришете докази и чувајте ги.')
) as v(module_id, slug, lang, title, body_md)
join public.lessons l on l.module_id = v.module_id and l.slug = v.slug
on conflict (lesson_id, lang) do update
  set title   = excluded.title,
      body_md = excluded.body_md;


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
