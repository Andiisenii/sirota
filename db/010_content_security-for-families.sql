-- ====================================================================
-- Sirota — seed i kursit 'security-for-families'
-- Gjeneruar nga services/courses/security-for-families/ (mos e edito me dore).
--   python tools/gen_course_seeds.py
-- ====================================================================

-- ----------------------------------------------------------------------- kursi
insert into public.courses (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)
values ('8343b2e6-0027-50fb-ba6c-7bb42cfcbc66'::uuid, 'security-for-families', 'parents', 'basics', 120, false, 40, 12)
on conflict (slug) do update
  set audience          = excluded.audience,
      level             = excluded.level,
      duration_min      = excluded.duration_min,
      cert_valid_months = excluded.cert_valid_months;

-- ----------------------------------------------------------- course_translations
insert into public.course_translations (course_id, lang, title, summary, description_md)
select v.course_id, v.lang, v.title, v.summary, v.description_md
from (values
  ('8343b2e6-0027-50fb-ba6c-7bb42cfcbc66'::uuid, 'sq', 'Siguria në familje dhe shkollë', 'Si të mbrohesh dhe të mbrohesh fëmijët në internet: çfarë rregullash, si të flasësh me ta dhe çfarë të kërkosh nga shkolla.', 'Fëmijët dhe prindërit përdorin internet kudo: në shtëpi, në shkollë, në park. Ky kurs jep rregulla të thjeshta, të qëndrueshme dhe pa frikë — çfarë të lejohet, çfarë të bllokohet, si të filloni bisedën për sigurinë online, si të vendosni kufijë pa u bërë “i keq”, dhe çfarë të bëni nëse fëmija juaj thotë se diçka i ka ndodhur në internet.'),
  ('8343b2e6-0027-50fb-ba6c-7bb42cfcbc66'::uuid, 'en', 'Security at home and school', 'How to protect yourself and your children online: what rules to set, how to talk to them and what to ask from the school.', 'Children and parents use the internet everywhere: at home, at school, in the park. This course gives simple, consistent, fear-free rules — what to allow, what to block, how to start the conversation about online safety, how to set boundaries without becoming ''the bad guy'', and what to do if your child tells you something happened online.'),
  ('8343b2e6-0027-50fb-ba6c-7bb42cfcbc66'::uuid, 'mk', 'Безбедност дома и во училиште', 'Како да се заштитите и да ги заштитите децата на интернет: какви правила да поставите, како да разговарате со нив и што да барате од училиштето.', 'Децата и родителите го користат интернетот секаде: дома, во училиште, во парк. Овој курс дава едноставни, постојани правила без страв — што да се дозволи, што да се блокира, како да започнете разговорот за онлајн безбедноста, како да поставувате граници без да станете „лошиот“ и што да правите ако вашето дете ви каже дека му се случило нешто на интернет.')
) as v(course_id, lang, title, summary, description_md)
on conflict (course_id, lang) do update
  set title         = excluded.title,
      summary       = excluded.summary,
      description_md = excluded.description_md;

-- ----------------------------------------------------------------------- modulet
insert into public.modules (id, course_id, sort_order, level)
select v.id, c.id, v.sort_order, v.level
from (values
  ('652d9771-9d22-5f95-9749-2910cbf11e47'::uuid, 1, 'basics'),
  ('bbe3c469-a2bd-5786-8bc5-2dfc816aca82'::uuid, 2, 'basics'),
  ('751e185b-f186-5bbd-86c3-433ca98536f7'::uuid, 3, 'intermediate'),
  ('52422f82-aff1-5a62-b660-4359fbb88a10'::uuid, 4, 'advanced')
) as v(id, sort_order, level)
cross join (select id from public.courses where slug = 'security-for-families') c
on conflict (id) do update
  set course_id  = excluded.course_id,
      sort_order = excluded.sort_order,
      level      = excluded.level;

-- ---------------------------------------------------------- module_translations
insert into public.module_translations (module_id, lang, title, intro_md)
select v.module_id, v.lang, v.title, null
from (values
  ('652d9771-9d22-5f95-9749-2910cbf11e47'::uuid, 'sq', 'Fëmijët dhe ekrani'),
  ('652d9771-9d22-5f95-9749-2910cbf11e47'::uuid, 'en', 'Children and screens'),
  ('652d9771-9d22-5f95-9749-2910cbf11e47'::uuid, 'mk', 'Деца и екрани'),
  ('bbe3c469-a2bd-5786-8bc5-2dfc816aca82'::uuid, 'sq', 'Familja dhe pajisjet e përbashkëta'),
  ('bbe3c469-a2bd-5786-8bc5-2dfc816aca82'::uuid, 'en', 'Family and shared devices'),
  ('bbe3c469-a2bd-5786-8bc5-2dfc816aca82'::uuid, 'mk', 'Семејство и заеднички уреди'),
  ('751e185b-f186-5bbd-86c3-433ca98536f7'::uuid, 'sq', 'Shkolla dhe mësuesit'),
  ('751e185b-f186-5bbd-86c3-433ca98536f7'::uuid, 'en', 'School and teachers'),
  ('751e185b-f186-5bbd-86c3-433ca98536f7'::uuid, 'mk', 'Училиште и наставници'),
  ('52422f82-aff1-5a62-b660-4359fbb88a10'::uuid, 'sq', 'Gjuha e sigurisë në shtëpi'),
  ('52422f82-aff1-5a62-b660-4359fbb88a10'::uuid, 'en', 'The safety conversation at home'),
  ('52422f82-aff1-5a62-b660-4359fbb88a10'::uuid, 'mk', 'Разговорот за безбедност дома')
) as v(module_id, lang, title)
on conflict (module_id, lang) do update set title = excluded.title;

-- --------------------------------------------------------------------- leksionet
insert into public.lessons
  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status, level, illustration)
select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, 80, v.is_kids, true, 'draft', v.level, v.illustration
from (values
  ('6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, '652d9771-9d22-5f95-9749-2910cbf11e47'::uuid, 'rregullat-e-orarit-dhe-pamjes', 1, 7, false, 'basics', ''),
  ('ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, '652d9771-9d22-5f95-9749-2910cbf11e47'::uuid, 'kerkimet-dhe-lojrat-online', 2, 7, false, 'basics', ''),
  ('8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, '652d9771-9d22-5f95-9749-2910cbf11e47'::uuid, 'phishing-te-femijet-dhe-kontrolli-prinderor', 3, 7, false, 'basics', ''),
  ('59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'bbe3c469-a2bd-5786-8bc5-2dfc816aca82'::uuid, 'familja-nje-llogari-me-mbrojtje', 1, 6, false, 'basics', ''),
  ('4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'bbe3c469-a2bd-5786-8bc5-2dfc816aca82'::uuid, 'ndarja-llogarive-familjare', 2, 7, false, 'basics', ''),
  ('48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'bbe3c469-a2bd-5786-8bc5-2dfc816aca82'::uuid, 'telefoni-femijes-kontrolli-prinderor', 3, 7, false, 'basics', ''),
  ('4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, '751e185b-f186-5bbd-86c3-433ca98536f7'::uuid, 'pajisjet-dhe-rrenojia-ne-shkolle', 1, 7, false, 'intermediate', ''),
  ('53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, '751e185b-f186-5bbd-86c3-433ca98536f7'::uuid, 'mesuesi-dhe-rregullat-e-klases', 2, 7, false, 'intermediate', ''),
  ('182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, '751e185b-f186-5bbd-86c3-433ca98536f7'::uuid, 'komunikimi-dhe-incidentet-ne-shkolle', 3, 7, false, 'intermediate', ''),
  ('cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, '52422f82-aff1-5a62-b660-4359fbb88a10'::uuid, 'biseda-e-pare-siguria', 1, 6, false, 'advanced', ''),
  ('1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, '52422f82-aff1-5a62-b660-4359fbb88a10'::uuid, 'kur-femija-t-thot-ndryshim', 2, 7, false, 'advanced', ''),
  ('b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, '52422f82-aff1-5a62-b660-4359fbb88a10'::uuid, 'rregullat-qe-ndryshohen', 3, 7, false, 'advanced', '')
) as v(id, module_id, slug, sort_order, duration_min, is_kids, level, illustration)
on conflict (module_id, slug) do update
  set sort_order   = excluded.sort_order,
      duration_min = excluded.duration_min,
      level        = excluded.level,
      illustration = excluded.illustration;

-- ---------------------------------------------------------- lesson_translations
insert into public.lesson_translations (lesson_id, lang, title, body_md, objectives_md)
select v.lesson_id, v.lang, v.title, v.body_md, v.objectives_md
from (values
  ('6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'sq', 'Orari, pauzat dhe kontrolli i përmbajtjes', '## Orari i qartë është baza
Fëmija 9 vjeç nuk ka nevojë të kuptojë rregullat e ekranit; ajo ka nevojë të një orari të thjeshtë që mund ta mbajë mend. Vendosni orare konkrete: njëzet minuta pas shkollës për detyrat e shtëpisë, pastaj një orë e gjysmë lojë, pastaj një pauzë pa ekran. Shkruajeni orarin në një fletore të madhe në kuzhë, që ta shihte vetë fëmija. Kur rregulli është i shkruar, ai nuk është vendim i papritur, por marrëveshje që ekziston qysh në fillim.

## Çfarë është e sigurt për moshën
Mos përdorni vetëm mos e bëj këtë; përdorni tri pyetje: a përshtatet përmbajtja moshës së fëmijës, a e kupton fëmija çfarë po sheh, dhe a mund ta diskutojë me ne pa turp? Në këtë moshë, lojëra me dhuna të dukshme, kontakte me të panjohurit dhe materiale që shkaktojnë ankth janë jashtë asaj që i përshtatet. Për një fëmijë 9 vjeç, lojëra të thjeshta strategjike, vizatime, video lojërash për fëmijë dhe faqe të shkollës janë zakonisht të përshtatshme. Kur nuk jeni i sigurt, kërkoni recensione të pavarura ose pyetni mësuesen.

## Përmbajtja dhe gjumi
Shënoni rregullin e gjumit: ekrani 30 minuta para gjumit duhet të jetë jashtë, ose nëse së është e mundur, të përdoret vetëm për lexim me ndriçim të butë. Përmbajtja e ditës mbetet në historik, prandaj një kufizim i papritur pasdite nuk duhet të shkaktojë befasi në mbrëmje.

## Shembull praktik
Prindi vendos: deri në orën 17:00 vetëm lojëra të paracaktuara dhe faqe të shkollës; pas 17:00 detyrat e shtëpisë; në orën 19:30 pajisjet hidhen në një kuti; pas 20:30 asnjë ekran; nëse ndërpritet një lojë, fëmija merr dhembë për 10 minuta. Fëmija 9 vjeç propoon ta shpërblenjë rregullin e gjumit në 20:00, sepse ka më vonë në shkollë. Prindi pranon ndryshimin me kusht që koha e gjumit të mos zhvendoset dhe rregulli i ri shkruhet në të njëjtën fletore.', '- Të përcaktojnë një orar të qartë dhe të arritshëm për ekranin, me pauza të rregullta jashtë tij.
- Të dallojnë çfarë përmbajtje është e përshtatshme për moshën dhe si ta kontrollojnë atë pa ndërhyrje të tepërt.
- Të vendosin rregulla që fëmija i njeh qysh në fillim, me një rast konkret për situatën që prindërit e shohin si rrezikshme.'),
  ('6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'en', 'Schedule, breaks and content control', '## A clear schedule is the base
A 9-year-old does not need to understand screen rules; she needs a simple schedule she can remember. Set concrete times: twenty minutes after school for homework, then one and a half hours of play, then a break away from the screen. Write the schedule on a big sheet of paper in the kitchen so the child sees it. When the rule is written down, it is not an arbitrary decision made today, but an agreement that existed from the start.

## What is safe for the age
Do not rely only on do not do this; use three questions: does the content fit the child''s age, does the child understand what she is seeing, and can she talk about it with us without shame? At this age, games with visible violence, contact with strangers and material that causes anxiety fall outside what fits. For a 9-year-old, simple strategy games, drawing apps, videos made for children and school websites are usually appropriate. When you are not sure, look for independent reviews or ask the teacher.

## Content and sleep
Write down the sleep rule: the screen must be off thirty minutes before bedtime, or, if that is not possible, it is used only for reading with a dim light. Content seen during the day stays in the history, so a limit that arrives unannounced in the afternoon must not cause a surprise in the evening.

## Practical example
The parent decides: until 17:00 only pre-approved games and school websites; after 17:00 homework; at 19:30 the devices go into a box; after 20:30 no screen at all; if a game is interrupted, the child gets ten minutes of play instead. The 9-year-old proposes moving the sleep rule to 20:00 because school ends later. The parent accepts the change on condition that bedtime does not move, and writes the new rule on the same sheet.', '- Set a clear, achievable screen schedule with regular breaks away from the screen.
- Judge what content fits the child''s age and how to check it without constant interference.
- Set rules the child knows from the start, with one concrete case for a situation parents see as risky.'),
  ('6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'mk', 'Распоред, паузи и контрола на содржината', '## Јасниот распоред е основата
Детето на 9 години не мора да разбира правила за екранот; му треба едноставен распоред што може да го запамети. Поставете конкретни времиња: дваесет минути по училиште за домашното, потоа еден и пол час игра, потоа пауза надвор од екранот. Напишете го распоредот на голем лист хартија во кујната за да го гледа детето. Кога правилото е напишано, тоа не е произволна одлука донесена денес, туку договор постоеше од почетокот.

## Што е безбедно за возраста
Не користете само не го прави тоа; користете три прашања: дали содржината му одговара на возраста, дали детето разбира што гледа и дали може да зборува за тоа без срам. На оваа возраст, игри со видлива насилство, контакт со непознати и содржина што предизвикува страв не се воопшто соодветни. За дете од 9 години, едноставни стратегиски игри, цртање, видеа наменети за деца и веб-страници на училиштето обично се соодветни. Кога не сте сигурни, побарајте независни препораки или прашајте го наставникот.

## Содржина и сон
Запишете го правилото за сон: екранот мора да биде исклучен триесет минути пред спиење, ако тоа не е можно, тогаш се користи само за читање со слабо осветлување. Содржината од денот останува во историјата, па ограничувањето што доаѓа ненајавено попладне не смее да предизвика изненадување навечер. Правилото по последниот час е поважно од самата бројка на минути.

## Практичен пример
Родителот решава: до 17:00 само однапред одобрени игри и страници на училиштето; по 17:00 домашното; во 19:30 уредите се ставаат во кутија; по 20:30 воопшто без екран; ако играта се прекине, детето добива десет минути за игра наместо тоа. Детето на 9 години предлага спиењето да биде во 20:00, бидејќи во училиште завршува подоцна. Родителот го прифаќа барањето под услов дека часот на спиење не се менува, а новото правило се запишува на истиот лист.', '- Да поставите јасен и остварлив распоред за екранот со редовни паузи надвор од него.
- Да оцените која содржина му одговара на возраста на детето и како да ја проверите без постојана вмешаност.
- Да поставите правила што детето ги зна од почетокот, со еден конкретен случај за ситуација што родителите ја сметаат за ризична.'),
  ('ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'sq', 'Kërkimet, lojërat online dhe të panjohurit', '## Fëmijët kërkojnë gjithçka
Nëntëvjeçari nuk kërkon vetëm lojëra. Ai kërkon si bëhet një lojë e vetëm, kush është personi që bëri këtë video, ku mund ta shkarkoj lojën falas. Këto kërkime janë krejt normale dhe shumë prej tyre janë krejt të sigurta. Problemi nuk është kërkimi, por rezultati që i hapet fëmijës i pari. Prandaj vendosni një listë të shkurtër faqesh që janë të përshtatshme për moshën dhe që mund t''i hapë pa ndihmë: faqe lojërash për fëmijë, një faqe e sigurt me video, faqja e shkollës. Të gjitha të tjera hapen vetëm me prindin pranë.

## Çfarë nuk kërkohet vetëm
Fëmija nuk duhet të kërkojë vetë informacione për tërësinë, për shtëpinë, për shkollën, për adresën, për numrin e telefonit të prindit ose për vendet ku prindërit punojnë. Nëse pyetja e fëmijës del jashtë kësaj liste, përgjigjuni shkurt: këtë e shohim së bashku. Nuk është mohim; është mësim se disa gjëra nuk kërkohen vetëm.

## Lojërat online dhe të panjohurit
Në lojërat online fëmija takon njerëz që nuk i sheh kurrë. Rregulli më i thjeshtë është ky: çdo person që fëmija nuk e njeh personalisht është i panjohur, pavarësisht nëse thotë se është administrator i lojës ose i jep dhuratë. Mos pranoni dhuratë virtuale, mos ndani punëtime të lirisë me të panjohurit dhe mos hapni lidhje që ju dërgon një i panjohur.

## Shembull praktik
Fëmija 9 vjeç gjen një lojë ku i thonë se duhet të shkarkojë një ndihmës të re që i jep 500 moneda. Ai pyet një shok për këshillë. Prindi e shikon mesazhin bashkë me të, i shpjegon se asnjë administrator i lojës nuk kërkon instalimin e diçkaje nga një mesazh dhe se dhuratë virtuale janë mënyrë për të marrë para të vërteta, dhe vendosin së bashku ta bëjnë një listë të vetme: çfarë bëj kur diçka duket shumë e mirë.', '- Të krijojnë një listë të shkurtër faqesh të sigurta për fëmijën dhe të njohin çfarë informacioni nuk duhet kërkuar vetë.
- Të kuptojnë rreziqet e lojërave online: lojëtarë të panjohur, dhuratë virtuale dhe kërkesa për të dhëna personale.
- Të mësojnë fëmijën të ndalohet nga çdo i panjohur dhe ta raportojë menjëherë, pa fajësuar veten.'),
  ('ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'en', 'Searches, online games and strangers', '## Children search for everything
A 9-year-old does not only look for games. She looks for how to make a game on her own, who made this video, where to download a game for free. These searches are completely normal and most of them are completely safe. The problem is not the search, it is the first result the child opens. So make a short list of pages that fit the age and can be opened without help: children''s game pages, one safe video page, the school website. Everything else is opened only with a parent next to her.

## What is never looked up alone
The child should not look up on her own information about the neighbourhood, the house, the school, the address, the parent''s phone number or the parents'' workplaces. If the question falls outside this list, answer briefly: we will look at this together. That is not a refusal; it teaches that some things are not looked up alone.

## Online games and strangers
In online games the child meets people she never sees. The simplest rule is this: every person the child does not know in person is a stranger, no matter whether they say they are the game administrator or offer a gift. Do not accept virtual gifts, do not share game items with strangers and do not open links that a stranger sends you.

## Practical example
The 9-year-old finds a game telling her to download a new helper that gives 500 coins. She asks a friend for advice. The parent reads the message together with her, explains that no game administrator asks you to install something from a message and that virtual gifts are a way to take real money, and they write one shared list: what to do when something looks too good.', '- Build a short list of safe websites for the child and know which information she should never look up alone.
- Understand the risks of online games: unknown players, virtual gifts and requests for personal data.
- Teach the child to say no to every stranger and to report at once, without blaming herself.'),
  ('ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'mk', 'Пребарувања, онлајн игри и непознати', '## Децата бараат сè
Детето на 9 години не бара само игри. Тоа бара како се прави сопствена игра, кој е направил ова видео, каде може да ја презема играта бесплатно. Таквите барања се сосема нормални и повеќето од нив се сосема безбедни. Проблемот не е во барањето, туку во првиот резултат што го отвора детето. Затоа направете кратка листа на страници што му одговараат на возраста и што може да ги отвори без помош: страници со детски игри, една безбедна видео страница, веб-страницата на училиштето. Сите други се отвораат само со родител покрај него.

## Што никогаш не се бара само
Детето не треба самостојно да ги бара информациите за населбата, за куќата, за училиштето, за адресата, за телефонскиот број на родителот или за местата каде што работат родителите. Ако прашањето на детето е надвор од оваа листа, одговорете кратко: ова ќе го погледнеме заедно. Тоа не е одбивање; тоа учи дека некои работи не се бараат сами.

## Онлајн игри и непознати
Во онлајн игрите детето се среќава со луѓе кои никогаш не ги гледа. Наједноставното правило е ова: секој човек кого детето не го зна лично е непознат, без оглед дали вели дека е администратор на играта или му дава подарок. Не прифаќајте виртуелни подароци, не споделувајте предмети од играта со непознати и не отворајте линкови што ви ги испраќа непознат.

## Практичен пример
Детето на 9 години наоѓа игра што му вели дека треба да презема нов помошник што му дава 500 монети. Тоа праша пријател за совет. Родителот го чита пораката заедно со него, му го објаснува дека ниту еден администратор на игра не бара инсталирање нешто од порака и дека виртуелните подароци се начин да се земаат вистински пари, и заедно составуваат една листа: што да правиме кога нешто изгледа премногу добро.', '- Да создадете кратка листа на безбедни веб-страници за детето и да знаете која информации никогаш не смее да ги бара сама.
- Да ги разберете ризиците од онлајн игрите: непознати играчи, виртуелни подароци и барања за лични податоци.
- Да го научите детето да им одбива на секој непознат и веднаш да пријавува, без да се обвинува.'),
  ('8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'sq', 'Phishing te fëmijët dhe kontrolli prindëror pa ndërhyrje', '## Mesazhi që imitojnë lojën
Fëmijët janë objektivi më i lehtë i phishing-ut, jo sepse janë naivë, por sepse mesazhi i rremë është i thjeshtë: këtu ke 5000 diamantë, aktivizo tani për të marrë skin-in e re, jam ekipi i lojës, dëshiron të provosh versionin e ri. Shenjat janë gjithmonë të njëjta: premtim i dhuratës që kushton, kërkesë për instalimin e diçkaje, lidhje që nuk e njeh fëmija, afërsi artificiale si të lumtë, dhe nxitje që të thuhet nëse mosha ka 10 vjeç ose më shumë. Fëmija nuk duhet t''i fajësojë vetes: regjistri i mesazhit është provë.

## Pse fëmijët janë objektiv
Mesazhi që imitojnë një administrator loje është bindës sepse fëmija sapo ka qenë brenda një bisede ku beson. Mesazhi vjen me emrin e një loje që e njeh, me gjuhën e lojës dhe me ton që duket i matur. Për të rriturit duket e trashë, për një 9-vjeçar duket krejt normal.

## Kontrolli prindëror pa ndërhyrje
Kontrolli prindëror nuk është spiunimi. Ai është tre gjëra praktike: filtrim i përmbajtjes së papërshtatshme, kufi orari në pajisje dhe krijimi i një llogarieje fëmijëre me të drejta të kufizuara. Për më shumë, një bisedë e hapur mbi arsyet. Nëse kontrolli është në vend, fëmija nuk ka pse t''ju fshihë nga ekrani.

## Shembull praktik
Në vend që të lexojë çdo mesazh, prindi cakton një moment në javë kur shikojnë së bashku historikun, si një kontroll të rregullt. Fëmija 9 vjeç gjen një mesazh që i ofron dhuratë për lojën e re dhe i thotë: kjo duket shumë e mirë. Prindi nuk e akuzon, por e pyet: cili është emri i lojës dhe a e njeh? Fëmija nuk e njeh, prandaj nuk e instalon. Pas dy javësh, fëmija i thotë vetë prindit për një mesazh tjetër, pa e kërkuar.', '- Të njohin shenjat e mesazheve që imitojnë lojëra ose dhuratë dhe t''i shpjegojnë fëmijës pse janë të rrezikshme.
- Të përdorin kontrollin prindëror për të kufizuar rreziqet, duke ruajtur besimin e fëmijës në vend të spiunimit të çdo mesazhi.
- Të kenë një plan të qartë se si të veprojnë kur fëmija raporton një mesazh të çuditshëm ose të frikshëm.'),
  ('8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'en', 'Phishing aimed at children and hands-off parental control', '## The message that imitates a game
Children are the easiest target of phishing, not because they are naive, but because the fake message is simple: here are 5000 diamonds, activate now to get the new skin, I am the game team, want to try the new version. The signs are always the same: a promised gift that comes with a condition, a request to install something, a link the child does not recognise, artificial closeness such as you are so lucky, and a push to keep it secret if you are ten or older. The child must not blame herself: the message record is the evidence.

## Why children are the target
A message imitating a game administrator is convincing because the child has just been inside a conversation she trusts. The message arrives with the name of a game she knows, with the language of the game and with a tone that seems mature. For adults it looks clumsy; for a 9-year-old it looks completely normal.

## Parental control without interference
Parental control is not spying. It is three practical things: filtering unsuitable content, a time limit on the device, and creating a child account with limited rights. Beyond that, an open conversation about the reasons. If the control is in place, the child has no reason to hide the screen from you.

## Practical example
Instead of reading every message, the parent sets one moment a week when they look at the history together, as a regular check. The 9-year-old finds a message offering a gift for the new game and says: this looks too good. The parent does not accuse her, but asks: what is the name of the game and do you know it? She does not, so she does not install it. Two weeks later the child tells the parent about another message on her own, without being asked.', '- Recognise the signs of messages imitating games or gifts and explain to the child why they are dangerous.
- Use parental control to reduce risk while keeping the child''s trust instead of spying on every message.
- Have a clear plan for what to do when a child reports a strange or frightening message.'),
  ('8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'mk', 'Фишинг насочен кон деца и родителска контрола без мешање', '## Пораката што го имитира играта
Децата се најлесна мета на фишингот, не затоа што се наивни, туку затоа што лажната порака е едноставна: еве 5000 дијаманти, активирај сега за да го добиеш новиот изглед, јас сум тимот на играта, сакаш да го пробаш новото издание. Знаците се секогаш исти: обещание подарок со услов, барање за инсталирање нешто, линков што детето не го препознава, вешта близина како „сите среќни" и потурка да се чува тајна ако имаш 10 години или повеќе. Детето не смее да се вини само: записот на пораката е доказ.

## Зошто децата се цел
Пораката што го имитира администраторот на играта е убедувачка затоа што детето токму се наоѓаше во разговор на кој му верува. Пораката доаѓа со името на игра што ја зна, со јазикот на играта и со тон кој изгледа зрел. За возрасните изгледа незграпно, за деветгодишното дете изгледа сосема нормално.

## Родителска контрола без мешање
Родителската контрола не е шпионирање. Таа е три практични работи: филтрирање на несоодветна содржина, временско ограничување на уредот и создавање детска сметка со ограничени права. Покрај тоа, отворен разговор за причините. Ако контролата е поставена, детето нема причина да го крие екранот од вас.

## Практичен пример
Наместо да ги чита сите пораки, родителот поставува еден момент во неделата кога заедно ја гледаат историјата, како редовна проверка. Детето на 9 години наоѓа порака што му нуди подарок за новата игра и вели: ова изгледа премногу добро. Родителот не го обвинува, туку праша: како се вика играта и дали ја зна? Тој не ја зна, па не ја инсталира. По две недели детето само му кажува на родителот за уште една порака, без да биде побарано.', '- Да ги препознавате знаците на пораки што имитираат игри или подароци и да му го објасните на детето зошто се опасни.
- Да ја користите родителската контрола за да ја намалите ризикот, а довербата на детето да ја зачувате наместо да шпионирате секоја порака.
- Да имате јасен план што да правите кога детето ќе пријави чудна или стравна порака.'),
  ('59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'sq', 'Një llogari e përbashkët, mbrojtje e mirë', '## Kur është e përshtatshme një llogari e përbashkët

Shumë familje kanë një tablet ose një smart TV që përdoret nga të gjithë: fëmijët luajnë lojë, prindërit shikojnë filma. Deri tani shumica e pajisjeve shtëpie kanë një llogari të vetme, që është problemi i ynë kryesor. Kur një fëmijë dëgjon çfarë ndodhet në një pajisje të përbashkët, mund të ndryshojë cilësinë e pamjes, të hapë të dhëna që nuk duhet t''i shohë, ose të shkaktojë një bletje të çmimit.

Linja e ndarjes është e thjeshtë: sa më pak të drejta, aq më i sigurt. Fëmijët duhet të kenë llogari të veta, me emra të tyre, me kufi të qartë. Pajisjet që përdoren vetëm për vide (TV, altoparlant) mund të mbeten të përbashkëta, por pa asnjë informacion financiar apo të dhëna personale.

## Si mbrohet llogaria e përbashkët

Edhe llogaria e përbashkët duhet trajtuar si një derë. Fjalëkalimi duhet të jetë i gjatë dhe i paparashikueshëm: të paktën katër fjalë të rastësishme që nuk lidhen me njëra-tjetrën, ose një frazë e gjatë. Mos përdorn datën e lindjes, emrin e familjes apo emrin e shkollës, sepse këto janë gjëra që miqtë e fëmijës i gjejnë lehtë.

Aktivizo verifikimin dy-faktorësh. Nëse pajisja nuk e mbështet vetë, përdor një aplikacion autentikues që gjeneron kode, ose merr kodet me SMS në numrin e prindit. Regjistro vetëm pajisjet që i beson: telefoni i prindit, tableti, laptopi i familjes. Sa më pak pajisje të regjistruara, aq më e vogël rreziku që dikush tjetër hyjë.

## Ku duhet ruajtur fjalëkalimi

Kërkesa e parë e sigurisë së familjes: fjalëkalimi nuk duhet të jetë vetëm në telefonin e përbashkët. Nëse telefoni humbet, fjalëkalimi duhet të jetë i sigurt diku tjetër, te një vend që prindërit e dinë. Mbani një kopje të shënuar fizikisht në një kuti të sigurt, jo në një fletore që mund të nxejë ose në një fotografi në telefon.

## Shembull praktik

Familja ka një tablet të vetëm për fëmijët. Vendosin që tableti të ketë llogari fëmijër me emra të dy fëmijëve, ndërsa telefoni i prindit mban vetëm llogarinë e përbashkët për email dhe bankë. Fjalëkalimi i llogarisë së përbashkët është një frazë e gjatë, ruajtur në kuti të sigurt, dhe verifikimi dy-faktorësh aktiv me kodet në numrin e prindit. Kështu fëmijët nuk prekin emailin e familjes dhe prindërit e dinë se kush ka çdo llogari.', '- Të dallosh kur është e arsyeshme të përdoret një llogari e përbashkët familjare dhe kur duhen llogari të ndara.
- Të konfigurosh një llogari të përbashkët me fjalëkalim të fortë, verifikim dy-faktorësh dhe pajisje të regjistruara të njohura.
- Të kuptosh pse fjalëkalimi i familjes nuk duhet ruajtur vetëm në telefonin e përbashkët.'),
  ('59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'en', 'One shared account, proper protection', '## When a shared account makes sense

Many families have one tablet or smart TV used by everyone: children play games, parents watch films. Most home devices still have a single account, and that is our main problem. When a child hears what happens on a shared device, they can change the picture quality, open data they should not see, or trigger a price increase.

The dividing line is simple: the fewer rights, the safer. Children should have their own accounts, with their own names and clear limits. Devices used only for video, such as a TV or a speaker, may stay shared, but with no financial information or personal data.

## How to protect the shared account

Even a shared account should be treated like a safe. The password must be long and unpredictable: at least four unrelated random words, or a long passphrase. Do not use a birth date, a family name or a school name, because a child''s friends can find those easily.

Turn on two-factor authentication. If the device does not support it natively, use an authenticator app that generates codes, or receive codes by SMS on the parent''s number. Register only the devices you trust: the parent''s phone, the tablet, the family laptop. The fewer registered devices, the smaller the risk that someone else gets in.

## Where the password should be stored

The first rule of family security: the password should not live only on the shared phone. If the phone is lost, the password must still be safe somewhere else, in a place the parents know. Keep one copy written down in a secure box, not in a notebook that can get wet and not in a photo on a phone.

## Practical example

A family has one tablet for the children. They decide the tablet gets a child account for each of the two children, while the parent''s phone keeps only the shared account for email and banking. The shared account password is a long passphrase, stored in a secure box, and two-factor authentication is on with codes going to the parent''s number. In this way the children never touch the family email, and the parents always know who owns which account.', '- Distinguish when a shared family account makes sense and when separate accounts are needed.
- Configure a shared account with a strong password, two-factor authentication and a known device list.
- Understand why the family password should not be stored only on the shared phone.'),
  ('59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'mk', 'Една заедничка сметка, соодветна заштита', '## Кога има смисла за заедничка сметка

Многу семејства имаат еден таблет или паметен телевизор што го користат сите: децата играат игри, родителите гледаат филмови. Повеќето уреди во домот сè уште имаат една сметка и тоа е нашиот главен проблем. Кога детето слуша што се случува на заедничкиот уред, тоа може да ја смени квалитетот на сликата, да отвори податоци што не треба да ги гледа, или да предизвика зголемување на цената.

Линијата на поделба е едноставна: колку помалку права, толку безбеднее. Децата треба да имаат свои сметки, со свои имиња и me të qarta ограничуarва. Уредите што се користат само за видео, како телевизор или Speaker, можат да останат заеднички, но без никакви финансиски податоци или лични информации.

## Како да се заштити заедничката сметка

Дури и заедничката сметка треба да се третира како сеф. Лозинката мора да биде долга и непредвидива: најмалку четири неповрзани случајни зборови или долга фраза. Не користете датум на раѓање, име на семејството или име на училиштето, бидејќи пријателите на детето лесно ги наоѓаат тие работи.

Вклучете двостепена автентикација. Ако уредот не ја поддржува, користете апликација за автентикација што генерира кодови или примајте кодови преку SMS на бројот на родителот. Регистрирајте само уредите на кои им верувате: телефонот на родителот, таблетот, лаптопот на семејството. Колку помалку регистрирани уреди, толку помал ризик дека некој друг ќе влезе.

## Каде треба да се чува лозинката

Првото правило за семејствената безбедност: лозинката не треба да живее само на заедничкиот телефон. Ако телефонот се изгуби, лозинката мора да биде безбедна и на друго место, кај локација што родителите ја знаат. Чувајте една запишана копија во безбедна кутија, не во тетратка што може да се намокне и не во фотографија на телефон.

## Практичен пример

Едно семејство има еден таблет за децата. Одлучуваат дека таблетот ќе има детска сметка за секое од двете деца, а телефонот на родителот ќе ја чува само заедничката сметка за е-пошта и банкарство. Лозинката на заедничката сметка е долга фраза, чувана во безбедна кутија, а двостепената автентикација е вклучена со кодови што одат на бројот на родителот. Така децата никогаш не допираат е-поштата на семејството, а родителите секогаш знаат чија е која сметка.', '- Да разликувате кога е смисла за заедничка семејна сметка и кога се потребни одделни сметки.
- Да ја конфигурирате заедничката сметка со јака лозинка, двостепена автентикација и листа на познати уреди.
- Да разберете зошто семејната лозинка не треба да се чува само на заедничкиот телефон.'),
  ('4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'sq', 'Ndarja e llogarive brenda familjes', '## Pse llogaria personale e prindit nuk është llogari familjare

Në shumë familje ekziston një llogari e vetme ku prindërit mbajnë emailin, bankën dhe bletjet, ndërsa fëmijët përdorin të njëjtën hyrje në tablet. Problemi nuk është vetëm teknik: fëmija sheh emrat, adresat dhe historikun e bletjeve të prindit, dhe mëson se çdo sjellje e tij lidhet me një llogari që i takon një të rrituri.

Zgjidhja më e thjeshtë është ndarja e qartë: çdo anëtar i familjes ka llogarinë e vet, me emrin e vet. Fëmijët nuk duhet të shohin emailin, bankën ose historikun e bletjeve të prindit. Pajisja e përbashkët mund të mbajë llogari të ndara brenda saj: një profil për secilin fëmijë dhe një profil i veçantë për përdorim të përbashkët.

## Profilet e fëmijëve

Një profil fëmije duhet të jetë i thjeshtë dhe i kufizuar. Bletjet duhet të bllokohen ose të kërkojnë leje të prindit për çdo shumë; reklama dhe përmbajtje për të rriturit duhet të filtruohen; lojërat online dhe bletjet brenda aplikacioneve duhet të kenë kufi kohor. Më mirë pak para se sa shumë: një kufi i lehtë për t''u kuptuar nga fëmija i vogël.

Emri i profilit duhet të jetë emri i fëmijës ose një inicial, jo emri i plotë me mbiemër. Shkaku është thjeshtë që fëmijët shohin reklama ku shfaqen emrat e tyre, dhe çdo emër i plotë rrit shansin për t''u përdorur në asnjë vend tjetër ku është kërkuar të shkruhet emri.

## Kalimi i lehtë ndërmjet profileve

Nëse fëmijët duhet të ndërrojnë profilin vazhdimisht, kjo bëhet shqetësuese dhe i nxit të kërkojnë ndihmë nga prindërit çdo herë. Zgjidhja është një profil ''Familja'' ose ''Guest'' me regjim të kufizuar: hyrje pa kod, pa bletje, me filma dhe lojëra që janë ok për të gjithë, dhe kufi kohor për fëmijët. Kështu hapja e tabletit nuk kërkon çdo herë ndërhyrje të prindit, ndërsa llogaritë e ndara mbeten të sigurta.

## Shembull praktik

Një familje me tre anëtarë ka vendosur: prindërit kanë secilin llogarinë e vet, fëmijët kanë profil me inicial, dhe ekziston një profil i përbashkët pa bletje. Kur fëmija 11 vjeç do një lojë të re, ai e kërkon te prindi, prindi e shqyrton dhe e blen vetë për llogarinë e fëmijës. Asnjë fëmijë nuk sheh historikun e bletjeve të të rriturit, dhe tableti nuk bllokohet në ekranin e profilit.', '- Të ndash llogaritë personale të prindërve nga llogaritë e fëmijëve dhe të kuptosh pse.
- Të përdorësh llogari të fëmijëve me kufi të duhur për bletje dhe përmbajtje.
- Të menaxhosh llogaritë e fëmijëve me kalim të lehtë dhe kontroll të prindit pa i prishur gjërat.'),
  ('4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'en', 'Separating accounts within the family', '## Why a parent''s personal account is not a family account

In many families there is a single account where parents keep email, banking and shopping, while children use the same login on the tablet. The problem is not only technical: the child sees the parents'' names, addresses and purchase history, and learns that every action of theirs is tied to an account that belongs to an adult.

The simplest solution is clear separation: every family member has their own account, under their own name. Children should not see the parent''s email, banking or shopping history. The shared device can hold separate profiles inside it: one profile per child and one separate profile for shared use.

## Children''s profiles

A child profile should be simple and limited. Purchases should be blocked or require parental approval for every amount; ads and adult content should be filtered; in-game purchases and app store spending should have time limits. Better too little than too much: a limit that a small child can actually understand.

The profile name should be the child''s first name or an initial, not a full name with a surname. The reason is simple that children see ads where their names appear, and a full name increases the chance of it being used elsewhere when a name is requested.

## Easy switching between profiles

If children have to switch profiles constantly, it becomes annoying and pushes them to ask parents for help every time. The answer is a ''Family'' or ''Guest'' profile with a restricted setup: sign-in without a passcode, no purchases, movies and games that are fine for everyone, and a time limit for the children. This way opening the tablet does not require parental intervention each time, while the separate accounts stay protected.

## Practical example

A family of three has decided: the parents each have their own account, the children have a profile with an initial, and there is one shared profile with no purchases. When the 11 year old child wants a new game, he asks the parent, the parent reviews it and buys it for the child''s account. No child sees the adults'' purchase history, and the tablet does not get stuck on a profile screen.', '- Separate parents'' personal accounts from children''s accounts and understand why.
- Use children''s accounts with suitable purchase and content limits.
- Manage children''s accounts with easy switching and parental control without breaking things.'),
  ('4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'mk', 'Разделување на сметките во семејството', '## Зошто личната сметка на родителот не е семејна сметка

Во многу семејства постои една сметка каде родителите ги чуваат е-поштата, банкарството и куповините, а децата го користат истиот влез на таблетот. Проблемот не е само технички: детето ги гледа имињата, адресите и историјата на куповините на родителите и учи дека секој негов потег е поврзан со сметка што му припаѓа на возрасен човек.

Најпростото решение е јасна поделба: секој член на семејството има своја сметка, со своето име. Децата не треба да го гледаат е-поштата, банкарството или историјата на куповините на родителот. Заедничкиот уред може да содржи одделни профили во себе: еден профил за секое дете и еден одделен профил за заедничка употреба.

## Детските профили

Детскиот профил треба да биде едноставен и ограничен. Куповините треба да бидат блокирани или да бараат одобрување од родителот за секоја сума; рекламите и содржината за возрасни треба да се филтрираат; куповините во игрите и во апликациите треба да имаат временско ограничување. Подобро малку отколку многу: ограничување што мало дете навистина може да го разбере.

Името на профилот треба да биде име на детето или иницијал, а не целосно име со презиме. Причината е едноставна: децата гледаат реклами каде се појавуваат нивните имиња, а целосното име го зголемува шансата да биде употребено и на друго место кога се бара име.

## Лесно префрлање меѓу профилите

Ако децата мора постојано да се префрлаат меѓу профилите, тоа станува досадно и ги поттикнува секој пат да бараат помош од родителите. Решението е профил ''Семејство'' или ''Guest'' со ограничено поставување: влез без шифра, без куповини, филмови и игри што се во ред за сите и временско ограничување за децата. Така отворањето на таблетот не бара родителска интервенција секој пат, а одделните сметки остануваат заштитени.

## Практичен пример

Семејство од три члена решило: родителите имаат секој своја сметка, децата имаат профил со иницијал, а постои еден заеднички профил без куповини. Кога 11-годишното дете сака нова игра, го праша родителот, родителот ја проверува и ја купува за сметката на детето. Ниту едно дете не ја гледа историјата на куповините на возрасните, а таблетот не се заглавува на екранот за избор на профил.', '- Да ги разделите личните сметки на родителите од детските сметки и да разберете зошто.
- Да користите детски сметки со соодветни ограничувања за куповини и содржина.
- Да ги управувате детските сметки со лесно префрлање и родителска контрола без раселување.'),
  ('48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'sq', 'Telefoni i fëmijës dhe kontrolli prindëror', '## Tri pyetje para se të aktivizoni kontrollin

Kontrolli prindëror është vendim që merret bashkë me fëmijën, jo pas tij. Para se të ndizni diçka, pyesni veten: çfarë problemi po zgjidh kjo, sa do zgjasë, dhe a mund t''i thuhet fëmijës se ekziston? Nëse përgjigjja është ''do ta shoh gjithçka gjithnjë'', s''ka arsye të aktivizohet asgjë.

Kontrolli prindëror ka tri shtylla kryesore. Së pari, koha: kufi ditor për lojëra dhe rrjet social, me orë gjumi të qarta. Së dyti, përmbajtja: filtrim i përmbajtjes së papërshtatshme për moshën dhe bllokim i aplikacioneve që kërkojnë kamerë ose mikrofon pa justifikim të qartë. Së treti, vendndodhja: njoftim i fëmijës kur kërkohet vendndodhja e tij.

## Gjurmimi i vendndodhjes nuk është kontrolli prindëror

Këto janë dy gjëra të ndryshme. Gjurmimi i vendndodhjes është një veçori e telefonit që mund të aktivizohet gjithmonë në sfond, edhe pa asnjë kontroll përmbajtjeje ose kohëje. Ajo jep një histori të plotë të lëvizjeve. Kontrolli prindëror i bazuar në rregulla, nga ana tjetër, vendos kushte të qarta: ku lejohet përdorimi, kur, dhe sa gjatë. Nëse vendndodhja aktivizohet, kërkoni nga fëmija ndryshimin: çdo herë që hapet vendndodhja, fëmija duhet ta ketë të njoftuar, dhe prindi duhet ta ketë të arsyetuar.

## Transparenca është kushti kryesor

Fëmija i ri e kupton shpejt: nëse prindi e sheh gjithçka fshehur, fëmija e kupton, dhe besimi mbetet vetëm në fjalë. Praktika më e mirë është t''i tregosh fëmijës ekranin ku shihesh cilësitë e aktivizuara, t''i kuptosh pse janë aktivizuar dhe të vendosni së bashku rregullat. Kur fëmija arrin moshë ku mund t''i kryejë vetë vendimet, rregullat duhet të shkaktojnë diskutim, jo vetëm ndalesa.

## Shembull praktik

Familja ka dhënë një telefon të vjetër fëmijës 13 vjeç. Vendosin: kufi ditor dy orë për lojëra online, bllokim i aplikacioneve që kërkojnë mikrofon, njoftim kur kërkohet vendndodhja dhe asnjë histori e vazhdueshme vendndodhjeje. Fëmija e di se vendndodhja mund të kërkohet vetëm kur ai nuk përgjigjet pas një ore. Prindërit e tregojnë ekranin e cilësive një herë në muaj, që fëmija t''i shohë rregullat që janë aktive.', '- Të konfigurosh telefonin e fëmijës me kontroll prindëror për vendndodhjen, përmbajtjen dhe kohën.
- Të kuptoshesh ndryshimin midis gjurmimit të vendndodhjes dhe kontrollit prindëror të bazuar në rregulla.
- Të mbash privatësinë e fëmijës edhe kur ndihmon kontrolli prindëror, duke shpjeguar transparencën.'),
  ('48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'en', 'The child''s phone and parental control', '## Three questions before you turn control on

Parental control is a decision taken together with the child, not after them. Before turning anything on, ask yourself: what problem does this solve, how long will it last, and can the child be told it exists? If the answer is ''I want to see everything all the time'', there is no reason to enable anything.

Parental control has three main pillars. First, time: a daily limit for games and social media, with clear bedtime. Second, content: filtering of material unsuitable for the age and blocking of apps that request camera or microphone without clear justification. Third, location: a notification to the child when their location is requested.

## Location tracking is not parental control

These are two different things. Location tracking is a phone feature that can stay on in the background at all times, with no content or time control whatsoever. It gives a full history of movement. Rule-based parental control, on the other hand, sets clear conditions: where use is allowed, when, and for how long. If location is enabled, ask the child for a change: every time location is opened, the child should be notified, and the parent should justify it.

## Transparency is the key condition

A young child learns fast: if the parent watches everything in secret, the child understands, and trust stays only in words. The best practice is to show the child the screen where the settings are visible, explain why each one is on, and set the rules together. When the child reaches an age where they can make their own decisions, rules should trigger discussion, not only blockage.

## Practical example

A family gave an old phone to their 13 year old. They agreed: a two-hour daily limit for online games, blocking of apps that request the microphone, a notification when location is requested, and no continuous location history. The child knows that location can be requested only if he does not answer for an hour. The parents show the settings screen once a month, so the child sees which rules are active.', '- Configure the child''s phone with parental control for location, content and time.
- Understand the difference between location tracking and rule-based parental control.
- Maintain the child''s privacy even when parental control helps, by being transparent.'),
  ('48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'mk', 'Телефонот на детето и родителската контрола', '## Три прашања пред да се вклучи контролата

Родителската контрола е одлука што се зема заедно со детето, не по неа. Пред да вклучите нешто, прашајте се: кој проблем го решава ова, колку долго ќе трае и дали на детето може да му се каже дека постои? Ако одговорот е ''сакам да гледам сè на едно место'', нема причина да се вклучи ништо.

Родителската контрола има три главни столбови. Прво, времето: дневно ограничување за игри и социјални мрежи со јасни часови за спиење. Второ, содржината: филтрирање на содржина несоодветна за возраста и блокирање на апликации што бараат камера или микрофон без јасно оправдание. Трето, локацијата: известување до детето кога се бара неговата локација.

## Следењето на локација не е родителска контрола

Тоа се две различни работи. Следењето на локација е функција на телефонот што може да остане включена во позадина цело време, без никаква контрола на содржина или време. Дава целосна историја на движењето. Родителската контрола базирана на правила, од друга страна, поставува јасни услови: каде е дозволена употребата, кога и колку долго. Ако локацијата е вклучена, побарајте промена од детето: секој пат кога се отвора локацијата, детето треба да биде известено, а родителот да има оправдание.

## Транспарентноста е клучниот услов

Малото дете брзо учи: ако родителот гледа сè тајно, детето го разбира, а довербата останува само зборови. Најдобрата практика е да му ја покажете на детето екранот каде се видливи поставките, да објасните зошто секоја е вклучена и заедно да ги поставите правилата. Кога детето ќе достигне возраст кога може само да одлучува, правилата треба да предизвикуваат разговор, а не само блокирање.

## Практичен пример

Едно семејство му даде стар телефон на своето 13-годишно дете. Се договорија: дневно ограничување од два часа за онлајн игри, блокирање на апликации што бараат микрофон, известување кога се бара локација и без постојана историја на локацијата. Детето зна дека локацијата може да се побара само ако не одговори во рок од еден час. Родителите го покажуваат екранот со поставките еднаш месечно за дато детето да ги види активните правила.', '- Да ја конфигурирате телефонот на детето со родителска контрола за локација, содржина и време.
- Да го разберете разликата меѓу следењето на локација и родителската контрола базирана на правила.
- Да ја зачувате приватноста на детето дури и кога помага родителската контрола, со транспарентност.'),
  ('4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'sq', 'Pajisjet dhe rrënojia në shkollë', '## Dy lloje pajisjesh, dy lloje rregullash

Shkolla ka zakonisht një pajisje të vet që i jep fëmijëve për orë: tablet ose laptop që ruan brenda shkollës dhe punon vetëm në rrënojinë e shkollës. Nga shtëpia fëmija ka pajisjen e vet, atë që kontrolloni ju me kontrollin e prindit. Bëjini dallimin të qartë për fëmijën: pajisja e shtëpisë është e tij, pajisja e shkollës është e shkollës. Kështu nuk prishet besimi mes tij dhe mësuesit.

## Kontrolli i prindit te pajisja personale

Nëse fëmija e përdor telefonin e vet në shkollë, kontrolli i prindit duhet të jeton i aktiv: kufi i orës së përdorimit, filtrim i përmbajtjes së papërshtatshme, bllokim i kontakteve të reja jashtë orarit të mësimit dhe ndalim i shkarkimit të aplikacioneve pa leje. Kontrollet nuk janë kundër fëmijës, por mundësi që të mos ju detyrojnë të themi "jo" pasdite.

## Rrënojia e shkollës dhe VPN-ja

Rrënojia e brendshme e shkollës është zakonisht e filtruar dhe shpesh kalon nëpër një VPN, pra rrënoji virtuale të sigurt, që shifron trafikun. Kjo do të thotë se pajisja e fëmijës mbrohet edhe jashtë shkollës, kur lidhet me rrënojinë publike. Pyetni administratorin e shkollës nëse VPN-ja përfshin edhe pajisjet personale dhe çfarë lloj filtrash përdoret.

## Shembull praktik

Fëmija 13 vjeç tregon se në oborr gjet një pikë Wi-Fi me emër "Free WiFi" që nuk kërkonte fjalëkalim. Mos e lidhni menjëherë. Kërkoni nga administratori: a është ky rrënojë zyrtar i shkollës? Pastaj aktivizoni filtrin e duhur, kontrolloni historikun dhe mësojeni fëmijën të mos lidhet me rrënoji pa emër të shkollës.

## Përgjegjësia për pajisjen

Mësuesi nuk sheh çfarë bën fëmija në telefonin personal, prandaj edhe mbrojtja e rrënojisë së shkollës nuk mbulon atë që ndodh jashtë saj. Kontrolli i prindit mbetet mbrojtja kryesore gjatë orarit të mësimit, kur telefoni është në xhep.', '- Të dalloni pajisjen personale të fëmijës nga pajisja e shkollës dhe rrënojia publike
- Të vendosni kontrollin e prindit në pajisjen që fëmija përdor në shkollë
- Të merrni masa të thjeshta kur fëmija lidhet me rrënoji të huaja'),
  ('4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'en', 'Devices and Networks at School', '## Two Kinds of Devices, Two Kinds of Rules

The school usually has one device of its own for class: a tablet or a laptop that stays inside the school and works only on the school network. At home the child has their own device, the one you control with parental controls. Make the difference clear for the child: the home device is theirs, the school device belongs to the school. That way the trust between the child and the teacher is not damaged.

## Parental Controls on the Personal Device

If the child uses their own phone at school, parental controls should be active: a limit on usage time, filtering of unsuitable content, blocking of new contacts outside lesson hours and a ban on installing apps without permission. Controls are not against the child; they spare you from saying "no" every afternoon.

## The School Network and the VPN

The school''s internal network is usually filtered and often runs through a VPN, a virtual private network, which encrypts the traffic. That means the child''s device is protected even outside school, when it joins a public network. Ask the school administrator whether the VPN also covers personal devices and what kinds of filters are used.

## A Practical Example

A thirteen-year-old reports that in the schoolyard they found a Wi-Fi spot named "Free WiFi" with no password. Do not connect straight away. Ask the administrator: is this the official school network? Then switch on the right filter, check the history and teach the child not to join networks without the school name.

## Whose Responsibility the Device Is

The teacher cannot see what the child does on a personal phone, so the protection of the school network does not cover what happens outside it. Parental controls remain the main protection during lesson time, when the phone is in the child''s pocket.', '- Tell apart the child''s personal device from the school device and from public networks
- Set parental controls on the device the child uses at school
- Take simple steps when the child connects to unknown networks'),
  ('4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'mk', 'Уредите и мрежите во училиштето', '## Две врсти уреди, две врсти правила

Училиштето обично има сопствен уред што им го дава на децата за час: таблет или лаптоп кој се чува во училиштето и работи само на училишната мрежа. Од дома детето го има својот уред, оној кој го контролирате вие со родителската контрола. Направете ја разликата јасна за детето: уредот од дома е негов, уредот од училиштето е на училиштето. Така не се ранува довербата меѓу него и наставникот.

## Родителска контрола на личниот уред

Ако детето го користи својот телефон во училиштето, родителската контрола треба да е активна: ограничување на времето на користење, филтрирање на несоодветна содржина, блокирање на нови контакти надвор од часот и забрана за преземање апликации без дозвола. Контролите не се против детето, туку можност да не ви се наметне да кажете „не“ попладне.

## Училишната мрежа и VPN

Внатрешната мрежа на училиштето обично е филтрирана и често мина низ VPN, односно виртуелна приватна мрежа, која го шифрира сообраќанието. Тоа значи дека уредот на детето е заштитен и надвор од училиштето, кога се поврзува со јавна мрежа. Прашајте го администраторот дали VPN-от важи и за личните уреди и какви филтри се користат.

## Практичен пример

Тринаесетгодишно дете раскажува дека во дворот најде Wi-Fi со име „Free WiFi“ што не барало лозинка. Не се поврзувајте веднаш. Побарајте од администраторот: дали ова е официјална мрежа на училиштето? Потоа вклучете го соодветниот филтер, проверете ја историјата и научете го дететото да не се поврзува на мрежа без името на училиштето.

## Одговорност за уредот

Наставникот не гледа што прави детето на личниот телефон, затоа и заштитата на училишната мрежа не го покрива тоа што се случува надвор од неа. Родителската контрола останува главна заштита за време на часот, кога телефонот е во џеб.', '- Да ги разликувате личниот уред на дететото од училишниот уред и од јавните мрежи
- Да поставите родителска контрола на уредот што го користи дететото во училиштето
- Да преземете едноставни мерки кога дететото се поврзува со непознати мрежи'),
  ('53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'sq', 'Mësuesi dhe rregullat e klasës', '## Rregullat e klasës dhe rregullat e shtëpisë

Në shtëpi vendosni ju. Në klasë vendos mësuesi, por me rregull që nxënësit e dinë: telefoni në kuti, jo në klasë; ndërrimi i faqes bëhet vetëm me leje; nëse ndodh diçka në internet, nuk u thuhet shokëve për të qëlluar. Kur fëmija vjen me një histori nga klasa, mos e kundërto menjëherë rregullin e shkollës. Pyetni: "Çfarë tha mësuesja që mund të bëhet me telefonin?" Kështu mësuesi shihet si i besuar, jo si kundërshtar i prindit.

## Si e shpjegon mësuesi pa frikësuese

Mësuesit e mirë nuk përdorin kërcënime si "do ta heq telefonin përgjithmonë". Përdorin arsye që fëmija i kupton: "Telefoni e shpërqendron vëmendjen, prandaj mbahet jashtë gjatë orës." Nëse mësuesi e shpjegon kështu, mos e minoni me "nuk ka të drejtë", por përkraheni. Fëmija mëson se rregulli vjen nga një arsye, jo nga zëri i të rriturit.

## Pyetjet për takimin me mësuesin

Në takim kërkoni përgjigje konkrete: sa orë në ditë përdoret telefoni në klasë, çfarë bëhet me filtrin e internetit në pajisjet e shkollës, a ka raste kur fëmijët mund ta përdorin telefonin dhe si njoftohen prindët për një rast problematik. Pyetni edhe: "Me cilin kanal zyrtar mund të lidhem jashtë orarit?" Kjo pyetje kursen shumë stres të mëvonshëm.

## Shembull praktik

Fëmija 11 vjeç vjen i dëshënguruar: "Mësuesja i tha çdo ditë se telefoni është ndalesh." Në vend që të thoni "të kërkoj leje", pyetni: "A e kuptove pse e tha?" Nëse fëmija thatë "sepse na pengon të mësojmë", atëherë rregulli ka arsye dhe fëmija e pranon. Nëse jo, bashkë me mësuesen gjeni një shembull që i përshtatet moshës së tij.', '- Të kuptoni pse rregullat e klasës janë të ndryshme nga ato të shtëpisë
- Të diskutoni rregullin e telefonit në orë pa e kthyer mësuesin në kontrollues
- Të përgatitni pyetje konkrete për takimin me mësuesin'),
  ('53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'en', 'The Teacher and the Class Rules', '## Class Rules and Home Rules

At home you decide. In the classroom the teacher decides, but with rules the students know: phone in the bag, not on the desk; page changes only with permission; if something happens online it is not repeated to classmates for laughs. When the child comes home with a story from class, do not contradict the school rule straight away. Ask: "What did the teacher say about the phone?" That way the teacher is seen as someone to trust, not as an opponent of the parent.

## How the Teacher Explains Without Scaring

Good teachers do not use threats like "I will take the phone away for good". They give reasons the child understands: "Phones break attention, so they stay out during the lesson." If the teacher explains it that way, do not undermine it with "she has no right", support it instead. The child learns that a rule comes from a reason, not from an adult''s raised voice.

## Questions for the Meeting with the Teacher

At the meeting ask for concrete answers: how many hours a day phones are used in class, what happens with the internet filter on the school devices, whether there are moments when children may use their phone, and how parents are notified about a problematic case. Ask also: "Which official channel can I use outside school hours?" That one question saves a lot of later stress.

## A Practical Example

An eleven-year-old comes home upset: "The teacher says every day that phones are forbidden." Instead of saying "I will ask for permission", ask: "Did you understand why she said it?" If the child answers "because they stop us learning", the rule has a reason and the child accepts it. If not, find together with the teacher an example that fits the child''s age.', '- Understand why class rules differ from the rules at home
- Discuss the phone rule in class without turning the teacher into a controller
- Prepare concrete questions for the meeting with the teacher'),
  ('53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'mk', 'Наставникот и правилата во одделението', '## Правилата во одделението и правилата дома

Дома решавате вие. Во одделението решава наставникот, но со правила што учениците ги знаат: телефонот во ранец, не на маса; менувањето на страници само со дозвола; ако се случи нешто на интернет, тоа не се раскажува на соучениците за потсмевање. Кога дететото доаѓа дома со приказно од часот, веднаш не противречете на правилото на училиштето. Прашајте: „Што рече наставничката за телефонот?“ Така наставникот се гледа како доверлив, а не како противник на родителот.

## Како наставникот го објаснува без страв

Добрите наставници не користат закани како „ќе го одземам телефонот засекогаш“. Даваат причини што дететото ги разбира: „Телефоните ја растат вниманието, затоа остануваат надвор за време на часот.“ Ако наставникот го објаснува тоа, не го поткопувајте со „нема право“, напротив, поддржете го. Дететото учи дека правилото доаѓа од причина, а не од повишен глас на возрасниот.

## Прашања за состанокот со наставникот

На состанокот барајте конкретни одговори: колку часа дневно се користи телефонот во одделението, што се случува со филтерот на интернетот на училишните уреди, дали има случаи кога децата можат да го користат телефонот и како се известуваат родителите за проблематичен случај. Прашајте и: „По кој официјален канал можам да се поврзам надвор од работното време?“ Ова едно прашање штети многу подоцнешен стрес.

## Практичен пример

Единаесетгодишно дете доаѓа дома загрижено: „Наставничката секој ден вели дека телефоните се забранети.“ Наместо да кажете „ќе побарам дозвола“, прашајте: „Разбра ли зошто го рече?“ Ако дететото одговори „затоа што нè заглушуваат“, правилото има причина и дететото го прифаќа. Ако не, заедно со наставничката најдете пример што му одговара на возраста.', '- Да разберете зошто правилата во одделението се различни од оние дома
- Да го разговарате правилото за телефон во час без наставникот да го претворите во контролор
- Да подготвите конкретни прашања за состанокот со наставникот'),
  ('182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'sq', 'Komunikimi dhe incidentet në shkollë', '## Kush lajmërohet dhe si

Çdo shkollë ka një kanal zyrtar: faqe elektronike, grup për prindërit, numër telefoni të sekretariatit ose takim të rregullt me mësuesen. Për gjëra që kërkojnë veprim, përdorni këtë kanal dhe kërkoni përgjigje të shkruar, që të mbetet shënim. Nuk është e nevojshme të filloni nga grupi i klasës, ku mesazhet shkojnë shumë herë dhe njerëzit reagojnë me emocione.

## Kur lajmëroheni menjëherë

Njoftoni mësuesen ose administratorin menjëherë nëse fëmija ka qenë i frikësuar, nëse mesazhi përmban foto ose emra, nëse dikush kërkon të takohet jashtë, ose nëse ndodhi gjë reale jashtë internetit. Mos prisni takimin e javës tjetër.

## Mesazhi që përhapet në grupin e klasës

Nëse një mesazh qytetër ose i turpshëm del në grupin e klasës, vepro brenda orarit të shkollës: njoftoni mësuesen, ruajni një screenshot me emrin e grupit dhe orën, dhe mos e përsëriteni mesazhin për miqtë. Mësuesja e ndalon qëdaljen, prindët mund të kërkojnë heqje nga administratori i platformës.

## Shënimi që ruan të dhënat

Mbani një shënim të shkurtër me datë, kohë, çfarë ndodhi, kush ishte i njoftuar dhe çfarë u bë. Ky shënim nuk është për të ngritur çështje, por për të parë modelin: nëse problemet përsëriten, mësuesja dhe administratori kanë material për të vepruar.

## Përgjegjësia e përbashkët

Asnjëra palë nuk e mban vetëm përgjegjësinë. Familia mëson rregullat dhe dëgjon fëmijën; shkolla mban rrënojën e sigurt dhe reagues; të dyja bashkë përcaktojnë kufijtë. Marrëveshja e qartë e shkruar, si "njoftim për çdo rast problematik brenda ditës", i mbron të dyja palët.', '- Të përdorni kanalin zyrtar për takime me mësuesin dhe të ruani prova
- Të veproni brenda orarit të shkollës kur përhapet një mesazh në grupin e klasës
- Të ndarë përgjegjësinë e përbashkët midis familjes dhe shkollës'),
  ('182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'en', 'Communication and Incidents at School', '## Who to Contact and How

Every school has an official channel: a web page, a parents'' group, a phone number at the office or a regular meeting with the teacher. For things that need action, use that channel and ask for a written answer, so a record is kept. There is no need to start in the class group, where messages travel many times over and people react with emotions.

## When to Notify Straight Away

Notify the teacher or the administrator immediately if the child has been frightened, if a message contains photos or names, if someone asks to meet outside school, or if something real happened beyond the internet. Do not wait for next week''s meeting.

## A Message Spreading in the Class Group

If an unkind or embarrassing message appears in the class group, act within school hours: inform the teacher, keep a screenshot with the name of the group and the time, and do not repeat the message to friends. The teacher can stop the spread, and parents can ask the platform administrator to remove the content.

## The Note That Keeps the Record

Keep a short note with the date, the time, what happened, who was informed and what was done. This note is not about building a case; it is about spotting the pattern: if problems repeat, the teacher and the administrator have material to act on.

## Shared Responsibility

Neither side carries the responsibility alone. The family teaches the rules and listens to the child; the school keeps a safe and working network; both set the limits together. A clear written agreement, such as "notice for every problematic case within the same day", protects both sides.', '- Use the official channel to talk to the teacher and keep evidence
- Act within school hours when a message spreads in the class group
- Share the responsibility between the family and the school'),
  ('182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'mk', 'Комуникација и инциденти во училиштето', '## Кому сејавувате и како

Секој училиште има официјален канал: веб страница, група за родители, телефонски број во канцеларијата или редовен состанок со наставникот. За работи што бараат дејствие, корист го тој канал и барајте писмен одговор, за да остане запис. Нема потреба да почнете од групниот разговор на одделението, каде пораките патуваат многу пати и луѓето реагираат со емоции.

## Кога да се известите веднаш

Известете ги наставничката или администраторот веднаш ако дететото било исплашено, ако пораката содржи фотографии или име, ако некој побара средба надвор од училиштето, или ако се случило нешто вистинско надвор од интернетот. Не чекајте состанок во следната недела.

## Порака што се шири во групниот разговор

Ако во групниот разговор на одделението се појави непристојна или срамна порака, дејствувајте во работното време: известете ја наставничката, чувајте слика од екран со името на групата и времето, и не ја повторувайте пораката на пријателите. Наставничката може да ја запре ширењето, а родителите можат да побараат отстранување од администраторот на платформата.

## Белешката што го чува записот

Водете кратка белешка со датумот, времето, што се случило, кој беше известен и што беше направено. Таа белешка не е за да се полага обвинение, туку за да се забележи моделот: ако проблемите се повторуваат, наставничката и администраторот имаат материјал за дејствување.

## Заедничка одговорност

Ниту една страна не ја носи самата одговорноста. Семејството ги учи правилата и го слуша дететото; училиштето одржува безбедна и исправна мрежа; двете заедно ги одредуваат границите. Јасна писмена спогодба, како „известување за секој проблематичен случај во истиот ден“, ги штити двете страни.', '- Да го користите официјалниот канал за разговори со наставникот и да чувате докази
- Да дејствувате во работното време кога порака се шири во групниот разговор на одделението
- Да ја споделите одговорноста меѓу семејството и училиштето'),
  ('cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'sq', 'Biseda e parë rreth sigurisë online', '## Pse biseda e parë ka rëndësi

Biseda e parë rreth sigurisë online nuk është një paralajmërëm dhe as një listë ndalesash. Është momenti kur fëmija mëson se mund të të thotë diçka pa u ndier i akuzuar, dhe kur ti mëson se siguria nuk është vetëm punë e fëmijës. Fëmijët e vegjël nuk mendojnë në terma të rrezikut abstrakt; ata mendojnë në persona, në histori dhe në gjëra që i ndodhin atij ose shokëve të tyre.

## Kur dhe ku ta filloni

Zgjidhni një moment që fëmija është i qetë dhe i disponueshëm, jo i lodhur pas lojës dhe jo në mes të diçkaje tjetër. Shpesh më mirë nuk është tryezë e klasës por parkingu pas shkollës ose një shëtitje. Fillojuni duke pyetur, jo duke paralajmëruar: "Sa miq ke tani në internet?" Fëmija do të jetë i gatshëm të flasë për miqtë, jo për rreziqet.

## Tre rregulla të thjeshta

Dëgjo deri në fund para se të korrigjoni ose këshilloni. Mos akuso fëmijën me "pse e ke bërë këtë?", por pyes "si shkoi ajo çfarë ndodhi?" Kjo nuk e prish moralin, e kthen në problem që zgjidhet bashkë.

## Shembull praktik

Fëmija 11 vjeç thotë: "Miku im më dërgoi një video që më trembi." Në vend që të thoni "kërko vetë, pse dëgjon vetëm këtë", pyesni: "A ke provuar t''i thuash që nuk të pëlqen?" Pastaj shpjegoni se çdo video që të prek në mënyrë të çuditshme mund të dërgohet edhe në grupe të tjera, dhe se fjalët "jo" dhe "ndalo" janë të vështira kur dikush të detyron.

## Nuk është vetëm biseda

Biseda e parë është vetëm fillimi. Gjuha e sigurisë ndërtohet gjatë muajve të ardhshëm, në çdo bisedë të shkurtër mbi një gjë që fëmija ka parë.', '- Të filloni bisedën e parë për sigurinë online pa i trembur fëmijën ose veten
- Të zgjidhni kohën dhe vendin e duhur për këtë bisedë
- Të përdorni tre rregulla të thjeshta: dëgjo, mos akuso, lër pyetje'),
  ('cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'en', 'The First Talk About Online Safety', '## Why the First Talk Matters

The first conversation about online safety is not a warning and not a list of bans. It is the moment when the child learns they can tell you something without feeling accused, and when you learn that safety is not only the child''s job. Young children do not think in terms of abstract risk; they think in people, in stories, and in things that happen to them or to their friends.

## When and Where to Start

Pick a moment when the child is calm and available, not tired after playing and not in the middle of something. Often it is not the dinner table but the walk home from school. Start with a question, not a warning: "How many friends do you have online right now?" The child will be ready to talk about friends, not about dangers.

## Three Simple Rules

Listen until the end before you correct or advise. Do not accuse the child with "why did you do that?", but ask "how did that go?" This does not damage trust; it turns the problem into one you solve together.

## A Practical Example

An eleven-year-old says: "My friend sent me a video that scared me badly." Instead of saying "handle it yourself, why do you watch that stuff", ask: "Have you tried telling him you don''t like it?" Then explain that any video which upset you strangely can also be sent to other groups, and that "no" and "stop" are hard words when someone pushes you.

## It Is Not Only One Talk

The first conversation is only the beginning. The language of safety is built over the coming months, in every short conversation about one thing the child has seen.', '- Start the first online safety conversation without scaring the child or yourself
- Choose the right time and place for this conversation
- Apply three simple rules: listen, do not accuse, ask questions'),
  ('cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'mk', 'Првиот разговор за онлајн безбедност', '## Зошто е важен првиот разговор

Првиот разговор за онлајн безбедност не е предупредување и не е список на забрани. Тоа е моментот кога детето учи дека може да каже нешто без да се почувствува обвинето, и кога вие учи дека безбедноста не е само работа на детето. Малите деца не мислат во апстрактни термини на ризик; тие мислат во луѓе, во приказни и во работи што им се случуваат ним или на нивните другови.

## Кога и каде да започнете

Изберете момент кога детето е спокојно и расположено, не уморно по игра и не на средина на нешто. Често не е трпазата за вечера, туку патот од училиште. Почнете со прашање, не со предупредување: "Колку пријатели имаш сега на интернет?" Детето ќе биде подготвено да зборува за пријателите, не за опасностите.

## Три едноставни правила

Слушајте до крај пред да поправувате или советувате. Не го обвинувајте детето со "зошто го направи тоа?", туку прашајте "како помина тоа?" Така не се ранува довербата; проблемот станува заеднички.

## Практичен пример

Единаесетгодишно дете вели: "Пријателот ми испрати видео што ме исплаши многу." Наместо да кажете "справи се сам, зошто гледаш такво нешто", прашајте: "Дали си пробал да му кажеш дека не ти се допаѓа?" Потоа објаснете дека секое видео што веќе нервоира може да се испрати и во други групи, и дека зборовите "не" и "стоп" се тешки кога некој те притиска.

## Не е само еден разговор

Првиот разговор е само почеток. Јазикот на безбедноста се гради со месеците, во секој краток разговор за една работа што детето ја забележало.', '- Да започнете првиот разговор за онлајн безбедност без да го исплашите детето или себе си
- Да го изберете вистинското време и место за разговорот
- Да примените три едноставни правила: слушајте, не обвинувајте, поставувајте прашања'),
  ('1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'sq', 'Kur fëmija të thotë diçka që i ka ngjarur', '## Vërtetë merrje e lajmit

Kur fëmija të thotë diçka që i ka ngjarur, ka një dëshirë të madhe për të pyetur "sa herë", "çfarë ke bërë ti" dhe "pse nuk më ke thënë më herët". Të gjitha këto pyetje i tregojnë fëmijës se kjo do të bëhet akuzë. Në vend të tyre filloni me dy pyetje të thjeshta: "A je i mirë tani?" dhe "Më trego me pak fjalë se çfarë ndodhi." Kjo i jep fëmijës hapësirë të rendisë vetë historinë.

## Shmangni ndarjen e fajit

Mund të duket e drejtë të përdorni fjalët "kush e bëri?" për të gjetur fajtorin. Por fëmija i dëshmohet mbi sjelljen e vet, jo mbi shkrimin e fëmijës që ndodhi. Pyetni "si duket kjo nga ana e saj" dhe "çfarë i thoshe". Kjo ju jep informacion pa e kthyer në gjyq.

## Tregoni që nuk është vetëm faj i tij

Fëmijët shpesh heshtin sepse mendojnë se i keqkësu vetëm. Themja "nuk është faj yt për gjërat që të bëjnë të tjerë" është një nga gjërat më të rëndësishme që mund të thoni. Më pas, punoni së bashku: çfarë mund të bëhet nesër, cila rregull i ndryshon.

## Shembull praktik

Fëmija 13 vjeç tregon se dikush në klasë i ka dërguar mesazh të turpshëm në grup. Fëmija nuk i ka përgjigjur mesazhit por ka bërë screenshot. Vendimi i mirë është: ruajeni provën, ndaloni që të përsëritet, njoftoni mësuesin ose prindin e klasës me ton qëndrimi, dhe merrni një plan veprimi. Mos kërkoni të gjeni më shumë fajtorë, sepse çdo mesazh i ri mund të kthejë në shtëpi.

## Çfarë bëhet pas

Pas ngjarjes vijnë tri hapa: të siguroheni që fëmija është i sigurt, të ndalohet përsëritja, dhe të mësohet një mënyrë e re për t''u përballur. Për të rriturit e rëndësishme është edhe pasincidentit: mos e ndërtoni narrativën e ''fajtorit të madh'' që e kthen fëmijën në viktimë.', '- Të dëgjoni pa panik dhe pa dyshim të menjëhershëm
- Të bëni pyetje të qarta pa i detyruar fëmijën të dëshmojë
- Të vendosni hap pas hap çfarë ndodh më pas: ndalim, raport, rikuperim'),
  ('1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'en', 'When Your Child Tells You Something Happened', '## Receiving the News

When a child tells you something happened to them, there is a strong urge to ask "how many times", "what did you do" and "why didn''t you tell me sooner". All of these questions tell the child it will become an accusation. Instead start with two simple questions: "Are you okay right now?" and "Tell me in a few words what happened." That gives the child room to put their own version of the story in order.

## Avoid Blame-Sharing

It may seem right to use the words "who did it" to find the culprit. But the child will testify about their own behaviour, not about the child who did it. Ask "how does it look from her side" and "what did she say to you". That gives you information without turning it into a trial.

## Show It Is Not Only Their Fault

Children often go quiet because they assume they are to blame. The sentence "what other people did to you is not your fault" is one of the most important things you can say. Then work together: what can be done tomorrow, which rule changes.

## A Practical Example

A thirteen-year-old reports that someone in the class sent an embarrassing message in the group chat. The child did not reply but took a screenshot. The good decision is: keep the evidence, stop it from repeating, inform the teacher or the class parent with a steady tone, and set up a plan. Do not look for more culprits because every second new message can come back to you.

## What Comes After

After the event come three steps: make sure the child is safe, stop the repetition, and teach a new way to cope. For the grown-ups, what matters after the incident is also to avoid building a ''big villain'' story that turns the child back into a victim.', '- Listen without panic and without immediate suspicion
- Ask clear questions without forcing the child to testify
- Decide step by step what happens next: block, report, recover'),
  ('1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'mk', 'Кога дететото ви кажува дека му се случило нешто', '## Примање на вестата

Кога дететото ви кажува дека му се случило нешто, се јавува жаката потреба да прашате „колку пати“, „што направи ти“ и „зошто не ми кажа порано“. Сите овие прашања му покажуваат на детето дека тоа ќе стане обвинување. Наместо тоа, започнете со два едноставни прашања: „Дали си добро сега?“ и „Кажи ми со неколку зборови што се случи“. Така му давате простор на дететото да ја среди сопствената верзија на приказното.

## Избегнувајте делење на вината

Може да изгледа правилно да ги користите зборовите „кој го направи“ за да го најдете виновникот. Но детето ќе сведочи за своето однесување, а не за детето што го направило. Прашајте „како тоа изгледа од нејзина страна“ и „што ти рече“. Така добивате информации без да претворите се во судење.

## Покажете дека не е само негова вина

Децата често молчат затоа што мислат дека се виновни. Реченицата „тоа што правеа другите не е твоја вина“ е една од најважните работи што можете да ја кажете. Потоа работете заедно: што може да се стори утре, кое правило се менува.

## Практичен пример

Тринаесетгодишно дете раскажува дека некој во одделението испратил срамна порака во групниот разговор. Детето не одговорило, но направило слика. Добрата одлука е: чувајте го доказот, спречете го повторувањето, известете го наставникот или родителот на одделението со рамнотежен тон, и договорете план. Не барајте уште виновници, за секоја втора нова порака може да ви се врати.

## Што следува потоа

По настанот следуваат три чекори: погрижете се дететото да е безбедно, застане повторувањето, и научете нов начин за справување. За возрасните е важно и по инцидентот: не градете приказна за „големиот злодеј“ што го враќа детето во положба на жртва.', '- Да слушате без паника и без моментално недоверство
- Да поставувате јасни прашања без да го принудувате детето да сведочи
- Да одлучувате постепено што следува: блокирај, пријави, опорави'),
  ('b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'sq', 'Rregullat e familjes që ndryshojnë me kohë', '## Pse ndryshojnë rregullat

Rregullat e familjes nuk janë vendime të fiksuara; janë një mënyrë pune që rritet së bashku me fëmijën. Një fëmijë gjashtë vjeç nuk ka pse të ketë rregull për ngarkim të baterisë, sepse nuk ka pse të merret me telefon. Dy vjeç më vonë, po, ka, sepse kërkesa ka ndryshuar. Nëse e shpjegoni këtë ndryshim, fëmija nuk e sheh si "së tani më thotë nëna" por si hap të ri të besimit.

## Rregullat që ndryshojnë më shpesh

Shembuj tipikë janë: kufiri i kohës së lojës, kush mund të videoqërohet, çfarë ndodh nëse dikush kërkon të takohet jashtë, si raportohet një shqetsim në klasë. Rregullat ndryshojnë edhe sepse ndryshojnë vetë rreziqet: një fëmijë 8 vjeç ka më pak kontroll mbi kontaktet e reja se sa ka një 15 vjeç.

## Ngjyrat dhe analogjitë

Ngjyrat janë gjuhë e thjeshtë që fëmijët e kuptojnë shpejt. E kuqe = ndalohet, e verdhë = kujdes, e gjelbër = mund ta bësh. Analogjia me rregullat e lojës funksionon mirë: edhe në lojë, dalja jashtë kufijit të fushës të bën të humbësh pikë, nuk ndodh thjesht vetëm.

## Shembull praktik

Fëmija 12 vjeç thërret shokun për një lojë online pas orës 22.00. Në vend që ta ndaloni me zë të lartë, provoni: "E kuqe është zona ku nuk luajmë. Ku do ta vendosim këtë natë?" Sugjeroni një orë të fiksuar që i përshtatet të dyve, shkruani rregullin në një fletë poshtë orarit, dhe vendosni një rikontroll të vogël një herë në javë.

## Si shpallet një rregull i ri

Tri elemente: vendim i përbashkët, moment i qartë, dhe një rikontroll i lehtë. Mos e shpallni rregullin si ndryshim të papritur. Më mirë të themi: "tani që je më i madh, po e zgjerojmë zonën tënde; ja çfarë ndryshon dhe çfarë mbetet njësoj". Rregullat që ndryshojnë me sukses janë ata që fëmija i sheh, i kupton dhe i zbaton vetë.', '- Të dalloni rregullat që ndryshojnë me moshën dhe arsyet pse ndryshojnë
- Të përdorni ngjyra dhe analogji për të shpjeguar rregullat pa frikë
- Të shpallni një rregull të ri me ritual të thjeshtë dhe të matshëm'),
  ('b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'en', 'Family Rules That Change Over Time', '## Why Rules Change

Family rules are not fixed decisions; they are a way of working that grows with the child. A six-year-old has no reason to have a rule about charging the battery, because there is no reason to be dealing with a phone. Two years later there is, because the requirement has changed. If you explain that shift, the child does not hear "now my mum says no" but a new level of trust.

## Rules That Change Most Often

Typical examples are: the limit on play time, who may be video-called, what happens if someone asks to meet offline, how a worry at school gets reported. Rules also change because the risks change: an eight-year-old has less control over new contacts than a fifteen-year-old does.

## Colours and Analogies

Colours are a simple language children grasp fast. Red = forbidden, yellow = be careful, green = you may do it. The sports analogy works well: in a game too, stepping out of the field boundary makes you lose points, it does not just happen on its own.

## A Practical Example

A twelve-year-old calls a friend for an online game after 10 p.m. Instead of refusing loudly, try: "Red is the zone where we don''t play. Where shall we put it tonight?" Suggest a fixed time that suits you both, write the rule on a slip under the schedule, and set one small check-in per week.

## How to Announce a New Rule

Three elements: a joint decision, a clear moment, and an easy review. Do not announce a rule as a surprise. Better to say: "now that you are older, we are extending your zone; here is what changes and what stays the same". Rules that change successfully are the ones the child sees, understands and applies by themselves.', '- Tell apart the rules that change with age and understand why they change
- Use colours and analogies to explain rules without scaring
- Announce a new rule with a simple, respectful ritual'),
  ('b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'mk', 'Семејни правила што се менуваат со текот на времето', '## Зошто се менуваат правилата

Семејните правила не се фиксни одлуки; тие се начин на работа што расте заедно со детето. Шестгодишно дете нема зошто да има правило за полнење на батеријата, бидејќи нема зошто да се занимава со телефон. Две години подоцна има, бидејќи барањето се променило. Ако ја објасните таа промена, дететото не слуша „сега мамата кажува не“, туку ново ниво на доверба.

## Правилата што најчесто се менуваат

Типични примери се: ограничувањето на времето за игра, кој смее да биде повикан преку видео, што се случува ако некој побара средба надвор, како се пријавува загриженост во училиштето. Правилата се менуваат и затоа што се менуваат ризиците: осумгодишно дете има помалку контрола над новите контакти од петнаесетгодишно.

## Бои и аналогии

Боите се едноставен јазик кој децата брзо го разбираат. Црвено = забрането, жолто = внимателно, зелено = смееш. Аналогијата со спортот добро функционира: и во играта, излегувањето надвор од границите на теренот носи изгубени поени, тоа не се случува само од себе.

## Практичен пример

Дванаесетгодишно дете го повикува пријател за онлајн игра по 22 часот. Наместо да одбиете гласно, обидете се: „Црвено е зоната каде што не играме. Каде да ја ставиме оваа вечер?“ Предложете фиксиран час што им одговара на двајцата, запишете го правилото на листче под распоредот и поставете една мала проверка неделно.

## Како се прогласува ново правило

Три елементи: заедничка одлука, јасен момент и лесна проверка. Не го прогласувајте правилото како изненадување. Подобрано е да кажете: „сега кога си поголем, го прошируваме твоето подрачје; еве што се менува и што останува исто“. Правилата што успешно се менуваат се оние што дететото ги гледа, ги разбира и ги применува само.', '- Да ги разликувате правилата што се менуваат со возраста и зошто се менуваат
- Да користите бои и аналогии за да ги објасните правилата без страв
- Да прогласите ново правило со едноставен и почитуван ритуал')
) as v(lesson_id, lang, title, body_md, objectives_md)
on conflict (lesson_id, lang) do update
  set title         = excluded.title,
      body_md       = excluded.body_md,
      objectives_md = excluded.objectives_md,
      updated_at    = now();

-- ------------------------------------------------------------- quiz_questions
insert into public.quiz_questions (id, lesson_id, type, sort_order, points)
select v.id, v.lesson_id, v.type, v.sort_order, v.points
from (values
  ('bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, '6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'single', 1, 10),
  ('6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, '6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'multi', 2, 10),
  ('f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, '6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'scenario', 3, 10),
  ('eaca1f25-bdec-5748-8fa1-e3b955380c5b'::uuid, '6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'true_false', 4, 10),
  ('8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, '6c93b280-4226-5a04-a5b0-bd7ebbfb6b44'::uuid, 'single', 5, 10),
  ('0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, 'ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'single', 1, 10),
  ('63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, 'ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'multi', 2, 10),
  ('3432436a-af13-5d1d-912e-570fce77a1da'::uuid, 'ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'scenario', 3, 10),
  ('876e0d79-1256-59e4-99fc-ead7546b9310'::uuid, 'ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'true_false', 4, 10),
  ('d8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, 'ebc556b7-2d4c-5356-aa81-9815da39c0a9'::uuid, 'single', 5, 10),
  ('85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, '8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'single', 1, 10),
  ('da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, '8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'multi', 2, 10),
  ('6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, '8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'scenario', 3, 10),
  ('40f1af96-b3bc-5c0a-95ae-ff8cb794b4ea'::uuid, '8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'true_false', 4, 10),
  ('ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, '8809a692-8dbc-5141-8f75-caa0e9a63449'::uuid, 'single', 5, 10),
  ('6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, '59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'single', 1, 10),
  ('968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, '59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'multi', 2, 10),
  ('41f54893-94ad-5995-8463-cc4e2e746606'::uuid, '59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'scenario', 3, 10),
  ('ba5a0ca2-5115-5df7-9a18-03054501153a'::uuid, '59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'true_false', 4, 10),
  ('4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, '59a7c535-072c-5d71-b1a1-16267f28b508'::uuid, 'single', 5, 10),
  ('93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, '4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'single', 1, 10),
  ('fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, '4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'multi', 2, 10),
  ('d5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, '4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'scenario', 3, 10),
  ('5238569e-6fcf-5704-b7b4-573892ddf443'::uuid, '4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'true_false', 4, 10),
  ('cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, '4846e6a5-e4ea-53fa-8e50-7c143d90c767'::uuid, 'single', 5, 10),
  ('253a5334-b496-5aeb-8543-4adf670a2322'::uuid, '48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'single', 1, 10),
  ('b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, '48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'multi', 2, 10),
  ('7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, '48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'scenario', 3, 10),
  ('47f05123-3264-5abb-a1f2-efc5cb43e404'::uuid, '48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'true_false', 4, 10),
  ('665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, '48d3b5cb-1cd0-5f7c-8539-35669fb4dc82'::uuid, 'single', 5, 10),
  ('da0131ee-d1ed-56f3-ae7d-3e1496eaff86'::uuid, '4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'single', 1, 10),
  ('4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, '4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'multi', 2, 10),
  ('2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, '4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'scenario', 3, 10),
  ('53a3ed0b-0644-50aa-8915-3a4dc2a3bfd8'::uuid, '4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'true_false', 4, 10),
  ('59bc2376-150d-5dd2-a8e6-55e2aa83a80b'::uuid, '4609b6b3-d452-59aa-a09e-464706b4d18f'::uuid, 'single', 5, 10),
  ('37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, '53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'single', 1, 10),
  ('1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, '53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'multi', 2, 10),
  ('955f7cff-31eb-5898-bd51-805b519c8631'::uuid, '53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'scenario', 3, 10),
  ('2ec25635-5726-5311-9294-e4d2efdb9e82'::uuid, '53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'true_false', 4, 10),
  ('2f91ed48-58eb-5fe0-ad17-27c1af2f22e9'::uuid, '53864467-61dd-5f3b-a8a3-2a3edb91e52a'::uuid, 'single', 5, 10),
  ('56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, '182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'single', 1, 10),
  ('ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, '182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'multi', 2, 10),
  ('82159a37-e240-52a4-8670-ee2020226175'::uuid, '182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'scenario', 3, 10),
  ('f396f78e-3441-5418-b6ed-abddf1580c8a'::uuid, '182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'true_false', 4, 10),
  ('1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, '182af68a-720d-57a2-bdc1-a50e7c275bae'::uuid, 'single', 5, 10),
  ('ac792cb2-e9b0-572a-968b-ec6a8365731f'::uuid, 'cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'single', 1, 10),
  ('070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, 'cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'multi', 2, 10),
  ('b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, 'cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'scenario', 3, 10),
  ('e0d7fb2e-9961-5b3b-a703-6b1fc8933619'::uuid, 'cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'true_false', 4, 10),
  ('3f8196f0-4eec-53de-bf78-e65279c80154'::uuid, 'cad1cab5-d4d9-5828-9f45-ae3fede6cb24'::uuid, 'single', 5, 10),
  ('b342de40-f0f1-5a03-bda5-d8d3d0dfd53b'::uuid, '1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'single', 1, 10),
  ('cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, '1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'multi', 2, 10),
  ('d3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, '1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'scenario', 3, 10),
  ('7b28dbf0-1896-5742-b643-9db11d5478e4'::uuid, '1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'true_false', 4, 10),
  ('c627588a-de35-518a-ba22-d548b56036e2'::uuid, '1a6992be-1905-5382-8e9a-c41c42bae8dc'::uuid, 'single', 5, 10),
  ('c182f240-9b25-512a-953a-0b1ecc349104'::uuid, 'b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'single', 1, 10),
  ('424315d5-929c-5c7b-b423-294851edb058'::uuid, 'b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'multi', 2, 10),
  ('b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, 'b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'scenario', 3, 10),
  ('2cc24211-3eff-582e-8454-0d11b0b9363d'::uuid, 'b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'true_false', 4, 10),
  ('4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, 'b2d40be9-01d6-5cd8-a01f-2c25dff804c0'::uuid, 'single', 5, 10)
) as v(id, lesson_id, type, sort_order, points)
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ quiz_question_translations
insert into public.quiz_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, 'sq', 'Cili është qëllimi kryesor i shkrimit të orarit të ekranit në një fletore të madhe?', 'Prindi ka shkruar orarin e ditës në kuzhë dhe fëmija 9 vjeç e lexon çdo mbrëmje para se të luajë.', 'Orari duhet të jetë i qartë. Ku gjendet: pjesa e orarit.'),
  ('bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, 'en', 'What is the main purpose of writing the screen schedule on a big sheet of paper?', 'The parent has written the daily schedule in the kitchen and the 9-year-old reads it every evening before playing.', 'The schedule must be clear. Find this: the schedule section.'),
  ('bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, 'mk', 'Која е главната цел на запишувањето на распоредот за екранот на голем лист хартија?', 'Родителот го запишал дневниот распоред во кујната и детето на 9 години го чита секоја вечер пред игра.', 'Распоредот мора да биде јасен. Каде се наоѓа: делот за распоред.'),
  ('6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, 'sq', 'Cilat janë tri pyetjet që prindërit duhet t''i bëjnë vetes para se të lejojnë një përmbajtje të re?', 'Fëmija 9 vjeç kërkon një kanal të ri videosh. Prindërit duan ta kontrollojnë para se t''ia lejojnë.', 'Tri pyetjet gjejnë përshtatshmërinë. Ku gjendet: çfarë është e sigurt për moshën.'),
  ('6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, 'en', 'Which three questions should parents ask themselves before allowing new content?', 'The 9-year-old asks for a new video channel. The parents want to check it before allowing it.', 'Three questions find what fits. Find this: the age-appropriate part.'),
  ('6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, 'mk', 'Кои три прашања треба да си ги постават родителите пред да дозволат нова содржина?', 'Детето на 9 години бара нов видео канал. Родителите сакаат да го проверат пред да го дозволат.', 'Три прашања покажуваат што одговара. Каде се наоѓа: делот за возраста.'),
  ('f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, 'sq', 'Fëmija 9 vjeç kërkon ta shohë një video të një loje ku personazhet përplasën me grua. Prindërit nuk e njohin lojën. Cili është reagimi i duhur?', 'Në tablet fëmija ka hapur një video të re pa i thënë prindërve. Në fund të videos, një lajmer i panjohur kërkon numrin e telefonit.', 'Kontrolli i moshës bëhet bashkë. Ku gjendet: shembulli praktik.'),
  ('f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, 'en', 'The 9-year-old wants to watch a video of a game where characters fight with swords. The parents do not know the game. What is the right response?', 'On the tablet the child opened a new video without telling the parents. At the end of the video, an unknown announcer asks for a phone number.', 'Age checks happen together. Find this: the practical example.'),
  ('f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, 'mk', 'Детето на 9 години сака да гледа видео од игра каде ликовите се бијат со саби. Родителите не ја знаат играта. Кој е вистинскиот одговор?', 'На таблетот детето отвори ново видео без да им каже на родителите. На крајот на видеото, непознат најавувач бара број на телефон.', 'Проверката на возраста се прави заедно. Каде се наоѓа: практичниот пример.'),
  ('eaca1f25-bdec-5748-8fa1-e3b955380c5b'::uuid, 'sq', 'Rregulli i gjumit mund të ndryshohet nëse të gjitha rregullat e tjera të orarit mbeten të njëjta.', 'Fëmija 9 vjeç propoon ta shpërblenjë rregullin e gjumit nga 20:30 në 20:00, sepse ka më vonë në shkollë.', 'Rregulli mund të ndryshohet me marrëveshje. Ku gjendet: pjesa e gjumit.'),
  ('eaca1f25-bdec-5748-8fa1-e3b955380c5b'::uuid, 'en', 'The sleep rule can be changed as long as all the other schedule rules stay the same.', 'The 9-year-old proposes moving the sleep rule from 20:30 to 20:00 because school ends later.', 'Rules can change by agreement. Find this: the sleep part.'),
  ('eaca1f25-bdec-5748-8fa1-e3b955380c5b'::uuid, 'mk', 'Правилото за сон може да се промени ако сите други правила на распоредот останат исти.', 'Детето на 9 години предлага спиењето да се премести од 20:30 во 20:00, бидејќи во училиште завршува подоцна.', 'Правилата можат да се менуват со договор. Каде се наоѓа: делот за сон.'),
  ('8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, 'sq', 'Çfarë duhet bërë me përmbajtjen që fëmija ka parë gjatë ditës, kur vjen koha e gjumit?', 'Gjatë ditës fëmija ka parë disa video të gjithshme. Në mbrëmje vjen koha e gjumit dhe prindi duhet t''i mbajë rregullin.', 'Rregulli zbatohet njësoj gjithmonë. Ku gjendet: përmbajtja dhe gjumi.'),
  ('8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, 'en', 'What should be done with content the child watched during the day when bedtime arrives?', 'During the day the child watched several funny videos. In the evening bedtime comes and the parent must keep the rule.', 'The rule applies the same way always. Find this: content and sleep.'),
  ('8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, 'mk', 'Што треба да се стори со содржината што детето ја гледало денот, кога доаѓа часот за спиење?', 'Преку денот детето гледало неколку забавни видеа. Навечер доаѓа часот за спиење и родителот мора да го држи правилото.', 'Правилото важи секогаш на ист начин. Каде се наоѓа: делот за содржина и сон.'),
  ('0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, 'sq', 'Çfarë duhet bërë kur fëmija kërkon në internet diçka që nuk është në listën e faqeve të sigurta?', 'Fëmija 9 vjeç kërkon në një motor kërkimi për një lojë që prindërit nuk e kanë parë më parë.', 'Së bashku për rezultatin e parë. Ku gjendet: fëmijët kërkojnë gjithçka.'),
  ('0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, 'en', 'What should be done when the child searches for something that is not on the list of safe sites?', 'The 9-year-child searches a search engine for a game the parents have never seen before.', 'Together for the first result. Find this: children search for everything.'),
  ('0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, 'mk', 'Што треба да се прави кога детето бара нешто на интернет што не е на листата на безбедни страници?', 'Детето на 9 години бара во пребарувач игра што родителите никогаш не ја виделе.', 'Заедно за првиот резултат. Каде се наоѓа: делот за пребарувањето.'),
  ('63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, 'sq', 'Cilit informacion fëmija nuk duhet ta kërkojë vetëm në internet?', 'Prindi punon në një qytet tjetër dhe fëmija 9 vjeç po pyet në internet për orarin e autobusit.', 'Të dhënat personale nuk kërkohen vetëm. Ku gjendet: çfarë nuk kërkohet vetëm.'),
  ('63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, 'en', 'Which information should the child never look up alone on the internet?', 'The parent works in another city and the 9-year-old is asking online about the bus timetable.', 'Personal data is not looked up alone. Find this: what is never looked up alone.'),
  ('63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, 'mk', 'Кои информации детето никогаш не смее самостојно да ги бара на интернет?', 'Родителот работи во друг град и детето на 9 години прашува на интернет за распоредот на автобусот.', 'Личните податоци не се бараат сами. Каде се наоѓа: делот што не се бара само.'),
  ('3432436a-af13-5d1d-912e-570fce77a1da'::uuid, 'sq', 'Në një lojë online, një lojëtar që fëmija nuk e njeh i thotë se do t''i japë 200 moneda nëse i jep emrin e shkollës. Çfarë duhet bërë?', 'Mesazhi vjen në lojën online që e ka hapur fëmija. Personi shkruan se është i njohur me të nga klasa.', 'Çdo kontakt i ri është i panjohur. Ku gjendet: lojërat online dhe të panjohurit.'),
  ('3432436a-af13-5d1d-912e-570fce77a1da'::uuid, 'en', 'In an online game, a player the child does not know offers 200 coins in exchange for the name of her school. What should be done?', 'The message arrives inside the online game the child has open. The person writes that they know her from class.', 'Every new contact is a stranger. Find this: online games and strangers.'),
  ('3432436a-af13-5d1d-912e-570fce77a1da'::uuid, 'mk', 'Во онлајн игра, играч што детето не го зна му нуди 200 монети за името на неговото училиште. Што треба да се прави?', 'Пораката пристигна во онлајн играта што ја отворила детето. Човекот пишува дека ја познава од часот.', 'Секој нов контакт е непознат. Каде се наоѓа: делот за игрите и непознатите.'),
  ('876e0d79-1256-59e4-99fc-ead7546b9310'::uuid, 'sq', 'Një fëmijë 9 vjeç mund ta pranojë një dhuratë virtuale nga një lojëtar i panjohur, sepse nuk është para reale.', 'Në lojën online i ofrojnë fëmijës një «kuti me moneda» që hapet vetëm nëse klikon lidhjen.', 'Dhuratë virtuale kanë çmim real. Ku gjendet: lojërat online dhe të panjohurit.'),
  ('876e0d79-1256-59e4-99fc-ead7546b9310'::uuid, 'en', 'A 9-year-old can accept a virtual gift from an unknown player, because it is not real money.', 'In the online game the child is offered a box of coins that opens only if she clicks the link.', 'Virtual gifts have a real cost. Find this: online games and strangers.'),
  ('876e0d79-1256-59e4-99fc-ead7546b9310'::uuid, 'mk', 'Детето на 9 години може да прими виртуелен подарок од непознат играч, бидејќи тоа не се вистински пари.', 'Во онлајн играта на детето му се нуди кутија со монети што се отвора само ако кликне на линкот.', 'Виртуелните подароци имаат реална цена. Каде се наоѓа: делот за игрите и непознатите.'),
  ('d8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, 'sq', 'Cili është rregulli më i thjeshtë për kontaktet në lojërat online?', 'Në kutinë e mesazheve të lojës shkruajnë njëri administratori i lojës dhe dy përfolës që nuk i njeh fëmija.', 'Një rregull i vetëm për të gjithë. Ku gjendet: lojërat online dhe të panjohurit.'),
  ('d8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, 'en', 'What is the simplest rule for contacts in online games?', 'In the game''s chat box, one is the game administrator and two are players the child does not know.', 'One rule for everyone. Find this: online games and strangers.'),
  ('d8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, 'mk', 'Кој е наједноставниот правило за контактите во онлајн игрите?', 'Во кутијата за пораки во играта пишуваат еден администратор на играта и два играчи што детето не ги зна.', 'Едно правило за сите. Каде се наоѓа: делот за игрите и непознатите.'),
  ('85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, 'sq', 'Cila nga këto është një shenjë tipike e mesazhit phishing që imitojnë lojën?', 'Fëmija 9 vjeç merr mesazh në lojën online që i ofron 500 moneda falas nëse ndryshon email-in e llogarisë.', 'P premtimi që kushton është shenjë. Ku gjendet: mesazhi që imitojnë lojën.'),
  ('85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, 'en', 'Which of these is a typical sign of a phishing message imitating a game?', 'The 9-year-old receives a message inside the online game offering 500 free coins if she changes the account email.', 'A gift with a condition is the sign. Find this: the message that imitates a game.'),
  ('85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, 'mk', 'Кој од овае е типичен знак за фишинг порака што го имитира игра?', 'Детето на 9 години добива порака во онлајн играта што му нуди 500 бесплатни монети ако го смени е-мејлот на сметката.', 'Подароците со услов е знакот. Каде се наоѓа: делот за пораката што го имитира играта.'),
  ('da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, 'sq', 'Çfarë i ndihmon fëmijën të dallojë një mesazh mashtrues?', 'Fëmija 9 vjeç ka marrë një mesazh që thotë se duhet të shtojë një llogari të re për të marrë dhuratën.', 'Verifikimi dhe mosinstaloja. Ku gjendet: mesazhi që imitojnë lojën.'),
  ('da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, 'en', 'What helps the child recognise a deceptive message?', 'The 9-year-old received a message saying she must add a new account to receive the gift.', 'Verification and no installing. Find this: the message that imitates a game.'),
  ('da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, 'mk', 'Што му помага на детето да разликува маскирана порака?', 'Детето на 9 години добило порака во која се вели дека мора да додаде нова сметка за да го добие подарокот.', 'Проверката и без инсталирање. Каде се наоѓа: делот за пораката што го имитира играта.'),
  ('6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, 'sq', 'Prindërit vendosin të kontrollojnë historikun e telefonit të fëmijës vetëm një herë në javë. Fëmija e zbulon këtë dhe thotë se nuk do të luajë më. Çfarë duhet bërë?', 'Telefoni i fëmijës ka një kuti ku mblidhen pajisjet. Prindi e kontrollon një herë në javë, ndërsa fëmija e vëren dhe ndjen se nuk i besojnë më.', 'Kontrolli pa ndërhyrje mbron besimin. Ku gjendet: kontrolli prindëror pa ndërhyrje.'),
  ('6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, 'en', 'The parents decide to check the child''s phone history only once a week. The child finds out and says she will not play any more. What should be done?', 'The child''s phone has a box where devices are collected. The parent checks it once a week, and the child notices and feels that they no longer trust her.', 'Control without interference protects trust. Find this: the hands-off parental control part.'),
  ('6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, 'mk', 'Родителите решаваат да ја проверуваат историјата на телефонот на детето само еднаш неделно. Детето го дознава тоа и вели дека повеќе нема да игра. Што треба да се прави?', 'Телефонот на детето има кутија каде се собираат уредите. Родителот ја проверува еднаш неделно, а детето го забежува и чувствува дека повеќе не му се верува.', 'Контролата без мешање го чува довербата. Каде се наоѓа: делот за родителска контрола без мешање.'),
  ('40f1af96-b3bc-5c0a-95ae-ff8cb794b4ea'::uuid, 'sq', 'Kontrolli prindëror është i njëjtë me spiunimin e çdo mesazhi të fëmijës.', 'Prindi kontrollon çdo mesazh që fëmija merr dhe merr veten sikur po kërkon prova kundër fëmijës.', 'Kontrolli nuk është spiunim. Ku gjendet: kontrolli prindëror pa ndërhyrje.'),
  ('40f1af96-b3bc-5c0a-95ae-ff8cb794b4ea'::uuid, 'en', 'Parental control is the same thing as spying on every message of the child.', 'The parent checks every message the child receives and feels as if he is looking for proof against his child.', 'Control is not spying. Find this: the hands-off parental control part.'),
  ('40f1af96-b3bc-5c0a-95ae-ff8cb794b4ea'::uuid, 'mk', 'Родителската контрола е истото со шпионирањето на секоја порака на детето.', 'Родителот ги проверува сите пораки што ги добива детето и се чувствува како да бара доказ против своето дете.', 'Контролата не е шпионирање. Каде се наоѓа: делот за родителска контрола без мешање.'),
  ('ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, 'sq', 'Fëmija merr një mesazh që i thotë se duhet të dalë nga platforma e lojës për të marrë një dhuratë të madhe. Cili është veprimi më i mirë?', 'Mesazhi thotë se dhurata jepet vetëm në një version të veçantë të lojës që duhet shkarkuar jashtë platformës.', 'Delim dhe raport, asnjë informacion. Ku gjendet: mesazhi që imitojnë lojën.'),
  ('ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, 'en', 'The child receives a message telling her to leave the game platform to get a big gift. What is the best action?', 'The message says the gift is only given in a special version of the game that must be downloaded outside the platform.', 'Stay and report, give no information. Find this: the message that imitates a game.'),
  ('ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, 'mk', 'Детето добива порака дека треба да излезе од платформата на играта за да добие голем подарок. Кој е најдобриот постапка?', 'Пораката вели дека подарокот се дава само во специјална верзија на играта што треба да се презема надвор од платформата.', 'Остане и пријави, без никаква информација. Каде се наоѓа: делот за пораката што го имитира играта.'),
  ('6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, 'sq', 'Cili është kriteri më i mirë për të vendosur nëse një pajisje shtëpie duhet të ketë llogari të përbashkët?', 'Familja ka një tablet që përdorin të dy fëmijët dhe prindërit. Të gjithë kanë të njëjtën llogari.', 'Linja e ndarjes është natyra e përdorimit, jo vlera. Ku gjendet: te pjesa ku gjendet një llogari e përbashkët.'),
  ('6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, 'en', 'What is the best criterion for deciding whether a home device should have a shared account?', 'A family has one tablet used by both children and the parents. Everyone shares the same account.', 'The dividing line is the type of use, not the price. Find this: in the part about a shared account.'),
  ('6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, 'mk', 'Кој е најдобар критериум за одлучување дали некој уред во домот треба да има заедничка сметка?', 'Едно семејство има еден таблет што го користат и двете деца и родителите. Сите споделуваат иста сметка.', 'Линијата на поделба е начинот на употреба, не цената. Каде се наоѓа: во делот за заедничка сметка.'),
  ('968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, 'sq', 'Cilat masa e mbrojnë vërtet një llogari të përbashkët familjare?', null, 'Tri masa të forta: fjalëkalim i fortë, verifikim dy-faktorësh dhe listë e ngushtë pajisjesh. Ku gjendet: te pjesa ku gjendet si mbrohet llogaria e përbashkët.'),
  ('968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, 'en', 'Which measures genuinely protect a shared family account?', null, 'Three strong measures: a strong password, two-factor authentication and a narrow device list. Find this: in the part on protecting the shared account.'),
  ('968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, 'mk', 'Кои мерки навистина го заштитуваат заедничката семејна сметка?', null, 'Три јаки мерки: јака лозинка, двостепена автентикација и тесен список уреди. Каде се наоѓа: во делот како се заштитува заедничката сметка.'),
  ('41f54893-94ad-5995-8463-cc4e2e746606'::uuid, 'sq', 'Prindi gjen se fëmija ka ndryshuar cilësinë e pamjes në tabletin e përbashkët dhe ka bërë një bletje prej 5 €. Cili është reagimi i duhur?', 'Tableti i familjes ka llogari të vetme, pa kufij asnjëri. Fëmija 8 vjeç ka qenë duke parë video dhe ka blerë një paketë.', 'Problemi është mungesa e ndarjes, jo fjalëkalimi. Ku gjendet: te shembulli praktik për tabletin e fëmijëve.'),
  ('41f54893-94ad-5995-8463-cc4e2e746606'::uuid, 'en', 'A parent finds that the child changed the picture quality on the shared tablet and made a 5 euro purchase. What is the right response?', 'The family tablet has a single account with no limits at all. An 8 year old child was watching videos and bought a package.', 'The problem is the missing separation, not the password. Find this: in the practical example about the children''s tablet.'),
  ('41f54893-94ad-5995-8463-cc4e2e746606'::uuid, 'mk', 'Родителот откри дека детето ја сменило квалитетот на сликата на заедничкиот таблет и направило куповина од 5 евра. Кој е вистинскиот одговор?', 'Семејниот таблет има една сметка без никакви ограничувања. Детето на 8 години гледаше видеа и купи пакет.', 'Проблемот е недостатокот на поделба, а не лозинката. Каде се наоѓа: во практичниот пример за таблетот на децата.'),
  ('ba5a0ca2-5115-5df7-9a18-03054501153a'::uuid, 'sq', 'Fjalëkalimi i llogarisë së përbashkët duhet të ruhet vetëm në telefonin e përbashkët, sepse kështë është më e sigurt.', null, 'Nëse telefoni humbet, fjalëkalimi humbet me të. Ku gjendet: te pjesa ku gjendet ku duhet ruajtur fjalëkalimi.'),
  ('ba5a0ca2-5115-5df7-9a18-03054501153a'::uuid, 'en', 'The shared account password should be stored only on the shared phone, because that is safer.', null, 'If the phone is lost, the password is lost with it. Find this: in the part about where the password should be stored.'),
  ('ba5a0ca2-5115-5df7-9a18-03054501153a'::uuid, 'mk', 'Лозинката на заедничката сметка треба да се чува само на заедничкиот телефон, бидејќи тоа е посигурно.', null, 'Ако телефонот се изгуби, и лозинката се губи со него. Каде се наоѓа: во делот каде треба да се чува лозинката.'),
  ('4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, 'sq', 'Sa pajisje duhet të jenë të regjistruara në llogarinë e përbashkët familjare?', null, 'Sa më pak pajisje të regjistruara, aq më i vogël rreziku. Ku gjendet: te pjesa ku gjendet si mbrohet llogaria e përbashkët.'),
  ('4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, 'en', 'How many devices should be registered on the shared family account?', null, 'The fewer registered devices, the smaller the risk. Find this: in the part on protecting the shared account.'),
  ('4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, 'mk', 'Колку уреди треба да бидат регистрирани на заедничката семејна сметка?', null, 'Колку помалку регистрирани уреди, толку помал ризик. Каде се наоѓа: во делот како се заштитува заедничката сметка.'),
  ('93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, 'sq', 'Pse fëmijët nuk duhet të përdorin llogarinë personale të prindit?', null, 'Arsyeja kryesore është privatësia dhe modeli i sjelljes. Ku gjendet: te pjesa ku gjendet pse llogaria personale nuk është llogari familjare.'),
  ('93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, 'en', 'Why should children not use a parent''s personal account?', null, 'The main reason is privacy and the behaviour it models. Find this: in the part on why a parent''s personal account is not a family account.'),
  ('93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, 'mk', 'Зошто децата не треба да ја користат личната сметка на родителот?', null, 'Главната причина е приватноста и моделот на однесување. Каде се наоѓа: во делот зошто личната сметка не е семејна сметка.'),
  ('fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, 'sq', 'Çfarë duhet të përfshijë një profil i sigurt për fëmijë?', null, 'Tri kufizimet thelbësore janë bletjet, përmbajtja dhe koha. Ku gjendet: te pjesa ku gjenden profilet e fëmijëve.'),
  ('fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, 'en', 'What should a secure children''s profile include?', null, 'The three key limits are purchases, content and time. Find this: in the part on children''s profiles.'),
  ('fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, 'mk', 'Што треба да содржи сигурен детски профил?', null, 'Трите клучни ограничувања се куповините, содржината и времето. Каде се наоѓа: во делот за детските профили.'),
  ('d5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, 'sq', 'Tableti ka tre profile: prindin, fëmijën dhe një profil ''Familja''. Fëmija 12 vjeç dëshiron të shkarkojë një lojë që kushton. Cili është reagimi më i mirë?', 'Profili i fëmijës është krijuar me kufi kohor dhe me bllokim bletjesh, por prindi e ka lënë të hapur mundësinë e kalimit te profili i familjes.', 'Prindit i takon të shqyrtojë dhe të blejë vetë në llogarinë e fëmijës. Ku gjendet: te shembulli praktik me tre anëtarë.'),
  ('d5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, 'en', 'The tablet has three profiles: the parent, the child and a ''Family'' profile. The 12 year old wants to download a game that costs money. What is the best response?', 'The child''s profile was created with a time limit and blocked purchases, but the parent left open the option to switch to the family profile.', 'It is up to the parent to review and buy for the child''s account. Find this: in the practical example with three members.'),
  ('d5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, 'mk', 'Таблетот има три профили: родителот, детето и профил ''Семејство''. Детето на 12 години сака да преземе игра што чини пари. Кој е најдобриот одговор?', 'Детскиот профил е направен со временско ограничување и блокирани куповини, но родителот оставил отворена можност за префрлање на семејниот профил.', 'На родителот му припаѓа да ја провери и да ја купи за сметката на детето. Каде се наоѓа: во практичниот пример со три члена.'),
  ('5238569e-6fcf-5704-b7b4-573892ddf443'::uuid, 'sq', 'Një profil i përbashkët ''Familja'' me hyrje pa kod dhe pa bletje e bën më të lehtë përdorimin e tabletit pa dobësuar llogaritë e ndara.', null, 'Profili i kufizuar zgjidh kërkesën pa prekur llogaritë e ndara. Ku gjendet: te pjesa ku gjendet kalimi i lehtë ndërmjet profileve.'),
  ('5238569e-6fcf-5704-b7b4-573892ddf443'::uuid, 'en', 'A shared ''Family'' profile with sign-in without a passcode and no purchases makes tablet use easier without weakening the separate accounts.', null, 'The restricted profile solves the problem without touching the separate accounts. Find this: in the part on easy switching between profiles.'),
  ('5238569e-6fcf-5704-b7b4-573892ddf443'::uuid, 'mk', 'Заедничкиот профил ''Семејство'' со влез без шифра и без куповини го олеснува користењето на таблетот без да ги ослаби одделните сметки.', null, 'Ограничениот профил го решава проблемот без да ги допре одделните сметки. Каде се наоѓа: во делот за лесно префрлање меѓу профилите.'),
  ('cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, 'sq', 'Cili emër duhet zgjedhur për profilin e fëmijës në tablet?', null, 'Emrat e plotë rritin rrezikun e përdorimit të tyre jashtë. Ku gjendet: te pjesa ku gjenden profilet e fëmijëve.'),
  ('cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, 'en', 'Which name should be chosen for the child''s profile on the tablet?', null, 'Full names raise the risk of them being reused elsewhere. Find this: in the part on children''s profiles.'),
  ('cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, 'mk', 'Кое име треба да се избере за детскиот профил на таблетот?', null, 'Целосните имиња го зголемуваат ризикот да бидат употребени друго место. Каде се наоѓа: во делот за детските профили.'),
  ('253a5334-b496-5aeb-8543-4adf670a2322'::uuid, 'sq', 'Cili është ndryshimi kryesor midis gjurmimit të vendndodhjes dhe kontrollit prindëror të bazuar në rregulla?', null, 'Njëra është gjurmim i vazhdueshëm, tjetra është kufizim i qartë. Ku gjendet: te pjesa ku gjendet ndryshimi midis gjurmimit dhe kontrollit.'),
  ('253a5334-b496-5aeb-8543-4adf670a2322'::uuid, 'en', 'What is the key difference between location tracking and rule-based parental control?', null, 'One is continuous tracking, the other is a clear limit. Find this: in the part on the difference between tracking and control.'),
  ('253a5334-b496-5aeb-8543-4adf670a2322'::uuid, 'mk', 'Која е клучната разлика меѓу следењето на локација и родителската контрола базирана на правила?', null, 'Едното е континуирано следење, другото е јасно ограничување. Каде се наоѓа: во делот за разликата меѓу следење и контрола.'),
  ('b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, 'sq', 'Cilat janë tri shtyllat kryesore të kontrollit prindëror?', null, 'Koha, përmbajtja dhe vendndodhja janë tri shtyllat. Ku gjendet: te pjesa ku gjenden tri pyetje para se të aktivizoni kontrollin.'),
  ('b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, 'en', 'What are the three main pillars of parental control?', null, 'Time, content and location are the three pillars. Find this: in the part on the three questions before turning control on.'),
  ('b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, 'mk', 'Кои се трите главни столбови на родителската контрола?', null, 'Време, содржина и локација се трите столбови. Каде се наоѓа: во делот за трите прашања пред вклучување на контролата.'),
  ('7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, 'sq', 'Fëmija 13 vjeç ka një telefon të vjetër dhe prindërit duan t''i vendosin kontroll prindëror. Cili është qëndrimi më i shëndetshëm?', 'Gjurmimi i vendndodhjes është aktiv në sfond dhe fëmija nuk e ka ditur. Prindërit duan ta zbresin kufirin pa i thënë arsyen.', 'Transparenca mbron besimin më shumë se sekreti. Ku gjendet: te pjesa ku gjendet transparenca është kushti kryesor.'),
  ('7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, 'en', 'A 13 year old child has an old phone and the parents want to set up parental control. What is the healthiest approach?', 'Location tracking is on in the background and the child did not know. The parents want to tighten the limit without telling him the reason.', 'Transparency protects trust more than secrecy does. Find this: in the part on transparency being the key condition.'),
  ('7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, 'mk', 'Детето на 13 години има стар телефон и родителите сакаат да постават родителска контрола. Кој е најздрав начин?', 'Следењето на локација е вклучено во позадина и детето не знаело за тоа. Родителите сакаат да го затегнат ограничувањето без да му кажат зошто.', 'Транспарентноста го заштитува довербањето повеќе од тајноста. Каде се наоѓа: во делот дека транспарентноста е клучниот услов.'),
  ('47f05123-3264-5abb-a1f2-efc5cb43e404'::uuid, 'sq', 'Kontrolli prindëror duhet të vendoset për fëmijën pa e njoftuar, sepse fëmija do të provojë ta shmangë.', null, 'Vendimet merren bashkë me fëmijën, me transparencë. Ku gjendet: te pjesa ku gjenden tri pyetje para se të aktivizoni kontrollin.'),
  ('47f05123-3264-5abb-a1f2-efc5cb43e404'::uuid, 'en', 'Parental control should be set without telling the child, because the child will try to avoid it.', null, 'Decisions are taken together with the child, in a transparent way. Find this: in the part on the three questions before turning control on.'),
  ('47f05123-3264-5abb-a1f2-efc5cb43e404'::uuid, 'mk', 'Родителската контрола треба да се постави без да се извести детето, бидејќи детето ќе се обиде да ја избегне.', null, 'Одлуките се земаат заедно со детето, на транспарентен начин. Каде се наоѓа: во делот за трите прашања пред вклучување на контролата.'),
  ('665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, 'sq', 'Sipas shembullit praktik, kur mund të kërkohet vendndodhja e fëmijës 13 vjeç?', null, 'Kushti është mungesa e përgjigjes për një orë, jo vazhdimësia. Ku gjendet: te shembulli praktik me telefonin e vjetër.'),
  ('665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, 'en', 'According to the practical example, when may the location of the 13 year old be requested?', null, 'The condition is one hour without an answer, not continuity. Find this: in the practical example with the old phone.'),
  ('665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, 'mk', 'Според практичниот пример, кога може да се побара локацијата на 13-годишното дете?', null, 'Условот е еден час без одговор, а не континуитет. Каде се наоѓа: во практичниот пример со стариот телефон.'),
  ('da0131ee-d1ed-56f3-ae7d-3e1496eaff86'::uuid, 'sq', 'Pse është e rëndësishme të dalloni pajisjen personale të fëmijës nga pajisja e shkollës?', 'Fëmija 12 vjeç thotë se telefoni i shkollës "i takon mësueses" dhe se nuk ka të drejtë ta prekë atë. Ju duhet t''i shpjegoni kufijtë.', 'Pajisja e shkollës ka pronar dhe rregulla të tjera. Ku gjendet: te "Dy lloje pajisjesh, dy lloje rregullash".'),
  ('da0131ee-d1ed-56f3-ae7d-3e1496eaff86'::uuid, 'en', 'Why is it important to tell apart the child''s personal device from the school device?', 'A twelve-year-old says the school phone "belongs to the teacher" and that they are not allowed to touch it. You need to explain the limits.', 'The school device has an owner and different rules. Find this: under "Two Kinds of Devices, Two Kinds of Rules".'),
  ('da0131ee-d1ed-56f3-ae7d-3e1496eaff86'::uuid, 'mk', 'Зошто е важно да се разликува личниот уред на дететото од училишниот уред?', 'Дванаесетгодишно дете вели дека училишниот телефон „му припаѓа на наставничката“ и дека нема право да го допира. Треба да му ги објасните границите.', 'Училишниот уред има сопственик и други правила. Каде се наоѓа: под „Две врсти уреди, две врсти правила“.'),
  ('4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, 'sq', 'Cilat masa i takojnë kontrollit të prindit në pajisjen personale të fëmijës në shkollë?', 'Fëmija 13 vjeç ka telefonin e vet në shkollë dhe e përdor gjatë ndërrimeve. Ju duhet të vendosni kontrollet para se të shkruajë rregullin.', 'Kufijtë e kohës, filtrimi dhe bllokimi i kontakteve janë kontrolle reale. Ku gjendet: te "Kontrolli i prindit te pajisja personale".'),
  ('4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, 'en', 'Which measures belong to parental controls on the child''s personal device at school?', 'A thirteen-year-old has their own phone at school and uses it during breaks. You need to set the controls before writing the rule.', 'Time limits, filtering and contact blocking are real controls. Find this: under "Parental Controls on the Personal Device".'),
  ('4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, 'mk', 'Кои мерки му припаѓаат на родителската контрола на личниот уред на дететото во училиштето?', 'Тринаесетгодишно дете го има својот телефон во училиштето и го користи за време на паузите. Треба да ги поставите контролите пред да го напишете правилото.', 'Временските ограничувања, филтрирањето и блокирањето контакти се вистински контроли. Каде се наоѓа: под „Родителска контрола на личниот уред“.'),
  ('2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, 'sq', 'Çfarë do të bëni ju në këtë situatë?', 'Në oborrin e shkollës fëmija juaj gjen një pikë Wi-Fi me emër "Free WiFi" që nuk kërkonte fjalëkalim dhe thotë se miku i tij tashmë i ka lidhur telefonin.', 'Pyetja e administratorit dhe filtri i duhur janë rruga e sigurisë. Ku gjendet: te "Shembull praktik".'),
  ('2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, 'en', 'What would you do in this situation?', 'In the schoolyard your child finds a Wi-Fi spot named "Free WiFi" that asked for no password and says their friend has already connected their phone.', 'Asking the administrator and switching the filter on is the safe route. Find this: under "A Practical Example".'),
  ('2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, 'mk', 'Што би направиле во оваа ситуација?', 'Во дворот на училиштето вашето дете наоѓа Wi-Fi со име „Free WiFi“ што не барало лозинка и вели дека пријателот веќе го поврзал телефонот.', 'Прашањето на администраторот и вклучувањето на филтерот се безбедниот пат. Каде се наоѓа: под „Практичен пример“.'),
  ('53a3ed0b-0644-50aa-8915-3a4dc2a3bfd8'::uuid, 'sq', 'VPN-ja e shkollës mbron edhe pajisjen personale të fëmijës kur ajo lidhet me rrënojinë publike.', 'Pyetni administratorin nëse pajisjet personale përdorin të njëjtin kanal të sigurt. Përgjigjja është po, sepse VPN-ja ndodhet mes pajisjes dhe rrënojisë publike.', 'VPN-ja ndodhet mes pajisjes dhe rrënojisë publike. Ku gjendet: te "Rrënojia e shkollës dhe VPN-ja".'),
  ('53a3ed0b-0644-50aa-8915-3a4dc2a3bfd8'::uuid, 'en', 'The school VPN also protects the child''s personal device when it connects to a public network.', 'You ask the administrator whether personal devices use the same secure channel. The answer is yes, because the VPN sits between the device and the public network.', 'The VPN sits between the device and the public network. Find this: under "The School Network and the VPN".'),
  ('53a3ed0b-0644-50aa-8915-3a4dc2a3bfd8'::uuid, 'mk', 'VPN-от на училиштето го заштитува и личниот уред на дететото кога се поврзува со јавна мрежа.', 'Го прашате администраторот дали личните уреди користат ист безбеден канал. Одговорот е да, бидејќи VPN-от е меѓу уредот и јавната мрежа.', 'VPN-от е меѓу уредот и јавната мрежа. Каде се наоѓа: под „Училишната мрежа и VPN“.'),
  ('59bc2376-150d-5dd2-a8e6-55e2aa83a80b'::uuid, 'sq', 'Çfarë duhet të kontrolloni para se të vendosni se si do të lidhet fëmija me rrënojinë e shkollës?', 'Fëmija 14 vjeç ka një tablet personal dhe do të punojë me detyra në shtëpi. Ju duhet të vendosni një rregull të qartë për lidhjen me rrënojinë.', 'Duhet njohur kush mbulohet nga mbrojtja e shkollës. Ku gjendet: te "Rrënojia e shkollës dhe VPN-ja".'),
  ('59bc2376-150d-5dd2-a8e6-55e2aa83a80b'::uuid, 'en', 'What should you check before deciding how the child will connect to the school network?', 'A fourteen-year-old has a personal tablet and will do homework at home. You need to set a clear rule for connecting to the network.', 'You must know who is covered by the school protection. Find this: under "The School Network and the VPN".'),
  ('59bc2376-150d-5dd2-a8e6-55e2aa83a80b'::uuid, 'mk', 'Што треба да проверите пред да одлучите како ќе се поврзува дететото со мрежата на училиштето?', 'Четиринаесетгодишно дете има личен таблет и ќе прави домашни во домот. Треба да поставите јасно правило за поврзување со мрежата.', 'Треба да се знае кој е опфатен со заштитата на училиштето. Каде се наоѓа: под „Училишната мрежа и VPN“.'),
  ('37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, 'sq', 'Çfarë duhet bërë kur fëmija vjen i dëshënguruar nga rregulli i telefonit në klasë?', 'Fëmija 12 vjeç thotë: "Mësuesja na i mori telefonin sot në orë." Në mendje keni se mësuesja s''e ka të drejtë, sepse në klasë mund të përdoret për detyra.', 'Pyetja e qetë merr kuptimin e rregullit para gjykimit. Ku gjendet: te "Rregullat e klasës dhe rregullat e shtëpisë".'),
  ('37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, 'en', 'What should you do when the child comes home upset about the phone rule in class?', 'A twelve-year-old says: "The teacher took our phones today in class." In your head you think the teacher is wrong, because phones can be used for tasks.', 'A calm question gets the meaning of the rule before any judgement. Find this: under "Class Rules and Home Rules".'),
  ('37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, 'mk', 'Што треба да направите кога дететото доаѓа дома загрижено поради правилото за телефон во одделението?', 'Дванаесетгодишно дете вели: „Наставничката ни ги зеде телефоните денес на часот.“ Во мислите мислите дека наставничката не е во право, бидејќи во одделението може да се користи за задачи.', 'Спокојно прашање го добива значењето на правилото пред секоја процена. Каде се наоѓа: под „Правилата во одделението и правилата дома“.'),
  ('1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, 'sq', 'Cilat pyetje janë konkrete për takimin me mësuesen?', 'Ju keni takim me mësuesen e fëmijës 11 vjeç. Doni një ide të qartë se si funksionon telefoni në orë dhe si mund të njoftoheni në rast problematik.', 'Pyetjet mbi orarin, filtrin dhe kanalin zyrtar ndihmojnë. Ku gjendet: te "Pyetjet për takimin me mësuesin".'),
  ('1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, 'en', 'Which questions are concrete for the meeting with the teacher?', 'You have a meeting with the eleven-year-old''s teacher. You want a clear picture of how the phone works in class and how you can be notified in a problematic case.', 'Questions about timing, filtering and the official channel help. Find this: under "Questions for the Meeting with the Teacher".'),
  ('1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, 'mk', 'Кои прашања се конкретни за состанокот со наставничката?', 'Имате состанок со наставничката на единаесетгодишното дете. Сакате јасна слика како функционира телефонот на часот и како можете да бидете известени во проблематичен случај.', 'Прашањата за времето, филтерот и официјалниот канал помагаат. Каде се наоѓа: под „Прашања за состанокот со наставникот“.'),
  ('955f7cff-31eb-5898-bd51-805b519c8631'::uuid, 'sq', 'Si do të reagoni ndaj arsyes që jep mësuesi?', 'Mësuesja ju shpjegon: "Telefoni e shpërqendron vëmendjen, prandaj mbahet jashtë gjatë orës." Fëmija juaj dëgjon dhe nuk thotë asgjë.', 'Arsye e qartë nënkuptohet nga fëmija dhe mbrohet nga prindi. Ku gjendet: te "Si e shpjegon mësuesi pa frikësuese".'),
  ('955f7cff-31eb-5898-bd51-805b519c8631'::uuid, 'en', 'How do you react to the reason the teacher gives?', 'The teacher explains: "Phones break attention, so they stay out during the lesson." Your child listens and says nothing.', 'A clear reason is understood by the child and supported by the parent. Find this: under "How the Teacher Explains Without Scaring".'),
  ('955f7cff-31eb-5898-bd51-805b519c8631'::uuid, 'mk', 'Како реагирате на причината што ја дава наставничката?', 'Наставничката објаснува: „Телефонот ја растат вниманието, затоа останува надвор за време на часот.“ Вашето дете слуша и не вели ништо.', 'Јасна причина ја разбира дететото и ја поддржува родителот. Каде се наоѓа: под „Како наставникот го објаснува без страв“.'),
  ('2ec25635-5726-5311-9294-e4d2efdb9e82'::uuid, 'sq', 'Nëse rregulli i shkollës nuk ju përshtatet, prindi duhet ta ndryshojë menjëherë me mësuesen.', 'Mendoni se telefoni gjatë orës pengon mësimin dhe doni ta ndërroni. Por nuk keni kohë të takoheni dhe mësuesja ka qenë e qetë me fëmijën tuaj.', 'Rregulli i shkollës nuk ndryshohet me një mesazh. Ku gjendet: te "Rregullat e klasës dhe rregullat e shtëpisë".'),
  ('2ec25635-5726-5311-9294-e4d2efdb9e82'::uuid, 'en', 'If the school rule does not suit you, the parent must change it with the teacher straight away.', 'You think the phone in class slows learning and you want it changed. But you have no time to meet and the teacher has been fair with your child.', 'A school rule does not change with one message. Find this: under "Class Rules and Home Rules".'),
  ('2ec25635-5726-5311-9294-e4d2efdb9e82'::uuid, 'mk', 'Ако правилото на училиштето не ви одговара, родителот мора веднаш да го смени со наставничката.', 'Мислите дека телефонот за време на часот ја попречува учењето и сакате да го смените. Но немате време за состанок и наставничката била рамнотежна со вашето дете.', 'Правилото на училиштето не се менува со една порака. Каде се наоѓа: под „Правилата во одделението и правилата дома“.'),
  ('2f91ed48-58eb-5fe0-ad17-27c1af2f22e9'::uuid, 'sq', 'Pse është e rëndësishme që fëmija ta shohë mësuesin si të besuar dhe jo si kundërshtar të prindit?', 'Fëmija 13 vjeç pyet: "Mësuesja ma ka hequr telefonin, ti dot nuk ma ke hequr." Ai po krahason dy të rriturit.', 'Dy burimet e autoritetit duhet të përputhen mes tyre. Ku gjendet: te "Rregullat e klasës dhe rregullat e shtëpisë".'),
  ('2f91ed48-58eb-5fe0-ad17-27c1af2f22e9'::uuid, 'en', 'Why is it important that the child sees the teacher as trusted and not as an opponent of the parent?', 'A thirteen-year-old asks: "The teacher took my phone away and you never do." They are comparing two adults.', 'The two sources of authority have to agree with each other. Find this: under "Class Rules and Home Rules".'),
  ('2f91ed48-58eb-5fe0-ad17-27c1af2f22e9'::uuid, 'mk', 'Зошто е важно дететото да го гледа наставникот како доверлив, а не како противник на родителот?', 'Тринаесетгодишно дете прашува: „Наставничката ми го зеде телефонот, а ти никогаш.“ Тој ги споредува два возрасни.', 'Двата извори на авторитет треба да се согласуваат меѓусебно. Каде се наоѓа: под „Правилата во одделението и правилата дома“.'),
  ('56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, 'sq', 'Për çfarë përdorni kanalin zyrtar të shkollës?', 'Mund të shkruani në grupin e prindërit, të telefonnoni sekretariatin ose të takoheni me mësuesen. Doni të zgjidhni atë që lë shënim të qartë.', 'Kanali zyrtar krijon shënim të verifikueshëm. Ku gjendet: te "Kush lajmërohet dhe si".'),
  ('56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, 'en', 'What do you use the school''s official channel for?', 'You can write in the parents'' group, call the office or meet the teacher. You want the option that leaves a clear record.', 'The official channel creates a verifiable record. Find this: under "Who to Contact and How".'),
  ('56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, 'mk', 'За што го користите официјалниот канал на училиштето?', 'Можете да пишувате во групата на родители, да се јавите во канцеларијата или да се сретнете со наставничката. Сакате опцијата што остава јасен запис.', 'Официјалниот канал создава проверлив запис. Каде се наоѓа: под „Кому сејавувате и како“.'),
  ('ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, 'sq', 'Kur duhet njoftuar menjëherë mësuesen ose administratorin?', 'Fëmija juaj ka qenë i qetë gjatë gjithë javës dhe nuk ka dashur të flasë për shkollën. Sot vjen dhe thotë se diçka ka ndodhur.', 'Rreziqet reale kërkojnë njoftim të menjëhershëm. Ku gjendet: te "Kur lajmëroheni menjëherë".'),
  ('ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, 'en', 'When should the teacher or the administrator be notified straight away?', 'Your child has been quiet all week and did not want to talk about school. Today they come home and say something happened.', 'Real risks need an immediate notification. Find this: under "When to Notify Straight Away".'),
  ('ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, 'mk', 'Кога треба веднаш да се известат наставничката или администраторот?', 'Вашето детето е било тивко целата недела и не сакало да зборува за училиштето. Денес доаѓа дома и вели дека се случило нешто.', 'Реалните ризици бараат итно известување. Каде се наоѓа: под „Кога да се известите веднаш“.'),
  ('82159a37-e240-52a4-8670-ee2020226175'::uuid, 'sq', 'Çfarë bëni ju brenda orarit të shkollës?', 'Në grupin e klasës është shpërndarë një mesazh qytetër për një nxënës. Fëmija juaj e ka parë dhe nuk e ka përsëritur. Nëna e nxënësit sapo ju ka thirrur në grup.', 'Veprim i shpejtë brenda orarit dhe provë e ruajtur. Ku gjendet: te "Mesazhi që përhapet në grupin e klasës".'),
  ('82159a37-e240-52a4-8670-ee2020226175'::uuid, 'en', 'What do you do within school hours?', 'An unkind message about a student has been shared in the class group. Your child saw it and did not repeat it. The student''s mother has just called you in the group.', 'Quick action within school hours and saved evidence. Find this: under "A Message Spreading in the Class Group".'),
  ('82159a37-e240-52a4-8670-ee2020226175'::uuid, 'mk', 'Што правите во работното време на училиштето?', 'Во групниот разговор на одделението е ширена непристојна порака за еден ученик. Вашето детето ја видело и не ја повторило. Мајката на ученикот веднаш ве повикала во групата.', 'Брзо дејствување во работното време и зачуван доказ. Каде се наоѓа: под „Порака што се шири во групниот разговор“.'),
  ('f396f78e-3441-5418-b6ed-abddf1580c8a'::uuid, 'sq', 'Një shënim i shkurtër me datën, kohën, çfarë ndodhi dhe kush u njoftua është i dobishëm edhe për të ndjekur modelin e problemeve.', 'Mbani një fletore ku shënoni çdo rast që ka pasur vend në shkollë. Pas një viti e shihni modelin: gjithmonë e njëjtë orë, e njëjtë klasë, e njëjtë lloj mesazhi.', 'Shënimi tregon modelin që mund të trajtohet. Ku gjendet: te "Shënimi që ruan të dhënat".'),
  ('f396f78e-3441-5418-b6ed-abddf1580c8a'::uuid, 'en', 'A short note with the date, time, what happened and who was notified is useful for spotting a pattern of problems.', 'You keep a notebook where you note every incident at school. After a year you see the pattern: always the same time, the same class, the same kind of message.', 'The note reveals the pattern that can be acted on. Find this: under "The Note That Keeps the Record".'),
  ('f396f78e-3441-5418-b6ed-abddf1580c8a'::uuid, 'mk', 'Кратка белешка со датумот, времето, што се случило и кој беше известен е корисна за забележување на моделот на проблемите.', 'Водите тетрашка во која ги бележите сите настани во училиштето. По една година го гледате моделот: секогаш исто време, исто одделение, ист вид порака.', 'Белешката го открива моделот врз по кој може да се дејствува. Каде се наоѓа: под „Белешката што го чува записот“.'),
  ('1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, 'sq', 'Kush mban përgjegjësinë kryesore kur mesazhi përhapet në grupin e klasës?', 'Pas një incidenti, prindi thotë "përgjegjësia është e shkollës" dhe mësuesja thotë "përgjegjësia është e prindit". Fëmija mbetet pa orientim.', 'Përgjegjësia ndahet mes familjes dhe shkollës. Ku gjendet: te "Përgjegjësia e përbashkët".'),
  ('1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, 'en', 'Who carries the main responsibility when a message spreads in the class group?', 'After an incident the parent says "the school is responsible" and the teacher says "the parent is responsible". The child is left without guidance.', 'Responsibility is shared between the family and the school. Find this: under "Shared Responsibility".'),
  ('1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, 'mk', 'Кој носи главната одговорност кога порака се шири во групниот разговор на одделението?', 'По еден инцидент родителот вели „одговорноста е на училиштето“, а наставничката вели „одговорноста е на родителот“. Дететото останува без ориентација.', 'Одговорноста е споделена меѓу семејството и училиштето. Каде се наоѓа: под „Заедничка одговорност“.'),
  ('ac792cb2-e9b0-572a-968b-ec6a8365731f'::uuid, 'sq', 'Cili është kuptimi i pyetjes "Si shkoi ajo çfarë ndodhi?" kur fëmija thotë diçka që e ka ngjarur?', 'Fëmija 10 vjeç thotë se dikush i dërgoi mesazh që e bëri të ndihet keq. Ju jeni gati t''i thoni "mos u merr me kaq, vetëm mos u përgjigj". Në vend të kësaj ju pyetni se si shkoi.', 'Pyetja hap bisedën dhe e bën fëmijën të ndihet i dëgjuar. Ku gjendet: te rregulla "Dëgjo deri në fund para se të korrigjoni ose këshilloni".'),
  ('ac792cb2-e9b0-572a-968b-ec6a8365731f'::uuid, 'en', 'What is the purpose of asking "How did that go?" when a child reports something that happened to them?', 'A ten-year-old says someone sent a message that made them feel bad. You are about to say "don''t worry about it, just don''t reply". Instead you ask how it went.', 'The question opens the talk and makes the child feel heard. Find this: under the rule "Listen until the end before you correct or advise".'),
  ('ac792cb2-e9b0-572a-968b-ec6a8365731f'::uuid, 'mk', 'Зошто се поставува прашањето „Како помина тоа?“ кога детето раскажува за нешто што му се случило?', 'Десетгодишен ученик вели дека некој му испратил порака што го натерала да се почувствува лошо. Вие сте спремни да кажете „не грижи се, само не одговарај“. Наместо тоа прашате како поминало.', 'Прашањето го отвора разговорот и го прави детето да се почувствува заслушено слушано. Каде се наоѓа: под правилото „Слушајте до крај пред да поправувате или советувате“.'),
  ('070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, 'sq', 'Cili janë tre rregullat bazë për të filluar bisedën e parë me fëmijën?', 'Ju keni dhjetë minuta në makinë pas shkollës. Fëmija është i qetë dhe dëgjon muzikë. Ju duhet të nisni temën e sigurisë online pa e frikësuar.', 'Rregullat janë dëgjim, mosakuzë dhe pyetje; premtimet e forta e mbyllin bisedën. Ku gjendet: te titulli "Tre rregulla të thjeshta".'),
  ('070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, 'en', 'Which are the three basic rules for starting the first talk with a child?', 'You have ten minutes in the car after school. The child is calm and listening to music. You need to bring up online safety without frightening them.', 'The rules are listening, no accusation and questions; hard promises shut the talk down. Find this: under the heading "Three Simple Rules".'),
  ('070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, 'mk', 'Кои се трите основни правила за почеток на првиот разговор со детето?', 'Имате десет минути во автомобилот по училиште. Детето е спокојно и слуша музика. Треба да ја отворите темата онлајн безбедност без да го исплашите.', 'Правила се слушање, необвинување и прашања; строгите ветувања ја затвораат разговорот. Каде се наоѓа: под насловот „Три едноставни правила“.'),
  ('b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, 'sq', 'Çfarë do të thoni ju në këtë situatë?', 'Është mbrëmje, fëmija 12 vjeç po luaj lojë online me miqtë. Thernon një mesazh: "Haha, le të të tregoj diçka" dhe mbyll videon. Ju ndiheni se ndoshta po përgatitet diçka e turpshme ose e frikshme.', 'Qetësia dhe bashkëkuptimi e ndjekin fëmijën, akuzat dhe kontrolli i papërdorur e mbyllin. Ku gjendet: te shembulli praktik dhe rregulli i dëgjimit.'),
  ('b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, 'en', 'What would you say in this situation?', 'It is evening, a twelve-year-old is gaming with friends. A notification pops up: "Haha, let me show you something" and the video closes. You suspect something embarrassing or frightening is coming.', 'Calm and shared understanding keep the child talking; blame and uninvited searching close them down. Find this: in the practical example and in the listening rule.'),
  ('b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, 'mk', 'Што би рекле во оваа ситуација?', 'Настапи е вечерта, десетгодишно дете игра онлај со пријателите. Се појавува порака: „Ха-ха, да ти покажам нешто“ и видеото се затвора. Се сомневате дека се подготвува нешто срамно или страшно.', 'Спокојството и заедничкото разбирање го одржуваат разговорот; обвинувањето и непосадната проверка го затвораат. Каде се наоѓа: во практичниот пример и во правилото за слушање.'),
  ('e0d7fb2e-9961-5b3b-a703-6b1fc8933619'::uuid, 'sq', 'Biseda e parë duhet të bëhet gjithmonë në tryezë, për të bërë fëmijën ta dëgjojë rregullin.', 'Nëna mendon se tryeza e darkës është vendi i vetëm adekuat për të folur për sigurinë online, sepse atje fëmija nuk ka telefon dhe është i qetë.', 'Vendndryshimi nuk është i detyrueshëm; duhet momenti i qetë dhe i disponueshëm. Ku gjendet: te "Kur dhe ku ta filloni".'),
  ('e0d7fb2e-9961-5b3b-a703-6b1fc8933619'::uuid, 'en', 'The first talk should always happen at the dinner table so the child hears the rule.', 'A mother thinks the dinner table is the only suitable place to talk about online safety because the child has no phone there and is calm.', 'The place is not fixed; what matters is a calm, available moment. Find this: under "When and Where to Start".'),
  ('e0d7fb2e-9961-5b3b-a703-6b1fc8933619'::uuid, 'mk', 'Првиот разговор секогаш треба да се одржи на трпазата за да го слуша детето правилото.', 'Мајката мисли дека трпазата за вечера е единственото соодветно место за разговор за онлајн безбедност бидејќи таму детето нема телефон и е спокојно.', 'Местото не е фиксирано; важен е спокоен и достапен момент. Каде се наоѓа: под „Кога и каде да започнете“.'),
  ('3f8196f0-4eec-53de-bf78-e65279c80154'::uuid, 'sq', 'Pse fëmijët e vegjël nuk reagojnë ndaj rreziqeve online njësoj si të rriturit?', 'Nëse i thoni një fëmijë 9 vjeç se në internet ka njerëz që bëjnë gjëra të këqija, ai nuk duket i frikësuar. Nëse i thoni të njëjtit gëj të njërit 9 vjeç, i kuptueshëm, ndryshon krejt.', 'Fëmijët mendojnë në persona dhe histori, jo në probabilitet. Ku gjendet: te "Pse biseda e parë ka rëndësi".'),
  ('3f8196f0-4eec-53de-bf78-e65279c80154'::uuid, 'en', 'Why do young children not react to online risks the same way adults do?', 'If you tell a nine-year-old that there are people online who do bad things, the child does not look scared. The same words to a different nine-year-old change everything.', 'Children think in people and stories, not in probabilities. Find this: under "Why the First Talk Matters".'),
  ('3f8196f0-4eec-53de-bf78-e65279c80154'::uuid, 'mk', 'Зошо малите деца не реагираат на онлајн ризиците исто како возрасните?', 'Ако му кажете на деветгодишно дете дека на интернет има луѓе што прават лоши работи, детето не изгледа исплашено. Истите зборови на друго деветгодишно дете менуваат се.', 'Децата мислат во луѓе и приказни, не во веројатност. Каде се наоѓа: под „Зошто е важен првиот разговор“.'),
  ('b342de40-f0f1-5a03-bda5-d8d3d0dfd53b'::uuid, 'sq', 'Cila pyetje është më e mira për të filluar kur fëmija tregon diçka që i ka ngjarur?', 'Fëmija 14 vjeç hyn në dhom me sy të meritur dhe thotë se ka marrë mesazh që e ka bërë të ndihet keq në shkollë. Ju duhet të filloni bisedën.', 'Pyetja për mirëqenien vendos prioritetin e sigurisë dhe fton tregim. Ku gjendet: te "Vërtetë merrje e lajmit".'),
  ('b342de40-f0f1-5a03-bda5-d8d3d0dfd53b'::uuid, 'en', 'Which question is best to start with when a child reports something that happened to them?', 'A fourteen-year-old enters the room looking upset and says they received a message that made them feel bad at school. You need to open the conversation.', 'The wellbeing question makes safety the priority and invites the story. Find this: under "Receiving the News".'),
  ('b342de40-f0f1-5a03-bda5-d8d3d0dfd53b'::uuid, 'mk', 'Кое прашање е најдобро за почеток кога дететото раскажува за нешто што му се случило?', 'Четиринаесетгодишно дете влегува во собата со загрижени очи и вели дека добило порака што го натерало да се почувствува лошо во училиштето. Треба да ја отворите разговорот.', 'Прашањето за доброчината го става безбедноста на прво место и го поканува на раскажување. Каде се наоѓа: под „Примање на вестата“.'),
  ('cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, 'sq', 'Cilat veprime janë të përshtatshme pasi fëmija ka treguar një incident në internet?', 'Një mesazh i turpshëm u dërgua në grupin e klasës. Fëmija ka ruajtur një screenshot. Ju duhet të vendosni hapat e ardhshëm pa e shqetësuar fëmijën.', 'Prova, njoftimi i qetë dhe plani janë të përshtatshme; gjurmëimi i gjatë dhe fajtorët e mëdhenj i dëmtojnë fëmijën. Ku gjendet: te "Çfarë bëhet pas".'),
  ('cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, 'en', 'Which actions are appropriate after a child reports an incident online?', 'An embarrassing message was sent to the class group. The child has kept a screenshot. You need to decide the next steps without worrying the child.', 'Evidence, calm reporting and a plan are right; long searches and bigger villains harm the child. Find this: under "What Comes After".'),
  ('cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, 'mk', 'Кои дејствија се соодветни откако дететото пријавило инцидент на интернет?', 'Во групниот разговор на одделението е испратена срамна порака. Дететото чувало слика од екран. Треба да ги одредите следните чекори без да го загрижите детето.', 'Доказот, спокojното известување и планот се прави; долгото барање и поголемите виновници му штеат на детето. Каде се наоѓа: под „Што следува потоа“.'),
  ('d3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, 'sq', 'Si do të vazhdoni bisedën?', 'Fëmija 13 vjeç thotë se një shok e ka detyruar të dërgojë një mesazh që ai nuk dëshiron, duke i thënë se përndryshe nuk është më shoqe. Fëmija duket i mërzitur.', 'Falënderimi dhe analiza pa fajësi e mbështet fëmijën të flasë më tej. Ku gjendet: te "Shmangni ndarjen e fajit".'),
  ('d3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, 'en', 'How do you continue the conversation?', 'A thirteen-year-old says a friend forced them to send a message they did not want to send, saying they are not friends anymore otherwise. The child looks distressed.', 'Gratitude plus blame-free analysis helps the child keep talking. Find this: under "Avoid Blame-Sharing".'),
  ('d3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, 'mk', 'Како ќе го продолжите разговорот?', 'Тринаесетгодишно дете вели дека пријател го присилил да испрати порака што не сакал да ја испрати, со закана дека повеќе не се пријатели. Дететото изгледа загрижено.', 'Благодарноста и анализата без вина му помагаат на дететото да продолжи да зборува. Каде се наоѓа: под „Избегнувајте делење на вината“.'),
  ('7b28dbf0-1896-5742-b643-9db11d5478e4'::uuid, 'sq', 'Është e përshtatshme t''i thuash fëmijës "nuk është faj yt për gjërat që të bëjnë të tjerë".', 'Fëmija ka qenë i ankëshëm pas një gjëje që i ka ndodhur në shkollë dhe ka thënë se ndoshta është vetë fajtor. Ju dëshironi ta lini të bëhet gati për të folur.', 'Kjo i heq fëmijës nga heshtja e turpshme. Ku gjendet: te "Tregoni që nuk është vetëm faj i tij".'),
  ('7b28dbf0-1896-5742-b643-9db11d5478e4'::uuid, 'en', 'It is appropriate to tell the child "what other people did to you is not your fault".', 'A child has been upset after something that happened at school and said maybe it is their own fault. You want to leave the door open for them to talk.', 'It releases the child from shrinking in shame. Find this: under "Show It Is Not Only Their Fault".'),
  ('7b28dbf0-1896-5742-b643-9db11d5478e4'::uuid, 'mk', 'Соодветно е да му кажете на дететото „тоа што правеа другите не е твоја вина“.', 'Дететото е тажано по нешто што му се случило во училиштето и рече дека можеби самиот е виновен. Сакате да оставите отворена врата за да зборува.', 'Тоа го ослободува дететото од срамливото молчење. Каде се наоѓа: под „Покажете дека не е само негова вина“.'),
  ('c627588a-de35-518a-ba22-d548b56036e2'::uuid, 'sq', 'Pse nuk është e këshillueshme të kërkoni menjëherë "kush e bëri?"?', 'Në këndin e lojës një fëmijë është i dëmtuar nga një tjetër. Mësuesi dëgjon dy versione të ndryshme të historisë dhe duhet të veprojë me kujdes.', 'Fokus te sjellja e tij e mpirën fëmijën në rolin e të akuzuarit. Ku gjendet: te "Shmangni ndarjen e fajit".'),
  ('c627588a-de35-518a-ba22-d548b56036e2'::uuid, 'en', 'Why is it not advisable to ask "who did it" straight away?', 'In the play corner one child is hurt by another. The teacher hears two different versions of the story and must act carefully.', 'Focusing on his own behaviour turns the child into the accused one. Find this: under "Avoid Blame-Sharing".'),
  ('c627588a-de35-518a-ba22-d548b56036e2'::uuid, 'mk', 'Зошто не е препорачливо веднаш да прашате „кој го направи“?', 'Во аголот за игра едно дете е повредено од друго. Наставникот слуша две различни верзии на приказното и мора да постапи внимателно.', 'Фокусот на неговото однесување го претвора дететото во обвинетиот. Каде се наоѓа: под „Избегнувајте делење на вината“.'),
  ('c182f240-9b25-512a-953a-0b1ecc349104'::uuid, 'sq', 'Cili është shkaku kryesor që rregullat e familjes duhet të ndryshojnë me moshën?', 'Familja ka një rregull të ri për kohën e lojës online. Fëmija pyet pse ndryshoi. Ju duhet të shpjegoni arsyen reale, jo vetëm se prindët e vendosën.', 'Rregullat ndjekin ndryshimin e kërkesës, jo arbitrarin e prindërve. Ku gjendet: te "Pse ndryshojnë rregullat".'),
  ('c182f240-9b25-512a-953a-0b1ecc349104'::uuid, 'en', 'What is the main reason family rules need to change as the child grows?', 'The family introduces a new rule on online play time. The child asks why it changed. You need to explain the real reason, not just that the parents decided.', 'Rules follow the change in need, not parental whim. Find this: under "Why Rules Change".'),
  ('c182f240-9b25-512a-953a-0b1ecc349104'::uuid, 'mk', 'Koја е главната причина по која семејните правила мора да се менуваат со возраста?', 'Семејството воведува ново правило за времето на онлајн игра. Дететото прашува зошто се променило. Треба да ја објасните вистинската причина, а не само дека родителите одлучиле.', 'Правилата го следат промената на потребата, не произволот на родителите. Каде се наоѓа: под „Зошто се менуваат правилата“.'),
  ('424315d5-929c-5c7b-b423-294851edb058'::uuid, 'sq', 'Cili janë shembuj tipikë rregullash që ndryshojnë me moshën e fëmijës?', 'Ju po përgatitni listën e rregullave të familjes për vitin e ri. Disa rregulla duhet të zbatohen vetëm nga fëmija 15 vjeç, jo nga ai 8 vjeç.', 'Koha, kontaktet dhe takimet jashtë ndryshojnë me moshën. Ku gjendet: te "Rregullat që ndryshojnë më shpesh".'),
  ('424315d5-929c-5c7b-b423-294851edb058'::uuid, 'en', 'Which are typical examples of rules that change with the child''s age?', 'You are preparing the family rule list for the new year. Some rules should only apply to the fifteen-year-old, not to the eight-year-old.', 'Time, contacts and offline meetings shift with age. Find this: under "Rules That Change Most Often".'),
  ('424315d5-929c-5c7b-b423-294851edb058'::uuid, 'mk', 'Кои се типични примери на правила што се менуваат со возраста на детето?', 'Подготвувате листа на семејни правила за новата година. Некои правила треба да важат само за петнаесетгодишното дете, не и за осумгодишното.', 'Времето, контактите и средбите надвор се менуваат со возраста. Каде се наоѓа: под „Правилата што најчесто се менуваат“.'),
  ('b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, 'sq', 'Cili është reagimi më i mirë?', 'Është 22:30. Fëmija 12 vjeç thërret shokun për lojë online dhe thotë se nuk ka qenë hera e fundit. Rregulli i familjes e ndalon pas orës 22:00.', 'Ngjyrat e bëjnë rregullin të qartë dhe marrja e vendimit të përbashkët e mban të qëndrueshëm. Ku gjendet: te "Ngjyrat dhe analogjitë" dhe "Si shpallet një rregull i ri".'),
  ('b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, 'en', 'Which is the best reaction?', 'It is 10:30 p.m. A twelve-year-old calls a friend to game and says they have not done it for a long time. The family rule forbids it after 10 p.m.', 'Colours make the rule visible and a shared decision keeps it standing. Find this: under "Colours and Analogies" and "How to Announce a New Rule".'),
  ('b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, 'mk', 'Која е најдобрата реакција?', 'Е 22:30. Дванаесетгодишно дете го повикува пријател за игра и вели дека не играло одамна. Семејното правило го забранува по 22 часот.', 'Боите го прават правилото видливо, а заедничката одлука го задржува. Каде се наоѓа: под „Бои и аналогии“ и „Како се прогласува ново правило“.'),
  ('2cc24211-3eff-582e-8454-0d11b0b9363d'::uuid, 'sq', 'E kuqe do të thotë "nuk lejohet", e verdhë "kujdes", e gjelbër "mund ta bësh".', 'Ju po krijoni një kod ngjyrash për të shpjeguar zonat e ndryshme të përdorimit të telefonit në shtëpi, që fëmija ta mbajë mend lehtë.', 'Kjo është kodi standard i kodit me ngjyra në këtë modul. Ku gjendet: te "Ngjyrat dhe analogjitë".'),
  ('2cc24211-3eff-582e-8454-0d11b0b9363d'::uuid, 'en', 'Red means "not allowed", yellow means "be careful", green means "you may do it".', 'You are creating a colour code to explain the different phone-usage zones at home so the child remembers it easily.', 'This is the colour code taught in this module. Find this: under "Colours and Analogies".'),
  ('2cc24211-3eff-582e-8454-0d11b0b9363d'::uuid, 'mk', 'Црвено значи „не е дозволено“, жолто „внимателно“, зелено „смееш“.', 'Правите код со бои за да ги објасните различните зони на користење на телефонот во домот за да го запамети дететото лесно.', 'Ова е кодот на боите што се учи во овој модул. Каде се наоѓа: под „Бои и аналогии“.'),
  ('4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, 'sq', 'Cili është elementi që NUK përket në shpalljen e një rregulli të ri familjar?', 'Ju duhet të vendosni një rregull të ri për përdorimin e telefonit në shtëpi. Fëmija ka 14 vjeç dhe ka qenë i përfshirë në diskutimin rreth ndryshimit.', 'Rregullet e padukshme prishin besimin, prandaj shpallja bëhet me bashkëvendim. Ku gjendet: te "Si shpallet një rregull i ri".'),
  ('4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, 'en', 'Which element does NOT belong to announcing a new family rule?', 'You need to set a new rule about phone use at home. The child is fourteen and has been included in the discussion about the change.', 'Surprise rules break trust, so the announcement is a shared decision. Find this: under "How to Announce a New Rule".'),
  ('4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, 'mk', 'Кој елемент НЕ припаѓа на прогласувањето на ново семејно правило?', 'Треба да поставите ново правило за користење на телефонот во домот. Дететото има 14 години и беше вклучено во дискусијата за промената.', 'Изненадувачките правила го кршат довербата, па прогласувањето е заедничка одлука. Каде се наоѓа: под „Како се прогласува ново правило“.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- --------------------------------------------------------------- quiz_options
insert into public.quiz_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('c6ac52a9-383a-5bff-81e9-c3b121c43774'::uuid, 'bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, false, 1),
  ('69040bb0-9173-5890-8b32-afd136412e21'::uuid, 'bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, true, 2),
  ('c23da703-2235-5b3d-8677-080dd377cc72'::uuid, 'bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, false, 3),
  ('ef0dbc1f-a9c2-5a92-a573-8a6483e5ca10'::uuid, 'bcb81cb7-ba7d-5a67-9814-aab1aa0e009e'::uuid, false, 4),
  ('ca5c9565-dfc5-5976-87c0-5b60d5d29057'::uuid, '6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, true, 1),
  ('b557ed18-bfb7-54a0-8bac-131d242dc562'::uuid, '6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, true, 2),
  ('7dbda1a1-c499-5c1a-b90d-fd9227955eed'::uuid, '6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, true, 3),
  ('61eb3eea-0e00-5a19-be96-a816566b528c'::uuid, '6be096c1-4893-5527-951a-fe2b5c89a0a9'::uuid, false, 4),
  ('622d37c0-9a28-5f6f-b449-1cd73948c352'::uuid, 'f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, false, 1),
  ('87f1e363-a47e-5738-9735-7cb3e8995d4d'::uuid, 'f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, true, 2),
  ('d07c1a5c-b601-5a17-b18e-71c9dc037e35'::uuid, 'f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, false, 3),
  ('10641bfb-029c-5f49-8bfb-0091968eadba'::uuid, 'f76e5721-3e24-54aa-9cf2-6082a8709a6c'::uuid, false, 4),
  ('9f94c952-72a5-5be1-b88c-1ea1cdafbf2e'::uuid, 'eaca1f25-bdec-5748-8fa1-e3b955380c5b'::uuid, true, 1),
  ('5d543729-d7c0-5ad6-a8d4-66cfdf808e6d'::uuid, 'eaca1f25-bdec-5748-8fa1-e3b955380c5b'::uuid, false, 2),
  ('9523db3a-4b0f-52cf-bdae-8ec039a0b85a'::uuid, '8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, false, 1),
  ('8e0bda76-aae9-52ea-9528-742ff2fde282'::uuid, '8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, true, 2),
  ('9ffc4701-deb0-5220-9779-a2adcb510ac2'::uuid, '8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, false, 3),
  ('19048d9b-910a-5c84-94f9-9a7c79b72b6a'::uuid, '8e7c3214-bea1-5fd1-a31f-0987829eac3d'::uuid, false, 4),
  ('9dc522cc-4bc2-5773-92f7-e8846af958cb'::uuid, '0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, false, 1),
  ('4dc8a3e6-e7fb-589b-a1c4-f476888f483e'::uuid, '0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, true, 2),
  ('7fde8301-0f86-5d67-a933-7c6f6cee8d2b'::uuid, '0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, false, 3),
  ('e61dcd96-db94-5d56-b483-78cef51d314d'::uuid, '0fb9c338-ef5b-5d95-abc0-4fd481bf26b3'::uuid, false, 4),
  ('b38c91a2-dc1e-55a2-bedc-9d8b34bc957e'::uuid, '63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, true, 1),
  ('19c8fac9-0f11-5233-acbb-4fb9d084736b'::uuid, '63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, true, 2),
  ('386addac-ce68-59a7-9b70-7a9b1ee42d5b'::uuid, '63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, true, 3),
  ('4691fbf7-d3c1-5102-a389-888e241b88ac'::uuid, '63ac331d-77ef-5059-8624-1965b239e5a8'::uuid, false, 4),
  ('81ccb2a0-e7e8-561f-9228-619847b2f7eb'::uuid, '3432436a-af13-5d1d-912e-570fce77a1da'::uuid, false, 1),
  ('b52764fd-c5d9-5834-9049-dcaf40be9638'::uuid, '3432436a-af13-5d1d-912e-570fce77a1da'::uuid, true, 2),
  ('875e9da1-2f38-51a9-83dd-901de2ecf9b7'::uuid, '3432436a-af13-5d1d-912e-570fce77a1da'::uuid, false, 3),
  ('40f1c6ce-4f2c-5eee-a90f-2b2893fbc813'::uuid, '3432436a-af13-5d1d-912e-570fce77a1da'::uuid, false, 4),
  ('288d1d41-9485-575e-8e4f-f6fc8be311b7'::uuid, '876e0d79-1256-59e4-99fc-ead7546b9310'::uuid, false, 1),
  ('4fe58cd4-7366-56d6-b834-fb7c17e183db'::uuid, '876e0d79-1256-59e4-99fc-ead7546b9310'::uuid, true, 2),
  ('43f8daa2-7bcb-5d4c-8aa1-b392c7615c13'::uuid, 'd8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, false, 1),
  ('bef7c200-04ae-5097-95b6-b37a7a677918'::uuid, 'd8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, true, 2),
  ('df460584-d785-53d7-aa2f-ceb89b6010ba'::uuid, 'd8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, false, 3),
  ('63f9277a-cbe6-5473-a9d3-9514743cc5fb'::uuid, 'd8f2c4a4-494c-55ff-837e-808ec950398b'::uuid, false, 4),
  ('4549aa60-3902-53ae-8e90-3c44eabad008'::uuid, '85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, false, 1),
  ('8b8986ed-48fb-55f5-9eaa-40648393ff8b'::uuid, '85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, true, 2),
  ('09589d88-c1e2-502a-8956-fb0292eac048'::uuid, '85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, false, 3),
  ('65d698ed-7a83-5d57-8beb-0b21e4a1fbbb'::uuid, '85a0b51f-e384-5dcf-b863-ce316d4f3d16'::uuid, false, 4),
  ('88fbd691-61ff-57e7-9493-7736ad83fa6d'::uuid, 'da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, true, 1),
  ('977b0117-c142-597a-b233-379e0c36d41d'::uuid, 'da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, true, 2),
  ('cdf4143e-a131-5e01-ae3b-9254ffb0c331'::uuid, 'da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, true, 3),
  ('615d7eeb-5713-5750-a2f8-a1941270710d'::uuid, 'da02c262-7ea0-523a-9103-803cbaf77a29'::uuid, false, 4),
  ('84bc967d-712f-5cfb-bbd0-085c0c0cb983'::uuid, '6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, false, 1),
  ('30a90e17-c3c4-5d7b-9930-999d5b51b0e6'::uuid, '6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, true, 2),
  ('51588a91-d43a-587f-8bb3-a39bafa1afc1'::uuid, '6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, false, 3),
  ('2558867d-f974-5565-87a1-c506c42fcfb9'::uuid, '6d2221e8-49b3-57ad-94b9-e04951cd0635'::uuid, false, 4),
  ('e980efca-9d1c-59ed-b17d-e0c75768e8c8'::uuid, '40f1af96-b3bc-5c0a-95ae-ff8cb794b4ea'::uuid, false, 1),
  ('6cd09c20-fa68-53de-90b5-15758994e7c8'::uuid, '40f1af96-b3bc-5c0a-95ae-ff8cb794b4ea'::uuid, true, 2),
  ('0e08daca-47bb-5e43-891b-32011b1d58a3'::uuid, 'ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, false, 1),
  ('028fa2ca-13e3-51bb-a43a-bbcf8301defd'::uuid, 'ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, true, 2),
  ('9084b7a3-32b5-5616-b6cc-ac8dec711ed3'::uuid, 'ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, false, 3),
  ('e2e914d7-866b-5ac6-9e60-af2e8ee8c176'::uuid, 'ace35b44-b45e-57de-964a-1dbc00de88b0'::uuid, false, 4),
  ('4533add0-0044-57f4-a4a0-25e150732faf'::uuid, '6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, true, 1),
  ('b60f15bb-1c13-5f64-a914-57ed42e7fd0e'::uuid, '6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, false, 2),
  ('3bd02fdc-37c6-5b38-8e4d-8944760c234e'::uuid, '6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, false, 3),
  ('c10fa69f-2392-553a-84f0-5abf139c8c68'::uuid, '6f55eba1-7782-5821-b16d-791ac6fb9c21'::uuid, false, 4),
  ('c5a793aa-98b0-505e-80b6-4bc435c80438'::uuid, '968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, true, 1),
  ('3bf03488-9265-587d-90c5-79f57fffe45b'::uuid, '968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, true, 2),
  ('636848cd-d6d7-5724-b6df-d79ce3ba1f5b'::uuid, '968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, true, 3),
  ('7dadd34c-6a8d-56ea-b2d9-cab30da59c61'::uuid, '968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, false, 4),
  ('1cdcdc6e-7749-5f12-97f2-cd71a2907e23'::uuid, '968c9340-73d1-5002-ba53-9a02ba5ac50d'::uuid, false, 5),
  ('aa730d30-a553-5761-a406-2c60803694ce'::uuid, '41f54893-94ad-5995-8463-cc4e2e746606'::uuid, true, 1),
  ('7fdaa58b-29f1-5c42-89b1-2c9b1846c0b0'::uuid, '41f54893-94ad-5995-8463-cc4e2e746606'::uuid, false, 2),
  ('1be3761a-71ce-5eef-87a1-18b1f3335bce'::uuid, '41f54893-94ad-5995-8463-cc4e2e746606'::uuid, false, 3),
  ('e3d1e64d-4a06-552d-8715-49e332a04ca5'::uuid, '41f54893-94ad-5995-8463-cc4e2e746606'::uuid, false, 4),
  ('dd744fc4-093c-5f86-8afc-c061cbdba56d'::uuid, 'ba5a0ca2-5115-5df7-9a18-03054501153a'::uuid, false, 1),
  ('57e73637-fb33-59f8-a131-b6f5743307bd'::uuid, 'ba5a0ca2-5115-5df7-9a18-03054501153a'::uuid, true, 2),
  ('4229c541-e41c-511f-9ecf-1866b359c43c'::uuid, '4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, true, 1),
  ('0181f641-f779-57d4-83cc-17aff7cd27fe'::uuid, '4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, false, 2),
  ('bff1f3d2-eb09-5486-a948-70e28ef4e2d5'::uuid, '4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, false, 3),
  ('66e368c7-214f-5e60-8b05-16d9b7e6cc5f'::uuid, '4ff1d13b-b6f4-5b40-bea3-d0838c2ed1b8'::uuid, false, 4),
  ('04f0dd44-93f6-5f4c-930c-d107c260f861'::uuid, '93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, true, 1),
  ('0ee8c5d0-d829-5f1b-a1da-51f3d684016f'::uuid, '93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, false, 2),
  ('d1183587-60c4-5256-bd62-6b8d92f8b743'::uuid, '93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, false, 3),
  ('de0ff8fa-36cc-5ebd-afcc-0396744698d5'::uuid, '93b7b5a1-2a27-570f-ad92-2739115b627c'::uuid, false, 4),
  ('a942c621-6176-5e36-9750-0a89601759a7'::uuid, 'fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, true, 1),
  ('63218068-e819-5b9f-9173-5ba35299a4d4'::uuid, 'fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, true, 2),
  ('d2565d15-8a32-559d-a990-fc5e6b5b747e'::uuid, 'fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, true, 3),
  ('c755c810-1a42-5058-9b32-460593db861a'::uuid, 'fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, false, 4),
  ('bd9ac562-c1b3-5dab-9450-1b841bcebcd2'::uuid, 'fe78a4cd-4ef5-587c-b993-d78a0ba6675d'::uuid, false, 5),
  ('d9fea0fc-0189-5fb3-ae94-e116606d6c96'::uuid, 'd5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, true, 1),
  ('d6f3ad47-6f42-5580-9203-081869fdafa0'::uuid, 'd5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, false, 2),
  ('41e1ce50-993c-5691-97b4-2fea6ce232ea'::uuid, 'd5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, false, 3),
  ('5294a730-ae9b-5593-a9f5-fe560e2495c5'::uuid, 'd5231f17-a353-5bcb-9dc1-479839a5ca3c'::uuid, false, 4),
  ('1ae3e05a-cff3-5168-9986-17d118157aa1'::uuid, '5238569e-6fcf-5704-b7b4-573892ddf443'::uuid, true, 1),
  ('4b23113b-29d1-5a38-bbe8-9a002eb9cdd0'::uuid, '5238569e-6fcf-5704-b7b4-573892ddf443'::uuid, false, 2),
  ('9b110781-3bd6-52b7-b9dd-db71fb8e5fec'::uuid, 'cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, true, 1),
  ('4f1057e4-d3fa-5a3e-9123-40e634c48558'::uuid, 'cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, false, 2),
  ('beb97291-fab0-5b48-aa81-e727c3a440f9'::uuid, 'cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, false, 3),
  ('72109881-d82a-5643-991e-787b1a9170eb'::uuid, 'cc1528a8-c7ff-5a00-a096-b61117ca226b'::uuid, false, 4),
  ('099b251b-171a-5d1f-b1e0-44ecc625c6ad'::uuid, '253a5334-b496-5aeb-8543-4adf670a2322'::uuid, true, 1),
  ('cfd214e9-6361-5d2b-9014-c116443e54f4'::uuid, '253a5334-b496-5aeb-8543-4adf670a2322'::uuid, false, 2),
  ('21c7053f-f691-5534-b642-084559448204'::uuid, '253a5334-b496-5aeb-8543-4adf670a2322'::uuid, false, 3),
  ('7d80cf49-ceac-5969-b4ef-0c53a84a2783'::uuid, '253a5334-b496-5aeb-8543-4adf670a2322'::uuid, false, 4),
  ('74f6f5f2-f765-5ee9-b659-40b2f49151d8'::uuid, 'b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, true, 1),
  ('79946c66-3192-5003-b2dc-bc3378ace691'::uuid, 'b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, true, 2),
  ('648ccaf4-f60a-5997-a6d6-d61f315edc76'::uuid, 'b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, true, 3),
  ('bbfa20f8-e22e-5bb9-a631-e433ca1dce5c'::uuid, 'b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, false, 4),
  ('fbea0045-b820-5303-88ef-c295249800b1'::uuid, 'b39b7daf-2e0b-573c-9e95-fa5f3ce9341d'::uuid, false, 5),
  ('3f75d3a2-96e1-5e82-a8dd-e2ce39b4281f'::uuid, '7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, true, 1),
  ('0919501c-94d7-50c4-9021-deeaeed53f1e'::uuid, '7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, false, 2),
  ('00bca9ad-c731-5ea2-b991-f511bade21fa'::uuid, '7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, false, 3),
  ('9d0510ad-5c44-58d4-a460-67dbb6bbf513'::uuid, '7f42c513-6c8e-5c09-a647-8c2694481642'::uuid, false, 4),
  ('5b3439d0-9dfd-5194-9663-c5b9fce2fa65'::uuid, '47f05123-3264-5abb-a1f2-efc5cb43e404'::uuid, false, 1),
  ('d4fd1ed0-e79d-5a9e-bc91-d1dc21dc1619'::uuid, '47f05123-3264-5abb-a1f2-efc5cb43e404'::uuid, true, 2),
  ('aaf6b2d3-98f1-58ad-9a12-d0795ff79d3c'::uuid, '665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, true, 1),
  ('407687f9-b0d8-50c5-ba68-b3998200e073'::uuid, '665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, false, 2),
  ('b5b2b8a6-6382-5e2c-b533-473841af95c6'::uuid, '665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, false, 3),
  ('0bfb05c9-ad92-5ec4-ba7b-4ea26c181e0b'::uuid, '665330e6-8542-5d7b-b3b8-b05fd728eff0'::uuid, false, 4),
  ('1871f99d-c98b-54d7-957b-ffb6f224f88f'::uuid, 'da0131ee-d1ed-56f3-ae7d-3e1496eaff86'::uuid, true, 1),
  ('94fc63f3-bc19-53f5-9513-d54dd1d10d1e'::uuid, 'da0131ee-d1ed-56f3-ae7d-3e1496eaff86'::uuid, false, 2),
  ('be117d4f-75bc-51ff-bee7-5bdbad716a57'::uuid, 'da0131ee-d1ed-56f3-ae7d-3e1496eaff86'::uuid, false, 3),
  ('495ea392-ae2e-5a9b-8591-9cafbb6f05e5'::uuid, '4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, true, 1),
  ('2a5137b4-8354-58f2-b39e-dca11d83cae5'::uuid, '4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, true, 2),
  ('2041e290-3e7a-5609-a611-666e610d2fb8'::uuid, '4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, true, 3),
  ('b0472233-e1cc-535a-9fd3-c14baeb6fddb'::uuid, '4b30053a-bafb-54b7-8a23-8f2f254ff67b'::uuid, false, 4),
  ('f4eef08f-3fb2-5763-a243-d67d3dc747d7'::uuid, '2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, false, 1),
  ('27a0c8f7-7e3d-5b80-a61f-aa1d380b79c2'::uuid, '2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, true, 2),
  ('b7fee8c3-d166-5cf2-bd05-e0fdf2ff1afb'::uuid, '2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, false, 3),
  ('c5903bc4-381a-5ff9-89a3-363706b39795'::uuid, '2faebcf4-3ec0-579f-9166-701a5b6b97eb'::uuid, false, 4),
  ('87eb37e2-bd46-5872-b1bc-c0ec4b29cf99'::uuid, '53a3ed0b-0644-50aa-8915-3a4dc2a3bfd8'::uuid, true, 1),
  ('6951be70-5fea-54b5-9d40-fb7ef5073839'::uuid, '53a3ed0b-0644-50aa-8915-3a4dc2a3bfd8'::uuid, false, 2),
  ('3d59a30a-ee5f-5df5-a352-c0bfa47e94b0'::uuid, '59bc2376-150d-5dd2-a8e6-55e2aa83a80b'::uuid, true, 1),
  ('4cadd86f-c18b-5833-ab21-987bc7d88424'::uuid, '59bc2376-150d-5dd2-a8e6-55e2aa83a80b'::uuid, false, 2),
  ('4013fa43-dd86-5a12-b473-9a34afd90fb8'::uuid, '59bc2376-150d-5dd2-a8e6-55e2aa83a80b'::uuid, false, 3),
  ('24391fb6-8441-5d92-8137-2198e795e80d'::uuid, '37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, true, 1),
  ('7211c470-1e61-50e3-94ce-afa26cf354c3'::uuid, '37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, false, 2),
  ('264bf287-69aa-5892-9c99-a596f2c42292'::uuid, '37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, false, 3),
  ('b9970760-980c-5f2e-a4fe-37dc1f137b94'::uuid, '37dc3fb9-49e1-56f0-aa6c-b04881783a7f'::uuid, false, 4),
  ('0d76cd6f-0c04-5d50-b0fc-d21098fe6c8d'::uuid, '1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, true, 1),
  ('15454ae2-203f-55c3-8709-7757ef1f69f1'::uuid, '1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, true, 2),
  ('5a73278c-6372-52bb-a975-e201ea2a6e14'::uuid, '1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, true, 3),
  ('dc3fe5b9-df2c-5c0e-a399-f3d2b398726d'::uuid, '1bdd5b1c-d274-560f-b1ff-9cd5184f7fdc'::uuid, false, 4),
  ('07e40b14-2de9-59ee-b929-2c1a3a96dc83'::uuid, '955f7cff-31eb-5898-bd51-805b519c8631'::uuid, true, 1),
  ('24f090cb-fd6e-5109-96a1-3c2add0e864f'::uuid, '955f7cff-31eb-5898-bd51-805b519c8631'::uuid, false, 2),
  ('09bf7acb-b6ee-5c27-85fe-72ad131550fa'::uuid, '955f7cff-31eb-5898-bd51-805b519c8631'::uuid, false, 3),
  ('df160018-122d-51cf-8f54-eaaa72e2feae'::uuid, '955f7cff-31eb-5898-bd51-805b519c8631'::uuid, false, 4),
  ('948b0dd4-4018-5a83-a48d-05c68d49e2f7'::uuid, '2ec25635-5726-5311-9294-e4d2efdb9e82'::uuid, false, 1),
  ('ea511eab-3330-55c4-865d-d3d1d6e03379'::uuid, '2ec25635-5726-5311-9294-e4d2efdb9e82'::uuid, true, 2),
  ('1fe93c45-5dcb-5017-a6f9-532569bbe63e'::uuid, '2f91ed48-58eb-5fe0-ad17-27c1af2f22e9'::uuid, true, 1),
  ('aba638ad-3b58-5685-92fa-0417334bfaee'::uuid, '2f91ed48-58eb-5fe0-ad17-27c1af2f22e9'::uuid, false, 2),
  ('24a1fafc-2a97-55b1-9851-ebbe5b8ad96a'::uuid, '2f91ed48-58eb-5fe0-ad17-27c1af2f22e9'::uuid, false, 3),
  ('668291bf-f514-5eb6-817c-af9635eb47dd'::uuid, '56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, true, 1),
  ('98d0fa60-fab6-5a64-a6a9-20e442a3e4f8'::uuid, '56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, false, 2),
  ('43d1e492-d5fe-5af3-92a6-8029a9a3731b'::uuid, '56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, false, 3),
  ('b5adb761-d127-5459-a32f-d149426f173d'::uuid, '56cd5313-74e7-5a0f-b68f-5bc994e2db4e'::uuid, false, 4),
  ('9f80337b-a3e2-57eb-99de-a69bc81f5893'::uuid, 'ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, true, 1),
  ('290a3e28-c0fc-515b-bed0-36ed65afc94a'::uuid, 'ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, true, 2),
  ('e1574fb7-0298-5d1a-9b69-2090a6fe3f63'::uuid, 'ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, true, 3),
  ('63a59a7d-7c79-5e61-a545-e263fc7906e0'::uuid, 'ba4db518-4292-5bb3-8f9c-c35788bd97d7'::uuid, false, 4),
  ('7ed0a2fa-5f41-5d1e-a3c9-4c07d61909eb'::uuid, '82159a37-e240-52a4-8670-ee2020226175'::uuid, false, 1),
  ('16d3f70b-43d1-5410-8295-24efca8758b3'::uuid, '82159a37-e240-52a4-8670-ee2020226175'::uuid, true, 2),
  ('5cd22c96-365d-5b0b-83c6-e11f5f11bd91'::uuid, '82159a37-e240-52a4-8670-ee2020226175'::uuid, false, 3),
  ('c6836912-9b73-570a-ad2b-5a336ea3c786'::uuid, '82159a37-e240-52a4-8670-ee2020226175'::uuid, false, 4),
  ('b2fccf01-1b00-50c3-99ba-8a269e218c6b'::uuid, 'f396f78e-3441-5418-b6ed-abddf1580c8a'::uuid, true, 1),
  ('77894321-81a5-5db0-a6c1-23dcdd6e8bcb'::uuid, 'f396f78e-3441-5418-b6ed-abddf1580c8a'::uuid, false, 2),
  ('13d817aa-f922-5ca4-8aef-94f0e59bab28'::uuid, '1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, true, 1),
  ('fec71c28-c952-58a1-a025-0a0cae5e694f'::uuid, '1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, false, 2),
  ('1b573223-b57a-5888-877e-8fe0270940ef'::uuid, '1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, false, 3),
  ('10f56a28-7203-510f-9783-9dd3282b8c47'::uuid, '1092c7b3-32cd-5166-b7d6-88dc631c9eee'::uuid, false, 4),
  ('0273aa50-3151-5868-9e5b-a67e9423c248'::uuid, 'ac792cb2-e9b0-572a-968b-ec6a8365731f'::uuid, true, 1),
  ('e292fa0f-1635-526b-acea-0a5f9c7ac983'::uuid, 'ac792cb2-e9b0-572a-968b-ec6a8365731f'::uuid, false, 2),
  ('f565c7df-888d-5ee5-9736-2688816174eb'::uuid, 'ac792cb2-e9b0-572a-968b-ec6a8365731f'::uuid, false, 3),
  ('f97943a3-bb43-55db-982b-133d17a5903d'::uuid, '070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, true, 1),
  ('309ac295-a5fb-5a45-825a-83958ffcc2d7'::uuid, '070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, true, 2),
  ('c2cae7f6-0e7a-5998-8d01-e9945493614d'::uuid, '070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, true, 3),
  ('2146ecd3-1c6c-54e6-b17b-06d15aee2ec9'::uuid, '070dda7a-0cd3-5710-9d8b-d9aae9c78e2a'::uuid, false, 4),
  ('ee855387-dfb0-52b7-9eab-ce4d95287399'::uuid, 'b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, false, 1),
  ('213018d0-ce92-5917-8bd0-e74af26eda1d'::uuid, 'b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, true, 2),
  ('50277f58-7348-5c22-a648-adba048e84eb'::uuid, 'b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, false, 3),
  ('15ac682d-8b0f-5d1c-9297-97a0d3c69218'::uuid, 'b5a83dae-5ff5-57ed-a33f-073243f79f22'::uuid, false, 4),
  ('44e11471-edaf-55bc-9d93-9742c08a6bc4'::uuid, 'e0d7fb2e-9961-5b3b-a703-6b1fc8933619'::uuid, false, 1),
  ('9a85e5aa-cc93-594f-ac6d-1f1d77284ed3'::uuid, 'e0d7fb2e-9961-5b3b-a703-6b1fc8933619'::uuid, true, 2),
  ('968b9e37-b98b-57de-b5a8-35258664fbb4'::uuid, '3f8196f0-4eec-53de-bf78-e65279c80154'::uuid, true, 1),
  ('526c6a9c-0062-5cbc-b15b-e63673be7cf9'::uuid, '3f8196f0-4eec-53de-bf78-e65279c80154'::uuid, false, 2),
  ('dca306d5-6658-59df-9dc2-7111dbceb284'::uuid, '3f8196f0-4eec-53de-bf78-e65279c80154'::uuid, false, 3),
  ('e59a7eca-357d-5f1b-a6f4-07408f343db5'::uuid, 'b342de40-f0f1-5a03-bda5-d8d3d0dfd53b'::uuid, false, 1),
  ('24494fc0-965a-5f62-b7f1-b950a53538fe'::uuid, 'b342de40-f0f1-5a03-bda5-d8d3d0dfd53b'::uuid, true, 2),
  ('9a5532c3-295c-59e9-9770-c537be7552a1'::uuid, 'b342de40-f0f1-5a03-bda5-d8d3d0dfd53b'::uuid, false, 3),
  ('78ad3dbf-78ae-58c6-b79a-37f5e01fabbe'::uuid, 'cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, true, 1),
  ('1889ef47-d3d7-558d-a50a-cc940042b872'::uuid, 'cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, true, 2),
  ('d4248e15-bd74-5fcf-8701-3d18b1728b5a'::uuid, 'cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, false, 3),
  ('04445c02-257f-5aa3-9f9e-39d9f36feac0'::uuid, 'cf0c27cb-cd06-5edb-8c16-818a44868bcd'::uuid, false, 4),
  ('ed7ef50a-ac7e-575d-aadd-b1b16ecbbf29'::uuid, 'd3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, true, 1),
  ('28f111df-96b1-5de0-a883-d70528de74d2'::uuid, 'd3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, false, 2),
  ('e9975abc-a5c9-5b11-af6b-fc2c474939c7'::uuid, 'd3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, false, 3),
  ('7d2a47c7-ba2b-5df3-b45b-7662beeff433'::uuid, 'd3de89ed-fd3b-53d6-9cac-b5a16074ef19'::uuid, false, 4),
  ('8be15a9e-68da-5133-a25b-8a450255318e'::uuid, '7b28dbf0-1896-5742-b643-9db11d5478e4'::uuid, true, 1),
  ('1308b110-e27e-5ccc-b979-7d2ed184de68'::uuid, '7b28dbf0-1896-5742-b643-9db11d5478e4'::uuid, false, 2),
  ('8259c8f3-1124-572e-b507-a6793569b8c2'::uuid, 'c627588a-de35-518a-ba22-d548b56036e2'::uuid, true, 1),
  ('a7479858-d7c2-5b57-a208-00be1a6b342f'::uuid, 'c627588a-de35-518a-ba22-d548b56036e2'::uuid, false, 2),
  ('10c5e079-6c45-53aa-a448-8e4fbcec3417'::uuid, 'c627588a-de35-518a-ba22-d548b56036e2'::uuid, false, 3),
  ('9ee9057a-d908-59a4-a7f7-fdeb72911897'::uuid, 'c182f240-9b25-512a-953a-0b1ecc349104'::uuid, true, 1),
  ('eec5f528-c1f5-525c-a7f3-5a35342eec91'::uuid, 'c182f240-9b25-512a-953a-0b1ecc349104'::uuid, false, 2),
  ('f68745d7-330a-5520-ae81-707b00874126'::uuid, 'c182f240-9b25-512a-953a-0b1ecc349104'::uuid, false, 3),
  ('51ab081f-5767-5b5e-a7ef-41d0d4c8978d'::uuid, '424315d5-929c-5c7b-b423-294851edb058'::uuid, true, 1),
  ('dd78e8ef-0f75-593a-8450-742af0c5d2bc'::uuid, '424315d5-929c-5c7b-b423-294851edb058'::uuid, true, 2),
  ('784fbbd2-7aa9-59b3-9a5b-dea10c6ddf05'::uuid, '424315d5-929c-5c7b-b423-294851edb058'::uuid, true, 3),
  ('07a5f4bb-ddfa-563c-9ffd-509b32ace1ca'::uuid, '424315d5-929c-5c7b-b423-294851edb058'::uuid, false, 4),
  ('606a176c-5b1e-5df5-96bc-97333911b138'::uuid, 'b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, false, 1),
  ('f779176b-085a-5d3b-8d3c-73b38088e888'::uuid, 'b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, true, 2),
  ('d3229544-88ff-5c5f-96d5-083ebcd3b151'::uuid, 'b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, false, 3),
  ('5ee65c92-bbd4-514c-b8ae-4eb787727fc2'::uuid, 'b8dd9e98-da6a-507f-9982-71f50dd3cf5c'::uuid, false, 4),
  ('aee37af7-05ed-51e3-801f-67749679e544'::uuid, '2cc24211-3eff-582e-8454-0d11b0b9363d'::uuid, true, 1),
  ('f9cfa59a-ab70-5b02-9ee1-d56b81ebae40'::uuid, '2cc24211-3eff-582e-8454-0d11b0b9363d'::uuid, false, 2),
  ('18b27a81-5cc9-5e60-811a-511641e5fe65'::uuid, '4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, false, 1),
  ('1eab13c4-7b73-5b16-ab3b-b7b43d039637'::uuid, '4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, false, 2),
  ('bbebaa15-14aa-551e-ad59-23537b600af3'::uuid, '4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, false, 3),
  ('6c317798-a65d-54b6-9c88-29ff118596e4'::uuid, '4b65b83e-1a28-5e75-8606-88d2a566f4db'::uuid, true, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- quiz_option_translations
insert into public.quiz_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('c6ac52a9-383a-5bff-81e9-c3b121c43774'::uuid, 'sq', 'Të shfaqet autoriteti i prindit ndaj fëmijës'),
  ('c6ac52a9-383a-5bff-81e9-c3b121c43774'::uuid, 'en', 'To show the parent''s authority over the child'),
  ('c6ac52a9-383a-5bff-81e9-c3b121c43774'::uuid, 'mk', 'Да се прикаже авторитетот на родителот во однос на детето'),
  ('69040bb0-9173-5890-8b32-afd136412e21'::uuid, 'sq', 'Të jetë i qartë dhe i njohur nga fëmija para se të nisë, jo vendim i papritur'),
  ('69040bb0-9173-5890-8b32-afd136412e21'::uuid, 'en', 'To be clear and known by the child in advance, not an arbitrary decision'),
  ('69040bb0-9173-5890-8b32-afd136412e21'::uuid, 'mk', 'Да биде јасен и познат на детето однапред, а не произволна одлука'),
  ('c23da703-2235-5b3d-8677-080dd377cc72'::uuid, 'sq', 'Të ndryshojë çdo ditë sipas humorit të të rriturve'),
  ('c23da703-2235-5b3d-8677-080dd377cc72'::uuid, 'en', 'To change every day depending on the parents'' mood'),
  ('c23da703-2235-5b3d-8677-080dd377cc72'::uuid, 'mk', 'Да се менува секој ден според расположението на родителите'),
  ('ef0dbc1f-a9c2-5a92-a573-8a6483e5ca10'::uuid, 'sq', 'Të zëvendësojë bisedën për sigurinë online në familje'),
  ('ef0dbc1f-a9c2-5a92-a573-8a6483e5ca10'::uuid, 'en', 'To replace the family conversation about online safety'),
  ('ef0dbc1f-a9c2-5a92-a573-8a6483e5ca10'::uuid, 'mk', 'Да го замени разговорот за онлајн безбедноста во семејството'),
  ('ca5c9565-dfc5-5976-87c0-5b60d5d29057'::uuid, 'sq', 'A përshtatet përmbajtja moshës së fëmijës?'),
  ('ca5c9565-dfc5-5976-87c0-5b60d5d29057'::uuid, 'en', 'Does the content fit the child''s age?'),
  ('ca5c9565-dfc5-5976-87c0-5b60d5d29057'::uuid, 'mk', 'Дали содржината му одговара на возраста?'),
  ('b557ed18-bfb7-54a0-8bac-131d242dc562'::uuid, 'sq', 'A e kupton fëmija çfarë po shikon?'),
  ('b557ed18-bfb7-54a0-8bac-131d242dc562'::uuid, 'en', 'Does the child understand what she is seeing?'),
  ('b557ed18-bfb7-54a0-8bac-131d242dc562'::uuid, 'mk', 'Дали детето разбира што гледа?'),
  ('7dbda1a1-c499-5c1a-b90d-fd9227955eed'::uuid, 'sq', 'A mund ta diskutojë me ne pa turp?'),
  ('7dbda1a1-c499-5c1a-b90d-fd9227955eed'::uuid, 'en', 'Can she talk about it with us without shame?'),
  ('7dbda1a1-c499-5c1a-b90d-fd9227955eed'::uuid, 'mk', 'Дали може да зборува за тоа со нас без срам?'),
  ('61eb3eea-0e00-5a19-be96-a816566b528c'::uuid, 'sq', 'A ka kanalet të rinj të lojërave këtë javë?'),
  ('61eb3eea-0e00-5a19-be96-a816566b528c'::uuid, 'en', 'Are there new game channels this week?'),
  ('61eb3eea-0e00-5a19-be96-a816566b528c'::uuid, 'mk', 'Дали има нови канали за игри оваа недела?'),
  ('622d37c0-9a28-5f6f-b449-1cd73948c352'::uuid, 'sq', 'Të lejojnë, sepse fëmija është i moshës së duhur për lojëra'),
  ('622d37c0-9a28-5f6f-b449-1cd73948c352'::uuid, 'en', 'To allow it, because the child is old enough for games'),
  ('622d37c0-9a28-5f6f-b449-1cd73948c352'::uuid, 'mk', 'Да го дозволат, бидејќи детето е на возраст за игри'),
  ('87f1e363-a47e-5738-9735-7cb3e8995d4d'::uuid, 'sq', 'Të kontrollojnë nëse lojë është e përshtatshme për moshën, të kërkojnë informacione të pavarura ose ta pyesin mësuesen, dhe t''i thonë fëmijës pse'),
  ('87f1e363-a47e-5738-9735-7cb3e8995d4d'::uuid, 'en', 'To check whether the game fits the age, look for independent information or ask the teacher, and explain the reason to the child'),
  ('87f1e363-a47e-5738-9735-7cb3e8995d4d'::uuid, 'mk', 'Да проверат дали играта соодветствува на возраста, да побараат независни информации или да го прашаат наставникот, и да му го објаснат reasonто на детето'),
  ('d07c1a5c-b601-5a17-b18e-71c9dc037e35'::uuid, 'sq', 'Të ndalojnë çdo lojë me dhuna pa asnjë shpjegim'),
  ('d07c1a5c-b601-5a17-b18e-71c9dc037e35'::uuid, 'en', 'To ban every game with fighting, without any explanation'),
  ('d07c1a5c-b601-5a17-b18e-71c9dc037e35'::uuid, 'mk', 'Да ги забранат сите игри со борба, без никакво објаснување'),
  ('10641bfb-029c-5f49-8bfb-0091968eadba'::uuid, 'sq', 'T''i thonë fëmijës ta fajësojë veten që kërkoi ta shohë'),
  ('10641bfb-029c-5f49-8bfb-0091968eadba'::uuid, 'en', 'To tell the child it is her own fault for asking to watch it'),
  ('10641bfb-029c-5f49-8bfb-0091968eadba'::uuid, 'mk', 'Да му кажат на детето дека неговата е вината што побарала да го гледа'),
  ('9f94c952-72a5-5be1-b88c-1ea1cdafbf2e'::uuid, 'sq', 'E saktë'),
  ('9f94c952-72a5-5be1-b88c-1ea1cdafbf2e'::uuid, 'en', 'True'),
  ('9f94c952-72a5-5be1-b88c-1ea1cdafbf2e'::uuid, 'mk', 'Тачно'),
  ('5d543729-d7c0-5ad6-a8d4-66cfdf808e6d'::uuid, 'sq', 'E pasaktë'),
  ('5d543729-d7c0-5ad6-a8d4-66cfdf808e6d'::uuid, 'en', 'False'),
  ('5d543729-d7c0-5ad6-a8d4-66cfdf808e6d'::uuid, 'mk', 'Неточно'),
  ('9523db3a-4b0f-52cf-bdae-8ec039a0b85a'::uuid, 'sq', 'Të ndryshojë rregullin për herë të fundit, sepse fëmija ka qenë i/z i shoqërueshëm'),
  ('9523db3a-4b0f-52cf-bdae-8ec039a0b85a'::uuid, 'en', 'To change the rule for the last time, because the child has been good company'),
  ('9523db3a-4b0f-52cf-bdae-8ec039a0b85a'::uuid, 'mk', 'Да го смени правилото последен пат, бидејќи детето било добро друштво'),
  ('8e0bda76-aae9-52ea-9528-742ff2fde282'::uuid, 'sq', 'Asnjë veprim i veçantë; rregulli i gjumit zbatohet njësoj pavarësisht nga ajo që u parë'),
  ('8e0bda76-aae9-52ea-9528-742ff2fde282'::uuid, 'en', 'No special action; the sleep rule applies the same way regardless of what was watched'),
  ('8e0bda76-aae9-52ea-9528-742ff2fde282'::uuid, 'mk', 'Ниту едно посебно дејствие; правилото за сон важи исто како и дали нешто се гледало'),
  ('9ffc4701-deb0-5220-9779-a2adcb510ac2'::uuid, 'sq', 'T''i ndërpritë të gjitha videot që fëmija ka parë, për t''i dhënë mend'),
  ('9ffc4701-deb0-5220-9779-a2adcb510ac2'::uuid, 'en', 'To delete every video the child watched, to clear his head'),
  ('9ffc4701-deb0-5220-9779-a2adcb510ac2'::uuid, 'mk', 'Да ги избрише сите видеа што детето ги гледало, за да му се прочисти умот'),
  ('19048d9b-910a-5c84-94f9-9a7c79b72b6a'::uuid, 'sq', 'Të kërkohet nga fëmija një listë e videove që ka parë gjatë ditës'),
  ('19048d9b-910a-5c84-94f9-9a7c79b72b6a'::uuid, 'en', 'To ask the child for a list of the videos watched during the day'),
  ('19048d9b-910a-5c84-94f9-9a7c79b72b6a'::uuid, 'mk', 'Да се побара од детето список на видеата што ги гледало денот'),
  ('9dc522cc-4bc2-5773-92f7-e8846af958cb'::uuid, 'sq', 'T''i lejohet të vazhdojë vetë, sepse kërkimi nuk është i rrezikshëm'),
  ('9dc522cc-4bc2-5773-92f7-e8846af958cb'::uuid, 'en', 'Let her continue alone, because searching is not dangerous'),
  ('9dc522cc-4bc2-5773-92f7-e8846af958cb'::uuid, 'mk', 'Да ѝ се дозволи да продолжи сама, бидејќи пребарувањето не е опасно'),
  ('4dc8a3e6-e7fb-589b-a1c4-f476888f483e'::uuid, 'sq', 'Të kërkohet së bashku me prindin, duke parë rezultatin e parë që hapet'),
  ('4dc8a3e6-e7fb-589b-a1c4-f476888f483e'::uuid, 'en', 'To search together with a parent, looking at the first result that opens'),
  ('4dc8a3e6-e7fb-589b-a1c4-f476888f483e'::uuid, 'mk', 'Да се бара заедно со родителот, гледајќи го првиот резултат што се отвора'),
  ('7fde8301-0f86-5d67-a933-7c6f6cee8d2b'::uuid, 'sq', 'T''i ndalohet plotësisht çdo kërkim në internet për gjithmonë'),
  ('7fde8301-0f86-5d67-a933-7c6f6cee8d2b'::uuid, 'en', 'To ban any internet search completely and forever'),
  ('7fde8301-0f86-5d67-a933-7c6f6cee8d2b'::uuid, 'mk', 'Да му се забрат целосно и засекогаш секое пребарување на интернет'),
  ('e61dcd96-db94-5d56-b483-78cef51d314d'::uuid, 'sq', 'Të përdoret vetëm fjalëkyçja e fëmijës për të gjetur përgjigjen'),
  ('e61dcd96-db94-5d56-b483-78cef51d314d'::uuid, 'en', 'To use only the child''s own nickname to find the answer'),
  ('e61dcd96-db94-5d56-b483-78cef51d314d'::uuid, 'mk', 'Да се користи само надimeкот на детето за да се најде одговорот'),
  ('b38c91a2-dc1e-55a2-bedc-9d8b34bc957e'::uuid, 'sq', 'Adresa e shtëpisë ku banon'),
  ('b38c91a2-dc1e-55a2-bedc-9d8b34bc957e'::uuid, 'en', 'The address of the house where they live'),
  ('b38c91a2-dc1e-55a2-bedc-9d8b34bc957e'::uuid, 'mk', 'Адресата на куќата во која живеат'),
  ('19c8fac9-0f11-5233-acbb-4fb9d084736b'::uuid, 'sq', 'Numri i telefonit të prindit'),
  ('19c8fac9-0f11-5233-acbb-4fb9d084736b'::uuid, 'en', 'The parent''s phone number'),
  ('19c8fac9-0f11-5233-acbb-4fb9d084736b'::uuid, 'mk', 'Телефонскиот број на родителот'),
  ('386addac-ce68-59a7-9b70-7a9b1ee42d5b'::uuid, 'sq', 'Kodi i sekretit i llogarisë së lojës'),
  ('386addac-ce68-59a7-9b70-7a9b1ee42d5b'::uuid, 'en', 'The secret code of the game account'),
  ('386addac-ce68-59a7-9b70-7a9b1ee42d5b'::uuid, 'mk', 'Тajниот код на игровата сметка'),
  ('4691fbf7-d3c1-5102-a389-888e241b88ac'::uuid, 'sq', 'Emri i një kafeneje ku prindërit takohen herë pas here'),
  ('4691fbf7-d3c1-5102-a389-888e241b88ac'::uuid, 'en', 'The name of a cafe where the parents sometimes meet'),
  ('4691fbf7-d3c1-5102-a389-888e241b88ac'::uuid, 'mk', 'Името на кафере каде родителите понекогаш се состануваат'),
  ('81ccb2a0-e7e8-561f-9228-619847b2f7eb'::uuid, 'sq', 'T''i jepet vetëm emri i shkollës, pa asnjë adresë tjetër'),
  ('81ccb2a0-e7e8-561f-9228-619847b2f7eb'::uuid, 'en', 'To give only the school name and no other detail'),
  ('81ccb2a0-e7e8-561f-9228-619847b2f7eb'::uuid, 'mk', 'Да му се даде само името на училиштето и ништо друго'),
  ('b52764fd-c5d9-5834-9049-dcaf40be9638'::uuid, 'sq', 'Të mos i jepet asnjë informacion dhe të raportohet menjëherë te prindi ose te ndihmesa e lojës'),
  ('b52764fd-c5d9-5834-9049-dcaf40be9638'::uuid, 'en', 'To give no information at all and report it at once to a parent or to the in-game help'),
  ('b52764fd-c5d9-5834-9049-dcaf40be9638'::uuid, 'mk', 'Да не се даде никаква информација и веднаш да се пријави на родителот или на помошта во играта'),
  ('875e9da1-2f38-51a9-83dd-901de2ecf9b7'::uuid, 'sq', 'Të pranohen monedat, sepse nuk kushtojnë para reale'),
  ('875e9da1-2f38-51a9-83dd-901de2ecf9b7'::uuid, 'en', 'To accept the coins, because they do not cost real money'),
  ('875e9da1-2f38-51a9-83dd-901de2ecf9b7'::uuid, 'mk', 'Да се прифатат монетите, бидејќи не чини вистински пари'),
  ('40f1c6ce-4f2c-5eee-a90f-2b2893fbc813'::uuid, 'sq', 'Të pranohen monedat, por të kërkohet më vonë një adresë email-i për dërgesën'),
  ('40f1c6ce-4f2c-5eee-a90f-2b2893fbc813'::uuid, 'en', 'To accept the coins but ask for an email address later for the delivery'),
  ('40f1c6ce-4f2c-5eee-a90f-2b2893fbc813'::uuid, 'mk', 'Да се прифатат монетите, но подоцна да се побара имејл за испорака'),
  ('288d1d41-9485-575e-8e4f-f6fc8be311b7'::uuid, 'sq', 'E saktë'),
  ('288d1d41-9485-575e-8e4f-f6fc8be311b7'::uuid, 'en', 'True'),
  ('288d1d41-9485-575e-8e4f-f6fc8be311b7'::uuid, 'mk', 'Тачно'),
  ('4fe58cd4-7366-56d6-b834-fb7c17e183db'::uuid, 'sq', 'E pasaktë'),
  ('4fe58cd4-7366-56d6-b834-fb7c17e183db'::uuid, 'en', 'False'),
  ('4fe58cd4-7366-56d6-b834-fb7c17e183db'::uuid, 'mk', 'Неточно'),
  ('43f8daa2-7bcb-5d4c-8aa1-b392c7615c13'::uuid, 'sq', 'Vetëm administratori i lojës është i sigurt, përfolësit e tjerë jo'),
  ('43f8daa2-7bcb-5d4c-8aa1-b392c7615c13'::uuid, 'en', 'Only the game administrator is safe, the other players are not'),
  ('43f8daa2-7bcb-5d4c-8aa1-b392c7615c13'::uuid, 'mk', 'Само администраторот на играта е безбеден, останатите играчи не се'),
  ('bef7c200-04ae-5097-95b6-b37a7a677918'::uuid, 'sq', 'Çdo person që fëmija nuk e takon personalisht është i panjohur'),
  ('bef7c200-04ae-5097-95b6-b37a7a677918'::uuid, 'en', 'Every person the child does not meet in person is a stranger'),
  ('bef7c200-04ae-5097-95b6-b37a7a677918'::uuid, 'mk', 'Секој човек кого детето не го сретнало лично е непознат'),
  ('df460584-d785-53d7-aa2f-ceb89b6010ba'::uuid, 'sq', 'Ato që kanë emër real janë më të sigurta se ata me pseudonim'),
  ('df460584-d785-53d7-aa2f-ceb89b6010ba'::uuid, 'en', 'Those with a real name are safer than those with a nickname'),
  ('df460584-d785-53d7-aa2f-ceb89b6010ba'::uuid, 'mk', 'Оние со вистинско име се посигурни од оние со псевдоним'),
  ('63f9277a-cbe6-5473-a9d3-9514743cc5fb'::uuid, 'sq', 'Rregulli varet nga sa përfolës ka aktualisht në lojë'),
  ('63f9277a-cbe6-5473-a9d3-9514743cc5fb'::uuid, 'en', 'The rule depends on how many players are in the game right now'),
  ('63f9277a-cbe6-5473-a9d3-9514743cc5fb'::uuid, 'mk', 'Правилото зависи од тоа колку играчи има во моментов во играта'),
  ('4549aa60-3902-53ae-8e90-3c44eabad008'::uuid, 'sq', 'Mesazhi thjesht përmend emrin e fëmijës'),
  ('4549aa60-3902-53ae-8e90-3c44eabad008'::uuid, 'en', 'The message simply mentions the child''s name'),
  ('4549aa60-3902-53ae-8e90-3c44eabad008'::uuid, 'mk', 'Пораката само го наведува името на детето'),
  ('8b8986ed-48fb-55f5-9eaa-40648393ff8b'::uuid, 'sq', 'Premtim i dhuratës ose i monedave me kusht që të klikohet një lidhje ose të instalohet diçka'),
  ('8b8986ed-48fb-55f5-9eaa-40648393ff8b'::uuid, 'en', 'A promised gift or coins on condition that a link is clicked or something is installed'),
  ('8b8986ed-48fb-55f5-9eaa-40648393ff8b'::uuid, 'mk', 'Обещание подарок или монети со услов да се кликне линк или да се инсталира нешто'),
  ('09589d88-c1e2-502a-8956-fb0292eac048'::uuid, 'sq', 'Lojë që fëmija e ka instaluar vetë më parë'),
  ('09589d88-c1e2-502a-8956-fb0292eac048'::uuid, 'en', 'A game the child has already installed herself'),
  ('09589d88-c1e2-502a-8956-fb0292eac048'::uuid, 'mk', 'Игра што детето веќе ја инсталирало само'),
  ('65d698ed-7a83-5d57-8beb-0b21e4a1fbbb'::uuid, 'sq', 'Video e shkarkuar nga kanali i rregullt i fëmijës'),
  ('65d698ed-7a83-5d57-8beb-0b21e4a1fbbb'::uuid, 'en', 'A video downloaded from the child''s regular channel'),
  ('65d698ed-7a83-5d57-8beb-0b21e4a1fbbb'::uuid, 'mk', 'Видео преземано од редовниот канал на детето'),
  ('88fbd691-61ff-57e7-9493-7736ad83fa6d'::uuid, 'sq', 'Të kërkojë emrin e lojës dhe ta verifikojë në faqen zyrtare'),
  ('88fbd691-61ff-57e7-9493-7736ad83fa6d'::uuid, 'en', 'To ask for the game name and verify it on the official page'),
  ('88fbd691-61ff-57e7-9493-7736ad83fa6d'::uuid, 'mk', 'Да го побара името на играта и да ја провери на официјалната страница'),
  ('977b0117-c142-597a-b233-379e0c36d41d'::uuid, 'sq', 'Të mos e instalojë asgjë nga një mesazh'),
  ('977b0117-c142-597a-b233-379e0c36d41d'::uuid, 'en', 'To not install anything that arrives by message'),
  ('977b0117-c142-597a-b233-379e0c36d41d'::uuid, 'mk', 'Да не инсталира ништо што доаѓа по порака'),
  ('cdf4143e-a131-5e01-ae3b-9254ffb0c331'::uuid, 'sq', 'Të mos e ndajë kodin e sekretit me askënd'),
  ('cdf4143e-a131-5e01-ae3b-9254ffb0c331'::uuid, 'en', 'To not share the secret code with anyone'),
  ('cdf4143e-a131-5e01-ae3b-9254ffb0c331'::uuid, 'mk', 'Да не го споделува тајниот код со никој'),
  ('615d7eeb-5713-5750-a2f8-a1941270710d'::uuid, 'sq', 'Të përgjigjet menjëherë për të parë se çfarë thonë'),
  ('615d7eeb-5713-5750-a2f8-a1941270710d'::uuid, 'en', 'To reply right away to see what they say'),
  ('615d7eeb-5713-5750-a2f8-a1941270710d'::uuid, 'mk', 'Да одговори веднаш за да види што велат'),
  ('84bc967d-712f-5cfb-bbd0-085c0c0cb983'::uuid, 'sq', 'Të hiqet çdo kontroll për të ruajtur besimin e fëmijës'),
  ('84bc967d-712f-5cfb-bbd0-085c0c0cb983'::uuid, 'en', 'To remove all checks in order to keep the child''s trust'),
  ('84bc967d-712f-5cfb-bbd0-085c0c0cb983'::uuid, 'mk', 'Да се укинат сите проверки за да се зачува довербата на детето'),
  ('30a90e17-c3c4-5d7b-9930-999d5b51b0e6'::uuid, 'sq', 'T''i thuhet fëmijës se kontrolli është për sigurinë e tij dhe se pajisja është e familjes, duke vazhduar kontrollin e rregullt pa spiunim të çdo mesazhi'),
  ('30a90e17-c3c4-5d7b-9930-999d5b51b0e6'::uuid, 'en', 'To tell the child the check is for their own safety and the device belongs to the family, while keeping the regular check without spying on every message'),
  ('30a90e17-c3c4-5d7b-9930-999d5b51b0e6'::uuid, 'mk', 'Да му се каже на детето дека проверката е за неговата безбедност и дека уредот е на семејството, а редовната проверка да продолжи без шпионирање на секоја порака'),
  ('51588a91-d43a-587f-8bb3-a39bafa1afc1'::uuid, 'sq', 'Të lexohen të gjitha mesazhet në fshehtësi, për të qenë i sigurt'),
  ('51588a91-d43a-587f-8bb3-a39bafa1afc1'::uuid, 'en', 'To read all messages in secret, just to be safe'),
  ('51588a91-d43a-587f-8bb3-a39bafa1afc1'::uuid, 'mk', 'Да се читаат сите пораки тајно, само за да биде сигурно'),
  ('2558867d-f974-5565-87a1-c506c42fcfb9'::uuid, 'sq', 'T''i thuhet fëmijës se kontrolli nuk është i nevojshëm, por të vazhdohet njësoj'),
  ('2558867d-f974-5565-87a1-c506c42fcfb9'::uuid, 'en', 'To tell the child the check is unnecessary, but to continue it anyway'),
  ('2558867d-f974-5565-87a1-c506c42fcfb9'::uuid, 'mk', 'Да му се каже дека проверката не е потребна, но сепак да се продолжи'),
  ('e980efca-9d1c-59ed-b17d-e0c75768e8c8'::uuid, 'sq', 'E saktë'),
  ('e980efca-9d1c-59ed-b17d-e0c75768e8c8'::uuid, 'en', 'True'),
  ('e980efca-9d1c-59ed-b17d-e0c75768e8c8'::uuid, 'mk', 'Тачно'),
  ('6cd09c20-fa68-53de-90b5-15758994e7c8'::uuid, 'sq', 'E pasaktë'),
  ('6cd09c20-fa68-53de-90b5-15758994e7c8'::uuid, 'en', 'False'),
  ('6cd09c20-fa68-53de-90b5-15758994e7c8'::uuid, 'mk', 'Неточно'),
  ('0e08daca-47bb-5e43-891b-32011b1d58a3'::uuid, 'sq', 'Të dalë vetëm nëse dhurata është shumë e madhe'),
  ('0e08daca-47bb-5e43-891b-32011b1d58a3'::uuid, 'en', 'To leave only if the gift is very big'),
  ('0e08daca-47bb-5e43-891b-32011b1d58a3'::uuid, 'mk', 'Да излезе само ако подарокот е многу голем'),
  ('028fa2ca-13e3-51bb-a43a-bbcf8301defd'::uuid, 'sq', 'Të mos dalë nga platforma, të mos japë asnjë informacion dhe ta thonë menjëherë prindit ose ta raportojë'),
  ('028fa2ca-13e3-51bb-a43a-bbcf8301defd'::uuid, 'en', 'To stay on the platform, give no information and tell a parent at once or report it'),
  ('028fa2ca-13e3-51bb-a43a-bbcf8301defd'::uuid, 'mk', 'Да остане на платформата, да не дава никаква информација и веднаш да му каже на родителот или да го пријави'),
  ('9084b7a3-32b5-5616-b6cc-ac8dec711ed3'::uuid, 'sq', 'Të kërkojë në internet nëse mesazhi është i vërtetë'),
  ('9084b7a3-32b5-5616-b6cc-ac8dec711ed3'::uuid, 'en', 'To search online whether the message is genuine'),
  ('9084b7a3-32b5-5616-b6cc-ac8dec711ed3'::uuid, 'mk', 'Да пребара на интернет дали пораката е вистинска'),
  ('e2e914d7-866b-5ac6-9e60-af2e8ee8c176'::uuid, 'sq', 'Të pranojë por të mos përdorë email-in e shkollës'),
  ('e2e914d7-866b-5ac6-9e60-af2e8ee8c176'::uuid, 'en', 'To accept it but not use the school email'),
  ('e2e914d7-866b-5ac6-9e60-af2e8ee8c176'::uuid, 'mk', 'Да го прими но да не го користи е-мејлот на училиштето'),
  ('4533add0-0044-57f4-a4a0-25e150732faf'::uuid, 'sq', 'Aty ku pajisja përdoret vetëm për video dhe nuk ka të dhëna personale ose financiare'),
  ('4533add0-0044-57f4-a4a0-25e150732faf'::uuid, 'en', 'The device is used only for video and holds no personal or financial data'),
  ('4533add0-0044-57f4-a4a0-25e150732faf'::uuid, 'mk', 'Уредот се користи само за видео и не содржи лични или финансиски податоци'),
  ('b60f15bb-1c13-5f64-a914-57ed42e7fd0e'::uuid, 'sq', 'Aty ku pajisja është e shtrenjtë, pavarësisht moshës së fëmijëve'),
  ('b60f15bb-1c13-5f64-a914-57ed42e7fd0e'::uuid, 'en', 'The device is expensive, regardless of the children''s age'),
  ('b60f15bb-1c13-5f64-a914-57ed42e7fd0e'::uuid, 'mk', 'Каде што уредот е скап, без оглед на возраста на децата'),
  ('3bd02fdc-37c6-5b38-8e4d-8944760c234e'::uuid, 'sq', 'Aty ku pajisja është gjithmonë në salloni familjes'),
  ('3bd02fdc-37c6-5b38-8e4d-8944760c234e'::uuid, 'en', 'The device is located in the family living room'),
  ('3bd02fdc-37c6-5b38-8e4d-8944760c234e'::uuid, 'mk', 'Каде што уредот секогаш се наоѓа во дневната соба на семејството'),
  ('c10fa69f-2392-553a-84f0-5abf139c8c68'::uuid, 'sq', 'Aty ku pajisja nuk ka lidhje me internetin'),
  ('c10fa69f-2392-553a-84f0-5abf139c8c68'::uuid, 'en', 'The device has no internet connection'),
  ('c10fa69f-2392-553a-84f0-5abf139c8c68'::uuid, 'mk', 'Каде што уредот нема интернет врска'),
  ('c5a793aa-98b0-505e-80b6-4bc435c80438'::uuid, 'sq', 'Fjalëkalim i gjatë me fjalë të rastësishme dhe të pavarura'),
  ('c5a793aa-98b0-505e-80b6-4bc435c80438'::uuid, 'en', 'A long password made of random, unrelated words'),
  ('c5a793aa-98b0-505e-80b6-4bc435c80438'::uuid, 'mk', 'Долга лозинка од случајни, неповрзани зборови'),
  ('3bf03488-9265-587d-90c5-79f57fffe45b'::uuid, 'sq', 'Verifikim dy-faktorësh aktiv me kode në numrin e prindit'),
  ('3bf03488-9265-587d-90c5-79f57fffe45b'::uuid, 'en', 'Two-factor authentication on with codes going to the parent''s number'),
  ('3bf03488-9265-587d-90c5-79f57fffe45b'::uuid, 'mk', 'Вклучена двостепена автентикација со кодови на бројот на родителот'),
  ('636848cd-d6d7-5724-b6df-d79ce3ba1f5b'::uuid, 'sq', 'Regjistrim vetëm i pajisjeve që familja i beson'),
  ('636848cd-d6d7-5724-b6df-d79ce3ba1f5b'::uuid, 'en', 'Registering only the devices the family trusts'),
  ('636848cd-d6d7-5724-b6df-d79ce3ba1f5b'::uuid, 'mk', 'Регистрирање само на уредите на кои им верува семејството'),
  ('7dadd34c-6a8d-56ea-b2d9-cab30da59c61'::uuid, 'sq', 'Ruajtja e fjalëkalimit vetëm në foton e galerisë së telefonit'),
  ('7dadd34c-6a8d-56ea-b2d9-cab30da59c61'::uuid, 'en', 'Keeping the password only in a photo in the phone gallery'),
  ('7dadd34c-6a8d-56ea-b2d9-cab30da59c61'::uuid, 'mk', 'Чување на лозинката само во фотографија во галеријата на телефонот'),
  ('1cdcdc6e-7749-5f12-97f2-cd71a2907e23'::uuid, 'sq', 'Përdorimi i datës së lindjes si pjesë e fjalëkalimit'),
  ('1cdcdc6e-7749-5f12-97f2-cd71a2907e23'::uuid, 'en', 'Using a birth date as part of the password'),
  ('1cdcdc6e-7749-5f12-97f2-cd71a2907e23'::uuid, 'mk', 'Користење на датумот на раѓање како дел од лозинката'),
  ('aa730d30-a553-5761-a406-2c60803694ce'::uuid, 'sq', 'Krijoni llogari të veçantë për çdo fëmijë, aktivizoni rregullat e përmbajtjes dhe kontrollin e bletjeve'),
  ('aa730d30-a553-5761-a406-2c60803694ce'::uuid, 'en', 'Create a separate account for each child, enable content rules and purchase controls'),
  ('aa730d30-a553-5761-a406-2c60803694ce'::uuid, 'mk', 'Создајте одделна сметка за секое дете, вклучете правила за содржина и контрола на куповините'),
  ('7fdaa58b-29f1-5c42-89b1-2c9b1846c0b0'::uuid, 'sq', 'Ndërroni fjalëkalimin e llogarisë dhe vazhdoni si më parë'),
  ('7fdaa58b-29f1-5c42-89b1-2c9b1846c0b0'::uuid, 'en', 'Change the account password and continue as before'),
  ('7fdaa58b-29f1-5c42-89b1-2c9b1846c0b0'::uuid, 'mk', 'Променете ја лозинката на сметката и продолжете како порано'),
  ('1be3761a-71ce-5eef-87a1-18b1f3335bce'::uuid, 'sq', 'Hiqeni internetin nga shtëpia për një javë'),
  ('1be3761a-71ce-5eef-87a1-18b1f3335bce'::uuid, 'en', 'Cut the internet from the home for a week'),
  ('1be3761a-71ce-5eef-87a1-18b1f3335bce'::uuid, 'mk', 'Исклучете го интернетот од домот за една недела'),
  ('e3d1e64d-4a06-552d-8715-49e332a04ca5'::uuid, 'sq', 'Kërkoni që fëmija të paguajë vetë për bletjen me para të xhesë'),
  ('e3d1e64d-4a06-552d-8715-49e332a04ca5'::uuid, 'en', 'Ask the child to repay the purchase with pocket money'),
  ('e3d1e64d-4a06-552d-8715-49e332a04ca5'::uuid, 'mk', 'Побарајте од детето да ја врати куповината со џепарча'),
  ('dd744fc4-093c-5f86-8afc-c061cbdba56d'::uuid, 'sq', 'E saktë'),
  ('dd744fc4-093c-5f86-8afc-c061cbdba56d'::uuid, 'en', 'True'),
  ('dd744fc4-093c-5f86-8afc-c061cbdba56d'::uuid, 'mk', 'Тачно'),
  ('57e73637-fb33-59f8-a131-b6f5743307bd'::uuid, 'sq', 'E pasaktë'),
  ('57e73637-fb33-59f8-a131-b6f5743307bd'::uuid, 'en', 'False'),
  ('57e73637-fb33-59f8-a131-b6f5743307bd'::uuid, 'mk', 'Неточно'),
  ('4229c541-e41c-511f-9ecf-1866b359c43c'::uuid, 'sq', 'Sa pak sa të jetë e mundur, vetëm pajisjet që familja i beson'),
  ('4229c541-e41c-511f-9ecf-1866b359c43c'::uuid, 'en', 'As few as possible, only the devices the family trusts'),
  ('4229c541-e41c-511f-9ecf-1866b359c43c'::uuid, 'mk', 'Што помалку што е можно, само уредите на кои им верува семејството'),
  ('0181f641-f779-57d4-83cc-17aff7cd27fe'::uuid, 'sq', 'Të gjitha pajisjet që janë lidhur me internetin në shtëpi'),
  ('0181f641-f779-57d4-83cc-17aff7cd27fe'::uuid, 'en', 'All devices in the home that are connected to the internet'),
  ('0181f641-f779-57d4-83cc-17aff7cd27fe'::uuid, 'mk', 'Сите уреди во домот што се поврзани со интернет'),
  ('bff1f3d2-eb09-5486-a948-70e28ef4e2d5'::uuid, 'sq', 'Të paktën pesë, për siguri'),
  ('bff1f3d2-eb09-5486-a948-70e28ef4e2d5'::uuid, 'en', 'At least five, for safety'),
  ('bff1f3d2-eb09-5486-a948-70e28ef4e2d5'::uuid, 'mk', 'Најмалку пет, за сигурност'),
  ('66e368c7-214f-5e60-8b05-16d9b7e6cc5f'::uuid, 'sq', 'Nuk ka rëndësi, regjistrimi nuk është i nevojshëm'),
  ('66e368c7-214f-5e60-8b05-16d9b7e6cc5f'::uuid, 'en', 'It does not matter, registration is not needed'),
  ('66e368c7-214f-5e60-8b05-16d9b7e6cc5f'::uuid, 'mk', 'Не е важно, регистрацијата не е потребна'),
  ('04f0dd44-93f6-5f4c-930c-d107c260f861'::uuid, 'sq', 'Sepse do të shohin emailin, të dhënat bankare dhe historikun e bletjeve të prindit'),
  ('04f0dd44-93f6-5f4c-930c-d107c260f861'::uuid, 'en', 'Because they would see the parent''s email, banking data and purchase history'),
  ('04f0dd44-93f6-5f4c-930c-d107c260f861'::uuid, 'mk', 'Бидејќи би ги гледале е-поштата, банкарските податоци и историјата на куповините на родителот'),
  ('0ee8c5d0-d829-5f1b-a1da-51f3d684016f'::uuid, 'sq', 'Sepse llogaria e prindit është shumë e re dhe nuk ka material video'),
  ('0ee8c5d0-d829-5f1b-a1da-51f3d684016f'::uuid, 'en', 'Because the parent''s account is too new and has no video content'),
  ('0ee8c5d0-d829-5f1b-a1da-51f3d684016f'::uuid, 'mk', 'Бидејќи сметката на родителот е премногу нова и нема видео содржина'),
  ('d1183587-60c4-5256-bd62-6b8d92f8b743'::uuid, 'sq', 'Sepe fëmijët nuk mund të përdorin telefonin e prindit fizikisht'),
  ('d1183587-60c4-5256-bd62-6b8d92f8b743'::uuid, 'en', 'Because children cannot physically use the parent''s phone'),
  ('d1183587-60c4-5256-bd62-6b8d92f8b743'::uuid, 'mk', 'Бидејќи децата не можат физички да го користат телефонот на родителот'),
  ('de0ff8fa-36cc-5ebd-afcc-0396744698d5'::uuid, 'sq', 'Sepse llogaria e prindit ka më shumë hapësirë ruaje'),
  ('de0ff8fa-36cc-5ebd-afcc-0396744698d5'::uuid, 'en', 'Because the parent''s account has more storage space'),
  ('de0ff8fa-36cc-5ebd-afcc-0396744698d5'::uuid, 'mk', 'Бидејќи сметката на родителот има повеќе простор за чување'),
  ('a942c621-6176-5e36-9750-0a89601759a7'::uuid, 'sq', 'Bllokim ose leje prindërore për çdo bletje'),
  ('a942c621-6176-5e36-9750-0a89601759a7'::uuid, 'en', 'Blocking or parental approval for every purchase'),
  ('a942c621-6176-5e36-9750-0a89601759a7'::uuid, 'mk', 'Блокирање или родителско одобрување за секоја куповина'),
  ('63218068-e819-5b9f-9173-5ba35299a4d4'::uuid, 'sq', 'Filtrim të reklamave dhe përmbajtjes për të rriturit'),
  ('63218068-e819-5b9f-9173-5ba35299a4d4'::uuid, 'en', 'Filtering of ads and adult content'),
  ('63218068-e819-5b9f-9173-5ba35299a4d4'::uuid, 'mk', 'Филтрирање на рекламите и содржината за возрасни'),
  ('d2565d15-8a32-559d-a990-fc5e6b5b747e'::uuid, 'sq', 'Kufi kohor për lojërat dhe bletjet brenda aplikacioneve'),
  ('d2565d15-8a32-559d-a990-fc5e6b5b747e'::uuid, 'en', 'A time limit for games and in-app purchases'),
  ('d2565d15-8a32-559d-a990-fc5e6b5b747e'::uuid, 'mk', 'Временско ограничување за игрите и куповините во апликациите'),
  ('c755c810-1a42-5058-9b32-460593db861a'::uuid, 'sq', 'Emër i plotë me mbiemër në profil'),
  ('c755c810-1a42-5058-9b32-460593db861a'::uuid, 'en', 'A full name with surname in the profile'),
  ('c755c810-1a42-5058-9b32-460593db861a'::uuid, 'mk', 'Целосно име со презиме во профилот'),
  ('bd9ac562-c1b3-5dab-9450-1b841bcebcd2'::uuid, 'sq', 'Leje për instalim të çdo aplikacioni pa kontroll'),
  ('bd9ac562-c1b3-5dab-9450-1b841bcebcd2'::uuid, 'en', 'Permission to install any app without control'),
  ('bd9ac562-c1b3-5dab-9450-1b841bcebcd2'::uuid, 'mk', 'Дозвола за инсталирање на која било апликација без контрола'),
  ('d9fea0fc-0189-5fb3-ae94-e116606d6c96'::uuid, 'sq', 'Prindi e shqyrton lojën dhe e blen vetë në llogarinë e fëmijës, me konfirmim në telefon'),
  ('d9fea0fc-0189-5fb3-ae94-e116606d6c96'::uuid, 'en', 'The parent reviews the game and buys it for the child''s account, with confirmation on the phone'),
  ('d9fea0fc-0189-5fb3-ae94-e116606d6c96'::uuid, 'mk', 'Родителот ја проверува играта и ја купува сам на сметката на детето, со потврда на телефонот'),
  ('d6f3ad47-6f42-5580-9203-081869fdafa0'::uuid, 'sq', 'Fëmija kalon te profili i familjes dhe e blen vetë, sepse aty lejohen bletjet'),
  ('d6f3ad47-6f42-5580-9203-081869fdafa0'::uuid, 'en', 'The child switches to the family profile and buys it, since purchases are allowed there'),
  ('d6f3ad47-6f42-5580-9203-081869fdafa0'::uuid, 'mk', 'Детето преминува на семејниот профил и ја купува само, бидејќи таму се дозволени куповините'),
  ('41e1ce50-993c-5691-97b4-2fea6ce232ea'::uuid, 'sq', 'Prindi e mbyll plotësisht tabletin për një muaj'),
  ('41e1ce50-993c-5691-97b4-2fea6ce232ea'::uuid, 'en', 'The parent bans the tablet completely for a month'),
  ('41e1ce50-993c-5691-97b4-2fea6ce232ea'::uuid, 'mk', 'Родителот целосно го забранува таблетот за еден месец'),
  ('5294a730-ae9b-5593-a9f5-fe560e2495c5'::uuid, 'sq', 'Prindi ndryshon emrin e profilit të fëmijës në emrin e vet'),
  ('5294a730-ae9b-5593-a9f5-fe560e2495c5'::uuid, 'en', 'The parent changes the child''s profile name to their own name'),
  ('5294a730-ae9b-5593-a9f5-fe560e2495c5'::uuid, 'mk', 'Родителот го менува името на детскиот профил со своето име'),
  ('1ae3e05a-cff3-5168-9986-17d118157aa1'::uuid, 'sq', 'E saktë'),
  ('1ae3e05a-cff3-5168-9986-17d118157aa1'::uuid, 'en', 'True'),
  ('1ae3e05a-cff3-5168-9986-17d118157aa1'::uuid, 'mk', 'Тачно'),
  ('4b23113b-29d1-5a38-bbe8-9a002eb9cdd0'::uuid, 'sq', 'E pasaktë'),
  ('4b23113b-29d1-5a38-bbe8-9a002eb9cdd0'::uuid, 'en', 'False'),
  ('4b23113b-29d1-5a38-bbe8-9a002eb9cdd0'::uuid, 'mk', 'Неточно'),
  ('9b110781-3bd6-52b7-b9dd-db71fb8e5fec'::uuid, 'sq', 'Emri i fëmijës ose një inicial'),
  ('9b110781-3bd6-52b7-b9dd-db71fb8e5fec'::uuid, 'en', 'The child''s first name or an initial'),
  ('9b110781-3bd6-52b7-b9dd-db71fb8e5fec'::uuid, 'mk', 'Името на детето или иницијал'),
  ('4f1057e4-d3fa-5a3e-9123-40e634c48558'::uuid, 'sq', 'Emri i plotë me mbiemër, që të duket më profesional'),
  ('4f1057e4-d3fa-5a3e-9123-40e634c48558'::uuid, 'en', 'The full name with surname, so it looks more professional'),
  ('4f1057e4-d3fa-5a3e-9123-40e634c48558'::uuid, 'mk', 'Целосното име со презиме, за да изгледа по-професионално'),
  ('beb97291-fab0-5b48-aa81-e727c3a440f9'::uuid, 'sq', 'Emri i qytetit ku jeton fëmija'),
  ('beb97291-fab0-5b48-aa81-e727c3a440f9'::uuid, 'en', 'The name of the city where the child lives'),
  ('beb97291-fab0-5b48-aa81-e727c3a440f9'::uuid, 'mk', 'Името на градот каде што живее детето'),
  ('72109881-d82a-5643-991e-787b1a9170eb'::uuid, 'sq', 'Emri i shkollës së fëmijës'),
  ('72109881-d82a-5643-991e-787b1a9170eb'::uuid, 'en', 'The name of the child''s school'),
  ('72109881-d82a-5643-991e-787b1a9170eb'::uuid, 'mk', 'Името на училиштето на детето'),
  ('099b251b-171a-5d1f-b1e0-44ecc625c6ad'::uuid, 'sq', 'Gjurmimi jep një histori të plotë lëvizjeje, ndërsa kontrolli i rregullave vendos kushte të qarta për përdorimin'),
  ('099b251b-171a-5d1f-b1e0-44ecc625c6ad'::uuid, 'en', 'Tracking gives a full history of movement, while rule-based control sets clear conditions for use'),
  ('099b251b-171a-5d1f-b1e0-44ecc625c6ad'::uuid, 'mk', 'Следењето дава целосна историја на движењето, а контролата на правила поставува јасни услови за употребата'),
  ('cfd214e9-6361-5d2b-9014-c116443e54f4'::uuid, 'sq', 'Të dyja janë të njëjta gjë me emra të ndryshëm'),
  ('cfd214e9-6361-5d2b-9014-c116443e54f4'::uuid, 'en', 'Both are the same thing under different names'),
  ('cfd214e9-6361-5d2b-9014-c116443e54f4'::uuid, 'mk', 'Двете се истото со различни имиња'),
  ('21c7053f-f691-5534-b642-084559448204'::uuid, 'sq', 'Gjurmimi kërkon internet, kontrolli i rregullave nuk'),
  ('21c7053f-f691-5534-b642-084559448204'::uuid, 'en', 'Tracking requires internet, rule-based control does not'),
  ('21c7053f-f691-5534-b642-084559448204'::uuid, 'mk', 'Следењето бара интернет, контролата на правила не бара'),
  ('7d80cf49-ceac-5969-b4ef-0c53a84a2783'::uuid, 'sq', 'Kontrolli i rregullave vepron vetëm në telefon, gjurmimi vetëm në tablet'),
  ('7d80cf49-ceac-5969-b4ef-0c53a84a2783'::uuid, 'en', 'Rule-based control works only on phones, tracking only on tablets'),
  ('7d80cf49-ceac-5969-b4ef-0c53a84a2783'::uuid, 'mk', 'Контролата на правила работи само на телефони, следењето само на таблети'),
  ('74f6f5f2-f765-5ee9-b659-40b2f49151d8'::uuid, 'sq', 'Koha: kufi ditor dhe orë gjumi të qarta'),
  ('74f6f5f2-f765-5ee9-b659-40b2f49151d8'::uuid, 'en', 'Time: a daily limit and clear bedtime'),
  ('74f6f5f2-f765-5ee9-b659-40b2f49151d8'::uuid, 'mk', 'Време: дневно ограничување и јасни часови за спиење'),
  ('79946c66-3192-5003-b2dc-bc3378ace691'::uuid, 'sq', 'Përmbajtja: filtrim sipas moshës dhe bllokim i aplikacioneve të pakërkimshme'),
  ('79946c66-3192-5003-b2dc-bc3378ace691'::uuid, 'en', 'Content: age-based filtering and blocking of intrusive apps'),
  ('79946c66-3192-5003-b2dc-bc3378ace691'::uuid, 'mk', 'Содржина: филтрирање според возраста и блокирање на натрапчиви апликации'),
  ('648ccaf4-f60a-5997-a6d6-d61f315edc76'::uuid, 'sq', 'Vendndodhja: njoftim i fëmijës kur kërkohet vendndodhja e tij'),
  ('648ccaf4-f60a-5997-a6d6-d61f315edc76'::uuid, 'en', 'Location: a notification to the child when their location is requested'),
  ('648ccaf4-f60a-5997-a6d6-d61f315edc76'::uuid, 'mk', 'Локација: известување до детето кога се бара неговата локација'),
  ('bbfa20f8-e22e-5bb9-a631-e433ca1dce5c'::uuid, 'sq', 'Bateria: kontrolli i karikimit të telefonit'),
  ('bbfa20f8-e22e-5bb9-a631-e433ca1dce5c'::uuid, 'en', 'Battery: controlling the phone charging'),
  ('bbfa20f8-e22e-5bb9-a631-e433ca1dce5c'::uuid, 'mk', 'Батерија: контрола на полнењето на телефонот'),
  ('fbea0045-b820-5303-88ef-c295249800b1'::uuid, 'sq', 'Ekipi: cilit anëtarë të familjes i lejohet hapja e telefonit'),
  ('fbea0045-b820-5303-88ef-c295249800b1'::uuid, 'en', 'Team: which family members may open the phone'),
  ('fbea0045-b820-5303-88ef-c295249800b1'::uuid, 'mk', 'Тим: кои членови на семејството смеат да го отвораат телефонот'),
  ('3f75d3a2-96e1-5e82-a8dd-e2ce39b4281f'::uuid, 'sq', 'Tregohen fëmijës cilësitë aktive, diskutohen rregullat dhe vendoset së bashku një kufi që i shpjegohet arsyeja'),
  ('3f75d3a2-96e1-5e82-a8dd-e2ce39b4281f'::uuid, 'en', 'Show the child the active settings, discuss the rules and agree together on a limit whose reason is explained'),
  ('3f75d3a2-96e1-5e82-a8dd-e2ce39b4281f'::uuid, 'mk', 'На детето му се покажуваат активните поставки, се дискутираат правилата и заедно се договара ограничување со објаснето оправдание'),
  ('0919501c-94d7-50c4-9021-deeaeed53f1e'::uuid, 'sq', 'Aktivizohet gjurmimi pa e njoftuar fëmijën, sepse është për sigurinë e tij'),
  ('0919501c-94d7-50c4-9021-deeaeed53f1e'::uuid, 'en', 'Tracking is enabled without notifying the child, because it is for his safety'),
  ('0919501c-94d7-50c4-9021-deeaeed53f1e'::uuid, 'mk', 'Следењето се вклучува без известување на детето, бидејќи е за неговата безбедност'),
  ('00bca9ad-c731-5ea2-b991-f511bade21fa'::uuid, 'sq', 'Telefoni i fëmijës konfiskohet për një muaj rresht'),
  ('00bca9ad-c731-5ea2-b991-f511bade21fa'::uuid, 'en', 'The child''s phone is confiscated for a whole month'),
  ('00bca9ad-c731-5ea2-b991-f511bade21fa'::uuid, 'mk', 'Телефонот на детето се конфискува месец ден'),
  ('9d0510ad-5c44-58d4-a460-67dbb6bbf513'::uuid, 'sq', 'Fëmijës i jepet një telefon më i ri me kontroll të integruar nga fabrika'),
  ('9d0510ad-5c44-58d4-a460-67dbb6bbf513'::uuid, 'en', 'The child is given a newer phone with factory-integrated control'),
  ('9d0510ad-5c44-58d4-a460-67dbb6bbf513'::uuid, 'mk', 'Детето добива понов телефон со вградена контрола од фабриката'),
  ('5b3439d0-9dfd-5194-9663-c5b9fce2fa65'::uuid, 'sq', 'E saktë'),
  ('5b3439d0-9dfd-5194-9663-c5b9fce2fa65'::uuid, 'en', 'True'),
  ('5b3439d0-9dfd-5194-9663-c5b9fce2fa65'::uuid, 'mk', 'Тачно'),
  ('d4fd1ed0-e79d-5a9e-bc91-d1dc21dc1619'::uuid, 'sq', 'E pasaktë'),
  ('d4fd1ed0-e79d-5a9e-bc91-d1dc21dc1619'::uuid, 'en', 'False'),
  ('d4fd1ed0-e79d-5a9e-bc91-d1dc21dc1619'::uuid, 'mk', 'Неточно'),
  ('aaf6b2d3-98f1-58ad-9a12-d0795ff79d3c'::uuid, 'sq', 'Kur ai nuk përgjigjet pas një ore'),
  ('aaf6b2d3-98f1-58ad-9a12-d0795ff79d3c'::uuid, 'en', 'When he does not answer after an hour'),
  ('aaf6b2d3-98f1-58ad-9a12-d0795ff79d3c'::uuid, 'mk', 'Кога не одговори по еден час'),
  ('407687f9-b0d8-50c5-ba68-b3998200e073'::uuid, 'sq', 'Çdo mbrëmje, para gjumit'),
  ('407687f9-b0d8-50c5-ba68-b3998200e073'::uuid, 'en', 'Every evening, before bedtime'),
  ('407687f9-b0d8-50c5-ba68-b3998200e073'::uuid, 'mk', 'Секоја вечер, пред спиењето'),
  ('b5b2b8a6-6382-5e2c-b533-473841af95c6'::uuid, 'sq', 'Çdo herë kur hapet aplikacioni i telefonit'),
  ('b5b2b8a6-6382-5e2c-b533-473841af95c6'::uuid, 'en', 'Every time a phone app is opened'),
  ('b5b2b8a6-6382-5e2c-b533-473841af95c6'::uuid, 'mk', 'Секој пат кога се отвора апликацијата на телефонот'),
  ('0bfb05c9-ad92-5ec4-ba7b-4ea26c181e0b'::uuid, 'sq', 'Gjithmonë në sfond, pa asnjë kusht'),
  ('0bfb05c9-ad92-5ec4-ba7b-4ea26c181e0b'::uuid, 'en', 'Always in the background, with no conditions'),
  ('0bfb05c9-ad92-5ec4-ba7b-4ea26c181e0b'::uuid, 'mk', 'Секогаш во позадина, без никакви услови'),
  ('1871f99d-c98b-54d7-957b-ffb6f224f88f'::uuid, 'sq', 'Sepse pajisja e shkollës është nën përgjegjësinë e shkollës dhe ndryshon nga ajo personale'),
  ('1871f99d-c98b-54d7-957b-ffb6f224f88f'::uuid, 'en', 'Because the school device is the school''s responsibility and differs from the personal one'),
  ('1871f99d-c98b-54d7-957b-ffb6f224f88f'::uuid, 'mk', 'Бидејќи училишниот уред е одговорност на училиштето и се разликува од личниот'),
  ('94fc63f3-bc19-53f5-9513-d54dd1d10d1e'::uuid, 'sq', 'Sepse pajisja personale duhet të mbahet gjithmonë në shtëpi'),
  ('94fc63f3-bc19-53f5-9513-d54dd1d10d1e'::uuid, 'en', 'Because the personal device must always stay at home'),
  ('94fc63f3-bc19-53f5-9513-d54dd1d10d1e'::uuid, 'mk', 'Бидејќи личниот уред секогаш треба да остане дома'),
  ('be117d4f-75bc-51ff-bee7-5bdbad716a57'::uuid, 'sq', 'Sepse mësuesit duhet të kontrollojnë çdo mesazh që fëmija dërgon'),
  ('be117d4f-75bc-51ff-bee7-5bdbad716a57'::uuid, 'en', 'Because teachers must check every message the child sends'),
  ('be117d4f-75bc-51ff-bee7-5bdbad716a57'::uuid, 'mk', 'Бидејќи наставниците мора да го проверуваат секоја порака што ја испраќа дететото'),
  ('495ea392-ae2e-5a9b-8591-9cafbb6f05e5'::uuid, 'sq', 'Kufi i orës së përdorimit'),
  ('495ea392-ae2e-5a9b-8591-9cafbb6f05e5'::uuid, 'en', 'A limit on usage time'),
  ('495ea392-ae2e-5a9b-8591-9cafbb6f05e5'::uuid, 'mk', 'Ограничување на времето на користење'),
  ('2a5137b4-8354-58f2-b39e-dca11d83cae5'::uuid, 'sq', 'Filtrim i përmbajtjes së papërshtatshme'),
  ('2a5137b4-8354-58f2-b39e-dca11d83cae5'::uuid, 'en', 'Filtering of unsuitable content'),
  ('2a5137b4-8354-58f2-b39e-dca11d83cae5'::uuid, 'mk', 'Филтрирање на несоодветна содржина'),
  ('2041e290-3e7a-5609-a611-666e610d2fb8'::uuid, 'sq', 'Bllokim i kontakteve të reja jashtë orarit të mësimit'),
  ('2041e290-3e7a-5609-a611-666e610d2fb8'::uuid, 'en', 'Blocking new contacts outside lesson hours'),
  ('2041e290-3e7a-5609-a611-666e610d2fb8'::uuid, 'mk', 'Блокирање на нови контакти надвор од часот'),
  ('b0472233-e1cc-535a-9fd3-c14baeb6fddb'::uuid, 'sq', 'Marrja e telefoni çdo mëngjes në hyrje të shkollës'),
  ('b0472233-e1cc-535a-9fd3-c14baeb6fddb'::uuid, 'en', 'Taking the phone every morning at the school entrance'),
  ('b0472233-e1cc-535a-9fd3-c14baeb6fddb'::uuid, 'mk', 'Преземање на телефонот секојно утро на влезот во училиштето'),
  ('f4eef08f-3fb2-5763-a243-d67d3dc747d7'::uuid, 'sq', 'T''i lëshoni të lidhet, sepse është një rrënojë falas'),
  ('f4eef08f-3fb2-5763-a243-d67d3dc747d7'::uuid, 'en', 'Let them connect, because it is a free network'),
  ('f4eef08f-3fb2-5763-a243-d67d3dc747d7'::uuid, 'mk', 'Да му дозволите да се поврзе, бидејќи тоа е бесплатна мрежа'),
  ('27a0c8f7-7e3d-5b80-a61f-aa1d380b79c2'::uuid, 'sq', 'Të mos lidhet menjëherë, të pyesë administratorin nëse është rrënojë zyrtare dhe të kontrollohet filtri'),
  ('27a0c8f7-7e3d-5b80-a61f-aa1d380b79c2'::uuid, 'en', 'Not to connect straight away, ask the administrator whether it is the official network and check the filter'),
  ('27a0c8f7-7e3d-5b80-a61f-aa1d380b79c2'::uuid, 'mk', 'Да не се поврзува веднаш, да го праша администраторот дали е официјална мрежа и да се провери филтерот'),
  ('b7fee8c3-d166-5cf2-bd05-e0fdf2ff1afb'::uuid, 'sq', 'Të merrni telefonin dhe ta mbani ju deri në fund të ditës'),
  ('b7fee8c3-d166-5cf2-bd05-e0fdf2ff1afb'::uuid, 'en', 'Take the phone and keep it yourself until the end of the day'),
  ('b7fee8c3-d166-5cf2-bd05-e0fdf2ff1afb'::uuid, 'mk', 'Да го земете телефонот и да го држите до крајот на дена'),
  ('c5903bc4-381a-5ff9-89a3-363706b39795'::uuid, 'sq', 'Të thoni se Wi-Fi në shkolla është krejt i sigurt'),
  ('c5903bc4-381a-5ff9-89a3-363706b39795'::uuid, 'en', 'Tell the child that Wi-Fi in schools is completely safe'),
  ('c5903bc4-381a-5ff9-89a3-363706b39795'::uuid, 'mk', 'Да му кажете дека Wi-Fi во училиштето е целосно безбеден'),
  ('87eb37e2-bd46-5872-b1bc-c0ec4b29cf99'::uuid, 'sq', 'E saktë'),
  ('87eb37e2-bd46-5872-b1bc-c0ec4b29cf99'::uuid, 'en', 'True'),
  ('87eb37e2-bd46-5872-b1bc-c0ec4b29cf99'::uuid, 'mk', 'Тачно'),
  ('6951be70-5fea-54b5-9d40-fb7ef5073839'::uuid, 'sq', 'E pasaktë'),
  ('6951be70-5fea-54b5-9d40-fb7ef5073839'::uuid, 'en', 'False'),
  ('6951be70-5fea-54b5-9d40-fb7ef5073839'::uuid, 'mk', 'Неточно'),
  ('3d59a30a-ee5f-5df5-a352-c0bfa47e94b0'::uuid, 'sq', 'Nëse VPN-ja dhe filtrat mbulojnë edhe pajisjet personale, apo duhet përdorur vetëm pajisja e shkollës'),
  ('3d59a30a-ee5f-5df5-a352-c0bfa47e94b0'::uuid, 'en', 'Whether the VPN and filters also cover personal devices, or only the school device should be used'),
  ('3d59a30a-ee5f-5df5-a352-c0bfa47e94b0'::uuid, 'mk', 'Дали VPN-от и филтрите ги покриваат и личните уреди, или треба да се користи само училишниот уред'),
  ('4cadd86f-c18b-5833-ab21-987bc7d88424'::uuid, 'sq', 'Sa ngjyra ka ikona e rrënojisë në ekran'),
  ('4cadd86f-c18b-5833-ab21-987bc7d88424'::uuid, 'en', 'How many colours the network icon has on the screen'),
  ('4cadd86f-c18b-5833-ab21-987bc7d88424'::uuid, 'mk', 'Колку бои има иконата на мрежата на екранот'),
  ('4013fa43-dd86-5a12-b473-9a34afd90fb8'::uuid, 'sq', 'A janë rregullat e familjes të njëjtë me ato të shkollës'),
  ('4013fa43-dd86-5a12-b473-9a34afd90fb8'::uuid, 'en', 'Whether the family rules are identical to the school rules'),
  ('4013fa43-dd86-5a12-b473-9a34afd90fb8'::uuid, 'mk', 'Дали семејните правила се идентични со оние на училиштето'),
  ('24391fb6-8441-5d92-8137-2198e795e80d'::uuid, 'sq', 'Të pyesni çfarë tha mësuesja dhe pse, para se të kundërtoni rregullin'),
  ('24391fb6-8441-5d92-8137-2198e795e80d'::uuid, 'en', 'Ask what the teacher said and why, before you contradict the rule'),
  ('24391fb6-8441-5d92-8137-2198e795e80d'::uuid, 'mk', 'Да прашате што речела наставничката и зошто, пред да го противречите правилото'),
  ('7211c470-1e61-50e3-94ce-afa26cf354c3'::uuid, 'sq', 'Të shkoni te shkolla të ankoheni menjëherë'),
  ('7211c470-1e61-50e3-94ce-afa26cf354c3'::uuid, 'en', 'Go to the school to complain straight away'),
  ('7211c470-1e61-50e3-94ce-afa26cf354c3'::uuid, 'mk', 'Веднаш да одите во училиштето да се пожалите'),
  ('264bf287-69aa-5892-9c99-a596f2c42292'::uuid, 'sq', 'T''i thoni se mësuesja ka plotë të drejtë dhe se telefoni duhet ndërprerë'),
  ('264bf287-69aa-5892-9c99-a596f2c42292'::uuid, 'en', 'Tell the child the teacher is right and phones should stop'),
  ('264bf287-69aa-5892-9c99-a596f2c42292'::uuid, 'mk', 'Да му кажете дека наставничката има целосно право и телефонот треба да престане'),
  ('b9970760-980c-5f2e-a4fe-37dc1f137b94'::uuid, 'sq', 'Të merrni telefonin e fëmijës për një javë'),
  ('b9970760-980c-5f2e-a4fe-37dc1f137b94'::uuid, 'en', 'Take the child''s phone away for a week'),
  ('b9970760-980c-5f2e-a4fe-37dc1f137b94'::uuid, 'mk', 'Да му го земете телефонот за една недела'),
  ('0d76cd6f-0c04-5d50-b0fc-d21098fe6c8d'::uuid, 'sq', 'Sa orë në ditë përdoret telefoni në klasë'),
  ('0d76cd6f-0c04-5d50-b0fc-d21098fe6c8d'::uuid, 'en', 'How many hours a day phones are used in class'),
  ('0d76cd6f-0c04-5d50-b0fc-d21098fe6c8d'::uuid, 'mk', 'Колку часа дневно се користи телефонот во одделението'),
  ('15454ae2-203f-55c3-8709-7757ef1f69f1'::uuid, 'sq', 'Çfarë bëhet me filtrin e internetit në pajisjet e shkollës'),
  ('15454ae2-203f-55c3-8709-7757ef1f69f1'::uuid, 'en', 'What happens with the internet filter on the school devices'),
  ('15454ae2-203f-55c3-8709-7757ef1f69f1'::uuid, 'mk', 'Што се случува со филтерот на интернетот на училишните уреди'),
  ('5a73278c-6372-52bb-a975-e201ea2a6e14'::uuid, 'sq', 'Me cilin kanal zyrtar mund të lidheni jashtë orarit'),
  ('5a73278c-6372-52bb-a975-e201ea2a6e14'::uuid, 'en', 'Which official channel you can use outside school hours'),
  ('5a73278c-6372-52bb-a975-e201ea2a6e14'::uuid, 'mk', 'По кој официјален канал можете да се поврзете надвор од работното време'),
  ('dc3fe5b9-df2c-5c0e-a399-f3d2b398726d'::uuid, 'sq', 'Sa shokë ka fëmija juaj në klasë'),
  ('dc3fe5b9-df2c-5c0e-a399-f3d2b398726d'::uuid, 'en', 'How many friends the child has in class'),
  ('dc3fe5b9-df2c-5c0e-a399-f3d2b398726d'::uuid, 'mk', 'Колку пријатели има вашето дете во одделението'),
  ('07e40b14-2de9-59ee-b929-2c1a3a96dc83'::uuid, 'sq', 'Të përkraheni arsyen dhe të mos e minoni mësuesen me "nuk ka të drejtë"'),
  ('07e40b14-2de9-59ee-b929-2c1a3a96dc83'::uuid, 'en', 'Support the reason and do not undermine the teacher with "she has no right"'),
  ('07e40b14-2de9-59ee-b929-2c1a3a96dc83'::uuid, 'mk', 'Да ја поддржите причината и да не ја поткопувате наставничката со „нема право“'),
  ('24f090cb-fd6e-5109-96a1-3c2add0e864f'::uuid, 'sq', 'Të thoni se edhe ju e mbani telefonin gjatë punës'),
  ('24f090cb-fd6e-5109-96a1-3c2add0e864f'::uuid, 'en', 'Say that you also keep your phone during work'),
  ('24f090cb-fd6e-5109-96a1-3c2add0e864f'::uuid, 'mk', 'Да кажете дека и вие го држите телефонот за време на работа'),
  ('09bf7acb-b6ee-5c27-85fe-72ad131550fa'::uuid, 'sq', 'Të kërkoni nga fëmija të mos dalë më në klasë'),
  ('09bf7acb-b6ee-5c27-85fe-72ad131550fa'::uuid, 'en', 'Ask the child never to come out of class again'),
  ('09bf7acb-b6ee-5c27-85fe-72ad131550fa'::uuid, 'mk', 'Да побарате од дететото повеќе да не излегува од часот'),
  ('df160018-122d-51cf-8f54-eaaa72e2feae'::uuid, 'sq', 'T''ia thoni mësueses se rregulli është i padrejtë'),
  ('df160018-122d-51cf-8f54-eaaa72e2feae'::uuid, 'en', 'Tell the teacher that the rule is unfair'),
  ('df160018-122d-51cf-8f54-eaaa72e2feae'::uuid, 'mk', 'Да ѝ кажете на наставничката дека правилото е нефер'),
  ('948b0dd4-4018-5a83-a48d-05c68d49e2f7'::uuid, 'sq', 'E saktë'),
  ('948b0dd4-4018-5a83-a48d-05c68d49e2f7'::uuid, 'en', 'True'),
  ('948b0dd4-4018-5a83-a48d-05c68d49e2f7'::uuid, 'mk', 'Тачно'),
  ('ea511eab-3330-55c4-865d-d3d1d6e03379'::uuid, 'sq', 'E pasaktë'),
  ('ea511eab-3330-55c4-865d-d3d1d6e03379'::uuid, 'en', 'False'),
  ('ea511eab-3330-55c4-865d-d3d1d6e03379'::uuid, 'mk', 'Неточно'),
  ('1fe93c45-5dcb-5017-a6f9-532569bbe63e'::uuid, 'sq', 'Sepse fëmija i dëgjon dy udhëheqës dhe ndjek atë që e bind më pak'),
  ('1fe93c45-5dcb-5017-a6f9-532569bbe63e'::uuid, 'en', 'Because the child hears two adults and follows the one they trust less'),
  ('1fe93c45-5dcb-5017-a6f9-532569bbe63e'::uuid, 'mk', 'Бидејќи дететото слуша два возрасни и го следи оној на кој помалку му се доверува'),
  ('aba638ad-3b58-5685-92fa-0417334bfaee'::uuid, 'sq', 'Sepse mësuesi ka më shumë përvojë me fëmijë'),
  ('aba638ad-3b58-5685-92fa-0417334bfaee'::uuid, 'en', 'Because the teacher has more experience with children'),
  ('aba638ad-3b58-5685-92fa-0417334bfaee'::uuid, 'mk', 'Бидејќи наставникот има повеќе искуство со деца'),
  ('24a1fafc-2a97-55b1-9851-ebbe5b8ad96a'::uuid, 'sq', 'Sepse mësuesi ka të drejtë ta heqë telefonin'),
  ('24a1fafc-2a97-55b1-9851-ebbe5b8ad96a'::uuid, 'en', 'Because the teacher has the right to take the phone away'),
  ('24a1fafc-2a97-55b1-9851-ebbe5b8ad96a'::uuid, 'mk', 'Бидејќи наставникот има право да го земе телефонот'),
  ('668291bf-f514-5eb6-817c-af9635eb47dd'::uuid, 'sq', 'Për gjëra që kërkojnë veprim, duke kërkuar përgjigje të shkruar që të mbetet shënim'),
  ('668291bf-f514-5eb6-817c-af9635eb47dd'::uuid, 'en', 'For things that need action, asking for a written answer so a record is kept'),
  ('668291bf-f514-5eb6-817c-af9635eb47dd'::uuid, 'mk', 'За работи што бараат дејствие, со барање на писмен одговор за да остане запис'),
  ('98d0fa60-fab6-5a64-a6a9-20e442a3e4f8'::uuid, 'sq', 'Për të shpërndarë lajme që duhen të gjithë pa asnjë kontroll'),
  ('98d0fa60-fab6-5a64-a6a9-20e442a3e4f8'::uuid, 'en', 'To spread news everyone needs without any check'),
  ('98d0fa60-fab6-5a64-a6a9-20e442a3e4f8'::uuid, 'mk', 'За ширење на вести што ги требаат сите без никаква проверка'),
  ('43d1e492-d5fe-5af3-92a6-8029a9a3731b'::uuid, 'sq', 'Për të diskutuar çështje private me prindë të tjerë'),
  ('43d1e492-d5fe-5af3-92a6-8029a9a3731b'::uuid, 'en', 'To discuss private matters with other parents'),
  ('43d1e492-d5fe-5af3-92a6-8029a9a3731b'::uuid, 'mk', 'За дискусија на приватни работи со други родители'),
  ('b5adb761-d127-5459-a32f-d149426f173d'::uuid, 'sq', 'Për të marrë detyrat e fëmijës në vend të tij'),
  ('b5adb761-d127-5459-a32f-d149426f173d'::uuid, 'en', 'To collect the child''s homework in their place'),
  ('b5adb761-d127-5459-a32f-d149426f173d'::uuid, 'mk', 'За преземање на домашното на дететото наместо него'),
  ('9f80337b-a3e2-57eb-99de-a69bc81f5893'::uuid, 'sq', 'Fëmija ka qenë i frikësuar ose i ankëshëm pas ndoshta një mesazhi'),
  ('9f80337b-a3e2-57eb-99de-a69bc81f5893'::uuid, 'en', 'The child has been scared or upset after possibly a message'),
  ('9f80337b-a3e2-57eb-99de-a69bc81f5893'::uuid, 'mk', 'Дететото било исплашено или загрижено поради веројатна порака'),
  ('290a3e28-c0fc-515b-bed0-36ed65afc94a'::uuid, 'sq', 'Mesazhi përmban foto, emra ose kërcënime'),
  ('290a3e28-c0fc-515b-bed0-36ed65afc94a'::uuid, 'en', 'The message contains photos, names or threats'),
  ('290a3e28-c0fc-515b-bed0-36ed65afc94a'::uuid, 'mk', 'Пораката содржи фотографии, име или закани'),
  ('e1574fb7-0298-5d1a-9b69-2090a6fe3f63'::uuid, 'sq', 'Dikush kërkon të takohet me fëmijën jashtë shkollës'),
  ('e1574fb7-0298-5d1a-9b69-2090a6fe3f63'::uuid, 'en', 'Someone asks to meet the child outside school'),
  ('e1574fb7-0298-5d1a-9b69-2090a6fe3f63'::uuid, 'mk', 'Некој побара средба со дететото надвор од училиштето'),
  ('63a59a7d-7c79-5e61-a545-e263fc7906e0'::uuid, 'sq', 'Fëmija nuk bie dakord me shokun për rezultatin e një loje'),
  ('63a59a7d-7c79-5e61-a545-e263fc7906e0'::uuid, 'en', 'The child disagrees with a friend about the result of a game'),
  ('63a59a7d-7c79-5e61-a545-e263fc7906e0'::uuid, 'mk', 'Дететото не се согласува со пријателот за резултатот од една игра'),
  ('7ed0a2fa-5f41-5d1e-a3c9-4c07d61909eb'::uuid, 'sq', 'T''iu përgjigjeni menjëherë në grup se mesazhi është i gabuar'),
  ('7ed0a2fa-5f41-5d1e-a3c9-4c07d61909eb'::uuid, 'en', 'Reply in the group straight away that the message is wrong'),
  ('7ed0a2fa-5f41-5d1e-a3c9-4c07d61909eb'::uuid, 'mk', 'Веднаш да ѝ одговорите во групата дека пораката е погрешна'),
  ('16d3f70b-43d1-5410-8295-24efca8758b3'::uuid, 'sq', 'Të njoftoni mësuesen, të ruajni provën me orën dhe të mos e përsëritni mesazhin'),
  ('16d3f70b-43d1-5410-8295-24efca8758b3'::uuid, 'en', 'Inform the teacher, keep the evidence with the time and do not repeat the message'),
  ('16d3f70b-43d1-5410-8295-24efca8758b3'::uuid, 'mk', 'Да ја известите наставничката, да го чувате доказот со времето и да не ја повторувате пораката'),
  ('5cd22c96-365d-5b0b-83c6-e11f5f11bd91'::uuid, 'sq', 'Të kërkoni nga të gjitha nënatë ta ndërtojnë një grup tjetër'),
  ('5cd22c96-365d-5b0b-83c6-e11f5f11bd91'::uuid, 'en', 'Ask all the mothers to build another group'),
  ('5cd22c96-365d-5b0b-83c6-e11f5f11bd91'::uuid, 'mk', 'Да побарате од сите мајки да изградат друга група'),
  ('c6836912-9b73-570a-ad2b-5a336ea3c786'::uuid, 'sq', 'Të prisni deri në mbledhjen e prindërve'),
  ('c6836912-9b73-570a-ad2b-5a336ea3c786'::uuid, 'en', 'Wait until the parents'' meeting'),
  ('c6836912-9b73-570a-ad2b-5a336ea3c786'::uuid, 'mk', 'Да почекате до собранието на родители'),
  ('b2fccf01-1b00-50c3-99ba-8a269e218c6b'::uuid, 'sq', 'E saktë'),
  ('b2fccf01-1b00-50c3-99ba-8a269e218c6b'::uuid, 'en', 'True'),
  ('b2fccf01-1b00-50c3-99ba-8a269e218c6b'::uuid, 'mk', 'Тачно'),
  ('77894321-81a5-5db0-a6c1-23dcdd6e8bcb'::uuid, 'sq', 'E pasaktë'),
  ('77894321-81a5-5db0-a6c1-23dcdd6e8bcb'::uuid, 'en', 'False'),
  ('77894321-81a5-5db0-a6c1-23dcdd6e8bcb'::uuid, 'mk', 'Неточно'),
  ('13d817aa-f922-5ca4-8aef-94f0e59bab28'::uuid, 'sq', 'Të dyja palët, me një marrëveshje të qartë për njoftim dhe veprim'),
  ('13d817aa-f922-5ca4-8aef-94f0e59bab28'::uuid, 'en', 'Both sides, with a clear agreement on notification and action'),
  ('13d817aa-f922-5ca4-8aef-94f0e59bab28'::uuid, 'mk', 'Двете страни, со јасен договор за известување и дејствување'),
  ('fec71c28-c952-58a1-a025-0a0cae5e694f'::uuid, 'sq', 'Vetëm shkolla, sepse ka pajisjet dhe rrënojinë'),
  ('fec71c28-c952-58a1-a025-0a0cae5e694f'::uuid, 'en', 'Only the school, because it has the devices and the network'),
  ('fec71c28-c952-58a1-a025-0a0cae5e694f'::uuid, 'mk', 'Само училиштето, бидејќи ги има уредите и мрежата'),
  ('1b573223-b57a-5888-877e-8fe0270940ef'::uuid, 'sq', 'Vetëm prindi, sepse ka vendosur rregullat e familjes'),
  ('1b573223-b57a-5888-877e-8fe0270940ef'::uuid, 'en', 'Only the parent, because the family rules were set at home'),
  ('1b573223-b57a-5888-877e-8fe0270940ef'::uuid, 'mk', 'Само родителот, бидејќи ги поставил семејните правила'),
  ('10f56a28-7203-510f-9783-9dd3282b8c47'::uuid, 'sq', 'Vetëm fëmija, sepse mban telefonin'),
  ('10f56a28-7203-510f-9783-9dd3282b8c47'::uuid, 'en', 'Only the child, because they hold the phone'),
  ('10f56a28-7203-510f-9783-9dd3282b8c47'::uuid, 'mk', 'Само дететото, бидејќи го држи телефонот'),
  ('0273aa50-3151-5868-9e5b-a67e9423c248'::uuid, 'sq', 'Të kuptohesh çfarë ndodhi para se të këshillosh, në vend që fëmija të mbyllë dhe të fshihë'),
  ('0273aa50-3151-5868-9e5b-a67e9423c248'::uuid, 'en', 'To understand what happened before advising, instead of the child shutting down and hiding it'),
  ('0273aa50-3151-5868-9e5b-a67e9423c248'::uuid, 'mk', 'Да се разбере што се случило пред да се советува, наместо детето да се затвори и да го скрие'),
  ('e292fa0f-1635-526b-acea-0a5f9c7ac983'::uuid, 'sq', 'Të kontrollosh nëse fëmija po të thotë të vërtetën'),
  ('e292fa0f-1635-526b-acea-0a5f9c7ac983'::uuid, 'en', 'To check whether the child is telling the truth'),
  ('e292fa0f-1635-526b-acea-0a5f9c7ac983'::uuid, 'mk', 'Да се провери дали детето зборува вистина'),
  ('f565c7df-888d-5ee5-9736-2688816174eb'::uuid, 'sq', 'Të zgjatësh bisedën sa më gjatë para se të ndërrosh temën'),
  ('f565c7df-888d-5ee5-9736-2688816174eb'::uuid, 'en', 'To extend the conversation as long as possible before changing the topic'),
  ('f565c7df-888d-5ee5-9736-2688816174eb'::uuid, 'mk', 'Да се разговорот продолжи што подолго пред да се смени темата'),
  ('f97943a3-bb43-55db-982b-133d17a5903d'::uuid, 'sq', 'Dëgjo deri në fund'),
  ('f97943a3-bb43-55db-982b-133d17a5903d'::uuid, 'en', 'Listen until the end'),
  ('f97943a3-bb43-55db-982b-133d17a5903d'::uuid, 'mk', 'Слушајте до крај'),
  ('309ac295-a5fb-5a45-825a-83958ffcc2d7'::uuid, 'sq', 'Mos akuso fëmijën'),
  ('309ac295-a5fb-5a45-825a-83958ffcc2d7'::uuid, 'en', 'Do not accuse the child'),
  ('309ac295-a5fb-5a45-825a-83958ffcc2d7'::uuid, 'mk', 'Не го обвинувајте детето'),
  ('c2cae7f6-0e7a-5998-8d01-e9945493614d'::uuid, 'sq', 'Lër hapësira që fëmija të bëjë pyetje'),
  ('c2cae7f6-0e7a-5998-8d01-e9945493614d'::uuid, 'en', 'Leave space for the child to ask questions'),
  ('c2cae7f6-0e7a-5998-8d01-e9945493614d'::uuid, 'mk', 'Оставете простор дететото да поставува прашања'),
  ('2146ecd3-1c6c-54e6-b17b-06d15aee2ec9'::uuid, 'sq', 'Kërko nga fëmija premtim se nuk do të zgjedhë më asnjë video'),
  ('2146ecd3-1c6c-54e6-b17b-06d15aee2ec9'::uuid, 'en', 'Ask the child to promise they will not choose another video'),
  ('2146ecd3-1c6c-54e6-b17b-06d15aee2ec9'::uuid, 'mk', 'Побарајте од детето да обеща дека повеќе нема да избира видео'),
  ('ee855387-dfb0-52b7-9eab-ce4d95287399'::uuid, 'sq', 'Të thoni: "Çka po bën? Mos më thuaj për këto gjëra" dhe ta mbyllni lojën'),
  ('ee855387-dfb0-52b7-9eab-ce4d95287399'::uuid, 'en', 'Say "What are you doing? Stop telling me about this stuff" and close the game'),
  ('ee855387-dfb0-52b7-9eab-ce4d95287399'::uuid, 'mk', 'Да кажете „Што правиш? Престани да ми кажуваш за ова“ и да ја затворите играта'),
  ('213018d0-ce92-5917-8bd0-e74af26eda1d'::uuid, 'sq', 'Të qetësoheni, të pyesni çfarë po ndodh dhe t''i thoni se nuk ka gjë që nuk mund ta kuptosh bashkë me të'),
  ('213018d0-ce92-5917-8bd0-e74af26eda1d'::uuid, 'en', 'Stay calm, ask what is happening, and tell the child that nothing is impossible to understand together'),
  ('213018d0-ce92-5917-8bd0-e74af26eda1d'::uuid, 'mk', 'Да останете спокојни, да прашате што се случува и да му кажете дека нема ништо што не може заедно да се разбере'),
  ('50277f58-7348-5c22-a648-adba048e84eb'::uuid, 'sq', 'Të merrni telefonin nga dora e fëmijës pa pyetur dhe ta kontrolloni vetë'),
  ('50277f58-7348-5c22-a648-adba048e84eb'::uuid, 'en', 'Take the phone out of the child''s hand without asking and check it yourself'),
  ('50277f58-7348-5c22-a648-adba048e84eb'::uuid, 'mk', 'Да го земете телефонот од раката на детето без да прашате и да го проверите сами'),
  ('15ac682d-8b0f-5d1c-9297-97a0d3c69218'::uuid, 'sq', 'Të shkaktoni panik duke i thënë se dikush po e ndjek'),
  ('15ac682d-8b0f-5d1c-9297-97a0d3c69218'::uuid, 'en', 'Create panic by telling the child someone is stalking them'),
  ('15ac682d-8b0f-5d1c-9297-97a0d3c69218'::uuid, 'mk', 'Да предизвите паника му кажувајќи дека некој ги следи'),
  ('44e11471-edaf-55bc-9d93-9742c08a6bc4'::uuid, 'sq', 'E saktë'),
  ('44e11471-edaf-55bc-9d93-9742c08a6bc4'::uuid, 'en', 'True'),
  ('44e11471-edaf-55bc-9d93-9742c08a6bc4'::uuid, 'mk', 'Тачно'),
  ('9a85e5aa-cc93-594f-ac6d-1f1d77284ed3'::uuid, 'sq', 'E pasaktë'),
  ('9a85e5aa-cc93-594f-ac6d-1f1d77284ed3'::uuid, 'en', 'False'),
  ('9a85e5aa-cc93-594f-ac6d-1f1d77284ed3'::uuid, 'mk', 'Неточно'),
  ('968b9e37-b98b-57de-b5a8-35258664fbb4'::uuid, 'sq', 'Sepse ata nuk e kuptojnë ende kuptimin e rrezikut në mënyrë abstrakte'),
  ('968b9e37-b98b-57de-b5a8-35258664fbb4'::uuid, 'en', 'Because they do not yet grasp risk in abstract terms'),
  ('968b9e37-b98b-57de-b5a8-35258664fbb4'::uuid, 'mk', 'Затоа што се уште не го разбираат ризикот на апстрактен начин'),
  ('526c6a9c-0062-5cbc-b15b-e63673be7cf9'::uuid, 'sq', 'Sepse nuk u intereson asgjë që ndodh online'),
  ('526c6a9c-0062-5cbc-b15b-e63673be7cf9'::uuid, 'en', 'Because they are not interested in anything that happens online'),
  ('526c6a9c-0062-5cbc-b15b-e63673be7cf9'::uuid, 'mk', 'Затоа што не се интересираат за ништо што се случува онлајн'),
  ('dca306d5-6658-59df-9dc2-7111dbceb284'::uuid, 'sq', 'Sepse rreziqet online janë reale vetëm për të rriturit'),
  ('dca306d5-6658-59df-9dc2-7111dbceb284'::uuid, 'en', 'Because online risks are only real for adults'),
  ('dca306d5-6658-59df-9dc2-7111dbceb284'::uuid, 'mk', 'Затоа што онлајн ризиците се реални само за возрасните'),
  ('e59a7eca-357d-5f1b-a6f4-07408f343db5'::uuid, 'sq', '"Pse nuk më ke thënë më herët?"'),
  ('e59a7eca-357d-5f1b-a6f4-07408f343db5'::uuid, 'en', '"Why didn''t you tell me sooner?"'),
  ('e59a7eca-357d-5f1b-a6f4-07408f343db5'::uuid, 'mk', '„Зошто не ми кажа порано?“'),
  ('24494fc0-965a-5f62-b7f1-b950a53538fe'::uuid, 'sq', '"A je i mirë tani? Më trego me pak fjalë çfarë ndodhi."'),
  ('24494fc0-965a-5f62-b7f1-b950a53538fe'::uuid, 'en', '"Are you okay right now? Tell me in a few words what happened."'),
  ('24494fc0-965a-5f62-b7f1-b950a53538fe'::uuid, 'mk', '„Дали си добро сега? Кажи ми со неколку зборови што се случи“.'),
  ('9a5532c3-295c-59e9-9770-c537be7552a1'::uuid, 'sq', '"Kush ta ka dërguar atë mesazh?"'),
  ('9a5532c3-295c-59e9-9770-c537be7552a1'::uuid, 'en', '"Who sent you that message?"'),
  ('9a5532c3-295c-59e9-9770-c537be7552a1'::uuid, 'mk', '„Кој ти го испрати таа порака?“'),
  ('78ad3dbf-78ae-58c6-b79a-37f5e01fabbe'::uuid, 'sq', 'Ruajtja e provës (screenshot) për mundësi të mëvonshme'),
  ('78ad3dbf-78ae-58c6-b79a-37f5e01fabbe'::uuid, 'en', 'Keeping the evidence (screenshot) for later if needed'),
  ('78ad3dbf-78ae-58c6-b79a-37f5e01fabbe'::uuid, 'mk', 'Чување на доказот (слика од екран) за идни потреби'),
  ('1889ef47-d3d7-558d-a50a-cc940042b872'::uuid, 'sq', 'Njoftimi i mësuesit ose prindit të klasës me ton qëndrimi'),
  ('1889ef47-d3d7-558d-a50a-cc940042b872'::uuid, 'en', 'Informing the teacher or the class parent in a steady tone'),
  ('1889ef47-d3d7-558d-a50a-cc940042b872'::uuid, 'mk', 'Известување на наставникот или родителот на одделението со рамнотежен тон'),
  ('d4248e15-bd74-5fcf-8701-3d18b1728b5a'::uuid, 'sq', 'Disa javë vargjet në internet për të gjetur krimin e vërtetë'),
  ('d4248e15-bd74-5fcf-8701-3d18b1728b5a'::uuid, 'en', 'Searching the internet for weeks to find the real culprit'),
  ('d4248e15-bd74-5fcf-8701-3d18b1728b5a'::uuid, 'mk', 'Неделни пребарувања на интернет за да се најде вистинскиот виновник'),
  ('04445c02-257f-5aa3-9f9e-39d9f36feac0'::uuid, 'sq', 'Ndërtimi i një narrative për një ''fajtor të madh'' që e kthen fëmijën në viktimë'),
  ('04445c02-257f-5aa3-9f9e-39d9f36feac0'::uuid, 'en', 'Building a ''big villain'' story that turns the child back into a victim'),
  ('04445c02-257f-5aa3-9f9e-39d9f36feac0'::uuid, 'mk', 'Градење приказна за „големиот злодеј“ што го враќа детето во положба на жртва'),
  ('ed7ef50a-ac7e-575d-aadd-b1b16ecbbf29'::uuid, 'sq', 'T''i thoni se ndjen mirësi që treguan dhe t''i shpjegoni pse çdo mik nuk është mik i vërtetë'),
  ('ed7ef50a-ac7e-575d-aadd-b1b16ecbbf29'::uuid, 'en', 'Say you are glad they told you and explain why not every friend is a real friend'),
  ('ed7ef50a-ac7e-575d-aadd-b1b16ecbbf29'::uuid, 'mk', 'Да кажете дека сте задоволни што соопштиле и да објасните зошто секој пријател не е вистински пријател'),
  ('28f111df-96b1-5de0-a883-d70528de74d2'::uuid, 'sq', 'T''i theni se vetë ka pranuar të dërgojë mesazhin, prandaj nuk ka pse të mërzitet'),
  ('28f111df-96b1-5de0-a883-d70528de74d2'::uuid, 'en', 'Tell them they agreed to send the message, so there is no reason to be upset'),
  ('28f111df-96b1-5de0-a883-d70528de74d2'::uuid, 'mk', 'Да му кажете дека сам се согласил да ја испрати пораката, па нема зошто да се загрижи'),
  ('e9975abc-a5c9-5b11-af6b-fc2c474939c7'::uuid, 'sq', 'T''i thoni se duhet menjëherë të ndërrojë shokun dhe të ndërtojë një grup të ri online'),
  ('e9975abc-a5c9-5b11-af6b-fc2c474939c7'::uuid, 'en', 'Tell them to drop that friend immediately and build a new online group'),
  ('e9975abc-a5c9-5b11-af6b-fc2c474939c7'::uuid, 'mk', 'Да му кажете веднаш да го откаже тој пријател и да изгради нова онлајн група'),
  ('7d2a47c7-ba2b-5df3-b45b-7662beeff433'::uuid, 'sq', 'Të mos thoni asgjë derisa të mos vendosni të merrni telefonin e tij'),
  ('7d2a47c7-ba2b-5df3-b45b-7662beeff433'::uuid, 'en', 'Say nothing until you decide to take his phone'),
  ('7d2a47c7-ba2b-5df3-b45b-7662beeff433'::uuid, 'mk', 'Да не кажувате ништо се додека не одлучите да му го земете телефонот'),
  ('8be15a9e-68da-5133-a25b-8a450255318e'::uuid, 'sq', 'E saktë'),
  ('8be15a9e-68da-5133-a25b-8a450255318e'::uuid, 'en', 'True'),
  ('8be15a9e-68da-5133-a25b-8a450255318e'::uuid, 'mk', 'Тачно'),
  ('1308b110-e27e-5ccc-b979-7d2ed184de68'::uuid, 'sq', 'E pasaktë'),
  ('1308b110-e27e-5ccc-b979-7d2ed184de68'::uuid, 'en', 'False'),
  ('1308b110-e27e-5ccc-b979-7d2ed184de68'::uuid, 'mk', 'Неточно'),
  ('8259c8f3-1124-572e-b507-a6793569b8c2'::uuid, 'sq', 'Sepse fëmija do të dëshmojë për sjelljen e vet dhe do të ndihet akuzuar ose i kërcënuar'),
  ('8259c8f3-1124-572e-b507-a6793569b8c2'::uuid, 'en', 'Because the child will testify about their own behaviour and feel accused or pressured'),
  ('8259c8f3-1124-572e-b507-a6793569b8c2'::uuid, 'mk', 'Затоа што дететото ќе сведочи за своето однесување и ќе се почувствува обвинето или притиснато'),
  ('a7479858-d7c2-5b57-a208-00be1a6b342f'::uuid, 'sq', 'Sepse fëmijët nuk e mbajnë mend nëse dikush i ka bërë padrejtësi'),
  ('a7479858-d7c2-5b57-a208-00be1a6b342f'::uuid, 'en', 'Because children do not remember if someone wronged them'),
  ('a7479858-d7c2-5b57-a208-00be1a6b342f'::uuid, 'mk', 'Затоа што децата не паметат ако некој им направил неправда'),
  ('10c5e079-6c45-53aa-a448-8e4fbcec3417'::uuid, 'sq', 'Sepse rregullat e familjes nuk lejojnë diskutim për incidentet'),
  ('10c5e079-6c45-53aa-a448-8e4fbcec3417'::uuid, 'en', 'Because family rules do not allow discussing incidents'),
  ('10c5e079-6c45-53aa-a448-8e4fbcec3417'::uuid, 'mk', 'Затоа што правилата на семејството не дозволуваат зборување за инциденти'),
  ('9ee9057a-d908-59a4-a7f7-fdeb72911897'::uuid, 'sq', 'Sepse ndryshon kërkesa reale, ndërsa rreziqet dhe përgjegjësitë e fëmijës ndryshojnë'),
  ('9ee9057a-d908-59a4-a7f7-fdeb72911897'::uuid, 'en', 'Because the actual requirement changes as risks and the child''s responsibilities grow'),
  ('9ee9057a-d908-59a4-a7f7-fdeb72911897'::uuid, 'mk', 'Бидејќи се менува вистинското барање додека се менуваат ризиците и одговорностите на детето'),
  ('eec5f528-c1f5-525c-a7f3-5a35342eec91'::uuid, 'sq', 'Sepse prindërët e ndryshojnë rregullat për të kontrolluar më shumë'),
  ('eec5f528-c1f5-525c-a7f3-5a35342eec91'::uuid, 'en', 'Because parents change rules in order to control more'),
  ('eec5f528-c1f5-525c-a7f3-5a35342eec91'::uuid, 'mk', 'Бидејќи родителите ги менуваат правилата за да контролираат повеќе'),
  ('f68745d7-330a-5520-ae81-707b00874126'::uuid, 'sq', 'Sepi fëmija kërkon ndryshim nga një shok'),
  ('f68745d7-330a-5520-ae81-707b00874126'::uuid, 'en', 'Because the child demands changes from a friend'),
  ('f68745d7-330a-5520-ae81-707b00874126'::uuid, 'mk', 'Бидејќи дететото бара промени од пријател'),
  ('51ab081f-5767-5b5e-a7ef-41d0d4c8978d'::uuid, 'sq', 'Kufiri i kohës së lojës online'),
  ('51ab081f-5767-5b5e-a7ef-41d0d4c8978d'::uuid, 'en', 'The time limit for online play'),
  ('51ab081f-5767-5b5e-a7ef-41d0d4c8978d'::uuid, 'mk', 'Ограничувањето на времето за онлајн игра'),
  ('dd78e8ef-0f75-593a-8450-742af0c5d2bc'::uuid, 'sq', 'Kush lejohet të videoqërohet në një grup'),
  ('dd78e8ef-0f75-593a-8450-742af0c5d2bc'::uuid, 'en', 'Who is allowed in a video call group'),
  ('dd78e8ef-0f75-593a-8450-742af0c5d2bc'::uuid, 'mk', 'Кој смее да се вклучи во група за видеоразговор'),
  ('784fbbd2-7aa9-59b3-9a5b-dea10c6ddf05'::uuid, 'sq', 'Çfarë bëhet nëse dikush kërkon të takohet jashtë interneti'),
  ('784fbbd2-7aa9-59b3-9a5b-dea10c6ddf05'::uuid, 'en', 'What to do if someone asks to meet offline'),
  ('784fbbd2-7aa9-59b3-9a5b-dea10c6ddf05'::uuid, 'mk', 'Што да се стори ако некој побара средба надвор од интернетот'),
  ('07a5f4bb-ddfa-563c-9ffd-509b32ace1ca'::uuid, 'sq', 'Sa minuta në ditë lejohet të luajë lojë pasdite'),
  ('07a5f4bb-ddfa-563c-9ffd-509b32ace1ca'::uuid, 'en', 'How many minutes of games are allowed in the afternoon'),
  ('07a5f4bb-ddfa-563c-9ffd-509b32ace1ca'::uuid, 'mk', 'Колку минути игра е дозволена попладне'),
  ('606a176c-5b1e-5df5-96bc-97333911b138'::uuid, 'sq', 'Të ndaloni me zë të lartë dhe të merrni telefonin'),
  ('606a176c-5b1e-5df5-96bc-97333911b138'::uuid, 'en', 'Refuse loudly and take the phone away'),
  ('606a176c-5b1e-5df5-96bc-97333911b138'::uuid, 'mk', 'Да одбиете гласно и да му го земете телефонот'),
  ('f779176b-085a-5d3b-8d3c-73b38088e888'::uuid, 'sq', 'Të përdorni ngjyrën e kuqe si zonë të ndaluar dhe të propooni një orë të fiksuar që i përshtatet të dyve'),
  ('f779176b-085a-5d3b-8d3c-73b38088e888'::uuid, 'en', 'Use red as the forbidden zone and suggest a fixed time that suits you both'),
  ('f779176b-085a-5d3b-8d3c-73b38088e888'::uuid, 'mk', 'Да ја употребите црвената боја како забранета зона и да предложите фиксиран час што им одговара на двајцата'),
  ('d3229544-88ff-5c5f-96d5-083ebcd3b151'::uuid, 'sq', 'Të lejoni sonte për shkak se fëmija nuk e ka bërë shumë herë'),
  ('d3229544-88ff-5c5f-96d5-083ebcd3b151'::uuid, 'en', 'Allow it tonight because the child has not done it for a long time'),
  ('d3229544-88ff-5c5f-96d5-083ebcd3b151'::uuid, 'mk', 'Да дозволите вечера бидејќи дететото не го правило тоа долго време'),
  ('5ee65c92-bbd4-514c-b8ae-4eb787727fc2'::uuid, 'sq', 'Të ndryshoni rregullin për herë tjetër pa e shpjeguar arsyen'),
  ('5ee65c92-bbd4-514c-b8ae-4eb787727fc2'::uuid, 'en', 'Change the rule for next time without explaining the reason'),
  ('5ee65c92-bbd4-514c-b8ae-4eb787727fc2'::uuid, 'mk', 'Да го смените правилото за следниот пат без да ја објасните причината'),
  ('aee37af7-05ed-51e3-801f-67749679e544'::uuid, 'sq', 'E saktë'),
  ('aee37af7-05ed-51e3-801f-67749679e544'::uuid, 'en', 'True'),
  ('aee37af7-05ed-51e3-801f-67749679e544'::uuid, 'mk', 'Тачно'),
  ('f9cfa59a-ab70-5b02-9ee1-d56b81ebae40'::uuid, 'sq', 'E pasaktë'),
  ('f9cfa59a-ab70-5b02-9ee1-d56b81ebae40'::uuid, 'en', 'False'),
  ('f9cfa59a-ab70-5b02-9ee1-d56b81ebae40'::uuid, 'mk', 'Неточно'),
  ('18b27a81-5cc9-5e60-811a-511641e5fe65'::uuid, 'sq', 'Vendim i përbashkët me fëmijën'),
  ('18b27a81-5cc9-5e60-811a-511641e5fe65'::uuid, 'en', 'A joint decision with the child'),
  ('18b27a81-5cc9-5e60-811a-511641e5fe65'::uuid, 'mk', 'Заедничка одлука со детето'),
  ('1eab13c4-7b73-5b16-ab3b-b7b43d039637'::uuid, 'sq', 'Moment i qartë kur rregulli fillon të zbatohet'),
  ('1eab13c4-7b73-5b16-ab3b-b7b43d039637'::uuid, 'en', 'A clear moment when the rule starts to apply'),
  ('1eab13c4-7b73-5b16-ab3b-b7b43d039637'::uuid, 'mk', 'Јасен момент од кога правилото почнува да важи'),
  ('bbebaa15-14aa-551e-ad59-23537b600af3'::uuid, 'sq', 'Rikontroll i lehtë periodik'),
  ('bbebaa15-14aa-551e-ad59-23537b600af3'::uuid, 'en', 'An easy periodic review'),
  ('bbebaa15-14aa-551e-ad59-23537b600af3'::uuid, 'mk', 'Лесна периодична проверка'),
  ('6c317798-a65d-54b6-9c88-29ff118596e4'::uuid, 'sq', 'Surprizë e plotë që fëmija nuk e njeh fare'),
  ('6c317798-a65d-54b6-9c88-29ff118596e4'::uuid, 'en', 'A total surprise the child does not know about'),
  ('6c317798-a65d-54b6-9c88-29ff118596e4'::uuid, 'mk', 'Целосно изненадување за кое дететото воопшто не знае')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ------------------------------------------------------------ exam_questions
insert into public.exam_questions (id, course_id, type, sort_order, points)
select v.id, c.id, v.type, v.sort_order, v.points
from (values
  ('eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, 'single', 1, 10),
  ('1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, 'multi', 2, 10),
  ('6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, 'scenario', 3, 10),
  ('aeeff80f-89be-56fb-81f8-4b87b33bec65'::uuid, 'true_false', 4, 10),
  ('f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, 'single', 5, 10),
  ('27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, 'single', 6, 10),
  ('560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, 'multi', 7, 10),
  ('1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, 'scenario', 8, 10),
  ('b3860227-8927-5fee-b8bd-cbb12781985b'::uuid, 'true_false', 9, 10),
  ('d6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, 'single', 10, 10),
  ('dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, 'single', 11, 10),
  ('7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, 'multi', 12, 10),
  ('ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, 'scenario', 13, 10),
  ('6556a236-f480-5ec1-83fd-48ad3f8094e7'::uuid, 'true_false', 14, 10),
  ('a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, 'single', 15, 10),
  ('6ce38b24-59cd-5e30-abb7-1e89ea94c6dd'::uuid, 'single', 16, 10),
  ('3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, 'multi', 17, 10),
  ('b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, 'scenario', 18, 10),
  ('c1634daf-6137-5e42-b4f3-a1a7748688f9'::uuid, 'true_false', 19, 10),
  ('9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, 'single', 20, 10)
) as v(id, type, sort_order, points)
cross join (select id from public.courses where slug = 'security-for-families') c
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ exam_question_translations
insert into public.exam_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, 'sq', 'Sipas këtij moduli, kontrolli prindëror përfshin kryesisht:', 'Familja vendos të krijojë një llogari për fëmijën në tablet dhe të caktojë orar përdorimi në pajisje.', 'Tre masa praktike, jo spiunim. Ku gjendet: kontrolli prindëror pa ndërhyrje.'),
  ('eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, 'en', 'According to this module, parental control mainly includes:', 'The family decides to create a child account on the tablet and to set a usage time on the device.', 'Three practical measures, not spying. Find this: the hands-off parental control part.'),
  ('eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, 'mk', 'Според овој модул, родителската контрола главно вклучува:', 'Семејството решава да создаде детска сметка на таблетот и да постави временско ограничување на уредот.', 'Три практични мерки, не шпионирање. Каде се наоѓа: делот за родителска контрола без мешање.'),
  ('1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, 'sq', 'Cilat janë shenja tipike të një mesazhi mashtrues që imitojnë një lojë?', 'Një mesazh i ri vjen me një lidhje që fëmija 9 vjeç nuk e njeh dhe me një numër të çuditshëm që skadon nesër.', 'Premtim, instalim, sekret. Ku gjendet: mesazhi që imitojnë lojën.'),
  ('1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, 'en', 'Which are typical signs of a deceptive message imitating a game?', 'A new message arrives with a link the 9-year-old does not recognise and with a strange number that expires tomorrow.', 'Promise, install, secrecy. Find this: the message that imitates a game.'),
  ('1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, 'mk', 'Кои се типични знаци на маскирана порака што го имитира игра?', 'Нова порака пристига со линков што деветгодишното дете не го препознава и со чуден број што истекува утре.', 'Обещание, инсталирање, тајност. Каде се наоѓа: делот за пораката што го имитира играта.'),
  ('6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, 'sq', 'Fëmija tregon se një mesazh i panjohur i kërkoi të krijojë një llogari falë me emrin e tij dhe të japë numrin e telefonit. Çfarë duhet bërë nga prindi?', 'Fëmija 9 vjeç e thotë prindit me zë të ulët se nuk ka dashur ta shqetësojë, sepse mesazhi i dukej si lojë.', 'Falënderim, pastaj rregull raportimi. Ku gjendet: shembulli praktik.'),
  ('6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, 'en', 'The child reports that an unknown message asked her to create a free account with her name and to give a phone number. What should the parent do?', 'The 9-year-old tells the parent in a low voice that she did not want to worry him, because the message looked like a game.', 'Thanks first, then the reporting rule. Find this: the practical example.'),
  ('6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, 'mk', 'Детето раскажува дека непозната порака го побарала да создаде бесплатна сметка со своето име и да даде телефонски број. Што треба да направи родителот?', 'Детето на 9 години му кажува на родителот со тих глас дека не сакала да го загрижи, бидејќи пораката личела на игра.', 'Прво благодарност, потоа правило за пријавување. Каде се наоѓа: практичниот пример.'),
  ('aeeff80f-89be-56fb-81f8-4b87b33bec65'::uuid, 'sq', 'Fëmija që prindërit i kanë thënë të mos kërkojë vetë informacion për adresën e shtëpisë po vepron sipas rregullit.', 'Fëmija 9 vjeç pyet prindin ku është shtëpia para se të tregojë vendndodhjen te një shok në internet.', 'Pyetja te prindi është sjellja e duhur. Ku gjendet: çfarë nuk kërkohet vetëm.'),
  ('aeeff80f-89be-56fb-81f8-4b87b33bec65'::uuid, 'en', 'The child whom the parents told not to look up the home address alone is following the rule.', 'The 9-year-old asks the parent where the house is before showing the location to a friend online.', 'Asking the parent is the right move. Find this: what is never looked up alone.'),
  ('aeeff80f-89be-56fb-81f8-4b87b33bec65'::uuid, 'mk', 'Детето на кое родителите му рекле да не бара самостојно информации за адресата на куќата постапува според правилото.', 'Детето на 9 години го прашува родителот каде е куќата пред да ја покаже локацијата на пријател на интернет.', 'Прашањето на родителот е вистинскиот потег. Каде се наоѓа: делот што не се бара само.'),
  ('f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, 'sq', 'Cili është këshilli më i mirë për një fëmijë që merr mesazh nga një përfolës i ri që propojnë të luajnë së bashku jashtë platformës?', 'Përfolësi i ri dërgon një mesazh ku thotë se ka një lojë private që mund ta luajnë vetëm të dy dhe se askush tjetër nuk do ta dijë.', 'Jo, dhe njoftoni një të rritur. Ku gjendet: lojërat online dhe të panjohurit.'),
  ('f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, 'en', 'What is the best advice for a child who receives a message from a new player proposing to play together outside the platform?', 'The new player sends a message saying there is a private game only the two of them can play and nobody else will know.', 'No, and tell an adult. Find this: online games and strangers.'),
  ('f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, 'mk', 'Кој е најдобриот совет за дете кое добива порака од нов играч кој предлага да играат заедно надвор од платформата?', 'Новиот играч испраќа порака во која вели дека има приватна игра што можат да ја играат само двојката и дека никој друг неќе дознае.', 'Не, и извести возрасен. Каде се наоѓа: делот за игрите и непознатите.'),
  ('27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, 'sq', 'Cili nga këto është shenjë paralajmëruese se një llogari familjare po përdoret nga më shumë se një person?', 'Emaili i familjes merr mesazhe për ndërrimin e fjalëkalimit nga një pajisje e panjohur, ndërsa askush në shtëpi nuk e ka bërë.', 'Pajisjet e panjohura në listë tregojnë ndërhyrje. Ku gjendet: te pjesa ku gjendet si mbrohet llogaria e përbashkët.'),
  ('27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, 'en', 'Which of these is a warning sign that a family account is being used by more than one person?', 'The family email receives password change requests from an unknown device, while nobody at home made them.', 'Unknown devices on the list signal intrusion. Find this: in the part on protecting the shared account.'),
  ('27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, 'mk', 'Кој од овие е знак за предупредување дека семејна сметка ја користи повеќе од една личност?', 'Семејната е-пошта добива барања за промена на лозинката од непознат уред, а никој дома не го направил тоа.', 'Непознатите уреди во списокот сигнализираат влегување. Каде се наоѓа: во делот како се заштитува заедничката сметка.'),
  ('560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, 'sq', 'Cilat masa janë të përshtatshme për të mbrojtur një tablet që përdoret nga e gjithë familja?', null, 'Profilet e ndara, filtrimi dhe kodi i ekranit janë masa reale. Ku gjendet: te pjesa ku gjenden profilet e fëmijëve dhe kalimi i lehtë ndërmjet profileve.'),
  ('560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, 'en', 'Which measures suit a tablet used by the whole family?', null, 'Separate profiles, filtering and the lock-screen passcode are the real measures. Find this: in the parts on children''s profiles and easy switching.'),
  ('560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, 'mk', 'Кои мерки се соодветни за заштита на таблет што го користи целото семејство?', null, 'Одделните профили, филтрирањето и шифрата на екран се вистинските мерки. Каде се наоѓа: во деловите за детските профили и лесното префрлање.'),
  ('1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, 'sq', 'Nëna gjen se fëmija 14 vjeç ka vendosur një numër të ri telefoni dhe ka dhënë numrin e tij shokut të shkollës. Cili është reagimi i balancuar?', 'Fëmija ka 16 vjeç. Telefoni i tij i ri është bërë me të dhëna të rreme që nuk duhet t''i ketë; prindërit nuk e dinë këto të dhëna.', 'Kufijet, kontrolli i cilësive dhe mësimi bashkë ruajnë besimin. Ku gjendet: te pjesa ku gjendet transparenca është kushti kryesor.'),
  ('1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, 'en', 'A mother finds that her 14 year old has set up a new phone number and given it to a school friend. What is the balanced response?', 'The child is 16. His new phone was set up with information he should not have; the parents do not know this information.', 'Boundaries, checking settings and learning together preserve trust. Find this: in the part on transparency being the key condition.'),
  ('1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, 'mk', 'Мајката откри дека 14-годишното ѓи дете поставило нов телефонски број и му го дало на училишен пријател. Кој е избалансиран одговор?', 'Детето има 16 години. Новиот телефон е поставен со податоци што не треба да ги има; родителите не го знаат тоа.', 'Границите, проверката на поставките и заедничкото учење го зачувуваат довербањето. Каде се наоѓа: во делот дека транспарентноста е клучниот услов.'),
  ('b3860227-8927-5fee-b8bd-cbb12781985b'::uuid, 'sq', 'Një fjalëkalim i fortë për llogarinë familjare mjafton, sepse anëtarët e familjes janë të besuar.', null, 'Besimi nuk zëvendëson mbrojtjen teknikë. Ku gjendet: te pjesa ku gjendet si mbrohet llogaria e përbashkët.'),
  ('b3860227-8927-5fee-b8bd-cbb12781985b'::uuid, 'en', 'A strong password for the family account is enough, because family members are trusted.', null, 'Trust does not replace technical protection. Find this: in the part on protecting the shared account.'),
  ('b3860227-8927-5fee-b8bd-cbb12781985b'::uuid, 'mk', 'Една јака лозинка за семејната сметка е доволна, бидејќи членовите на семејството се довербани.', null, 'Довербата не ја заменува за техничката заштита. Каде се наоѓа: во делот како се заштитува заедничката сметка.'),
  ('d6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, 'sq', 'Cili vendosje familjarë do të ishte më i sigurt për fjalëkalimin e llogarisë së përbashkët?', null, 'Një kopje jashtë telefonit mbetet edhe nëse pajisja humbet. Ku gjendet: te pjesa ku gjendet ku duhet ruajtur fjalëkalimi.'),
  ('d6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, 'en', 'Which family arrangement would be the safest for the shared account password?', null, 'A copy outside the phone survives if the device is lost. Find this: in the part on where the password should be stored.'),
  ('d6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, 'mk', 'Која семејна поставка би била најбезбедна за лозинката на заедничката сметка?', null, 'Копија надвор од телефонот преживува ако уредот се изгуби. Каде се наоѓа: во делот каде треба да се чува лозинката.'),
  ('dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, 'sq', 'Fëmija juaj 12 vjeç thotë se një shok i kërkoi numrin e telefonit për t''i dërguar mesazhe në një aplikacion që nuk e njeh. Cili është hap i parë?', 'Fëmija nuk është i frikësuar, thjesht i kënaqur nga kontakti i ri. Ju duhet të kuptoni çfarë është aplikacioni dhe çfarë u ndodh kontakteve të fëmijës.', 'Diagnoza vjen para ndjekjes së shpejtë, me kontroll të aplikacioneve. Ku gjendet: te "Kontrolli i prindit te pajisja personale".'),
  ('dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, 'en', 'Your twelve-year-old says a friend asked for their phone number to send messages in an app they do not know. What is the first step?', 'The child is not scared, just glad about the new contact. You need to find out what the app is and what happened to the child''s contacts.', 'Diagnosis comes before fast action, with a check of the apps. Find this: under "Parental Controls on the Personal Device".'),
  ('dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, 'mk', 'Вашето дванаесетгодишно дете вели дека пријател побарал неговиот телефонски број за да му испраќа пораки во апликација што не ја знае. Кој е првиот чекор?', 'Дететото не е исплашено, само задоволно од новиот контакт. Треба да откриете што е апликацијата и што им се случи на контактите на дететото.', 'Дијагнозата доаѓа пред брзата реакција, со проверка на апликациите. Каде се наоѓа: под „Родителска контрола на личниот уред“.'),
  ('7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, 'sq', 'Cilat janë përgjegjësitë e qarta të familjes në marrëdhënien me shkollën?', 'Në fillim të vitit shkollor familja duhet të dakordësojë me shkollën si do të veprojnë në rastet problematike. Disa përgjegjësi janë të qarta, disa i takojnë vetëm shkollës.', 'Familia mëson, dëgjon, ruan shënime dhe njofton në kohë. Ku gjendet: te "Përgjegjësia e përbashkët".'),
  ('7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, 'en', 'Which are the clear responsibilities of the family in its relationship with the school?', 'At the start of the school year the family has to agree with the school how to act in problematic cases. Some responsibilities are clear, others belong to the school alone.', 'The family teaches, listens, keeps notes and notifies in time. Find this: under "Shared Responsibility".'),
  ('7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, 'mk', 'Кои се јасните одговорности на семејството во односот со училиштето?', 'На почетокот на учебната година семејството треба да се договори со училиштето како ќе постапуваат во проблематични случаи. Некои одговорности се јасни, а други им припаѓаат само на училиштето.', 'Семејството учи, слуша, чува белешки и навреме известува. Каде се наоѓа: под „Заедничка одговорност“.'),
  ('ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, 'sq', 'Si do të vepronit ju në këtë rast?', 'Në një grup prindërash qarkulon një mesazh i dërguar nga një nxënës jashtë orarit. Ju nuk e keni parë vetë, por ju është thënë për të. Nëna e nxënësit ju kërkon të ndërhyni tani.', 'Verifikimi dhe qetësia mbrojnë të gjithë, ndërsa përhapja e shpejtë e mesazhit e dëmton. Ku gjendet: te "Kush lajmërohet dhe si".'),
  ('ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, 'en', 'How would you act in this case?', 'In a group of parents a message sent by a student outside school hours is circulating. You have not seen it yourself, but you have been told about it. The student''s mother asks you to step in now.', 'Verification and calm protect everyone, while spreading the message quickly harms it. Find this: under "Who to Contact and How".'),
  ('ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, 'mk', 'Како би постапиле во овој случај?', 'Во група на родители се врти порака испратена од ученик надвор од работното време. Вие не сте ја виделе, но веќе ви се кажало. Мајката на ученикот бара да интервенирате веднаш.', 'Проверката и спокојството ги штитат сите, а брзото ширење на пораката ја штети. Каде се наоѓа: под „Кому сејавувате и како“.'),
  ('6556a236-f480-5ec1-83fd-48ad3f8094e7'::uuid, 'sq', 'Nëse një mesazh është fshirë nga grupi i klasës, çështja konsiderohet e zgjidhur dhe nuk ka nevojë të mbahet shënim.', 'Mesazhi hiqet nga grupi pas dy orësh, por gjithmonë shfaqet sërishu një ditë më vonë. Fëmija juaj ka qenë i shqetësuar gjithë këtë kohë.', 'Fshirja e mesazhit nuk e ndalon përsëritjen, prandaj shënimi mbetet i nevojshëm. Ku gjendet: te "Shënimi që ruan të dhënat".'),
  ('6556a236-f480-5ec1-83fd-48ad3f8094e7'::uuid, 'en', 'If a message has been deleted from the class group, the matter is considered solved and there is no need to keep a note.', 'The message is removed from the group after two hours, but it always reappears a day later. Your child has been upset about it all this time.', 'Deleting the message does not stop the repetition, so the note is still needed. Find this: under "The Note That Keeps the Record".'),
  ('6556a236-f480-5ec1-83fd-48ad3f8094e7'::uuid, 'mk', 'Ако пораката е избришана од групниот разговор на одделението, прашањето се смета за решено и нема потреба да се чува белешка.', 'Пораката се отстранува од групата по два часа, но секогаш се појавува повторно денот потоа. Вашето детето целото време било загрижено поради тоа.', 'Бришењето на пораката не го спречува повторувањето, па белешката останува неопходна. Каде се наоѓа: под „Белешката што го чува записот“.'),
  ('a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, 'sq', 'Cili qëndrim është më i qëndrueshëm për një fëmijë 14 vjeç që e përdor telefonin vetëm për detyra shkollore?', 'Fëmija ka telefonin gjithnjë të ndezur dhe i përdor vetëm për detyra. Ju mendoni ta mbani gjithnjë të fikur, por ai e ka gjetur të pakuptueshme.', 'Arsyeja dhe një rast i kontrolluar i mbajnë marrëveshjen të qëndrueshme. Ku gjendet: te "Si e shpjegon mësuesi pa frikësuese".'),
  ('a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, 'en', 'Which approach is more sustainable for a fourteen-year-old who uses the phone only for school tasks?', 'The child keeps the phone always on and uses it only for tasks. You think of keeping it switched off at all times, but they find it incomprehensible.', 'A reason and one controlled moment keep the agreement standing. Find this: under "How the Teacher Explains Without Scaring".'),
  ('a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, 'mk', 'Кој пристап е поодржлив за четиринаесетгодишно дете што го користи телефонот само за училишни задачи?', 'Дететото го држи телефонот секогаш вклучен и го користи само за задачи. Вие мислите да го држите секогаш исклучен, но тоа му изгледа неразбирливо.', 'Причината и еден контролиран момент ја одржуваат спогодбата. Каде се наоѓа: под „Како наставникот го објаснува без страв“.'),
  ('6ce38b24-59cd-5e30-abb7-1e89ea94c6dd'::uuid, 'sq', 'Çfarë duhet bërë para se të ndryshohet një rregull familjar, që fëmija ta pranojë?', 'Fëmija 15 vjeç ka arritur moshë ku dëshiron të luajë më vonë në mbrëmje. Familja ka rregullin që telefoni hiqet në orën 22:00. Ju duhet të vendosni një rregull të ri.', 'Arsyet reale dhe pjesëmarrja e fëmijës e bëjnë ndryshimin të qëndrueshëm. Ku gjendet: te shpjegimi i shpalljes së rregullit të ri.'),
  ('6ce38b24-59cd-5e30-abb7-1e89ea94c6dd'::uuid, 'en', 'What should happen before a family rule is changed so the child accepts it?', 'A fifteen-year-old has reached the age where they want to play later in the evening. The family rule is that the phone is removed at 10 p.m. You need to set a new rule.', 'Real reasons plus the child''s involvement make the change last. Find this: in the explanation of announcing a new rule.'),
  ('6ce38b24-59cd-5e30-abb7-1e89ea94c6dd'::uuid, 'mk', 'Што треба да се случи пред да се промени семејно правило за дететото да го прифати?', 'Петнаесетгодишното дете ја достигнало возраста кога сака подоцна да игра навечер. Семејното правило е дека телефонот се зема во 22 часот. Треба да поставите ново правило.', 'Вистинските причини и учеството на детето го прават промената да трае. Каде се наоѓа: во објаснението за прогласување ново правило.'),
  ('3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, 'sq', 'Cilat janë tre hapat e nevojshëm pas një incidenti online të raportuar nga fëmija?', 'Pas një përplasjeje në një grup online ku fëmija u përplas me mesazhe të turpshme, ai vjen në shtëpi dhe thotë se nuk ka dashur të jetë me shokun.', 'Siguria, ndalimi i përsëritjes dhe mësimi i sjelljes së re janë hapat kryesorë. Ku gjendet: te përmbledhja e hapave pas incidentit.'),
  ('3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, 'en', 'Which are the three necessary steps after an online incident reported by the child?', 'After a clash in an online group where the child was flooded with embarrassing messages, they come home and say they did not want to be friends with that classmate anymore.', 'Safety, stopping repetition and learning a new response are the core steps. Find this: in the summary of the steps after an incident.'),
  ('3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, 'mk', 'Кои се трите неопходни чекори по онлајн инцидент пријавен од дететото?', 'По судир во онлајн група каде дететото беше насочено со срамни пораки, тоа доаѓа дома и вели дека повеќе не сакало да биде пријател со тој соученик.', 'Безбедноста, спречувањето на повторувањето и учењето ново однесување се клучните чекори. Каде се наоѓа: во сумарот на чекорите по инцидентот.'),
  ('b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, 'sq', 'Si do të vazhdoni?', 'Ndërmjet dy prindërve është një ndryshim mendimi: njëri do ta ndërprerë krejt lojën online për shkak të një incidenti, tjetri thotë se po e dëmton fëmijën.', 'Rregull i përkohshëm, rikontroll i planifikuar dhe pjesëmarrja e fëmijës i japin të dyve prindërve një dalje pa e vënë në siklet. Ku gjendet: te parimi i rregullave që ndryshojnë.'),
  ('b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, 'en', 'How do you proceed?', 'Between the two parents there is a disagreement: one wants to end all online gaming because of an incident, the other says this will only damage the child.', 'A temporary rule, a scheduled review and the child''s involvement give both parents a way out without a fight. Find this: in the principle of rules that change.'),
  ('b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, 'mk', 'Како ќе постапите?', 'Меѓу двајцата родители има несогласие: едниот сака целосно да ја запре онлајн играта поради инцидентот, другиот вели дека само ќе го оштети дететото.', 'Привременото правило, закажаната проверка и учеството на дететото им даваат излез на двајцата родители без расправија. Каде се наоѓа: во принципот за правилата што се менуваат.'),
  ('c1634daf-6137-5e42-b4f3-a1a7748688f9'::uuid, 'sq', 'Edhe pas një incidenti në internet, fëmija duhet të vazhdojë të ndajë kohë online me miqtë dhe mefamiljen.', 'Fëmija kalon një fundjavë pa asnjë kontakt me miqtë online pas një episode të turpshme. Pas pak ditësh, ai duket i mërzitur dhe i paaktiv.', 'Izolimi pas incidentit i heq fëmijës shokët dhe e thellon problemet. Ku gjendet: te shembulli praktik me mesazhin e turpshëm.'),
  ('c1634daf-6137-5e42-b4f3-a1a7748688f9'::uuid, 'en', 'Even after an incident online, the child should continue to share online time with friends and family.', 'The child goes a weekend without any online contact with friends after an embarrassing episode. A few days later they look bored and withdrawn.', 'Isolation after an incident removes the child''s friends and deepens the problem. Find this: in the practical example with the embarrassing message.'),
  ('c1634daf-6137-5e42-b4f3-a1a7748688f9'::uuid, 'mk', 'Дури и по инцидент на интернет, дететото треба да продолжи да дели онлајн време со пријателите и семејството.', 'Дететото поминува еден викенд без никаков онлајн контакт со пријателите по еден сраман епизод. По неколку дена изгледа заморно и затворено.', 'Изолацијата по инцидентот му го одзема пријателството на дететото и ја влошува состојбата. Каде се наоѓа: во практичниот пример со срамната порака.'),
  ('9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, 'sq', 'Cili kërkesë nuk duhet plotësuar nga një rregull i ri familjar që është shpallur me ritual të thjeshtë?', 'Nëna dhe fëmija 13 vjeç vendosën një rregull të ri për kontaktet online. Rregulli u shkrua në një fletë poshtë orarit dhe ata kontrollojnë një herë në javë.', 'Rregulli duhet të jetë i përbashkët, sepse vetëm atëherë fëmija e zbaton. Ku gjendet: te tri elementet e shpalljes së rregullit.'),
  ('9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, 'en', 'Which requirement should a new family rule announced with a simple ritual NOT fail to meet?', 'A mother and her thirteen-year-old agree on a new rule for online contacts. The rule is written on a slip under the schedule and they check it once a week.', 'The rule must be shared, otherwise the child will not keep it. Find this: in the three elements of announcing a rule.'),
  ('9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, 'mk', 'Кој услов не треба да остане незадоволетен кај ново семејно правило прогласено со едноставен ритуал?', 'Мајката и тринаесетгодишното дете договориле ново правило за онлајн контактите. Правилото е запишано на листче под распоредот и го проверуваат еднаш неделно.', 'Правилото мора да биде заедничко, инаку дететото нема да го почитува. Каде се наоѓа: под трите елементи на прогласувањето на правилото.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- ------------------------------------------------------------ exam_options
insert into public.exam_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('7b2c845e-2d1e-5618-bf16-1d2501badb12'::uuid, 'eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, true, 1),
  ('7c56d480-54ef-5280-a6de-3d2ff8cbc40a'::uuid, 'eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, false, 2),
  ('04a53f92-df82-55d8-b9f5-27cbf88b5b60'::uuid, 'eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, false, 3),
  ('1cb069da-35bb-51a3-8ffb-a176ad303c2e'::uuid, 'eaeaedfe-8818-549f-a64b-e9de02246db7'::uuid, false, 4),
  ('5fe97730-cfb1-589a-9924-36e7daab32bf'::uuid, '1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, true, 1),
  ('8b6cb77a-4d8c-5c1d-8237-61a29ae5c311'::uuid, '1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, true, 2),
  ('e2ac6583-d3f4-517e-b548-87923f7311a0'::uuid, '1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, true, 3),
  ('c498d757-fec3-58b3-9de7-4c77fa91df26'::uuid, '1a4536d0-1f38-5faf-b67e-134fd1b28bc2'::uuid, false, 4),
  ('b2938fd3-a2e6-5a80-a940-973511fb2b39'::uuid, '6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, true, 1),
  ('c5de04a3-1ac8-5ef4-b57d-13c484acea9d'::uuid, '6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, false, 2),
  ('1cf8d871-4b09-521d-ab38-f679dd1f8964'::uuid, '6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, false, 3),
  ('bffd4c82-e441-577d-90e2-90650fe6aaab'::uuid, '6ce67567-82a0-54e3-93f1-3f6cb2f09555'::uuid, false, 4),
  ('78faabac-813f-5e95-ad79-dc336c4abe17'::uuid, 'aeeff80f-89be-56fb-81f8-4b87b33bec65'::uuid, true, 1),
  ('b2b9e988-1718-54a8-abc3-6050860224dd'::uuid, 'aeeff80f-89be-56fb-81f8-4b87b33bec65'::uuid, false, 2),
  ('9ba934cd-99b7-5803-a32a-e6d764eff42a'::uuid, 'f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, false, 1),
  ('e381cc1b-a010-5d31-9625-770f55f07925'::uuid, 'f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, true, 2),
  ('5463c37e-e3fc-5b6e-ad43-07c2dec7ba36'::uuid, 'f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, false, 3),
  ('3f9149ab-7ce5-53ef-811e-0b7b5c51ce23'::uuid, 'f78c308b-1509-58a9-8c49-a71638e5a9ad'::uuid, false, 4),
  ('7f3a9173-81a3-5856-9720-69691e41bee7'::uuid, '27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, true, 1),
  ('206d5bd9-a998-523b-82d5-5b7ee52e0839'::uuid, '27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, false, 2),
  ('0ad28c5c-63b4-51d2-8cbd-b74e61ffbb46'::uuid, '27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, false, 3),
  ('0acaa2f6-2e2b-5b07-8b5c-5c2cc4d15b1a'::uuid, '27e413a8-eb0b-5ee7-acb1-b133f0b64c2a'::uuid, false, 4),
  ('7a925242-c974-511c-885c-7985c13e89fe'::uuid, '560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, true, 1),
  ('a47ff3f3-307f-5620-81fd-ac1dcc79a188'::uuid, '560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, true, 2),
  ('5f31449e-1512-5e8d-9c99-59a209a55041'::uuid, '560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, true, 3),
  ('4df0889c-b92b-538e-b455-52da2a94294b'::uuid, '560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, false, 4),
  ('9fec1ece-d25f-592b-8dde-3131cd870fb2'::uuid, '560fcb22-c3ae-54ba-9462-aae3d361497d'::uuid, false, 5),
  ('acba5ea0-02b6-51c6-94d0-51a0f1ba624f'::uuid, '1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, true, 1),
  ('c8c20718-0bf3-5db0-9f45-28b75009f344'::uuid, '1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, false, 2),
  ('784a3a6b-93da-5cbc-aa24-2af2e1334a50'::uuid, '1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, false, 3),
  ('ad25903b-7cf7-508b-91d8-5dfaed59ebe4'::uuid, '1648bce7-02a9-5c08-810e-2d38c2c3b90d'::uuid, false, 4),
  ('6a01dc36-4bf7-5adb-b9ae-032978412073'::uuid, 'b3860227-8927-5fee-b8bd-cbb12781985b'::uuid, false, 1),
  ('feaef3e6-9208-50b9-a4c6-cc0a689bd3e8'::uuid, 'b3860227-8927-5fee-b8bd-cbb12781985b'::uuid, true, 2),
  ('f36f2f7c-16cb-5018-a23f-15459f9e484a'::uuid, 'd6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, true, 1),
  ('ab2a45fa-9daf-5b3d-84fa-44713fb6ef1c'::uuid, 'd6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, false, 2),
  ('9c5259d5-5d2b-56ba-8cf0-d3af155382b6'::uuid, 'd6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, false, 3),
  ('a916ea05-7ea3-56d0-bf7a-5bd818a06a04'::uuid, 'd6183feb-bcfa-58ca-af2b-a5c1d38482eb'::uuid, false, 4),
  ('dd8acabb-b50d-5911-8de3-0d2542ab5c02'::uuid, 'dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, true, 1),
  ('52db54cf-c011-5454-966e-8886c03b1c93'::uuid, 'dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, false, 2),
  ('17d04705-ba79-5563-9b3f-86477e0c1d9f'::uuid, 'dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, false, 3),
  ('856e5e86-53c8-5bc3-9f4d-23317710a273'::uuid, 'dd7913db-fe29-5dec-972f-9a76858eeac9'::uuid, false, 4),
  ('460e0dbd-435c-5643-98a9-74fe090958c6'::uuid, '7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, true, 1),
  ('0f0077a7-3ea0-56f7-a379-65c44b038a57'::uuid, '7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, true, 2),
  ('d0e10ca8-846f-5b36-9744-f980eec631cd'::uuid, '7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, true, 3),
  ('6795310d-2434-574d-a7f7-26e3c227774c'::uuid, '7271ebda-2faa-5d2b-b7f0-489e9b43aa08'::uuid, false, 4),
  ('7c82cec4-b2e7-5990-8d57-fb1d7505464b'::uuid, 'ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, false, 1),
  ('4e140c5f-d052-5529-b387-4d7ae4a8eb13'::uuid, 'ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, true, 2),
  ('dd5ad54f-40a4-5189-90cd-3fedf433c949'::uuid, 'ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, false, 3),
  ('3404dadc-c9b5-5938-9fde-44998bf51c8f'::uuid, 'ff3a84e8-40e2-5fe9-af94-ad2273db1517'::uuid, false, 4),
  ('d3b6564d-79dd-545a-b5c1-424ced85bde7'::uuid, '6556a236-f480-5ec1-83fd-48ad3f8094e7'::uuid, false, 1),
  ('a125d366-88f2-5a9b-b9e3-c69e87cacfd6'::uuid, '6556a236-f480-5ec1-83fd-48ad3f8094e7'::uuid, true, 2),
  ('436749a0-028a-598b-b4f5-255d0464106a'::uuid, 'a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, true, 1),
  ('ec0f441c-660d-56ed-b530-d55bdb0be04d'::uuid, 'a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, false, 2),
  ('ae2b3beb-2486-592c-9560-09d33a704730'::uuid, 'a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, false, 3),
  ('b36e8470-c802-53f2-8735-cfe118a0e2e8'::uuid, 'a7a30cee-4a31-5c29-8750-0d9218cb6273'::uuid, false, 4),
  ('c699eb90-dcc8-5e6b-bf75-d2b7fd30bc68'::uuid, '6ce38b24-59cd-5e30-abb7-1e89ea94c6dd'::uuid, true, 1),
  ('05ccda63-cca4-501a-9b30-eefbcff02485'::uuid, '6ce38b24-59cd-5e30-abb7-1e89ea94c6dd'::uuid, false, 2),
  ('623f6c66-5f9d-5457-9198-1eaea1ff5b9c'::uuid, '6ce38b24-59cd-5e30-abb7-1e89ea94c6dd'::uuid, false, 3),
  ('fb548542-0642-510f-86ce-576020991a80'::uuid, '3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, true, 1),
  ('ce887def-e77b-5bcd-8ade-6f94ca9b787e'::uuid, '3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, true, 2),
  ('a0ac9027-ea41-5b6a-bdbb-ce4d59523fa9'::uuid, '3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, true, 3),
  ('acbb9c10-4150-5e8a-b290-4dd4a4add313'::uuid, '3c2f511f-8f3b-5af3-8668-da83a8e53a63'::uuid, false, 4),
  ('bf75847d-5eb3-53a7-aef8-6003ddc58529'::uuid, 'b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, true, 1),
  ('8c6e404b-7eaa-5daf-8293-4d93ff5ff766'::uuid, 'b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, false, 2),
  ('62f59950-42ed-525c-b0c6-5fc247decc41'::uuid, 'b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, false, 3),
  ('c4d27564-4642-5650-b454-6b724f166e66'::uuid, 'b6586aa3-2498-5ff8-8247-d87587259baa'::uuid, false, 4),
  ('63d473f9-b85c-568f-b2a3-a054a0e7c26e'::uuid, 'c1634daf-6137-5e42-b4f3-a1a7748688f9'::uuid, true, 1),
  ('0a3e925d-8e29-5357-b40c-f206e1cbb749'::uuid, 'c1634daf-6137-5e42-b4f3-a1a7748688f9'::uuid, false, 2),
  ('fb55081e-8f0f-5d00-8273-968b05587b2c'::uuid, '9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, false, 1),
  ('573035c3-aaa7-523b-bd35-2f443916ee92'::uuid, '9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, false, 2),
  ('da0c4152-5349-5ed7-9223-78eb9fd21d74'::uuid, '9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, false, 3),
  ('5cabfe9a-3249-5193-a3e1-cfd373a5262b'::uuid, '9dace49e-5723-5c1f-b4f9-53997c6703c7'::uuid, true, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- exam_option_translations
insert into public.exam_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('7b2c845e-2d1e-5618-bf16-1d2501badb12'::uuid, 'sq', 'Filtrim të përmbajtjes së papërshtatshme, kufi orari dhe llogari fëmijëre me të drejta të kufizuara'),
  ('7b2c845e-2d1e-5618-bf16-1d2501badb12'::uuid, 'en', 'Filtering unsuitable content, a time limit and a child account with limited rights'),
  ('7b2c845e-2d1e-5618-bf16-1d2501badb12'::uuid, 'mk', 'Филтрирање на несоодветна содржина, временско ограничување и детска сметка со ограничени права'),
  ('7c56d480-54ef-5280-a6de-3d2ff8cbc40a'::uuid, 'sq', 'Lexim të rregullt të çdo mesazhi privat të fëmijës'),
  ('7c56d480-54ef-5280-a6de-3d2ff8cbc40a'::uuid, 'en', 'Regular reading of every private message of the child'),
  ('7c56d480-54ef-5280-a6de-3d2ff8cbc40a'::uuid, 'mk', 'Редовно читање на секоја приватна порака на детето'),
  ('04a53f92-df82-55d8-b9f5-27cbf88b5b60'::uuid, 'sq', 'Bllokim të plotë të internetit në shtëpi'),
  ('04a53f92-df82-55d8-b9f5-27cbf88b5b60'::uuid, 'en', 'A complete block of the internet at home'),
  ('04a53f92-df82-55d8-b9f5-27cbf88b5b60'::uuid, 'mk', 'Целосна блокада на интернетот дома'),
  ('1cb069da-35bb-51a3-8ffb-a176ad303c2e'::uuid, 'sq', 'Ndërrimin e fjalëkalimit të fëmijës çdo muaj'),
  ('1cb069da-35bb-51a3-8ffb-a176ad303c2e'::uuid, 'en', 'Changing the child''s password every month'),
  ('1cb069da-35bb-51a3-8ffb-a176ad303c2e'::uuid, 'mk', 'Менување на лозинката на детето секој месец'),
  ('5fe97730-cfb1-589a-9924-36e7daab32bf'::uuid, 'sq', 'Premtim i dhuratës ose i monedave pa arsye'),
  ('5fe97730-cfb1-589a-9924-36e7daab32bf'::uuid, 'en', 'A promised gift or coins for no reason'),
  ('5fe97730-cfb1-589a-9924-36e7daab32bf'::uuid, 'mk', 'Обещание подарок или монети без причина'),
  ('8b6cb77a-4d8c-5c1d-8237-61a29ae5c311'::uuid, 'sq', 'Kërkesë për të ndërprerë punën e fëmijës ose për të instaluar një skedar'),
  ('8b6cb77a-4d8c-5c1d-8237-61a29ae5c311'::uuid, 'en', 'A request to stop the child''s activity or to install a file'),
  ('8b6cb77a-4d8c-5c1d-8237-61a29ae5c311'::uuid, 'mk', 'Барање детето да престане со активностите или да инсталира датотека'),
  ('e2ac6583-d3f4-517e-b548-87923f7311a0'::uuid, 'sq', 'Nxitje që mesazhi të mbahet sekret nga prindërit'),
  ('e2ac6583-d3f4-517e-b548-87923f7311a0'::uuid, 'en', 'A push to keep the message secret from the parents'),
  ('e2ac6583-d3f4-517e-b548-87923f7311a0'::uuid, 'mk', 'Потурка пораката да се држи тајна од родителите'),
  ('c498d757-fec3-58b3-9de7-4c77fa91df26'::uuid, 'sq', 'Deri te prindërit nga numri i shkollës'),
  ('c498d757-fec3-58b3-9de7-4c77fa91df26'::uuid, 'en', 'It comes from the parents via the school number'),
  ('c498d757-fec3-58b3-9de7-4c77fa91df26'::uuid, 'mk', 'Доаѓа кај родителите преку бројот на училиштето'),
  ('b2938fd3-a2e6-5a80-a940-973511fb2b39'::uuid, 'sq', 'T''i falënderojë për njoftimin, të mos krijojë llogarinë dhe ta bëjë të raportojë mesazhin, duke mësuar rregullin e raportimit'),
  ('b2938fd3-a2e6-5a80-a940-973511fb2b39'::uuid, 'en', 'To thank her for telling, not to create the account, and to teach her the rule of reporting the message'),
  ('b2938fd3-a2e6-5a80-a940-973511fb2b39'::uuid, 'mk', 'Да ја заблагодари што кажала, да не ја создаде сметката и да ја научи правилото за пријавување на пораката'),
  ('c5de04a3-1ac8-5ef4-b57d-13c484acea9d'::uuid, 'sq', 'T''i thonë ta shkarkojë aplikacionin që i kërkohet, për të parë nëse është e sigurt'),
  ('c5de04a3-1ac8-5ef4-b57d-13c484acea9d'::uuid, 'en', 'To tell her to download the app that is being requested, to see if it is safe'),
  ('c5de04a3-1ac8-5ef4-b57d-13c484acea9d'::uuid, 'mk', 'Да ја кажат да го презема апликацијата што се бара, за да види дали е безбедна'),
  ('1cf8d871-4b09-521d-ab38-f679dd1f8964'::uuid, 'sq', 'T''i thonë ta fshijë mesazhin dhe ta harrojë, për të mos u shqetësuar'),
  ('1cf8d871-4b09-521d-ab38-f679dd1f8964'::uuid, 'en', 'To tell her to delete the message and forget it, so nobody worries'),
  ('1cf8d871-4b09-521d-ab38-f679dd1f8964'::uuid, 'mk', 'Да ја кажат да ја избрише пораката и да ја заборави, за да не се загрижат'),
  ('bffd4c82-e441-577d-90e2-90650fe6aaab'::uuid, 'sq', 'T''i thonë se prindërit ia lexojnë vetë çdo mesazh nga tani, për ta mbrojtur'),
  ('bffd4c82-e441-577d-90e2-90650fe6aaab'::uuid, 'en', 'To tell her that from now on the parents will read every message themselves, to protect her'),
  ('bffd4c82-e441-577d-90e2-90650fe6aaab'::uuid, 'mk', 'Да ја кажат дека од сега родителите ќе читаат секоја порака сами, за да ја заштитат'),
  ('78faabac-813f-5e95-ad79-dc336c4abe17'::uuid, 'sq', 'E saktë'),
  ('78faabac-813f-5e95-ad79-dc336c4abe17'::uuid, 'en', 'True'),
  ('78faabac-813f-5e95-ad79-dc336c4abe17'::uuid, 'mk', 'Тачно'),
  ('b2b9e988-1718-54a8-abc3-6050860224dd'::uuid, 'sq', 'E pasaktë'),
  ('b2b9e988-1718-54a8-abc3-6050860224dd'::uuid, 'en', 'False'),
  ('b2b9e988-1718-54a8-abc3-6050860224dd'::uuid, 'mk', 'Неточно'),
  ('9ba934cd-99b7-5803-a32a-e6d764eff42a'::uuid, 'sq', 'Të pranojë vetëm nëse përfolësi ka dhuratë virtuale për të dhënë'),
  ('9ba934cd-99b7-5803-a32a-e6d764eff42a'::uuid, 'en', 'To accept only if the player offers virtual gifts'),
  ('9ba934cd-99b7-5803-a32a-e6d764eff42a'::uuid, 'mk', 'Да прими само ако играчот нуди виртуелни подароци'),
  ('e381cc1b-a010-5d31-9625-770f55f07925'::uuid, 'sq', 'Të thotë jo dhe ta thonë menjëherë një të rrituri të besuar, sepse çdo kontakt i ri është i panjohur'),
  ('e381cc1b-a010-5d31-9625-770f55f07925'::uuid, 'en', 'To say no and tell a trusted adult at once, because every new contact is a stranger'),
  ('e381cc1b-a010-5d31-9625-770f55f07925'::uuid, 'mk', 'Да каже не и веднаш да го каже на доверлив возрасен, бидејќи секој нов контакт е непознат'),
  ('5463c37e-e3fc-5b6e-ad43-07c2dec7ba36'::uuid, 'sq', 'Të kërkojë që prindërit të ndryshojnë rregullin e lojës për këtë rast'),
  ('5463c37e-e3fc-5b6e-ad43-07c2dec7ba36'::uuid, 'en', 'To ask the parents to change the game rule for this case'),
  ('5463c37e-e3fc-5b6e-ad43-07c2dec7ba36'::uuid, 'mk', 'Да побара од родителите да го сменат правилото на играта за овој случај'),
  ('3f9149ab-7ce5-53ef-811e-0b7b5c51ce23'::uuid, 'sq', 'Të kërkojë numrin e telefonit të përfolësit për ta vazhduar bisedën jashtë'),
  ('3f9149ab-7ce5-53ef-811e-0b7b5c51ce23'::uuid, 'en', 'To ask for the player''s phone number to continue the chat outside'),
  ('3f9149ab-7ce5-53ef-811e-0b7b5c51ce23'::uuid, 'mk', 'Да побара телефонскиот број на играчот за да ја продолжи разговорот надвор'),
  ('7f3a9173-81a3-5856-9720-69691e41bee7'::uuid, 'sq', 'Numri i pajisjeve të regjistruara është më i madh se sa mendonfamilja'),
  ('7f3a9173-81a3-5856-9720-69691e41bee7'::uuid, 'en', 'The number of registered devices is larger than the family thinks'),
  ('7f3a9173-81a3-5856-9720-69691e41bee7'::uuid, 'mk', 'Бројот на регистрирани уреди е поголем од тоа што го мисли семејството'),
  ('206d5bd9-a998-523b-82d5-5b7ee52e0839'::uuid, 'sq', 'Llogaria është krijuar para më shumë se një viti'),
  ('206d5bd9-a998-523b-82d5-5b7ee52e0839'::uuid, 'en', 'The account was created more than a year ago'),
  ('206d5bd9-a998-523b-82d5-5b7ee52e0839'::uuid, 'mk', 'Сметката е создадена пред повеќе од една година'),
  ('0ad28c5c-63b4-51d2-8cbd-b74e61ffbb46'::uuid, 'sq', 'Familja ka ndërruar rrjet Wi-Fi vitin e kaluar'),
  ('0ad28c5c-63b4-51d2-8cbd-b74e61ffbb46'::uuid, 'en', 'The family changed Wi-Fi network last year'),
  ('0ad28c5c-63b4-51d2-8cbd-b74e61ffbb46'::uuid, 'mk', 'Семејството го сменило мрежата минатата година'),
  ('0acaa2f6-2e2b-5b07-8b5c-5c2cc4d15b1a'::uuid, 'sq', 'Pajisja ka ekran të vogël dhe buton fizik'),
  ('0acaa2f6-2e2b-5b07-8b5c-5c2cc4d15b1a'::uuid, 'en', 'The device has a small screen and a physical button'),
  ('0acaa2f6-2e2b-5b07-8b5c-5c2cc4d15b1a'::uuid, 'mk', 'Уредот има мал екран и физичко копче'),
  ('7a925242-c974-511c-885c-7985c13e89fe'::uuid, 'sq', 'Profil i veçantë fëmijër me kufi bletjesh dhe kohës'),
  ('7a925242-c974-511c-885c-7985c13e89fe'::uuid, 'en', 'Separate child profiles with purchase and time limits'),
  ('7a925242-c974-511c-885c-7985c13e89fe'::uuid, 'mk', 'Одделни детски профили со ограничувања за куповини и време'),
  ('a47ff3f3-307f-5620-81fd-ac1dcc79a188'::uuid, 'sq', 'Filtrim i përmbajtjes sipas moshës në nivelin e pajisjes'),
  ('a47ff3f3-307f-5620-81fd-ac1dcc79a188'::uuid, 'en', 'Age-based content filtering at the device level'),
  ('a47ff3f3-307f-5620-81fd-ac1dcc79a188'::uuid, 'mk', 'Филтрирање на содржината според возраста на ниво на уредот'),
  ('5f31449e-1512-5e8d-9c99-59a209a55041'::uuid, 'sq', 'Kod i hyrjes në ekranin e ndezur për profilet e prindërve'),
  ('5f31449e-1512-5e8d-9c99-59a209a55041'::uuid, 'en', 'A passcode on the lock screen for the parents'' profiles'),
  ('5f31449e-1512-5e8d-9c99-59a209a55041'::uuid, 'mk', 'Шифра на заклучениот екран за профилите на родителите'),
  ('4df0889c-b92b-538e-b455-52da2a94294b'::uuid, 'sq', 'Lejimi i qytetit për instalimin e çdo aplikacioni nga pjesa e shkollës'),
  ('4df0889c-b92b-538e-b455-52da2a94294b'::uuid, 'en', 'Allowing the city to install any app from the school part'),
  ('4df0889c-b92b-538e-b455-52da2a94294b'::uuid, 'mk', 'Дозволување на градот да инсталира која било апликација од делот на училиштето'),
  ('9fec1ece-d25f-592b-8dde-3131cd870fb2'::uuid, 'sq', 'Ndërrimi i fjalëkalimit të familjes një herë në muaj pa paralajmërim'),
  ('9fec1ece-d25f-592b-8dde-3131cd870fb2'::uuid, 'en', 'Changing the family password once a month without warning'),
  ('9fec1ece-d25f-592b-8dde-3131cd870fb2'::uuid, 'mk', 'Промена на семејната лозинка еднаш месечно без предупредување'),
  ('acba5ea0-02b6-51c6-94d0-51a0f1ba624f'::uuid, 'sq', 'Prindërit hekurin për të fëmijën, kontrollojnë cilësitë e telefonit, ndërtojnë rregulla të reja bashkë dhe mësojnë se çdo aplikacion kërkon të dhëna vetëm për arsye të qarta'),
  ('acba5ea0-02b6-51c6-94d0-51a0f1ba624f'::uuid, 'en', 'The parents set boundaries for the child, check the phone settings, agree new rules together and teach that every app requests data only for clear reasons'),
  ('acba5ea0-02b6-51c6-94d0-51a0f1ba624f'::uuid, 'mk', 'Родителите поставуваат граници за детето, ги проверуваат поставките на телефонот, заедно градат нови правила и го учат дека секоја апликација бара податоци само за јасни причини'),
  ('c8c20718-0bf3-5db0-9f45-28b75009f344'::uuid, 'sq', 'Prindërit marrin telefonin dhe e kthejnë vetëm pas një muaji pa kontakt'),
  ('c8c20718-0bf3-5db0-9f45-28b75009f344'::uuid, 'en', 'The parents take the phone and return it only after a month with no contact'),
  ('c8c20718-0bf3-5db0-9f45-28b75009f344'::uuid, 'mk', 'Родителите го земаат телефонот и го враќаат само по месец без контакт'),
  ('784a3a6b-93da-5cbc-aa24-2af2e1334a50'::uuid, 'sq', 'Prindërit kontaktojnë shkollën dhe kërkojnë një listë të të gjitha shokëve të fëmijës'),
  ('784a3a6b-93da-5cbc-aa24-2af2e1334a50'::uuid, 'en', 'The parents contact the school and ask for a list of all the child''s friends'),
  ('784a3a6b-93da-5cbc-aa24-2af2e1334a50'::uuid, 'mk', 'Родителите се јавбаат во училиштето и бараат список на сите пријатели на детето'),
  ('ad25903b-7cf7-508b-91d8-5dfaed59ebe4'::uuid, 'sq', 'Prindërit lejojnë çdo aplikacion që fëmija kërkon, me kusht që ta paguajë me para të xhesë'),
  ('ad25903b-7cf7-508b-91d8-5dfaed59ebe4'::uuid, 'en', 'The parents allow every app the child asks for, provided it is paid for with pocket money'),
  ('ad25903b-7cf7-508b-91d8-5dfaed59ebe4'::uuid, 'mk', 'Родителите дозволуваат секоја апликација што го бара детето, под услов да ја плати со џепарча'),
  ('6a01dc36-4bf7-5adb-b9ae-032978412073'::uuid, 'sq', 'E saktë'),
  ('6a01dc36-4bf7-5adb-b9ae-032978412073'::uuid, 'en', 'True'),
  ('6a01dc36-4bf7-5adb-b9ae-032978412073'::uuid, 'mk', 'Тачно'),
  ('feaef3e6-9208-50b9-a4c6-cc0a689bd3e8'::uuid, 'sq', 'E pasaktë'),
  ('feaef3e6-9208-50b9-a4c6-cc0a689bd3e8'::uuid, 'en', 'False'),
  ('feaef3e6-9208-50b9-a4c6-cc0a689bd3e8'::uuid, 'mk', 'Неточно'),
  ('f36f2f7c-16cb-5018-a23f-15459f9e484a'::uuid, 'sq', 'Të dy prindërit e njohin fjalëkalimin dhe e mbajnë një kopje të shënuar në një vend të sigurt'),
  ('f36f2f7c-16cb-5018-a23f-15459f9e484a'::uuid, 'en', 'Both parents know the password and keep a written copy in a secure place'),
  ('f36f2f7c-16cb-5018-a23f-15459f9e484a'::uuid, 'mk', 'Двата родители го знаат лозинката и чуваат запишана копија на безбедно место'),
  ('ab2a45fa-9daf-5b3d-84fa-44713fb6ef1c'::uuid, 'sq', 'Fjalëkalimi dihet nga një anëtar i familjes dhe ruhet vetëm te ai'),
  ('ab2a45fa-9daf-5b3d-84fa-44713fb6ef1c'::uuid, 'en', 'The password is known by one family member and kept only by them'),
  ('ab2a45fa-9daf-5b3d-84fa-44713fb6ef1c'::uuid, 'mk', 'Лозинката ја знае само еден член на семејството и ја чува само кај него'),
  ('9c5259d5-5d2b-56ba-8cf0-d3af155382b6'::uuid, 'sq', 'Fjalëkalimi ndahet mes familjes me mesazh dhe mbahet në një grup chat'),
  ('9c5259d5-5d2b-56ba-8cf0-d3af155382b6'::uuid, 'en', 'The password is shared with the family over a message and kept in a chat group'),
  ('9c5259d5-5d2b-56ba-8cf0-d3af155382b6'::uuid, 'mk', 'Лозинката се споделува со семејството преку порака и се чува во група за разговор'),
  ('a916ea05-7ea3-56d0-bf7a-5bd818a06a04'::uuid, 'sq', 'Fjalëkalimi ndryshohet çdo muaj dhe mbahet mend nga të gjithë'),
  ('a916ea05-7ea3-56d0-bf7a-5bd818a06a04'::uuid, 'en', 'The password changes every month and is remembered by everyone'),
  ('a916ea05-7ea3-56d0-bf7a-5bd818a06a04'::uuid, 'mk', 'Лозинката се менува секој месец и се памети од сите'),
  ('dd8acabb-b50d-5911-8de3-0d2542ab5c02'::uuid, 'sq', 'Të dëgjojnë fëmijën dhe të kontrollojnë bashkë cilat aplikacione ka të instaluar'),
  ('dd8acabb-b50d-5911-8de3-0d2542ab5c02'::uuid, 'en', 'Listen to the child and check together which apps are installed'),
  ('dd8acabb-b50d-5911-8de3-0d2542ab5c02'::uuid, 'mk', 'Да го слушате дететото и заедно да проверите кои апликации се инсталирани'),
  ('52db54cf-c011-5454-966e-8886c03b1c93'::uuid, 'sq', 'T''i merrni telefonin menjëherë dhe ta bllokoni atë personin'),
  ('52db54cf-c011-5454-966e-8886c03b1c93'::uuid, 'en', 'Take the phone immediately and block that person'),
  ('52db54cf-c011-5454-966e-8886c03b1c93'::uuid, 'mk', 'Веднаш да му го земете телефонот и да го блокирате тој човек'),
  ('17d04705-ba79-5563-9b3f-86477e0c1d9f'::uuid, 'sq', 'Të thoni se tani nuk lejohet të japë numër askujt'),
  ('17d04705-ba79-5563-9b3f-86477e0c1d9f'::uuid, 'en', 'Tell the child that they are not allowed to give their number to anyone now'),
  ('17d04705-ba79-5563-9b3f-86477e0c1d9f'::uuid, 'mk', 'Да му кажете дека сега не смее да му дава број на никој'),
  ('856e5e86-53c8-5bc3-9f4d-23317710a273'::uuid, 'sq', 'Të njoftoni menjëherë shkollën që të paralajmërojë nxënësin'),
  ('856e5e86-53c8-5bc3-9f4d-23317710a273'::uuid, 'en', 'Notify the school immediately so they warn the student'),
  ('856e5e86-53c8-5bc3-9f4d-23317710a273'::uuid, 'mk', 'Веднаш да ја известите училиштето да го предупреди ученикот'),
  ('460e0dbd-435c-5643-98a9-74fe090958c6'::uuid, 'sq', 'T''i mësojë fëmijës rregullat dhe ta dëgjojë atë'),
  ('460e0dbd-435c-5643-98a9-74fe090958c6'::uuid, 'en', 'To teach the child the rules and to listen to them'),
  ('460e0dbd-435c-5643-98a9-74fe090958c6'::uuid, 'mk', 'Да го учи дететото правилата и да го слуша'),
  ('0f0077a7-3ea0-56f7-a379-65c44b038a57'::uuid, 'sq', 'Të ruajë shënime për takimet dhe vendimet me mësuesen'),
  ('0f0077a7-3ea0-56f7-a379-65c44b038a57'::uuid, 'en', 'To keep notes of the meetings and decisions with the teacher'),
  ('0f0077a7-3ea0-56f7-a379-65c44b038a57'::uuid, 'mk', 'Да чува белешки за состанците и одлуките со наставникот'),
  ('d0e10ca8-846f-5b36-9744-f980eec631cd'::uuid, 'sq', 'Të njoftërë menjëherë rastet problematike në kanalin zyrtar'),
  ('d0e10ca8-846f-5b36-9744-f980eec631cd'::uuid, 'en', 'To notify problematic cases immediately through the official channel'),
  ('d0e10ca8-846f-5b36-9744-f980eec631cd'::uuid, 'mk', 'Да ги известува веднаш проблематичните случаи преку официјалниот канал'),
  ('6795310d-2434-574d-a7f7-26e3c227774c'::uuid, 'sq', 'Të vendosë vetë rregullat e klasës pa u përballuar me mësuesen'),
  ('6795310d-2434-574d-a7f7-26e3c227774c'::uuid, 'en', 'To set the class rules on their own without facing the teacher'),
  ('6795310d-2434-574d-a7f7-26e3c227774c'::uuid, 'mk', 'Да ги постави сам правилата во одделението без да се соочи со наставникот'),
  ('7c82cec4-b2e7-5990-8d57-fb1d7505464b'::uuid, 'sq', 'Të përhapeni mesazhin edhe ju në grup për ta bërë të ditur'),
  ('7c82cec4-b2e7-5990-8d57-fb1d7505464b'::uuid, 'en', 'To spread the message further in the group so everyone knows'),
  ('7c82cec4-b2e7-5990-8d57-fb1d7505464b'::uuid, 'mk', 'Да ја ширите пораката и вие во групата за сите да знаат'),
  ('4e140c5f-d052-5529-b387-4d7ae4a8eb13'::uuid, 'sq', 'Të kontrolloni faktet në kanalin zyrtar dhe të njoftoni vetëm nëse ka shqetësim real'),
  ('4e140c5f-d052-5529-b387-4d7ae4a8eb13'::uuid, 'en', 'To check the facts through the official channel and to notify only if there is a real concern'),
  ('4e140c5f-d052-5529-b387-4d7ae4a8eb13'::uuid, 'mk', 'Да ги проверите фактите преку официјалниот канал и да известите само ако има вистинска загриженост'),
  ('dd5ad54f-40a4-5189-90cd-3fedf433c949'::uuid, 'sq', 'Të thoni menjëherë në grup se mesazhi është i rremë'),
  ('dd5ad54f-40a4-5189-90cd-3fedf433c949'::uuid, 'en', 'To say in the group straight away that the message is false'),
  ('dd5ad54f-40a4-5189-90cd-3fedf433c949'::uuid, 'mk', 'Веднаш во групата да кажете дека пораката е неточна'),
  ('3404dadc-c9b5-5938-9fde-44998bf51c8f'::uuid, 'sq', 'Të hiqeni nga grupi për të shmangur përplasjen'),
  ('3404dadc-c9b5-5938-9fde-44998bf51c8f'::uuid, 'en', 'To leave the group in order to avoid a clash'),
  ('3404dadc-c9b5-5938-9fde-44998bf51c8f'::uuid, 'mk', 'Да ја напуштите групата за да избегнете судар'),
  ('d3b6564d-79dd-545a-b5c1-424ced85bde7'::uuid, 'sq', 'E saktë'),
  ('d3b6564d-79dd-545a-b5c1-424ced85bde7'::uuid, 'en', 'True'),
  ('d3b6564d-79dd-545a-b5c1-424ced85bde7'::uuid, 'mk', 'Тачно'),
  ('a125d366-88f2-5a9b-b9e3-c69e87cacfd6'::uuid, 'sq', 'E pasaktë'),
  ('a125d366-88f2-5a9b-b9e3-c69e87cacfd6'::uuid, 'en', 'False'),
  ('a125d366-88f2-5a9b-b9e3-c69e87cacfd6'::uuid, 'mk', 'Неточно'),
  ('436749a0-028a-598b-b4f5-255d0464106a'::uuid, 'sq', 'T''i shpjegoni arsyen e kufirit dhe të lërni një rast të kontrolluar përdorimi'),
  ('436749a0-028a-598b-b4f5-255d0464106a'::uuid, 'en', 'To explain the reason for the limits and to allow one controlled moment of use'),
  ('436749a0-028a-598b-b4f5-255d0464106a'::uuid, 'mk', 'Да ја објасните причината за ограничувањето и да дозволите еден контролиран момент на користење'),
  ('ec0f441c-660d-56ed-b530-d55bdb0be04d'::uuid, 'sq', 'T''ia heqni telefonin pa asnjë shpjegim dhe ta mbani gjithnjë te ju'),
  ('ec0f441c-660d-56ed-b530-d55bdb0be04d'::uuid, 'en', 'To take the phone away without any explanation and keep it always with you'),
  ('ec0f441c-660d-56ed-b530-d55bdb0be04d'::uuid, 'mk', 'Да му го земете телефонот без никакво објаснување и секогаш да го чувате кај себе'),
  ('ae2b3beb-2486-592c-9560-09d33a704730'::uuid, 'sq', 'Të thoni se çdo kontroll është i tepërt për moshën e tij'),
  ('ae2b3beb-2486-592c-9560-09d33a704730'::uuid, 'en', 'To tell the child that every control is excessive for their age'),
  ('ae2b3beb-2486-592c-9560-09d33a704730'::uuid, 'mk', 'Да му кажете дека секоја контрола е прекумерна за неговата возраст'),
  ('b36e8470-c802-53f2-8735-cfe118a0e2e8'::uuid, 'sq', 'Të vendosni vetë një rregull të ri pa e diskutuar me të'),
  ('b36e8470-c802-53f2-8735-cfe118a0e2e8'::uuid, 'en', 'To set a new rule on your own without discussing it with them'),
  ('b36e8470-c802-53f2-8735-cfe118a0e2e8'::uuid, 'mk', 'Да поставите ново правило сами без да го разговарате со него'),
  ('c699eb90-dcc8-5e6b-bf75-d2b7fd30bc68'::uuid, 'sq', 'Të shpjegohet arsyet reale dhe të kërkohet mendimi i fëmijës për zgjidhjen'),
  ('c699eb90-dcc8-5e6b-bf75-d2b7fd30bc68'::uuid, 'en', 'Explain the real reasons and ask the child for their view on the solution'),
  ('c699eb90-dcc8-5e6b-bf75-d2b7fd30bc68'::uuid, 'mk', 'Да се објаснат вистинските причини и да се побара мислењето на детето за решението'),
  ('05ccda63-cca4-501a-9b30-eefbcff02485'::uuid, 'sq', 'Të shpallet rregulli i ri si surprizë që fëmija ta pranojë me humor'),
  ('05ccda63-cca4-501a-9b30-eefbcff02485'::uuid, 'en', 'Announce the new rule as a surprise so the child accepts it in good humour'),
  ('05ccda63-cca4-501a-9b30-eefbcff02485'::uuid, 'mk', 'Да се прогласи новото правило како изненадување за да го прифати дететото со добро расположение'),
  ('623f6c66-5f9d-5457-9198-1eaea1ff5b9c'::uuid, 'sq', 'Të zgjatohet rregulli i vjetër deri në fund të vitit'),
  ('623f6c66-5f9d-5457-9198-1eaea1ff5b9c'::uuid, 'en', 'Keep the old rule in place until the end of the year'),
  ('623f6c66-5f9d-5457-9198-1eaea1ff5b9c'::uuid, 'mk', 'Да остане старото правило до крајот на годината'),
  ('fb548542-0642-510f-86ce-576020991a80'::uuid, 'sq', 'Të siguroheni që fëmija ndihet i sigurt dhe i dëgjuar'),
  ('fb548542-0642-510f-86ce-576020991a80'::uuid, 'en', 'Make sure the child feels safe and heard'),
  ('fb548542-0642-510f-86ce-576020991a80'::uuid, 'mk', 'Да се погрижите дека дететото се чувствува безбедно и заслушено слушано'),
  ('ce887def-e77b-5bcd-8ade-6f94ca9b787e'::uuid, 'sq', 'Të ndalohet përsëritja e mesazheve përmes bllokimit dhe raportimit'),
  ('ce887def-e77b-5bcd-8ade-6f94ca9b787e'::uuid, 'en', 'Stop the messages from repeating by blocking and reporting'),
  ('ce887def-e77b-5bcd-8ade-6f94ca9b787e'::uuid, 'mk', 'Да се спречи понашањето на пораките со блокирање и пријавување'),
  ('a0ac9027-ea41-5b6a-bdbb-ce4d59523fa9'::uuid, 'sq', 'Të mësohet një mënyrë e re për t''u përballur me mesazhet e këqija'),
  ('a0ac9027-ea41-5b6a-bdbb-ce4d59523fa9'::uuid, 'en', 'Teach a new way to cope with hostile messages'),
  ('a0ac9027-ea41-5b6a-bdbb-ce4d59523fa9'::uuid, 'mk', 'Да се научи нов начин за справување со враждебни пораки'),
  ('acbb9c10-4150-5e8a-b290-4dd4a4add313'::uuid, 'sq', 'Të kërkohet ndjesë falje nga fëmija për shkak të përfundimit të miqësisë'),
  ('acbb9c10-4150-5e8a-b290-4dd4a4add313'::uuid, 'en', 'Ask the child to apologise for the friendship ending'),
  ('acbb9c10-4150-5e8a-b290-4dd4a4add313'::uuid, 'mk', 'Да се побара од дететото извинение заради крајот на пријателството'),
  ('bf75847d-5eb3-53a7-aef8-6003ddc58529'::uuid, 'sq', 'Të vendosni një rregull të përkohshëm të lehtë, të vendosni një rikontroll pas një jave dhe të merrni fëmijën në qendër të vendimit'),
  ('bf75847d-5eb3-53a7-aef8-6003ddc58529'::uuid, 'en', 'Set a light temporary rule, schedule a review in a week, and involve the child in the decision'),
  ('bf75847d-5eb3-53a7-aef8-6003ddc58529'::uuid, 'mk', 'Да поставите лесно привремено правило, да закажете преглед за една недела и да го вклучите дететото во одлуката'),
  ('8c6e404b-7eaa-5daf-8293-4d93ff5ff766'::uuid, 'sq', 'Të zgjidhet nga prindi që ka më shumë kohë me fëmijën'),
  ('8c6e404b-7eaa-5daf-8293-4d93ff5ff766'::uuid, 'en', 'Let the parent who spends more time with the child decide'),
  ('8c6e404b-7eaa-5daf-8293-4d93ff5ff766'::uuid, 'mk', 'Нека одлучува родителот што поминува повеќе време со дететото'),
  ('62f59950-42ed-525c-b0c6-5fc247decc41'::uuid, 'sq', 'Të ndërpritet çdo aktivitet online për një muaj pa diskutim'),
  ('62f59950-42ed-525c-b0c6-5fc247decc41'::uuid, 'en', 'Cut all online activity for a month without discussion'),
  ('62f59950-42ed-525c-b0c6-5fc247decc41'::uuid, 'mk', 'Да се прекине секоја онлајн активност за еден месец без дискусија'),
  ('c4d27564-4642-5650-b454-6b724f166e66'::uuid, 'sq', 'Të mos ndërpritet asgjë derisa të dalë provat e fëmijës'),
  ('c4d27564-4642-5650-b454-6b724f166e66'::uuid, 'en', 'Change nothing until the child''s excuses run out'),
  ('c4d27564-4642-5650-b454-6b724f166e66'::uuid, 'mk', 'Да не се менува ништо се додека да се исцрпат изговорите на дететото'),
  ('63d473f9-b85c-568f-b2a3-a054a0e7c26e'::uuid, 'sq', 'E saktë'),
  ('63d473f9-b85c-568f-b2a3-a054a0e7c26e'::uuid, 'en', 'True'),
  ('63d473f9-b85c-568f-b2a3-a054a0e7c26e'::uuid, 'mk', 'Тачно'),
  ('0a3e925d-8e29-5357-b40c-f206e1cbb749'::uuid, 'sq', 'E pasaktë'),
  ('0a3e925d-8e29-5357-b40c-f206e1cbb749'::uuid, 'en', 'False'),
  ('0a3e925d-8e29-5357-b40c-f206e1cbb749'::uuid, 'mk', 'Неточно'),
  ('fb55081e-8f0f-5d00-8273-968b05587b2c'::uuid, 'sq', 'Të jetë shkruar qartë dhe të jetë i njohur nga të dyja palët'),
  ('fb55081e-8f0f-5d00-8273-968b05587b2c'::uuid, 'en', 'That it is written clearly and known to both sides'),
  ('fb55081e-8f0f-5d00-8273-968b05587b2c'::uuid, 'mk', 'Да биде јасно запишано и познато на двете страни'),
  ('573035c3-aaa7-523b-bd35-2f443916ee92'::uuid, 'sq', 'Të ketë një moment të qartë fillimi'),
  ('573035c3-aaa7-523b-bd35-2f443916ee92'::uuid, 'en', 'That it has a clear starting moment'),
  ('573035c3-aaa7-523b-bd35-2f443916ee92'::uuid, 'mk', 'Да има јасен момент на почеток'),
  ('da0c4152-5349-5ed7-9223-78eb9fd21d74'::uuid, 'sq', 'Të ketë një rikontroll të lehtë periodik'),
  ('da0c4152-5349-5ed7-9223-78eb9fd21d74'::uuid, 'en', 'That it has an easy periodic review'),
  ('da0c4152-5349-5ed7-9223-78eb9fd21d74'::uuid, 'mk', 'Да има лесна периодична проверка'),
  ('5cabfe9a-3249-5193-a3e1-cfd373a5262b'::uuid, 'sq', 'Të jetë vendosur pa pjesëmarrjen e fëmijës fare'),
  ('5cabfe9a-3249-5193-a3e1-cfd373a5262b'::uuid, 'en', 'That it was decided without the child''s involvement at all'),
  ('5cabfe9a-3249-5193-a3e1-cfd373a5262b'::uuid, 'mk', 'Да е одлучено без никакво учество на дететото')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ---------------------------------------------------------------------
-- Fundi i seed-it. Kursi mbetet is_published = false deri ta shqyrtoje admini.
-- ---------------------------------------------------------------------
