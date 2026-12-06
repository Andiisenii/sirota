-- =============================================================================
-- Nivelet (basic / mesatar / avancuar) per modulet dhe leksionet
-- =============================================================================
-- Andrea: "basic/medium/advanced edhe per femijet" — çdo kurs ka shteg
-- nga bazat te ato te avancuara.

-- ---------------------------------------------------------------- cyber-hygiene
update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'cyber-hygiene')
   and sort_order in (1, 2);
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'cyber-hygiene')
   and sort_order = 3;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'cyber-hygiene')
   and sort_order in (4, 5);

-- ---------------------------------------------------------------- phishing
update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'phishing-social-engineering')
   and sort_order = 1;
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'phishing-social-engineering')
   and sort_order = 2;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'phishing-social-engineering')
   and sort_order in (3, 4);

-- ---------------------------------------------------------------- pajisjet & rrjetet
update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'device-network-security')
   and sort_order = 1;
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'device-network-security')
   and sort_order = 2;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'device-network-security')
   and sort_order in (3, 4);

-- ---------------------------------------------------------------- familja
update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'security-for-families')
   and sort_order in (1, 2);
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'security-for-families')
   and sort_order = 3;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'security-for-families')
   and sort_order = 4;

-- ---------------------------------------------------------------- leksionet trashëgojnë nivelin e modulit
update public.lessons l set level = m.level
  from public.modules m
 where l.module_id = m.id
   and (l.level is null or l.level = 'basics');
