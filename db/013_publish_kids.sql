-- =============================================================================
-- Publikimi i kursit te fëmijëve 6–10 + nivelet e të gjitha kurseve
-- =============================================================================

-- ---------------------------------------------------------------- nivelet
-- (i njëjta si db/012_levels.sql, por edhe për kurset e reja)

update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'cyber-hygiene')
   and sort_order in (1, 2);
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'cyber-hygiene')
   and sort_order = 3;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'cyber-hygiene')
   and sort_order in (4, 5);

update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'phishing-social-engineering')
   and sort_order = 1;
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'phishing-social-engineering')
   and sort_order = 2;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'phishing-social-engineering')
   and sort_order in (3, 4);

update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'device-network-security')
   and sort_order = 1;
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'device-network-security')
   and sort_order = 2;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'device-network-security')
   and sort_order in (3, 4);

update public.modules set level = 'basics'
 where course_id = (select id from public.courses where slug = 'security-for-families')
   and sort_order in (1, 2);
update public.modules set level = 'intermediate'
 where course_id = (select id from public.courses where slug = 'security-for-families')
   and sort_order = 3;
update public.modules set level = 'advanced'
 where course_id = (select id from public.courses where slug = 'security-for-families')
   and sort_order = 4;

-- niveli i kursit te fëmijëve
update public.courses set level = 'basics'
 where slug = 'siguria-kibernetike-femijet-6-10';
update public.courses set level = 'intermediate'
 where slug = 'siguria-kibernetike-femijet-11-14';

-- leksionet trashëgojnë nivelin e modulit
update public.lessons l set level = m.level
  from public.modules m
 where l.module_id = m.id;

-- ---------------------------------------------------------------- publikimi
update public.courses set is_published = true
 where slug in ('siguria-kibernetike-femijet-6-10', 'siguria-kibernetike-femijet-11-14');

update public.lessons l set content_status = 'published'
  from public.modules m, public.courses c
 where l.module_id = m.id and m.course_id = c.id
   and c.slug in ('siguria-kibernetike-femijet-6-10', 'siguria-kibernetike-femijet-11-14');
