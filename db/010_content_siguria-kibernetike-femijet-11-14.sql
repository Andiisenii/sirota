-- ====================================================================
-- Sirota — seed i kursit 'siguria-kibernetike-femijet-11-14'
-- Gjeneruar nga services/courses/siguria-kibernetike-femijet-11-14/ (mos e edito me dore).
--   python tools/gen_course_seeds.py
-- ====================================================================

-- ----------------------------------------------------------------------- kursi
insert into public.courses (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)
values ('83abe99d-bb5d-59ce-a710-1c2d8cc84038'::uuid, 'siguria-kibernetike-femijet-11-14', 'kids_11_14', 'intermediate', 120, false, 60, 12)
on conflict (slug) do update
  set audience          = excluded.audience,
      level             = excluded.level,
      duration_min      = excluded.duration_min,
      cert_valid_months = excluded.cert_valid_months;

-- ----------------------------------------------------------- course_translations
insert into public.course_translations (course_id, lang, title, summary, description_md)
select v.course_id, v.lang, v.title, v.summary, v.description_md
from (values
  ('83abe99d-bb5d-59ce-a710-1c2d8cc84038'::uuid, 'sq', 'Siguria kibernetike për të rinj 11–14 vjeç', 'Njih mesazhet që mashtrojnë, mbrojt pajisjet dhe privatësinë tënde: çfarë të bësh kur të shqetëson një mesazh, si të dish kush është i vërtetë dhe kujt të drejtoshet kur të duhet ndihmë.', 'Ky kurs është për të rinj 11 deri 14 vjeç. Tre module në tre nivele: bazat (mesazhet që vijnë nga të panjohurit), mesatar (pajisjet, rrjetet dhe të dhënat) dhe i avancuar (privatësia, fjalëkalimet e forta dhe të kërkosh ndihmë). Çdo leksion ka ilustrime, një histori të shkurtër dhe një kuiz me skenarë që i ngjajnë jetën reale.

Në fund ka provimi i certifikimit, me certifikatë që mund të verifikohet online.'),
  ('83abe99d-bb5d-59ce-a710-1c2d8cc84038'::uuid, 'en', 'Cyber safety for young people aged 11–14', 'Spot deceptive messages, protect your devices and your privacy: what to do when a message worries you, how to tell who is real and who to turn to when you need help.', 'This course is for young people aged 11 to 14. Three modules at three levels: the basics (messages from strangers), intermediate (devices, networks and data) and advanced (privacy, strong passwords and asking for help). Every lesson has illustrations, a short story and a scenario-based quiz that mirrors real life.

At the end there is the certification exam, with a certificate that can be verified online.'),
  ('83abe99d-bb5d-59ce-a710-1c2d8cc84038'::uuid, 'mk', 'Кибер безбедност за млади на 11–14 години', 'Научете да ги препознавате измамничките пораки, да ги заштитувате уредите и приватноста: што да правите кога пораката ве загнува, како да знате кој е вистински и на кого да се обратите кога ви треба помош.', 'Овој курс е наменет за млади на 11–14 години. Три модули на три нивоа: основи (пораки од непознати), средно (уреди, мрежи и податоци) и напредно (приватност, јаки лозинки и барање помош). Секој урок има илустрации, кратка приказна и квиз со сценарија блиски до реалниот живот.

На крајот е испитот за сертификација, со сертификат што може да се провери онлајн.')
) as v(course_id, lang, title, summary, description_md)
on conflict (course_id, lang) do update
  set title         = excluded.title,
      summary       = excluded.summary,
      description_md = excluded.description_md;

-- ----------------------------------------------------------------------- modulet
insert into public.modules (id, course_id, sort_order, level)
select v.id, c.id, v.sort_order, v.level
from (values
  ('2435fb74-9feb-547a-9310-5d7d5db9d86c'::uuid, 1, 'basics'),
  ('7ad668db-4a08-56ff-a8e9-7f14aa9f4046'::uuid, 2, 'intermediate'),
  ('9dd8dcb3-fd7e-53d0-ac97-9ec5c2fd9ad9'::uuid, 3, 'advanced'),
  ('41874a0b-9d5d-57d9-b525-9427750fcf09'::uuid, 4, 'advanced')
) as v(id, sort_order, level)
cross join (select id from public.courses where slug = 'siguria-kibernetike-femijet-11-14') c
on conflict (id) do update
  set course_id  = excluded.course_id,
      sort_order = excluded.sort_order,
      level      = excluded.level;

-- ---------------------------------------------------------- module_translations
insert into public.module_translations (module_id, lang, title, intro_md)
select v.module_id, v.lang, v.title, null
from (values
  ('2435fb74-9feb-547a-9310-5d7d5db9d86c'::uuid, 'sq', 'Mesazhet që vijnë nga të panjohurit'),
  ('2435fb74-9feb-547a-9310-5d7d5db9d86c'::uuid, 'en', 'Messages from strangers'),
  ('2435fb74-9feb-547a-9310-5d7d5db9d86c'::uuid, 'mk', 'Пораки од непознати'),
  ('7ad668db-4a08-56ff-a8e9-7f14aa9f4046'::uuid, 'sq', 'Telefoni im, rrjetet dhe të dhënat'),
  ('7ad668db-4a08-56ff-a8e9-7f14aa9f4046'::uuid, 'en', 'My phone, networks and data'),
  ('7ad668db-4a08-56ff-a8e9-7f14aa9f4046'::uuid, 'mk', 'Мој телефон, мрежи и податоци'),
  ('9dd8dcb3-fd7e-53d0-ac97-9ec5c2fd9ad9'::uuid, 'sq', 'Privatësia, identiteti dhe ndihma'),
  ('9dd8dcb3-fd7e-53d0-ac97-9ec5c2fd9ad9'::uuid, 'en', 'Privacy, identity and asking for help'),
  ('9dd8dcb3-fd7e-53d0-ac97-9ec5c2fd9ad9'::uuid, 'mk', 'Приватност, идентитет и барање помош'),
  ('41874a0b-9d5d-57d9-b525-9427750fcf09'::uuid, 'sq', 'Rrjetet sociale dhe reputacioni'),
  ('41874a0b-9d5d-57d9-b525-9427750fcf09'::uuid, 'en', 'Social networks and reputation'),
  ('41874a0b-9d5d-57d9-b525-9427750fcf09'::uuid, 'mk', 'Социјалните мрежи и репутацијата')
) as v(module_id, lang, title)
on conflict (module_id, lang) do update set title = excluded.title;

-- --------------------------------------------------------------------- leksionet
insert into public.lessons
  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status, level, illustration)
select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, 80, v.is_kids, true, 'draft', v.level, v.illustration
from (values
  ('acd07d50-9004-5613-b119-d93a5846709f'::uuid, '2435fb74-9feb-547a-9310-5d7d5db9d86c'::uuid, 'mesazhet-qe-mashtrojne', 1, 8, true, 'basics', 'kids/11-14/mesazhet-qe-mashtrojne.svg'),
  ('7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, '2435fb74-9feb-547a-9310-5d7d5db9d86c'::uuid, 'kur-ndihem-i-frikesuar', 2, 8, true, 'basics', 'kids/11-14/kur-ndihem-i-frikesuar.svg'),
  ('735906ca-d211-5737-ae7c-753e95b6a098'::uuid, '2435fb74-9feb-547a-9310-5d7d5db9d86c'::uuid, 'si-ta-raportoj-mesazhin', 3, 8, true, 'basics', 'kids/11-14/si-ta-raportoj-mesazhin.svg'),
  ('89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, '7ad668db-4a08-56ff-a8e9-7f14aa9f4046'::uuid, 'bllokimi-dhe-azhurnimet', 1, 8, true, 'intermediate', 'kids/11-14/bllokimi-dhe-azhurnimet.svg'),
  ('94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, '7ad668db-4a08-56ff-a8e9-7f14aa9f4046'::uuid, 'wi-fi-publik-dhe-te-dhenat', 2, 8, true, 'intermediate', 'kids/11-14/wi-fi-publik-dhe-te-dhenat.svg'),
  ('0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, '7ad668db-4a08-56ff-a8e9-7f14aa9f4046'::uuid, 'krijimi-i-nje-kopje', 3, 8, true, 'intermediate', 'kids/11-14/krijimi-i-nje-kopje.svg'),
  ('c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, '9dd8dcb3-fd7e-53d0-ac97-9ec5c2fd9ad9'::uuid, 'privatesia-ne-internet', 1, 8, true, 'advanced', 'kids/11-14/privatesia-ne-internet.svg'),
  ('6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, '9dd8dcb3-fd7e-53d0-ac97-9ec5c2fd9ad9'::uuid, 'dikush-mund-te-imitoje', 2, 8, true, 'advanced', 'kids/11-14/dikush-mund-te-imitoje.svg'),
  ('9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, '9dd8dcb3-fd7e-53d0-ac97-9ec5c2fd9ad9'::uuid, 'kujt-ta-flas-pas-ndihme', 3, 8, true, 'advanced', 'kids/11-14/kujt-ta-flas-pas-ndihme.svg'),
  ('e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, '41874a0b-9d5d-57d9-b525-9427750fcf09'::uuid, 'rrjetet-sociale-kujt-te-ndryshon', 1, 8, true, 'advanced', 'kids/11-14/rrjetet-sociale-kujt-te-ndryshon.svg'),
  ('78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, '41874a0b-9d5d-57d9-b525-9427750fcf09'::uuid, 'reputacioni-digjital', 2, 8, true, 'advanced', 'kids/11-14/reputacioni-digjital.svg'),
  ('76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, '41874a0b-9d5d-57d9-b525-9427750fcf09'::uuid, 'gjuha-ne-linen', 3, 8, true, 'advanced', 'kids/11-14/gjuha-ne-linen.svg')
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
  ('acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'sq', 'Mesazhet që mashtrojnë', '## Kush mund të shkruajë çdo kush
Çdo mesazh që vjen nga një numër i panjohur vjen nga dikush që nuk të njeh. Ai mund të përdorë emrin e ndonjë shoku, logon e një qendre tregtare ose shkronjën e një kompanie, por nën logon atij nuk është ai. Fakti që mesazhi thotë se është nga klasa e shkollës nuk e bën mesazhin të sigurt. Personi i vërtetë nën logon është ai që i ka dhënë logon, jo dikush që e ka marrë nga një pamje në internet.

## Shenjat që duhen njohur
Shenja e parë është adresa që ngjajnë: emri i një faqeje mund të jetë shkruar me gabime ose me numra në vend të shkronjave. Shenja e dytë është kërkesa urgjente: bëhet vetëm sot, përpara se të bllokosh numrin. Shenja e tretë është premtimi: dhuratë, çmim i ulët ose mundësi që vijnë pa asnjë punë. Shenja e katërt është lidhja që duhet hapur menjëherë, para se të mendohet. Nëse një mesazh i ka katër shenja njëherësh, ai nuk është rast.

## Kur ndihesh i nderuar
Disa mesazhe vijnë me nder të madh: të kami zgjedhur, je shpresë e klasës, dëshirojmë të jesh mik me fëmijën tonë. Kjo ndjenjë e mirë është pjesë e teknika. Askush nuk ka nevojë të të japë emrin, numrin ose ndonjë informacion tjetër vetëm sepse ti je bërë i rëndësishëm. Kur një mesazh të bën të ndiheshmë me nder të lartë para se të njohësh njerën, ngadale dhe kontrollo.

## Shembull praktik
Mesazhi vjen nga një përdorues me emër që përshtatet me emrin e shkollës. Mesazhi thotë se ka një bursë për nxënësit dhe kërkon një numër telefoni për t''u thërritur. Sara nuk e njeh emrin e shkollës. Ajo nuk jep numrin, por merr një foto të ekranit dhe ia tregon prindit. Për të njëjtën bursë, prindi kontrollon në faqen e shkollës dhe gjen se asnjë bursë nuk është shpallur.', '- Të dallojnë mesazhet që mashtrojnë nga mesazhet e njerëzve që i njohin, duke parë shenjat tipike.
- Të kuptojnë pse një mesazh që të bën të ndiheshmë me nder të lartë duhet të të bëjë të dyshtojtë.
- Të veprojnë me kujdes kur një mesazh kërkon të hapet një lidhje ose të jepet ndonjë informacion.'),
  ('acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'en', 'Messages that pretend', '## Anyone can write to you
Every message that arrives from an unknown number comes from someone you do not know. That person may use a friend''s name, the logo of a shop or the letters of a company, but under that logo it is not them. A message saying it comes from your class does not make it safe. The real person behind the logo is the one who gave the logo away, not someone who copied it from a picture on the internet.

## The signs you should recognise
The first sign is an address that looks similar: the name of a page may be typed with mistakes or with numbers instead of letters. The second sign is an urgent request: it must happen today, before you block the number. The third sign is a promise: a gift, a low price or a chance that comes with no work at all. The fourth sign is a link that must be opened right away, before you think. If one message carries all four signs, it is not a coincidence.

## When you feel flattered
Some messages arrive with great respect: we have chosen you, you are the hope of the class, we would like you to be friends with our child. That pleasant feeling is part of the trick. Nobody needs your name, your number or any other detail just because you became important. When a message makes you feel highly honoured before you know the person, slow down and check.

## Practical example
The message comes from an account whose name resembles the name of the school. It says there is a scholarship for students and asks for a phone number to call. Sara does not know that school name. She does not give the number, but takes a picture of the screen and shows it to her parent. For the same scholarship, the parent checks the school page and finds that no scholarship has been announced.', '- Tell deceptive messages apart from messages by people they know, by spotting the usual signs.
- Understand why a message that makes them feel flattered should make them suspicious.
- Act carefully when a message asks them to open a link or to give information.'),
  ('acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'mk', 'Пораки што се претвораат', '## Кој може да пишува секој
Секоја порака што доаѓа од непознат број доаѓа од некој кого не го знаш. Тој може да користи име на пријател, лого на продавница или буквите на компанија, но под тоа лого не е тој што го пишува. Фактот дека пораката вели дека е од твоето одделение не ја прави пораката сигурна. Човекот навистина под логото е оној кој му го дал логото, а не некој што го нашел на интернет.

## Знаците што треба да се препознаат
Првиот знак е адресата што наликува: името на страницата може да биде напишано со грешка или со броеви наместо букви. Вториот знак е итна бара: мора да се случи денес, пред да се блокира бројот. Третиот знак е ветување: подарок, евтин цена или можност што доаѓа без никаква работа. Четвртиот знак е линк што мора веднаш да се отвори, пред да се размисли. Ако една порака ги има сите четири знаци, таа не е случајност.

## Кога се почувствуваш почесено
Некои пораки доаѓаат со голем почит: избрани си, си надежата на одделението, сакаме да си пријател со нашето дете. Тоа пријатно чувство е дел од техниката. Никој не ти дава име, број или каква било друга информација само затоа што си станал важен. Кога пораката те прави да се почувствуваш многу почесено пред да го запознаеш човекот, забави и провери.

## Практичен пример
Пораката доаѓа од профил чие име личи на името на училиштето. Пораката вели дека има стипендија за ученици и бара број на телефон за да се повикаат. Сара не го зна тоа име. Таа не го дава бројот, но прави слика од екранот и му ја покажува на родителот. За истата стипендија, родителот проверува на страницата на училиштето и дознава дека не се објавени никакви стипендии.', '- Да ги разликуваат измамничките пораки од пораките на луѓе што ги познаваат, со препознавање на вообичаените знаци.
- Да разбираат зошто порака што ги прави да се почувствуваат почесени треба да ги направи сомнежливи.
- Да постапат внимателно кога пораката бара да се отвори линк или да се даде информација.'),
  ('7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'sq', 'Kur ndihem i frikësuar nga një mesazh', '## Frikësimi është një sinjal
Nëse një mesazh të bën zemrën të rrahë, trupin të nderohet dhe mendjen ta mbyllë, kjo është një sinjal i mirë. Frikësimi të thotë se diçka nuk përshtatet me atë që prite. Nuk të bën të dobët të ndihesh i frikësuar; të bën të kujdesshëm. Nuk do të thotë se ke bërë gabim, por se diçka kërkon të ndodhë shpejt, pikërisht kur nuk ke kohë të mendosh.

## Bllokimi nuk është zgjidhja e vetme
Mund të bllokosh numrin dhe kjo është mirë. Por nëse mesazhi vjen përmes një profili të ri, përmes një email-i tjetër ose përmes një llogarieje tjetër, bllokimi arrin vetëm një adresë. Problemi i vërtetë është përshtatja: të gjitha ato mesazhe përsëri të shkruajnë nga një llogari e re. Blloko, por mos e mbulo problemin me bllokimin.

## Çfarë bën konkretisht
Hapja e mesazhit nuk është e detyrueshme. Mos përgjigju, sepse çdo përgjigje tregon se je aty dhe se mesazhi ka arritur. Ruaje bërjen e mesazhit: një foto e ekranit mbetet provë edhe pasi mesazhi fshihet. Trego të rriturit të besuar: prindit, mësuesit ose dikujt tjetër që e njeh mirë. Të rriturit e besuar nuk do të të shqetësojë për një mesazh; do të të ndihmojë ta zgjidhë.

Kërkimi i ndihmës nuk është tradhti. Disa të rinj mendojnë se të thonës më ndihmo të bën të vogël ose të turp. Në të vërtetë, kjo është pikërisht ajo që pritet nga një fëmijë 11-vjeçar. Askush nuk pret që të zgjidhë çdo problem vetëm. Nëse nuk je i sigurt çfarë të bësh, kjo është arsyeja për të pyetur, jo për të qëndruar vetëm.

## Shembull praktik
Mesazhi vjen në mbrëmje nga një numër i panjohur: nëse nuk më përgjigjesh brenda një ore, do ta tregojë familjes suaj se ku banon. Sara nuk përgjigjet. Bën foto të mesazhit dhe ia tregon prindit, i cili e bllokon numrin, njofton mësuesen dhe kontrollon nëse dikush ka qenë i shqetësuar në shkollë.', '- Të shpjegojnë se frikësimi nga një mesazh është sinjal i kujdesit dhe jo shenjë dobësie.
- Të kuptojnë pse bllokimi i mesazhit nuk e zgjidh vetëm problemin.
- Të veprojnë në mënyrë konkrete: të mos përgjigjen, të ruajnë bërjen dhe ta tregojnë të rriturit të besuar.'),
  ('7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'en', 'When a message scares me', '## Being scared is a signal
If a message makes your heart race, your body tense and your mind shut down, that is a good signal. Being scared means that something does not fit what you expected. It does not make you weak; it makes you careful. It does not mean you did something wrong, but that something wants to happen fast, exactly when you have no time to think.

## Blocking is not the only solution
You can block the number and that is good. But if the message comes through a new profile, another email address or another account, blocking reaches only one address. The real problem is the trick: all those messages will write again from a new account. Block, but do not cover the problem with the block.

## What to do concretely
Opening the message is not compulsory. Do not reply, because every reply shows that you are there and that the message arrived. Keep the record of the message: a picture of the screen stays proof even after the message is deleted. Show it to a trusted adult: a parent, the teacher or someone else who knows you well. A trusted adult will not be troubled by a message; they will help you solve it.

Asking for help is not a betrayal. Some young people think that saying help me makes you small. In truth, this is exactly what is expected from an 11-year-old. Nobody expects you to solve every problem alone. If you are not sure what to do, that is the reason to ask, not the reason to stay alone.

## Practical example
The message arrives in the evening from an unknown number: if you do not reply within an hour, I will show your family where you live. Sara does not reply. She takes a picture of the message and shows it to her parent, who blocks the number, tells the teacher and checks whether anyone at school was worried.', '- Explain that being scared by a message is a sign of caution and not of weakness.
- Understand why blocking the message alone does not solve the problem.
- Act in a concrete way: do not reply, keep the record and show a trusted adult.'),
  ('7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'mk', 'Кога ме плаши порака', '## Плашењето е знак
Ако пораката те натера срцето да ти бие брзо, телото да ти се стегне и умот да ти се затвори, тоа е добар знак. Плашењето значи дека нешто не одговара на тоа што го очекував. Не ти прави слаб, туку ти прави внимателен. Не значи дека си направил грешка, туку дека нешто сака да се случи брзо, токму кога немаш време да размислиш.

## Блокирањето не е единственото решение
Можеш да го блокираш бројот и тоа е добро. Но ако пораката доаѓа преку нов профил, преку друга адреса на е-пошта или преку друга сметка, блокирањето допира само една адреса. Вистинскиот проблем е трикот: сите тие пораки повторно ќе пишуваат од нова сметка. Блокирај, но не го прикриј проблемот со блокирањето.

## Што треба конкретно да се прави
Отворањето на пораката не е обавезно. Не одговарај, бидејќи секој одговор покажува дека си таму и дека пораката пристигнала. Чувај ја пораката: сликата од екранот останува доказ и по откако пораката ќе се избрише. Покажи ја на доверлив возрасен: на родителот, на наставникот или на некој друг што те познава добро. Доверливиот возрасен нема да се загрижи за една порака; ќе ти помогне да ја решиш.

Барањето помош не е предателство. Некои млади мислат дека со зборовите ми помогне се правиш мал или срамен. Всушност, ова е токму она што се очекува од дете на 11 години. Никој не очекува да ги решиш сите проблеми сам. Ако не си сигурен што да правиш, тоа е причината да прашаш, а не причината да останеш сам.

## Практичен пример
Пораката доаѓа навечер од непознат број: ако не ми одговориш во рок од еден час, ќе им покажам на твоето семејство каде живееш. Сара не одговара. Прави слика од пораката и му ја покажува на родителот, кој го блокира бројот, го известува наставникот и проверува дали некој во училиштето бил загрижен.', '- Да го објаснуваат дека плашењето од порака е знак на внимание, а не знак на слабост.
- Да разбираат зошто самото блокирање на пораката не ја решава проблемот.
- Да постапат конкретно: да не одговараат, да ја зачуваат пораката и да ја покажат на доверлив возрасен.'),
  ('735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'sq', 'Si ta raportoj mesazhin', '## Çfarë do të thotë të raportosh
Të raportosh do të thotë t''i thuash dikujt të rritur dhe ta bësh mesazhin të dukshëm. Nuk do të thotë të ngresh në kënet të ekranit e mendosh vetë. Raportimi është veprim i shpejtë: sa më shpejt t''i tregohet mesazhi, aq më e lehtë të ndalohet dhe aq më pak të preket të tjerët.

## Ku raportohet
Tri vende kanë rëndësi. Mësuesi i njeh shkollën dhe mund ta ndjekë situatën. Prindi e njeh ty dhe merr vendime për ty. Platforma ka administrator që bllokojnë llogaritë që mashtrojnë dhe heqin mesazhet që shkaktojnë dëm. Zakonisht brenda mesazhit ka një buton raportimi, por nëse nuk e gjesh, njoftimi i të rriturit mbetet rruga e parë.

## Çfarë të ruajtësh
Ruaje tri gjëra: bërjen e mesazhit, datën kur e morët dhe emrin e përdoruesit ose adresën. Bërja tregon çfarë u thënë dhe si u duk; data tregon sa kohë ka kaluar; emri tregon këndin e mesazhit. Nëse munden, bëj një foto të gjithashë. Mos e fshij mesazhin para se të raportosh, sepse pastaj nuk provon dot.

Mos e përsërit mesazhin, mos i përgjigju dhe mos e shpërfillësh. Përsëritja e çon mesazhin edhe te njerëz të tjerë dhe i bën dëm atyre, ndërsa shpërfillja e thellon problemin për veten tënde. Nuk ka kërkesë për të qenë i zëëneshëm: thjesht treguaje çfarë ndodhi.

Në fund të javës Sara gjen një mesazh me logon e një qendre tregtare dhe me premtim çmimi. Ajo nuk e hap lidhjen. Bën foto, shënon emrin e përdoruesit dhe datën, dhe ia tregon gjithçka mësuesit. Mësuesi e njofton administratorin e platformës, i cili e bllokon llogarinë mashtruese.

## Pse ndihmon edhe të tjerët
Kur raporton një mesazh mashtrues, kjo e ndërpret vargun e njerëzve që po përdorin të njëjtën teknikë. Po të shohin një shembull të raportuar, të tjerët do të mendojnë dy herë para se të klikojnë një lidhje. Raportimi nuk është nënkërtësim i problemit; është mënyra e vetme për ta ndërpretur.', '- Të kuptojnë se raportimi do të thotë t''i thuash dikujt të rritur dhe ta bësh mesazhin të dukshëm.
- Të dinë ku raportohet dhe çfarë informacioni duhet ruajtur për të provuar.
- Të shpjegojnë pse raportimi i një mesazhi mashtrues ndihmon edhe nxënësit e tjerë.'),
  ('735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'en', 'How I report the message', '## What reporting means
To report means to tell a trusted adult and to make the message visible. It does not mean to sit alone with the screen. Reporting is a quick action: the sooner the message is shown, the easier it is to stop.

## Where to report
Three places matter. The teacher knows the school and can follow up on what happens there. The parent knows you and makes decisions for you. The platform has administrators who block fake accounts and remove harmful messages. Usually there is a report button inside the message, but if you cannot find it, telling a trusted adult is the first road.

## What to keep
Keep three things: the message text, the date you received it and the username or address. The text shows what was said; the date shows how much time has passed; the name shows where the message came from. If you can, take a picture of it all. Do not delete the message before you report it, because then it proves nothing.

Do not forward the message, do not reply to it and do not hide it. Forwarding sends it to other people and hurts them too, while hiding it makes your problem bigger. There is no demand to be brave in a false way: just tell what happened.

At the end of the week Sara finds a message with the logo of a shop and a promise of a discount. She does not open the link. She takes a picture, writes down the username and the date, and shows everything to her teacher. The teacher informs the platform administrator, who blocks the fake account.

## Why it helps other people too
When you report a deceptive message, you break the chain of people using the same trick. When they see one reported example, others will think twice before clicking a link. Reporting is not understating the problem; it is the only way to stop it.', '- Understand that reporting means telling a trusted adult and making the message visible.
- Know where to report and what information to keep as proof.
- Explain why reporting a deceptive message helps other students too.'),
  ('735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'mk', 'Како да го пријавам пораката', '## Што значи да се пријави
Да се пријави значи да му кажеш на доверлив возрасен и да ја направиш пораката видлива. Не значи да седиш во аголот на екранот и да размислуваш сам. Пријавувањето е брза постапка: колку поскоро пораката ќе се покаже, толку лесно може да се запре и толку помалку други ќе бидат засегнати.

## Каде се пријавува
Три места се важни. Наставникот го познава училиштето и може да ја проследи ситуацијата во час. Родителот те познава тебе и донесува одлуки за тебе. Платформата има администратори што ги блокираат лажните профили и ги отстрануваат пораките што причинуваат штета. Обично во пораката има копче за пријавување, но ако не го најдеш, кажувањето на доверлив возрасен останува првиот пат.

## Што треба да се чува
Чувај три работи: содржината на пораката, датумот кога е добиена и корисничкото име или адресата. Содржината покажува што е кажано и како изгледало; датумот покажува колку време поминало; името покажува од каде дошла пораката. Ако можеш, направи слика на сè на еден екран. Не ја бриши пораката пред да ја пријавиш, бидејќи потоа не докажува ништо.

Не ја препрашувај пораката, не ѝ одговарај и не ја криј. Препрашувањето ја испраќа пораката и кај другите и им штети и ним, а криењето го зголемува проблемот за тебе. Никогаш не се бара да бидеш храбр во лажно: само кажи што се случи.

На крајот на неделата Сара наоѓа порака со лого на продавница и со ветување попуст. Таа не го отвора линкот. Прави слика, го запишува корисничкото име и датумот, и му ја покажува сè на наставникот. Наставникот го известува администраторот на платформата, кој го блокира лажниот профил.

## Зошто помага и на другите
Кога ќе пријавиш измамничка порака, го прекинуваш ланецот на луѓето што ја користат истата техника. Кога ќе го видат еден пријавен пример, и останатите ќе размислат двапати пред да кликнат некој линк. Пријавувањето не е намалување на проблемот; тоа е единствениот начин да се запре.', '- Да разбираат дека пријавувањето значи да му кажеш на доверлив возрасен и да ја направиш пораката видлива.
- Да знаат каде се пријавува и која информација се чува како доказ.
- Да го објаснуваат зошто пријавувањето на измамничка порака му помага и на другите ученици.'),
  ('89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'sq', 'Bllokimi, azhurnimet dhe imazhet e mia', '## Kodi i ekranit është çelësi yt
Telefoni i një 12-vjeçari duhet të ketë kod ekrani, ose PIN ose gisht. Kodi është mbrojtësi i parë dhe më i rëndësishmi: pa të, askush nuk mund të hapë mesazhet, fotot dhe llogaritë e tua. Për këtë moshë është e rëndësishme ta shkruash vetë kodin. Nëse e di vetë, askush nuk hyn në telefonin tënd kur nuk je aty. Mos e shkruaj kodin me laps në kuti dhe mos ia thuaj kujtdo që e kërkon. Ndërroje kodin nëse dikush e ka parë.

## Azhurnimet janë riparime të vogla
Një azhurnim i sistemit është si një servis i madh për makinën: ndryshon pak, por zgjidh probleme të vërteta. Shumica e azhurnimeve korrigjojnë gabime që njerëzit keqëzues mund të përdorin për të hyrë në pajisje të tjera. Të tjerat shtojnë veçori të reja. Prindërit shkruajnë një njoftim: telefoni do të rinisë nesër në mbrëmje, pas orarit të shkollës. Kur vonohen javën e tërë, gabimet e vjetra mbeten të hapura për një kohë të gjatë.

## Fshirja nuk është zhdukje
Kur fshin një foto nga telefoni, ajo nuk zhduket menjëherë. Ajo mbetet për pak kohë në hapësirën e fjalëve të përdorura, ku mund të rikthehet. Edhe më pas, fotot e ruajtur online ose të dërguara në mesazhe ekzistojnë në server dhe në telefonin e personit që i mori. Pra fshirja e heq foton nga ekrani, jo nga bota. Ky është arsyeja pse bëjmë kopje të gjithashë para se të fshijmë diçka.

## Telefoni i përdorur ka historik të huaj
Kur një telefon kalon nga një pronar te tjetri, mund të mbeten gjëra brenda: foto, mesazhe, llogari, edhe mbetje të vogla. Prandaj telefoni duhet të fshihet mirë dhe të ketë kod të ri. Për një telefon të përdorur për lojëra, kontrollo gjithmonë historikun dhe llogaritë e mbetura para se të luash.', '- Të dalë vetë nga telefoni me kodin e vetë të ekranit dhe ta mbajë të fshehur.
- Të kuptojnë çfarë korrigjojnë azhurnimet dhe pse është e rrezikshme t''i vonojnë.
- Të shpjegojnë ku shkojnë fotot pas fshirjes dhe pse një telefon i përdorur mund të ketë të dhëna të huaja.'),
  ('89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'en', 'Lock, updates and my photos', '## The screen code is your key
The phone of a 12-year-old needs a screen code, or a PIN or a fingerprint. The code is the first and most important guard: without it, nobody can open your messages, photos and accounts. At this age it matters that you type the code yourself. If you know it, nobody gets into your phone when you are not there. Do not write the code on a box with a pencil and do not say it to anyone who asks. Change the code if someone has seen it.

## Updates are small repairs
A system update is like a big service for a car: it changes little, but it fixes real problems. Most updates fix errors that bad people could use to get into other devices. Others add new features. The parents write a note: the phone will restart tomorrow evening, after homework. When updates are postponed for a whole week, the old errors stay open for a long time.

## Deleting is not disappearing
When you delete a photo from the phone, it does not disappear at once. It stays for a while in the used space, where it can be brought back. Even later, photos stored online or sent in messages exist on the server and on the phone of the person who received them. So deleting removes the photo from the screen, not from the world. That is why we keep a backup of everything before we delete anything.

## A second-hand phone carries another history
When a phone passes from one owner to another, things can stay inside: photos, messages, accounts, even small leftovers. So the phone must be wiped well and get a new code. For a second-hand phone used for games, always check the history and the accounts that are left before you play.', '- Unlock the phone with their own screen code and keep it hidden.
- Understand what updates fix and why postponing them is risky.
- Explain where photos go after deletion and why a used phone may hold other people''s data.'),
  ('89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'mk', 'Заклучување, ажурирања и моите фотографии', '## Кодот за екран е твојот клуч
Телефонот на 12-годишникот мора да има код за екран, или ПИН или отпечаток од прст. Кодот е првата и најважна заштита: без него, никој не може да ги отвори твоите пораки, фотографии и сметки. За оваа возраст е важно да го пишуваш кодот сами. Ако го знаш, никој не влегува во телефонот кога тебе те нема таму. Не го пиши кодот со молив на кутија и не му го кажувај на секој што го бара. Смени го кодот ако некој го видел.

## Ажурирањата се мали поправки
Ажурирањето на системот е како голем сервис за автомобилот: малку менува, но поправува вистински проблеми. Повеќето ажурирања поправуваат грешки што лошите луѓе можат да ги искористат за да влезат во други уреди. Другите додаваат нови можности. Родителите пишуваат порака: телефонот ќе се рестартира утре навечер, по домашното. Кога ажурирањата се одложуваат цела недела, старите грешки остануваат отворени долго време.

## Бришењето не е исчезнување
Кога бришеш фотографија од телефонот, таа не исчезнува веднаш. Таа останува извесно време во користениот простор, каде може да се врати. Дури и подоцна, фотографиите зачувани онлајн или испратени во пораки постојат на серверот и на телефонот на човекот што ги добил. Значи бришењето ја зема фотографијата од екранот, не од светот. Затоа правиме резервна копија на сè пред да избришеме нешто.

## Употребениот телефон носи туѓа историја
Кога еден телефон преминува од еден сопственик кон друг, внатре можат да останат работи: фотографии, пораки, сметки, дури и мали остатоци. Затоа телефонот треба добро да се избрише и да добие нов код. За употребен телефон за игри, секогаш провери ја историјата и останатите сметки пред да играш.', '- Да се отклучува телефонот со својот код за екран и да го чува скриен.
- Да разбираат што поправуваат ажурирањата и зошто е опасно да ги одложуваат.
- Да го објаснуваат каде одат фотографиите по избривањето и зошто употребен телефон може да содржи туѓи податоци.'),
  ('94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'sq', 'Wi-Fi publik dhe të dhënat e mia', '## Të gjithë janë në të njëjtin rrjet
Wi-Fi publik është çdo rrjet që nuk është në shtëpi: në kafene, në bibliotekë, në shkollë, në qendra tregtare. Askush mund të lidhet. Ndryshimi është ky: në rrjetin e shtëpisë e di kush është atje, sepse fjalëkalimin e mban sekret. Në rrjet publik mund të ketë dhjetëra telefona e kompjuterë, dhe secili mund të përpiqet të shohë çfarë po dërgon. Prandaj në shtëpi fjalëkalimi është sekret, ndërsa te kafeneja ai është shkruar në mur.

## Çfarë nuk bëhet në Wi-Fi publik
Në rrjet publik nuk hyn në bankën online, nuk hap email-in personal dhe nuk fut kudo fjalëkalimin e llogarisë. Askush nuk duhet të ruajë këto gjëra brenda një rrjeti që nuk e kontrollon. Videoja dhe lojërat janë më pak të rrezikshme, sepse nuk kërkojnë fjalëkalim. Nëse duhet bërë diçka e rëndësishme, përdoret interneti i telefonit ose hotspot-i.

## Tuneli i sigurt
VPN është fjalë për një rrugë të sigurt brenda rrugës publike. Menduo sikur po dërgon një letër në një kuti me kapak dhe siguri, që askush nuk e hap. Nuk është magjike, por është e vërtetë: programi e ndryshon nga jashtë adresën e internetit që shohin të tjerët, prandaj ata nuk shohin dot çfarë dërgon. Nuk e zgjidh çdo problem, ndaj pyet prindin ose mësuesen se kur ndihmon.

## Lejet e telefonit dhe hotspot-i
Çdo aplikacion që hap kërkon leje: kamerë, mikrofon, vendndodhje, foto. Telefoni pyet sepse aplikacioni mund të ndërtojë diçka. Shiko lejet: një lojë nuk ka pse të lexojë kontaktet e tua, dhe një njoftim që kërkon gjithmonë vendndodhjen është i dyshimtë. Telefoni yt mund të bëhet edhe pikë lidhjeje për mikun; kjo quhet hotspot dhe është e sigurt, sepse ti e vendos fjalëkalimin dhe askush tjetër nuk hyn pa leje.', '- Të shpjegojnë pse Wi-Fi publik është ndryshe nga rrjeti i shtëpisë dhe të shmangin hyrjen në bankë ose email në të.
- Të kuptojnë se çfarë është VPN-i si një tunel i sigurt dhe kur ndihmon.
- Të kontrollojnë lejet e aplikacioneve dhe të përdorin hotspot-in e telefonit të vet.'),
  ('94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'en', 'Public Wi-Fi and my data', '## Everyone is on the same network
Public Wi-Fi is any network that is not at home: in a cafe, in a library, at school, in a shopping centre. Anyone can connect. The difference is this: on the home network you know who is there, because the password stays secret. On a public network there may be dozens of phones and computers, and each of them may try to see what you are sending. That is why the home password is secret, while in the cafe it is written on the wall.

## What is not done on public Wi-Fi
On a public network you do not sign into the online bank, you do not open personal email and you do not type an account password anywhere. Nobody should keep these things inside a network they do not control. Videos and games are less risky, because they need no password. If something important must be done, the phone''s own internet or the hotspot is used.

## The secure tunnel
A VPN is a word for a safe road inside a public road. Think of sending a letter in a box with a lid and a lock, so that nobody can open it. It is not magic, but it is real: the program changes from the outside the internet address that others can see, so they cannot see what you send. It does not fix everything, so ask a parent or the teacher when it helps.

## Phone permissions and the hotspot
Every app you open asks for permissions: camera, microphone, location, photos. The phone asks because the app may want to build something. Check the permissions: a game has no reason to read your contacts, and a notice that always asks for your location is suspicious. Your phone can also become a connection point for a friend; this is called a hotspot and it is safe, because you set the password and nobody else enters without permission.', '- Explain why public Wi-Fi differs from the home network and avoid signing into the bank or email on it.
- Understand what a VPN is as a secure tunnel and when it helps.
- Check app permissions and use the phone''s own hotspot.'),
  ('94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'mk', 'Јавен Wi-Fi и моите податоци', '## Сите се на истата мрежа
Јавен Wi-Fi е секоја мрежа што не е дома: во кафене, во библиотека, во училиште, во трговски центри. Секој може да се поврзе. Разликата е оваа: на домашната мрежа знаеш кој е таму, бидејќи лозинката останува тајна. На јавната мрежа може да има десетки телефони и компјутери, и секој од нив може да се обиде да види што испраќаш. Затоа домашната лозинка е тајна, а во кафенето е исписана на ѕидот.

## Што не се прави на јавен Wi-Fi
На јавна мрежа не се влегува во банката онлајн, не се отвора лична е-пошта и не се внесува никаква лозинка за сметка. Никој не треба да ги чува овие работи во мрежа што не ја контролира. Видеата и игрите се помалку опасни, бидејќи не бараат лозинка. Ако треба да се стори нешто важно, се користи интернетот на телефонот или hotspot-от.

## Безбедниот тунел
VPN е збор за безбеден пат во рамките на јавен пат. Замисли дека праќаш писмо во кутија со капак и брава, што никој не може да ја отвори. Тоа не е магија, но е точно: програмата од надвор ја менува интернет адресата што ја гледат другите, па тие не можат да го видат тоа што го испраќаш. Не решава сè, па прашај родител или наставник кога помага.

## Дозволи на телефонот и hotspot
Секоја апликација што ја отвораш бара дозволи: камера, микрофон, локација, фотографии. Телефонот прашува затоа што апликацијата може да сака да изгради нешто. Провери ги дозволите: играта нема причина да ги чита твоите контакти, а известувањето што секогаш бара локација е сомнеживо. Твојот телефон може да стане и точка за врска за пријателот; тоа се вика hotspot и е безбедно, бидејќи ти го поставуваш кодот и никој друг не влегува без дозвола.', '- Да го објаснуваат зошто јавниот Wi-Fi е различен од домашната мрежа и да ја избегнуваат најавата во банка или е-пошта на него.
- Да разбираат што е VPN како сигурен тунел и кога помага.
- Да ги проверуваат дозволите на апликациите и да го користат сопствениот hotspot на телефонот.'),
  ('0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'sq', 'Bëj një kopje të gjithashë', '## Çfarë është kopja e rezervë
Një kopje e rezervë është thjesht një kopje. Telefoni mban origjinalin, ndërsa kopja ndodhet diku tjetër. Në kopje janë fotot e tua, detyrat e shkollës, mesazhet dhe kontaktet. Nëse telefoni humbet, thyhet apo bëhet reset, nuk nis nga zero. Ndiz një telefon tjetër, riktheje kopjen dhe vazhdo.

## Ku duhet të jetë
Kopja nuk duhet të jetë vetëm në telefon. Nëse telefoni bie në ujë, edhe kopia humbet bashkë me të. Kopja duhet të jetë në një vend tjetër: llogaria cloud e familjes, një disk i vogël që mbahet në shtëpi, ose të dyja. Për 11–14 vjeç, pyet prindin ku do ta bëni dhe shkruaje vendin në një fletore, që të mos harrohet.

## Sa herë dhe si provohet
Për fotot që shtohen çdo ditë, një kopje javore është minimumi i pranueshëm. Detyrat e shkollës duhet ruajtur çdo ditë, kur pajisja është në ngarkim. Kopja bëhet gjithmonë në të njëjtën ditë dhe në të njëjtën kohë, që të mos harrohet. Ajo që ka më shumë rëndësi se sa herë bëhet, është t''i provosh: një herë në muaj hap kopinë dhe kontrollo që fotot e skedarët janë atje. Nëse hapja dështon, provon me një kopje tjetër ose ndryshon vendin e saj. Nëse kopja nuk hapet fare, ajo ekziston vetëm me emër.

## Fshirja nuk është kopje
Kur fshin një mesazh ose një foto për të lëruar hapësirë, po fshin nga telefoni. Kështu nuk ke kopje, ke vetëm pakëz informacion. Nëse më vonë do ta kërkosh atë mesazh, do të duhet të shkosh te njeri tjetër. Prandaj fshirja e rastësisht nuk zëvendëson kopinë: kopja është pikërisht atje ku të duhet të rikthejsh diçka që ke fshirë.', '- Të shpjegojnë çfarë përmban një kopje e rezervë dhe pse nuk mjafton vetëm telefoni.
- Të caktojnë sa herë bëhet kopja dhe ku ruhet ajo.
- Të provojnë një herë në muaj që kopja vërtet funksionon.'),
  ('0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'en', 'I keep a backup', '## What a backup is
A backup is simply a copy. The phone keeps the original, while the copy sits somewhere else. In the copy are your photos, school assignments, messages and contacts. If the phone is lost, broken or reset, you do not start from zero. Switch on another phone, restore the copy and carry on.

## Where it should be
The backup must not be only on the phone. If the phone falls in water, the copy is lost together with it. The copy has to be in another place: the family cloud account, a small disk kept at home, or both. For 11 to 14-year-olds, ask the parent where it will be kept and write the place in a notebook, so it is not forgotten.

## How often and how to test it
For photos that are added every day, a weekly backup is the acceptable minimum. School work should be saved every day. What matters more than how often is testing it: once a month, open the copy and check that the photos and files are there. If the copy does not open, it exists only by name.

## Deleting is not a backup
When you delete a message or a photo to free space, you are deleting from the phone. That way you have no copy, only a little less information. If later you want that message again, you will have to go to someone else. So random deleting does not replace a backup: the copy is exactly where you need it when you want to bring back something you deleted.', '- Explain what a backup contains and why the phone alone is not enough.
- Set how often the backup happens and where it is stored.
- Test once a month that the backup really works.'),
  ('0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'mk', 'Правам резервна копија', '## Што е резервна копија
Резервната копија е едноставно копија. Телефонот го чува оригиналот, а копија се наоѓа некаде друго. Во копија се твоите фотографии, домашното од училиштето, пораките и контактите. Ако телефонот се изгуби, се скрши или се ресетира, не почнуваш од нула. Вклучуваш друг телефон, ја враќаш копијата и продолжуваш.

## Каде треба да биде
Копијата не треба да биде само на телефонот. Ако телефонот падне во вода, и копијата се губи заедно со него. Копијата треба да биде на друго место: облаката сметка на семејството, мал диск што се чува дома, или и двете. За 11–14 годишници, прашајте го родителот каде ќе се чува и запишете го местото во тетратка, за да не се заборави.

## Колку често и како се проверува
За фотографиите што се додаваат секој ден, неделна копија е прифатливиот минимум. Домашното од училиштето треба да се зачува секој ден, кога уредот е на полнење. Копијата се прави секогаш во ист ден и во исто време, за да не се заборави. Тоа што е поважно од тоа колку често се прави е да се провери: еднаш месечно отворете ја копијата и проверете дека фотографиите и датотеките се таму. Ако отварањето не успева, пробајте со друга копија или сменете го местото. Ако копијата воопшто не се отвора, таа постои само по име.

## Бришењето не е копија
Кога бришете порака или фотографија за да ослободите место, бришете од телефонот. Така не имате копија, имате само малку помалку информации. Ако подоцна сакате таа порака, ќе треба да одите кај некој друг. Затоа бришењето на случај не ја заменува копијата: копијата е токму таму каде што ќе ви треба кога ќе сакате да вратите нешто што сте го избриле.', '- Да го објаснуваат што содржи резервната копија и зошто не е доволно само телефонот.
- Да постават колку често се прави копијата и каде се чува.
- Да ја проверуваат еднаш месечно дека копијата навистина работи.'),
  ('c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'sq', 'Çfarë zbulon çdo gjë që bëj', '## Çdo klik lër gjurmë
Çdo herë kur hap një faqe ose shkruan një mesazh, telefoni yt shënon disa gjëra: çfarë kërkove, kur, nga cilën lidhje hyrë dhe çfarë bëre më pas. Këto shënime mbahen në historikun e shfletuesit. Kukitë janë fragmente teksti që faqet ruajnë për t''u kujtuar. Në telefon ekziston edhe një cikël botësor: gjithçka që shkruan të jete, çdo lidhje që hap, çdo vendndodhje që ndan. Askush nuk pyet leje, prandaj pyetja nuk është a më shikon dikush, por kush do ta shohë.

## Çfarë mund të shohë dikush për ty
Reklama është pjesa më e dukshme. Ato shfaqen aty ku ke parë tema që të interesojnë. Pas një kërkimi për lojëra, fillon të të japë reklama për lojëra dhe këpucë. Nga kërkimet, një sistem kupton çfarë të pëlqen. Me vendndodhjen, aplikacioni i hartës di rrugën nga shtëpia te shkolla, ndaj një udhëtim bëhet i deduktueshëm. Askush nuk ka dashur emrin tënd, por njerëzit bëjnë supozime.

## Privatësia si mjekësi
Kontrolli i privatësisë është si mjekësia: diçka që i duhet shëndetit tënd dhe diçka që mund të hiqet përkohësisht. Aplikacioni që kërkoi vendndodhje ka nevojë për të, por nuk e meriton çdo aplikacion. Çdo lejim që jep, çdo kuki që pranon, çdo ndarje vendndodhjeje është një vendim i vogël. Mund t''i shohësh këto vendime një nga një, t''i heqësh atë që s''të duhet dhe t''i lësh atë që duhet vetëm aty ku nevojitet.

## Pse fshirja e historikut nuk mjafton
Kur mban gisht mbi mos mërgo ose fshin historikun, duket sikur gjërat ikën. Në të vërtetë, disa janë ruajtur tashmë te disa serverë ose janë përdorur për të ndërtuar një model të asaj që të intereson. Fshirja nuk mbulon asgjë, thjesht heq një gjurmë nga shumë. Në një shembull praktik, një nxënëse 13 vjeç kupton se vendndodhja ishte gjithmonë aktive. Ajo kërkoi leje vendndodhjeje vetëm për një udhëtim me autobus, ndërroi cilësinë në përdor gjatë kërkimit dhe të tjerat pushuan t''i kërkonte.', '- Të shpjegojnë se çfarë regjistron çdo klik, kërkim dhe ndarje vendndodhjeje në telefon.
- Të dallojnë çfarë mund të shohë dikush për to, si reklama, kërkime dhe vendndodhje.
- Të menaxhojnë lejet e aplikacioneve si vendime të vogla që mund t''i rishikrojnë.'),
  ('c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'en', 'What every action reveals', '## Every click leaves a trace
Every time you open a page or write a message, your phone notes a few things: what you searched, when, which link you came from and what you did next. They stay in the browser history. Cookies are small pieces of text sites keep to remember you. A phone also has a world cycle: everything you write, every link you open, every location you share. Nobody asked for permission, so the question is not whether someone is watching, but who will get to see it.

## What someone could see about you
Advertising is the most visible part. Ads appear where you have shown interest. After one search for games, ads about games and trainers follow you. Your searches let a system work out what you like. With location, a maps app knows the route from home to school, so an ordinary trip becomes guessable. Nobody asked your name, but that does not stop people from guessing.

## Privacy as medicine
Privacy control is like medicine: something your body needs, and something you can put aside for a while. The app that asked for location has a reason to have it, but not every app deserves it. Every permission, every cookie and every shared location is a small decision. You can look at those decisions one by one, remove what you do not need and keep only what is truly useful.

## Why deleting the history is not enough
When you tap do not track or clear the history, the traces look like they disappear. In reality, some are stored on other servers or used to build a model of what you like. Clearing hides nothing, it removes one trace among many. In a practical example, a 13-year-old student finds her location was always on. She asked for location access only for one bus trip, switched the setting to use while searching, and other apps stopped asking.', '- Explain what every click, search and shared location records on a phone.
- Tell what someone could see about you, such as ads, searches and location.
- Manage app permissions as small decisions you can review one by one.'),
  ('c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'mk', 'Што открива секој чекор', '## Секој клик остава трага
Секој пат кога отвораш страница или пишуваш порака, телефонот бележи неколку работи: што си барал, кога, од која врска си влегол и што си направил потоа. Тие остануваат во историјата на прелистувачот. Колачиња се мали парчиња текст што сајтовите ги чуваат за да те паметат. Телефонот има и свој светски циклус: сè што пишуваш, секоја врска што ја отвораш, секоја споделена локација. Никој не побара дозвола, па прашањето не е дали ме гледа некој, туку кој ќе го види.

## Што може да види некој за тебе
Рекламите се највидливиот дел. Тие се појавуваат таму каде што си покажал интерес. По едно пребарување за игри, рекламите за игри и патики почнуваат да те следат. Од пребарувањето, системот може да разбере што ти се допаѓа. Со локацијата, апликацијата за карти го зна патот од водата до училиштето, па патувањето станува предвидиво. Никој не го побара името ти, но тоа не ги спречува луѓето да погодат.

## Приватноста како лек
Контролата на приватноста е како лек: нешто што му треба на твоето тело и нешто што може привремено да се стави настрана. Апликацијата што побара локација има вистинска причина за тоа, но не секоја инсталирана апликација го заслужува. Секое дозволување, секој колач и секоја споделена локација е мала одлука. Можеш да ги видиш тие одлуки една по една, да ги отстраниш оние што не ти се потребни и да ги оставиш само каде што се корисни.

## Зошто бришењето на историјата не е доволно
Кога ќе допреш не следи или ќе избришеш историја, изгледа дека трагите исчезнуваат. Во реалност, дел веќе се зачувани кај други сервери или се користеле за модел на тоа што ти се допаѓа. Бришењето не крие ништо, само отстранува еден траг. Во практичен пример, ученичка на 13 години сфати дека локацијата била секогаш вклучена. Та побарала пристап до локацијата само за едно патување со автобус, ја сменила поставката во користи при пребарување и другите апликации престанаа да бараат.', '- Да го објаснат што запишува секој клик, пребарување и споделена локација на телефонот.
- Да кажат што може да види некој за нив, како реклами, пребарувања и локација.
- Да ги управуваат дозволите на апликациите како мали одлуки што може да ги прегледаат една по една.'),
  ('6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'sq', 'Dikush mund të imitojë', '## Imitimi i identitetit
Nëse ke foto, emër ose video që përdoren në një llogari, ato janë materiale me të cilat mund të ndërtohet një kopje. Dikush mund të marrë emrin tënd, të vendosë foton tënde si vizatim dhe të shkruajë në emrin tënd. Kështu del një version i ri dhe i bindshëm i jote, që bën njerëzit të besojnë se po flet me ty. Imitimi rrallë është i plotë, prandaj gabimet e vogla bëjnë punë: emra që nuk përputhen, ngjyra të ndryshme, foto e vjetër.

## Kur dikush merr llogarinë tënde
Nëse dikush ka hyrë në llogarinë tënde, ai ka parë mesazhet, ka shkuar në emrin tënd dhe ka postuar për ty. Disa platforma dërgojnë një njoftim kur hyrja vjen nga një pajisje e re. Ai njoftim është ndihmë: të lejon të gjesh menjëherë çfarë po ndodh. Kush ka qenë ka më pak rëndësi se sa shpejt ta shohësh dhe ta ndalosh.

## Kontrolli i identitetit
Verifikimi në dy hapa është kontrolli më i thjeshtë dhe më i fuqishëm. Përveç fjalëkalimit, hyrja kërkon edhe një kod që vjen nga telefoni ose aplikacioni. Edhe nëse dikush e ka fjalëkalimin, pa kodin e dytë nuk hyn. Së dytë, merr një pajisje të besuar që e di gjithmonë se ti je ti: telefoni yt, ku gjithmonë mund të zbresësh një kod. Kur merr mesazh që pretendon se vjen nga dikush që të njeh, kontrollo përmes një kanali tjetër: numrin që e ke ruajtur, jo atë që vjen në mesazh.

## Shenjat e imitimit të thjeshtë
Shenjat më të zakonshme janë kërkesa për para, kërkesa për të ndryshuar emrin e bankës dhe mënyra e shkruar. Shkruarja tregon shumë: një imitim shkruan gjithnjë me shkronja të mëdha, shton shumë pikë dhe përballon gabimeve që i takojnë vetëm atij. Edhe kur imitimi është i mirë, mesazhi qëndron jashtë pritshëmërisë: nxit të veprim të shpejtë, të ndajë kod, të mos thuaj askujt. Një mik i vërtetë nuk ka nxitje për ta mbajtur sekret.', '- Të shpjegojnë si mund të ndërtohet një imitim i identitetit nga fotot, emri dhe videot.
- Të kuptojnë çfarë ndodh kur dikush merr llogarinë tënde dhe si ta ndalesh.
- Të përdorin verifikimin në dy hapa dhe një pajisje të besuar për të kontrolluar identitetin.'),
  ('6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'en', 'Someone can pretend to be me', '## Imitating an identity
If you have a photo, a name or a video used on an account, those are materials someone can use to build a copy. A person can take your name, put your photo as the picture and write under your name. The result is a new and convincing version of you, which makes people believe they are talking to you. An imitation is rarely perfect, so small mistakes do the work: names that do not match, different colours, a photo that looks old.

## When someone takes your account
If someone has got into your account, they have read the messages, written in your name and posted for you. Some platforms send a notification when a login comes from a new device. That notification helps, because it lets you see at once what is happening. Who it was matters less than how fast you see it and stop it.

## Identity control
Two-step verification is the simplest and strongest control. Besides the password, the login asks for a code that arrives on the phone or in an app. Even if someone has the password, without the second code they get no further. Second, keep one trusted device that always knows you are you: your phone, where you can pull up a code. When a message claims to come from someone you know, check through another channel, using the number you already have, not the one in the message.

## Signs of a simple imitation
The most common signs are a request for money, a request to change the bank account name, and the way the writing looks. Writing gives a lot away: an imitation writes everything in capital letters, adds too many dots and makes the mistakes of the real person. Even a good imitation stays outside normal expectations: it pushes for fast action, asks for a code, asks you to tell nobody. A real friend has no rush to keep it secret.', '- Explain how an imitation of an identity can be built from photos, a name and videos.
- Understand what happens when someone takes over your account and how to stop it.
- Use two-step verification and one trusted device to keep control of your identity.'),
  ('6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'mk', 'Некој може да се претвори дека е јас', '## Имитирање на идентитетот
Ако имаш фотографија, име или видео што се користи на профил, тие се материјали со кои може да се изгради копија. Некој може да го земе твоето име, да ја стави твојата фотографија како слика и да пишува во твоето име. Така се добива нова и убедувачка верзија на тебе, така што луѓето веруваат дека зборуваат со тебе. Имитацијата речиси никогаш не е совршена, па малите грешки ја вршат работата: име што не се совпаѓа, други бои, фотографија што изгледа стара.

## Кога некој ја зема твојата сметка
Ако некој влегол во твојата сметка, тој ги прочитал пораките, пишувал во твоето име и објавувал за тебе. Некои платформи испраќаат известување кога најавата доаѓа од нов уред. Тоа известување е помош, бидејќи ти овозможува веднаш да видиш што се случува. Кој е поточно не е толку важно како тоа што ќе го видиш брзо и ќе го запреш.

## Контрола на идентитетот
Двостепената проверка е наједноставната и најсилната контрола. Освен лозинката, најавата бара и код што пристигнува на телефон или во апликација. Дури и ако некој ја има лозинката, без вториот код не може понатаму. Второ, чувај еден доверлив уред кој секогаш зна дека си ти: твојот телефон, каде секогаш може да извлечеш код. Кога добиваш порака што се претставува дека доаѓа од некој кого го познаваш, провери преку друг канал, со бројот што веќе го имаш, а не со оној што доаѓа во пораката.

## Знаци на едноставна имитација
Најчестите знаци се барањето за пари, барањето да се промени името на банковната сметка и начинот на пишување. Пишувањето открива многу: имитацијата пишува со големи букви, додава премногу точки и прави грешки што му припаѓаат само на вистинскиот човек. Дури и добрата имитација останува надвор од нормалното: го брза да се делува, бара код, бара да не се каже на никој. Вистинскиот пријател нема брзина да ја чува тајната.', '- Да го објаснат како може да се изгради имитација на идентитетот од фотографиите, името и видеата.
- Да разберат што се случува кога некој ја зема твојата сметка и како да се запре.
- Да ја користат двостепената проверка и еден доверлив уред за да го контролираат идентитетот.'),
  ('9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'sq', 'Kujt t''i flas kur më duhet ndihmë', '## Kush është njeriu i parë
Zinxhiri i ndihmës ka një rend: prindi ose kujdesi yt, mësuesi ose ndonjë i rritur i besuar, organizata që ka krijuar llogarinë dhe autoriteti për fëmijë në vendin ku jeton. Nëse rreziku është i madh dhe nuk mund të presësh përgjigje, mund të shkosh te një autoritet i rritur që punon me fëmijë. Rendi nuk është hierarki i detyrës, por rregull i thjeshtë: më afër fillon, më shpejt arrin.

## Si thua se të duhet ndihmë
Fjalët e para nuk kanë nevojë të jenë të përshtatshme. Jam i shqetësuar ose nuk e di se çfarë të bëj janë mjaftueshëm. Një i rritur që dëgjon jam i shqetësuar e dëgjon, ndërsa ai që preton të gjitha të thuhen saktë mund të hesht. Prandaj është mirë të kemi një fjalë të thjeshtë të paracaktuar që tregon se diçka nuk shkon, dhe ta përsërisim në çdo rast.

## Çfarë ndodh pas raportimit
Pas raportimit diçka ndodh gjithmonë: prindi ose mësuesi e dëgjon, kontrollon çfarë ndodhi dhe vendos çfarë të ndërmerrë. Askush nuk i heq të drejtat fëmijës për shkak të raportimit. Nuk ka penalizim për të qenë i qetë, sepse fëmija që fshihet ka më shumë gjëra për të fshehur. Prandaj raportimi nuk është ngritje e problemit, por fillim i zgjidhjes së tij.

## Kërkimi i ndihmës nuk është tradhti
Ndonjëherë fëmija mendon se duke thënë e kam bërë një gabim do t''i turpërojë veten ose familjen. Nuk është kështu. Është e vërtetë që ka bërë gabim, por është edhe më e rëndësishme të jetë i sigurt. Kur dikush dëgjon këtë fjalë, e kupton se diçka ka ndodhur dhe se fëmija ka nevojë të ndihmë, jo të akuzë. Kërkimi i ndihmës është shenjë force, jo dështim.', '- Të njohin rendin e zinxhirit të ndihmës dhe të zgjedhin personin e parë të duhur.
- Të përdorin fjalë të thjeshta për të thënë se janë të shqetësuar ose nuk e dinë çfarë të bëjnë.
- Të kuptojnë se çfarë ndodh pas raportimit dhe pse kërkimi i ndihmës nuk është tradhti.'),
  ('9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'en', 'Who I talk to when I need help', '## Who is the first person
The help chain has an order: a parent or carer, a teacher or a trusted adult, the organisation that created the account, and the child protection authority in the country where you live. If the risk is big and you cannot wait for an answer, you can go to an adult authority that works with children. The order is not a hierarchy of duties, it is a simple rule: the closer person starts first, the faster help arrives.

## How you say you need help
The first words do not have to be perfect. I am worried or I do not know what to do are enough. An adult who hears I am worried listens, while an adult waiting for everything to be said perfectly may stay silent. That is why it is good to have one simple default phrase that signals something is wrong, and to repeat it every time.

## What happens after you report
After a report something always happens: the parent or teacher listens, checks what happened and decides what to do. Nobody takes away the rights of the child because of the report. There is no penalty for being upset, because a child who hides has more to hide. A report is therefore not the start of trouble, it is the start of solving it.

## Asking for help is not betrayal
Sometimes a child thinks that saying I made a mistake will disappoint the family. It does not. It is true that a mistake was made, but it matters even more to be safe. When someone hears this sentence, they understand that something happened and that the child needs help, not an accusation. Asking for help is a sign of strength, not failure.', '- Know the order of the help chain and pick the right first person.
- Use simple words to say that you are worried or that you do not know what to do.
- Understand what happens after a report and why asking for help is not betrayal.'),
  ('9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'mk', 'На кого се обраќам кога ми треба помош', '## Кој е првиот човек
Ланецот на помошта има ред: родител или старател, наставник или доверлив возрасен, организацијата што ја создала сметката и орган за заштита на деца во земјата каде што живееш. Ако ризикот е голем и не можеш да чекаш одговор, можеш да одиш кај возрасен орган кој работи со деца. Редот не е хиерархија на должностите, тоа е едноставно правило: поблискиот започнува прв, поскоро пристига помошта.

## Како се кажува дека ти треба помош
Првите зборови не мора да бидат совршени. Се плашам или не знам што да направа се доволни. Возрасен што го слуша се плашам навистина слуша, додека возрасен што чека сè да биде кажано совршено, може да остане тивок. Затоа е добро да имаме една едноставна фраза што означува дека нешто не е во ред, и да ја повторуваме секој пат.

## Што се случува по пријавата
По пријавата секогаш нешто се случува: родителот или наставникот слуша, проверува што се случило и одлучува што да преземе. Никој не ги одзема правата на детето затоа што пријавило. Нема казна за тоа што си загрижен, бидејќи детето што се крие има повеќе работи за криење. Затоа пријавата не е почеток на проблем, туку почеток на неговото решавање.

## Барањето помош не е предателство
Понекогаш детето мисли дека со речењето направив грешка ќе разочара семејството. Тоа не е така. Тоа е точно што направило грешка, но уште поважно е да биде безбедно. Кога некој го слуша ова речение, разбира дека нешто се случило и дека детето му треба помош, а не обвинување. Барањето помош е знак на храброст, а не на неуспех.', '- Да го знаат редот на ланецот на помошта и да го изберат вистинскиот прв човек.
- Да користат едноставни зборови за да кажат дека се загрижени или дека не знаат што да направат.
- Да разберат што се случува по пријавата и зошто барањето помош не е предателство.'),
  ('e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'sq', 'Rrjetet sociale: kujt i ndryshon', '## Tre audienca në një ekran
Në një rrjet social nuk ekziston vetëm një publik. Ekzistojnë të paktën tre: publiku, miqtë dhe njerëzit që ndiqesh. Publicit i shikon të gjitha postet, miqtë shohin shumicën, ndjekësit shohin vetëm atë që vendos t''u tregonjesh. Dallimi nuk është teknik, por është vendim: çfarë zgjedh të shfaqet dhe kujt i drejtohet.

## Çfarë sheh ti dhe çfarë sheh një tjetër
Profili yt nuk duket njësoj për çdo kërkues. Nëse llogaria jote është private, shumica e njerëzve nuk e shohin fare, por njerëzit që ke përshkruar mund ta shohin. Edhe brenda një rrjeti ka ndryshime: një shok i vjetër mund të shohë postet nga vitet e para, ndërsa një i panjohur sheh vetëm atë që ke vendosur të jetë publike.

## Privatja nuk bën gjithçka të padukshme
Edhe kur llogaria është private, disa gjëra mbeten të dukshme: emri i profilit, lista e kontakteve, postet që ndan me dikë dhe reagimet e tua. Një post i ri i shpejtë mund të dalë jashtë rrethit që e ke menduar. Prandaj pyetja e mirë nuk është a jam i fshehur, por kush do ta shohë këtë gjë dhe kur.

## Posti i shpejtë dhe moderimi i platformës
Platforma nuk i shikon çdo mesazh për nevojat e tua, por ka administratorë që kontrollojnë cilësinë. Ata heqin postet që shkelojnë rregullat, si përmbajtje që dëmton të tjerët ose llogari të rreme. Kjo kontroll është i kufizuar: nuk e zgjidh çdo problem dhe nuk vepron menjëherë. Prandaj edhe një post që ti e sheh mund të ketë qenë hequr më pas nga një vendim i administratorit.', '- Të dallojnë tre audiencat e një rrjeti social: publikun, miqtë dhe njerëzit që ndiqesh.
- Të kuptojnë se çfarë mbzet të dukshme edhe kur llogaria është private.
- Të njohin se ku ndodh moderimi i platformës dhe çfarë kufizime ka ai.'),
  ('e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'en', 'Social networks: what is different', '## Three audiences on one screen
A social network does not have only one audience. There are at least three: the public, your friends and the people you follow. The public sees all your posts, friends see most of them, and followers see only what you decide to show. The difference is not technical, it is a decision: what you choose to display and who it is aimed at.

## What you see and what someone else sees
Your profile does not look the same for everyone who looks for it. If your account is private, most people cannot see it at all, but the people you added can. Even inside one network there are differences: an old friend may see posts from the first years, while a stranger sees only what you chose to leave public.

## A private account is not invisible
Even when the account is private, some things stay visible: the profile name, the contact list, posts you share with someone and your reactions. A quick new post can land outside the circle you imagined. So the good question is not whether you are hidden, but who will see this and when.

## The quick post and platform moderation
The platform does not read every message for your needs, but it has administrators who check quality. They remove posts that break the rules, such as content that harms others or fake accounts. This control has limits: it does not solve every problem and it does not act at once. So even a post you have seen may have been removed later by an administrator decision.', '- Tell apart the three audiences of a social network: the public, friends and the people you follow.
- Understand what stays visible even when an account is private.
- Know where platform moderation happens and what limits it has.'),
  ('e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'mk', 'Социјалните мрежи: што е поинаква', '## Три публики на еден екран
Во социјалната мрежа не постои само една публика. Постојат барем три: публиката, пријателите и луѓето што ги следиш. Публиката ги гледа сите твои објави, пријателите гледаат повеќето, а следените гледаат само тоа што одлучуваш да им покажеш. Разликата не е техничка, туку е одлука: што избираш да се прикаже и на кого се насочува.

## Што гледаш ти и што гледа друг
Твојот профил не изгледа исто за секој кој го бара. Ако сметката ти е приватна, повеќето луѓе воопшто не го гледаат, но оние што си ги додал можат да го видат. Дури и во една мрежа има разлики: стар пријател може да ги види објавите од првите години, а непознато лице гледа само тоа што си го оставил како јавно.

## Приватноста не прави сè невидливо
Дури и кога сметката е приватна, некои работи остануваат видливи: името на профилот, листата на контакти, објавите што ги споделуваш со некој и твоите реакции. Една нова објава може да излезе надвор од кругот што си го замислил. Затоа доброто прашање не е сум ли скриен, туку кој ќе го види ова и кога.

## Брзата објава и модерирањето на платформата
Платформата не го гледа секој порака за твои потреби, но има администратори што ја следат квалитетот. Тие ги отстрануваат објавите што ги прекршуваат правилата, како содржина што му штети на друг или лажни сметки. Така контролата е ограничена: не решава секој проблем и не дејствува веднаш. Затоа и објава што ја гледаш ти можеби подоцна била отстранена со одлука на администратор.', '- Да ги разликуваат трите публики на една социјална мрежа: публиката, пријателите и луѓето што ги следиш.
- Да разберат што останува видливо дури и кога сметката е приватна.
- Да знаат каде се случува модерирањето на платформата и какви се неговите ограничувања.'),
  ('78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'sq', 'Reputacioni im dixhital', '## Çfarë mendojnë të tjerët kur të shohin
Profili jep vendime mbi ty. Fotot, biografia, postet e vjetra dhe emri i shfaqur janë tria e katërta sinjali që marrin rreth jush. Njerëzit shohin shpejt dhe plotësojnë heshtjen me mendje të tyre. Prandaj një foto e rastësishme në një post të vjetër mund të thotë më shumë se dhjetë postet e fundit.

## Postet nuk zhvilen njësoj
Posti nuk zhvillet njësoj si një bisedë. Ai mbetet aty ku është postuar, i dukshëm për kohë të gjatë, dhe mund të rishfaqet me një kërkim të thjeshtë. Kur dikush hap një post të vjetër, sheh atë që ke shkruar atëherë, me atë ton. Prandaj një post i nxjerrë në humor në një grup, edhe nëse e fshin më vonë, mund të ketë qenë ruajtur diku.

## Kush mund ta shohë
Një pjesë e vogël e njerëzve që të shohin tani mund të shohin edhe dhjetë vjet më vonë. Mësuesi që kontrollon një punë, prind i shokut, ose punëdhënës i ardhshëm. Prandaj pyetja e dobishme nuk është kush po më shikon sot, por çfarë do të duket ky vendim njëzet vite më vonë.

## Identiteti i qëndrueshëm
Ndërtimi i reputacionit nuk është fshehja e gjërave të rënda. Është zgjedhja e një versioni të qëndrueshëm dhe të sinqertë të vetes, ku ajo që shkruan për të tjerët përputhet me atë që bën kur askush nuk shikon. Sinqeriteti nuk do të thotë të shkruash vetëm gjëra të mira, por të mos shkruaj gjëra që nuk do t''i thoje me zë.', '- Të kuptojnë se çfarë kuptojnë të tjerët nga foto, biografia dhe postet e vjetra.
- Të shpjegojnë pse postet nuk zhvilen njësoj dhe pse mund të rishfaqen.
- Të ndërtojnë një identitet të qëndrueshëm dhe të sinqertë në profilin e tyre.'),
  ('78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'en', 'My digital reputation', '## What other people think when they see you
A profile gives away decisions about you. The photos, the bio, the old posts and the displayed name are the first signals people read. The order of those signals matters too: the name is read first, then the picture, and only afterwards the words in the bio. People look fast and fill the silence with their own assumptions. So one accidental photo in an old post can say more than ten recent posts.

## Posts do not fade the same way
A post does not fade like a conversation. It stays where it was published, visible for a long time, and it can show up again with a simple search. When someone opens an old post, they see what you wrote then, in that tone. So a joke post in a group, even if you delete it later, may already have been saved somewhere.

## Who can see it
A small part of the people who see you now may see you in ten years as well. A teacher checking a piece of homework, the parent of a classmate, or a future employer. So the useful question is not who is looking today, but what this decision will look like in ten years.

## A steady identity
Building a reputation is not hiding the heavy things. It is choosing a steady and honest version of yourself, where what you write about others matches what you do when nobody watches. A steady identity is built slowly, with small consistent choices, and it is much easier to keep than to rebuild. Honesty does not mean writing only nice things, but not writing things you would not say out loud.', '- Understand what other people read from photos, the bio and old posts.
- Explain why posts do not fade the same way and why they can show up again.
- Build a steady and honest identity in their own profile.'),
  ('78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'mk', 'Мојата дигитална репутација', '## Што мислат другите кога те гледаат
Профилот дава одлуки за тебе. Фотографиите, биографијата, старите објави и прикажаното име се првите сигнали што луѓето ги читаат. Редот на тие сигнали е важен: прво се чита името, потоа фотографијата, а на крај само зборовите во биографијата. Луѓето гледаат брзо и ја пополнуваат тишината со сопствени претпоставки. Затоа една случајна фотографија во стара објава може да значи повеќе од десет нови објави.

## Објавите не избледнуваат еднакво
Објавата не избледнува како разговор. Таа останува таму каде што е објавена, видлива подолго време, и може повторно да се појави со едноставно пребарување. Кога некој ќе отвори стара објава, гледа што си пишувал тогаш, со тој тон. Затоа објава извлечена за шега во група, дури и ако подоцна ја избришеш, можеби веќе била зачувана некаде.

## Кој може да го види
Мал дел од луѓето што те гледаат сега може да те гледаат и десет години подоцна. Наставникот што ја проверува задачата, родителот на другарникот, или идниот работодавач. Затоа корисното прашање не е кој ме гледа денес, туку како ќе изгледа оваа одлука за десет години.

## Трајниот идентитет
Градењето на репутација не е криењето на тешките работи. Тоа е избирањето на трајна и искрена верзија на себе си, каде тоа што го пишуваш за другите се совпаѓа со тоа што го правиш кога никој не гледа. Трајниот идентитет се гради бавно, со мали но постојани одлуки, и е полесно да се одржи отколку да се изгради. Искреноста не значи да пишуваш само убати работи, туку да не пишуваш работи што не би ги рекол наглас.', '- Да разберат што читаат другите од фотографиите, биографијата и старите објави.
- Да го објаснат зошто објавите не избледнуваат еднакво и зошто можат повторно да се појават.
- Да изградат траен и искрен идентитет во својот профил.'),
  ('76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'sq', 'Gjuha në linë', '## Ekrani nuk e ka tonin e fjalës
Në ekran nuk dëgjon zëri, prandaj fjalët marrin tonin e vet. Një shkrokje e shpejtë që në klasë do tingëllonte thjesht, në ekran lexohet si fushatë. Shkronja e shpejtë, mungesa e pikës dhe shkurtesat e bëjnë mesazhin të duket i ftohtë ose i mërzitshëm. Shkaku nuk është përmbajtja, por humbja e tingullit të zërit.

## Ironia është e rrezikshme në tekst
Sarcma dhe ironia varen nga toni, nga pauzat dhe nga shikimi i fytyrës. Në tekst, shenja e vetme që mbetet është pika. Një përgjigje që ti e ke dashur si zbulojse mund të lexohet si akuzë nga dikush tjetër. Nëse shkrimi është i rëndë, ai nuk është vetëm i pakuptueshëm, por mund të dëmtojë marrëdhëniet.

## Fjalët mbeten
Gjërat që thuhen në internet nuk zhvilen njësoj si të thuara me gojë. Ekranet e ruajtura, fotot e ekraneve dhe mesazhet e kopiuara qëndrojnë jashtë kontrollit tënd. Askush nuk ka nevojë të ruajë çdo post, sepse nëse dikush dëshiron ta ketë, ai e ka. Kjo nuk do të thotë të mos shkruash, por do të thotë të shkruash vetëm gjëra që do t''i thuash me zë.

## Përgjegjësia e fjalës
Nëse fjala e shkruar godet dikë, njeriu goditet po ashtu. Nuk ka rëndësi që ishte vetëm një ekran dhe vetëm një post; njeriu që lexoi nuk e ndarë nga pjesa e tij e jetës. Në vend të përsëritjes, ekzistojnë dy veprime: të raportosh përmbajtjen që dëmton dhe të mos ta shpërndash më tej. Kur shohim diçka që dëmton dikë, heshtja nuk është neutralitet, por vendim.', '- Të kuptojnë pse toni i shkruar në ekran nuk është njësoj me tonin e folur.
- Të shpjegojnë pse fjalët e shkruara mbaten dhe kush mund t''i shohë.
- Të veprojnë me raportim dhe pa përsëritje kur shohin gjë që dëmton dikë.'),
  ('76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'en', 'Language online', '## The screen has no voice
On a screen there is no voice, so words take on a tone of their own. A quick line that would sound normal in class can read as rude online. Fast typing, missing punctuation and shortened words make a message look cold or annoying. The cause is not the content, it is the missing voice.

## Irony is risky in writing
Sarcasm and irony depend on tone, pauses and facial expression. In writing, the only sign left is the full stop. A reply you meant as a joke can be read as an accusation by someone else. If the writing is harsh, it is not only unclear, it can damage relationships.

## Words stay
The things said online do not fade like things said out loud. Saved screenshots, photos of screens and copied messages stay outside your control. Nobody needs to keep every post, because if someone wants to have it, they have it. That does not mean you should not write, it means writing only what you would say out loud.

## The responsibility of the word
If a written word hurts someone, that person is hurt just the same. It does not matter that it was only a screen and only one post; the person who read it does not separate it from their own life. Instead of repeating it, two actions exist: report the content that harms and do not spread it further. When we see something that harms someone, silence is not neutrality, it is a decision.', '- Understand why a written tone on a screen is not the same as a spoken tone.
- Explain why written words stay and who can see them.
- Act with a report and without repeating when they see something that harms someone.'),
  ('76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'mk', 'Јазикот онлајн', '## Екранот го нема тонот на гласот
На екранот не се слуша гласот, па зборовите добиваат сопствен тон. Една брза напишана реплика што во клас би звучела обично, на екранот се чита како зафатност. Брзото пишување, изостанувањето точка и скратениците го прават пораката да изгледа студено или раздразнето. Причината не е содржината, туку изгубениот глас. Истата реплика, изговорена гласно, ќе звучеше поинаква.

## Иронијата во текстот е опасна
Сарказмот и иронијата зависат од тонот, паузите и изразот на лицето. Во текстот, единствениот знак што останува е точката. Одговор што го сакаше како откритие некој друг може да го прочита како обвинување. Затоа иронично напишаната реплика може да остане со месеци како доказ дека си бил непатичен. Ако пишувањето е тешко, тоа не е само неразбирливо, туку може да ги повреди односите.

## Зборовите остануваат
Работите што се кажани на интернет не избледнуваат како кажаните усно. Зачуваните екрани, фотографиите од екрани и копираните пораки остануваат надвор од твојата контрола. Никој не мора да зачува секоја објава, бидејќи ако некој сака да ја има, ја има. Тоа не значи да не пишуваш, туку да пишуваш само работи што би ги рекол наглас.

## Одговорноста на зборот
Ако напишаниот збор го погодува некој, тој се погодува исто така. Нема значење што било само екран и само една објава; човекот што го прочита не го дели од својот дел од животот. Наместо повторување, постојат две постапки: да ја пријавиш содржината што му штети и да не ја шириш понатаму. Кога гледаме нешто што му штети на некој, тишината не е неутралност, туку одлука.', '- Да разберат зошто тонот на пишување на екранот не е ист како тонот на говорење.
- Да го објаснат зошто напишаните зборови остануваат и кој може да ги види.
- Да постапуваат со пријава и без повторување кога гледаат нешто што му штети на некој.')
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
  ('f827e766-fb8f-582d-86fd-3310365b1809'::uuid, 'acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'scenario', 1, 10),
  ('f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, 'acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'single', 2, 10),
  ('5c043c1d-7d0e-5f02-ab97-56374d0a12c1'::uuid, 'acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'true_false', 3, 10),
  ('7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, 'acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'multi', 4, 10),
  ('cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, 'acd07d50-9004-5613-b119-d93a5846709f'::uuid, 'single', 5, 10),
  ('edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, '7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'scenario', 1, 10),
  ('53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, '7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'single', 2, 10),
  ('44469b61-d67b-51f2-a175-8690bfe52e7e'::uuid, '7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'true_false', 3, 10),
  ('d3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, '7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'multi', 4, 10),
  ('8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, '7d2362e4-1da5-5913-8a41-3bed8ebd408e'::uuid, 'single', 5, 10),
  ('7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, '735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'scenario', 1, 10),
  ('f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, '735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'single', 2, 10),
  ('71cf0c56-2126-58d3-87d4-f450abd8f210'::uuid, '735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'true_false', 3, 10),
  ('08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, '735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'multi', 4, 10),
  ('b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, '735906ca-d211-5737-ae7c-753e95b6a098'::uuid, 'single', 5, 10),
  ('08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, '89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'scenario', 1, 10),
  ('c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, '89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'single', 2, 10),
  ('ccb7a34e-9e40-5a61-9d42-8efd0c697372'::uuid, '89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'true_false', 3, 10),
  ('d18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, '89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'multi', 4, 10),
  ('fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, '89bd4ced-1944-5c80-a245-9155ba1e1900'::uuid, 'single', 5, 10),
  ('9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, '94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'scenario', 1, 10),
  ('b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, '94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'single', 2, 10),
  ('38e79e7f-bca7-5898-961d-b3ab9a399999'::uuid, '94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'true_false', 3, 10),
  ('23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, '94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'multi', 4, 10),
  ('1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, '94833bca-d37b-57ca-949a-5a9a64c2fb97'::uuid, 'single', 5, 10),
  ('a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, '0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'scenario', 1, 10),
  ('3ae02e08-f216-53ff-b700-1228de65588b'::uuid, '0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'single', 2, 10),
  ('95890925-8518-58a2-a019-fe9cf3f8115d'::uuid, '0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'true_false', 3, 10),
  ('54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, '0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'multi', 4, 10),
  ('7e632873-c744-56d1-8e14-2490f2404926'::uuid, '0431b3db-ea2a-52d1-bcbd-df7e11f8f579'::uuid, 'single', 5, 10),
  ('81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, 'c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'scenario', 1, 10),
  ('ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, 'c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'single', 2, 10),
  ('50b650c3-ad74-517c-ab2f-f60d70e067ab'::uuid, 'c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'true_false', 3, 10),
  ('af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, 'c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'multi', 4, 10),
  ('be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, 'c389b637-a75b-5c78-bb05-25324afbdbe7'::uuid, 'single', 5, 10),
  ('45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, '6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'scenario', 1, 10),
  ('96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, '6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'single', 2, 10),
  ('dbff2fa7-fc59-5cf3-840f-bab411acb456'::uuid, '6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'true_false', 3, 10),
  ('5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, '6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'multi', 4, 10),
  ('01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, '6490123c-aa50-5f8c-8d9b-99aa30fcc179'::uuid, 'single', 5, 10),
  ('f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, '9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'scenario', 1, 10),
  ('988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, '9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'single', 2, 10),
  ('f917b2d0-3d4d-51d3-8055-0086158e451e'::uuid, '9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'true_false', 3, 10),
  ('5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, '9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'multi', 4, 10),
  ('a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, '9c3545f6-8c3b-5075-ab36-1b3b1a466a99'::uuid, 'single', 5, 10),
  ('1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, 'e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'scenario', 1, 10),
  ('31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, 'e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'single', 2, 10),
  ('61e9db47-7091-594c-a2a5-cbfd18c1578b'::uuid, 'e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'true_false', 3, 10),
  ('f48327fa-a403-5f7e-b798-00d90056d150'::uuid, 'e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'multi', 4, 10),
  ('e043c395-09db-5608-9360-9997527362fe'::uuid, 'e6b66c19-00ab-5897-99f1-407511b281fc'::uuid, 'single', 5, 10),
  ('2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, '78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'scenario', 1, 10),
  ('e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, '78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'single', 2, 10),
  ('59d5ea85-2209-5bb2-a7cc-7ad44adf0824'::uuid, '78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'true_false', 3, 10),
  ('2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, '78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'multi', 4, 10),
  ('abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, '78e72311-4e22-5c12-8c69-f80d3f050dd2'::uuid, 'single', 5, 10),
  ('befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, '76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'scenario', 1, 10),
  ('11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, '76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'single', 2, 10),
  ('9d705cc2-09bf-551f-b296-75f3f283a87b'::uuid, '76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'true_false', 3, 10),
  ('83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, '76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'multi', 4, 10),
  ('df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, '76e2fbf3-3133-5bac-b413-a469cb01a136'::uuid, 'single', 5, 10)
) as v(id, lesson_id, type, sort_order, points)
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ quiz_question_translations
insert into public.quiz_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('f827e766-fb8f-582d-86fd-3310365b1809'::uuid, 'sq', 'Sara merr mesazh nga një përdorues i panjohur që thotë se ka një bursë për nxënësit dhe kërkon numrin e telefonit. Çfarë duhet bërë?', 'Mesazhi ka një logo që i ngjan shkollës dhe emrin e një nxënësi që Sara nuk e njeh.', 'Një mesazh mashtrues nuk merret me besim. Ku gjendet: kush mund të shkruajë çdo kush.'),
  ('f827e766-fb8f-582d-86fd-3310365b1809'::uuid, 'en', 'Sara gets a message from an unknown account saying there is a scholarship for students and asking for a phone number. What should be done?', 'The message carries a logo that resembles the school and the name of a student Sara does not know.', 'A deceptive message is not taken at face value. Find this: anyone can write to you.'),
  ('f827e766-fb8f-582d-86fd-3310365b1809'::uuid, 'mk', 'Сара добива порака од непознат профил што вели дека има стипендија за ученици и бара број на телефон. Што треба да се прави?', 'Пораката носи лого што наликува на училишното и име на ученик кого Сара не го зна.', 'Измамничката порака не се зема на веру. Каде се наоѓа: делот кој може да пишува секој.'),
  ('f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, 'sq', 'Cili nga këto është shenjë tipike e mesazhit që mashtron?', null, 'Urgjenca dhe lidhja e panjohur janë shenja. Ku gjendet: shenjat që duhen njohur.'),
  ('f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, 'en', 'Which of these is a typical sign of a deceptive message?', null, 'Urgency and an unknown link are signs. Find this: the signs you should recognise.'),
  ('f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, 'mk', 'Кој од овае е типичен знак за порака што мами?', null, 'Итноста и непознатиот линк се знаци. Каде се наоѓа: делот за знаците што треба да се препознаат.'),
  ('5c043c1d-7d0e-5f02-ab97-56374d0a12c1'::uuid, 'sq', 'Nëse një mesazh thotë se njeh emrin tënd dhe përdor logon e shkollës, ai me siguri është nga një shok.', null, 'Një logo e huaj nuk e bën mesazhin të sigurt. Ku gjendet: kush mund të shkruajë çdo kush.'),
  ('5c043c1d-7d0e-5f02-ab97-56374d0a12c1'::uuid, 'en', 'If a message says it knows your name and uses the school logo, it is certainly from a classmate.', null, 'A borrowed logo does not make a message safe. Find this: anyone can write to you.'),
  ('5c043c1d-7d0e-5f02-ab97-56374d0a12c1'::uuid, 'mk', 'Ако пораката вели дека го зна името и користи логото на училиштето, сигурно е од соученик.', null, 'Туѓото лого не ја прави пораката сигурна. Каде се наоѓа: делот кој може да пишува секој.'),
  ('7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, 'sq', 'Çfarë tregon se një mesazh po pretendon të jetë dikush që nuk është?', null, 'Adresa e ngjashme, urgjenca dhe premtimi janë tri shenja. Ku gjendet: shenjat që duhen njohur.'),
  ('7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, 'en', 'What shows that a message is pretending to be someone it is not?', null, 'A similar address, urgency and a promise are three signs. Find this: the signs you should recognise.'),
  ('7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, 'mk', 'Што покажува дека пораката се препрашува дека е некој што не е?', null, 'Сличната адреса, итноста и ветувањето се три знаци. Каде се наоѓа: делот за знаците што треба да се препознаат.'),
  ('cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, 'sq', 'Pse përdorin njerëzit e panjohur logot dhe emrat e një organizate të njohur?', null, 'Logoja është maskë, jo provë. Ku gjendet: kush mund të shkruajë çdo kush.'),
  ('cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, 'en', 'Why do strangers use the logos and names of a well-known organisation?', null, 'A logo is a mask, not proof. Find this: anyone can write to you.'),
  ('cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, 'mk', 'Зошто непознатите луѓе ја користат логоата и имињата на позната организација?', null, 'Логото е маска, не доказ. Каде се наоѓа: делот кој може да пишува секој.'),
  ('edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, 'sq', 'Mesazhi thotë: nëse nuk më përgjigjesh brenda një ore, do ta tregojë familjes suaj se ku banon. Sara ndihet e frikësuar. Çfarë duhet bërë?', 'Mesazhi vjen në numrin personal të Sarës në mbrëmje, kur shtëpia është e qetë dhe prindët janë në kuzhë.', 'Frikësimi ka veprimin e vet. Ku gjendet: çfarë bën konkretisht.'),
  ('edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, 'en', 'The message says: if you do not reply within an hour, I will show your family where you live. Sara feels scared. What should be done?', 'The message arrives on Sara''s personal number in the evening, when the house is quiet and the parents are in the kitchen.', 'Being scared has its own action. Find this: what to do concretely.'),
  ('edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, 'mk', 'Пораката вели: ако не ми одговориш во рок од еден час, ќе им покажам на твоето семејство каде живееш. Сара се чувствува исплашена. Што треба да се прави?', 'Пораката пристигнува на личниот број на Сара навечер, кога куќата е тиха и родителите се во кујната.', 'Плашењето има своја постапка. Каде се наоѓа: делот за тоа што треба конкретно да се прави.'),
  ('53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, 'sq', 'Çfarë do të thotë të jesh i frikësuar nga një mesazh?', null, 'Frikësimi është sinjal kujdesi. Ku gjendet: frikësimi është një sinjal.'),
  ('53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, 'en', 'What does it mean to be scared by a message?', null, 'Being scared is a signal of caution. Find this: being scared is a signal.'),
  ('53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, 'mk', 'Што значи да си исплашен од порака?', null, 'Плашењето е знак на внимание. Каде се наоѓа: плашењето е знак.'),
  ('44469b61-d67b-51f2-a175-8690bfe52e7e'::uuid, 'sq', 'Bllokimi i mesazhit e zgjidh vetëm problemin, sepse mesazhi tjetër nuk do të vijë më.', null, 'Bllokimi arrin vetëm një adresë. Ku gjendet: bllokimi nuk është zgjidhja e vetme.'),
  ('44469b61-d67b-51f2-a175-8690bfe52e7e'::uuid, 'en', 'Blocking the message solves the problem on its own, because no other message will come.', null, 'Blocking reaches only one address. Find this: blocking is not the only solution.'),
  ('44469b61-d67b-51f2-a175-8690bfe52e7e'::uuid, 'mk', 'Блокирањето на пораката го решава проблемот само, бидејќи друга порака повеќе неќе дојде.', null, 'Блокирањето допира само една адреса. Каде се наоѓа: делот дека блокирањето не е единственото решение.'),
  ('d3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, 'sq', 'Çfarë duhet bërë kur një mesazh të frikëson?', null, 'Pa përgjigje, me provë dhe me të rritur. Ku gjendet: çfarë bën konkretisht.'),
  ('d3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, 'en', 'What should be done when a message scares you?', null, 'No reply, with evidence and with an adult. Find this: what to do concretely.'),
  ('d3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, 'mk', 'Што треба да се прави кога пораката те плаши?', null, 'Без одговор, со доказ и со возрасен. Каде се наоѓа: што треба конкретно да се прави.'),
  ('8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, 'sq', 'Pse kërkimi i ndihmës nuk është tradhti?', null, 'Pyetja për ndihmë është e pritur. Ku gjendet: çfarë bën konkretisht.'),
  ('8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, 'en', 'Why is asking for help not a betrayal?', null, 'The question for help is expected. Find this: what to do concretely.'),
  ('8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, 'mk', 'Зошто барањето помош не е предателство?', null, 'Барањето помош се очекува. Каде се наоѓа: делот за тоа што треба конкретно да се прави.'),
  ('7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, 'sq', 'Sara gjen një mesazh me logon e një qendre tregtare dhe një lidhje që premton një çmim. Ajo nuk e hap lidhjen. Çfarë duhet bërë tani?', 'Mesazhi ka një emër përdoruesi me numra dhe një datë që skadon sot.', 'Të ruajtësh provën dhe ta bësh të dukshëm. Ku gjendet: çfarë të ruajtësh.'),
  ('7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, 'en', 'Sara finds a message with a shop logo and a link promising a discount. She does not open the link. What should be done now?', 'The message has a username with numbers in it and a date that expires today.', 'Keep the evidence and make it visible. Find this: what to keep.'),
  ('7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, 'mk', 'Сара наоѓа порака со лого на продавница и линк што ветува попуст. Таа не го отвора линкот. Што треба да се прави сега?', 'Пораката има корисничко име со броеви и датум што истекува денес.', 'Зачувај го доказот и направи го видлив. Каде се наоѓа: делот за тоа што треба да се чува.'),
  ('f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, 'sq', 'Ku raportohet një mesazh mashtrues në shkollë?', null, 'Vetëm me administratorin nuk mjafton. Ku gjendet: ku raportohet.'),
  ('f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, 'en', 'Where is a deceptive message reported at school?', null, 'Only the administrator is not enough. Find this: where to report.'),
  ('f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, 'mk', 'Каде се пријавува измамничка порака во училиштето?', null, 'Само со администраторот не е доволно. Каде се наоѓа: делот за тоа каде се пријавува.'),
  ('71cf0c56-2126-58d3-87d4-f450abd8f210'::uuid, 'sq', 'Nëse fshij mesazhin para se ta raportosh, provat e tij humbin.', null, 'Mesazhi nuk fshihet para raportimit. Ku gjendet: çfarë të ruajtësh.'),
  ('71cf0c56-2126-58d3-87d4-f450abd8f210'::uuid, 'en', 'If you delete the message before reporting it, its evidence is lost.', null, 'The message is not deleted before the report. Find this: what to keep.'),
  ('71cf0c56-2126-58d3-87d4-f450abd8f210'::uuid, 'mk', 'Ако ја избришеш пораката пред да ја пријавиш, доказот за неа се губи.', null, 'Пораката не се брише пред пријавувањето. Каде се наоѓа: делот за тоа што треба да се чува.'),
  ('08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, 'sq', 'Çfarë duhet ruajtur për të provuar se çfarë ndodhi?', null, 'Bërja, data dhe emri. Ku gjendet: çfarë të ruajtësh.'),
  ('08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, 'en', 'What should be kept as proof of what happened?', null, 'The text, the date and the name. Find this: what to keep.'),
  ('08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, 'mk', 'Што треба да се чува како доказ за тоа што се случи?', null, 'Содржината, датумот и името. Каде се наоѓа: делот за тоа што треба да се чува.'),
  ('b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, 'sq', 'Pse raportimi i një mesazhi mashtrues ndihmon edhe nxënësit e tjerë?', null, 'Raportimi e ndalon vargun e teknikave. Ku gjendet: pse ndihmon edhe të tjerët.'),
  ('b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, 'en', 'Why does reporting a deceptive message help other students too?', null, 'Reporting stops the chain of tricks. Find this: why it helps other people too.'),
  ('b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, 'mk', 'Зошто пријавувањето на измамничка порака им помага и на другите ученици?', null, 'Пријавувањето го запира ланецот на трикови. Каде се наоѓа: делот за тоа зошто помага и на другите.'),
  ('08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, 'sq', 'Sara merr një telefon të përdorur për lojëra. Në galeri gjen foto që nuk janë të sajat dhe një llogari të hapur. Çfarë duhet bërë?', 'Telefoni i përdorur sapo u ndez në dorë të Sarës. Në ekranin e parë shfaqet një listë me emra që ajo nuk i njeh.', 'Telefoni i përdorur ka të dhëna të huaja brenda. Ku gjendet: telefoni i përdorur ka historik të huaj.'),
  ('08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, 'en', 'Sara gets a second-hand phone for games. In the gallery she finds photos that are not hers and an account already logged in. What should be done?', 'The second-hand phone has just switched on in Sara''s hands. On the first screen a list of names she does not know appears.', 'A second-hand phone holds other people''s data inside. Find this: the second-hand phone section.'),
  ('08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, 'mk', 'Сара добива употребен телефон за игри. Во галеријата наоѓа фотографии што не се негови и сметка на која веќе е вклучена. Што треба да се прави?', 'Употребениот телефон токму се вклучи во рацете на Сара. На првиот екран се појавува листа со имиња што тае не ги зна.', 'Употребениот телефон содржи туѓи податоци. Каде се наоѓа: делот за употребениот телефон.'),
  ('c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, 'sq', 'Çfarë bëjnë kryesisht azhurnimet e sistemit të telefonit?', null, 'Azhurnimet janë riparime që mbrojnë pajisjen. Ku gjendet: azhurnimet janë riparime të vogla.'),
  ('c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, 'en', 'What do system updates on a phone mainly do?', null, 'Updates are repairs that protect the device. Find this: the small repairs section.'),
  ('c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, 'mk', 'Што главно прават ажурирањата на системот на телефонот?', null, 'Ажурирањата се поправки што го заштитуваат уредот. Каде се наоѓа: делот за малите поправки.'),
  ('ccb7a34e-9e40-5a61-9d42-8efd0c697372'::uuid, 'sq', 'Fshirja e një fotoje nga telefoni e heq menjëherë nga çdo vend ku është ruajtur.', null, 'Fshirja e heq foton nga ekrani, jo nga bota. Ku gjendet: fshirja nuk është zhdukje.'),
  ('ccb7a34e-9e40-5a61-9d42-8efd0c697372'::uuid, 'en', 'Deleting a photo from the phone removes it at once from every place where it is stored.', null, 'Deleting removes the photo from the screen, not from the world. Find this: deleting is not disappearing.'),
  ('ccb7a34e-9e40-5a61-9d42-8efd0c697372'::uuid, 'mk', 'Бришењето на фотографија од телефонот веднаш ја отстранува од секое место каде што е зачувана.', null, 'Бришењето ја зема фотографијата од екранот, не од светот. Каде се наоѓа: делот за бришењето.'),
  ('d18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, 'sq', 'Çfarë i ndihmon të rinj të mbrojë telefonin personal?', null, 'Kodi yt, fjalëkalimi dhe heshtja ndaj të tjerëve. Ku gjendet: kodi i ekranit është çelësi yt.'),
  ('d18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, 'en', 'What helps a young person protect their own phone?', null, 'Your own code, the secret and not telling others. Find this: the screen code is your key.'),
  ('d18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, 'mk', 'Што му помага на млад човек да го заштити својот телефон?', null, 'Твојот код, тајната и тоа што не му го кажуваш на другите. Каде се наоѓа: делот за кодот за екран.'),
  ('fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, 'sq', 'Pse është e rëndësishme që familja të caktojë një mbrëmje të caktuar për azhurnimet?', null, 'Azhurnimet e vonuara mbeten të hapura. Ku gjendet: azhurnimet janë riparime të vogla.'),
  ('fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, 'en', 'Why is it useful for the family to set a fixed evening for updates?', null, 'Postponed updates stay open. Find this: the small repairs section.'),
  ('fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, 'mk', 'Зошто е корисно семејството да одреди еден фиксиран вечер за ажурирањата?', null, 'Одложените ажурирања остануваат отворени. Каде се наоѓа: делот за малите поправки.'),
  ('9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, 'sq', 'Në kafene telefoni i Sarës lidhet te Wi-Fi-ja publike. Miku i thotë se mund të hyjë në email-in e shkollës atje. Çfarë duhet bërë?', 'Sara duhet t''i dërgojë një punë së shkollës përmes email-it. Mreja Wi-Fi në kafene nuk ka fjalëkalim dhe prandaj tingëllon e sigurt.', 'Në rrjet publik nuk futet fjalëkalim. Ku gjendet: çfarë nuk bëhet në Wi-Fi publik.'),
  ('9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, 'en', 'In the cafe Sara''s phone connects to the public Wi-Fi. Her friend says she can sign in to her school email there. What should be done?', 'Sara needs to send a school assignment by email. The cafe Wi-Fi has no password and therefore sounds safe.', 'No password goes into a public network. Find this: what is not done on public Wi-Fi.'),
  ('9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, 'mk', 'Во кафене телефонот на Сара се поврзува на јавниот Wi-Fi. Пријателот вели дека таму може да се најави на е-поштата на училиштето. Што треба да се прави?', 'Сара треба да испрати домашно за училиштето преку е-пошта. Мрежата Wi-Fi во кафенето нема лозинка и затоа звучи безбедно.', 'Во јавна мрежа не се внесува лозинка. Каде се наоѓа: делот за тоа што не се прави на јавен Wi-Fi.'),
  ('b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, 'sq', 'Cili është ndryshimi kryesor mes Wi-Fi-të publik dhe atij të shtëpisë?', null, 'Në rrjetin publik ka pajisje të panjohura. Ku gjendet: të gjithë janë në të njëjtin rrjet.'),
  ('b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, 'en', 'What is the main difference between public Wi-Fi and home Wi-Fi?', null, 'A public network has unknown devices. Find this: everyone is on the same network.'),
  ('b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, 'mk', 'Која е главната разлика меѓу јавниот Wi-Fi и домашниот?', null, 'Во јавната мрежа има непознати уреди. Каде се наоѓа: делот за истата мрежа.'),
  ('38e79e7f-bca7-5898-961d-b3ab9a399999'::uuid, 'sq', 'Në rrjet publik mund të hyhet në email-in personal, sepse fjalëkalimi është i personalizuar.', null, 'Në rrjet publik nuk hyhet në email personal. Ku gjendet: çfarë nuk bëhet në Wi-Fi publik.'),
  ('38e79e7f-bca7-5898-961d-b3ab9a399999'::uuid, 'en', 'You can sign in to personal email on a public network, because the password is personal.', null, 'You do not sign in to personal email on a public network. Find this: what is not done on public Wi-Fi.'),
  ('38e79e7f-bca7-5898-961d-b3ab9a399999'::uuid, 'mk', 'На јавна мрежа може да се најави на лична е-пошта, бидејќи лозинката е лична.', null, 'На јавна мрежа не се најавува на лична е-пошта. Каде се наоѓа: делот за тоа што не се прави на јавен Wi-Fi.'),
  ('23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, 'sq', 'Çfarë mund të bëjë një i ri për të mbrojtur të dhënat në rrjet publik?', null, 'Pa fjalëkalim, me hotspot dhe me kontroll të lejeve. Ku gjendet: lejet e telefonit dhe hotspot-i.'),
  ('23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, 'en', 'What can a young person do to protect their data on a public network?', null, 'No password, with hotspot and by checking permissions. Find this: the phone permissions and hotspot section.'),
  ('23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, 'mk', 'Што може да направи млад човек за да ги заштити податоците на јавна мрежа?', null, 'Без лозинка, со hotspot и со проверка на дозволите. Каде се наоѓа: делот за дозволите и hotspot-от.'),
  ('1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, 'sq', 'Çfarë është VPN-i, në fjalë të thjeshta?', null, 'VPN-i është një rrugë e sigurt brenda rrugës publike. Ku gjendet: tuneli i sigurt.'),
  ('1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, 'en', 'What is a VPN, in simple words?', null, 'A VPN is a safe road inside a public road. Find this: the secure tunnel section.'),
  ('1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, 'mk', 'Што е VPN, на едноставен начин?', null, 'VPN е безбеден пат во рамките на јавен пат. Каде се наоѓа: делот за безбедниот тунел.'),
  ('a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, 'sq', 'Telefoni i Sarës thyhet dhe nuk ndizet më. Familja kishte bërë një kopje javore të fotos. Çfarë duhet bërë tani?', 'Pas aksidentit, prindi kontrollon kartën e memories dhe gjen një dosje të quajtur foto-prill, me të gjitha fotografitë brenda.', 'Kopja e ruajtur e kthen telefonin në punë. Ku gjendet: ku duhet të jetë.'),
  ('a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, 'en', 'Sara''s phone breaks and does not turn on any more. The family had made a weekly backup of the photos. What should be done now?', 'After the accident, the parent checks the memory card and finds a folder called foto-prill, with all the photos inside.', 'The saved copy brings the phone back to life. Find this: where it should be.'),
  ('a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, 'mk', 'Телефонот на Сара се крши и повеќе не се вклучува. Семејството направило неделна копија на фотографиите. Што треба да се прави сега?', 'По несреќата, родителот ја проверува мемориската картичка и наоѓа папка наречена foto-prill, со сите фотографии во неа.', 'Зачуваната копија го враќа телефонот во работа. Каде се наоѓа: делот каде треба да биде.'),
  ('3ae02e08-f216-53ff-b700-1228de65588b'::uuid, 'sq', 'Ku duhet të ndodhë një kopje e rezervë që të jetë e vërtetë?', null, 'Kopja duhet të jetë jashtë telefonit. Ku gjendet: ku duhet të jetë.'),
  ('3ae02e08-f216-53ff-b700-1228de65588b'::uuid, 'en', 'Where should a backup be kept so that it is a real one?', null, 'The copy must be outside the phone. Find this: where it should be.'),
  ('3ae02e08-f216-53ff-b700-1228de65588b'::uuid, 'mk', 'Каде треба да биде резервната копија за да биде вистинска?', null, 'Копијата мора да биде надвор од телефонот. Каде се наоѓа: делот каде треба да биде.'),
  ('95890925-8518-58a2-a019-fe9cf3f8115d'::uuid, 'sq', 'Fshirja e rastësisht e mesazheve nga telefoni e zëvendëson nevojën për kopje të rezervë.', null, 'Fshirja e heq informacionin, nuk e ruan. Ku gjendet: fshirja nuk është kopje.'),
  ('95890925-8518-58a2-a019-fe9cf3f8115d'::uuid, 'en', 'Deleting random messages from the phone replaces the need for a backup.', null, 'Deleting removes information, it does not keep it. Find this: deleting is not a backup.'),
  ('95890925-8518-58a2-a019-fe9cf3f8115d'::uuid, 'mk', 'Бришењето на случајни пораки од телефонот ја заменува потребата од резервна копија.', null, 'Бришењето го отстранува информациите, не го чува. Каде се наоѓа: делот за бришењето.'),
  ('54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, 'sq', 'Çfarë duhet të përmbajë një kopje e rezervë e mirë?', null, 'Foto, detyra, mesazhe dhe kontakte. Ku gjendet: çfarë është kopja e rezervë.'),
  ('54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, 'en', 'What should a good backup contain?', null, 'Photos, school work, messages and contacts. Find this: the what a backup is section.'),
  ('54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, 'mk', 'Што треба да содржи добра резервна копија?', null, 'Фотографии, домашно, пораки и контакти. Каде се наоѓа: делот за што е резервната копија.'),
  ('7e632873-c744-56d1-8e14-2490f2404926'::uuid, 'sq', 'Si e kupton se një kopje e rezervë vërtet funksionon?', null, 'Kopja duhet provuar, jo vetëm emëruar. Ku gjendet: sa herë dhe si provohet.'),
  ('7e632873-c744-56d1-8e14-2490f2404926'::uuid, 'en', 'How do you know that a backup really works?', null, 'The copy must be tested, not just named. Find this: the how often and how to test section.'),
  ('7e632873-c744-56d1-8e14-2490f2404926'::uuid, 'mk', 'Како знаеш дека една резервна копија навистина работи?', null, 'Копијата треба да се провери, не само да се нарече. Каде се наоѓа: делот за честоста и проверката.'),
  ('81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, 'sq', 'Fëmija 13 vjeç vëren se pas kërkimeve për lojëra vazhdojnë t''i shfaqen reklama për lojëra. Çfarë veprimi është më i përshtatshëm?', 'Në tablet fëmija ka instaluar disa aplikacione pa u interesuar për lejimet. Të gjitha kërkojnë vendndodhje, edhe një aplikacion që shërben vetëm për detyra shkollore.', 'Privatësia fillon nga vendimet e vogla para se të klikosh. Ku gjendet: privatësia si mjekësi.'),
  ('81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, 'en', 'A 13-year-old notices that ads about games keep appearing after she searches for games. Which action fits best?', 'On the tablet the child installed several apps without reading the permissions. All of them ask for location, even one app used only for school homework.', 'Privacy starts with small decisions before you click. Find this: privacy as medicine.'),
  ('81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, 'mk', 'Детето на 13 години забелува дека рекламите за игри продолжуваат да се појавуваат по пребарувањето. Која постапка е најсоодветна?', 'На таблетот детето инсталирало неколку апликации без да ги провери дозволите. Сите бараат локација, дури и една апликација што се користи само за домашното.', 'Приватноста започнува со малите одлуки пред кликот. Каде се наоѓа: делот за приватноста како лек.'),
  ('ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, 'sq', 'Çfarë tregon saktësisht fshirja e historikut të shfletuesit?', null, 'Fshirja heq një gjurmë nga shumë. Ku gjendet: pse fshirja e historikut nuk mjafton.'),
  ('ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, 'en', 'What exactly does clearing the browser history show?', null, 'Clearing removes one trace among many. Find this: why deleting the history is not enough.'),
  ('ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, 'mk', 'Што точно покажува бришењето на историјата на прелистувачот?', null, 'Бришењето отстранува еден траг меѓу многу. Каде се наоѓа: делот зошто бришењето на историјата не е доволно.'),
  ('50b650c3-ad74-517c-ab2f-f60d70e067ab'::uuid, 'sq', 'Fshirja i historikut të shfletuesit e bën llogarinë të padukshme për reklamat.', null, 'Fshirja nuk i ndalon reklama të shfaqen. Ku gjendet: pse fshirja e historikut nuk mjafton.'),
  ('50b650c3-ad74-517c-ab2f-f60d70e067ab'::uuid, 'en', 'Clearing the browser history makes the account invisible to ads.', null, 'Clearing does not stop ads from appearing. Find this: why deleting the history is not enough.'),
  ('50b650c3-ad74-517c-ab2f-f60d70e067ab'::uuid, 'mk', 'Бришењето на историјата на прелистувачот ја прави сметката невидлива за рекламите.', null, 'Бришењето не ги запира рекламите да се појавуваат. Каде се наоѓа: делот зошто бришењето на историјата не е доволно.'),
  ('af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, 'sq', 'Cilat nga këto janë vendime që merr ti mbi privatësinë tënde?', null, 'Lejet, kukitë dhe pajisjet e lidhura janë vendime. Ku gjendet: privatësia si mjekësi.'),
  ('af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, 'en', 'Which of these are decisions you make about your own privacy?', null, 'Permissions, cookies and linked devices are decisions. Find this: privacy as medicine.'),
  ('af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, 'mk', 'Кои од овае се одлуки што ги носиш ти за својата приватност?', null, 'Дозволите, колачињата и поврзаните уреди се одлуки. Каде се наоѓа: делот за приватноста како лек.'),
  ('be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, 'sq', 'Sipas leksionit, pyetja më e dobishme për privatësinë është:', null, 'Pyetja është kush do ta shohë. Ku gjendet: çdo klik lër gjurmë.'),
  ('be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, 'en', 'According to the lesson, the most useful question about privacy is:', null, 'The question is who will get to see it. Find this: every click leaves a trace.'),
  ('be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, 'mk', 'Според уротот, најкорисното прашање за приватноста е:', null, 'Прашањето е кој ќе го види. Каде се наоѓа: делот секој клик остава трага.'),
  ('45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, 'sq', 'Një mesazh pretendon se është nga nëna e fëmijës dhe kërkon ndihmë urgjente me një pagesë, duke kërkuar edhe një kod që fëmija e ka marrë më parë. Çfarë duhet bërë?', 'Mesazhi vjen në numrin e fëmijës në emërtimin e nënës. Pagesa duhet bërë me një kod që i dërgohet në telefon.', 'Verifikimi bëhet përmes një kanali tjetër. Ku gjendet: kontrolli i identitetit.'),
  ('45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, 'en', 'A message claims to be from the child''s mother, asks for urgent help with a payment and wants a code the child received earlier. What should be done?', 'The message arrives at the child''s number under the mother''s name. The payment has to be made with a code sent to the phone.', 'Verification goes through another channel. Find this: the identity control part.'),
  ('45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, 'mk', 'Порака се претставува дека е од мајката на детето, бара итна помош за плаќање и бара код што детето го примило порано. Што треба да се прави?', 'Пораката пристига на бројот на детето од името на мајката. Плаќањето мора да се направи со код што се испраќа на телефонот.', 'Проверката оди преку друг канал. Каде се наоѓа: делот за контролата на идентитетот.'),
  ('96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, 'sq', 'Cili është mënyra më e fuqishme për të mbrojtur llogarinë nga marrja nga dikush tjetër?', null, 'Kodi i dytë pengon hyrjen. Ku gjendet: kontrolli i identitetit.'),
  ('96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, 'en', 'What is the strongest way to protect an account from being taken over?', null, 'The second code blocks the login. Find this: the identity control part.'),
  ('96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, 'mk', 'Кој е најсилниот начин да се заштити сметката од преземање од некој друг?', null, 'Вториот код ја блокира најавата. Каде се наоѓа: делот за контролата на идентитетот.'),
  ('dbff2fa7-fc59-5cf3-840f-bab411acb456'::uuid, 'sq', 'Nëse dikush ka fjalëkalimin e llogarisë, ai mund të hyjë edhe pa verifikimin në dy hapa.', null, 'Pa kodin e dytë, hyrja nuk vazhdon. Ku gjendet: kontrolli i identitetit.'),
  ('dbff2fa7-fc59-5cf3-840f-bab411acb456'::uuid, 'en', 'If someone has the account password, they can get in even without two-step verification.', null, 'Without the second code, the login does not continue. Find this: the identity control part.'),
  ('dbff2fa7-fc59-5cf3-840f-bab411acb456'::uuid, 'mk', 'Ако некој го има лозинката на сметката, може да влезе дури и без двостепената проверка.', null, 'Без вториот код, најавата не продолжува. Каде се наоѓа: делот за контролата на идентитетот.'),
  ('5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, 'sq', 'Cilat janë shenjat e një imitimi të thjeshtë të identitetit?', null, 'Parat, shkruarja dhe nxitja. Ku gjendet: shenjat e imitimit të thjeshtë.'),
  ('5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, 'en', 'Which are signs of a simple imitation of an identity?', null, 'Money, writing and pressure. Find this: the signs of a simple imitation.'),
  ('5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, 'mk', 'Кои се знаци на едноставна имитација на идентитетот?', null, 'Парите, пишувањето и притисокот. Каде се наоѓа: делот за знаците на едноставна имитација.'),
  ('01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, 'sq', 'Çfarë do të thotë kur një platformë dërgon njoftim se u futët në llogari nga një pajisje e re?', null, 'Njoftimi të lejon ta shohësh çfarë po ndodh. Ku gjendet: kur dikush merr llogarinë tënde.'),
  ('01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, 'en', 'What does it mean when a platform sends a notification about a login from a new device?', null, 'The notification lets you see what is happening. Find this: when someone takes your account.'),
  ('01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, 'mk', 'Што значи кога платформата испраќа известување за најава од нов уред?', null, 'Известувањето ти дозволува да видиш што се случува. Каде се наоѓа: делот кога некој ја зема твојата сметка.'),
  ('f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, 'sq', 'Fëmija 12 vjeç ka lexuar një mesazh që e ka bërë të shqetësohet, por nuk i thotë prindit sepse mendon se do t''i thotë se ka bërë gabim. Çfarë duhet bërë?', 'Mesazhi ka ardhur në një grup ku dëshmitarët janë nxënës dhe njëri prej tyre ka kërkuar numrin e telefonit të fëmijës.', 'Fjalët e thjeshta dhe një rritur i besuar. Ku gjendet: si thua se të duhet ndihmë.'),
  ('f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, 'en', 'A 12-year-old has read a message that made her worry, but she does not tell her parent because she thinks he will say she made a mistake. What should be done?', 'The message arrived in a group where the members are classmates, and one of them has asked for the child''s phone number.', 'Simple words and a trusted adult. Find this: how you say you need help.'),
  ('f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, 'mk', 'Детето на 12 години прочитало порака што го загрижило, но не му кажува на родителот затоа што мисли дека ќе му рече дека направило грешка. Што треба да се прави?', 'Пораката пристигна во група каде што членовите се ученици и еден од нив го побара телефонскиот број на детето.', 'Едноставни зборови и доверлив возрасен. Каде се наоѓа: делот како се кажува дека ти треба помош.'),
  ('988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, 'sq', 'Cili është zinxhiri i ndihmës sipas leksionit?', null, 'Rendi fillon nga më afërti. Ku gjendet: kush është njeriu i parë.'),
  ('988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, 'en', 'According to the lesson, what is the help chain?', null, 'The order starts with the closest person. Find this: who is the first person.'),
  ('988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, 'mk', 'Според уротот, кој е ланецот на помошта?', null, 'Редот почнува од најблискиот. Каде се наоѓа: делот кој е првиот човек.'),
  ('f917b2d0-3d4d-51d3-8055-0086158e451e'::uuid, 'sq', 'Kur një fëmijë raporton një ngjarje, askush nuk i heq të drejtat për shkak të raportimit.', null, 'Raportimi nuk është ngritje e problemit. Ku gjendet: çfarë ndodh pas raportimit.'),
  ('f917b2d0-3d4d-51d3-8055-0086158e451e'::uuid, 'en', 'When a child reports an event, nobody takes away their rights because of the report.', null, 'A report is not the start of trouble. Find this: what happens after you report.'),
  ('f917b2d0-3d4d-51d3-8055-0086158e451e'::uuid, 'mk', 'Кога детето пријавува настание, никој не му ги одзема правата затоа што пријавило.', null, 'Пријавата не е почеток на проблем. Каде се наоѓа: делот што се случува по пријавата.'),
  ('5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, 'sq', 'Cili nga këto është fjalë që një fëmijë mund ta thotë kur kërkohet ndihmë?', null, 'Fjalët e para nuk duhet të jenë të përshtatshme. Ku gjendet: si thua se të duhet ndihmë.'),
  ('5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, 'en', 'Which of these could a child say when asking for help?', null, 'The first words do not have to be perfect. Find this: how you say you need help.'),
  ('5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, 'mk', 'Кој од овае може да го каже детето кога бара помош?', null, 'Првите зборови не мора да бидат совршени. Каде се наоѓа: делот како се кажува дека ти треба помош.'),
  ('a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, 'sq', 'Pse kërkimi i ndihmës nuk është tradhti?', null, 'Fëmija që fshihet ka më shumë për të fshehur. Ku gjendet: çfarë ndodh pas raportimit.'),
  ('a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, 'en', 'Why is asking for help not betrayal?', null, 'A child who hides has more to hide. Find this: what happens after you report.'),
  ('a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, 'mk', 'Зошто барањето помош не е предателство?', null, 'Детето што се крие има повеќе за криење. Каде се наоѓа: делот што се случува по пријавата.'),
  ('1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, 'sq', 'Fëmija 13 vjeç poston një mesazh të zemëruar në një grup me njëqind anëtarë. Llogaria e tij është private, por ai nuk ka kontrolluar cilat kontakte e shohin grupin. Çfarë veprimi është më i përshtatshëm?', 'Mesazhi është dërguar në një grup ku anëtarët janë nxënës dhe prindër të tyre. Fëmija nuk ka parë listën e anëtarëve para se të shkruante.', 'Privata nuk do të thotë se askush nuk shej; pyetja është kush do ta shohë. Ku gjendet: privatja nuk bën gjithçka të padukshme.'),
  ('1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, 'en', 'A 13-year-old posts an angry message in a group with a hundred members. His account is private, but he has not checked which contacts can see the group. Which action fits best?', 'The message was sent to a group where the members are students and their parents. The child did not look at the member list before writing.', 'Private does not mean nobody sees it; the question is who will see it. Find this: a private account is not invisible.'),
  ('1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, 'mk', 'Детето на 13 години објавува гневна порака во група со сто членови. Сметката му е приватна, но не проверело кои контакти го гледаат групата. Која постапка е најсоодветна?', 'Пораката е испратена во група каде што членовите се ученици и нивните родители. Детето не ја проверило листата на членови пред да напише.', 'Приватноста не значи дека никој не гледа; прашањето е кој ќе го види. Каде се наоѓа: делот приватноста не прави сè невидливо.'),
  ('31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, 'sq', 'Sipas leksionit, cilët janë tre publikët e një rrjeti social?', null, 'Tre grupe me të drejta të ndryshme shikimi. Ku gjendet: tre audienca në një ekran.'),
  ('31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, 'en', 'According to the lesson, what are the three audiences of a social network?', null, 'Three groups with different rights of sight. Find this: three audiences on one screen.'),
  ('31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, 'mk', 'Според уротот, кои се трите публики на една социјална мрежа?', null, 'Три групи со различни права на гледање. Каде се наоѓа: делот три публики на еден екран.'),
  ('61e9db47-7091-594c-a2a5-cbfd18c1578b'::uuid, 'sq', 'Edhe kur llogaria është private, disa gjëra si emri i profilit dhe reagimet mbeten të dukshme për të tjerët.', null, 'Emri, kontaktet dhe reagimet mbeten të dukshme. Ku gjendet: privatja nuk bën gjithçka të padukshme.'),
  ('61e9db47-7091-594c-a2a5-cbfd18c1578b'::uuid, 'en', 'Even when the account is private, some things such as the profile name and your reactions stay visible to others.', null, 'The name, the contacts and the reactions stay visible. Find this: a private account is not invisible.'),
  ('61e9db47-7091-594c-a2a5-cbfd18c1578b'::uuid, 'mk', 'Дури и кога сметката е приватна, некои работи како името на профилот и реакциите остануваат видливи за другите.', null, 'Името, контактите и реакциите остануваат видливи. Каде се наоѓа: делот приватноста не прави сè невидливо.'),
  ('f48327fa-a403-5f7e-b798-00d90056d150'::uuid, 'sq', 'Cilat nga këto mbeten të dukshme edhe kur llogaria është private?', null, 'Emri, kontaktet dhe reagimet janë pjesë e pamjes publike. Ku gjendet: privatja nuk bën gjithçka të padukshme.'),
  ('f48327fa-a403-5f7e-b798-00d90056d150'::uuid, 'en', 'Which of these stay visible even when the account is private?', null, 'The name, the contacts and the reactions are part of the public view. Find this: a private account is not invisible.'),
  ('f48327fa-a403-5f7e-b798-00d90056d150'::uuid, 'mk', 'Кои од овае остануваат видливи дури и кога сметката е приватна?', null, 'Името, контактите и реакциите се дел од јавниот изглед. Каде се наоѓа: делот приватноста не прави сè невидливо.'),
  ('e043c395-09db-5608-9360-9997527362fe'::uuid, 'sq', 'Sipas leksionit, ku ndodh kontrolli i cilësisë së përmbajtjes?', null, 'Moderimi është i kufizuar dhe nuk vepron menjëherë. Ku gjendet: posti i shpejtë dhe moderimi i platformës.'),
  ('e043c395-09db-5608-9360-9997527362fe'::uuid, 'en', 'According to the lesson, where does the quality check on content happen?', null, 'Moderation is limited and does not act at once. Find this: the quick post and platform moderation.'),
  ('e043c395-09db-5608-9360-9997527362fe'::uuid, 'mk', 'Според уротот, каде се врши контролата на квалитетот на содржината?', null, 'Модерирањето е ограничено и не дејствува веднаш. Каде се наоѓа: делот брзата објава и модерирањето на платформата.'),
  ('2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, 'sq', 'Fëmija 13 vjeç gjen një post të vjetër ku ka shkruar gjë që sot e turpëron. Ai do ta fshijë dhe të vazhdojë të shkruajë njësoj. Çfarë veprimi është më i përshtatshëm?', 'Posti është tetë vjeç dhe ka qenë dërguar në një grup me nxënës të tjera, prej të cilave njëra e ka ruajtur në telefon.', 'Fshirja nuk e ndryshon atë që ka qenë shkruar dhe nuk e zgjidh problemin. Ku gjendet: postet nuk zhvilen njësoj.'),
  ('2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, 'en', 'A 13-year-old finds an old post where she wrote something that embarrasses her today. She wants to delete it and keep writing the same way. Which action fits best?', 'The post is eight years old and was sent to a group with other students, one of whom saved it on her phone.', 'Deleting does not change what was written and does not solve the problem. Find this: posts do not fade the same way.'),
  ('2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, 'mk', 'Детето на 13 години наоѓа стара објава во која пишела нешто што денес ја срамнува. Сака да ја избрише и да продолжи да пишува на ист начин. Која постапка е најсоодветна?', 'Објавата е осумгодишна и беше испратена во група со други ученици, од кои една ја зачувала на својот телефон.', 'Бришењето не го менува напишаното и не го решава проблемот. Каде се наоѓа: делот објавите не избледнуваат еднакво.'),
  ('e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, 'sq', 'Sipas leksionit, çfarë ndodh kur dikush hap një post të vjetër?', null, 'Posti mbetet me tonin e vet të shkruar. Ku gjendet: postet nuk zhvilen njësoj.'),
  ('e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, 'en', 'According to the lesson, what happens when someone opens an old post?', null, 'The post keeps the tone it was written in. Find this: posts do not fade the same way.'),
  ('e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, 'mk', 'Според уротот, што се случува кога некој ќе отвори стара објава?', null, 'Објавата го задржува својот тон. Каде се наоѓа: делот објавите не избледнуваат еднакво.'),
  ('59d5ea85-2209-5bb2-a7cc-7ad44adf0824'::uuid, 'sq', 'Një post i vjetër mund të rishfaqet edhe pasi është fshirë.', null, 'Një post i ruajtur diku nuk zhvilen me fshirje. Ku gjendet: postet nuk zhvilen njësoj.'),
  ('59d5ea85-2209-5bb2-a7cc-7ad44adf0824'::uuid, 'en', 'An old post can show up again even after it has been deleted.', null, 'A post saved somewhere does not fade when deleted. Find this: posts do not fade the same way.'),
  ('59d5ea85-2209-5bb2-a7cc-7ad44adf0824'::uuid, 'mk', 'Стара објава може повторно да се појави дури и по отстранувањето.', null, 'Објавата зачувана некаде не избледнува со бришење. Каде се наоѓа: делот објавите не избледнуваат еднакво.'),
  ('2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, 'sq', 'Kush mund ta shohë profilin tënd pas disa vjet?', null, 'Mësuesi, prind i shokut dhe punëdhënësi i ardhshëm janë këtu. Ku gjendet: kush mund ta shohë.'),
  ('2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, 'en', 'Who might see your profile in a few years?', null, 'The teacher, the classmate''s parent and the future employer are among them. Find this: who can see it.'),
  ('2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, 'mk', 'Кој може да го види твојот профил по неколку години?', null, 'Наставникот, родителот на другарникот и идниот работодавач се меѓу нив. Каде се наоѓа: делот кој може да го види.'),
  ('abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, 'sq', 'Sipas leksionit, çfarë do të thotë sinqeriteti në profil?', null, 'Sinqeriteti lidhet me atë që do t''i thuash me zë. Ku gjendet: identiteti i qëndrueshëm.'),
  ('abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, 'en', 'According to the lesson, what does honesty in a profile mean?', null, 'Honesty is tied to what you would say out loud. Find this: a steady identity.'),
  ('abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, 'mk', 'Според уротот, што значи искреноста во профилот?', null, 'Искреноста е поврзана со тоа што би го рекол наглас. Каде се наоѓа: делот трајниот идентитет.'),
  ('befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, 'sq', 'Fëmija 13 vjeç shkruan një përgjigje me ironi që në klasë do tingëllonte si shaka. Tani shkaku duket i ftohtë dhe i vërtetë. Çfarë duhet bërë?', 'Përgjigjja është dërguar në një grup me nxënës të tjerë dhe tashmë është ruajtur nga njëri prej tyre në telefon.', 'Ironia varet nga toni dhe nga shikimi i fytyrës. Ku gjendet: ironia është e rrezikshme në tekst.'),
  ('befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, 'en', 'A 13-year-old writes a sarcastic reply that would have sounded like a joke in class. Now it reads as cold and serious. What should be done?', 'The reply was sent to a group with other students and it has already been saved by one of them on a phone.', 'Irony depends on tone and facial expression. Find this: irony is risky in writing.'),
  ('befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, 'mk', 'Детето на 13 години пишува саркастична реплика што во клас би звучела како шега. Сега изгледа студено и сериозно. Што треба да се прави?', 'Репликата е испратена во група со други ученици и веќе е зачувана од еден од нив на телефон.', 'Иронијата зависи од тонот и од изразот на лицето. Каде се наоѓа: делот иронијата во текстот е опасна.'),
  ('11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, 'sq', 'Sipas leksionit, pse një mesazh i shkruar shpejt në ekran mund të duket i ftohtë?', null, 'Shkaku është humbja e tingullit, jo përmbajtja. Ku gjendet: ekrani nuk e ka tonin e fjalës.'),
  ('11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, 'en', 'According to the lesson, why can a quickly written message on a screen look cold?', null, 'The cause is the missing voice, not the content. Find this: the screen has no voice.'),
  ('11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, 'mk', 'Според уротот, зошто брзо напишана порака на екранот може да изгледа студено?', null, 'Причината е изгубениот глас, а не содржината. Каде се наоѓа: делот екранoт го нема тонот на гласот.'),
  ('9d705cc2-09bf-551f-b296-75f3f283a87b'::uuid, 'sq', 'Ekranet e ruajtura dhe fotot e ekraneve mbeten jashtë kontrollit tënd.', null, 'Askush nuk duhet të ruajë çdo post për ta pasur. Ku gjendet: fjalët mbeten.'),
  ('9d705cc2-09bf-551f-b296-75f3f283a87b'::uuid, 'en', 'Saved screenshots and photos of screens stay outside your control.', null, 'Nobody needs to keep every post to have it. Find this: words stay.'),
  ('9d705cc2-09bf-551f-b296-75f3f283a87b'::uuid, 'mk', 'Зачуваните екрани и фотографиите од екрани остануваат надвор од твојата контрола.', null, 'Никој не мора да зачува секоја објава за да ја има. Каде се наоѓа: делот зборовите остануваат.'),
  ('83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, 'sq', 'Çfarë duhet bërë kur shohim diçka në internet që dëmton dikë?', null, 'Të raportosh dhe të mos përsëritësh. Ku gjendet: përgjegjësia e fjalës.'),
  ('83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, 'en', 'What should you do when you see something online that harms someone?', null, 'To report and not to repeat. Find this: the responsibility of the word.'),
  ('83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, 'mk', 'Што треба да се прави кога гледаш нешто на интернет што му штети на некој?', null, 'Да се пријави и да не се повторува. Каде се наоѓа: делот одговорноста на зборот.'),
  ('df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, 'sq', 'Sipas leksionit, pse heshtja kur shohim diçka që dëmton dikë nuk është neutralitet?', null, 'Heshtja është vendim, jo veprim i rastësishëm. Ku gjendet: përgjegjësia e fjalës.'),
  ('df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, 'en', 'According to the lesson, why is silence when we see something that harms someone not neutrality?', null, 'Silence is a decision, not an accident. Find this: the responsibility of the word.'),
  ('df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, 'mk', 'Според уротот, зошто тишината кога гледаме нешто што му штети на некој не е неутралност?', null, 'Тишината е одлука, а не случајност. Каде се наоѓа: делот одговорноста на зборот.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- --------------------------------------------------------------- quiz_options
insert into public.quiz_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('c54cfbcd-dcdb-506a-9731-fc2e569b2139'::uuid, 'f827e766-fb8f-582d-86fd-3310365b1809'::uuid, false, 1),
  ('12b3640e-0d3a-506f-8ce7-7c6b780d87b0'::uuid, 'f827e766-fb8f-582d-86fd-3310365b1809'::uuid, true, 2),
  ('2f2b4c27-2ca9-5095-bb39-0dda1302d533'::uuid, 'f827e766-fb8f-582d-86fd-3310365b1809'::uuid, false, 3),
  ('070c4b25-9873-5c52-a701-2234726fb859'::uuid, 'f827e766-fb8f-582d-86fd-3310365b1809'::uuid, false, 4),
  ('f7aec5cc-d228-5f94-8e6d-9ba22055bd06'::uuid, 'f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, false, 1),
  ('4475704c-12ee-54ae-adfe-8282a0e9fbfe'::uuid, 'f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, true, 2),
  ('300f63e5-5743-5f56-b03a-422456dddc86'::uuid, 'f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, false, 3),
  ('d0b89837-26f7-5d74-9a8f-8578989214a0'::uuid, 'f723c9ef-9ef1-57e6-9498-6f52d590f3a7'::uuid, false, 4),
  ('fdb5c3f8-7310-5790-8832-973212c11255'::uuid, '5c043c1d-7d0e-5f02-ab97-56374d0a12c1'::uuid, false, 1),
  ('92764b92-aa4b-5729-9835-62424305c8a1'::uuid, '5c043c1d-7d0e-5f02-ab97-56374d0a12c1'::uuid, true, 2),
  ('05d2b7c0-7f8c-5e81-8f8c-fe2086fef70e'::uuid, '7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, true, 1),
  ('407193b2-8286-58d0-b917-b0376f4c0934'::uuid, '7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, true, 2),
  ('b53c4bad-5c92-5b18-9a81-c693e015a3ea'::uuid, '7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, true, 3),
  ('c237d066-203b-5915-af2e-e0053f7b069d'::uuid, '7e0a4452-4ab6-5a0a-bac1-63b9c980b8e8'::uuid, false, 4),
  ('56098a21-3a2d-5aee-b37c-7e1f15eb0141'::uuid, 'cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, false, 1),
  ('dbd54f8c-d3d6-5c65-9a57-76c912188814'::uuid, 'cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, true, 2),
  ('726f7b5e-c6d9-534c-82bb-4ad2f287342b'::uuid, 'cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, false, 3),
  ('a6be0501-c966-53d2-9d35-adc5d46c85b7'::uuid, 'cb61ea17-1b3f-502e-bbda-1335ab1ad1a8'::uuid, false, 4),
  ('c4207a2b-941b-5047-99c7-c4906a8a2561'::uuid, 'edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, false, 1),
  ('0eb35ea1-9dea-5647-9796-60fc839f4a30'::uuid, 'edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, true, 2),
  ('40f47de0-eaff-55ba-ad40-36f6777f8043'::uuid, 'edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, false, 3),
  ('4edec24c-d914-5548-924c-e1266fe8ed00'::uuid, 'edcceba8-9bad-5874-aa01-ac1238cba23d'::uuid, false, 4),
  ('e39f12be-fd68-50bb-ba5e-09a69de1bbb9'::uuid, '53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, false, 1),
  ('91ee2b66-0177-5411-9384-af4b3d77dce8'::uuid, '53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, true, 2),
  ('f03a9001-c5a0-5cc7-937f-46fed40caa2f'::uuid, '53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, false, 3),
  ('3aad0865-3fe2-51e3-94a8-2d5cae8dc5bc'::uuid, '53b83eea-cafd-57ae-a61f-d911b40b0aad'::uuid, false, 4),
  ('840b20f6-1d50-5405-87b6-08d3a5d04fb2'::uuid, '44469b61-d67b-51f2-a175-8690bfe52e7e'::uuid, false, 1),
  ('5f4f4942-6453-5cbf-b0a5-9eda288c8125'::uuid, '44469b61-d67b-51f2-a175-8690bfe52e7e'::uuid, true, 2),
  ('3496782d-24d3-5f8e-a4da-265cdfaf264e'::uuid, 'd3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, true, 1),
  ('55b48179-457a-5293-af2a-9ba22f493876'::uuid, 'd3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, true, 2),
  ('d08e3cee-e7ce-5e1a-8c53-cc83f5bec2ed'::uuid, 'd3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, true, 3),
  ('6b6f41e6-66dc-5a34-8f43-c7300b5bdd91'::uuid, 'd3b908a6-5138-58c3-a192-f8aaaffa32f8'::uuid, false, 4),
  ('f0e8e6d1-e47d-510e-a10e-400f7f79475c'::uuid, '8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, false, 1),
  ('45e39a0c-e679-55a3-a62d-5fa4defcfb0b'::uuid, '8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, true, 2),
  ('5f2e726d-5dea-540d-9095-6b1d7e832275'::uuid, '8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, false, 3),
  ('647dee19-a55e-5f85-a2fc-7cbc07ea4934'::uuid, '8e8e3890-c196-56a8-aaea-412ed112090f'::uuid, false, 4),
  ('d7c9079e-bb27-5a9d-8099-2a34f382fbeb'::uuid, '7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, true, 1),
  ('0b224097-c6ac-5a72-b6d4-a647fc1e83c3'::uuid, '7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, false, 2),
  ('0a45ae0e-c3c4-52aa-9d79-ddd9f0036f26'::uuid, '7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, false, 3),
  ('17967045-c4e2-5e4a-b3a4-07985f317d3a'::uuid, '7ca51818-c37c-516b-ad70-c2b481a1d209'::uuid, false, 4),
  ('7511b946-77d6-5b2f-865a-80eae66d57f4'::uuid, 'f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, true, 1),
  ('0bf84ba3-77e0-5b34-87d9-b50765bad7df'::uuid, 'f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, false, 2),
  ('78c75b5f-f788-5e12-be0f-d31a8408e90a'::uuid, 'f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, false, 3),
  ('bb2ce1b7-9011-56cb-89b4-4469d0a48890'::uuid, 'f3b2bad0-9911-5ee9-813e-1a30868e45d8'::uuid, false, 4),
  ('d43387bd-1d89-51ba-96ec-fac41d8999ba'::uuid, '71cf0c56-2126-58d3-87d4-f450abd8f210'::uuid, true, 1),
  ('37997e6d-2f04-54ac-9d10-686fe168e80b'::uuid, '71cf0c56-2126-58d3-87d4-f450abd8f210'::uuid, false, 2),
  ('e967f256-60f4-5f0d-89c0-249d958599b2'::uuid, '08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, true, 1),
  ('2175ae21-e6c8-56b0-b90d-01dc38902723'::uuid, '08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, true, 2),
  ('3570c694-059c-5da9-92bc-dc4d03350e4b'::uuid, '08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, true, 3),
  ('80c2d485-d8de-5a70-9f61-f3cea12a2759'::uuid, '08935b4b-e6fe-5f95-ba71-6b6038e25037'::uuid, false, 4),
  ('76a7882f-c742-542b-9000-76f90a8852cc'::uuid, 'b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, false, 1),
  ('a9a6bed4-015e-5d88-803c-d16e0adae6c7'::uuid, 'b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, true, 2),
  ('b9999a37-8af2-576c-9d22-95727175182e'::uuid, 'b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, false, 3),
  ('8c398fa0-9c6f-5a18-9e19-4954b1b63130'::uuid, 'b98839a0-a6cc-5e09-9719-cff7126e1804'::uuid, false, 4),
  ('ce287b7e-b004-5064-98d9-ac3202b31a99'::uuid, '08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, false, 1),
  ('82bb89bb-f652-5695-b475-1d5bebb6a28d'::uuid, '08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, true, 2),
  ('f52e2a48-23fa-56b1-ab36-f76e37bbaa68'::uuid, '08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, false, 3),
  ('9d15c0d7-8f0d-5f37-8d31-3cb1056ce9e0'::uuid, '08618a4e-883e-5d43-a5e5-edb9a2677c2d'::uuid, false, 4),
  ('61a005b4-0032-5187-a70f-5d089e96e1f2'::uuid, 'c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, false, 1),
  ('b9fc9ee9-f766-5979-b464-e8216000f7ec'::uuid, 'c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, true, 2),
  ('e404dd03-9707-5b53-89d1-5c87334d8ee1'::uuid, 'c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, false, 3),
  ('bf913c3a-beb1-57d4-a6e0-7e90b90697bb'::uuid, 'c58a9c55-8c96-5d17-b4e6-d5dada5bbec8'::uuid, false, 4),
  ('986fdcf5-7031-50d0-91d1-20137d048af9'::uuid, 'ccb7a34e-9e40-5a61-9d42-8efd0c697372'::uuid, false, 1),
  ('d90f0d4d-7049-5440-b180-d7d1fbbdd473'::uuid, 'ccb7a34e-9e40-5a61-9d42-8efd0c697372'::uuid, true, 2),
  ('8baf57d4-3a48-5615-aaa5-6f538c3f54a5'::uuid, 'd18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, true, 1),
  ('397299b9-98e4-51a6-b9bf-0835b63128c6'::uuid, 'd18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, true, 2),
  ('f0abbeac-80de-5631-a251-3fae5da8a89f'::uuid, 'd18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, true, 3),
  ('31be6a5c-a05c-56d9-980b-e72fe289fb63'::uuid, 'd18849fd-294c-5f8b-801e-ec00d34bea76'::uuid, false, 4),
  ('ce3c6c97-b7da-589c-89b8-c31f96091a31'::uuid, 'fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, false, 1),
  ('19811718-1362-5a28-9bae-d4b764a994a0'::uuid, 'fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, true, 2),
  ('a9f45732-8f6b-5c0e-b55b-e95e827dd0a5'::uuid, 'fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, false, 3),
  ('67a9d21a-524a-5e6f-bebb-434249d9d40d'::uuid, 'fdbe76ba-bcc0-5754-a2d6-571f87742bfc'::uuid, false, 4),
  ('a9e8b9e6-74e7-54c8-8a04-098b032afbde'::uuid, '9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, false, 1),
  ('8664eeb5-7dd7-504b-bf53-faa79cbf6184'::uuid, '9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, true, 2),
  ('b654404f-8b44-51a1-aa88-1cdef0d3414f'::uuid, '9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, false, 3),
  ('e0b07e90-8d50-58d0-8c7a-1134ec1dd43c'::uuid, '9a64a660-bb77-56e0-8764-9e6282af4f63'::uuid, false, 4),
  ('588c0290-92b4-5e85-87b1-38bdb48a92a9'::uuid, 'b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, false, 1),
  ('f763c5ef-65d7-5f2b-b699-00b722ba6ed3'::uuid, 'b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, true, 2),
  ('a14cd040-9fb6-5d23-9c58-a3c105a5bd13'::uuid, 'b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, false, 3),
  ('9efe8c55-6711-50ec-b89d-f3fe724eeeee'::uuid, 'b21e8b61-3a5c-5359-bb55-258b431585e0'::uuid, false, 4),
  ('fd827702-6c90-5eac-8a20-e4ce314b6d29'::uuid, '38e79e7f-bca7-5898-961d-b3ab9a399999'::uuid, false, 1),
  ('147bff0e-5efc-50fc-8802-4df48b4a69a3'::uuid, '38e79e7f-bca7-5898-961d-b3ab9a399999'::uuid, true, 2),
  ('b526a024-e540-529c-b44e-6f5a8993bcae'::uuid, '23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, true, 1),
  ('c30e7435-6aa2-51ab-90ab-b9ab62b1d240'::uuid, '23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, true, 2),
  ('f708d560-41e8-5e4a-9986-5af9c696ebd0'::uuid, '23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, true, 3),
  ('c7bc137b-2781-59de-92d2-7f5a6e5817ee'::uuid, '23dcd683-6fe2-5dba-a59b-9952d3ef54bc'::uuid, false, 4),
  ('97aaa5af-6114-5e43-b9d3-c9847895cbd1'::uuid, '1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, false, 1),
  ('9f285142-4458-5b9a-b2b5-41f23e386ad5'::uuid, '1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, true, 2),
  ('62cef3fa-3a17-566b-99de-1d2c28ff8600'::uuid, '1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, false, 3),
  ('b0dc9911-0601-5111-bea4-143701d131f5'::uuid, '1ee85a1a-d2dc-5e7e-ae66-9f55e8018f05'::uuid, false, 4),
  ('f3da8292-2fce-522b-980d-d4925c75ee86'::uuid, 'a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, false, 1),
  ('4f9ba344-9639-5f49-aee6-0aca68db4353'::uuid, 'a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, true, 2),
  ('221d68e6-aeb8-5ccb-b5c1-5a204d85e3f3'::uuid, 'a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, false, 3),
  ('d7dcb13f-92f1-528a-816f-36c9db06ac8d'::uuid, 'a1ed1330-f676-5aff-8670-c39939d40fc2'::uuid, false, 4),
  ('71f00751-026f-5b44-ac62-2ebe5c21467e'::uuid, '3ae02e08-f216-53ff-b700-1228de65588b'::uuid, false, 1),
  ('c80ef91a-82a3-5ad3-bfd6-b2e40c36beda'::uuid, '3ae02e08-f216-53ff-b700-1228de65588b'::uuid, true, 2),
  ('010b97a8-d5eb-5d1d-b711-184839878cbc'::uuid, '3ae02e08-f216-53ff-b700-1228de65588b'::uuid, false, 3),
  ('06e12aae-373d-5b1c-996f-c7ec64d0f2ae'::uuid, '3ae02e08-f216-53ff-b700-1228de65588b'::uuid, false, 4),
  ('c659bbf5-d9e9-5019-bc31-1935de24b50a'::uuid, '95890925-8518-58a2-a019-fe9cf3f8115d'::uuid, false, 1),
  ('a64485e4-f9be-5e51-b393-55a6fc912f86'::uuid, '95890925-8518-58a2-a019-fe9cf3f8115d'::uuid, true, 2),
  ('266258f6-a0c2-5fa5-9900-d38b078e7608'::uuid, '54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, true, 1),
  ('5e8e2780-e05e-5c03-ba12-0a8c44f9d1e2'::uuid, '54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, true, 2),
  ('20f34a23-10ea-5067-ab79-bf44e06bf99d'::uuid, '54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, true, 3),
  ('8a1970ad-ec44-5eef-a26d-8831f56482f8'::uuid, '54e1a21b-d900-5514-99fd-4f43d987774f'::uuid, false, 4),
  ('59456b96-fdf7-5f08-ac05-631ab46fe828'::uuid, '7e632873-c744-56d1-8e14-2490f2404926'::uuid, false, 1),
  ('720b52e1-934d-5942-b4a2-d3a29fd5bc42'::uuid, '7e632873-c744-56d1-8e14-2490f2404926'::uuid, true, 2),
  ('ea22dd8b-3c26-50fc-b9e5-e90d14c49773'::uuid, '7e632873-c744-56d1-8e14-2490f2404926'::uuid, false, 3),
  ('693e0d54-69c8-51c4-9a6c-0e517c785f54'::uuid, '7e632873-c744-56d1-8e14-2490f2404926'::uuid, false, 4),
  ('05f3aadb-1f68-5d45-a9df-f48aad8567e0'::uuid, '81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, false, 1),
  ('39d5d2b0-74e6-5929-b2ca-d076bf0062b4'::uuid, '81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, true, 2),
  ('d8412f87-077d-5c3f-8cae-1fb8f7429245'::uuid, '81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, false, 3),
  ('fcf5f67f-dcd0-5332-a2b7-9cbaaf88add0'::uuid, '81b6ca69-aea4-51f2-a287-0488341b3cda'::uuid, false, 4),
  ('b46696a8-a7af-5068-af07-3f8725aac039'::uuid, 'ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, false, 1),
  ('dee6bad5-1b90-5a46-8252-15d503b2fc23'::uuid, 'ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, true, 2),
  ('b186b6e7-572e-55bc-b10e-0622ca9c82a7'::uuid, 'ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, false, 3),
  ('1386558b-95df-5645-87ff-b35de3f5a1e0'::uuid, 'ab88e5bd-5577-570a-9eb9-9ada70e0f8a6'::uuid, false, 4),
  ('fa53cff4-f13a-5520-b65c-cfcba73c92c6'::uuid, '50b650c3-ad74-517c-ab2f-f60d70e067ab'::uuid, false, 1),
  ('322fb0dd-beed-59b4-91e1-00d2c3389705'::uuid, '50b650c3-ad74-517c-ab2f-f60d70e067ab'::uuid, true, 2),
  ('9813f532-d8c8-529f-a27c-63797217dd2b'::uuid, 'af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, true, 1),
  ('ed412f29-e9cc-529e-aa82-284ff0eb9224'::uuid, 'af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, true, 2),
  ('30091759-d230-53e1-85a1-7fb9a6985d2b'::uuid, 'af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, true, 3),
  ('d0de5cef-1193-5b04-af4c-f6923ac4468f'::uuid, 'af72d194-a29a-5fe7-981c-22a3b14bee19'::uuid, false, 4),
  ('b25167ed-1f6b-51f6-92b0-210c9c15bc1b'::uuid, 'be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, false, 1),
  ('a9746d9d-31c7-5593-97bc-e9e7a48f3f9a'::uuid, 'be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, true, 2),
  ('353ee00d-8da1-542e-adb9-9f4e2277f5a6'::uuid, 'be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, false, 3),
  ('ccbc293e-21dd-5975-a6dc-6b19569fc71e'::uuid, 'be4968a7-43e0-5e94-be0e-4f413e6fddd3'::uuid, false, 4),
  ('a19f2fe7-a5ab-5bc7-8986-9817a3c07f95'::uuid, '45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, false, 1),
  ('8f4d443b-e8dc-5dee-8822-b7aa32c761e1'::uuid, '45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, true, 2),
  ('26d2e69e-1b6b-58a7-8ed4-4b6c99adbbaa'::uuid, '45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, false, 3),
  ('5c05a4cb-6417-57d5-a8bf-fdaefba9c667'::uuid, '45f4144a-fddd-5403-8e62-0eaadc6e0f09'::uuid, false, 4),
  ('62ea76c2-c048-5053-9d25-36a31452e220'::uuid, '96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, true, 1),
  ('4e013ba0-5368-5e1b-b5a0-eafe95f9c4c5'::uuid, '96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, false, 2),
  ('c56d76bc-033e-59a8-9128-62da369a4c6b'::uuid, '96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, false, 3),
  ('1c54dde3-5527-5589-a648-ecaba18e64f0'::uuid, '96cddd16-ea1b-55b4-915d-73eb992103fe'::uuid, false, 4),
  ('1c14c299-1a2f-5c35-a99b-e579bf743dfd'::uuid, 'dbff2fa7-fc59-5cf3-840f-bab411acb456'::uuid, true, 1),
  ('b44a5e65-6814-56ac-8e5d-5fb0c37abe18'::uuid, 'dbff2fa7-fc59-5cf3-840f-bab411acb456'::uuid, false, 2),
  ('7c5dbab1-a6a3-5cb3-baa0-2cfdf3af28d0'::uuid, '5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, true, 1),
  ('34d4abe9-e351-52a7-abc4-d950391d52aa'::uuid, '5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, true, 2),
  ('b6e0ed79-fe84-505a-9896-b74d735576f3'::uuid, '5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, true, 3),
  ('77c07096-a6bd-5f0e-9d14-946bb7ef9021'::uuid, '5a5b1b1f-ede6-552a-a6a3-f640c50ea5ec'::uuid, false, 4),
  ('7f98e611-214a-5a13-a5de-c1ff4758fb0d'::uuid, '01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, false, 1),
  ('e13bdae6-2669-5107-8250-85f7b8bf3791'::uuid, '01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, true, 2),
  ('e94dc20d-2799-5d23-895d-3b41da62639b'::uuid, '01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, false, 3),
  ('da335fb3-18ff-5058-9ddd-3f68efa97ed4'::uuid, '01e6529c-9ece-5b5b-ba5f-c7a6a294e6ae'::uuid, false, 4),
  ('1ad0e85a-ad30-54f4-a370-1398128e6c52'::uuid, 'f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, false, 1),
  ('f4f1f0b6-102f-509d-8743-3b15c09edf0b'::uuid, 'f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, true, 2),
  ('fc8a09f8-d359-55ee-b3ce-bdf195f3454d'::uuid, 'f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, false, 3),
  ('26615d81-dd44-540d-bcfc-9cd53f4aafbe'::uuid, 'f6fe2077-2373-5f95-82c3-9f4c6c361ddc'::uuid, false, 4),
  ('8cda4e09-b68f-5793-84f2-fbbf553e6eba'::uuid, '988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, false, 1),
  ('39aaec27-6eaa-52b7-b7fb-fba61bf6174a'::uuid, '988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, true, 2),
  ('378e7b7c-1c64-564e-b424-d8aa2cb2bff1'::uuid, '988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, false, 3),
  ('925c597e-f7c3-545e-8daf-22a4482e0dc0'::uuid, '988636ed-2668-50aa-89eb-1874fb1a8ee0'::uuid, false, 4),
  ('0c237b4b-85a7-5d8f-b397-9c6d083a2671'::uuid, 'f917b2d0-3d4d-51d3-8055-0086158e451e'::uuid, true, 1),
  ('a50717ee-c735-5706-8f87-88600e62bf6b'::uuid, 'f917b2d0-3d4d-51d3-8055-0086158e451e'::uuid, false, 2),
  ('4b98a9bc-bd05-5dd9-89bc-f77488311dbe'::uuid, '5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, true, 1),
  ('0ffb9853-05d8-5a6c-a0cf-c4bf178493ea'::uuid, '5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, true, 2),
  ('4ce02c65-7d41-562a-8206-c5ff51429d78'::uuid, '5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, true, 3),
  ('fb89a0de-da83-55e5-bf1b-5a818d393833'::uuid, '5b7a0524-32f2-5390-abb9-58161482ffc0'::uuid, false, 4),
  ('68683835-4561-5ccc-88a2-571bb92a9768'::uuid, 'a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, true, 1),
  ('413d9284-af85-5b8d-b996-f6de1de0c45f'::uuid, 'a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, false, 2),
  ('ccbc24bf-5331-5542-afbf-1bbd09a662fb'::uuid, 'a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, false, 3),
  ('6497935d-d4aa-5903-99f5-0136f4e28015'::uuid, 'a8a4de86-a19a-5e3d-9868-c87038579217'::uuid, false, 4),
  ('c61f958b-39b7-5a69-ba70-863f84ac3e66'::uuid, '1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, true, 1),
  ('e7b48e41-30ae-5e8c-a58a-0dcbd971fed2'::uuid, '1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, false, 2),
  ('ac21a4cf-ab43-55ec-b74e-ac37e169c6e6'::uuid, '1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, false, 3),
  ('9b837928-9841-5700-90ac-a1417251bf31'::uuid, '1fe1e7c5-d4f5-52d0-980d-aa4912d37654'::uuid, false, 4),
  ('c3f8690d-2546-58c6-bb3e-680cc4ab9a0a'::uuid, '31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, true, 1),
  ('01d76104-ea51-541a-89f1-2030bde13f58'::uuid, '31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, false, 2),
  ('eaf0e684-ccad-5e17-abed-bd0a9eb09cd0'::uuid, '31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, false, 3),
  ('0fe4114b-e9f6-5e5f-a5ae-932fde9547b5'::uuid, '31b66032-3f7a-5e31-b5b0-3b3779779951'::uuid, false, 4),
  ('1abb347b-e016-5d64-b635-75a66a94e6b4'::uuid, '61e9db47-7091-594c-a2a5-cbfd18c1578b'::uuid, true, 1),
  ('21bb774a-4aac-575a-bfc3-a1e3eef56282'::uuid, '61e9db47-7091-594c-a2a5-cbfd18c1578b'::uuid, false, 2),
  ('6dc2f3f4-92dc-5115-affd-5e73cea3747f'::uuid, 'f48327fa-a403-5f7e-b798-00d90056d150'::uuid, true, 1),
  ('ca2957fb-d030-5aea-9b79-504a2daf5b03'::uuid, 'f48327fa-a403-5f7e-b798-00d90056d150'::uuid, true, 2),
  ('6ff07d96-49b6-5f1a-a78b-d31e6b8f8b42'::uuid, 'f48327fa-a403-5f7e-b798-00d90056d150'::uuid, true, 3),
  ('510139b3-507e-5ca7-b7f4-7942bd84b4f5'::uuid, 'f48327fa-a403-5f7e-b798-00d90056d150'::uuid, false, 4),
  ('cfe0eb76-63e6-5150-b563-7ad3b0a421c2'::uuid, 'e043c395-09db-5608-9360-9997527362fe'::uuid, true, 1),
  ('a3822c67-30b7-5dee-ab49-fa9324522ca0'::uuid, 'e043c395-09db-5608-9360-9997527362fe'::uuid, false, 2),
  ('72f59a1b-3fd7-5127-8ef9-e0243e1ce8f4'::uuid, 'e043c395-09db-5608-9360-9997527362fe'::uuid, false, 3),
  ('867fad10-3fbf-51d9-8cc9-9df0aae5dbb4'::uuid, 'e043c395-09db-5608-9360-9997527362fe'::uuid, false, 4),
  ('b5e566bf-aad3-5773-922a-ed886d1b5f4f'::uuid, '2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, false, 1),
  ('3f9f4999-827c-5ab7-9f91-000a82c33631'::uuid, '2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, true, 2),
  ('a64f51c6-1826-56af-9c3d-90a06eb45b70'::uuid, '2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, false, 3),
  ('a38aec35-3a03-5501-be43-c51932553f52'::uuid, '2f57dce9-e40a-5df1-993b-0a77d20602f2'::uuid, false, 4),
  ('9e4482b3-5ab9-5b5e-aa57-08846b804e1b'::uuid, 'e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, true, 1),
  ('46eca893-c442-54e2-b889-00af38d027aa'::uuid, 'e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, false, 2),
  ('416a4d2b-1f7d-59fd-bc0e-f6ba4e009ec4'::uuid, 'e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, false, 3),
  ('40bcfd63-b70e-5b87-9ff5-5d7daad26b29'::uuid, 'e9cef46e-545c-54a5-8b73-270cbf7590de'::uuid, false, 4),
  ('bed8aa5c-bf49-56e9-a5e1-882ad66ec816'::uuid, '59d5ea85-2209-5bb2-a7cc-7ad44adf0824'::uuid, true, 1),
  ('44843e5c-67a3-5a86-8d0c-45974cffd168'::uuid, '59d5ea85-2209-5bb2-a7cc-7ad44adf0824'::uuid, false, 2),
  ('47bb7987-93fd-5bcc-a5ad-e11d0552aec6'::uuid, '2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, true, 1),
  ('3496aca0-9f81-5860-8ac7-b495641b9674'::uuid, '2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, true, 2),
  ('014945af-33bb-523e-9094-242cdfe4ad4a'::uuid, '2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, true, 3),
  ('f26625f0-64cf-5c01-8cdd-89d983bd1a37'::uuid, '2bd4daa2-0d30-59f9-8a93-8aaac3725be7'::uuid, false, 4),
  ('fc37fba3-5dc0-5f04-a7f6-7b8d9dd91890'::uuid, 'abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, false, 1),
  ('92569300-5d07-5b62-b38a-2730d8fb0aa6'::uuid, 'abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, true, 2),
  ('d9ace07b-e6a1-56a0-964d-c8c6c6894dd0'::uuid, 'abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, false, 3),
  ('2790092c-e065-5d46-9818-2bbe88606eae'::uuid, 'abfaa5f5-67ce-50df-b7c2-943b36548254'::uuid, false, 4),
  ('6f0221e9-6813-592e-8d83-a9a117aaa09a'::uuid, 'befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, true, 1),
  ('cfa5ff55-9428-5cef-bad0-8018e5a1a5e0'::uuid, 'befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, false, 2),
  ('bf0c9fa0-0f38-5667-9611-81297e87080f'::uuid, 'befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, false, 3),
  ('6eb0e5fe-ecfc-5e10-b5d0-f57fdf757955'::uuid, 'befd98a7-1590-5b9e-88ee-1ba27e381b6a'::uuid, false, 4),
  ('81adab1e-eff7-5f7a-b1d1-d90b79ecd9de'::uuid, '11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, true, 1),
  ('411e55a1-5f9d-5000-a701-755a35867d54'::uuid, '11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, false, 2),
  ('c005c878-c15a-5c48-ac4a-41017a31d70b'::uuid, '11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, false, 3),
  ('f7fbdfcc-5ecf-5a75-9672-86397c4baf19'::uuid, '11bcb7cb-31be-5deb-ada3-7457ef97ec7e'::uuid, false, 4),
  ('7d3974bc-13c3-59cd-bab1-82f77dce6386'::uuid, '9d705cc2-09bf-551f-b296-75f3f283a87b'::uuid, true, 1),
  ('6be9c9c1-0aea-580a-993d-ae82d08dabf2'::uuid, '9d705cc2-09bf-551f-b296-75f3f283a87b'::uuid, false, 2),
  ('1885cb2f-dd3c-5bb3-bcd4-f1e65d030fae'::uuid, '83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, true, 1),
  ('fbc96d84-2271-5a3d-ae2b-8c9324b7b454'::uuid, '83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, true, 2),
  ('a74a632d-322c-5c91-96c5-3701ab300b0f'::uuid, '83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, true, 3),
  ('7f9541ba-f7ce-5134-9d8e-22ec8cb6de08'::uuid, '83079d0c-9b73-5408-a3ba-7dac64c68757'::uuid, false, 4),
  ('f458ca59-e8ce-5394-9c33-a38559ebb86e'::uuid, 'df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, true, 1),
  ('7a3881b3-d3d1-5153-b27e-574dcec41100'::uuid, 'df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, false, 2),
  ('661a57bd-fffa-5bcb-a8a1-d4cf93c3bbfd'::uuid, 'df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, false, 3),
  ('eec94419-1599-5170-a048-6bd974368e53'::uuid, 'df551bfe-9aa3-59d3-8db4-7c08dec5c516'::uuid, false, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- quiz_option_translations
insert into public.quiz_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('c54cfbcd-dcdb-506a-9731-fc2e569b2139'::uuid, 'sq', 'T''i japë numrin e telefonit, sepse bursa duhet regjistrojtë shpejt'),
  ('c54cfbcd-dcdb-506a-9731-fc2e569b2139'::uuid, 'en', 'To give the phone number, because the scholarship must be registered quickly'),
  ('c54cfbcd-dcdb-506a-9731-fc2e569b2139'::uuid, 'mk', 'Да го даде бројот на телефон, бидејќи стипендијата мора да се запише брзо'),
  ('12b3640e-0d3a-506f-8ce7-7c6b780d87b0'::uuid, 'sq', 'Të mos përgjigjë, të mos japë asnjë informacion dhe ta tregojë mesazhin një të rrituri të besuar'),
  ('12b3640e-0d3a-506f-8ce7-7c6b780d87b0'::uuid, 'en', 'To not reply, to give no information and to show the message to a trusted adult'),
  ('12b3640e-0d3a-506f-8ce7-7c6b780d87b0'::uuid, 'mk', 'Да не одговори, да не даде никаква информација и да ја покаже пораката на доверлив возрасен'),
  ('2f2b4c27-2ca9-5095-bb39-0dda1302d533'::uuid, 'sq', 'Të përgjigjë vetëm me emrin e shkollës, pa asgjë tjetër'),
  ('2f2b4c27-2ca9-5095-bb39-0dda1302d533'::uuid, 'en', 'To reply only with the school name and nothing else'),
  ('2f2b4c27-2ca9-5095-bb39-0dda1302d533'::uuid, 'mk', 'Да одговори само со името на училиштето и ништо друго'),
  ('070c4b25-9873-5c52-a701-2234726fb859'::uuid, 'sq', 'Të krijojë një llogari me të njëjtin emër për të parë profilin e mesazhit'),
  ('070c4b25-9873-5c52-a701-2234726fb859'::uuid, 'en', 'To make an account with the same username in order to look at the profile'),
  ('070c4b25-9873-5c52-a701-2234726fb859'::uuid, 'mk', 'Да направи сметка со истото име за да го види профилот на пораката'),
  ('f7aec5cc-d228-5f94-8e6d-9ba22055bd06'::uuid, 'sq', 'Emri i përdoruesit është i zakonshëm'),
  ('f7aec5cc-d228-5f94-8e6d-9ba22055bd06'::uuid, 'en', 'The username is an ordinary one'),
  ('f7aec5cc-d228-5f94-8e6d-9ba22055bd06'::uuid, 'mk', 'Името на корисникот е обично'),
  ('4475704c-12ee-54ae-adfe-8282a0e9fbfe'::uuid, 'sq', 'Kërkesa urgjente dhe një lidhje që duhet hapur menjëherë'),
  ('4475704c-12ee-54ae-adfe-8282a0e9fbfe'::uuid, 'en', 'An urgent request and a link that must be opened at once'),
  ('4475704c-12ee-54ae-adfe-8282a0e9fbfe'::uuid, 'mk', 'Итна бара и линк што мора веднаш да се отвори'),
  ('300f63e5-5743-5f56-b03a-422456dddc86'::uuid, 'sq', 'Mesazhi vjen në orarin e zakonshëm të shkollës'),
  ('300f63e5-5743-5f56-b03a-422456dddc86'::uuid, 'en', 'The message arrives in the usual school time'),
  ('300f63e5-5743-5f56-b03a-422456dddc86'::uuid, 'mk', 'Пораката доаѓа во вообичаеното време на училиштето'),
  ('d0b89837-26f7-5d74-9a8f-8578989214a0'::uuid, 'sq', 'Mesazhi përmend një lodhë të njohur'),
  ('d0b89837-26f7-5d74-9a8f-8578989214a0'::uuid, 'en', 'The message mentions a well-known game'),
  ('d0b89837-26f7-5d74-9a8f-8578989214a0'::uuid, 'mk', 'Пораката споменува една позната игра'),
  ('fdb5c3f8-7310-5790-8832-973212c11255'::uuid, 'sq', 'E saktë'),
  ('fdb5c3f8-7310-5790-8832-973212c11255'::uuid, 'en', 'True'),
  ('fdb5c3f8-7310-5790-8832-973212c11255'::uuid, 'mk', 'Тачно'),
  ('92764b92-aa4b-5729-9835-62424305c8a1'::uuid, 'sq', 'E pasaktë'),
  ('92764b92-aa4b-5729-9835-62424305c8a1'::uuid, 'en', 'False'),
  ('92764b92-aa4b-5729-9835-62424305c8a1'::uuid, 'mk', 'Неточно'),
  ('05d2b7c0-7f8c-5e81-8f8c-fe2086fef70e'::uuid, 'sq', 'Adresa e faqes është gati e njëjtë me atë të një faqeje të njohur'),
  ('05d2b7c0-7f8c-5e81-8f8c-fe2086fef70e'::uuid, 'en', 'The page address is almost the same as that of a known page'),
  ('05d2b7c0-7f8c-5e81-8f8c-fe2086fef70e'::uuid, 'mk', 'Адресата на страницата е речиси иста како на позната страница'),
  ('407193b2-8286-58d0-b917-b0376f4c0934'::uuid, 'sq', 'Mesazhi kërkon veprim brenda pak orash'),
  ('407193b2-8286-58d0-b917-b0376f4c0934'::uuid, 'en', 'The message asks for action within a few hours'),
  ('407193b2-8286-58d0-b917-b0376f4c0934'::uuid, 'mk', 'Пораката бара дејство во рамките на неколку часа'),
  ('b53c4bad-5c92-5b18-9a81-c693e015a3ea'::uuid, 'sq', 'Mesazhi ofron një dhuratë që kërkon të klikosh një lidhje'),
  ('b53c4bad-5c92-5b18-9a81-c693e015a3ea'::uuid, 'en', 'The message offers a gift that asks you to click a link'),
  ('b53c4bad-5c92-5b18-9a81-c693e015a3ea'::uuid, 'mk', 'Пораката нуди подарок што бара да кликнете линк'),
  ('c237d066-203b-5915-af2e-e0053f7b069d'::uuid, 'sq', 'Mesazhi është i shkurtër dhe pa asnjë detaje të tepërt'),
  ('c237d066-203b-5915-af2e-e0053f7b069d'::uuid, 'en', 'The message is short and has no extra details'),
  ('c237d066-203b-5915-af2e-e0053f7b069d'::uuid, 'mk', 'Пораката е кратка и без никакви дополнителни детали'),
  ('56098a21-3a2d-5aee-b37c-7e1f15eb0141'::uuid, 'sq', 'Sepse është kënaqësi e tyre të shohin reagimin tënd'),
  ('56098a21-3a2d-5aee-b37c-7e1f15eb0141'::uuid, 'en', 'Because it is their fun to see your reaction'),
  ('56098a21-3a2d-5aee-b37c-7e1f15eb0141'::uuid, 'mk', 'Затоа што им е забавно да го гледаат твојот реакција'),
  ('dbd54f8c-d3d6-5c65-9a57-76c912188814'::uuid, 'sq', 'Sepse logoja të bën të besoshësh shpejt, para se të kontrollosh'),
  ('dbd54f8c-d3d6-5c65-9a57-76c912188814'::uuid, 'en', 'Because the logo makes you trust quickly, before you check'),
  ('dbd54f8c-d3d6-5c65-9a57-76c912188814'::uuid, 'mk', 'Затоа што логото те наведува брзо да веруваш, пред да провериш'),
  ('726f7b5e-c6d9-534c-82bb-4ad2f287342b'::uuid, 'sq', 'Sepse ata janë punonjës të asaj organizate'),
  ('726f7b5e-c6d9-534c-82bb-4ad2f287342b'::uuid, 'en', 'Because they are employees of that organisation'),
  ('726f7b5e-c6d9-534c-82bb-4ad2f287342b'::uuid, 'mk', 'Затоа што тие се вработени во таа организација'),
  ('a6be0501-c966-53d2-9d35-adc5d46c85b7'::uuid, 'sq', 'Sepse nuk mund të shkruajnë emrin e tyre vetë'),
  ('a6be0501-c966-53d2-9d35-adc5d46c85b7'::uuid, 'en', 'Because they cannot write their own name'),
  ('a6be0501-c966-53d2-9d35-adc5d46c85b7'::uuid, 'mk', 'Затоа што не можат да го напишат своето име'),
  ('c4207a2b-941b-5047-99c7-c4906a8a2561'::uuid, 'sq', 'Të përgjigjë që ta qetësojë dhe të mos tregojë askënd'),
  ('c4207a2b-941b-5047-99c7-c4906a8a2561'::uuid, 'en', 'To reply in order to calm him down and not tell anyone'),
  ('c4207a2b-941b-5047-99c7-c4906a8a2561'::uuid, 'mk', 'Да одговори за да го smiri и да не му каже на никој'),
  ('0eb35ea1-9dea-5647-9796-60fc839f4a30'::uuid, 'sq', 'Të mos përgjigjë, të bëjë foto të mesazhit dhe t''ia tregojë menjëherë prindit'),
  ('0eb35ea1-9dea-5647-9796-60fc839f4a30'::uuid, 'en', 'To not reply, to take a picture of the message and to show it to a parent at once'),
  ('0eb35ea1-9dea-5647-9796-60fc839f4a30'::uuid, 'mk', 'Да не одговори, да прави слика од пораката и веднаш да ја покаже на родителот'),
  ('40f47de0-eaff-55ba-ad40-36f6777f8043'::uuid, 'sq', 'Të fshijë mesazhin dhe të mos i thotë askujt, sepse nuk ka qenë problem'),
  ('40f47de0-eaff-55ba-ad40-36f6777f8043'::uuid, 'en', 'To delete the message and not tell anyone, because there was no problem'),
  ('40f47de0-eaff-55ba-ad40-36f6777f8043'::uuid, 'mk', 'Да ја избрише пораката и да не му каже на никој, бидејќи немало проблем'),
  ('4edec24c-d914-5548-924c-e1266fe8ed00'::uuid, 'sq', 'Të kërkojë në internet nga kush mund të jetë dërguar'),
  ('4edec24c-d914-5548-924c-e1266fe8ed00'::uuid, 'en', 'To search online who might have sent it'),
  ('4edec24c-d914-5548-924c-e1266fe8ed00'::uuid, 'mk', 'Да пребара на интернет кој може да го испратил'),
  ('e39f12be-fd68-50bb-ba5e-09a69de1bbb9'::uuid, 'sq', 'Se ke bërë një gabim të madh'),
  ('e39f12be-fd68-50bb-ba5e-09a69de1bbb9'::uuid, 'en', 'That you have made a big mistake'),
  ('e39f12be-fd68-50bb-ba5e-09a69de1bbb9'::uuid, 'mk', 'Дека си направил голема грешка'),
  ('91ee2b66-0177-5411-9384-af4b3d77dce8'::uuid, 'sq', 'Se diçka nuk përshtatet me atë që prite dhe duhet të ndalesh'),
  ('91ee2b66-0177-5411-9384-af4b3d77dce8'::uuid, 'en', 'That something does not fit what you expected and you should stop'),
  ('91ee2b66-0177-5411-9384-af4b3d77dce8'::uuid, 'mk', 'Дека нешто не одговара на тоа што го очекував и треба да се запри'),
  ('f03a9001-c5a0-5cc7-937f-46fed40caa2f'::uuid, 'sq', 'Se ke bërë gjën për ndonjëri'),
  ('f03a9001-c5a0-5cc7-937f-46fed40caa2f'::uuid, 'en', 'That you lied to somebody'),
  ('f03a9001-c5a0-5cc7-937f-46fed40caa2f'::uuid, 'mk', 'Дека си излагал некој'),
  ('3aad0865-3fe2-51e3-94a8-2d5cae8dc5bc'::uuid, 'sq', 'Se telefoni ka një problem'),
  ('3aad0865-3fe2-51e3-94a8-2d5cae8dc5bc'::uuid, 'en', 'That the phone has a problem'),
  ('3aad0865-3fe2-51e3-94a8-2d5cae8dc5bc'::uuid, 'mk', 'Дека телефонот има проблем'),
  ('840b20f6-1d50-5405-87b6-08d3a5d04fb2'::uuid, 'sq', 'E saktë'),
  ('840b20f6-1d50-5405-87b6-08d3a5d04fb2'::uuid, 'en', 'True'),
  ('840b20f6-1d50-5405-87b6-08d3a5d04fb2'::uuid, 'mk', 'Тачно'),
  ('5f4f4942-6453-5cbf-b0a5-9eda288c8125'::uuid, 'sq', 'E pasaktë'),
  ('5f4f4942-6453-5cbf-b0a5-9eda288c8125'::uuid, 'en', 'False'),
  ('5f4f4942-6453-5cbf-b0a5-9eda288c8125'::uuid, 'mk', 'Неточно'),
  ('3496782d-24d3-5f8e-a4da-265cdfaf264e'::uuid, 'sq', 'Të mos përgjigjësh, sepse çdo përgjigje tregon se je aty'),
  ('3496782d-24d3-5f8e-a4da-265cdfaf264e'::uuid, 'en', 'To not reply, because every reply shows you are there'),
  ('3496782d-24d3-5f8e-a4da-265cdfaf264e'::uuid, 'mk', 'Да не одговориш, бидејќи секој одговор покажува дека си таму'),
  ('55b48179-457a-5293-af2a-9ba22f493876'::uuid, 'sq', 'Të ruash bërjen e mesazhit si provë'),
  ('55b48179-457a-5293-af2a-9ba22f493876'::uuid, 'en', 'To keep a record of the message as proof'),
  ('55b48179-457a-5293-af2a-9ba22f493876'::uuid, 'mk', 'Да ја зачуваш пораката како доказ'),
  ('d08e3cee-e7ce-5e1a-8c53-cc83f5bec2ed'::uuid, 'sq', 'T''i tregojë mesazhin një të rrituri të besuar'),
  ('d08e3cee-e7ce-5e1a-8c53-cc83f5bec2ed'::uuid, 'en', 'To show the message to a trusted adult'),
  ('d08e3cee-e7ce-5e1a-8c53-cc83f5bec2ed'::uuid, 'mk', 'Да ја покажеш пораката на доверлив возрасен'),
  ('6b6f41e6-66dc-5a34-8f43-c7300b5bdd91'::uuid, 'sq', 'Të përgjigjesh për të zbuluar kush është mesazhi'),
  ('6b6f41e6-66dc-5a34-8f43-c7300b5bdd91'::uuid, 'en', 'To reply in order to find out who the message is from'),
  ('6b6f41e6-66dc-5a34-8f43-c7300b5bdd91'::uuid, 'mk', 'Да одговориш за да откриеш кој е испратил пораката'),
  ('f0e8e6d1-e47d-510e-a10e-400f7f79475c'::uuid, 'sq', 'Sepse të rriturit e besuar nuk kanë kohë për fëmijë'),
  ('f0e8e6d1-e47d-510e-a10e-400f7f79475c'::uuid, 'en', 'Because trusted adults have no time for children'),
  ('f0e8e6d1-e47d-510e-a10e-400f7f79475c'::uuid, 'mk', 'Бидејќи доверливите возрасни немаат време за деца'),
  ('45e39a0c-e679-55a3-a62d-5fa4defcfb0b'::uuid, 'sq', 'Sepse është pikërisht ajo që pritet nga një i ri në këtë moshë'),
  ('45e39a0c-e679-55a3-a62d-5fa4defcfb0b'::uuid, 'en', 'Because it is exactly what is expected from a young person at this age'),
  ('45e39a0c-e679-55a3-a62d-5fa4defcfb0b'::uuid, 'mk', 'Бидејќи тоа е токму она што се очекува од млад човек на оваа возраст'),
  ('5f2e726d-5dea-540d-9095-6b1d7e832275'::uuid, 'sq', 'Sepse fëmijët duhet të zgjidhin çdo problem vetë'),
  ('5f2e726d-5dea-540d-9095-6b1d7e832275'::uuid, 'en', 'Because children must solve every problem alone'),
  ('5f2e726d-5dea-540d-9095-6b1d7e832275'::uuid, 'mk', 'Бидејќи децата мораат сами да ги решаваат сите проблеми'),
  ('647dee19-a55e-5f85-a2fc-7cbc07ea4934'::uuid, 'sq', 'Sepse mesazhi do të ketë gjithsesi problem'),
  ('647dee19-a55e-5f85-a2fc-7cbc07ea4934'::uuid, 'en', 'Because the message will always cause problems'),
  ('647dee19-a55e-5f85-a2fc-7cbc07ea4934'::uuid, 'mk', 'Бидејќи пораката секогаш ќе создава проблеми'),
  ('d7c9079e-bb27-5a9d-8099-2a34f382fbeb'::uuid, 'sq', 'Të ruajë bërjen, datën dhe emrin e përdoruesit, pastaj t''ia tregojë mesazhin mësuesit ose prindit'),
  ('d7c9079e-bb27-5a9d-8099-2a34f382fbeb'::uuid, 'en', 'To keep the record, the date and the username, then to show the message to the teacher or a parent'),
  ('d7c9079e-bb27-5a9d-8099-2a34f382fbeb'::uuid, 'mk', 'Да ја зачува пораката, датумот и корисничкото име, потоа да ја покаже на наставникот или родителот'),
  ('0b224097-c6ac-5a72-b6d4-a647fc1e83c3'::uuid, 'sq', 'Të fshijë mesazhin që të mos i shqetësojë askënd'),
  ('0b224097-c6ac-5a72-b6d4-a647fc1e83c3'::uuid, 'en', 'To delete the message so that nobody is troubled'),
  ('0b224097-c6ac-5a72-b6d4-a647fc1e83c3'::uuid, 'mk', 'Да ја избрише пораката за да не му создава грижа на никој'),
  ('0a45ae0e-c3c4-52aa-9d79-ddd9f0036f26'::uuid, 'sq', 'Të përgjigjë që të provojë nëse oferta është e vërtetë'),
  ('0a45ae0e-c3c4-52aa-9d79-ddd9f0036f26'::uuid, 'en', 'To reply in order to test whether the offer is real'),
  ('0a45ae0e-c3c4-52aa-9d79-ddd9f0036f26'::uuid, 'mk', 'Да одговори за да провери дали понудата е вистинска'),
  ('17967045-c4e2-5e4a-b3a4-07985f317d3a'::uuid, 'sq', 'Të presë deri në fund të ditës për të parë nëse vijnë edhe mesazhe të tjera'),
  ('17967045-c4e2-5e4a-b3a4-07985f317d3a'::uuid, 'en', 'To wait until the end of the day to see if other messages arrive'),
  ('17967045-c4e2-5e4a-b3a4-07985f317d3a'::uuid, 'mk', 'Да почека до крајот на денот да види дали доаѓаат други пораки'),
  ('7511b946-77d6-5b2f-865a-80eae66d57f4'::uuid, 'sq', 'Te administratori i platformës dhe te mësuesi ose prindi'),
  ('7511b946-77d6-5b2f-865a-80eae66d57f4'::uuid, 'en', 'To the platform administrator and to the teacher or a parent'),
  ('7511b946-77d6-5b2f-865a-80eae66d57f4'::uuid, 'mk', 'Кај администраторот на платформата и кај наставникот или родителот'),
  ('0bf84ba3-77e0-5b34-87d9-b50765bad7df'::uuid, 'sq', 'Vetëm te një mik që e di çdo gjë'),
  ('0bf84ba3-77e0-5b34-87d9-b50765bad7df'::uuid, 'en', 'Only to a friend who knows everything'),
  ('0bf84ba3-77e0-5b34-87d9-b50765bad7df'::uuid, 'mk', 'Само на пријател што зна сè'),
  ('78c75b5f-f788-5e12-be0f-d31a8408e90a'::uuid, 'sq', 'Te njerëzit që e kanë marrë të njëjtin mesazh'),
  ('78c75b5f-f788-5e12-be0f-d31a8408e90a'::uuid, 'en', 'To other people who received the same message'),
  ('78c75b5f-f788-5e12-be0f-d31a8408e90a'::uuid, 'mk', 'Кај луѓето што го добилеле истиот порака'),
  ('bb2ce1b7-9011-56cb-89b4-4469d0a48890'::uuid, 'sq', 'Asnjëkushit, sepse është vetëm kërkesë falënderimi'),
  ('bb2ce1b7-9011-56cb-89b4-4469d0a48890'::uuid, 'en', 'To nobody, because it is only a thank-you'),
  ('bb2ce1b7-9011-56cb-89b4-4469d0a48890'::uuid, 'mk', 'На никому, бидејќи тоа е само заблагодарност'),
  ('d43387bd-1d89-51ba-96ec-fac41d8999ba'::uuid, 'sq', 'E saktë'),
  ('d43387bd-1d89-51ba-96ec-fac41d8999ba'::uuid, 'en', 'True'),
  ('d43387bd-1d89-51ba-96ec-fac41d8999ba'::uuid, 'mk', 'Тачно'),
  ('37997e6d-2f04-54ac-9d10-686fe168e80b'::uuid, 'sq', 'E pasaktë'),
  ('37997e6d-2f04-54ac-9d10-686fe168e80b'::uuid, 'en', 'False'),
  ('37997e6d-2f04-54ac-9d10-686fe168e80b'::uuid, 'mk', 'Неточно'),
  ('e967f256-60f4-5f0d-89c0-249d958599b2'::uuid, 'sq', 'Bërjen e mesazhit'),
  ('e967f256-60f4-5f0d-89c0-249d958599b2'::uuid, 'en', 'The text of the message'),
  ('e967f256-60f4-5f0d-89c0-249d958599b2'::uuid, 'mk', 'Содржината на пораката'),
  ('2175ae21-e6c8-56b0-b90d-01dc38902723'::uuid, 'sq', 'Datën kur e morët'),
  ('2175ae21-e6c8-56b0-b90d-01dc38902723'::uuid, 'en', 'The date you received it'),
  ('2175ae21-e6c8-56b0-b90d-01dc38902723'::uuid, 'mk', 'Датумот кога е добиена'),
  ('3570c694-059c-5da9-92bc-dc4d03350e4b'::uuid, 'sq', 'Emrin e përdoruesit ose adresën'),
  ('3570c694-059c-5da9-92bc-dc4d03350e4b'::uuid, 'en', 'The username or the address'),
  ('3570c694-059c-5da9-92bc-dc4d03350e4b'::uuid, 'mk', 'Корисничкото име или адресата'),
  ('80c2d485-d8de-5a70-9f61-f3cea12a2759'::uuid, 'sq', 'Numrin e telefonit tënd'),
  ('80c2d485-d8de-5a70-9f61-f3cea12a2759'::uuid, 'en', 'Your own phone number'),
  ('80c2d485-d8de-5a70-9f61-f3cea12a2759'::uuid, 'mk', 'Твојот сопствен број на телефон'),
  ('76a7882f-c742-542b-9000-76f90a8852cc'::uuid, 'sq', 'Sepse administratori i platformës e ndryshon gjithçka'),
  ('76a7882f-c742-542b-9000-76f90a8852cc'::uuid, 'en', 'Because the platform administrator changes everything'),
  ('76a7882f-c742-542b-9000-76f90a8852cc'::uuid, 'mk', 'Бидејќи администраторот на платформата менува сè'),
  ('a9a6bed4-015e-5d88-803c-d16e0adae6c7'::uuid, 'sq', 'Sepse i ndalon të njëjtit mashtrim të arrijë te nxënës të tjerë'),
  ('a9a6bed4-015e-5d88-803c-d16e0adae6c7'::uuid, 'en', 'Because it stops the same trick from reaching other students'),
  ('a9a6bed4-015e-5d88-803c-d16e0adae6c7'::uuid, 'mk', 'Бидејќи го спречува истиот трик да стигне до другите ученици'),
  ('b9999a37-8af2-576c-9d22-95727175182e'::uuid, 'sq', 'Sepse mesazhi zhvillohet vetë'),
  ('b9999a37-8af2-576c-9d22-95727175182e'::uuid, 'en', 'Because the message disappears by itself'),
  ('b9999a37-8af2-576c-9d22-95727175182e'::uuid, 'mk', 'Бидејќи пораката сама исчезнува'),
  ('8c398fa0-9c6f-5a18-9e19-4954b1b63130'::uuid, 'sq', 'Sepse të tjerët e shohin raportin dhe kanë frikë'),
  ('8c398fa0-9c6f-5a18-9e19-4954b1b63130'::uuid, 'en', 'Because the others see the report and get scared'),
  ('8c398fa0-9c6f-5a18-9e19-4954b1b63130'::uuid, 'mk', 'Бидејќи останатите го гледаат пријавата и се плашат'),
  ('ce287b7e-b004-5064-98d9-ac3202b31a99'::uuid, 'sq', 'T''i fshijë menjëherë gjithçka dhe të vazhdojë të luajë lojëra'),
  ('ce287b7e-b004-5064-98d9-ac3202b31a99'::uuid, 'en', 'To delete everything at once and go on playing games'),
  ('ce287b7e-b004-5064-98d9-ac3202b31a99'::uuid, 'mk', 'Веднаш да ги избрише сè и да продолжи да игра игри'),
  ('82bb89bb-f652-5695-b475-1d5bebb6a28d'::uuid, 'sq', 'Të tregojë prindit, të kontrollohen fotot dhe llogaritë, të hiqen llogaritë e huaja dhe të caktohet kod i ri para përdorimit'),
  ('82bb89bb-f652-5695-b475-1d5bebb6a28d'::uuid, 'en', 'To show the parent, have the photos and accounts checked, remove the other people''s accounts and set a new code before using it'),
  ('82bb89bb-f652-5695-b475-1d5bebb6a28d'::uuid, 'mk', 'Да му ја покаже на родителот, да се проверат фотографиите и сметките, да се отстранат туѓите сметки и да се постави нов код пред употреба'),
  ('f52e2a48-23fa-56b1-ab36-f76e37bbaa68'::uuid, 'sq', 'Të krijojë një llogari të re dhe të mos kujdeset për atë tjetrën'),
  ('f52e2a48-23fa-56b1-ab36-f76e37bbaa68'::uuid, 'en', 'To create a new account and not worry about the other one'),
  ('f52e2a48-23fa-56b1-ab36-f76e37bbaa68'::uuid, 'mk', 'Да создаде нова сметка и да не се загрижува за другата'),
  ('9d15c0d7-8f0d-5f37-8d31-3cb1056ce9e0'::uuid, 'sq', 'T''ia japë telefonin një shoku për ta provuar dhe për të parë nëse punon'),
  ('9d15c0d7-8f0d-5f37-8d31-3cb1056ce9e0'::uuid, 'en', 'To give the phone to a friend to try and see if it works'),
  ('9d15c0d7-8f0d-5f37-8d31-3cb1056ce9e0'::uuid, 'mk', 'Да му го даде телефонот на пријателот да го проба и да види дали работи'),
  ('61a005b4-0032-5187-a70f-5d089e96e1f2'::uuid, 'sq', 'Shtojnë vetëm ngjyra të reja në ikonat'),
  ('61a005b4-0032-5187-a70f-5d089e96e1f2'::uuid, 'en', 'They only add new colours to the icons'),
  ('61a005b4-0032-5187-a70f-5d089e96e1f2'::uuid, 'mk', 'Само додаваат нови бои на иконите'),
  ('b9fc9ee9-f766-5979-b464-e8216000f7ec'::uuid, 'sq', 'Korrigjojnë gabime që mund të përdoren për të hyrë në pajisje të tjera'),
  ('b9fc9ee9-f766-5979-b464-e8216000f7ec'::uuid, 'en', 'They fix errors that can be used to get into other devices'),
  ('b9fc9ee9-f766-5979-b464-e8216000f7ec'::uuid, 'mk', 'Поправуваат грешки што можат да се искористат за влегување во други уреди'),
  ('e404dd03-9707-5b53-89d1-5c87334d8ee1'::uuid, 'sq', 'Heksin të gjitha fotografitë nga telefoni'),
  ('e404dd03-9707-5b53-89d1-5c87334d8ee1'::uuid, 'en', 'They delete all the photos from the phone'),
  ('e404dd03-9707-5b53-89d1-5c87334d8ee1'::uuid, 'mk', 'Ги бришат сите фотографии од телефонот'),
  ('bf913c3a-beb1-57d4-a6e0-7e90b90697bb'::uuid, 'sq', 'Ndryshojnë automatikisht kodin e ekranit'),
  ('bf913c3a-beb1-57d4-a6e0-7e90b90697bb'::uuid, 'en', 'They change the screen code automatically'),
  ('bf913c3a-beb1-57d4-a6e0-7e90b90697bb'::uuid, 'mk', 'Автоматски го менуваат кодот за екран'),
  ('986fdcf5-7031-50d0-91d1-20137d048af9'::uuid, 'sq', 'E saktë'),
  ('986fdcf5-7031-50d0-91d1-20137d048af9'::uuid, 'en', 'True'),
  ('986fdcf5-7031-50d0-91d1-20137d048af9'::uuid, 'mk', 'Тачно'),
  ('d90f0d4d-7049-5440-b180-d7d1fbbdd473'::uuid, 'sq', 'E pasaktë'),
  ('d90f0d4d-7049-5440-b180-d7d1fbbdd473'::uuid, 'en', 'False'),
  ('d90f0d4d-7049-5440-b180-d7d1fbbdd473'::uuid, 'mk', 'Неточно'),
  ('8baf57d4-3a48-5615-aaa5-6f538c3f54a5'::uuid, 'sq', 'Të dalë vetë me kodin e vetë të ekranit'),
  ('8baf57d4-3a48-5615-aaa5-6f538c3f54a5'::uuid, 'en', 'To unlock it with their own screen code'),
  ('8baf57d4-3a48-5615-aaa5-6f538c3f54a5'::uuid, 'mk', 'Да се отклучува со својот код за екран'),
  ('397299b9-98e4-51a6-b9bf-0835b63128c6'::uuid, 'sq', 'Të mos e shkruajë kodin me laps në një kuti'),
  ('397299b9-98e4-51a6-b9bf-0835b63128c6'::uuid, 'en', 'To not write the code on a box with a pencil'),
  ('397299b9-98e4-51a6-b9bf-0835b63128c6'::uuid, 'mk', 'Да не го пишува кодот со молив на кутија'),
  ('f0abbeac-80de-5631-a251-3fae5da8a89f'::uuid, 'sq', 'Të mos ia thotë kodin kujtdo që e kërkon'),
  ('f0abbeac-80de-5631-a251-3fae5da8a89f'::uuid, 'en', 'To not say the code to anyone who asks for it'),
  ('f0abbeac-80de-5631-a251-3fae5da8a89f'::uuid, 'mk', 'Да не му го кажува кодот на секој што го бара'),
  ('31be6a5c-a05c-56d9-980b-e72fe289fb63'::uuid, 'sq', 'Të ndryshojë kodin çdo javë, edhe pa arsye'),
  ('31be6a5c-a05c-56d9-980b-e72fe289fb63'::uuid, 'en', 'To change the code every week, even without a reason'),
  ('31be6a5c-a05c-56d9-980b-e72fe289fb63'::uuid, 'mk', 'Да го менува кодот секоја недела, дури и без причина'),
  ('ce3c6c97-b7da-589c-89b8-c31f96091a31'::uuid, 'sq', 'Sepse telefoni duhet të bjerë krejt i ri në çdo mbrëmje'),
  ('ce3c6c97-b7da-589c-89b8-c31f96091a31'::uuid, 'en', 'Because the phone must be completely new every evening'),
  ('ce3c6c97-b7da-589c-89b8-c31f96091a31'::uuid, 'mk', 'Затоа што телефонот мора да биде сосема нов секоја вечер'),
  ('19811718-1362-5a28-9bae-d4b764a994a0'::uuid, 'sq', 'Sepse vonuarit i lë gabimet e vjetra të hapura për një kohë të gjatë'),
  ('19811718-1362-5a28-9bae-d4b764a994a0'::uuid, 'en', 'Because postponing leaves the old errors open for a long time'),
  ('19811718-1362-5a28-9bae-d4b764a994a0'::uuid, 'mk', 'Затоа што одложувањето ги остава старите грешки отворени долго време'),
  ('a9f45732-8f6b-5c0e-b55b-e95e827dd0a5'::uuid, 'sq', 'Sepse kështu fëmija mëson të shkruajë vetë'),
  ('a9f45732-8f6b-5c0e-b55b-e95e827dd0a5'::uuid, 'en', 'Because that way the child learns to type by herself'),
  ('a9f45732-8f6b-5c0e-b55b-e95e827dd0a5'::uuid, 'mk', 'Затоа што така детето учи да пишува само'),
  ('67a9d21a-524a-5e6f-bebb-434249d9d40d'::uuid, 'sq', 'Sepse azhurnimet funksionojnë vetëm një herë në muaj'),
  ('67a9d21a-524a-5e6f-bebb-434249d9d40d'::uuid, 'en', 'Because updates only work once a month'),
  ('67a9d21a-524a-5e6f-bebb-434249d9d40d'::uuid, 'mk', 'Затоа што ажурирањата работат само еднаш месечно'),
  ('a9e8b9e6-74e7-54c8-8a04-098b032afbde'::uuid, 'sq', 'Të hyjë në email, sepse fjalëkalimi i saj është i vështirë për t''u gjetur'),
  ('a9e8b9e6-74e7-54c8-8a04-098b032afbde'::uuid, 'en', 'To sign in to email, because her password is hard to guess'),
  ('a9e8b9e6-74e7-54c8-8a04-098b032afbde'::uuid, 'mk', 'Да се најави на е-поштата, бидејќи нејзината лозинка е тешко да се погоди'),
  ('8664eeb5-7dd7-504b-bf53-faa79cbf6184'::uuid, 'sq', 'Të mos hyjë në email, bankë ose ndonjë llogari me fjalëkalim në rrjetin publik, dhe të përdorë internetin e telefonit ose hotspot-in'),
  ('8664eeb5-7dd7-504b-bf53-faa79cbf6184'::uuid, 'en', 'To not sign in to email, bank or any account with a password on the public network, and to use the phone''s internet or the hotspot instead'),
  ('8664eeb5-7dd7-504b-bf53-faa79cbf6184'::uuid, 'mk', 'Да не се најавува на е-пошта, банка или која било сметка со лозинка на јавната мрежа, и да користи интернет на телефонот или hotspot-от'),
  ('b654404f-8b44-51a1-aa88-1cdef0d3414f'::uuid, 'sq', 'Të hyjë vetëm në një llogari lojëre, sepse ajo nuk ka të dhëna të rëndësishme'),
  ('b654404f-8b44-51a1-aa88-1cdef0d3414f'::uuid, 'en', 'To sign in only to a game account, because that has no important data'),
  ('b654404f-8b44-51a1-aa88-1cdef0d3414f'::uuid, 'mk', 'Да се најави само на играчка сметка, бидејќи таа нема важни податоци'),
  ('e0b07e90-8d50-58d0-8c7a-1134ec1dd43c'::uuid, 'sq', 'Të kërkojë nga kafeneja që të ndryshojnë fjalëkalimin e rrjetit para se të lidhet'),
  ('e0b07e90-8d50-58d0-8c7a-1134ec1dd43c'::uuid, 'en', 'To ask the cafe to change the network password before connecting'),
  ('e0b07e90-8d50-58d0-8c7a-1134ec1dd43c'::uuid, 'mk', 'Да го побара од кафенето да ја сменат лозинката на мрежата пред да се поврзе'),
  ('588c0290-92b4-5e85-87b1-38bdb48a92a9'::uuid, 'sq', 'Wi-Fi-ja publike është gjithmonë më e shpejtë'),
  ('588c0290-92b4-5e85-87b1-38bdb48a92a9'::uuid, 'en', 'Public Wi-Fi is always faster'),
  ('588c0290-92b4-5e85-87b1-38bdb48a92a9'::uuid, 'mk', 'Јавниот Wi-Fi секогаш е побрз'),
  ('f763c5ef-65d7-5f2b-b699-00b722ba6ed3'::uuid, 'sq', 'Në rrjetin publik mund të keti pajisje të tjera që mund të shohin çfarë po dërgon'),
  ('f763c5ef-65d7-5f2b-b699-00b722ba6ed3'::uuid, 'en', 'On a public network there may be other devices that could see what you send'),
  ('f763c5ef-65d7-5f2b-b699-00b722ba6ed3'::uuid, 'mk', 'На јавна мрежа може да има други уреди што можат да го видат тоа што го испраќаш'),
  ('a14cd040-9fb6-5d23-9c58-a3c105a5bd13'::uuid, 'sq', 'Wi-Fi-ja publike nuk harxhon fare bateri'),
  ('a14cd040-9fb6-5d23-9c58-a3c105a5bd13'::uuid, 'en', 'Public Wi-Fi uses no battery at all'),
  ('a14cd040-9fb6-5d23-9c58-a3c105a5bd13'::uuid, 'mk', 'Јавниот Wi-Fi воопшто не троши батерија'),
  ('9efe8c55-6711-50ec-b89d-f3fe724eeeee'::uuid, 'sq', 'Rrjeti publik fshihet më shumë nga të tjerët se ai i shtëpisë'),
  ('9efe8c55-6711-50ec-b89d-f3fe724eeeee'::uuid, 'en', 'The public network is hidden from others more than the home one'),
  ('9efe8c55-6711-50ec-b89d-f3fe724eeeee'::uuid, 'mk', 'Јавната мрежа е поскривена од другите отколку домашната'),
  ('fd827702-6c90-5eac-8a20-e4ce314b6d29'::uuid, 'sq', 'E saktë'),
  ('fd827702-6c90-5eac-8a20-e4ce314b6d29'::uuid, 'en', 'True'),
  ('fd827702-6c90-5eac-8a20-e4ce314b6d29'::uuid, 'mk', 'Тачно'),
  ('147bff0e-5efc-50fc-8802-4df48b4a69a3'::uuid, 'sq', 'E pasaktë'),
  ('147bff0e-5efc-50fc-8802-4df48b4a69a3'::uuid, 'en', 'False'),
  ('147bff0e-5efc-50fc-8802-4df48b4a69a3'::uuid, 'mk', 'Неточно'),
  ('b526a024-e540-529c-b44e-6f5a8993bcae'::uuid, 'sq', 'Të mos hyjë në bankë ose email në rrjetin publik'),
  ('b526a024-e540-529c-b44e-6f5a8993bcae'::uuid, 'en', 'To not sign in to the bank or email on the public network'),
  ('b526a024-e540-529c-b44e-6f5a8993bcae'::uuid, 'mk', 'Да не се најавува во банката или на е-поштата на јавната мрежа'),
  ('c30e7435-6aa2-51ab-90ab-b9ab62b1d240'::uuid, 'sq', 'Të përdorë hotspot-in e telefonit të vet për mikun'),
  ('c30e7435-6aa2-51ab-90ab-b9ab62b1d240'::uuid, 'en', 'To use the phone''s own hotspot for a friend'),
  ('c30e7435-6aa2-51ab-90ab-b9ab62b1d240'::uuid, 'mk', 'Да го користи сопствениот hotspot на телефонот за пријателот'),
  ('f708d560-41e8-5e4a-9986-5af9c696ebd0'::uuid, 'sq', 'Të kontrollojë lejet e aplikacioneve dhe të mos japë vendndodhje pa nevojë'),
  ('f708d560-41e8-5e4a-9986-5af9c696ebd0'::uuid, 'en', 'To check app permissions and not give location without a reason'),
  ('f708d560-41e8-5e4a-9986-5af9c696ebd0'::uuid, 'mk', 'Да ги провери дозволите на апликациите и да не дава локација без причина'),
  ('c7bc137b-2781-59de-92d2-7f5a6e5817ee'::uuid, 'sq', 'Të ndajë fjalëkalimin e Wi-Fi-të me një mik për ta ndihmuar'),
  ('c7bc137b-2781-59de-92d2-7f5a6e5817ee'::uuid, 'en', 'To share the Wi-Fi password with a friend to help him'),
  ('c7bc137b-2781-59de-92d2-7f5a6e5817ee'::uuid, 'mk', 'Да ја сподели лозинката на Wi-Fi со пријателот за да му помогне'),
  ('97aaa5af-6114-5e43-b9d3-c9847895cbd1'::uuid, 'sq', 'Një program që e bën internetin shumë të shpejtë'),
  ('97aaa5af-6114-5e43-b9d3-c9847895cbd1'::uuid, 'en', 'A program that makes the internet much faster'),
  ('97aaa5af-6114-5e43-b9d3-c9847895cbd1'::uuid, 'mk', 'Програма што го прави интернетот многу побрз'),
  ('9f285142-4458-5b9a-b2b5-41f23e386ad5'::uuid, 'sq', 'Një tunel i sigurt brenda rrjetit publik që fsheh çfarë po dërgon'),
  ('9f285142-4458-5b9a-b2b5-41f23e386ad5'::uuid, 'en', 'A secure tunnel inside a public network that hides what you send'),
  ('9f285142-4458-5b9a-b2b5-41f23e386ad5'::uuid, 'mk', 'Безбеден тунел во јавната мрежа што го крие тоа што го испраќаш'),
  ('62cef3fa-3a17-566b-99de-1d2c28ff8600'::uuid, 'sq', 'Një lloj i ri i Wi-Fi-të publik'),
  ('62cef3fa-3a17-566b-99de-1d2c28ff8600'::uuid, 'en', 'A new kind of public Wi-Fi'),
  ('62cef3fa-3a17-566b-99de-1d2c28ff8600'::uuid, 'mk', 'Нов вид јавен Wi-Fi'),
  ('b0dc9911-0601-5111-bea4-143701d131f5'::uuid, 'sq', 'Një mbrojtje që e bën telefonin të mos ndërpritet'),
  ('b0dc9911-0601-5111-bea4-143701d131f5'::uuid, 'en', 'A protection that keeps the phone from switching off'),
  ('b0dc9911-0601-5111-bea4-143701d131f5'::uuid, 'mk', 'Заштита што го спречува телефонот да се исклучи'),
  ('f3da8292-2fce-522b-980d-d4925c75ee86'::uuid, 'sq', 'Të kërkojë nga shokët foto të reja dhe t''i ruajë ato si kopje të re'),
  ('f3da8292-2fce-522b-980d-d4925c75ee86'::uuid, 'en', 'To ask friends for new photos and save those as the new backup'),
  ('f3da8292-2fce-522b-980d-d4925c75ee86'::uuid, 'mk', 'Да побара нови фотографии од пријателите и да ги зачува како нова копија'),
  ('4f9ba344-9639-5f49-aee6-0aca68db4353'::uuid, 'sq', 'Të marrë ose të blejë një telefon tjetër dhe të rikthejë fotot e skedarët nga kopja e ruajtur'),
  ('4f9ba344-9639-5f49-aee6-0aca68db4353'::uuid, 'en', 'To get or buy another phone and restore the photos and files from the saved copy'),
  ('4f9ba344-9639-5f49-aee6-0aca68db4353'::uuid, 'mk', 'Да земе или купи друг телефон и да ги врати фотографиите и датотеките од зачуваната копија'),
  ('221d68e6-aeb8-5ccb-b5c1-5a204d85e3f3'::uuid, 'sq', 'Të mos bëjë më asgjë, sepse të dhënat humbën përgjithmonë'),
  ('221d68e6-aeb8-5ccb-b5c1-5a204d85e3f3'::uuid, 'en', 'To do nothing more, because the data is lost forever'),
  ('221d68e6-aeb8-5ccb-b5c1-5a204d85e3f3'::uuid, 'mk', 'Да не прави ништо повеќе, бидејќи податоците се загубени засекогаш'),
  ('d7dcb13f-92f1-528a-816f-36c9db06ac8d'::uuid, 'sq', 'Të krijojë një llogari të re me emrat e shokëve për t''i rikthyer mesazhet'),
  ('d7dcb13f-92f1-528a-816f-36c9db06ac8d'::uuid, 'en', 'To create a new account with the friends'' names to bring back the messages'),
  ('d7dcb13f-92f1-528a-816f-36c9db06ac8d'::uuid, 'mk', 'Да создаде нова сметка со имињата на пријателите за да ги врати пораките'),
  ('71f00751-026f-5b44-ac62-2ebe5c21467e'::uuid, 'sq', 'Vetëm brenda telefonit, në një dosje të veçantë'),
  ('71f00751-026f-5b44-ac62-2ebe5c21467e'::uuid, 'en', 'Only inside the phone, in a special folder'),
  ('71f00751-026f-5b44-ac62-2ebe5c21467e'::uuid, 'mk', 'Само внатре во телефонот, во специјална папка'),
  ('c80ef91a-82a3-5ad3-bfd6-b2e40c36beda'::uuid, 'sq', 'Në një vend tjetër, si llogaria cloud e familjes ose një disk i vogël në shtëpi'),
  ('c80ef91a-82a3-5ad3-bfd6-b2e40c36beda'::uuid, 'en', 'In another place, such as the family cloud account or a small disk at home'),
  ('c80ef91a-82a3-5ad3-bfd6-b2e40c36beda'::uuid, 'mk', 'На друго место, како облачната сметка на семејството или мал диск дома'),
  ('010b97a8-d5eb-5d1d-b711-184839878cbc'::uuid, 'sq', 'Në mesazhet që familja i dërgon njëri-tjetrit'),
  ('010b97a8-d5eb-5d1d-b711-184839878cbc'::uuid, 'en', 'In the messages the family sends to each other'),
  ('010b97a8-d5eb-5d1d-b711-184839878cbc'::uuid, 'mk', 'Во пораките што семејството си ги испраќа еден на друг'),
  ('06e12aae-373d-5b1c-996f-c7ec64d0f2ae'::uuid, 'sq', 'Në një kanal video me shokët'),
  ('06e12aae-373d-5b1c-996f-c7ec64d0f2ae'::uuid, 'en', 'In a video channel with friends'),
  ('06e12aae-373d-5b1c-996f-c7ec64d0f2ae'::uuid, 'mk', 'Во видео канал со пријателите'),
  ('c659bbf5-d9e9-5019-bc31-1935de24b50a'::uuid, 'sq', 'E saktë'),
  ('c659bbf5-d9e9-5019-bc31-1935de24b50a'::uuid, 'en', 'True'),
  ('c659bbf5-d9e9-5019-bc31-1935de24b50a'::uuid, 'mk', 'Тачно'),
  ('a64485e4-f9be-5e51-b393-55a6fc912f86'::uuid, 'sq', 'E pasaktë'),
  ('a64485e4-f9be-5e51-b393-55a6fc912f86'::uuid, 'en', 'False'),
  ('a64485e4-f9be-5e51-b393-55a6fc912f86'::uuid, 'mk', 'Неточно'),
  ('266258f6-a0c2-5fa5-9900-d38b078e7608'::uuid, 'sq', 'Fotot'),
  ('266258f6-a0c2-5fa5-9900-d38b078e7608'::uuid, 'en', 'The photos'),
  ('266258f6-a0c2-5fa5-9900-d38b078e7608'::uuid, 'mk', 'Фотографиите'),
  ('5e8e2780-e05e-5c03-ba12-0a8c44f9d1e2'::uuid, 'sq', 'Detyrat e shkollës'),
  ('5e8e2780-e05e-5c03-ba12-0a8c44f9d1e2'::uuid, 'en', 'The school assignments'),
  ('5e8e2780-e05e-5c03-ba12-0a8c44f9d1e2'::uuid, 'mk', 'Домашното од училиштето'),
  ('20f34a23-10ea-5067-ab79-bf44e06bf99d'::uuid, 'sq', 'Mesazhet dhe kontaktet'),
  ('20f34a23-10ea-5067-ab79-bf44e06bf99d'::uuid, 'en', 'The messages and contacts'),
  ('20f34a23-10ea-5067-ab79-bf44e06bf99d'::uuid, 'mk', 'Пораките и контактите'),
  ('8a1970ad-ec44-5eef-a26d-8831f56482f8'::uuid, 'sq', 'Vetëm fotografitë e fundit të ditës'),
  ('8a1970ad-ec44-5eef-a26d-8831f56482f8'::uuid, 'en', 'Only the photos from the last day'),
  ('8a1970ad-ec44-5eef-a26d-8831f56482f8'::uuid, 'mk', 'Само фотографиите од последниот ден'),
  ('59456b96-fdf7-5f08-ac05-631ab46fe828'::uuid, 'sq', 'Sepse ekziston në listën e pajisjeve të telefonit'),
  ('59456b96-fdf7-5f08-ac05-631ab46fe828'::uuid, 'en', 'Because it shows up in the list of the phone''s items'),
  ('59456b96-fdf7-5f08-ac05-631ab46fe828'::uuid, 'mk', 'Бидејќи се појавува на листата на работите на телефонот'),
  ('720b52e1-934d-5942-b4a2-d3a29fd5bc42'::uuid, 'sq', 'Sepse hapet herë pas here dhe kontrollon se skedarët janë atje'),
  ('720b52e1-934d-5942-b4a2-d3a29fd5bc42'::uuid, 'en', 'Because you open it from time to time and check that the files are there'),
  ('720b52e1-934d-5942-b4a2-d3a29fd5bc42'::uuid, 'mk', 'Бидејќи ја отвораш одвреме-навреме и проверуваш дека датотеките се таму'),
  ('ea22dd8b-3c26-50fc-b9e5-e90d14c49773'::uuid, 'sq', 'Sepse telefoni tregon një ikonë të vogël të backup-it'),
  ('ea22dd8b-3c26-50fc-b9e5-e90d14c49773'::uuid, 'en', 'Because the phone shows a small backup icon'),
  ('ea22dd8b-3c26-50fc-b9e5-e90d14c49773'::uuid, 'mk', 'Бидејќи телефонот прикажува мала иконица за копијата'),
  ('693e0d54-69c8-51c4-9a6c-0e517c785f54'::uuid, 'sq', 'Sepse koha e kopjes është shkruar në ekran'),
  ('693e0d54-69c8-51c4-9a6c-0e517c785f54'::uuid, 'en', 'Because the time of the copy is written on the screen'),
  ('693e0d54-69c8-51c4-9a6c-0e517c785f54'::uuid, 'mk', 'Бидејќи времето на копијата е исписано на екранот'),
  ('05f3aadb-1f68-5d45-a9df-f48aad8567e0'::uuid, 'sq', 'Të fshijë historikun dhe të presë që reklama të ndalojnë'),
  ('05f3aadb-1f68-5d45-a9df-f48aad8567e0'::uuid, 'en', 'To clear the history and expect the ads to stop'),
  ('05f3aadb-1f68-5d45-a9df-f48aad8567e0'::uuid, 'mk', 'Да ја избрише историјата и да очекува дека рекламите ќе престанат'),
  ('39d5d2b0-74e6-5929-b2ca-d076bf0062b4'::uuid, 'sq', 'Të kontrollojë cilat aplikacione kanë leje vendndodhjeje dhe t''i kufizojë vetëm aty ku i duhen'),
  ('39d5d2b0-74e6-5929-b2ca-d076bf0062b4'::uuid, 'en', 'To check which apps have location permission and limit it to the ones that need it'),
  ('39d5d2b0-74e6-5929-b2ca-d076bf0062b4'::uuid, 'mk', 'Да провери кои апликации имаат дозвола за локација и да ја ограничи само каде што им треба'),
  ('d8412f87-077d-5c3f-8cae-1fb8f7429245'::uuid, 'sq', 'Të kërkojë në internet për një program q''i fshih reklama'),
  ('d8412f87-077d-5c3f-8cae-1fb8f7429245'::uuid, 'en', 'To search online for a program that blocks ads'),
  ('d8412f87-077d-5c3f-8cae-1fb8f7429245'::uuid, 'mk', 'Да бара на интернет програма што ги крие рекламите'),
  ('fcf5f67f-dcd0-5332-a2b7-9cbaaf88add0'::uuid, 'sq', 'Të ndryshojë emrin e llogarisë për të mos u njohur më'),
  ('fcf5f67f-dcd0-5332-a2b7-9cbaaf88add0'::uuid, 'en', 'To change the account name so nobody recognises her'),
  ('fcf5f67f-dcd0-5332-a2b7-9cbaaf88add0'::uuid, 'mk', 'Да го смени името на сметката за да не ја познаваат повеќе'),
  ('b46696a8-a7af-5068-af07-3f8725aac039'::uuid, 'sq', 'Se asgjë nuk është ruajtur askund tjetër'),
  ('b46696a8-a7af-5068-af07-3f8725aac039'::uuid, 'en', 'That nothing was stored anywhere else'),
  ('b46696a8-a7af-5068-af07-3f8725aac039'::uuid, 'mk', 'Дека ништо не е зачувано никаде друго'),
  ('dee6bad5-1b90-5a46-8252-15d503b2fc23'::uuid, 'sq', 'Se hiqet vetëm një gjurmë, ndërsa të tjerat mund të mbeten në serverë dhe në modelet e reklamave'),
  ('dee6bad5-1b90-5a46-8252-15d503b2fc23'::uuid, 'en', 'That only one trace is removed, while others may stay on servers and in ad models'),
  ('dee6bad5-1b90-5a46-8252-15d503b2fc23'::uuid, 'mk', 'Дека се отстранува само еден траг, а другите може да останат на серверите и во моделите на рекламите'),
  ('b186b6e7-572e-55bc-b10e-0622ca9c82a7'::uuid, 'sq', 'Se llogaria bëhet krejt e re'),
  ('b186b6e7-572e-55bc-b10e-0622ca9c82a7'::uuid, 'en', 'That the account becomes completely new'),
  ('b186b6e7-572e-55bc-b10e-0622ca9c82a7'::uuid, 'mk', 'Дека сметката станува сосема нова'),
  ('1386558b-95df-5645-87ff-b35de3f5a1e0'::uuid, 'sq', 'Se reklama nuk do të shfaqen më kurrë'),
  ('1386558b-95df-5645-87ff-b35de3f5a1e0'::uuid, 'en', 'That ads will never appear again'),
  ('1386558b-95df-5645-87ff-b35de3f5a1e0'::uuid, 'mk', 'Дека рекламите повеќе никогаш нема да се појавуваат'),
  ('fa53cff4-f13a-5520-b65c-cfcba73c92c6'::uuid, 'sq', 'E saktë'),
  ('fa53cff4-f13a-5520-b65c-cfcba73c92c6'::uuid, 'en', 'True'),
  ('fa53cff4-f13a-5520-b65c-cfcba73c92c6'::uuid, 'mk', 'Тачно'),
  ('322fb0dd-beed-59b4-91e1-00d2c3389705'::uuid, 'sq', 'E pasaktë'),
  ('322fb0dd-beed-59b4-91e1-00d2c3389705'::uuid, 'en', 'False'),
  ('322fb0dd-beed-59b4-91e1-00d2c3389705'::uuid, 'mk', 'Неточно'),
  ('9813f532-d8c8-529f-a27c-63797217dd2b'::uuid, 'sq', 'Të shosh cilat aplikacione kanë leje vendndodhjeje'),
  ('9813f532-d8c8-529f-a27c-63797217dd2b'::uuid, 'en', 'To check which apps have location permission'),
  ('9813f532-d8c8-529f-a27c-63797217dd2b'::uuid, 'mk', 'Да провери кои апликации имаат дозвола за локација'),
  ('ed412f29-e9cc-529e-aa82-284ff0eb9224'::uuid, 'sq', 'Të pranosh ose të refuzosh kukitë që ofrojnë faqet'),
  ('ed412f29-e9cc-529e-aa82-284ff0eb9224'::uuid, 'en', 'To accept or refuse the cookies that sites offer'),
  ('ed412f29-e9cc-529e-aa82-284ff0eb9224'::uuid, 'mk', 'Да прифатиш или одбиеш колачињата што ги нудат сајтовите'),
  ('30091759-d230-53e1-85a1-7fb9a6985d2b'::uuid, 'sq', 'Të shosh cilat pajisje janë lidhur me llogarinë tënde'),
  ('30091759-d230-53e1-85a1-7fb9a6985d2b'::uuid, 'en', 'To check which devices are connected to your account'),
  ('30091759-d230-53e1-85a1-7fb9a6985d2b'::uuid, 'mk', 'Да провери кои уреди се поврзани со твојата сметка'),
  ('d0de5cef-1193-5b04-af4c-f6923ac4468f'::uuid, 'sq', 'Të krijosh një llogari të re për çdo temë që të intereson'),
  ('d0de5cef-1193-5b04-af4c-f6923ac4468f'::uuid, 'en', 'To create a new account for every topic that interests you'),
  ('d0de5cef-1193-5b04-af4c-f6923ac4468f'::uuid, 'mk', 'Да создаваш нова сметка за секоја тема што те интересува'),
  ('b25167ed-1f6b-51f6-92b0-210c9c15bc1b'::uuid, 'sq', 'A po më shikon dikush tani?'),
  ('b25167ed-1f6b-51f6-92b0-210c9c15bc1b'::uuid, 'en', 'Is someone watching me right now?'),
  ('b25167ed-1f6b-51f6-92b0-210c9c15bc1b'::uuid, 'mk', 'Дали ме гледа некој сега?'),
  ('a9746d9d-31c7-5593-97bc-e9e7a48f3f9a'::uuid, 'sq', 'Kush do të shohë çfarë bëj dhe për çfarë e dua?'),
  ('a9746d9d-31c7-5593-97bc-e9e7a48f3f9a'::uuid, 'en', 'Who will get to see what I do and what I like?'),
  ('a9746d9d-31c7-5593-97bc-e9e7a48f3f9a'::uuid, 'mk', 'Кој ќе го види тоа што го правам и тоа што ми се допаѓа?'),
  ('353ee00d-8da1-542e-adb9-9f4e2277f5a6'::uuid, 'sq', 'A mund ta fshij çdo gjurmë?'),
  ('353ee00d-8da1-542e-adb9-9f4e2277f5a6'::uuid, 'en', 'Can I delete every trace?'),
  ('353ee00d-8da1-542e-adb9-9f4e2277f5a6'::uuid, 'mk', 'Дали можам да ги избришам сите траги?'),
  ('ccbc293e-21dd-5975-a6dc-6b19569fc71e'::uuid, 'sq', 'Sa reklama shfaqen në ditë?'),
  ('ccbc293e-21dd-5975-a6dc-6b19569fc71e'::uuid, 'en', 'How many ads appear per day?'),
  ('ccbc293e-21dd-5975-a6dc-6b19569fc71e'::uuid, 'mk', 'Колку реклами се појавуваат дневно?'),
  ('a19f2fe7-a5ab-5bc7-8986-9817a3c07f95'::uuid, 'sq', 'T''i jepet kodi, sepse nëna e dërgon gjithnjë'),
  ('a19f2fe7-a5ab-5bc7-8986-9817a3c07f95'::uuid, 'en', 'To give the code, because the mother always sends it'),
  ('a19f2fe7-a5ab-5bc7-8986-9817a3c07f95'::uuid, 'mk', 'Да му се даде кодот, бидејќи мајката секогаш го испраќа'),
  ('8f4d443b-e8dc-5dee-8822-b7aa32c761e1'::uuid, 'sq', 'Të kontrollohet me një numër tjetër që fëmija e ka ruajtur, për të verifikuar nëse është vërtet nëna'),
  ('8f4d443b-e8dc-5dee-8822-b7aa32c761e1'::uuid, 'en', 'To check through another number the child already has, to verify that it really is the mother'),
  ('8f4d443b-e8dc-5dee-8822-b7aa32c761e1'::uuid, 'mk', 'Да се провери преку друг број што го има зачуван детето, за да се потврди дека навистина е мајката'),
  ('26d2e69e-1b6b-58a7-8ed4-4b6c99adbbaa'::uuid, 'sq', 'Të fshihet mesazhi dhe të mos i thuhet askujt'),
  ('26d2e69e-1b6b-58a7-8ed4-4b6c99adbbaa'::uuid, 'en', 'To hide the message and not tell anybody'),
  ('26d2e69e-1b6b-58a7-8ed4-4b6c99adbbaa'::uuid, 'mk', 'Да се скрие пораката и да не се каже на никој'),
  ('5c05a4cb-6417-57d5-a8bf-fdaefba9c667'::uuid, 'sq', 'T''i thuhet fëmijës të mos i besojë më asnjë mesazh të nënës'),
  ('5c05a4cb-6417-57d5-a8bf-fdaefba9c667'::uuid, 'en', 'To tell the child not to trust any message from her mother any more'),
  ('5c05a4cb-6417-57d5-a8bf-fdaefba9c667'::uuid, 'mk', 'Да му се каже на детето повеќе да не верува на ниту една порака од мајката'),
  ('62ea76c2-c048-5053-9d25-36a31452e220'::uuid, 'sq', 'Verifikimi në dy hapa'),
  ('62ea76c2-c048-5053-9d25-36a31452e220'::uuid, 'en', 'Two-step verification'),
  ('62ea76c2-c048-5053-9d25-36a31452e220'::uuid, 'mk', 'Двостепената проверка'),
  ('4e013ba0-5368-5e1b-b5a0-eafe95f9c4c5'::uuid, 'sq', 'Një fjalëkalim shumë i gjatë me shifra dhe simbole'),
  ('4e013ba0-5368-5e1b-b5a0-eafe95f9c4c5'::uuid, 'en', 'A very long password with digits and symbols'),
  ('4e013ba0-5368-5e1b-b5a0-eafe95f9c4c5'::uuid, 'mk', 'Многу долг лозинка со цифри и симболи'),
  ('c56d76bc-033e-59a8-9128-62da369a4c6b'::uuid, 'sq', 'Ndërrimi i emrit të llogarisë çdo muaj'),
  ('c56d76bc-033e-59a8-9128-62da369a4c6b'::uuid, 'en', 'Changing the account name every month'),
  ('c56d76bc-033e-59a8-9128-62da369a4c6b'::uuid, 'mk', 'Менување на името на сметката секој месец'),
  ('1c54dde3-5527-5589-a648-ecaba18e64f0'::uuid, 'sq', 'Fshirja e historikut të shfletuesit çdo ditë'),
  ('1c54dde3-5527-5589-a648-ecaba18e64f0'::uuid, 'en', 'Clearing the browser history every day'),
  ('1c54dde3-5527-5589-a648-ecaba18e64f0'::uuid, 'mk', 'Бришење на историјата на прелистувачот секој ден'),
  ('1c14c299-1a2f-5c35-a99b-e579bf743dfd'::uuid, 'sq', 'E saktë'),
  ('1c14c299-1a2f-5c35-a99b-e579bf743dfd'::uuid, 'en', 'True'),
  ('1c14c299-1a2f-5c35-a99b-e579bf743dfd'::uuid, 'mk', 'Тачно'),
  ('b44a5e65-6814-56ac-8e5d-5fb0c37abe18'::uuid, 'sq', 'E pasaktë'),
  ('b44a5e65-6814-56ac-8e5d-5fb0c37abe18'::uuid, 'en', 'False'),
  ('b44a5e65-6814-56ac-8e5d-5fb0c37abe18'::uuid, 'mk', 'Неточно'),
  ('7c5dbab1-a6a3-5cb3-baa0-2cfdf3af28d0'::uuid, 'sq', 'Kërkesë për para ose për ndryshim të emrit të bankës'),
  ('7c5dbab1-a6a3-5cb3-baa0-2cfdf3af28d0'::uuid, 'en', 'A request for money or to change the bank account name'),
  ('7c5dbab1-a6a3-5cb3-baa0-2cfdf3af28d0'::uuid, 'mk', 'Барање за пари или за промена на името на банковната сметка'),
  ('34d4abe9-e351-52a7-abc4-d950391d52aa'::uuid, 'sq', 'Shkrim me shkronja të mëdha dhe me shumë pikë të shkruara'),
  ('34d4abe9-e351-52a7-abc4-d950391d52aa'::uuid, 'en', 'Writing in capital letters with too many dots'),
  ('34d4abe9-e351-52a7-abc4-d950391d52aa'::uuid, 'mk', 'Пишување со големи букви и со премногу точки'),
  ('b6e0ed79-fe84-505a-9896-b74d735576f3'::uuid, 'sq', 'Nxitje për veprim të shpejtë dhe për të mos thënë askujt'),
  ('b6e0ed79-fe84-505a-9896-b74d735576f3'::uuid, 'en', 'Pressure to act fast and to tell nobody'),
  ('b6e0ed79-fe84-505a-9896-b74d735576f3'::uuid, 'mk', 'Притисок да се делува брзо и да не се каже на никој'),
  ('77c07096-a6bd-5f0e-9d14-946bb7ef9021'::uuid, 'sq', 'Përdorim i emrit tënd me shkronja të zakonshme dhe me gabime të vogla'),
  ('77c07096-a6bd-5f0e-9d14-946bb7ef9021'::uuid, 'en', 'Use of your name in ordinary letters and with small mistakes'),
  ('77c07096-a6bd-5f0e-9d14-946bb7ef9021'::uuid, 'mk', 'Употреба на твоето име со обични букви и со мали грешки'),
  ('7f98e611-214a-5a13-a5de-c1ff4758fb0d'::uuid, 'sq', 'Se llogaria u mbyll'),
  ('7f98e611-214a-5a13-a5de-c1ff4758fb0d'::uuid, 'en', 'That the account was closed'),
  ('7f98e611-214a-5a13-a5de-c1ff4758fb0d'::uuid, 'mk', 'Дека сметката е затворена'),
  ('e13bdae6-2669-5107-8250-85f7b8bf3791'::uuid, 'sq', 'Se dikush mund të jeti duke hyrë, dhe ti duhet ta shohësh menjëherë'),
  ('e13bdae6-2669-5107-8250-85f7b8bf3791'::uuid, 'en', 'That someone may be logging in, and you need to see it at once'),
  ('e13bdae6-2669-5107-8250-85f7b8bf3791'::uuid, 'mk', 'Дека некој може да се најавува и дека треба веднаш да го видиш тоа'),
  ('e94dc20d-2799-5d23-895d-3b41da62639b'::uuid, 'sq', 'Se pajisja u freskua'),
  ('e94dc20d-2799-5d23-895d-3b41da62639b'::uuid, 'en', 'That the device was refreshed'),
  ('e94dc20d-2799-5d23-895d-3b41da62639b'::uuid, 'mk', 'Дека уредот е освежен'),
  ('da335fb3-18ff-5058-9ddd-3f68efa97ed4'::uuid, 'sq', 'Se kukitë u fshinë'),
  ('da335fb3-18ff-5058-9ddd-3f68efa97ed4'::uuid, 'en', 'That the cookies were cleared'),
  ('da335fb3-18ff-5058-9ddd-3f68efa97ed4'::uuid, 'mk', 'Дека колачињата се избришани'),
  ('1ad0e85a-ad30-54f4-a370-1398128e6c52'::uuid, 'sq', 'T''i thuhet se e ka rregull të vet ta raportojë vetë, pa folur me askënd'),
  ('1ad0e85a-ad30-54f4-a370-1398128e6c52'::uuid, 'en', 'To tell her she has a rule to report it herself, without talking to anybody'),
  ('1ad0e85a-ad30-54f4-a370-1398128e6c52'::uuid, 'mk', 'Да ѝ се каже дека има правило сама да ја пријави, без да зборува со никој'),
  ('f4f1f0b6-102f-509d-8743-3b15c09edf0b'::uuid, 'sq', 'T''i thuhet se të thërrasë një rritur të besuar dhe të përdorë fjalët jam i shqetësuar'),
  ('f4f1f0b6-102f-509d-8743-3b15c09edf0b'::uuid, 'en', 'To tell her to call a trusted adult and use the words I am worried'),
  ('f4f1f0b6-102f-509d-8743-3b15c09edf0b'::uuid, 'mk', 'Да ѝ се каже да го зовува доверлив возрасен и да ги користи зборовите се загрижен сум'),
  ('fc8a09f8-d359-55ee-b3ce-bdf195f3454d'::uuid, 'sq', 'T''u thuhet prindëve të ndryshojnë rregullat e platformës'),
  ('fc8a09f8-d359-55ee-b3ce-bdf195f3454d'::uuid, 'en', 'To tell the parents to change the rules of the platform'),
  ('fc8a09f8-d359-55ee-b3ce-bdf195f3454d'::uuid, 'mk', 'Да им се каже на родителите да ги сменат правилата на платформата'),
  ('26615d81-dd44-540d-bcfc-9cd53f4aafbe'::uuid, 'sq', 'T''i thuhet se raportimi mbyll gjithçka dhe se s''ka pse mërzitet'),
  ('26615d81-dd44-540d-bcfc-9cd53f4aafbe'::uuid, 'en', 'To tell her that the report closes everything and there is no reason to worry'),
  ('26615d81-dd44-540d-bcfc-9cd53f4aafbe'::uuid, 'mk', 'Да ѝ се каже дека пријавата затвора сè и дека нема зошто да се загрижува'),
  ('8cda4e09-b68f-5793-84f2-fbbf553e6eba'::uuid, 'sq', 'Vetëm prindi ose kujdesi'),
  ('8cda4e09-b68f-5793-84f2-fbbf553e6eba'::uuid, 'en', 'Only a parent or carer'),
  ('8cda4e09-b68f-5793-84f2-fbbf553e6eba'::uuid, 'mk', 'Само родителот или старателиот'),
  ('39aaec27-6eaa-52b7-b7fb-fba61bf6174a'::uuid, 'sq', 'Prindi ose kujdesi, mësuesi ose i rrituri i besuar, organizata që krijoi llogarinë dhe autoriteti për fëmijë'),
  ('39aaec27-6eaa-52b7-b7fb-fba61bf6174a'::uuid, 'en', 'A parent or carer, a teacher or trusted adult, the organisation that created the account, and the child protection authority'),
  ('39aaec27-6eaa-52b7-b7fb-fba61bf6174a'::uuid, 'mk', 'Родител или старател, наставник или доверлив возрасен, организацијата што ја создала сметката и орган за заштита на деца'),
  ('378e7b7c-1c64-564e-b424-d8aa2cb2bff1'::uuid, 'sq', 'Vetëm administratori i platformës'),
  ('378e7b7c-1c64-564e-b424-d8aa2cb2bff1'::uuid, 'en', 'Only the platform administrator'),
  ('378e7b7c-1c64-564e-b424-d8aa2cb2bff1'::uuid, 'mk', 'Само администраторот на платформата'),
  ('925c597e-f7c3-545e-8daf-22a4482e0dc0'::uuid, 'sq', 'Shokët e klasës para të gjithëve'),
  ('925c597e-f7c3-545e-8daf-22a4482e0dc0'::uuid, 'en', 'Classmates before everyone else'),
  ('925c597e-f7c3-545e-8daf-22a4482e0dc0'::uuid, 'mk', 'Сокласниците пред сите останати'),
  ('0c237b4b-85a7-5d8f-b397-9c6d083a2671'::uuid, 'sq', 'E saktë'),
  ('0c237b4b-85a7-5d8f-b397-9c6d083a2671'::uuid, 'en', 'True'),
  ('0c237b4b-85a7-5d8f-b397-9c6d083a2671'::uuid, 'mk', 'Тачно'),
  ('a50717ee-c735-5706-8f87-88600e62bf6b'::uuid, 'sq', 'E pasaktë'),
  ('a50717ee-c735-5706-8f87-88600e62bf6b'::uuid, 'en', 'False'),
  ('a50717ee-c735-5706-8f87-88600e62bf6b'::uuid, 'mk', 'Неточно'),
  ('4b98a9bc-bd05-5dd9-89bc-f77488311dbe'::uuid, 'sq', 'Jam i shqetësuar'),
  ('4b98a9bc-bd05-5dd9-89bc-f77488311dbe'::uuid, 'en', 'I am worried'),
  ('4b98a9bc-bd05-5dd9-89bc-f77488311dbe'::uuid, 'mk', 'Се загрижен сум'),
  ('0ffb9853-05d8-5a6c-a0cf-c4bf178493ea'::uuid, 'sq', 'Nuk e di se çfarë të bëj'),
  ('0ffb9853-05d8-5a6c-a0cf-c4bf178493ea'::uuid, 'en', 'I do not know what to do'),
  ('0ffb9853-05d8-5a6c-a0cf-c4bf178493ea'::uuid, 'mk', 'Не знам што да направам'),
  ('4ce02c65-7d41-562a-8206-c5ff51429d78'::uuid, 'sq', 'Kam nevojë të flas me dikë tani'),
  ('4ce02c65-7d41-562a-8206-c5ff51429d78'::uuid, 'en', 'I need to talk to someone right now'),
  ('4ce02c65-7d41-562a-8206-c5ff51429d78'::uuid, 'mk', 'Ми треба да зборувам со некој сега'),
  ('fb89a0de-da83-55e5-bf1b-5a818d393833'::uuid, 'sq', 'Këtë aplikacion s''më pëlqen, ta heq'),
  ('fb89a0de-da83-55e5-bf1b-5a818d393833'::uuid, 'en', 'I do not like this app, remove it'),
  ('fb89a0de-da83-55e5-bf1b-5a818d393833'::uuid, 'mk', 'Оваа апликација не ми се допаѓа, избриши ја'),
  ('68683835-4561-5ccc-88a2-571bb92a9768'::uuid, 'sq', 'Sepse fëmija që fshihet ka më shumë gjëra për të fshehur'),
  ('68683835-4561-5ccc-88a2-571bb92a9768'::uuid, 'en', 'Because a child who hides has more to hide'),
  ('68683835-4561-5ccc-88a2-571bb92a9768'::uuid, 'mk', 'Затоа што детето што се крие има повеќе работи за криење'),
  ('413d9284-af85-5b8d-b996-f6de1de0c45f'::uuid, 'sq', 'Sepse fëmija duhet të dukër më i ri kur kërkohet ndihmë'),
  ('413d9284-af85-5b8d-b996-f6de1de0c45f'::uuid, 'en', 'Because the child should look older when asking for help'),
  ('413d9284-af85-5b8d-b996-f6de1de0c45f'::uuid, 'mk', 'Затоа што детето треба да изгледа постар кога бара помош'),
  ('ccbc24bf-5331-5542-afbf-1bbd09a662fb'::uuid, 'sq', 'Sepse prindërit e detyrojnë të kërkojë ndihmë në çdo rast'),
  ('ccbc24bf-5331-5542-afbf-1bbd09a662fb'::uuid, 'en', 'Because the parents force the child to ask for help every time'),
  ('ccbc24bf-5331-5542-afbf-1bbd09a662fb'::uuid, 'mk', 'Затоа што родителите го принудуваат да бара помош секој пат'),
  ('6497935d-d4aa-5903-99f5-0136f4e28015'::uuid, 'sq', 'Sepse kërkimi i ndihmës e zgjidh gjithçka vetë'),
  ('6497935d-d4aa-5903-99f5-0136f4e28015'::uuid, 'en', 'Because asking for help solves everything on its own'),
  ('6497935d-d4aa-5903-99f5-0136f4e28015'::uuid, 'mk', 'Затоа што барањето помош самото си го решава сè'),
  ('c61f958b-39b7-5a69-ba70-863f84ac3e66'::uuid, 'sq', 'Të kontrollojë anëtarët e grupit dhe cilat kontakte e shohin, para se të postojë përsëri'),
  ('c61f958b-39b7-5a69-ba70-863f84ac3e66'::uuid, 'en', 'To check the group members and which contacts can see it, before posting again'),
  ('c61f958b-39b7-5a69-ba70-863f84ac3e66'::uuid, 'mk', 'Да провери кои се членовите на групата и кои контакти го гледаат, пред повторно да објави'),
  ('e7b48e41-30ae-5e8c-a58a-0dcbd971fed2'::uuid, 'sq', 'Të ndryshojë emrin e llogarisë që askush të mos e njohë më'),
  ('e7b48e41-30ae-5e8c-a58a-0dcbd971fed2'::uuid, 'en', 'To change the account name so nobody recognises him any more'),
  ('e7b48e41-30ae-5e8c-a58a-0dcbd971fed2'::uuid, 'mk', 'Да го смени името на сметката за да не го познаваат повеќе'),
  ('ac21a4cf-ab43-55ec-b74e-ac37e169c6e6'::uuid, 'sq', 'Të fshijë të gjitha postet e vjetra të tij'),
  ('ac21a4cf-ab43-55ec-b74e-ac37e169c6e6'::uuid, 'en', 'To delete all of his old posts'),
  ('ac21a4cf-ab43-55ec-b74e-ac37e169c6e6'::uuid, 'mk', 'Да ги избрише сите свои стари објави'),
  ('9b837928-9841-5700-90ac-a1417251bf31'::uuid, 'sq', 'Të presë që administratori i platformës ta heqë mesazhin'),
  ('9b837928-9841-5700-90ac-a1417251bf31'::uuid, 'en', 'To wait for the platform administrator to remove the message'),
  ('9b837928-9841-5700-90ac-a1417251bf31'::uuid, 'mk', 'Да чека администраторот на платформата да го отстрани пораката'),
  ('c3f8690d-2546-58c6-bb3e-680cc4ab9a0a'::uuid, 'sq', 'Publiku, miqtë dhe njerëzit që ndiqesh'),
  ('c3f8690d-2546-58c6-bb3e-680cc4ab9a0a'::uuid, 'en', 'The public, your friends and the people you follow'),
  ('c3f8690d-2546-58c6-bb3e-680cc4ab9a0a'::uuid, 'mk', 'Публиката, пријателите и луѓето што ги следиш'),
  ('01d76104-ea51-541a-89f1-2030bde13f58'::uuid, 'sq', 'Publiku, miqtë dhe administratorët e platformës'),
  ('01d76104-ea51-541a-89f1-2030bde13f58'::uuid, 'en', 'The public, your friends and the platform administrators'),
  ('01d76104-ea51-541a-89f1-2030bde13f58'::uuid, 'mk', 'Публиката, пријателите и администраторите на платформата'),
  ('eaf0e684-ccad-5e17-abed-bd0a9eb09cd0'::uuid, 'sq', 'Vetëm miqtë dhe familja'),
  ('eaf0e684-ccad-5e17-abed-bd0a9eb09cd0'::uuid, 'en', 'Only friends and family'),
  ('eaf0e684-ccad-5e17-abed-bd0a9eb09cd0'::uuid, 'mk', 'Само пријателите и семејството'),
  ('0fe4114b-e9f6-5e5f-a5ae-932fde9547b5'::uuid, 'sq', 'Publiku, veten dhe mësuesit'),
  ('0fe4114b-e9f6-5e5f-a5ae-932fde9547b5'::uuid, 'en', 'The public, yourself and the teachers'),
  ('0fe4114b-e9f6-5e5f-a5ae-932fde9547b5'::uuid, 'mk', 'Публиката, ти самиот и наставниците'),
  ('1abb347b-e016-5d64-b635-75a66a94e6b4'::uuid, 'sq', 'E saktë'),
  ('1abb347b-e016-5d64-b635-75a66a94e6b4'::uuid, 'en', 'True'),
  ('1abb347b-e016-5d64-b635-75a66a94e6b4'::uuid, 'mk', 'Тачно'),
  ('21bb774a-4aac-575a-bfc3-a1e3eef56282'::uuid, 'sq', 'E pasaktë'),
  ('21bb774a-4aac-575a-bfc3-a1e3eef56282'::uuid, 'en', 'False'),
  ('21bb774a-4aac-575a-bfc3-a1e3eef56282'::uuid, 'mk', 'Неточно'),
  ('6dc2f3f4-92dc-5115-affd-5e73cea3747f'::uuid, 'sq', 'Emri i profilit'),
  ('6dc2f3f4-92dc-5115-affd-5e73cea3747f'::uuid, 'en', 'The profile name'),
  ('6dc2f3f4-92dc-5115-affd-5e73cea3747f'::uuid, 'mk', 'Името на профилот'),
  ('ca2957fb-d030-5aea-9b79-504a2daf5b03'::uuid, 'sq', 'Lista e kontakteve'),
  ('ca2957fb-d030-5aea-9b79-504a2daf5b03'::uuid, 'en', 'The contact list'),
  ('ca2957fb-d030-5aea-9b79-504a2daf5b03'::uuid, 'mk', 'Листата на контакти'),
  ('6ff07d96-49b6-5f1a-a78b-d31e6b8f8b42'::uuid, 'sq', 'Reagimet e tua në postet e të tjerëve'),
  ('6ff07d96-49b6-5f1a-a78b-d31e6b8f8b42'::uuid, 'en', 'Your reactions on other people''s posts'),
  ('6ff07d96-49b6-5f1a-a78b-d31e6b8f8b42'::uuid, 'mk', 'Твоите реакции на објавите на другите'),
  ('510139b3-507e-5ca7-b7f4-7942bd84b4f5'::uuid, 'sq', 'Mesazhet private që i dërgon një mikut'),
  ('510139b3-507e-5ca7-b7f4-7942bd84b4f5'::uuid, 'en', 'The private messages you send to a friend'),
  ('510139b3-507e-5ca7-b7f4-7942bd84b4f5'::uuid, 'mk', 'Приватните пораки што му ги праќаш на пријател'),
  ('cfe0eb76-63e6-5150-b563-7ad3b0a421c2'::uuid, 'sq', 'Te administratorët e platformës, që heqin postet që shkelojnë rregullat'),
  ('cfe0eb76-63e6-5150-b563-7ad3b0a421c2'::uuid, 'en', 'With the platform administrators, who remove posts that break the rules'),
  ('cfe0eb76-63e6-5150-b563-7ad3b0a421c2'::uuid, 'mk', 'Кај администраторите на платформата, кои ги отстрануваат објавите што ги прекршуваат правилата'),
  ('a3822c67-30b7-5dee-ab49-fa9324522ca0'::uuid, 'sq', 'Te miqtë që mund ta shohin postin'),
  ('a3822c67-30b7-5dee-ab49-fa9324522ca0'::uuid, 'en', 'With the friends who can see the post'),
  ('a3822c67-30b7-5dee-ab49-fa9324522ca0'::uuid, 'mk', 'Кај пријателите што можат да го видат објавата'),
  ('72f59a1b-3fd7-5127-8ef9-e0243e1ce8f4'::uuid, 'sq', 'Te prindët, që kontrollojnë çdo veprim'),
  ('72f59a1b-3fd7-5127-8ef9-e0243e1ce8f4'::uuid, 'en', 'With the parents, who check every action'),
  ('72f59a1b-3fd7-5127-8ef9-e0243e1ce8f4'::uuid, 'mk', 'Кај родителите, кои го проверуваат секој чекор'),
  ('867fad10-3fbf-51d9-8cc9-9df0aae5dbb4'::uuid, 'sq', 'Te pajisja që e ka postuar mesazhin'),
  ('867fad10-3fbf-51d9-8cc9-9df0aae5dbb4'::uuid, 'en', 'On the device that posted the message'),
  ('867fad10-3fbf-51d9-8cc9-9df0aae5dbb4'::uuid, 'mk', 'На уредот што ја објавил пораката'),
  ('b5e566bf-aad3-5773-922a-ed886d1b5f4f'::uuid, 'sq', 'Të fshijë postin dhe të mos mendojë më për të, sepse askush nuk e kujton'),
  ('b5e566bf-aad3-5773-922a-ed886d1b5f4f'::uuid, 'en', 'To delete the post and stop thinking about it, because nobody remembers it'),
  ('b5e566bf-aad3-5773-922a-ed886d1b5f4f'::uuid, 'mk', 'Да ја избрише објавата и да не мисли повеќе за неа, бидејќи никој не ја памети'),
  ('3f9f4999-827c-5ab7-9f91-000a82c33631'::uuid, 'sq', 'Të shqyrtojë çfarë ka shkruar, të kërkojë ndihmë nëse i duhet dhe të vendosë çfarë do të shkruajë në të ardhmen'),
  ('3f9f4999-827c-5ab7-9f91-000a82c33631'::uuid, 'en', 'To review what she wrote, ask for help if she needs it, and decide what she will write in the future'),
  ('3f9f4999-827c-5ab7-9f91-000a82c33631'::uuid, 'mk', 'Да го прегледа тоа што го пишувала, да побара помош ако ѝ треба и да одлучи што ќе пишува во иднина'),
  ('a64f51c6-1826-56af-9c3d-90a06eb45b70'::uuid, 'sq', 'Të krijojë një llogari të re me emër tjetër'),
  ('a64f51c6-1826-56af-9c3d-90a06eb45b70'::uuid, 'en', 'To create a new account with a different name'),
  ('a64f51c6-1826-56af-9c3d-90a06eb45b70'::uuid, 'mk', 'Да создаде нова сметка со друго име'),
  ('a38aec35-3a03-5501-be43-c51932553f52'::uuid, 'sq', 'Të kërkojë që të gjithë miqtë e grupit ta heqin postin nga telefonet e tyre'),
  ('a38aec35-3a03-5501-be43-c51932553f52'::uuid, 'en', 'To ask all the friends in the group to delete the post from their phones'),
  ('a38aec35-3a03-5501-be43-c51932553f52'::uuid, 'mk', 'Да побара сите пријатели во групата да ја избришат објавата од своите телефони'),
  ('9e4482b3-5ab9-5b5e-aa57-08846b804e1b'::uuid, 'sq', 'Shihet atë që ke shkruar atëherë, me atë ton të atijë momenti'),
  ('9e4482b3-5ab9-5b5e-aa57-08846b804e1b'::uuid, 'en', 'You see what you wrote then, in the tone of that moment'),
  ('9e4482b3-5ab9-5b5e-aa57-08846b804e1b'::uuid, 'mk', 'Се гледа тоа што си пишувал тогаш, со тој тон од тогаш'),
  ('46eca893-c442-54e2-b889-00af38d027aa'::uuid, 'sq', 'Fshihet sepse ka kaluar koha'),
  ('46eca893-c442-54e2-b889-00af38d027aa'::uuid, 'en', 'It disappears because time has passed'),
  ('46eca893-c442-54e2-b889-00af38d027aa'::uuid, 'mk', 'Исчезнува бидејќи поминалo времето'),
  ('416a4d2b-1f7d-59fd-bc0e-f6ba4e009ec4'::uuid, 'sq', 'Ndryshohet në një version më të ri'),
  ('416a4d2b-1f7d-59fd-bc0e-f6ba4e009ec4'::uuid, 'en', 'It changes into a newer version'),
  ('416a4d2b-1f7d-59fd-bc0e-f6ba4e009ec4'::uuid, 'mk', 'Се менува во понова верзија'),
  ('40bcfd63-b70e-5b87-9ff5-5d7daad26b29'::uuid, 'sq', 'Shihet vetëm nga administratori i platformës'),
  ('40bcfd63-b70e-5b87-9ff5-5d7daad26b29'::uuid, 'en', 'Only the platform administrator sees it'),
  ('40bcfd63-b70e-5b87-9ff5-5d7daad26b29'::uuid, 'mk', 'Го гледа само администраторот на платформата'),
  ('bed8aa5c-bf49-56e9-a5e1-882ad66ec816'::uuid, 'sq', 'E saktë'),
  ('bed8aa5c-bf49-56e9-a5e1-882ad66ec816'::uuid, 'en', 'True'),
  ('bed8aa5c-bf49-56e9-a5e1-882ad66ec816'::uuid, 'mk', 'Тачно'),
  ('44843e5c-67a3-5a86-8d0c-45974cffd168'::uuid, 'sq', 'E pasaktë'),
  ('44843e5c-67a3-5a86-8d0c-45974cffd168'::uuid, 'en', 'False'),
  ('44843e5c-67a3-5a86-8d0c-45974cffd168'::uuid, 'mk', 'Неточно'),
  ('47bb7987-93fd-5bcc-a5ad-e11d0552aec6'::uuid, 'sq', 'Një mësues që kontrollon një punë'),
  ('47bb7987-93fd-5bcc-a5ad-e11d0552aec6'::uuid, 'en', 'A teacher checking a piece of homework'),
  ('47bb7987-93fd-5bcc-a5ad-e11d0552aec6'::uuid, 'mk', 'Наставник што ја проверува задачата'),
  ('3496aca0-9f81-5860-8ac7-b495641b9674'::uuid, 'sq', 'Një punëdhënës i ardhshëm'),
  ('3496aca0-9f81-5860-8ac7-b495641b9674'::uuid, 'en', 'A future employer'),
  ('3496aca0-9f81-5860-8ac7-b495641b9674'::uuid, 'mk', 'Идниот работодавач'),
  ('014945af-33bb-523e-9094-242cdfe4ad4a'::uuid, 'sq', 'Prind i shokut ose shoku yt i vjetër'),
  ('014945af-33bb-523e-9094-242cdfe4ad4a'::uuid, 'en', 'The parent of a classmate or your old friend'),
  ('014945af-33bb-523e-9094-242cdfe4ad4a'::uuid, 'mk', 'Родител на другарникот или твојот стар пријател'),
  ('f26625f0-64cf-5c01-8cdd-89d983bd1a37'::uuid, 'sq', 'Vetëm administratori i platformës'),
  ('f26625f0-64cf-5c01-8cdd-89d983bd1a37'::uuid, 'en', 'Only the platform administrator'),
  ('f26625f0-64cf-5c01-8cdd-89d983bd1a37'::uuid, 'mk', 'Само администраторот на платформата'),
  ('fc37fba3-5dc0-5f04-a7f6-7b8d9dd91890'::uuid, 'sq', 'Të shkruash vetëm gjëra të mira për të treguar imaz të mirë'),
  ('fc37fba3-5dc0-5f04-a7f6-7b8d9dd91890'::uuid, 'en', 'To write only nice things to show a good image'),
  ('fc37fba3-5dc0-5f04-a7f6-7b8d9dd91890'::uuid, 'mk', 'Да пишуваш само убати работи за да покажеш добар имиџ'),
  ('92569300-5d07-5b62-b38a-2730d8fb0aa6'::uuid, 'sq', 'Të mos shkruash gjëra që nuk do t''i thoje me zë'),
  ('92569300-5d07-5b62-b38a-2730d8fb0aa6'::uuid, 'en', 'Not to write things you would not say out loud'),
  ('92569300-5d07-5b62-b38a-2730d8fb0aa6'::uuid, 'mk', 'Да не пишуваш работи што не би ги рекол наглас'),
  ('d9ace07b-e6a1-56a0-964d-c8c6c6894dd0'::uuid, 'sq', 'Të fshijë çdo post të vjetër'),
  ('d9ace07b-e6a1-56a0-964d-c8c6c6894dd0'::uuid, 'en', 'To delete every old post'),
  ('d9ace07b-e6a1-56a0-964d-c8c6c6894dd0'::uuid, 'mk', 'Да се избрише секоја стара објава'),
  ('2790092c-e065-5d46-9818-2bbe88606eae'::uuid, 'sq', 'Të mos pritesh kurrë nga askush për përgjigje'),
  ('2790092c-e065-5d46-9818-2bbe88606eae'::uuid, 'en', 'To never expect a reply from anybody'),
  ('2790092c-e065-5d46-9818-2bbe88606eae'::uuid, 'mk', 'Да никогаш да не се чека одговор од никој'),
  ('6f0221e9-6813-592e-8d83-a9a117aaa09a'::uuid, 'sq', 'Të kërkojë falje në grup dhe të shkruajë më kujdes në të ardhmen'),
  ('6f0221e9-6813-592e-8d83-a9a117aaa09a'::uuid, 'en', 'To apologise in the group and write more carefully in the future'),
  ('6f0221e9-6813-592e-8d83-a9a117aaa09a'::uuid, 'mk', 'Да се извини во групата и да пишува со повеќе внимание во иднина'),
  ('cfa5ff55-9428-5cef-bad0-8018e5a1a5e0'::uuid, 'sq', 'Të fshijë mesazhin dhe të mos shkruajë më në atë grup'),
  ('cfa5ff55-9428-5cef-bad0-8018e5a1a5e0'::uuid, 'en', 'To delete the message and not write any more in that group'),
  ('cfa5ff55-9428-5cef-bad0-8018e5a1a5e0'::uuid, 'mk', 'Да ја избрише пораката и да не пишува повеќе во таа група'),
  ('bf0c9fa0-0f38-5667-9611-81297e87080f'::uuid, 'sq', 'Të kërkojë nga administratori i platformës ta heqë postin'),
  ('bf0c9fa0-0f38-5667-9611-81297e87080f'::uuid, 'en', 'To ask the platform administrator to remove the post'),
  ('bf0c9fa0-0f38-5667-9611-81297e87080f'::uuid, 'mk', 'Да побара од администраторот на платформата да ја отстрани објавата'),
  ('6eb0e5fe-ecfc-5e10-b5d0-f57fdf757955'::uuid, 'sq', 'Të postojë një shaka tjetër për ta kompenzuar'),
  ('6eb0e5fe-ecfc-5e10-b5d0-f57fdf757955'::uuid, 'en', 'To post another joke to make up for it'),
  ('6eb0e5fe-ecfc-5e10-b5d0-f57fdf757955'::uuid, 'mk', 'Да објави друга шега за да ја надомести'),
  ('81adab1e-eff7-5f7a-b1d1-d90b79ecd9de'::uuid, 'sq', 'Sepse mungon zëri dhe shikimi i fytyrës, kështu që toni i fjalëve ndryshon'),
  ('81adab1e-eff7-5f7a-b1d1-d90b79ecd9de'::uuid, 'en', 'Because the voice and the facial expression are missing, so the tone of the words changes'),
  ('81adab1e-eff7-5f7a-b1d1-d90b79ecd9de'::uuid, 'mk', 'Бидејќи го нема гласот и изразот на лицето, па тонот на зборовите се менува'),
  ('411e55a1-5f9d-5000-a701-755a35867d54'::uuid, 'sq', 'Sepse ekrani prish shkronjat dhe fjalët'),
  ('411e55a1-5f9d-5000-a701-755a35867d54'::uuid, 'en', 'Because the screen breaks letters and words'),
  ('411e55a1-5f9d-5000-a701-755a35867d54'::uuid, 'mk', 'Бидејќи екранот ги расипува буквите и зборовите'),
  ('c005c878-c15a-5c48-ac4a-41017a31d70b'::uuid, 'sq', 'Sepse njerëzit nuk lexojnë mesazhet në kohë'),
  ('c005c878-c15a-5c48-ac4a-41017a31d70b'::uuid, 'en', 'Because people do not read messages in time'),
  ('c005c878-c15a-5c48-ac4a-41017a31d70b'::uuid, 'mk', 'Бидејќи луѓето не ги читаат пораките навремено'),
  ('f7fbdfcc-5ecf-5a75-9672-86397c4baf19'::uuid, 'sq', 'Sepse çdo mesazh i shkruar shpejt është i pasaktë'),
  ('f7fbdfcc-5ecf-5a75-9672-86397c4baf19'::uuid, 'en', 'Because every quickly written message is inaccurate'),
  ('f7fbdfcc-5ecf-5a75-9672-86397c4baf19'::uuid, 'mk', 'Бидејќи секоја брзо напишана порака е неточна'),
  ('7d3974bc-13c3-59cd-bab1-82f77dce6386'::uuid, 'sq', 'E saktë'),
  ('7d3974bc-13c3-59cd-bab1-82f77dce6386'::uuid, 'en', 'True'),
  ('7d3974bc-13c3-59cd-bab1-82f77dce6386'::uuid, 'mk', 'Тачно'),
  ('6be9c9c1-0aea-580a-993d-ae82d08dabf2'::uuid, 'sq', 'E pasaktë'),
  ('6be9c9c1-0aea-580a-993d-ae82d08dabf2'::uuid, 'en', 'False'),
  ('6be9c9c1-0aea-580a-993d-ae82d08dabf2'::uuid, 'mk', 'Неточно'),
  ('1885cb2f-dd3c-5bb3-bcd4-f1e65d030fae'::uuid, 'sq', 'Të raportojmë përmbajtjen që dëmton dikë'),
  ('1885cb2f-dd3c-5bb3-bcd4-f1e65d030fae'::uuid, 'en', 'To report the content that harms someone'),
  ('1885cb2f-dd3c-5bb3-bcd4-f1e65d030fae'::uuid, 'mk', 'Да ја пријавиме содржината што му штети на некој'),
  ('fbc96d84-2271-5a3d-ae2b-8c9324b7b454'::uuid, 'sq', 'Të mos e shpërndasim më tej'),
  ('fbc96d84-2271-5a3d-ae2b-8c9324b7b454'::uuid, 'en', 'Not to spread it further'),
  ('fbc96d84-2271-5a3d-ae2b-8c9324b7b454'::uuid, 'mk', 'Да не ја шириме понатаму'),
  ('a74a632d-322c-5c91-96c5-3701ab300b0f'::uuid, 'sq', 'Të mos e përsëritim si shaka'),
  ('a74a632d-322c-5c91-96c5-3701ab300b0f'::uuid, 'en', 'Not to repeat it as a joke'),
  ('a74a632d-322c-5c91-96c5-3701ab300b0f'::uuid, 'mk', 'Да не ја повторуваме како шега'),
  ('7f9541ba-f7ce-5134-9d8e-22ec8cb6de08'::uuid, 'sq', 'Të ndryshojmë emrin e llogarisë sonë'),
  ('7f9541ba-f7ce-5134-9d8e-22ec8cb6de08'::uuid, 'en', 'To change the name of our own account'),
  ('7f9541ba-f7ce-5134-9d8e-22ec8cb6de08'::uuid, 'mk', 'Да го смениме името на нашата сметка'),
  ('f458ca59-e8ce-5394-9c33-a38559ebb86e'::uuid, 'sq', 'Sepse heshtja është një vendim për atë çfarë ndodh më pas'),
  ('f458ca59-e8ce-5394-9c33-a38559ebb86e'::uuid, 'en', 'Because silence is a decision about what happens next'),
  ('f458ca59-e8ce-5394-9c33-a38559ebb86e'::uuid, 'mk', 'Бидејќи тишината е одлука за тоа што ќе се случи потоа'),
  ('7a3881b3-d3d1-5153-b27e-574dcec41100'::uuid, 'sq', 'Sepse nuk është përgjegjësi jonë'),
  ('7a3881b3-d3d1-5153-b27e-574dcec41100'::uuid, 'en', 'Because it is not our responsibility'),
  ('7a3881b3-d3d1-5153-b27e-574dcec41100'::uuid, 'mk', 'Бидејќи тоа не е наша одговорност'),
  ('661a57bd-fffa-5bcb-a8a1-d4cf93c3bbfd'::uuid, 'sq', 'Sepse rregullat e platformës e kërkojnë'),
  ('661a57bd-fffa-5bcb-a8a1-d4cf93c3bbfd'::uuid, 'en', 'Because the rules of the platform require it'),
  ('661a57bd-fffa-5bcb-a8a1-d4cf93c3bbfd'::uuid, 'mk', 'Бидејќи правилата на платформата го бараат тоа'),
  ('eec94419-1599-5170-a048-6bd974368e53'::uuid, 'sq', 'Sepse njerëzit e duan këtë përmbajtje'),
  ('eec94419-1599-5170-a048-6bd974368e53'::uuid, 'en', 'Because people want that content'),
  ('eec94419-1599-5170-a048-6bd974368e53'::uuid, 'mk', 'Бидејќи луѓето ја посакуваат таа содржина')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ------------------------------------------------------------ exam_questions
insert into public.exam_questions (id, course_id, type, sort_order, points)
select v.id, c.id, v.type, v.sort_order, v.points
from (values
  ('dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, 'single', 1, 10),
  ('a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, 'multi', 2, 10),
  ('a77b999a-fa53-5339-9dac-547488413a9f'::uuid, 'scenario', 3, 10),
  ('0c3fcfb8-3bc0-5c5c-8bde-8ca21cc5678c'::uuid, 'true_false', 4, 10),
  ('f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, 'single', 5, 10),
  ('297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, 'single', 6, 10),
  ('a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, 'multi', 7, 10),
  ('d556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, 'scenario', 8, 10),
  ('13ed9351-28a0-50e5-a520-9566121797df'::uuid, 'true_false', 9, 10),
  ('7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, 'single', 10, 10),
  ('99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, 'single', 11, 10),
  ('642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, 'multi', 12, 10),
  ('8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, 'scenario', 13, 10),
  ('89a6b5de-9c5f-5e12-a60e-830e0f1c05f9'::uuid, 'true_false', 14, 10),
  ('03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, 'single', 15, 10),
  ('06159b26-f1bc-50f7-a731-6344854349fa'::uuid, 'single', 16, 10),
  ('b1355419-651e-5ff7-867a-555e69687d06'::uuid, 'multi', 17, 10),
  ('d8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, 'scenario', 18, 10),
  ('bff63c96-a21b-5f10-8149-b4907bef0d07'::uuid, 'true_false', 19, 10),
  ('38278e6c-c300-567c-9a27-76291b2f411a'::uuid, 'single', 20, 10)
) as v(id, type, sort_order, points)
cross join (select id from public.courses where slug = 'siguria-kibernetike-femijet-11-14') c
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ exam_question_translations
insert into public.exam_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, 'sq', 'Sipas këtij moduli, cila është shenja më e qartë e mesazhit që mashtron?', null, 'Urgjenca dhe lidhja e panjohur janë shenja. Ku gjendet: mesazhet që mashtrojnë, shenjat që duhen njohur.'),
  ('dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, 'en', 'According to this module, what is the clearest sign of a deceptive message?', null, 'Urgency and an unknown link are signs. Find this: messages that pretend, the signs you should recognise.'),
  ('dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, 'mk', 'Според овој модул, кој е најјасниот знак за порака што мами?', null, 'Итноста и непознатиот линк се знаци. Каде се наоѓа: пораки што се претвораат, знаците што треба да се препознаат.'),
  ('a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, 'sq', 'Çfarë duhet bërë kur një mesazh të bën të ndiheshmë me nder të lartë?', null, 'Pa dhënie, me kontroll dhe pa klikim. Ku gjendet: mesazhet që mashtrojnë, kur ndihesh i nderuar.'),
  ('a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, 'en', 'What should you do when a message makes you feel highly honoured?', null, 'No giving, with checking and no clicking. Find this: messages that pretend, when you feel flattered.'),
  ('a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, 'mk', 'Што треба да се прави кога пораката те прави да се почувствуваш многу почесено?', null, 'Без давање, со проверка и без клик. Каде се наоѓа: пораки што се претвораат, кога се почувствуваш почесено.'),
  ('a77b999a-fa53-5339-9dac-547488413a9f'::uuid, 'sq', 'Sara merr mesazh që i thotë se do t''i japë një çmim nëse i dërgon një numër telefoni. Ajo ka frikë dhe nuk e di çfarë të bëjë. Çfarë duhet bërë?', 'Mesazhi thotë se oferta vlen vetëm sot dhe kërkon numrin e telefonit të prindit.', 'Frika nuk të bën të vogël. Ku gjendet: kur ndihem i frikësuar, çfarë bën konkretisht.'),
  ('a77b999a-fa53-5339-9dac-547488413a9f'::uuid, 'en', 'Sara receives a message offering her a discount if she sends a phone number. She is afraid and does not know what to do. What should be done?', 'The message says the offer is valid only today and asks for the parent''s phone number.', 'Fear does not make you small. Find this: when a message scares me, what to do concretely.'),
  ('a77b999a-fa53-5339-9dac-547488413a9f'::uuid, 'mk', 'Сара добива порака што ѝ нуди попуст ако испрати број на телефон. Таа се плаши и не зна што да прави. Што треба да се прави?', 'Пораката вели дека понудата важи само денес и го бара телефонскиот број на родителот.', 'Страхот не те прави мал. Каде се наоѓа: кога ме плаши порака, што треба конкретно да се прави.'),
  ('0c3fcfb8-3bc0-5c5c-8bde-8ca21cc5678c'::uuid, 'sq', 'Bllokimi i mesazhit është masa e vetme e nevojshme për të qenë i sigurt.', null, 'Bllokimi nuk e mbyll problemin. Ku gjendet: kur ndihem i frikësuar, bllokimi nuk është zgjidhja e vetme.'),
  ('0c3fcfb8-3bc0-5c5c-8bde-8ca21cc5678c'::uuid, 'en', 'Blocking the message is the only measure needed in order to stay safe.', null, 'Blocking does not close the problem. Find this: when a message scares me, blocking is not the only solution.'),
  ('0c3fcfb8-3bc0-5c5c-8bde-8ca21cc5678c'::uuid, 'mk', 'Блокирањето на пораката е единствената мерка што е потребна за безбедност.', null, 'Блокирањето не го затвора проблемот. Каде се наоѓа: кога ме плаши порака, блокирањето не е единственото решение.'),
  ('f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, 'sq', 'Pse ndihmon kur raporton një mesazh mashtrues?', null, 'Raportimi e ndalon vargun e teknikave. Ku gjendet: si ta raportoj mesazhin, pse ndihmon edhe të tjerët.'),
  ('f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, 'en', 'Why does it help when you report a deceptive message?', null, 'Reporting stops the chain of tricks. Find this: how I report the message, why it helps other people too.'),
  ('f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, 'mk', 'Зошто помага пријавувањето на измамничка порака?', null, 'Пријавувањето го запира ланецот на трикови. Каде се наоѓа: како да го пријавам пораката, зошто помага и на другите.'),
  ('297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, 'sq', 'Sipas këtij moduli, çfarë e bën Wi-Fi-ja publike më të ndryshme nga ajo e shtëpisë?', 'Familja ndërron mes një telefoni të vjetër dhe një telefoni të ri. Gjithçka duhet të shkojë në të njëjtin llogari.', 'Në rrjetin publik ka pajisje të panjohura. Ku gjendet: të gjithë janë në të njëjtin rrjet.'),
  ('297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, 'en', 'According to this module, what makes public Wi-Fi different from home Wi-Fi?', 'The family switches between an old phone and a new phone. Everything has to go to the same account.', 'A public network holds unknown devices. Find this: everyone is on the same network.'),
  ('297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, 'mk', 'Според овој модул, што го прави јавниот Wi-Fi различен од домашниот?', 'Семејството се менува ме стариот и новиот телефон. Сè треба да оди во истата сметка.', 'Во јавната мрежа има непознати уреди. Каде се наоѓа: делот за истата мрежа.'),
  ('a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, 'sq', 'Cilat masa mbrojnë të dhënat kur përdorni një rrjet publik?', 'Një 12-vjeçar ka një takim në qendër tregtare me shokun dhe duhet të lidhet me internet gjatë takimit.', 'Pa fjalëkalim, me tunel të sigurt dhe me kontroll të lejeve. Ku gjendet: tuneli i sigurt.'),
  ('a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, 'en', 'Which measures protect your data when you use a public network?', 'A 12-year-old has a meeting in a shopping centre with a friend and needs to connect to the internet during it.', 'No password, with a secure tunnel and by checking permissions. Find this: the secure tunnel section.'),
  ('a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, 'mk', 'Кои мерки ги заштитуваат податоците кога користите јавна мрежа?', 'Едно 12-годишно дете има состанок во трговски центар со пријателот и треба да се поврзе на интернет за време на состанокот.', 'Без лозинка, со безбеден тунел и со проверка на дозволите. Каде се наоѓа: делот за безбедниот тунел.'),
  ('d556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, 'sq', 'Sara blen një telefon të përdorur për lojëra. Në ekranin e parë shfaqen foto të një personi tjetër dhe një llogari e hapur. Çfarë duhet bërë?', 'Telefoni ka ardhur nga një person që Sara nuk e njeh. Ajo duhet ta luajë një lojë për shkollën nesër.', 'Telefoni i përdorur duhet kontrolluar para përdorimit. Ku gjendet: telefoni i përdorur ka historik të huaj.'),
  ('d556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, 'en', 'Sara buys a second-hand phone for games. On the first screen there are photos of another person and an account already open. What should be done?', 'The phone came from a person Sara does not know. She needs it to play a game for school tomorrow.', 'A second-hand phone must be checked before use. Find this: the second-hand phone section.'),
  ('d556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, 'mk', 'Сара купува употребен телефон за игри. На првиот екран се појавуваат фотографии на друг човек и сметка што е отворена. Што треба да се прави?', 'Телефонот доаѓа од човек што Сара не го зна. Тае му треба за игра за училиштето утре.', 'Употребениот телефон мора да се провери пред употреба. Каде се наоѓа: делот за употребениот телефон.'),
  ('13ed9351-28a0-50e5-a520-9566121797df'::uuid, 'sq', 'Një kopje e rezervë e ruajtur vetëm në telefon është e mjaftueshme, sepse telefoni nuk prishet kurrë.', 'Familia ka vendosur gjithçka brenda një dosjeje të vetme në telefon dhe mendon se ka mbuluar çdo gjë.', 'Kopja duhet të jetë jashtë telefonit. Ku gjendet: ku duhet të jetë.'),
  ('13ed9351-28a0-50e5-a520-9566121797df'::uuid, 'en', 'A backup kept only on the phone is enough, because the phone never breaks.', 'The family has put everything in one single folder on the phone and thinks it has covered everything.', 'The copy has to be outside the phone. Find this: where it should be.'),
  ('13ed9351-28a0-50e5-a520-9566121797df'::uuid, 'mk', 'Резервна копија што се чува само на телефонот е доволна, бидејќи телефонот никогаш не се крши.', 'Семејството ги ставило сè во една единствена папка на телефонот и мисли дека покрило сè.', 'Копијата мора да биде надвор од телефонот. Каде се наоѓа: делот каде треба да биде.'),
  ('7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, 'sq', 'Pse është e rëndësishme të dalësh vetë me kodin e ekranit?', 'Telefoni i fëmijës qëndron në një tavolinë të kafesë dhe askush prej familjes nuk është pranë.', 'Kodi i ekranit mbron mesazhet, fotot dhe llogaritë. Ku gjendet: kodi i ekranit është çelësi yt.'),
  ('7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, 'en', 'Why is it important to unlock the phone with your own screen code?', 'The child''s phone is lying on a cafe table and nobody from the family is nearby.', 'The screen code protects messages, photos and accounts. Find this: the screen code is your key.'),
  ('7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, 'mk', 'Зошто е важно да се отклучуваш со својот код за екран?', 'Телефонот на детето лежи на маса во кафене и никој од семејството не е блиску.', 'Кодот за екран ги штити пораките, фотографиите и сметките. Каде се наоѓа: делот за кодот за екран.'),
  ('99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, 'sq', 'Sipas këtij moduli, privatësia është në thelb:', 'Fëmija 13 vjeç ka disa aplikacione të instaluara dhe nuk e ka parë asnjë leje të vendndodhjes.', 'Privatësia është kontroll i vendimeve. Ku gjendet: privatësia si mjekësi.'),
  ('99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, 'en', 'According to this module, privacy is essentially:', 'A 13-year-old has several apps installed and has not looked at any location permission.', 'Privacy is about controlling decisions. Find this: privacy as medicine.'),
  ('99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, 'mk', 'Според овој модул, приватноста суштински е:', 'Детето на 13 години има неколку инсталирани апликации и не ги проверило дозволите за локација.', 'Приватноста е контрола на одлуките. Каде се наоѓа: делот за приватноста како лек.'),
  ('642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, 'sq', 'Cilat nga këto janë mbrojtje kryesore të identitetit dhe privatësisë online?', 'Një nxënëse 14 vjeç po rregullon llogarinë e saj pasi ndryshoi pajisjen.', 'Dy hapa, pajisje e besuar dhe kontroll i lejeve. Ku gjendet: kontrolli i identitetit.'),
  ('642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, 'en', 'Which of these are key protections for online identity and privacy?', 'A 14-year-old student is setting up her account after changing her device.', 'Two steps, a trusted device and permission control. Find this: the identity control part.'),
  ('642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, 'mk', 'Кои од овае се главни заштити на идентитетот и приватноста онлајн?', 'Ученичка на 14 години ја наредува сметката откако го сменила уредот.', 'Два чека, доверлив уред и контрола на дозволите. Каде се наоѓа: делот за контролата на идентитетот.'),
  ('8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, 'sq', 'Një mik që fëmija e njeh vetëm online i dërgon mesazh: më jep fjalëkalimin tënd se dua të kontrolloj nëse llogaria jote është e sigurt. Çfarë duhet bërë?', 'Mesazhi vjen në një aplikacion ku fëmija ka vetëm një mik online. Ai i kërkon fjalëkalimin dhe kodin që i vjen në telefon.', 'Asnjë fjalëkalim, verifikim tjetër kanal, një rritur i besuar. Ku gjendet: kontrolli i identitetit.'),
  ('8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, 'en', 'A friend the child only knows online sends a message: give me your password, I want to check that your account is safe. What should be done?', 'The message arrives in an app where the child has only one online friend. He asks for the password and for the code that arrives on the phone.', 'No password, another channel, a trusted adult. Find this: the identity control part.'),
  ('8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, 'mk', 'Пријател што детето го зна само онлајн испраќа порака: дај ми ја лозинката, сакам да проверам дали твојата сметка е безбедна. Што треба да се прави?', 'Пораката пристига во апликација каде што детето има само еден онлајн пријател. Тој бара лозинка и кодот што доаѓа на телефонот.', 'Без лозинка, друг канал, доверлив возрасен. Каде се наоѓа: делот за контролата на идентитетот.'),
  ('89a6b5de-9c5f-5e12-a60e-830e0f1c05f9'::uuid, 'sq', 'Fjalët e para të një fëmijë që kërkon ndihmë duhet të jenë të plotë dhe të përshtatshme.', 'Fëmija nuk gjen fjalë të mira për të filluar dhe thotë vetëm se nuk e di se çfarë të bëjë.', 'Jam i shqetësuar mjafton për të filluar. Ku gjendet: si thua se të duhet ndihmë.'),
  ('89a6b5de-9c5f-5e12-a60e-830e0f1c05f9'::uuid, 'en', 'The first words of a child asking for help have to be complete and well phrased.', 'The child cannot find the right words to start and says only that she does not know what to do.', 'I am worried is enough to start. Find this: how you say you need help.'),
  ('89a6b5de-9c5f-5e12-a60e-830e0f1c05f9'::uuid, 'mk', 'Првите зборови на детето што бара помош мора да бидат комплетни и добро напишани.', 'Детето не може да најде вистински зборови за да започне и вели само дека не знае што да направи.', 'Се загрижен сум е доволно за почеток. Каде се наоѓа: делот како се кажува дека ти треба помош.'),
  ('03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, 'sq', 'Sipas këtij moduli, çfarë duhet bërë pas një raportimi nga një fëmijë?', 'Fëmija ka raportuar te prindi për një mesazh që i kërkonte të ndihmonte në një situatë të vështirë.', 'Diçka ndodh gjithmonë dhe të drejtat mbeten. Ku gjendet: çfarë ndodh pas raportimit.'),
  ('03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, 'en', 'According to this module, what should happen after a child reports something?', 'The child has reported to the parent about a message that asked for help in a difficult situation.', 'Something always happens and the rights stay. Find this: what happens after you report.'),
  ('03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, 'mk', 'Според овој модул, што треба да се случи по пријавата на детето?', 'Детето пријавило кај родителот за порака што барала помош во тешка ситуација.', 'Секогаш нешто се случува и правата остануваат. Каде се наоѓа: делот што се случува по пријавата.'),
  ('06159b26-f1bc-50f7-a731-6344854349fa'::uuid, 'sq', 'Sipas këtij moduli, çfarë do të thotë se një llogari është private?', null, 'Privata nuk mbulon emrin, kontaktet dhe reagimet. Ku gjendet: privatja nuk bën gjithçka të padukshme.'),
  ('06159b26-f1bc-50f7-a731-6344854349fa'::uuid, 'en', 'According to this module, what does it mean when an account is private?', null, 'Private does not cover the name, the contacts and the reactions. Find this: a private account is not invisible.'),
  ('06159b26-f1bc-50f7-a731-6344854349fa'::uuid, 'mk', 'Според овој модул, што значи кога сметката е приватна?', null, 'Приватноста не го покрива името, контактите и реакциите. Каде се наоѓа: делот приватноста не прави сè невидливо.'),
  ('b1355419-651e-5ff7-867a-555e69687d06'::uuid, 'sq', 'Cilat nga këto janë pjesë e reputacionit tënd dixhital?', null, 'Fotot, biografia, postet e vjetra dhe përgjigjjet në grupe formojnë reputacionin. Ku gjendet: çfarë mendojnë të tjerët kur të shohin.'),
  ('b1355419-651e-5ff7-867a-555e69687d06'::uuid, 'en', 'Which of these are part of your digital reputation?', null, 'Photos, the bio, old posts and answers in groups shape a reputation. Find this: what other people think when they see you.'),
  ('b1355419-651e-5ff7-867a-555e69687d06'::uuid, 'mk', 'Кои од овае се дел од твојата дигитална репутација?', null, 'Фотографиите, биографијата, старите објави и одговорите во групи ја градат репутацијата. Каде се наоѓа: делот што мислат другите кога те гледаат.'),
  ('d8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, 'sq', 'Një nxënëse 14 vjeç zbulon se një fotografi e ekranit me një post të saj është dërguar në një grup tjetër. Posti kishte ironi që në klasë dukej si shaka. Çfarë veprimi është më i përshtatshëm?', 'Fotografia e ekranit u dërgua në një grup që përfshin nxënës të rinj dhe një përfaqësues të shkollës. Posti kishte qenë i publik në rrjetin e shkollës.', 'Sinqeriteti dhe përgjegjësia e fjalës kërkojnë ndihmë dhe veprim. Ku gjendet: identiteti i qëndrueshëm.'),
  ('d8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, 'en', 'A 14-year-old student discovers that a screenshot of one of her posts has been sent to another group. The post used irony that looked like a joke in class. Which action fits best?', 'The screenshot was sent to a group that includes younger students and a school representative. The post had been public on the school network.', 'Honesty and the responsibility of the word call for help and action. Find this: a steady identity.'),
  ('d8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, 'mk', 'Ученичка на 14 години открива дека фотографија од екран со една нејзина објава е испратена во друга група. Објавата имаше иронија што во клас изгледаше како шега. Која постапка е најсоодветна?', 'Фотографијата од екран беше испратена во група во која се вклучени помлади ученици и претставник од училиштето. Објавата била јавна на мрежата на училиштето.', 'Искреноста и одговорноста на зборот бараат помош и дејствување. Каде се наоѓа: делот трајниот идентитет.'),
  ('bff63c96-a21b-5f10-8149-b4907bef0d07'::uuid, 'sq', 'Moderimi i platformës heq postet që shkelojnë rregullat, por nuk e zgjidh çdo problem dhe nuk vepron menjëherë.', null, 'Kontrolli i administratorëve është i kufizuar. Ku gjendet: posti i shpejtë dhe moderimi i platformës.'),
  ('bff63c96-a21b-5f10-8149-b4907bef0d07'::uuid, 'en', 'Platform moderation removes posts that break the rules, but it does not solve every problem and does not act at once.', null, 'The check by administrators has limits. Find this: the quick post and platform moderation.'),
  ('bff63c96-a21b-5f10-8149-b4907bef0d07'::uuid, 'mk', 'Модерирањето на платформата ги отстранува објавите што ги прекршуваат правилата, но не решава секој проблем и не дејствува веднаш.', null, 'Контролата на администраторите е ограничена. Каде се наоѓа: делот брзата објава и модерирањето на платформата.'),
  ('38278e6c-c300-567c-9a27-76291b2f411a'::uuid, 'sq', 'Sipas këtij moduli, çfarë do të thotë të ndërtosh një identitet të qëndrueshëm?', null, 'Qëndrueshmëria vjen nga përputhja e shkruarjes me zë. Ku gjendet: identiteti i qëndrueshëm.'),
  ('38278e6c-c300-567c-9a27-76291b2f411a'::uuid, 'en', 'According to this module, what does it mean to build a steady identity?', null, 'Steadiness comes from matching what you write with what you would say. Find this: a steady identity.'),
  ('38278e6c-c300-567c-9a27-76291b2f411a'::uuid, 'mk', 'Според овој модул, што значи да изградиш траен идентитет?', null, 'Трајноста доаѓа од совпаѓањето на пишувањето со зборот. Каде се наоѓа: делот трајниот идентитет.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- ------------------------------------------------------------ exam_options
insert into public.exam_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('a885189f-45d4-5eb3-9912-410549490a77'::uuid, 'dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, true, 1),
  ('c8103d41-95f7-5012-8ac8-4de2899f27c8'::uuid, 'dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, false, 2),
  ('8cfd1546-7be4-5e5a-a04c-6c20f55fa032'::uuid, 'dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, false, 3),
  ('54a4eddf-694e-5ab7-bb60-43a1c9734bc0'::uuid, 'dd02850f-d5d7-5123-8f39-c08c8e665eaf'::uuid, false, 4),
  ('d368d2ec-4819-5f32-8dee-4f9bfea418e8'::uuid, 'a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, true, 1),
  ('df41f025-4214-5ba7-a7d1-7bc87e6ebf96'::uuid, 'a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, true, 2),
  ('be9c0e09-218f-5e39-9f86-6ec5058331cc'::uuid, 'a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, true, 3),
  ('5044a941-af4e-5077-adf4-cd9693ec6683'::uuid, 'a43274ce-c6cb-5fd5-8508-ddce17c60a2f'::uuid, false, 4),
  ('065fcdbc-a4b3-508f-999f-447e226f877f'::uuid, 'a77b999a-fa53-5339-9dac-547488413a9f'::uuid, false, 1),
  ('8a13bdbd-509f-5fdb-b34e-bb9516557d4c'::uuid, 'a77b999a-fa53-5339-9dac-547488413a9f'::uuid, true, 2),
  ('61dbf309-246c-530c-8ed1-9cebc2b232af'::uuid, 'a77b999a-fa53-5339-9dac-547488413a9f'::uuid, false, 3),
  ('5e5fde22-258a-5dc6-a9d3-89fbb747b914'::uuid, 'a77b999a-fa53-5339-9dac-547488413a9f'::uuid, false, 4),
  ('01422dcd-e923-5234-b6a0-5b0335ea4665'::uuid, '0c3fcfb8-3bc0-5c5c-8bde-8ca21cc5678c'::uuid, false, 1),
  ('d6fcfbae-bdb4-5afb-96f1-4ebf03da820c'::uuid, '0c3fcfb8-3bc0-5c5c-8bde-8ca21cc5678c'::uuid, true, 2),
  ('6ae0030c-ad33-5edb-be85-4213539dfd7e'::uuid, 'f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, false, 1),
  ('bb49f901-c6f5-565c-aade-c03b0f179523'::uuid, 'f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, true, 2),
  ('02b6ac60-50ab-5eae-995a-f1280af27a9a'::uuid, 'f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, false, 3),
  ('915c1d12-2eeb-5a26-9422-7f1dc40cc23c'::uuid, 'f2db1dc8-e310-542c-b8f4-90b2d9f02a95'::uuid, false, 4),
  ('f07a0f06-5ffd-52b9-972c-9e9bdf0af345'::uuid, '297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, true, 1),
  ('07f18c31-39e0-5584-b720-d5095d78d780'::uuid, '297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, false, 2),
  ('52de4ae5-c118-586d-99e8-73cd5986e0df'::uuid, '297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, false, 3),
  ('2d9912cc-cdc9-578a-b3c5-fd7746c4202e'::uuid, '297da998-5366-5bf8-bd26-62f7536bcfea'::uuid, false, 4),
  ('8574d362-0a70-5cd8-94a1-3387fdcf7f13'::uuid, 'a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, true, 1),
  ('bbc86761-a6ab-5cc9-9d76-794729c4bb7c'::uuid, 'a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, true, 2),
  ('32638f45-6f1c-51dc-a8cf-9ee58e0f3e83'::uuid, 'a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, true, 3),
  ('486c343e-19d7-5c92-947d-7aca0fd4ab5b'::uuid, 'a17a1b2e-e318-5436-8c2e-b182c8ed6c8d'::uuid, false, 4),
  ('ebf2021d-991d-57ae-8d11-386a8961f343'::uuid, 'd556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, false, 1),
  ('95a2a571-836f-5dea-a48a-1d03ab05e659'::uuid, 'd556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, true, 2),
  ('2aa687cc-69ed-5b89-bb3b-be25aaab99bf'::uuid, 'd556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, false, 3),
  ('f0b67c21-52a0-57bf-b30a-10f608153f45'::uuid, 'd556810f-17c9-5b46-8daa-e3c68609ef24'::uuid, false, 4),
  ('3ba0211a-f3b8-5148-be67-ed3da3b38b6c'::uuid, '13ed9351-28a0-50e5-a520-9566121797df'::uuid, false, 1),
  ('68666bb4-e4c0-5747-ac81-633032c4fcc5'::uuid, '13ed9351-28a0-50e5-a520-9566121797df'::uuid, true, 2),
  ('f7dae4ca-92a1-5f6b-af84-180c30a5e9af'::uuid, '7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, false, 1),
  ('7beaa4ae-24e2-5f71-9f7d-cb95238feca8'::uuid, '7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, true, 2),
  ('83e2f0ef-052c-5299-bb97-ed20ffdc7f24'::uuid, '7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, false, 3),
  ('de4a3db0-8f4c-5b08-9764-023e73e86685'::uuid, '7e6f0e36-9d72-50c8-9b36-6323070a84bd'::uuid, false, 4),
  ('4565cded-1700-54a8-aa75-f4951faceee4'::uuid, '99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, false, 1),
  ('1e68d513-22a1-5053-b7c3-e1deda95bab0'::uuid, '99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, true, 2),
  ('dea2cc17-cdbd-51c5-8e30-be627d56b396'::uuid, '99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, false, 3),
  ('50e3400c-0194-5981-a298-c041b36c8163'::uuid, '99fc6702-7656-5c8c-afbc-a482c035dba1'::uuid, false, 4),
  ('6715af77-cd5e-5720-866b-487f59a06a20'::uuid, '642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, true, 1),
  ('f2b832d0-9c5f-552b-b9ec-aa1633aec7ae'::uuid, '642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, true, 2),
  ('d6d9011e-f596-5f5c-b413-26e98592b06e'::uuid, '642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, true, 3),
  ('9a924db1-6ad5-56ce-ab01-12053ba88f67'::uuid, '642569b7-0b67-59d8-8da6-40bd3ae4bb34'::uuid, false, 4),
  ('9cb3b0c7-ba88-59b7-9035-0aa4fc0b6671'::uuid, '8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, false, 1),
  ('5befde7b-cdb3-5d58-9950-7c911cb38f95'::uuid, '8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, true, 2),
  ('99dbfb49-a86f-54e4-ab55-1eaf1b798363'::uuid, '8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, false, 3),
  ('d1c4a905-6919-5cce-82d4-ae42868550a2'::uuid, '8c5cb617-d7a2-5a84-bd01-c9505c20910b'::uuid, false, 4),
  ('3ce76d1a-2a46-5db0-94a8-1c2baebebcbc'::uuid, '89a6b5de-9c5f-5e12-a60e-830e0f1c05f9'::uuid, false, 1),
  ('a795c9a6-6bea-5517-b008-56d8d3d287f9'::uuid, '89a6b5de-9c5f-5e12-a60e-830e0f1c05f9'::uuid, true, 2),
  ('280b8513-68c0-58c8-9018-999942ffa521'::uuid, '03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, false, 1),
  ('e2c78720-ce12-5c0d-aa2d-71df8d4a5c43'::uuid, '03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, true, 2),
  ('e66ce30f-9db7-57cf-9c62-f3e29572c5aa'::uuid, '03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, false, 3),
  ('a8393d0d-a40b-5431-8a0d-a355b98fa000'::uuid, '03f2229b-8e42-5035-9a4a-73f236470a93'::uuid, false, 4),
  ('10f9e9a4-d946-5940-9bf6-d816767fafbb'::uuid, '06159b26-f1bc-50f7-a731-6344854349fa'::uuid, true, 1),
  ('39cd7921-8d49-56de-9c1f-eac0f45a60ed'::uuid, '06159b26-f1bc-50f7-a731-6344854349fa'::uuid, false, 2),
  ('daddb2e4-fad0-5f57-977a-964d0ea08cb0'::uuid, '06159b26-f1bc-50f7-a731-6344854349fa'::uuid, false, 3),
  ('87a2fbc3-8f92-5220-8ba4-325b760c1d96'::uuid, '06159b26-f1bc-50f7-a731-6344854349fa'::uuid, false, 4),
  ('58b001fc-f97a-5099-8264-323656554d20'::uuid, 'b1355419-651e-5ff7-867a-555e69687d06'::uuid, true, 1),
  ('dae0930a-1809-588d-9200-079da9af4d80'::uuid, 'b1355419-651e-5ff7-867a-555e69687d06'::uuid, true, 2),
  ('c9ebbfbc-3002-519c-ab99-14f86311deb2'::uuid, 'b1355419-651e-5ff7-867a-555e69687d06'::uuid, true, 3),
  ('b8d8aff7-4759-5602-b4a4-7a1175977f97'::uuid, 'b1355419-651e-5ff7-867a-555e69687d06'::uuid, false, 4),
  ('adc7b710-617a-5674-9238-6df20563c044'::uuid, 'd8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, true, 1),
  ('0a1f26d7-aabd-5254-9545-f363789d34dc'::uuid, 'd8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, false, 2),
  ('bd188b99-ca95-5cc8-b392-2c8e05b858f8'::uuid, 'd8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, false, 3),
  ('2273f9ae-935b-54aa-882e-d23fa7947117'::uuid, 'd8a40aaa-2486-5086-a132-f2eb1b0f82b3'::uuid, false, 4),
  ('1f41fb68-2d5c-53d4-bac7-fba607f1f64b'::uuid, 'bff63c96-a21b-5f10-8149-b4907bef0d07'::uuid, true, 1),
  ('f3c5b5ff-8d04-51df-ac24-ca676ccd2173'::uuid, 'bff63c96-a21b-5f10-8149-b4907bef0d07'::uuid, false, 2),
  ('9534322a-8a83-5ba3-8ff3-6c16986ff870'::uuid, '38278e6c-c300-567c-9a27-76291b2f411a'::uuid, true, 1),
  ('623e0d66-198f-5731-b506-8baa3954a209'::uuid, '38278e6c-c300-567c-9a27-76291b2f411a'::uuid, false, 2),
  ('13a18efc-326f-51ae-990b-5b73d8c05768'::uuid, '38278e6c-c300-567c-9a27-76291b2f411a'::uuid, false, 3),
  ('8c677607-8d56-5534-a0e5-73893d40cbfe'::uuid, '38278e6c-c300-567c-9a27-76291b2f411a'::uuid, false, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- exam_option_translations
insert into public.exam_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('a885189f-45d4-5eb3-9912-410549490a77'::uuid, 'sq', 'Kërkesa urgjente që duhet përfunduar para se të skadojë një ofertë'),
  ('a885189f-45d4-5eb3-9912-410549490a77'::uuid, 'en', 'An urgent request that must be finished before an offer expires'),
  ('a885189f-45d4-5eb3-9912-410549490a77'::uuid, 'mk', 'Итна бара што мора да заврши пред да истече една понуда'),
  ('c8103d41-95f7-5012-8ac8-4de2899f27c8'::uuid, 'sq', 'Mesazhi që vjen nga numri i shkollës'),
  ('c8103d41-95f7-5012-8ac8-4de2899f27c8'::uuid, 'en', 'The message that comes from the school number'),
  ('c8103d41-95f7-5012-8ac8-4de2899f27c8'::uuid, 'mk', 'Пораката што доаѓа од бројот на училиштето'),
  ('8cfd1546-7be4-5e5a-a04c-6c20f55fa032'::uuid, 'sq', 'Mesazhi i gjatë me shumë detaje'),
  ('8cfd1546-7be4-5e5a-a04c-6c20f55fa032'::uuid, 'en', 'A long message with many details'),
  ('8cfd1546-7be4-5e5a-a04c-6c20f55fa032'::uuid, 'mk', 'Долга порака со многу детали'),
  ('54a4eddf-694e-5ab7-bb60-43a1c9734bc0'::uuid, 'sq', 'Mesazhi që përmend emrin e një miku'),
  ('54a4eddf-694e-5ab7-bb60-43a1c9734bc0'::uuid, 'en', 'The message that mentions the name of a friend'),
  ('54a4eddf-694e-5ab7-bb60-43a1c9734bc0'::uuid, 'mk', 'Пораката што го споменува името на пријател'),
  ('d368d2ec-4819-5f32-8dee-4f9bfea418e8'::uuid, 'sq', 'Të mos ia japësh numrin ose ndonjë informacion tjetër'),
  ('d368d2ec-4819-5f32-8dee-4f9bfea418e8'::uuid, 'en', 'To not give the number or any other information'),
  ('d368d2ec-4819-5f32-8dee-4f9bfea418e8'::uuid, 'mk', 'Да не му дадеш број или каква било друга информација'),
  ('df41f025-4214-5ba7-a7d1-7bc87e6ebf96'::uuid, 'sq', 'Të kontrollosh kush është pas logos ose emrit'),
  ('df41f025-4214-5ba7-a7d1-7bc87e6ebf96'::uuid, 'en', 'To check who is behind the logo or the name'),
  ('df41f025-4214-5ba7-a7d1-7bc87e6ebf96'::uuid, 'mk', 'Да провериш кој е зад логото или името'),
  ('be9c0e09-218f-5e39-9f86-6ec5058331cc'::uuid, 'sq', 'Të mos klikosh lidhjen me nxitje'),
  ('be9c0e09-218f-5e39-9f86-6ec5058331cc'::uuid, 'en', 'To not click the link that pushes you'),
  ('be9c0e09-218f-5e39-9f86-6ec5058331cc'::uuid, 'mk', 'Да не кликнеш линкот што те натоварува'),
  ('5044a941-af4e-5077-adf4-cd9693ec6683'::uuid, 'sq', 'Të përgjigjesh me të njëjtin ton'),
  ('5044a941-af4e-5077-adf4-cd9693ec6683'::uuid, 'en', 'To reply in the same tone'),
  ('5044a941-af4e-5077-adf4-cd9693ec6683'::uuid, 'mk', 'Да одговориш со истиот тон'),
  ('065fcdbc-a4b3-508f-999f-447e226f877f'::uuid, 'sq', 'Të dërgojë numrin e prindit, sepse oferta do të zhduket'),
  ('065fcdbc-a4b3-508f-999f-447e226f877f'::uuid, 'en', 'To send the parent''s number, because the offer will disappear'),
  ('065fcdbc-a4b3-508f-999f-447e226f877f'::uuid, 'mk', 'Да го испрати бројот на родителот, бидејќи понудата ќе исчезне'),
  ('8a13bdbd-509f-5fdb-b34e-bb9516557d4c'::uuid, 'sq', 'Të mos përgjigjë, të ruajë bërjen dhe ta tregojë prindit ose mësuesit'),
  ('8a13bdbd-509f-5fdb-b34e-bb9516557d4c'::uuid, 'en', 'To not reply, to keep the record and to show it to a parent or the teacher'),
  ('8a13bdbd-509f-5fdb-b34e-bb9516557d4c'::uuid, 'mk', 'Да не одговори, да ја зачува пораката и да ја покаже на родителот или на наставникот'),
  ('61dbf309-246c-530c-8ed1-9cebc2b232af'::uuid, 'sq', 'Të bllokojë numrin dhe të mos i thotë askujt'),
  ('61dbf309-246c-530c-8ed1-9cebc2b232af'::uuid, 'en', 'To block the number and not tell anyone'),
  ('61dbf309-246c-530c-8ed1-9cebc2b232af'::uuid, 'mk', 'Да го блокира бројот и да не му каже на никој'),
  ('5e5fde22-258a-5dc6-a9d3-89fbb747b914'::uuid, 'sq', 'Të kërkojë ndihmë nga një mik para se të vendosë'),
  ('5e5fde22-258a-5dc6-a9d3-89fbb747b914'::uuid, 'en', 'To ask a friend for help before deciding'),
  ('5e5fde22-258a-5dc6-a9d3-89fbb747b914'::uuid, 'mk', 'Да побара помош од пријател пред да одлучи'),
  ('01422dcd-e923-5234-b6a0-5b0335ea4665'::uuid, 'sq', 'E saktë'),
  ('01422dcd-e923-5234-b6a0-5b0335ea4665'::uuid, 'en', 'True'),
  ('01422dcd-e923-5234-b6a0-5b0335ea4665'::uuid, 'mk', 'Тачно'),
  ('d6fcfbae-bdb4-5afb-96f1-4ebf03da820c'::uuid, 'sq', 'E pasaktë'),
  ('d6fcfbae-bdb4-5afb-96f1-4ebf03da820c'::uuid, 'en', 'False'),
  ('d6fcfbae-bdb4-5afb-96f1-4ebf03da820c'::uuid, 'mk', 'Неточно'),
  ('6ae0030c-ad33-5edb-be85-4213539dfd7e'::uuid, 'sq', 'Sepse mesazhi zhvillohet dhe nuk kthehet më'),
  ('6ae0030c-ad33-5edb-be85-4213539dfd7e'::uuid, 'en', 'Because the message disappears and does not come back'),
  ('6ae0030c-ad33-5edb-be85-4213539dfd7e'::uuid, 'mk', 'Бидејќи пораката исчезнува и повеќе не се враќа'),
  ('bb49f901-c6f5-565c-aade-c03b0f179523'::uuid, 'sq', 'Sepse i ndalon të njëjtit mashtrim të arrijë te nxënës të tjerë'),
  ('bb49f901-c6f5-565c-aade-c03b0f179523'::uuid, 'en', 'Because it stops the same trick from reaching other students'),
  ('bb49f901-c6f5-565c-aade-c03b0f179523'::uuid, 'mk', 'Бидејќи го спречува истиот трик да стигне до другите ученици'),
  ('02b6ac60-50ab-5eae-995a-f1280af27a9a'::uuid, 'sq', 'Sepse administratori i platformës e falon nxënësin'),
  ('02b6ac60-50ab-5eae-995a-f1280af27a9a'::uuid, 'en', 'Because the platform administrator forgives the student'),
  ('02b6ac60-50ab-5eae-995a-f1280af27a9a'::uuid, 'mk', 'Бидејќи администраторот на платформата го простува ученикот'),
  ('915c1d12-2eeb-5a26-9422-7f1dc40cc23c'::uuid, 'sq', 'Sepse prindët ia shpërblenjnë nxënësit'),
  ('915c1d12-2eeb-5a26-9422-7f1dc40cc23c'::uuid, 'en', 'Because the parents reward the student'),
  ('915c1d12-2eeb-5a26-9422-7f1dc40cc23c'::uuid, 'mk', 'Бидејќи родителите го наградуваат ученикот'),
  ('f07a0f06-5ffd-52b9-972c-9e9bdf0af345'::uuid, 'sq', 'Në rrjetin publik mund të keti pajisje të tjera që mund të shohin çfarë po dërgon'),
  ('f07a0f06-5ffd-52b9-972c-9e9bdf0af345'::uuid, 'en', 'On a public network there may be other devices that could see what you send'),
  ('f07a0f06-5ffd-52b9-972c-9e9bdf0af345'::uuid, 'mk', 'На јавна мрежа може да има други уреди што можат да го видат тоа што го испраќаш'),
  ('07f18c31-39e0-5584-b720-d5095d78d780'::uuid, 'sq', 'Rrjeti publik është më i ngadaltë se ai i shtëpisë'),
  ('07f18c31-39e0-5584-b720-d5095d78d780'::uuid, 'en', 'The public network is slower than the home one'),
  ('07f18c31-39e0-5584-b720-d5095d78d780'::uuid, 'mk', 'Јавната мрежа е потивка од домашната'),
  ('52de4ae5-c118-586d-99e8-73cd5986e0df'::uuid, 'sq', 'Rrjeti publik nuk kërkon asnjë fjalëkalim, ndaj është krejt i hapur'),
  ('52de4ae5-c118-586d-99e8-73cd5986e0df'::uuid, 'en', 'The public network needs no password at all, so it is completely open'),
  ('52de4ae5-c118-586d-99e8-73cd5986e0df'::uuid, 'mk', 'Јавната мрежа не бара никаква лозинка, па е целосно отворена'),
  ('2d9912cc-cdc9-578a-b3c5-fd7746c4202e'::uuid, 'sq', 'Në rrjetin publik telefoni merr më shumë bateri'),
  ('2d9912cc-cdc9-578a-b3c5-fd7746c4202e'::uuid, 'en', 'On a public network the phone gets more battery'),
  ('2d9912cc-cdc9-578a-b3c5-fd7746c4202e'::uuid, 'mk', 'На јавна мрежа телефонот добива повеќе батерија'),
  ('8574d362-0a70-5cd8-94a1-3387fdcf7f13'::uuid, 'sq', 'Të mos hyjë në bankë ose email në rrjetin publik'),
  ('8574d362-0a70-5cd8-94a1-3387fdcf7f13'::uuid, 'en', 'To not sign in to the bank or email on the public network'),
  ('8574d362-0a70-5cd8-94a1-3387fdcf7f13'::uuid, 'mk', 'Да не се најавува во банката или на е-поштата на јавната мрежа'),
  ('bbc86761-a6ab-5cc9-9d76-794729c4bb7c'::uuid, 'sq', 'Të përdorë VPN-in si tunel i sigurt kur duhet të dërgohet diçka'),
  ('bbc86761-a6ab-5cc9-9d76-794729c4bb7c'::uuid, 'en', 'To use the VPN as a secure tunnel when something has to be sent'),
  ('bbc86761-a6ab-5cc9-9d76-794729c4bb7c'::uuid, 'mk', 'Да го користи VPN-от како безбеден тунел кога треба да се испрати нешто'),
  ('32638f45-6f1c-51dc-a8cf-9ee58e0f3e83'::uuid, 'sq', 'Të kontrollojë lejet e aplikacioneve dhe të mos japë vendndodhje pa nevojë'),
  ('32638f45-6f1c-51dc-a8cf-9ee58e0f3e83'::uuid, 'en', 'To check app permissions and not give location without a reason'),
  ('32638f45-6f1c-51dc-a8cf-9ee58e0f3e83'::uuid, 'mk', 'Да ги провери дозволите на апликациите и да не дава локација без причина'),
  ('486c343e-19d7-5c92-947d-7aca0fd4ab5b'::uuid, 'sq', 'Të japë fjalëkalimin e Wi-Fi-të një ndajtësi që ta ndihmojë'),
  ('486c343e-19d7-5c92-947d-7aca0fd4ab5b'::uuid, 'en', 'To give the Wi-Fi password to a stranger to help him'),
  ('486c343e-19d7-5c92-947d-7aca0fd4ab5b'::uuid, 'mk', 'Да ја даде лозинката на Wi-Fi на непознат за да му помогне'),
  ('ebf2021d-991d-57ae-8d11-386a8961f343'::uuid, 'sq', 'Të fshijë fotot dhe të vazhdojë lojërat, sepse nuk janë të sajat'),
  ('ebf2021d-991d-57ae-8d11-386a8961f343'::uuid, 'en', 'To delete the photos and go on with the games, because they are not hers'),
  ('ebf2021d-991d-57ae-8d11-386a8961f343'::uuid, 'mk', 'Да ги избрише фотографиите и да продолжи со игрите, бидејќи не се негови'),
  ('95a2a571-836f-5dea-a48a-1d03ab05e659'::uuid, 'sq', 'Të ndalojë, t''i tregojë prindit dhe të kërkojë kontroll të plotë të pajisjes para se ta përdorë'),
  ('95a2a571-836f-5dea-a48a-1d03ab05e659'::uuid, 'en', 'To stop, show the parent and ask for a full check of the device before using it'),
  ('95a2a571-836f-5dea-a48a-1d03ab05e659'::uuid, 'mk', 'Да застане, да му ја покаже на родителот и да побара целосна проверка на уредот пред да го користи'),
  ('2aa687cc-69ed-5b89-bb3b-be25aaab99bf'::uuid, 'sq', 'Të krijojë llogari të re dhe të harrojë llogarinë e hapur'),
  ('2aa687cc-69ed-5b89-bb3b-be25aaab99bf'::uuid, 'en', 'To create a new account and forget about the open one'),
  ('2aa687cc-69ed-5b89-bb3b-be25aaab99bf'::uuid, 'mk', 'Да создаде нова сметка и да ја заборави отворената'),
  ('f0b67c21-52a0-57bf-b30a-10f608153f45'::uuid, 'sq', 'T''i japë telefonin shokut që ta provojë një orë'),
  ('f0b67c21-52a0-57bf-b30a-10f608153f45'::uuid, 'en', 'To lend the phone to a friend to try for an hour'),
  ('f0b67c21-52a0-57bf-b30a-10f608153f45'::uuid, 'mk', 'Да му го даде телефонот на пријателот да го пробе еден час'),
  ('3ba0211a-f3b8-5148-be67-ed3da3b38b6c'::uuid, 'sq', 'E saktë'),
  ('3ba0211a-f3b8-5148-be67-ed3da3b38b6c'::uuid, 'en', 'True'),
  ('3ba0211a-f3b8-5148-be67-ed3da3b38b6c'::uuid, 'mk', 'Тачно'),
  ('68666bb4-e4c0-5747-ac81-633032c4fcc5'::uuid, 'sq', 'E pasaktë'),
  ('68666bb4-e4c0-5747-ac81-633032c4fcc5'::uuid, 'en', 'False'),
  ('68666bb4-e4c0-5747-ac81-633032c4fcc5'::uuid, 'mk', 'Неточно'),
  ('f7dae4ca-92a1-5f6b-af84-180c30a5e9af'::uuid, 'sq', 'Sepse kodi e bën telefonin më të ngadaltë'),
  ('f7dae4ca-92a1-5f6b-af84-180c30a5e9af'::uuid, 'en', 'Because the code makes the phone slower'),
  ('f7dae4ca-92a1-5f6b-af84-180c30a5e9af'::uuid, 'mk', 'Бидејќи кодот го прави телефонот потивок'),
  ('7beaa4ae-24e2-5f71-9f7d-cb95238feca8'::uuid, 'sq', 'Sepse pa të askush nuk mund të hapë mesazhet, fotot dhe llogaritë e tua'),
  ('7beaa4ae-24e2-5f71-9f7d-cb95238feca8'::uuid, 'en', 'Because without it nobody can open your messages, photos and accounts'),
  ('7beaa4ae-24e2-5f71-9f7d-cb95238feca8'::uuid, 'mk', 'Бидејќи без него никој не може да ги отвори твоите пораки, фотографии и сметки'),
  ('83e2f0ef-052c-5299-bb97-ed20ffdc7f24'::uuid, 'sq', 'Sepse kodi fshin vetë të dhënat e vjetra'),
  ('83e2f0ef-052c-5299-bb97-ed20ffdc7f24'::uuid, 'en', 'Because the code deletes the old data by itself'),
  ('83e2f0ef-052c-5299-bb97-ed20ffdc7f24'::uuid, 'mk', 'Бидејќи кодот сам ги брише старите податоци'),
  ('de4a3db0-8f4c-5b08-9764-023e73e86685'::uuid, 'sq', 'Sepse kodi ndryshon automatikisht fjalëkalimin e rrjetit'),
  ('de4a3db0-8f4c-5b08-9764-023e73e86685'::uuid, 'en', 'Because the code changes the network password automatically'),
  ('de4a3db0-8f4c-5b08-9764-023e73e86685'::uuid, 'mk', 'Бидејќи кодот автоматски ја менува лозинката на мрежата'),
  ('4565cded-1700-54a8-aa75-f4951faceee4'::uuid, 'sq', 'Të mos përdorësh asnjë pajisje online'),
  ('4565cded-1700-54a8-aa75-f4951faceee4'::uuid, 'en', 'To not use any device online'),
  ('4565cded-1700-54a8-aa75-f4951faceee4'::uuid, 'mk', 'Да не се користи ниту еден уред онлајн'),
  ('1e68d513-22a1-5053-b7c3-e1deda95bab0'::uuid, 'sq', 'Të kontrollosh cilat leje dhe çfarë informacioni ndahet, dhe t''i heqësh ato që s''janë të duhshme'),
  ('1e68d513-22a1-5053-b7c3-e1deda95bab0'::uuid, 'en', 'To check which permissions are given and what information is shared, and remove what is not needed'),
  ('1e68d513-22a1-5053-b7c3-e1deda95bab0'::uuid, 'mk', 'Да провери кои дозволи се дадени и какви информации се споделуваат, и да ги отстрани оние што не се потребни'),
  ('dea2cc17-cdbd-51c5-8e30-be627d56b396'::uuid, 'sq', 'Të fshish çdo gjurmë në fund të çdo dite'),
  ('dea2cc17-cdbd-51c5-8e30-be627d56b396'::uuid, 'en', 'To delete every trace at the end of each day'),
  ('dea2cc17-cdbd-51c5-8e30-be627d56b396'::uuid, 'mk', 'Да се брише секој траг на крајот на секој ден'),
  ('50e3400c-0194-5981-a298-c041b36c8163'::uuid, 'sq', 'Të mos kërkosh kurrë më në internet'),
  ('50e3400c-0194-5981-a298-c041b36c8163'::uuid, 'en', 'To never search online again'),
  ('50e3400c-0194-5981-a298-c041b36c8163'::uuid, 'mk', 'Да не се бара повеќе никогаш на интернет'),
  ('6715af77-cd5e-5720-866b-487f59a06a20'::uuid, 'sq', 'Verifikimi në dy hapa'),
  ('6715af77-cd5e-5720-866b-487f59a06a20'::uuid, 'en', 'Two-step verification'),
  ('6715af77-cd5e-5720-866b-487f59a06a20'::uuid, 'mk', 'Двостепената проверка'),
  ('f2b832d0-9c5f-552b-b9ec-aa1633aec7ae'::uuid, 'sq', 'Një pajisje e besuar për të marrë kodet'),
  ('f2b832d0-9c5f-552b-b9ec-aa1633aec7ae'::uuid, 'en', 'One trusted device to receive codes'),
  ('f2b832d0-9c5f-552b-b9ec-aa1633aec7ae'::uuid, 'mk', 'Еден доверлив уред за примање кодови'),
  ('d6d9011e-f596-5f5c-b413-26e98592b06e'::uuid, 'sq', 'Kontrolli i lejeve të vendndodhjes dhe të mikrofonit'),
  ('d6d9011e-f596-5f5c-b413-26e98592b06e'::uuid, 'en', 'Control of location and microphone permissions'),
  ('d6d9011e-f596-5f5c-b413-26e98592b06e'::uuid, 'mk', 'Контрола на дозволите за локација и микрофон'),
  ('9a924db1-6ad5-56ce-ab01-12053ba88f67'::uuid, 'sq', 'Ndërrimi i emrit të llogarisë çdo javë'),
  ('9a924db1-6ad5-56ce-ab01-12053ba88f67'::uuid, 'en', 'Changing the account name every week'),
  ('9a924db1-6ad5-56ce-ab01-12053ba88f67'::uuid, 'mk', 'Менување на името на сметката секоја недела'),
  ('9cb3b0c7-ba88-59b7-9035-0aa4fc0b6671'::uuid, 'sq', 'T''i jepet fjalëkalimi, sepse është mik dhe duket e sigurt'),
  ('9cb3b0c7-ba88-59b7-9035-0aa4fc0b6671'::uuid, 'en', 'To give the password, because he is a friend and seems trustworthy'),
  ('9cb3b0c7-ba88-59b7-9035-0aa4fc0b6671'::uuid, 'mk', 'Да му се даде лозинката, бидејќи е пријател и изгледа доверлив'),
  ('5befde7b-cdb3-5d58-9950-7c911cb38f95'::uuid, 'sq', 'Të mos jepet asnjë fjalëkalim ose kod, të verifikohet me një kanal tjetër dhe t''i thuhet një rritur i besuar'),
  ('5befde7b-cdb3-5d58-9950-7c911cb38f95'::uuid, 'en', 'To give no password or code, to verify through another channel and to tell a trusted adult'),
  ('5befde7b-cdb3-5d58-9950-7c911cb38f95'::uuid, 'mk', 'Да не се даде никаква лозинка или код, да се провери преку друг канал и да се каже на доверлив возрасен'),
  ('99dbfb49-a86f-54e4-ab55-1eaf1b798363'::uuid, 'sq', 'Të ndryshohet fjalëkalimi dhe t''i dërgohet me mesazh fjalëkalimi i ri'),
  ('99dbfb49-a86f-54e4-ab55-1eaf1b798363'::uuid, 'en', 'To change the password and send the new one by message'),
  ('99dbfb49-a86f-54e4-ab55-1eaf1b798363'::uuid, 'mk', 'Да се смени лозинката и да му се прати новата по порака'),
  ('d1c4a905-6919-5cce-82d4-ae42868550a2'::uuid, 'sq', 'Të fshihet mesazhi për të mos e shqetësuar askënd'),
  ('d1c4a905-6919-5cce-82d4-ae42868550a2'::uuid, 'en', 'To hide the message so nobody gets worried'),
  ('d1c4a905-6919-5cce-82d4-ae42868550a2'::uuid, 'mk', 'Да се скрие пораката за да не се загрижи никој'),
  ('3ce76d1a-2a46-5db0-94a8-1c2baebebcbc'::uuid, 'sq', 'E saktë'),
  ('3ce76d1a-2a46-5db0-94a8-1c2baebebcbc'::uuid, 'en', 'True'),
  ('3ce76d1a-2a46-5db0-94a8-1c2baebebcbc'::uuid, 'mk', 'Тачно'),
  ('a795c9a6-6bea-5517-b008-56d8d3d287f9'::uuid, 'sq', 'E pasaktë'),
  ('a795c9a6-6bea-5517-b008-56d8d3d287f9'::uuid, 'en', 'False'),
  ('a795c9a6-6bea-5517-b008-56d8d3d287f9'::uuid, 'mk', 'Неточно'),
  ('280b8513-68c0-58c8-9018-999942ffa521'::uuid, 'sq', 'Asgjë më shumë; raportimi mbyll çështjen'),
  ('280b8513-68c0-58c8-9018-999942ffa521'::uuid, 'en', 'Nothing more; the report closes the matter'),
  ('280b8513-68c0-58c8-9018-999942ffa521'::uuid, 'mk', 'Ништо повеќе; пријавата ја затвора прашањето'),
  ('e2c78720-ce12-5c0d-aa2d-71df8d4a5c43'::uuid, 'sq', 'Të kontrollohet çfarë ndodhi dhe të vendoset çfarë të ndërmerret, me të drejtat e fëmijës të ruajtura'),
  ('e2c78720-ce12-5c0d-aa2d-71df8d4a5c43'::uuid, 'en', 'To check what happened and decide what to do, with the child''s rights kept'),
  ('e2c78720-ce12-5c0d-aa2d-71df8d4a5c43'::uuid, 'mk', 'Да се провери што се случило и да се одлучи што да се преземе, со правата на детето зачувани'),
  ('e66ce30f-9db7-57cf-9c62-f3e29572c5aa'::uuid, 'sq', 'Të pritet vetëm, sepse askush nuk ndryshon asgjë'),
  ('e66ce30f-9db7-57cf-9c62-f3e29572c5aa'::uuid, 'en', 'To only wait, because nobody changes anything'),
  ('e66ce30f-9db7-57cf-9c62-f3e29572c5aa'::uuid, 'mk', 'Само да се чека, бидејќи никој не менува ништо'),
  ('a8393d0d-a40b-5431-8a0d-a355b98fa000'::uuid, 'sq', 'Të ndryshojnë rregullat e llogarisë pa pyetur fëmijën'),
  ('a8393d0d-a40b-5431-8a0d-a355b98fa000'::uuid, 'en', 'To change the rules of the account without asking the child'),
  ('a8393d0d-a40b-5431-8a0d-a355b98fa000'::uuid, 'mk', 'Да се сменат правилата на сметката без да се праша детето'),
  ('10f9e9a4-d946-5940-9bf6-d816767fafbb'::uuid, 'sq', 'Se disa gjëra, si emri i profilit dhe reagimet, mbeten të dukshme'),
  ('10f9e9a4-d946-5940-9bf6-d816767fafbb'::uuid, 'en', 'That some things, such as the profile name and reactions, stay visible'),
  ('10f9e9a4-d946-5940-9bf6-d816767fafbb'::uuid, 'mk', 'Дека некои работи, како името на профилот и реакциите, остануваат видливи'),
  ('39cd7921-8d49-56de-9c1f-eac0f45a60ed'::uuid, 'sq', 'Se asnjë njeri nuk mund ta shohë profilin'),
  ('39cd7921-8d49-56de-9c1f-eac0f45a60ed'::uuid, 'en', 'That nobody can see the profile'),
  ('39cd7921-8d49-56de-9c1f-eac0f45a60ed'::uuid, 'mk', 'Дека никој не може да го види профилот'),
  ('daddb2e4-fad0-5f57-977a-964d0ea08cb0'::uuid, 'sq', 'Se postet fshihen vetë pas një muaji'),
  ('daddb2e4-fad0-5f57-977a-964d0ea08cb0'::uuid, 'en', 'That posts disappear on their own after a month'),
  ('daddb2e4-fad0-5f57-977a-964d0ea08cb0'::uuid, 'mk', 'Дека објавите исчезнуваат сами по месец'),
  ('87a2fbc3-8f92-5220-8ba4-325b760c1d96'::uuid, 'sq', 'Se vetëm administratorët e platformës mund ta shohin'),
  ('87a2fbc3-8f92-5220-8ba4-325b760c1d96'::uuid, 'en', 'That only the platform administrators can see it'),
  ('87a2fbc3-8f92-5220-8ba4-325b760c1d96'::uuid, 'mk', 'Дека само администраторите на платформата можат да го видат'),
  ('58b001fc-f97a-5099-8264-323656554d20'::uuid, 'sq', 'Fotot dhe biografia në profil'),
  ('58b001fc-f97a-5099-8264-323656554d20'::uuid, 'en', 'The photos and the bio in the profile'),
  ('58b001fc-f97a-5099-8264-323656554d20'::uuid, 'mk', 'Фотографиите и биографијата во профилот'),
  ('dae0930a-1809-588d-9200-079da9af4d80'::uuid, 'sq', 'Postet e vjetra që mbeten të dukshme'),
  ('dae0930a-1809-588d-9200-079da9af4d80'::uuid, 'en', 'The old posts that stay visible'),
  ('dae0930a-1809-588d-9200-079da9af4d80'::uuid, 'mk', 'Старите објави што остануваат видливи'),
  ('c9ebbfbc-3002-519c-ab99-14f86311deb2'::uuid, 'sq', 'Përgjigjja që jep në një grup'),
  ('c9ebbfbc-3002-519c-ab99-14f86311deb2'::uuid, 'en', 'The answer you give in a group'),
  ('c9ebbfbc-3002-519c-ab99-14f86311deb2'::uuid, 'mk', 'Одговорот што го даваш во една група'),
  ('b8d8aff7-4759-5602-b4a4-7a1175977f97'::uuid, 'sq', 'Numri i gjirove të llogarisë'),
  ('b8d8aff7-4759-5602-b4a4-7a1175977f97'::uuid, 'en', 'The number of account pins'),
  ('b8d8aff7-4759-5602-b4a4-7a1175977f97'::uuid, 'mk', 'Бројот на забодени објави на сметката'),
  ('adc7b710-617a-5674-9238-6df20563c044'::uuid, 'sq', 'Të njohë me prindin ose mësuesin, të kërkojë ndihmë dhe të kërkojë heqjen e përmbajtjes'),
  ('adc7b710-617a-5674-9238-6df20563c044'::uuid, 'en', 'To talk to a parent or teacher, ask for help, and request the removal of the content'),
  ('adc7b710-617a-5674-9238-6df20563c044'::uuid, 'mk', 'Да зборува со родител или наставник, да побара помош и да побара отстранување на содржината'),
  ('0a1f26d7-aabd-5254-9545-f363789d34dc'::uuid, 'sq', 'Të shkruajë një post tjetër për të shpjeguar vetveten'),
  ('0a1f26d7-aabd-5254-9545-f363789d34dc'::uuid, 'en', 'To write another post explaining herself'),
  ('0a1f26d7-aabd-5254-9545-f363789d34dc'::uuid, 'mk', 'Да напише друга објава за да се објасни'),
  ('bd188b99-ca95-5cc8-b392-2c8e05b858f8'::uuid, 'sq', 'Të fshijë foton nga telefoni i saj dhe të mos merrë më parasysh'),
  ('bd188b99-ca95-5cc8-b392-2c8e05b858f8'::uuid, 'en', 'To delete the photo from her own phone and not think about it any more'),
  ('bd188b99-ca95-5cc8-b392-2c8e05b858f8'::uuid, 'mk', 'Да ја избрише фотографијата од својот телефон и да не мисли повеќе за неа'),
  ('2273f9ae-935b-54aa-882e-d23fa7947117'::uuid, 'sq', 'Të kërkojë që të gjithë anëtarët e grupit të shkruajnë se s''e kanë parë'),
  ('2273f9ae-935b-54aa-882e-d23fa7947117'::uuid, 'en', 'To ask all the members of the group to write that they have not seen it'),
  ('2273f9ae-935b-54aa-882e-d23fa7947117'::uuid, 'mk', 'Да побара сите членови на групата да напишат дека не го виделе'),
  ('1f41fb68-2d5c-53d4-bac7-fba607f1f64b'::uuid, 'sq', 'E saktë'),
  ('1f41fb68-2d5c-53d4-bac7-fba607f1f64b'::uuid, 'en', 'True'),
  ('1f41fb68-2d5c-53d4-bac7-fba607f1f64b'::uuid, 'mk', 'Тачно'),
  ('f3c5b5ff-8d04-51df-ac24-ca676ccd2173'::uuid, 'sq', 'E pasaktë'),
  ('f3c5b5ff-8d04-51df-ac24-ca676ccd2173'::uuid, 'en', 'False'),
  ('f3c5b5ff-8d04-51df-ac24-ca676ccd2173'::uuid, 'mk', 'Неточно'),
  ('9534322a-8a83-5ba3-8ff3-6c16986ff870'::uuid, 'sq', 'Të shkruash vetëm gjëra që do t''i thuash me zë'),
  ('9534322a-8a83-5ba3-8ff3-6c16986ff870'::uuid, 'en', 'To write only things you would say out loud'),
  ('9534322a-8a83-5ba3-8ff3-6c16986ff870'::uuid, 'mk', 'Да пишуваш само работи што би ги рекол наглас'),
  ('623e0d66-198f-5731-b506-8baa3954a209'::uuid, 'sq', 'Të mos postosh kurrë më'),
  ('623e0d66-198f-5731-b506-8baa3954a209'::uuid, 'en', 'To never post any more'),
  ('623e0d66-198f-5731-b506-8baa3954a209'::uuid, 'mk', 'Да не објавуваш никогаш повеќе'),
  ('13a18efc-326f-51ae-990b-5b73d8c05768'::uuid, 'sq', 'Të shkruash gjithmonë gjëra të mira për imaz'),
  ('13a18efc-326f-51ae-990b-5b73d8c05768'::uuid, 'en', 'To always write nice things for the sake of the image'),
  ('13a18efc-326f-51ae-990b-5b73d8c05768'::uuid, 'mk', 'Да пишуваш секогаш убати работи заради имиџот'),
  ('8c677607-8d56-5534-a0e5-73893d40cbfe'::uuid, 'sq', 'Të fshijë çdo post të vjetër nga profili'),
  ('8c677607-8d56-5534-a0e5-73893d40cbfe'::uuid, 'en', 'To delete every old post from the profile'),
  ('8c677607-8d56-5534-a0e5-73893d40cbfe'::uuid, 'mk', 'Да ги избришеш сите стари објави од профилот')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ---------------------------------------------------------------------
-- Fundi i seed-it. Kursi mbetet is_published = false deri ta shqyrtoje admini.
-- ---------------------------------------------------------------------
