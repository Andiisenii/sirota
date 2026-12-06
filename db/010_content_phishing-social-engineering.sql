-- ====================================================================
-- Sirota — seed i kursit 'phishing-social-engineering'
-- Gjeneruar nga services/courses/phishing-social-engineering/ (mos e edito me dore).
--   python tools/gen_course_seeds.py
-- ====================================================================

-- ----------------------------------------------------------------------- kursi
insert into public.courses (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)
values ('626b578e-dc39-57af-ae2a-f56b606a6f45'::uuid, 'phishing-social-engineering', 'employees', 'basics', 150, false, 20, 12)
on conflict (slug) do update
  set audience          = excluded.audience,
      level             = excluded.level,
      duration_min      = excluded.duration_min,
      cert_valid_months = excluded.cert_valid_months;

-- ----------------------------------------------------------- course_translations
insert into public.course_translations (course_id, lang, title, summary, description_md)
select v.course_id, v.lang, v.title, v.summary, v.description_md
from (values
  ('626b578e-dc39-57af-ae2a-f56b606a6f45'::uuid, 'sq', 'Phishing-i dhe mashtrimi', 'Si të njohesh mesazhet mashtruese dhe si të mos bie në grackë — me skenarë realë nga puna dhe jeta e përditshme.', 'Phishing-i është vërtet më i shpeshtë dhe më i rrezikshëm se sa duket: nuk vjen vetëm me email, por edhe me SMS, telefonata, mesazhe në WhatsApp, reklama që ngjajnë përritje ose punësim. Në këtë kurs mëson t''i shohësh shenjat, t''i verifikosh kërkesat, të raportosh mesazhet e dyshimta dhe të mbrohesh kur dikush po të bind me urgjencë. Çdo leksion përfundon me një kuiz me skenarë realë.'),
  ('626b578e-dc39-57af-ae2a-f56b606a6f45'::uuid, 'en', 'Phishing and social engineering', 'How to spot deceptive messages and avoid traps — with real scenarios from work and everyday life.', 'Phishing is more common and more dangerous than it looks: it does not only arrive by email, but also through SMS, calls, WhatsApp messages, ads that look like giveaways or job offers. In this course you learn to spot the warning signs, verify requests, report suspicious messages and stay safe when someone pressures you with urgency. Every lesson ends with a scenario-based quiz.'),
  ('626b578e-dc39-57af-ae2a-f56b606a6f45'::uuid, 'mk', 'Фишинг и социјална инжењерија', 'Како да ги препознавате измамничките пораки и да не паѓате во стапица — со вистински сценарија од работата и секојдневниот живот.', 'Фишингот е почест и поопасен отколку што изгледа: не доаѓа само по е-мејл, туку и по СМС, телефон, пораки на WhatsApp, реклами што личат на награди или работа. Во овој курс ќе научите да ги забележувате знаците, да ги проверувате барањата, да пријавувате сомнежни пораки и да се заштитувате кога некој веднаш не притиска. Секој час завршува со тест со сценарија.')
) as v(course_id, lang, title, summary, description_md)
on conflict (course_id, lang) do update
  set title         = excluded.title,
      summary       = excluded.summary,
      description_md = excluded.description_md;

-- ----------------------------------------------------------------------- modulet
insert into public.modules (id, course_id, sort_order, level)
select v.id, c.id, v.sort_order, v.level
from (values
  ('5ee67b4f-4282-55f3-835e-05146f50d07c'::uuid, 1, 'basics'),
  ('ffdaa404-67be-5a8c-bac9-8ca091f991e5'::uuid, 2, 'intermediate'),
  ('a936926c-5535-5883-b857-4759478f9d6d'::uuid, 3, 'advanced'),
  ('334d3dba-e731-5773-b065-3f7049b8f1e6'::uuid, 4, 'advanced')
) as v(id, sort_order, level)
cross join (select id from public.courses where slug = 'phishing-social-engineering') c
on conflict (id) do update
  set course_id  = excluded.course_id,
      sort_order = excluded.sort_order,
      level      = excluded.level;

-- ---------------------------------------------------------- module_translations
insert into public.module_translations (module_id, lang, title, intro_md)
select v.module_id, v.lang, v.title, null
from (values
  ('5ee67b4f-4282-55f3-835e-05146f50d07c'::uuid, 'sq', 'Njohja e mesazheve të rrezikut'),
  ('5ee67b4f-4282-55f3-835e-05146f50d07c'::uuid, 'en', 'Spotting risky messages'),
  ('5ee67b4f-4282-55f3-835e-05146f50d07c'::uuid, 'mk', 'Препознавање на ризични пораки'),
  ('ffdaa404-67be-5a8c-bac9-8ca091f991e5'::uuid, 'sq', 'Teknikat e mashtrimit'),
  ('ffdaa404-67be-5a8c-bac9-8ca091f991e5'::uuid, 'en', 'Deception techniques'),
  ('ffdaa404-67be-5a8c-bac9-8ca091f991e5'::uuid, 'mk', 'Техники на измамничество'),
  ('a936926c-5535-5883-b857-4759478f9d6d'::uuid, 'sq', 'Si të mbrohesh'),
  ('a936926c-5535-5883-b857-4759478f9d6d'::uuid, 'en', 'How to protect yourself'),
  ('a936926c-5535-5883-b857-4759478f9d6d'::uuid, 'mk', 'Како да се заштитите'),
  ('334d3dba-e731-5773-b065-3f7049b8f1e6'::uuid, 'sq', 'Phishing-i në organizatë'),
  ('334d3dba-e731-5773-b065-3f7049b8f1e6'::uuid, 'en', 'Phishing at work'),
  ('334d3dba-e731-5773-b065-3f7049b8f1e6'::uuid, 'mk', 'Фишинг на работа')
) as v(module_id, lang, title)
on conflict (module_id, lang) do update set title = excluded.title;

-- --------------------------------------------------------------------- leksionet
insert into public.lessons
  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status, level, illustration)
select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, 80, v.is_kids, true, 'draft', v.level, v.illustration
from (values
  ('5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, '5ee67b4f-4282-55f3-835e-05146f50d07c'::uuid, 'email-phishing-shenjat', 1, 6, false, 'basics', ''),
  ('463067c1-8eff-509d-86e9-603483ace6f2'::uuid, '5ee67b4f-4282-55f3-835e-05146f50d07c'::uuid, 'domeni-dhe-lidhja', 2, 6, false, 'basics', ''),
  ('fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, '5ee67b4f-4282-55f3-835e-05146f50d07c'::uuid, 'vishing-dhe-smishing', 3, 6, false, 'basics', ''),
  ('ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'ffdaa404-67be-5a8c-bac9-8ca091f991e5'::uuid, 'urgjenca-dhe-frika', 1, 7, false, 'intermediate', ''),
  ('2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'ffdaa404-67be-5a8c-bac9-8ca091f991e5'::uuid, 'zri-i-autoritetit', 2, 7, false, 'intermediate', ''),
  ('b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'ffdaa404-67be-5a8c-bac9-8ca091f991e5'::uuid, 'pretexting-dhe-qr', 3, 8, false, 'intermediate', ''),
  ('c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'a936926c-5535-5883-b857-4759478f9d6d'::uuid, 'verifikimi-i-kerave', 1, 6, false, 'advanced', ''),
  ('bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'a936926c-5535-5883-b857-4759478f9d6d'::uuid, 'mesazhi-dyshimt-raportimi', 2, 6, false, 'advanced', ''),
  ('f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'a936926c-5535-5883-b857-4759478f9d6d'::uuid, 'filtrat-edukimi-ndihma', 3, 6, false, 'advanced', ''),
  ('fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, '334d3dba-e731-5773-b065-3f7049b8f1e6'::uuid, 'klikimi-dhe-nderprerja', 1, 7, false, 'advanced', ''),
  ('6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, '334d3dba-e731-5773-b065-3f7049b8f1e6'::uuid, 'raportimi-dhe-fakturat', 2, 7, false, 'advanced', ''),
  ('2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, '334d3dba-e731-5773-b065-3f7049b8f1e6'::uuid, 'stafi-politikat-kostoja', 3, 7, false, 'advanced', '')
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
  ('5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'sq', 'Shenjat e emailit phishing', '## Mesazhi imiton, jo falsifikon

Një email phishing nuk ka nevojë të duket i huaj. Ai imiton rutinën e punës: përdor emrin e institucionit, vendos logon dhe përdor tonin që e dëgjon çdo ditë. Fjala “sipas politikës sonë” e bën mesazhin të duket i zakonshëm. Mashtrimi nuk fshihet te shkrimi, por te shënjat që i detyrojnë të veprosh.

## Katër shenjat kryesore

**Domeni që imiton.** Shkruani emrin e dërguesit, jo vetëm emrin që shfaqet para fjalës “nga”. “paga@kormorimi-albanie.com” nuk është posta e kësaj kompanie, edhe nëse logotika përshtatet.

**Urgjenca e fabrikuar.** “Brenda 24 orëve”, “sot deri në orën 16:00”, “shtyhet vetëm sot” janë afate që nuk ekzistojnë në asnjë procedurë reale. Afati i rremë heq kohën e verifikimit.

**Kërkesa për të dhëna ose para.** “Përditëso të dhënat”, “konfirmo pagën” ose “shkarko bonden” tregojnë një objektiv: informacionin që i lejon mashtruesit të hyjë në llogari ose të zërë para. Banka reale nuk kërkon fjalëkalimin me email.

**Lidhja që fshih pasqyren.** Teksti i lidhjes dhe destinacioni i saj mund të jenë dy gjëra të ndryshme. Shkronja e parë e adresës tregon kush është vërtet pronari i faqes.

## Shembull praktik

Një mësues merr email nga “prindi i nxënësit”: “Jam në spital, mësoni menjëherë detyrat e fëmijës.” Mesazhi përmban numrin e saktë të shkollës dhe një lidhje “Shkarko orarin”, ku adresa e vërtetë është një faqe e rastësishme që kërkon emrin e prindit dhe një kod që i dërgohet në telefon. Dyshimi vjen vetëm nga fakti që kërkesa për njerëz në spital duhet të bëhet nga telefon.

## Katër pyetje para se të veprosh

Para se të hapësh një lidhje ose të përgjigjesh, kërko përgjigje në katër pyetje: Kush e dërgoi mesazhin sipas domenit? A është kërkesa normale për këtë rol? Pse të jetë tani dhe jo nesër? A e konfirmon ndonjë kontakt tjetër këtë kërkesë? Nëse mungon një përgjigje, nuk veprohet, por kontrollet.', '- Të identifikojë shenjat kryesore të një email-i phishing: domen i ngjashëm, urgjencë e rremë dhe kërkesë për të dhëna.
- Të shpjegojë pse lidhja që fshih pasqyren e dërguesit është më e rrezikshme se sa teksti i mesazhit.
- Të zbatojë një kontroll të shpejtë me katër pyetje para se të hapë një lidhje ose të përgjigjet.'),
  ('5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'en', 'Signs of a phishing email', '## The message imitates, it does not fake

A phishing email need not look foreign. It imitates the routine of work: it uses the institution''s name, places the logo and uses the tone you hear every day. The phrase “according to our policy” makes a message look normal. The deception is not hidden in the writing, but in the signs that push you to act.

## The four main signs

**The imitating domain.** Read the sender''s domain, not just the name before the word “from”. “pay@kormorimi-albanie.com” is not this company''s mailbox, even if the logo matches.

**Manufactured urgency.** “Within 24 hours”, “today until 16:00”, “today only” are deadlines that exist in no real procedure. The false deadline removes the time for verification.

**A request for data or money.** “Update your details”, “confirm the payment” or “download the voucher” point to one goal: information that lets the attacker enter an account or take money. A real bank never asks for your password by email.

**The link that hides the mirror.** The link text and its destination can be two different things. The first part of the address shows who really owns the page.

## A practical example

A teacher receives an email from “a student''s parent”: “I am in hospital, please send me my child''s homework right away.” The message carries the correct school number and a “Download the schedule” link whose real address is a random page asking for the parent''s name and a code sent to the phone. The doubt comes only from the fact that a hospital request should come by phone.

## Four questions before you act

Before you open a link or reply, find answers to four questions: Who sent the message according to the domain? Is the request normal for this role? Why now and not tomorrow? Does another contact confirm this request? If one answer is missing, you do not act, you check.', '- To identify the main signs of a phishing email: a lookalike domain, false urgency and a request for data.
- To explain why a link that hides the real destination is more dangerous than the message text.
- To apply a quick four-question check before opening a link or replying.'),
  ('5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'mk', 'Знаци на фишинг имејлот', '## Пораката имитира, не измамува

Фишинг имејлот не мора да изгледа стран. Тој го имитира рутината на работата: ја користи името на институцијата, го става логото и користи тон што го слушате секој ден. Изразот „според нашата политика“ е доволен пораката да изгледа нормална. Измамничкиот дел не се крие во начинот на пишување, туку во знаците што велат дека треба да се делува.

## Четирите главни знаци

**Доменот што имитира.** Прочитајте го доменот на испратениот, а не само името што се појавува пред зборот „од“. „plata@kormorimi-albanie.com“ не е пошта на оваа компанија, дури и ако логото се совпаѓа.

**Вештаниот брзотеж.** „Во рок од 24 часа“, „денес до 16:00“, „само денес“ се рокови што не постојат во ниту еден вистински постапка. Лажниот рок го зема времето за проверка.

**Барање за податоци или пари.** „Ажурирајте ги податоците“, „потврдете го плаќањето“ или „преземете го ваучерот“ укажуваат на една цел: податоците што му овозможуваат на напаѓачот да влезе во сметка или да земе пари. Вистинска банка никогаш не бара лозинка преку имејл.

**Линкот што го прикрива огледалото.** Текстот на линкот и неговата одредиште можат да бидат две различни работи. Првиот дел од адресата покажува кој навистина го има сајтот.

## Практичен пример

Наставник добива имејл од „родител на ученикот“: „Сем во болница, ве молам испратете ги веднаш домашните задачи на детето.“ Пораката го содржи точниот број на училиштето и линк „Преземи го распоредот“, чија вистинска адреса е случајна страница што го бара името на родителот и код добиен на телефон. Сомнежот се јавува само од фактот дека барањето за луѓе во болница треба да доаѓа по телефон.

## Четири прашања пред да се делува

Пред да отворите линк или да одговорите, побарајте одговор на четири прашања: Кој го испратил пораката според доменот? Дали барањето е нормално за оваа улога? Зошто сега, а не утре? Дали друг контакт го потврдува барањето? Ако недостига еден одговор, не се делува, се проверува.', '- Да ги препознаваат главните знаци на фишинг имејлот: сличен домен, лажна итност и барање за податоци.
- Да го објаснат зошто линкот што го прикрива вистинската одредиште е опасниот од текстот на пораката.
- Да применат брза проверка со четири прашања пред да отворат линк или да одговорат.'),
  ('463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'sq', 'Verifikimi i domenit dhe i lidhjes', '## Fushat e adresës së fshehur

Një email ka më shumë se një adresë të dukshme: emrin e dërguesit, adresën e përgjigjes, lidhjet brenda mesazhit dhe emrin që nënshkruan mesazhin. Mashtruesit i mbajnë të gjitha këto, sepse njerëzit shikojnë vetëm atë që duket. Shembull, emri i shfaqur mund të jetë “Sektori i Burimeve Njerëzore”, ndërsa adresa reale të lexohet “burime@hr-portal-login.net”. Kjo nuk është gabim teknik, është sjellje e qëllimshme.

## Si kontrollohet domeni i dërguesit

Kontrolli fillon duke lexuar adresën nga e majta në të djathtë, pjesën pas “@” deri te slash-i i parë. Kjo është domeni i vërtetë. Pastaj pyesni tri gjëra: a përputhet me domenin që e prisni për atë institucion? A fillon me https? A është adresa e përgjigjes e njëjtë me dërguesin? Nëse diçka nuk përputhet, emaili raportohet, jo përgjigjur.

## Si kontrollohet një lidhje

Askaj nga mesazhet nuk hapet vetëm sepse teksti i tij duket i sigurt. Zgjidhni lidhjen pa e klikuar dhe vendosni adresën në shiritin e adresës. Shfaqet adresa e plotë. Nëse fillon me http, jo https, ose përmban një domen që nuk i ngjan asnjë që përmend mesazhi, atëherë nuk hapet.

## Shembull praktik

Një mësues merr email me subjektin “Ndryshim i orarit”, nga adresa “sekretaria@shkolla-shqiponie.info”, me një lidhje “Shkarko orarin e ri”. Fjala “shqiponie” është vetëm tekst brenda emrit të domenit, jo vetë domeni. Mësuesi nuk klikon, por hap kontaktet e shkollës që i ka tashmë në telefon dhe pyet sekretaren. Përgjigja: shkolla nuk ka ndryshim orari.

## Parimi i verifikimit në kanal tjetër

Rregulli më i vlefshëm është i thjeshtë: një kërkesë verifikohet gjithmonë përmes një kanali që e zgjedhni ju, jo përmes kanali që vjen me mesazhin. Nëse mesazhi kërkon të hapni një lidhje për të verifikuar identitetin, ai po ju thotë të hapni derën për vjedhjen.', '- Të lexojë adresën e plotë të një email-i dhe të dallojë emrin e shfaqur nga domeni i vërtetë.
- Të kontrollojë një lidhje pa e klikuar, duke parë adresën e vërtetë të faqes.
- Të verifikojë çdo kërkesë përmes një kanali që e zgjedh vetë, jo përmes mesazhit.'),
  ('463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'en', 'Verifying the domain and the link', '## The hidden fields of the address

An email carries more than one visible address: the sender''s name, the reply-to address, the links inside the message and the signature. Attackers keep all of them, because people look only at what is visible. The display name may read “Human Resources Department”, while the real address reads “hr@hr-portal-login.net”. This is not a technical mistake; it is deliberate.

## How to check the sender''s domain

Start by reading the address from left to right, the part after “@” up to the first slash. That is the real domain. Then ask three things: does it match the domain you expect for that institution? Does it start with https? Is the reply-to address the same as the sender? If anything does not match, the email gets reported, not answered.

## How to check a link

No link is opened only because its text looks safe. Select the link without clicking it and place the address in the browser''s address bar. The full address appears. If it starts with http instead of https, or contains a domain that resembles nothing in the message, then it is not opened.

## A practical example

A teacher receives an email titled “Schedule change”, from “secretary@school-shqiponie.info”, with a “Download the new schedule” link. The word “shqiponie” is only text inside the domain name, not the domain itself. The teacher does not click; instead they open the school contacts already on their phone and ask the secretary. The answer: the school has no schedule change.

## The principle of verification through another channel

The most valuable rule is simple: a request is always verified through a channel you choose yourself, never through the channel that came with the message. If a message asks you to open a link to verify your identity, it is telling you to open the door for the thief.', '- To read the full address of an email and to tell the display name apart from the real domain.
- To check a link without clicking it, by looking at the real address of the page.
- To verify every request through a channel you choose yourself, not through the message.'),
  ('463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'mk', 'Проверка на доменот и на линкот', '## Скриените полиња на адресата

Еден имејл носи повеќе од една видлива адреса: името на испратениот, адресата за одговор, линковите во пораката и потписот. Напаѓачите ги одржуваат сите, затоа што луѓето гледаат само тоа што се видливо. Прикажаното име може да гласи „Оддел за човечки ресурси“, додека вистинската адреса е „hr@hr-portal-login.net“. Тоа не е техничка грешка, тоа е намерно.

## Како да се провери доменот на испратениот

Почнете со читање на адресата одлево надесно, делот по „@“ до првата коса црта. Тоа е вистинскиот домен. Потоа прашајте три работи: дали се совпаѓа со доменот што го очекувате за таа институција? Дали започнува со https? Дали адресата за одговор е иста како испратениот? Ако нешто не се совпаѓа, имејлот се пријавува, не се одговара.

## Како да се провери линк

Ниту еден линк не се отвора само затоа што неговиот текст изгледа безбеден. Изберете го линкот без кликнување и ставете ја адресата во лентата за адреси. Се појавува целата адреса. Ако започнува со http наместо https, или содржи домен што не личи на ништо од пораката, тогаш не се отвора.

## Практичен пример

Наставник добива имејл со наслов „Промена на распоредот“, од „sekretaria@shkola-shqiponie.info“, со линк „Преземи го новиот распоред“. Зборот „shqiponie“ е само текст во името на доменот, а не самиот домен. Наставникот не кликнува, туку ги отвора контактите на училиштето што ги има веќе на својот телефон и го прашува секретарот. Одговорот: во училиштето нема промена на распоредот.

## Принципот на проверка преку друг канал

Највредното правило е едноставно: барањето секогаш се проверува преку канал што го избирате сами, никогаш преку каналот што дошол со пораката. Ако пораката бара да отворите линк за да ја проверите идентитетот, таа ви вели да ја отворите вратата на крадецот.', '- Да го прочитаат целиот адрес на имејлот и да го разликуваат прикажаното име од вистинскиот домен.
- Да проверат линк без да го кликнат, со гледање на вистинската адреса на страницата.
- Да го проверат секое барање преку канал што го избираат сами, а не преку пораката.'),
  ('fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'sq', 'Telefoni dhe mesazhet: vishing dhe smishing', '## Mesazhi ka dalë nga email-i

Shumica e phishing-it nuk fillon me email, por me telefon ose mesazh tekstual. Kur dikush ju thërret dhe flet me zë të ëmbël, reagimi është më i shpejtë dhe më i besueshëm se kur lexoni një email. Telefoni jep tingull të autoritetit dhe lejon kundërpytje në kohë reale. Mesazhi i shkurtër duket i pakujdesur, prandaj pak njerëz e kontrollojnë.

## Vishing: phishing-i në telefon

Skripti tipik fillon me identifikimin e institucionit: përpunues i bankës, ndihmës teknik i kompanisë, policë. Pastaj vjen problemi që kërkon ndërhyrje menjëherë: llogaria u bllokua, karta u aktivizua, pajisja është e infektuar. Në fund, kërkesa për të dhëna: numrin e kartës, PIN-in, kodin që vjen me SMS, ose transferim para për “licencën”. Tri elemente e shoqërojnë: autoritet, urgjencë, sekret.

## Smishing: phishing-i në mesazh

Mesazhi i shkurtër ka format të ndryshëm, por të njëjtin qëllim. Në shkollë: “Prind i nxënësit, fëmija juaj ka mbetur në klasë, konfirmoni këtu”. Në bankë: “Karta u bllokua, verifikoni brenda 2 orëve”. Shenjat janë të njëjtat: afat i shkurtër, lidhje që fshih pasqyren, kërkesë për të dhëna dhe ton urgjent. Mesazhet shkruhen me emrin tuaj, sepse adresa juaj është informacioni që krijon besim.

## Shembull praktik

Një prind merr mesazh në WhatsApp nga numri i shkollës: “Sot nuk mbahet mësimi, konfirmoni këtu”, me lidhje që kërkon numrin e kartës dhe një kod bankor. Prindi nuk e njeh formën e mesazhit të vërtetë dhe nuk ka kontakt tjetër. Rregulli: hapni numrin e shkollës nga telefoni juaj dhe thirrni.

## Si mbrohemi në telefon dhe mesazh

Kur vjen një kërkesë për të dhëna, nuk ndërtohet punë brenda mesazhit. Nuk thuhet asgjë për numrin e kartës, PIN-in ose kodin. Thirrni numrin që e keni ju ose kontrolloni në aplikacionin zyrtar. Edhe nëse thirrja vjen nga numri që i njihni, numri mund të jetë i maskuar ose i falsuar. Nëse kërkohen para të menjëhershme, ndalet dhe verifikohet.', '- Të dallojë skriptin tipik të vishing-ut: autoritet, urgjencë dhe kërkesë për të dhëna.
- Të njohë format tipike të smishing-ut në SMS dhe në mesazhe të menjëhershme.
- Të zbatoni rregullin që asnjë kërkesë për para ose kod nuk plotësohet brenda mesazhit.'),
  ('fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'en', 'Phone and messages: vishing and smishing', '## The message has left the email

Most phishing starts with a phone call or a text message. When someone calls you in a friendly voice, you react faster and more trusting than when you read an email. The phone adds a tone of authority and allows real-time questions. A short mobile message looks careless, so few people check it.

## Vishing: phishing over the phone

The typical script names the institution: a bank processor, a company support technician. Then comes a problem demanding immediate action: the account was blocked, the card deactivated, the device infected. At the end comes a request for data: the card number, the PIN, the code sent by SMS, or a money transfer for a “licence”. Three elements accompany it: authority, urgency, secrecy.

## Smishing: phishing in messages

A short message has another format but the same purpose. At school: “Parent of a student, your child stayed after class, confirm here”. At the bank: “Your card was blocked, verify within 2 hours”. The signs repeat: a short deadline, a link that hides the mirror, a request for data and an urgent tone. Messages carry your name, because that detail creates trust.

## A practical example

A parent receives a WhatsApp message from the school number: “No class today, confirm here”, with a link asking for the card number and a banking code. The parent knows neither the real format of school messages nor another contact. The rule is simple: call the school number from your own phone.

## How we protect ourselves on the phone and in messages

When a request for data arrives, no business is done inside the message. Nothing is said about the card number, the PIN or the code. Call the number you have yourself or check the official app. Even a number you know may be masked or spoofed. If money is demanded immediately, you stop and verify, always.', '- To spot the typical vishing script: authority, urgency and a request for data.
- To recognise typical smishing patterns in SMS and in instant messages.
- To apply the rule that no request for money or codes is fulfilled inside the message.'),
  ('fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'mk', 'Телефон и пораки: вишинг и смишинг', '## Пораката го напуштила имејлот

Повеќето фишинг не започнува со имејл, туку со телефонски повик или кратка порака. Кога некој ви се јавува и зборува со пријатен глас, вашата реакција е побрза и поверлива отколку кога читате имејл. Телефонот додава тон на авторитет и овозможува прашања во реално време. Кратката мобилна порака изгледа невнимателна, па малку луѓе ја проверуваат.

## Вишинг: фишинг преку телефон

Типичниот сценарио започнува со наведување на институцијата: обработувач во банка, техничка поддршка во компанијата, полиција. Потоа следува проблемот што бара итна интервенција: сметката е блокирана, картата е деактивирана, уредот е заразен. На крајот доаѓа барањето за податоци: бројот на картата, ПИН-кодот, кодот што доаѓа по SMS или пренос пари за „лиценца“. Три елементи го придружуваат: авторитет, итност, тајност.

## Смишинг: фишинг во пораки

Кратката порака има поинаков формат, но иста цел. Во училиште: „Родител на ученикот, вашето дете заостанува, потврдете тука“. Во банка: „Картата е блокирана, проверете во рок од 2 часа“. Знаците се исти: краток рок, линк што го прикрива огледалото, барање за податоци и итна интонација. Пораките се пишуваат со вашето име, бидејќи вашата адреса е деталот што создава доверба.

## Практичен пример

Родител добива порака на WhatsApp од бројот на училиштето: „Денес нема час, потврдете тука“, со линк што го бара бројот на картата и банкарски код. Родителот не ја знае вистинската форма на пораките од училиштето и нема друг контакт. Едноставното правило: отворете го бројот на училиштето од вашиот телефон и се јавете.

## Како се заштитуваме преку телефон и во пораки

Кога пристига барање за податоци, не се врши никаква работа внатре во пораката. Не се кажува ништо за бројот на картата, ПИН-кодот или кодот. Јавтете на бројот што го имате сами или проверете во официјалната апликација. Дури и ако повикот доаѓа од број што го знаете, бројот може да е прикриен или имитиран. Ако се бараат пари веднаш, се застанува и секогаш се проверува.', '- Да го препознаваат типичниот сценарио на вишингот: авторитет, итност и барање за податоци.
- Да ги препознаваат типичните форми на смишингот во SMS и во инстант пораки.
- Да го применат правилото дека ниту едно барање за пари или кодови не се исполнува во пораката.'),
  ('ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'sq', 'Urgjenca artificiale dhe frika e mbylljes', '## Urgjenca artificiale

Mesazhi mashtrues nuk pret përgjigje; ai pret veprim. Teknika e urgjencës funksionon sepse truri njerëzor e lidh kohën e pakët me rrezik: “brenda dy orëve”, “sot para orës 16:00”, “vetëm sot”, “ka mbetur vetëm një vend”. Fjalët e kështu janë një shkurtim për autoritetin, i dërguar drejtpërdrejt në ekranin tuaj. Kur mesazhi kërkon veprim të menjëhershëm, reagimi natyror është të veprosh para se të mendosh, dhe pikërisht këtë presin mashtruesit.

## Frika e humbjes së llogarisë

Frika është levë më e fortë se urgjenca: “llogaria juaj u bllokua”, “kartela do të skadojë”, “aktivizoni pakon”. Bankat dhe shërbimet online e përdorin këtë ton alarmi edhe në mesazhe të vërteta, prandaj shumica e njerëzve nuk e dinë ku ndahen të vërteta nga mashtrimi. Kur mesazhi përmend pasoja të rënda, si gjoba, humbje e të drejtave ose bllokim i pagave, heshtja fillon të duket më e rrezikshme se sa klikon, dhe heshtja është pikërisht ajo që i jep kohë mashtruesit.

## Shembull praktik

Një punonjës i logarisë së pensionit merr mesazh: “Llogaria juaj familjare do të mbyllet nesër nëse nuk verifikoni të dhënat brenda 24 orëve. Hapni lidhjen...”. Mesazhi përmban logon e institucionit, emrin e saktë të punonjësit dhe numrin e saktë të telefonit. Fjala “pension” e bën mesazhin të duket besnik, ndërsa “24 orë” e bën të duket i pakapërcyeshëm. Rezultati: punonjësi hap lidhjen në telefon, fut emrin dhe fjalëkalimin, dhe në fund fut edhe kodin që i kërkohet si “konfirmim”. Nuk ka asnjë hap që i duket i dyshimtë.

## Rregulli i ri

Kur një mesazh kërkon veprim të menjëhershëm, nuk veprohet menjëherë. Hapet kanali tjetër: për punonjësit, telefonata e drejtpërdrejt te menaxheri ose te ndihma; për klientë, numri që e keni ju vetë, i printuar në kartë; për prindërit, kontakti personal i fëmijës. Rregulli nuk është “të mos klikoj kurrë”, por “të mos klikoj para se të verifikoj”. Kur verifikimi bëhet nga një burim që nuk e prek mesazhin, urgjenca e mashtruesit humb fuqinë.', '- Të shpjegoj se si urgjenca artificiale merr vendin te vendimmarrja nën presion.
- Të identifikoj mesazhet që përdorin frikën e mbylljes së llogarisë ose të kartës.
- Të zatoj një rregull të thjeshtë për verifikimin e çdo kërkese me afat kohor.'),
  ('ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'en', 'Artificial urgency and the fear of closure', '## Artificial urgency

A deceptive message does not wait for an answer; it waits for an action. Urgency works because the human brain links very short time with danger: ‘within two hours’, ‘today before 16:00’, ‘only today’, ‘one place left’. Such phrases are a shortcut for authority, delivered straight to your screen. When a message demands immediate action, the natural reaction is to act before you think, and that is exactly what a deceiver is counting on.

## The fear of losing the account

Fear is a stronger lever than urgency: ‘your account has been blocked’, ‘your card will expire’, ‘activate it now’. Banks and online services use this alarm tone even in genuine messages, so most people cannot tell where the truth ends and the deception begins. When the message names heavy consequences, such as fines, loss of entitlements or blocked salaries, hesitation starts to feel more dangerous than clicking, and hesitation is precisely the time the attacker needs.

## A practical example

A payroll clerk receives a message: ‘Your pension account will be closed tomorrow unless you confirm your details within 24 hours. Open the link...’. The message carries the institution’s logo, the exact company name and the correct phone number. The word ‘pension’ makes it feel authentic and ‘24 hours’ makes it feel irreversible. The clerk opens the link on a phone, types the name and the password and, at the end, the code that was requested as ‘confirmation’. Not a single step looks suspicious.

## The new rule

When a message demands immediate action, you do not act immediately. You open another channel: for employees, a direct call to the manager or to the help desk; for customers, the number you already have, printed on the card; for parents, the personal contact of the child. The rule is not ‘never click’, it is ‘never click before you verify’. Once the request is confirmed through a source that does not come from the message, the urgency loses its power.', '- To explain how artificial urgency takes over decision-making under pressure.
- To identify messages that use the fear of an account or card being closed.
- To apply a simple rule for verifying any request that carries a short deadline.'),
  ('ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'mk', 'Вештата итна стресност и стравот од затворање', '## Вештата итна стресност

Масообразната порака не чека одговор; таа чека дејствие. Техниката на итност работи затоа што човечкиот мозок го поврзува краткото време со опасност: „во рок од два часа“, „денес до 16:00“, „само денес“, „останува само едно место“. Таквите фрази се кратка формула за авторитет, испратена право на вашиот екран. Кога пораката бара итно дејствие, природната реакција е да дејствувате пред да размислувате, а токму тоа го очекуваат измамниците.

## Стравот од губење на сметката

Стравот е посилно средство од итноста: „вашата сметка е блокирана“, „вашата карта истекува“, „активирајте ја сега“. Банките и онлајн сервисите го користат овој тон на тревога и во вистински пораки, па повеќето луѓе не можат да ја утврдат границата меѓу вистина и измама. Кога пораката ги споменува тешки последици, како пари, губење на права или блокирани плати, колебањето почнува да изгледа опаснее од кликнувањето, а колебањето е токму времето што го бара нападувачот.

## Практичен пример

Службеник во сметководството добива порака: „Вашата пензионска сметка ќе биде затворена утре ако не ги потврдите податоците во рок од 24 часа. Отворете ја врската...“. Пораката го содржи логото на институцијата, точниот назив на компанијата и точниот телефонски број. Зборот „пензија“ го прави пораката да изгледа верувачка, а „24 часа“ да изгледа неповратна. Службеникот ја отвора врската на телефонот, го внесува корисничкото име и лозинката, а на крајот и кодот кој побарале како „потврда“. Ниту еден чекор не изгледа сомнежен.

## Новото правило

Кога пораката бара итно дејствие, не дејствувате веднаш. Отворате друг канал: за вработените, директен повик до раководителот или до службата за поддршка; за клиентите, бројот што го имате, испечатен на картата; за родителите, личниот контакт на детето. Правилото не е „никогаш не кликајте“, туку „не кликајте пред да проверите“. Кога барањето се потврдува преку извор што не доаѓа од пораката, итноста ја губи силата.', '- Да го објасни како вештата итна стресност го презема одлучувањето под притисок.
- Да ги идентификува пораките што го користат стравот од затворање на сметка или карта.
- Да го примени едноставно правило за проверка на секој барање со краток рок.'),
  ('2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'sq', 'Zëri i autoritetit dhe premtimi i pagës', '## Zëri i autoritetit

Njerëzit janë mësuar të dëgjojnë autoritetin: shefi, banka, policia, inspektori i punës. Mashtruesi e merr këtë ton me pak fjalë: “Jam nga departamenti i burimeve njerëzore”, “Soni nga filiali”, “Sipas udhëzimit të drejtës”. Kur fjalët e tyre përdoren për të urdhëruar, reagimi normal është bindja; askush nuk mendon të kërkojë dokumente. Rëndësia nuk është nëse mesazhi ka të vërtetë, por nëse i drejtohet pikërisht asaj që bindni. Një mesazh që fillon me “sipas udhëzimit” ka një hije të autoritetit që e mbulon gjithçka tjetër.

## Premtimi i papritur

Paga e lartë, dhurata, zbritje, rimbursim ose kredi pa kontroll janë të njëjtë familjeje. Kur përfitimi i ofruar tejkalon atë që pritej, njeriu kërkon arsye për t''i besuar, dhe arsyeja që gjen është shpresë: “më thonë për një pozicion, duhet të plotësoj vetëm një formular”, “më duhen vetëm dy kuti dhuratësh për nxënësit”, “nuk ka kosto për mua, vetëm kliko”. Shpresë zvogëlon skepticizmin më shumë se sa frika e shton. Sa më e tepër të premtojnë, aq më e lehtë është të duket normale për t''u besuar.

## Shembull praktik

Një mësues merr mesazh nga “drejtoria”: “Jam në një takim dhe nuk mund të flas. Po bëj një pagesë të madhe për ekipin; më dërgo numrin e kartës që ta transferoj menjëherë”. Mesazhi përsërit emrin e shkollës dhe përdor fjalën “shok”, por nuk lë asnjë mundësi për verifikim. Mësuesi dërgon numrin e kartës dhe pastaj edhe kodin e marrë me SMS, duke menduar se po konfirmon një transfer të sigurt. Dy ditë më vonë në llogarinë e tij shfaqen lëvizje që nuk i i njeh, ndërsa dikush i kërkon me mesazh të mos i thotë kërkushit për çështjen.

## Verifikimi që i shpërthen mashtrimit

Edhe kur toni është bindës, zgjidhja nuk është të besosh, por të verifikosh. Rregulli i thjeshtë: nëse kërkesa vjen me “të merret menjëherë”, ajo duhet të kalojë nga një kanal që e zgjidh vetë, që është telefoni i botuar, sistemi i brendshëm i punës ose kontakti personal. Asnjë autoritet i vërtetë nuk kërkon që t''i japësh kodin e verifikimit ose numrin e kartës; zëri i tij i vërtetë pranon një kanal tjetër pa asnjë problem.', '- Të dalloj se si mashtruesit zbulojnë rolin e autoritetit, si shefi, banka ose inspektori.
- Të shpjegoj pse premtimet e tepërt të papritura zvogëlojnë skepticizmin tonë.
- Të përdor një procedurë verifikimi kur kërkesa vjen nga një person që duket se ka pushtet.'),
  ('2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'en', 'The voice of authority and the promise of money', '## The voice of authority

People listen to authority: the manager, the bank, the police, the labour inspector. The deceiver borrows that tone in few words: “I am from the human resources department”, “This is Anna from the branch”, “According to the director’s instruction”. When such words give an order, the normal reaction is obedience; nobody thinks of asking for documents. What matters is not whether the message is true, but whether it addresses precisely the authority you trust. A message that begins with “according to the instruction” carries a shadow of power that covers everything else.

## The unearned promise

A high salary, a bonus, a discount, a reimbursement or an unchecked credit all belong to the same family. When the offered gain exceeds what was expected, the person looks for a reason to believe, and the reason they find is hope: “I was told about a position, I only need to fill in a form”, “I only need two gift cards for the pupils”, “it costs me nothing, just click”. Hope lowers scepticism more than fear raises it. The more generous the promise, the more normal it seems to believe it.

## A practical example

A teacher receives a message from “the director”: “I am in a meeting and cannot talk. I am making a large payment for the team; send me your card number so I can transfer it right away”. The message repeats the school name and uses the word “friend”, but leaves no room for verification. The teacher sends the card number and then the code received by SMS, believing that a safe transfer is being confirmed. Two days later, movements he does not recognise appear on his account, and someone messages him to tell nobody about it.

## Verification that breaks the trick

Even when the tone is convincing, the answer is not to believe, but to verify. The simple rule: if a request arrives with “do it right now”, it must pass through a channel you choose yourself, that is the published phone number, the internal work system or a personal contact. No genuine authority asks you to hand over a verification code or a card number; a real voice of authority accepts another channel without any problem.', '- To recognise how deceivers borrow the voice of authority, such as a manager, a bank or an inspector.
- To explain why implausibly generous promises lower our scepticism.
- To use a verification procedure when a request comes from someone who seems to hold power.'),
  ('2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'mk', 'Гласот на авторитетот и ветеното за пари', '## Гласот на авторитетот

Луѓето се навичени да го слушаат авторитетот: раководителот, банката, полицијата, инспекторот за работа. Измамникот го зема овој тон со малку зборови: „Јас сум од човечки ресурси“, „Ова е Ана од филијалата“, „Според упатството на директорот“. Кога такви зборови се користат за да се издаде наредба, нормалната реакција е послушност; никој не размислува да побара документи. Важното не е дали пораката е вистина, туку дали та обраќа токму на овластувањето на кое му верувате. Порака што почнува со „според упатството“ носи сенка на власт која го прикрива сè друго.

## Ветеното без заслуга

Висока плата, бонус, попуст, рефундирање или кредит без проверка се од истата фамилија. Кога понужениот Benefit го надминува очекуваното, човекот бара причина за да поверува, а причината што ја наоѓа е надежта: „ми рекоа за едно работно место, треба само да пополнам формулар“, „ми требаат само две карти со подароци за учениците“, „за мене нема трошок, само кликни“. Надежта го намалува скептицизмот повеќе отколку што стравот го зголемува. Колку што е поголемо ветеното, толку по-нормално изгледа дека може да се поверува.

## Практичен пример

Наставник добива порака од „директорот“: „Сам на состанок и не можам да зборувам. Плаќам голема сума за тимот; испратете ми го бројот на вашата карта за веднаш да ја префрлам“. Пораката го повторува името на училиштето и ја користи зборот „пријател“, но не остава простор за проверка. Наставникот го испраќа бројот на картата, а потоа и кодот добиен по SMS, мислејќи дека потврдува безбеден пренос. Два дена подоцна се појавуваат промени што не ги препознава, а некој му пишува да не кажува ништо за тоа.

## Проверката што ја раскинува мамичката

 Дури и кога тонот е убедлив, одговорот не е да се верува, туку да се провери. Едноставното правило е ова: ако барањето доаѓа со „направи го сега“, мора да помине низ канал што го избираш ти, односно објавениот телефонски број, внатрешната работна система или личен контакт. Ниту еден вистински авторитет не бара да му ја предадеш кодот за потврда или бројот на картата; вистинскиот глас на авторитетот прифаќа друг канал без никаков проблем.', '- Да препознаам како измамниците го позајмуваат гласот на авторитетот, како раководител, банка или инспектор.
- Да објаснам зошто неверојатно щедрите ветувања ја намалуваат нашиот скептицизам.
- Да применам постапка за проверка кога барањето доаѓа од лице што изгледа дека има власт.'),
  ('b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'sq', 'Përrallë si justifikim dhe phishing me QR', '## Përrallë si justifikim

Çdo kërkesë që vjen nga jashtë kërkon një shpjegim, dhe mashtruesi e jep gjithnjë. Përrallë është versioni i butë i kërkesës: “e shoqja ime më kërkoi t''ju japë numrin e kartës së saj”, “jam në trajnim dhe nuk kam portofel”, “më duhen dy kuti dhuratësh për nxënësit, ta pagova vetë”. Përrallë funksionon sepse nuk kërkon justifikim, e mbulon atë. Njeriu nuk kontrollon nëse historia është e vërtetë, sepse nëse ka besuar njeriun, beson edhe historinë e tij.

## Emocionet si karburant

Çdo mesazh mashtrues synon një emoci: tmerri për llogarinë, lakmitë për pagën, kureshtja për dokumente të sekretit, dëshira për të ndihmuar një kolegë në telashe, turpi për të dështuar para nxënësve. Emocioni i fortë çon drejt te veprimi pa analizë. Prandaj një mesazh i shkruar mirë, me gabime të vërteta dhe me përgjegjësi të përshtatshme, është më i rrezikshëm se një me shkronja të mëdha dhe gabime.

## Phishing me QR

Kodi QR është versioni i ri i lidhjes së maskuar. Në një email ose afësh një mesazhi nuk ka adresë web që mund të kontrollohet me sy, ka vetëm një katror me pika. Kur punonjësi e skanon me kamerën e telefonit, browser-i hapet i vetëm, adresa shfaqet pas hapjes dhe fusha e fjalëkalimit plotësohet automatikisht mbi ekranin e vogël, ku teksti lexohet ngadalë. Shumë kontrolle të tipit “mos klikoni lidhje të panjohura” nuk e kapin dot këtë rast.

## Verifikimi me një klik

Telefoni ka ndryshuar phishing-in: shpesh nuk kërkohet fjalëkalimi, por vetëm një “Po” te njoftimi i verifikimit. Njeriu, i mërzitur nga njoftimet e pashkakuara, mëson t''i kalojë shpejt, dhe mesazhi i rremë e imitoz këtë sjellje. Nëse ai ka hyrë më parë në faqen e rremë, fjegjja është plotësuar vetë dhe “Po” e konfirmon futjen. Një klik i vetëm, i pranuar si diçka e vogël, i jep mashtruesit hyrje të plotë.

## Çfarë të bëni

Një kod QR i panjohur nuk skanohet me kamerën e punës, por pyetet më parë se ku është vendosur dhe kush e ka shtruar. Njoftimi i verifikimit nuk pranohet kurrë pa kontroll: kërkesa kontrollohet gjithmonë jashtë ekranit që e ka dërguar.', '- Të kuptosh si një përrallë e besueshme mund të justifikojë një kërkesë të çuditshme.
- Të njohës phishing-in me QR dhe arsyen pse ai shmang kontrollin e zakonshëm të lidhjeve.
- Të shpjegoj rrezikun e verifikimit me një klik në telefon dhe si ta shmangni atë.'),
  ('b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'en', 'Pretexting and QR phishing', '## A story as an excuse

Every request from outside needs an explanation, and the deceiver always supplies one. The story is the gentle version of the request: “my colleague asked me to send you her card number”, “I am at a training session and I have no wallet with me”, “I need two gift cards for the pupils, I have already paid”. The story works because it does not ask for justification, it covers it. People do not check whether the story is true, because if they trusted the person, they trust the person’s story too.

## Emotions as fuel

Every deceptive message targets one emotion: fear for the account, greed for the money, curiosity about confidential documents, the wish to help a colleague in trouble, the shame of disappointing the pupils. A strong emotion leads to action without analysis. That is why a well-written message, with realistic mistakes and a fitting tone of responsibility, is more dangerous than one with big letters and obvious errors.

## QR phishing

The QR code is the new version of a hidden link. In an email or in a poster next to a message there is no web address that the eye can check, only a square of dots. When the employee scans it with the phone camera, the browser opens by itself, the address appears after the fact and the password field is filled in automatically on the small screen, where the text is read slowly. Many rules of the type “do not click unknown links” simply do not cover this case.

## One-click verification

The phone has changed phishing: often no password is requested, only a “Yes” on a verification notification. Tired of unwanted notifications, the person learns to dismiss them quickly, and the fake message imitates that habit. If the person has already entered the fake page, the fields are filled in by themselves and the “Yes” confirms the login. A single click, accepted as something small, gives the deceiver full access.

## What to do

An unknown QR code is not scanned with the work camera; first ask where it was placed and who put it there. A verification notification is never accepted without a check: the request is always confirmed outside the screen that sent it.', '- To understand how a believable story can justify an unusual request.
- To recognise QR phishing and why it bypasses the usual link inspection.
- To explain the risk of one-click verification on a phone and how to avoid it.'),
  ('b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'mk', 'Претпоставки и фишинг со QR код', '## Приказна како оправдание

Секој барање што доаѓа од надвор бара објаснение, а измамникот секогаш го дава. Приказна е мека верзија на барањето: „колегата ме побара да ѝ го испратам бројот на нејзината карта“, „ сум на обука и немам паричник“, „ми требаат две карти со подароци за учениците, веќе ги платив“. Приказна работи затоа што не бара оправдание, туку го прикрива. Луѓето не проверуваат дали приказна е вистина, бидејќи ако му веруваат на човекот, му веруваат и на неговата приказна.

## Емоциите како гориво

Секоја масообразна порака таргетира една емоција: стравот за сметката, алчноста за парите, љубопитството за доверливи документи, желбата да се помогне на колега во неголи, срамот пред учениците. Јаката емоција води кон дејствие без анализа. Затоа добро напишаната порака, со реални грешки и со соодветен тон на одговорност, е опасна одошто порака со големи букви и очигледни грешки.

## Фишинг со QR код

QR кодот е новата верзија на скриената врска. Во имејл или на плакат до порака нема веб-адреса што окото може да ја провери, има само квадрат со точки. Кога работникот го сканира со камерата на телефонот, прелистувачот се отвора сам, адресата се појавува по фактот а полицата за лозинка се пополнува автоматски на малиот екран, каде текстот се чита бавно. Многу правила од типот „не кликајте на непознати линкови“ воопшто не го опфаќаат овој случај.

## Потврда со еден клик

Телефонот го промени фишингот: често не се бара лозинка, а само едно „Да“ во известувањето за потврда. Заморен од непропишаните известувања, човекот научува брзо да ги отфрла, а лажната порака го имитира тоа однесување. Ако веќе бил влегол на лажната страница, полињата се пополнети сами, а „Да“ ја потврдува најавата. Еден клик, прифатен како нешто мало, му дава целосен пристап на измамникот.

## Што да направите

Непознат QR код не се сканира со работната камера; прво прашајте каде е поставен и кој го ставил. Известувањето за потврда никогаш не се прифаќа без проверка: барањето секогаш се потврдува надвор од екранот што го испратил.', '- Да разберам како верувателна приказна може да оправда необично барање.
- Да го препознаам фишингот со QR код и зошто го заобиколува вообичаената проверка на врските.
- Да ја објаснам опасноста од потврдата со еден клик на телефон и како да се избегне.'),
  ('c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'sq', 'Verifikimi i kërkesave në kanale të ndryshme', '## Parimi: një kanal, një kërkesë, dy burime

Askush nuk mund të zbulojë një mashtrim vetëm duke parë emailin. Mesazhi mashtrues është ndërtuar për të duker i besueshëm: emri i një kolegu, logo e kompanisë, ton i urgjent. Prandaj rregulli më i thjeshtë është ky: **çdo kërkesë e rëndësishme verifikohet në një kanal tjetër, jo në atë ku vjen mesazhi**.

Nëse dikush të dërgon email nga adresa `platë-punës@...`, ti nuk e verifikon duke iu përgjigjur në të njëjtën adresë. Kërkon numrin e tij te **lista e kontakteve të njohura** për punën, ose hap faqen zyrtare të organizatës dhe e kontrollon kërkesën atje.

## Si funksionon verifikimi në organizatë

Çdo organizatë që e merr seriozisht sigurinë ka një procedurë të shkruar për kërkesat sensitive. Nëse nuk e ke, kërkojen nga menaxheri i sigurisë ose nga ekipi i IT. Zakonisht procedura përmban këto hapa:

- **Kontrollo domenin.** Shkruaj adresën e plotë në shiritin e adresës dhe lexo domenin nga e djathta majtas. `paga-emproni.com` është domen i huaj; `paga-emproni.com.al` është domeni real. Mos u bashkëzë me shkronjën e parë.
- **Përdor numrin e njohur.** Numri i drejtpërdrejtë i kolegës ose i ekipit që kërkon ndihmë, që e ke ruajtur në telefon ose në kartelë, kurrë numri që shkruhet brenda mesazhit.
- **Kërko konfirmim verbal.** Një kërkesë për para, fjalëkalim, kod verifikimi ose të dhëna personale nuk ec vetëm me tekst.
- **Dokumento vendimin.** Shëno datën, kush e kërkoi dhe si e ke verifikuar kërkesën.

## Shembull praktik

Mësuesja të dërgon mesazh: "Për të ruajtur notat, më dërgo listën e nxënësve me emrat dhe datat e lindjes." Nuk kërkohet fjalëkalim, prandaj duket e padëmshme. Megjithatë ti e kontrollon kërkesën në sistemin e shkollës, ku shfaqet versioni zyrtar. Rezultati: kërkesa ishte e vërtetë, por çdo punonjës ndjek të njëjtën procedurë — dhe nëse nuk dëshiron, thjesht nuk e plotëson pa e verifikuar.

### Përmbledhje

- Verifikimi bëhet **në një kanal tjetër**, jo në mesazhin që e ka sjellë kërkesën.
- Kontrollo domenin **nga e djathta majtas**.
- Përdor numrin e njohur dhe kërko konfirmim verbal.
- Nëse procedura nuk ekziston, kërkojen — mbrojtja nuk është detyrë vetëm e ekipit të IT-së.
', '- Të verifikosh një kërkesë me telefon ose faqe zyrtare, jo me mesazhin që ta ka sjellë
- Të kontrollosh domenin e një adrese email-i duke e lexuar nga e djathta majtas
- Të njohesh procedurën e organizatës për kërkesat sensitive dhe ta zbatosh atë'),
  ('c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'en', 'Verifying requests across different channels', '## The principle: one channel, one request, two sources

Nobody can spot a deception just by reading an email. A deceptive message is built to look trustworthy: a colleague''s name, the company logo, an urgent tone. So the simplest rule is this: **every important request is verified through a different channel, not the one it arrived on.**

If someone sends you an email from `payroll-update@...`, you do not verify it by replying to the same address. You look up the person''s number from the **known contact list** for work, or check the organisation''s official page.

## How verification works inside an organisation

Any organisation that takes security seriously has a written procedure for sensitive requests. If you do not have one, ask the security lead or the IT team. The procedure usually includes these steps:

- **Check the domain.** Type the full address in the address bar and read the domain from right to left. `payroll-update.com` belongs to somebody else; `payroll-update.com.al` is the real one. Do not confuse the first letter.
- **Use the known number.** The direct number of the colleague or of the team asking for help, saved in your phone or on a card, never the number written inside the message.
- **Ask for verbal confirmation.** A request for money, a password, a verification code or personal data never travels by text alone.
- **Document the decision.** Note the date, who asked and how you confirmed it.

## A practical example

A teacher sends you a message: "To keep the grades, send me the list of students with their names and dates of birth." No password is requested, so it looks harmless. Even so, you check the request in the school system, where the official version appears. The result: it was genuine, but every employee follows the same procedure — and if they do not want to, they simply do not fill it in without verifying.

### Summary

- Verification happens **through another channel**, not through the message that carried the request.
- Read the domain **from right to left**.
- Use the known number and ask for verbal confirmation.
- If no procedure exists, ask for one — protecting the organisation is not the IT team''s job alone.
', '- Verify a request by phone or official page, not through the message that carried it
- Check the domain of an email address by reading it from right to left
- Know the organisation''s procedure for sensitive requests and apply it'),
  ('c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'mk', 'Проверка на барањата преку различни канали', '## Принципот: еден канал, едно барање, два извори

Никој не може да открие измамничество само гледајќи го е-мејлот. Измамничката порака е направена да изгледа доверлива: име на колега, лого на компанијата, тон на итност. Затоа најпростото правило е ова: **секоја важна барање се проверува преку друг канал, не преку каналот од каде што доаѓа пораката.**

Ако некој ти праќа порака од адреса `плате-вработени@...`, ти не ја проверуваш со одговор на истата адреса. Го бараш неговиот број во **листата на познати контакти** за работа или го отвораш официјалната страница на организацијата и та проверуваш барањето таму.

## Како функционира проверката во организацијата

Секоја организација што го зема сериозно безбедноста има пишана постапка за чувствителните барања. Ако ја немаш, побарај ја од раководителот за безбедност или од тимот за ИТ. Постапката обично ги вклучува следниве чекори:

- **Провери го доменот.** Напиши ја целата адреса во лентата за адреси и прочитај го доменот оддесно налево. `paga-emproni.com` е стран домен; `paga-emproni.com.al` е вистинскиот. Не мешај ја првата буква.
- **Користи го бројот што го знаш.** Директниот број на колегата или на тимот што бара помош, зачуван во телефонот или на картичка, а никогаш бројот запишан во пораката.
- **Барај потврда усно.** Барање за пари, лозинка, код за потврда или лични податоци никогаш не оди само преку текст.
- **Запиши ја одлуката.** Означи го датумот, кој го побарал и како си ја потврдил барањето.

## Пример од практиката

Наставницата ти пишува: „За да ги зачуваш оценките, испрати ми список со учениците, со нивните имиња и датуми на раѓање.“ Не се бара лозинка, па изгледа безобидно. Сепак, ја проверуваш барањето во училишниот систем, каде што се појавува официјалната верзија. Резултатот: барањето навистина било вистино, но секој вработен ја следи истата постапка — ако не сака, едноставно не ја пополнува без проверка.

### Заклучок

- Проверката се врши **преку друг канал**, не преку пораката што го донело барањето.
- Прочитај го доменот **оддесно налево**.
- Користи го бројот што го знаш и барај усна потврда.
- Ако постапката не постои, побарај ја — заштитата не е задача само на тимот за ИТ.
', '- Да проверите барање по телефон или преку официјалната страница, а не преку пораката што го донело
- Да го проверите доменот на една е-мејл адреса со читање оддесно налево
- Да ја знаете постапката на организацијата за чувствителни барања и да ја примените'),
  ('bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'sq', 'Çfarë të bësh me një mesazh të dyshimtë', '## Instinkti i parë është i gabuar

Kur një mesazh duket i dyshimtë, instinkti i parë është ta bësh të zhduket: ta fshish emailin, ta injorosh ose të përgjigjësh "po" që të pushojë. pikërisht këtë e prisin mashtruesit. Prandaj rregulli duhet të jetë i shkurtër dhe i kuptueshëm edhe nën presion.

## Tri rregulla për mesazhin e dyshimtë

1. **Mos e kliko.** Mos hap lidhjen, mos hap skedarin e bashkëngjitur, mos skano kod QR. Edhe nëse e kontrollon adresën me mouse, vendi më i sigurt është të mos hapësh asgjë.
2. **Mos përgjigj.** Përgjigjja tregon se adresa është aktive dhe se dikush po e lexon. Edhe "faleminderit, do ta shoh" mjafton për të provuar tjetër herë.
3. **Mos e fshij para se ta raportosh.** Mesazhi është provë. Nëse e fshij fillimisht, ekipi i sigurisë humbet të dhënat e nevojshme për ta bllokuar dërgesën për të gjithë.

## Si raportohet

Shumica e organizatave e shtojnë emailit një buton **Raporto phishing**. Me një klik mesazhi dhe të dhënat teknike dërgohen te ekipi i sigurisë, largohet nga posta jote dhe dërgesi bllokohet për të tjerët. Nëse posta nuk e ka, përcelle mesazhin te adresa e caktuar për sigurinë ose dorëzoje me një kanal tjetër të rënë dakord. Mos e përcjell mesazhin kolegëve: çdo marrës shtesë është edhe një person që mund të klikojë.

## Nëse ke klikuar tashmë

Mos u mërzit dhe mos hesht. Ndërpre lidhjen e pajisjes me rrjetin: fik Wi-Fi ose hiq kablon. Pastaj, nga **një pajisje tjetër**, ndërro fjalëkalimin e llogarisë së prekuar, dil nga të gjitha sesionet e hapura dhe kontakto ekipin e sigurisë. Shëno kohën e klikimit, sepse ekipi ka nevojë për të. Mos e fshij historinë e shfletuesit dhe mos e rivendos pajisjen, sepse kështu shkatërrohen gjurmët që ndihmojnë hetimin.

## Shembull praktik

Një punonjës merr email me bashkëngjitjen `Fatura_2026_11.pdf.exe`. Ai nuk e hap; e raporton. Ekipi i sigurisë konfirmon se i njëjti mesazh i kishte ardhur tashmë dyzet kolegëve, ndërsa dërgesi bllokohet të njëjtën mëngjes. Një minutë vëmendjeje mbrojti dyzet veta nga hapja e të njëjtit skedar.

### Përmbledhje

- Mos kliko, mos përgjigj, raporto në vend që të fshishësh.
- Butoni i raportimit dërzon të dhënat teknike që bëjnë bllokimin të mundshëm.
- Pas klikimit: ndërpre rrjetin, ndërro fjalëkalimin nga një pajisje tjetër, njofto ekipin.
', '- Të zbatosh tri rregullet bazë: mos kliko, mos përgjigj, raporto
- Të raportosh mesazhin me butonin e dedikuar ose me kanalin e rënë dakord
- Të veprosh saktë kur ke klikuar tashmë: ndërprerje rrjeti, ndërrim fjalëkalimi, njoftim i ekipit'),
  ('bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'en', 'What to do with a suspicious message', '## The first instinct is wrong

When a message looks suspicious, the first instinct is to make it disappear: delete it, ignore it, or reply "yes" so it stops. That is what deceivers count on. The rule has to be short enough to follow under pressure.

## Three rules for a suspicious message

1. **Do not click.** Do not open the link, the attachment or the QR code. Even if you check the destination by hovering, the safest move is to open nothing.
2. **Do not reply.** A reply confirms the address is live and somebody is reading. Even "thanks, I will check" is enough for the sender to try again.
3. **Do not delete before reporting.** The message is evidence. If you delete it first, the security team loses the details it needs to block the campaign for everyone.

## How to report

Most organisations add a **Report phishing** button to the mail client. One click forwards the message and its data to the security team, removes it from your inbox and blocks the sender for everyone else. If your mail has no such button, forward it to the designated security address. Never forward it to colleagues: every extra recipient is one more person who might click.

## If you already clicked

Do not panic and do not stay quiet. Disconnect the device: turn off Wi-Fi or unplug the cable. Then, from a **different device**, change the password of the affected account, sign out of all sessions, and contact the security team. Note the time of the click, because the team needs it. Do not clear the browser history and do not reset the device, because that destroys the traces used in the investigation.

## A practical example

An employee receives an email with the attachment `Invoice_2026_11.pdf.exe`. They do not open it; they report it. The team confirms the same message had already reached forty colleagues, and the sender is blocked that morning. One minute of attention protected forty people from opening the same file.

### Summary

- Do not click, do not reply, report instead of deleting.
- The report button sends the technical details that make blocking possible.
- After a click: disconnect, change the password from another device, notify the team.
', '- Apply the three basic rules: do not click, do not reply, report
- Report a message with the dedicated button or the agreed channel
- Act correctly after a click: disconnect, change the password, notify the team'),
  ('bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'mk', 'Што да правите со сомнежен порака', '## Првиот инстинкт е погрешен

Кога пораката изгледа сомнежна, првиот инстинкт е да исчезне: да ја избришеме, да ја занемариме или да одговориме „да“ за да престане. Точно на тоа го бројат измамниците. Затоа правилото мора да е кратко доволно да се следи и под притисок.

## Три правила за сомнежна порака

1. **Не кликнувај.** Не отворај линк, прилог или QR-код. Дури и да ја провериш одредиштето со глушењето на курсорот, најбезбедно е да не отвориш ништо.
2. **Не одговарај.** Одговорот потврдува дека адресата е активна и дека некој го чита. Дури и „благодарам, ќе го проверам“ е доволно за испраќачот да проба повторно.
3. **Не бриши пред да пријавиш.** Пораката е доказ. Ако прво ја избришеш, тимот за безбедност ги губи техничките податоци што му се потребни за да ја блокира кампањата за сите.

## Како се пријавува

Повеќето организации го додаваат копчето **„Пријави фишинг“** во клиентот за пошта. Со еден клик пораката и техничките податоци се испраќаат во тимот за безбедност, се отстрануваат од вашата поштова кутија, а испраќачот се блокира за сите останати. Ако вашата пошта нема такво копче, препратете ја пораката на назначената адреса за безбедност. Не ја препраќајте на колегите: секој нов добитник е уште еден човек што може да кликне.

## Ако веќе сте кликнале

Не паникувајте и не молчете. Прекинете ја врската на уредот со мрежата: исклучете го Wi-Fi или извадете го кабелот. Потоа, од **друг уред**, променете ја лозинката на засегнатата сметка, излезете од сите активни сесии и контактирајте го тимот за безбедност. Запишете го времето на кликот, бидејќи тимот го има потреба. Не бришете ја историјата на прелистувачот и не го ресетирајте уредот, бидејќи со тоа ги уништувате трагите што ја водат истрагата.

## Пример од практиката

Еден вработен добива порака со прилогот `Фактура_2026_11.pdf.exe`. Тој не го отвора; го пријавува. Тимот за безбедност потврдува дека истата порака веќе им била испратена на четириесет колеги, а испраќачот е блокиран тој исто утрин. Една минута внимание заштитила четириесет луѓе од отворање на истиот фајл.

### Заклучок

- Не кликнувајте, не одговарајте, пријавувајте наместо да бришете.
- Копчето за пријавување ги испраќа техничките податоци што овозможуваат блокирање.
- По клик: прекинете ја мрежата, променете ја лозинката од друг уред, известете го тимот.
', '- Да ги примените трите основни правила: не кликнувај, не одговарај, пријави
- Да пријавите порака со копчето за пријавување или со договорениот канал
- Да постапите правилно по клик: прекин на мрежата, промена на лозинката, известување на тимот'),
  ('f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'sq', 'Filtrat, edukimi i vazhdueshëm dhe ndihma për të tjerët', '## Filtrat janë rrjeti i sigurisë, jo muri

Emailet që vijnë në organizatë kalojnë së pari nëpër filtra. Ata kontrollojnë cilat adresa kanë dërguar mesazhin, sa të besueshëm është domeni i dërgesës, nëse lidhjet janë të sigurta, dhe nëse skanohen bashkëngjitjet. Disa lidhje shkruhen përsëri në mënyrë që adresa e vërtetë të shfaqet kur të klikosh, ndaj edhe një klik i gabuar nuk të çon te faqja e rremë.

Por filtri është rrjet, jo mur. Ai kap shumicën, jo të gjitha. Organizatat e vogla, postat personale dhe telefonat kanë më pak mbrojtje, ndërsa edhe në organizatat e mëdha phishing-i vjen nga kanale që nuk filtrohen, si mesazhet dhe rrjetet sociale. Prandaj çdo raport e bën filtrin më të mirë: kur dikush raporton një dërgesë mashtruese, ekipi i sigurisë mund ta bllokojë për të gjithë.

## Edukimi i vazhdueshëm

Një orë në fillim nuk mjafton. Mashtrimet ndryshojnë dhe njerëzit harrojnë. Edukimi i dobishëm është i shkurtër, i rregullt dhe praktik: skenarë nga puna e përditshme, çdo javë ose çdo muaj, video të shkurtra dhe ushtrime ku duhet të vëreni se diçka nuk shkon. Është e dobishme që i njëjti skenar të përsëritet disa herë, sepse njerëzit mësojnë përmendsh.

## Si të ndihmosh dikë pa e akuzuar

Kur dikush thotë se ka klikuar, mos e etiketo: nuk është "viktimë" dhe nuk ka "gabuar". Përgjigju për mesazhin, jo për personin: "Kjo mesazh duket mashtruese", jo "Pse klikove?". Pastaj ndihmoje të bëjë tri gjëra: ta raportojë mesazhin, ta ndërrojë fjalëkalimin nga një pajisje tjetër dhe të kontrollojë sesionet e hapura. Nëse prindët ose studentët tuaj janë pjesë e kësaj, mos e trajto këtë si dështim — shumë prej tyre thjesht nuk kanë mundësi ta dallojnë mesazhin mashtrues nga një mesazh i zakonshëm.

### Përmbledhje

- Filtrat kapin shumicën, por çdo raport i përmirëson.
- Edukimi duhet të jetë i shkurtër, i rregullt dhe praktik.
- Ndihmo me mesazhin dhe me hapat, jo me akuzat.
', '- Të kuptosh se si funksionojnë filtrat dhe pse nuk e zëvendësojnë vigjilencon tuaj
- Të pranosh edukimin e vazhdueshëm si pjesë pune, jo si një orë të vetme në vit
- Të ndihmosh dikë që ka qenë objektiv i mashtrimit pa e akuzuar dhe pa e turpëruar'),
  ('f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'en', 'Filters, continuous education and helping others', '## Filters are a net, not a wall

The email reaching an organisation passes through filters first. They check which addresses the message came from, how trusted the sending domain is, whether the links are rewritten to a safe destination, and whether attachments are scanned. Some links are rewritten so that the real address appears when you click, which means even a mistaken click does not land on a dangerous page.

But a filter is a net, not a wall. It catches most messages, not all. Small organisations, personal mailboxes and phones have less protection, and even in large organisations phishing arrives through channels that are not filtered, such as messaging apps and social networks. This is why every report improves the protection: when someone reports a deceptive campaign, the security team can block it for everyone.

## Continuous education

One session at the beginning is not enough. Deceptions change and people forget. Useful education is short, regular and practical: scenarios from everyday work, weekly or monthly, short video clips and exercises where you have to notice that something is off. It helps to repeat the same scenario several times, because people learn through repetition.

## Helping someone else without accusing them

When someone says they clicked, do not label them: they are not a "victim" and they did not "make a mistake". Respond to the message, not to the person: "This message looked deceptive", not "Why did you click?". Then help with three practical steps: report the message, change the password from a different device, and check the active sessions. If your parents or your students are involved, do not treat it as a failure — many of them simply have no way of telling a bulk message apart from a real one.

### Summary

- Filters catch most messages, but every report makes them better.
- Training should be short, regular and practical.
- Help with the message and the steps, not with blame.
', '- Understand how filters work and why they do not replace your own vigilance
- Accept continuous education as part of the job, not as a single hour once a year
- Help someone who was targeted by a deception without blaming or embarrassing them'),
  ('f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'mk', 'Филтри, континуирана едукација и помош на другите', '## Филтрите се мрежа за заштита, не ѕид

Е-мејлот што го добива организацијата најпрво минува низ филтри. Тие проверуваат кои адреси се испратени, колку е доверлив доменот на испраќачот, дали линковите се препишани на безбедно одредиште и дали прилозите се скенираат. Некои линкови се препишуваат така што вистинската адреса се чита при клик, па дури и погрешен клик не води до опасна страница.

Но филтерот е мрежа, не ѕид. Тој фаќа повеќето, не сите. Малките организации, личните пошти и телефоните имаат помалку заштита, а и во големите организации фишингот доаѓа преку канали што не се филтрираат, како апликациите за пораки и социјалните мрежи. Затоа секој рапорт ја подобрува заштитата: кога некој ќе го пријави измамничкото испраќање, тимот за безбедност може да го блокира за сите.

## Континуирана едукација

Еден час на почетокот не е доволен. Маските се менуваат, а луѓето забораваат. Корисната едукација е кратка, редовна и практична: сценарија од секојдневната работа, секоја недела или месец, кратки видеа и вежби во кои треба да забележите дека нешто не е во ред. Корисно е истиот сценарио да се повторува повеќе пати, бидејќи луѓето учат со повторување.

## Како да му помогнете на некој друг без да го обвинувате

Кога некој ќе каже дека кликнал, не го означувајте: тој не е „жртва“ и не „направил грешка“. Одговорете за пораката, а не за човекот: „Оваа порака изгледаше измамничка“, а не „Зошто кликнавте?“ Потоа помогнете со три практични чекори: пријавување на пораката, промена на лозинката од друг уред и проверка на активните сесии. Ако во тоа се вклучени вашите родители или ученици, не го третирајте тоа како неуспех — многу од нив навистина немаат можност да разликуваат масовна порака од вистинска.

### Заклучок

- Филтрите фаќаат повеќето, но секој рапорт ги подобрува.
- Едукацијата треба да биде кратка, редовна и практична.
- Помагајте со пораката и со чекорите, не со обвинувањата.
', '- Да разберете како работат филтрите и зошто не ја замена за вашата будност
- Да го прифатите континуираната едукација како дел од работата, а не како еден час годишно
- Да му помогнете на некој што бил мета на измамничество без да го обвинувате или да го срамите'),
  ('fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'sq', 'Kur klikon: ndërprerja e faqes në orën e parë', '## Kur klikon: çfarë bën brenda orës së parë

Kur një punonjës klikon një lidhje të ndërtuar nga mashtruesi, paniku është e kuptueshme, por instinkti i parë — “mbyll faqen dhe harroje” — është pikërisht ajo që e bën dëmin më të madh. Në organizatë, çdo klik është nisje e mundshme incidenti dhe çdo minutë pa veprim rrit shansin për humbje të dhënash.

## Rrjedha e parë veprimesh

Hapi i parë është ndarja e menjëhershme. Nëse keni hapur skedar ose faqe, shkëputeni lidhjen e internetit ose fikni rrëfaktorin e punës. Kjo nuk është panik: mbyllja e lidhjes e ndalon shkarkimin e vazhdueshëm të skedarit dhe kontaktin me serverin e mashtruesit. Mos e fshini emailin dhe mos e mbyllni antivirusin; të dyja janë prova.

Hapi i dytë është njoftimi. Telefononi menjëherë kanalin e raportimit të incidenteve ose ndihmën teknike, edhe nëse nuk jeni i sigurt nëse keni dhënë fjalëkalimin. Raporti i hershëm nuk është akuzë; është informacion që lejon ekipin të bëjë punë të vërtetë.

## Çfarë ndodh pas raportimit

Ekipi i sigurisë do të ndërtojë një listë të llogarive dhe pajisjeve që mund të jenë prekur, do të kërkojë ndërrim të fjalëkalimeve nga një pajisje e pastër dhe do të kontrollojë postin për mesazhe të dërguara nga llogaria juaj. Nëse keni vendosur fjalëkalim, kërkoni ndërrim të menjëhershëm dhe aktivizoni autentikim me dy faktorë.

## Si raportohet

Raportoni gjithmonë në mënyrë faktike: çfarë klikuat, kur, çfarë shfaqet pas klikimit dhe a vendosët fjalëkalim. Mos e fshini mesazhin para se ekipi ta shohë; ai mund të përmbajë domene që duhen bllokuar për të gjithë.

## Përgjegjësia e punonjësit

Askush nuk akuzohet për raportim të shpejtë, edhe nëse ka klikuar. Organizata ka rregull për këtë: të gjitha kontrollet janë ndërtuar për të ndaluar sulmin, jo për të ndjekur njerëzit. Sa më shpejt raportoni, aq më shumë mundësi ka ekipi të kufizojë dëmin.', '- Të ndaloni menjëherë vazhdimin e shkarkimit të të dhënave pas klikimit në një lidhje mashtruese.
- Të ruani provat (emailin, skedarin, pamjen e faqes) në vend që t''i fshini.
- Të njoftoni kanalin e raportimit të incidenteve brenda afatit të brendshëm.'),
  ('fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'en', 'After you click: stopping the incident in the first hour', '## After you click: what to do in the first hour

When an employee clicks a link built by a deceiver, panic is understandable, but the first instinct — “close the tab and forget it” — is exactly what turns a small problem into a large one. Inside an organisation every click is the possible start of an incident, and every minute without action increases the chance of data loss.

## The first sequence of steps

The first step is immediate disconnection. If you opened a file or a page, cut the internet connection or switch off the work router. This is not panic: closing the connection stops any further download and blocks contact with the deceiver’s server. Do not delete the email and do not disable the antivirus; both are evidence.

The second step is notification. Call the incident reporting channel or the help desk right away, even if you are not sure whether you entered a password. An early report is not an accusation; it is information that lets the team do real work.

## What happens after the report

The security team will build a list of accounts and devices that may be affected, ask you to change passwords from a clean device, and check your mailbox for messages sent from your account. If you did enter a password, request an immediate change and turn on two-factor authentication.

## How to report

Always report factually: what you clicked, when, what appeared after the click, and whether you entered a password. Never delete the message before the team has seen it; it may contain domains that must be blocked for everyone.

## The responsibility of the employee

Nobody is punished for a fast report, even if they did click. The organisation has a rule for this: all controls are built to stop the attack, not to hunt people down. The faster you report, the more room the team has to limit the damage.', '- Stop any further download of data immediately after clicking a deceptive link.
- Preserve the evidence (the email, the file, the page view) instead of deleting it.
- Notify the incident reporting channel within the internal deadline.'),
  ('fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'mk', 'Откако кликнавте: запирање на инцидентот во првиот час', '## Откако кликнавте: што да направите во првиот час

Кога вработен кликне на линк направен од измамник, паниката е разбирлива, но првиот инстинкт — „затвори ја заборот и не размислувај“ — е токму тоа што малата проблема ја претвора во голема. Во организацијата секој клик е можен почеток на инцидент, а секоја минута без постапка ја зголемува шансата за загуба на податоци.

## Првата низа постапки

Првиот чекор е моменталното прекинување на врската. Ако отвориле документ или страница, исклучете ја интернет конекцијата или изгаснете го работниот рутер. Тоа не е паника: прекинувањето на врската го спречува понатамушното преземање на документот и го блокира контактот со серверот на измамникот. Не го бришете мејлуот и не ја исклучувајте антивирусната програма; и двете се докази.

Вториот чекор е известувањето. Јавте се веднаш на каналот за пријавување инциденти или на службата за поддршка, дури и ако не сте сигурни дали сте внеле лозинка. Раното пријавување не е обвинение; тоа се информации што му овозволуваат на тимот да стори вистинска работа.

## Што се случува по пријавувањето

Тимот за безбедност ќе состави список на сметки и уреди кои можеби се загрозени, ќе побара промена на лозинките од чист уред и ќе ги провери вашите пораки за испратени од вашата сметка. Ако сте внеле лозинка, побарајте итна промена и вклучете двофакторска автентификација.

## Како се известува

Секогаш известувајте фактолошки: што сте кликнале, кога, што се појави по кликот и дали сте внеле лозинка. Никогаш не бришете пораката пред тимот да ја види; таа може да содржи домени што треба да се блокираат за сите.

## Одговорноста на вработениот

Никој не се казнува за брзо известување, дури и ако навистина кликнал. Организацијата има правило за ова: сите контроли се направени за да ја спречат нападата, а не да прогонуваат луѓе. Колку поскоро известувате, толку повеќе простор има тимот да ја ограничи штетата.', '- Да го запрете понатамушното преземање податоци веднаш по кликот на измамничка врска.
- Да ги зачувате доказите (мејлуот, документот, приказот на страницата) наместо да ги избришете.
- Да го известите каналот за пријавување инциденти во договорениот внатрешен рок.'),
  ('6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'sq', 'Raportimi i incidentit dhe phishing-i në faktura', '## Pse kanali i raportimit ka rëndësi

Organizata mat kohën nga momenti i klikimit deri te momenti i raportimit. Sa më e shkurtër kjo kohë, aq më e vogël zona e prekur dhe aq më pak kosto. Prandaj çdo punonjës ka një kanal të vet të raportimit: një adresë email-i të dedikuar, një telefon 24/orë, ose një buton raportimi brenda sistemit të postës. Kanali nuk ndryshon midis njerëzve dhe nuk varet nga ajo nëse raportimi i mëparshëm u pranua me kënaqësi.

Afati i brendshëm është i shkurtër, zakonisht një orë pune nga momenti kur punonjësi vëren diçka. Nuk keni nevojë të zbuloni kush është mashtruesi dhe nuk priteti të shkruani raport të plotë. Një mesazh i shkurtër me tri informacione — çfarë ndodhi, kur dhe çfarë vepruat — mjafton për të nisur punën.

## Kur nuk ka dyshim, por ka pasuri

Raportimi nuk është vetëm për phishing. Organizata do të dëgjonte me kënaqësi edhe një punonjës që thotë se mori një telefonicë nga dikush që kërkoi të ndryshojë numrin e llogarisë bankare. Edhe këto janë incidente të sigurisë, jo vetëm kur dhëna ka dalë jashtë organizatës.

## Phishing-i në kontrata dhe furnizime

Mashtrimi merr formën e kërkesës së rremë. Një menaxher furnizimi merr mesazh se lëshimi i një kontrate të re duhet miratuar, dhe i kërkohet të ndryshojë numrin e llogarisë për pagesat. Shpesh mesazhi vjen nga adresa e një kolegu, me emrin e tij të saktë, por me lidhje që nuk çon te serveri i vërtetë.

Shenjat janë gjithnjë të njëjta: ndryshim i numrit të llogarisë bankare, afat shumë i shkurtër, kërkesë për “miratim urgjent”, dhe një email që nuk i përshtatet me tonin e zakonshëm të paletit. Nuk ka arsye që një furnitor të ndryshojë të dhënat e pagesës me email.

## Rregulli i dyfishtë

Kur ndryshon të dhëna financiare, zbatohet rregulli i dyfishtë: verifikimi bëhet me një kanal të dytë, jo me përgjigje në të njëjtin mesazh. Telefononi furnitorin me numrin nga kontrata ekzistuese, kërkoni konfirmim me nënshkrimin e menaxherit të financës ose shkoni te mesazhet e brendshme. Asnjë ndryshim i tillë nuk pranohet vetëm sepse dokumenti duket i rregullt.', '- Të përdorni kanalin e duhur të raportimit dhe të respektoni afatin e brendshëm.
- Të njihni shenjat e mashtrimit në kërkesat për furnizime dhe në faktura.
- Të zbatoni rregullin e dyfishtë para se të pranoni çdo ndryshim financiar.'),
  ('6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'en', 'Reporting incidents and phishing in invoices', '## Why the reporting channel matters

The organisation measures the time from the click to the report. The shorter that time, the smaller the affected area and the lower the cost. That is why every employee has a single reporting channel: a dedicated email address, a 24/7 phone number, or a report button inside the mail system. The channel does not change from person to person and does not depend on whether your previous report was welcome.

The internal deadline is short, usually one working hour from the moment an employee notices something. You do not need to work out who the deceiver is and you are not expected to write a full report. A short message with three pieces of information — what happened, when and what you did — is enough to start the work.

## When there is no doubt but there is money

Reporting is not only about phishing. The organisation would also be glad to hear from an employee who says a caller asked to change the bank account number. These are security incidents too, not only when data has left the organisation.

## Phishing in contracts and supplies

Deception takes the shape of a legitimate request. A procurement manager receives a message saying a new contract needs approval, and is asked to change the account number for payments. Often the message comes from the address of a colleague, with their exact name, but with a link that does not lead to the real server.

The signs are always the same: a change of bank account, a very short deadline, a request for “urgent approval”, and an email that does not match the usual tone of the partner. There is no reason for a supplier to change payment details by email.

## The double-check rule

When financial data changes, the double-check rule applies: verification happens through a second channel, not by replying to the same message. Call the supplier using the number from the existing contract, request confirmation signed by the finance manager, or walk over to the internal messenger. No such change is accepted just because the document looks tidy.', '- Use the correct reporting channel and respect the internal deadline.
- Recognise the warning signs of deception in supplier requests and invoices.
- Apply the double-check rule before accepting any financial change.'),
  ('6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'mk', 'Пријавување инциденти и фишинг во фактурите', '## Зошто е важен каналот за пријавување

Организацијата го мери времето од кликот до пријавата. Колку што е пократко тоа време, толку е помала засегнатата површина и толку е пониска цената. Затоа секој вработен има еден канал за пријавување: посебна адреса за е-пошта, телефон 24/7 или копче за пријавување во поштованиот систем. Каналот не се менува од човек во човек и не зависи од тоа дали претходното пријавување било добро прифатено.

Внатрешниот рок е краток, обично еден работен час од моментот кога вработениот ја забележува нешто. Не треба да откривате кој е измамникот и не се очекува да пишувате целосен извештај. Кратка порака со три информации — што се случи, кога и што направивте — е доволна за да започне работата.

## Кога нема сомнеж, но има пари

Пријавувањето не е само за фишинг. Организацијата би била задоволна и од вработен кој кажува дека некој се јавил и побарал промена на бројот на банковска сметка. И тоа се инциденти за безбедноста, а не само кога податоците го напуштиле организацијата.

## Фишинг во договори и набавки

Измамството го зема обликот на легитимно барање. Менаџерот за набавки добива порака дека нов договор бара одобрување и се бара да го смени бројот на сметката за плаќања. Често пораката доаѓа од адресата на колега, со неговото точно име, но со врска што не води до вистинскиот сервер.

Знаците се секогаш исти: промена на банковска сметка, многу краток рок, барање за „итна согласност“ и порака што не одговара на вообичаениот тон на партнерот. Нема никаква причина добавувачот да ги менува податоците за плаќање преку порака.

## Правилото на двојна проверка

Кога се менуваат финансиски податоци, се применува правилото на двојна проверка: потврдата се врши преку втор канал, а не со одговор во истата порака. Јавте се на добавувачот со бројот од постоечкиот договор, побарајте потврда со потписот на финансискиот менаџер или одејте лично во внатрешниот месингер. Ниту една таква промена не се прифаќа само затоа што документот изгледа уредно.', '- Да го користите точниот канал за пријавување и да го почитувате внатрешниот рок.
- Да ги препознавате знаците на измамство во барањата на добавувачите и во фактурите.
- Да го применувате правилото на двојна проверка пред да прифатите финансиска промена.'),
  ('2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'sq', 'Stafi, politikat e sigurisë dhe kostoja e një incidenti', '## Trajnimi si mbrojtje, jo si detyrë

Trajnimi i sigurisë kibernetike është e vetmja mbrojtje që punon njëzet e katër orë në ditë. Filtrimi i postës ndalon shumicën e mesazheve, por nuk e ndalon mesazhin që vjen nga drejtori i përdorëshmi, i dërguar nga një koleg që nderohet. Njeriu në vijën e parë është pika ku shumica e sulmeve thahen.

Trajnimi efektiv nuk është një prezantim i gjatë. Është stërvitje e shkurtër dhe e përsëritur: një mesazh i rremë praktik për një punonjës çdo tremujor, një simulim phishing-i me reagim nga ekipi, dhe një sesion ku secili punonjës ngre rastin e tij.

## Politika e sigurisë si mjet i thjeshtë

Njerëzit nuk i ndjekin politika që nuk kuptojnë. Një politikë e mirë është një faqe e printueshme: kush raporton phishing, në çfarë kanali, brenda çfarë afati, çfarë bëhet me fjalëkalimin që ka dhënë dhe kush merr vendime për ndërrimin e tij. Gjithçka që nuk është e shkruar në politikë ose zbuloheet nga një incident, ose nuk ekziston fare.

Politika mbulon edhe furnizuesit dhe kontratat: kush mund të ndryshojë të dhënat e pagesës, çfarë aprovimi kërkohet dhe çfarë kontrolli aplikohet ndaj një furnitori që nuk kalon në kontroll.

## Si matet kostoja e një incidenti

Organizata nuk e shikon incidentin vetëm si humbje të parave. Matet kohën gjatë së cilës një punonjës nuk mund të punojë, orët e specialistit të jashtëm, zëvendësimin e pajisjeve të prekura, humbjen e besimit të klientëve dhe, në fund, kohën e stafit për të rigjeneruar raportet dhe të verifikuar çdo pagesë pas ndërhyrjes. Ky shuma e llogaritur i jep menaxhmentit një numër të thjeshtë: sa kushtoi dhe sa mund të kushtojë nëse nuk ndërpritet.

## Vendimi që merr menaxhmenti

Numri nuk përdoret për të ndëshkuar askënd. Përdoret për të vendosur ku të investohet: trajnim shtesë për një ekip, filtrim më i mirë i postës ose ndryshim i një procedure. Kur kostoja e një phishing-i të suksesshëm është e njohur, investimi në mbrojtje bëhet vendim ekonomik, jo moral.', '- Të kuptoni rolin e trajnimit të stafit si shtresa e parë e mbrojtjes.
- Të shpjegoni çfarë duhet të përmbajë një politikë e sigurisë e qartë dhe e përdorshme.
- Të kuptoni si llogaritet kostoja e një incidenti dhe si përdoret për vendime.'),
  ('2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'en', 'Staff, security policies and the cost of an incident', '## Training as protection, not as paperwork

Cyber security training is the only control that works twenty-four hours a day. Mail filtering stops most messages, but it does not stop the one that comes from your own manager, sent by a respected colleague. The person on the first line is where most attacks end.

Effective training is not a long presentation. It is short, repeated practice: one realistic deceptive message for an employee each quarter, a phishing simulation with feedback from the team, and a short session where each employee raises their own case.

## The security policy as a simple tool

People do not follow policies they do not understand. A good policy fits on one printed page: who reports phishing, through which channel, within what deadline, what happens to a password that was entered, and who decides to reset it. Anything not written in the policy is either discovered through an incident or does not exist at all.

The policy also covers suppliers and contracts: who may change payment data, what approval is required, and what control applies to a supplier that does not pass the check.

## How the cost of an incident is measured

The organisation does not look at an incident only as lost money. It measures the time during which an employee cannot work, the hours of the external specialist, the replacement of affected devices, the loss of customer trust and, at the end, the staff time spent regenerating reports and verifying every payment after the intervention. This measured total gives management one simple number: what it cost and what it could still cost if it is not stopped.

## The decision management takes

The number is not used to punish anyone. It is used to decide where to invest: extra training for a team, better mail filtering, or a change in a procedure. When the cost of a successful phishing is known, investing in protection becomes an economic decision, not a moral one.', '- Understand the role of staff training as the first layer of protection.
- Explain what a clear and usable security policy must contain.
- Understand how the cost of an incident is calculated and used for decisions.'),
  ('2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'mk', 'Персоналот, политиките за безбедност и трошоците на инцидентот', '## Обучувањето како заштита, а не како документација

Обуката за кибербезбедност е единствената контрола што работи дваесет и четири часа во деноноќе. Филтрирањето на пошта ги задржува повеќето пораки, но не ја задржува пораката што доаѓа од вашиот сопствен менаџер, испратена од почитуван колега. Човекот на првата линија е местото каде што завршуваат повеќето напади.

Ефективната обука не е долга презентација. Таа е кратка, повторена вежба: еден реален измамнички мејлу на вработен секој квартал, една фишинг симулација со повратна информација од тимот и кратка сесија во која секој вработен го подигнува својот случај.

## Политиката за безбедност како едноставна алатка

Луѓето не ги почитуваат политиките што не ги разбираат. Добрата политика сместува во една отпечатана страница: кој го пријавува фишингот, преку кој канал, во кој рок, што се случува со лозинката што била внесена и кој одлучува за нејзина промена. Сè што не е запишано во политиката или се открива преку инцидент, или воопшто не постои.

Политиката ги опфаќа и добавувачите и договорите: кој смее да ги менува податоците за плаќање, какво одобрување е потребно и каква контрола се применува врз добавувач што не ја исполнува проверката.

## Како се мери трошотот на еден инцидент

Организацијата не го гледа инцидентот само како изгубени пари. Таа го мери времето кога вработениот не може да работи, часовите на надворешниот специалист, замената на оштетените уреди, загубата на довербата на клиентите и, на крај, времето на персоналот за регенерирање на извештаите и проверка на секое плаќање по интервенцијата. Овој измерен вкуп дава на менаџментот еден едноставен број: колку чинело и колку сè уште може да чини ако не се запре.

## Одлуката што го донесува менаџментот

Бројот не се користи за казнување на никого. Тој се користи за одлучување каде да се инвестира: дополнителна обука за тимот, подобро филтрирање на поштата или промена во процедурата. Кога трошотот на успешен фишинг е познат, инвестирањето во заштита станува економска, а не морална одлука.', '- Да го разберете улогата на обуката на персоналот како прв слој на заштита.
- Да го објасните што мора да содржи јасна и употреблива политика за безбедност.
- Да го разберете како се пресметува трошотот на инцидентот и како се користи за одлуки.')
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
  ('22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, '5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'single', 1, 10),
  ('977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, '5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'multi', 2, 10),
  ('0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, '5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'scenario', 3, 10),
  ('6b12c801-4afa-5887-b863-38a64ad204c9'::uuid, '5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'true_false', 4, 10),
  ('5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, '5810806a-b835-5d35-9769-9134b1b0d43d'::uuid, 'single', 5, 10),
  ('b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, '463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'single', 1, 10),
  ('b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, '463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'multi', 2, 10),
  ('868db36e-7268-5228-8745-b506c3b6de26'::uuid, '463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'scenario', 3, 10),
  ('fe4c9f4b-b65b-5b2d-afd1-3b556f639c71'::uuid, '463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'true_false', 4, 10),
  ('04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, '463067c1-8eff-509d-86e9-603483ace6f2'::uuid, 'single', 5, 10),
  ('b607119f-a39c-5d58-84cf-612918c07fed'::uuid, 'fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'single', 1, 10),
  ('d590b097-432b-5164-b70b-2dea59b3aed6'::uuid, 'fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'multi', 2, 10),
  ('36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, 'fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'scenario', 3, 10),
  ('40e11946-3968-5cff-b402-e6a2b265172f'::uuid, 'fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'true_false', 4, 10),
  ('579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, 'fba0e254-9c1a-59f2-a5c1-56cd7b8a8006'::uuid, 'single', 5, 10),
  ('b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, 'ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'single', 1, 10),
  ('1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, 'ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'multi', 2, 10),
  ('5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, 'ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'scenario', 3, 10),
  ('ccf74447-d3ab-5bb8-afd5-9a5972d96f38'::uuid, 'ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'true_false', 4, 10),
  ('504a8ed2-528c-573b-9445-39ee4df91631'::uuid, 'ed48ceed-8085-5cb3-9473-0b6143e7cf7e'::uuid, 'single', 5, 10),
  ('c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, '2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'single', 1, 10),
  ('225b5755-03f3-5719-9748-672092e84314'::uuid, '2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'multi', 2, 10),
  ('eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, '2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'scenario', 3, 10),
  ('f4b111da-55d7-5754-b4e9-a010a024db96'::uuid, '2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'true_false', 4, 10),
  ('c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, '2b8727d5-8823-5fcc-a042-00428de998a0'::uuid, 'multi', 5, 10),
  ('82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, 'b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'single', 1, 10),
  ('8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, 'b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'multi', 2, 10),
  ('2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, 'b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'scenario', 3, 10),
  ('7358eab0-e905-5e06-8d55-f42ba44f8c3d'::uuid, 'b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'true_false', 4, 10),
  ('e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, 'b89317d9-8f04-5d00-ab37-a2c5d7a259da'::uuid, 'single', 5, 10),
  ('8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, 'c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'single', 1, 10),
  ('18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, 'c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'multi', 2, 10),
  ('d580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, 'c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'scenario', 3, 10),
  ('1511e195-276a-5b55-9596-49740bd751ec'::uuid, 'c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'true_false', 4, 10),
  ('fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, 'c937da73-962c-5697-8e6c-1860f48bf1a9'::uuid, 'multi', 5, 10),
  ('f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, 'bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'single', 1, 10),
  ('f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, 'bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'multi', 2, 10),
  ('2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, 'bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'scenario', 3, 10),
  ('c37b54f5-9e25-5c69-9b13-8201fe8a0f80'::uuid, 'bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'true_false', 4, 10),
  ('48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, 'bec8d85f-fb38-5744-b858-cdcaaf93242f'::uuid, 'single', 5, 10),
  ('9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, 'f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'single', 1, 10),
  ('459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, 'f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'multi', 2, 10),
  ('4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, 'f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'scenario', 3, 10),
  ('845a8102-88b1-54de-8488-324d91f1031d'::uuid, 'f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'true_false', 4, 10),
  ('a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, 'f259b358-2256-562e-b1c6-3995df2d5c91'::uuid, 'multi', 5, 10),
  ('a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, 'fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'single', 1, 10),
  ('3b86767b-553c-57c2-b063-c7024597e320'::uuid, 'fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'multi', 2, 15),
  ('bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, 'fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'scenario', 3, 10),
  ('d4524283-7749-5b66-88c9-86941484053f'::uuid, 'fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'true_false', 4, 5),
  ('d5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, 'fe3936ce-da28-5dfd-a156-f1b81fd17e7c'::uuid, 'multi', 5, 15),
  ('d0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, '6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'single', 1, 10),
  ('7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, '6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'multi', 2, 15),
  ('70871840-b874-5122-aa7e-9a64159efafe'::uuid, '6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'scenario', 3, 10),
  ('ecf6f2ef-044f-5198-a579-2eef31b06bbe'::uuid, '6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'true_false', 4, 5),
  ('9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, '6b67bf4d-b523-5a3c-8a08-301798f452d2'::uuid, 'multi', 5, 15),
  ('bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, '2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'single', 1, 10),
  ('02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, '2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'multi', 2, 15),
  ('f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, '2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'scenario', 3, 10),
  ('a38d6c35-7dd5-5d88-95ae-ec25435aa4b4'::uuid, '2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'true_false', 4, 5),
  ('0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, '2c8ec417-5af7-528f-baaa-dd803817d075'::uuid, 'multi', 5, 15)
) as v(id, lesson_id, type, sort_order, points)
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ quiz_question_translations
insert into public.quiz_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, 'sq', 'Nga çfarë elementi duhet të niset kontrolli i një email-i që pretendon se vjen nga kompania juaj?', 'Emaili ka logon e kompanisë dhe emrin e një kolegu që njihni mirë.', 'Domeni tregon vërtetësinë e dërguesit. Ku gjendet: në pjesën “Katër shenjat kryesore”.'),
  ('22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, 'en', 'Which element should you check first in an email that claims to come from your company?', 'The email carries the company logo and the name of a colleague you know well.', 'The domain reveals the true sender. Find this: in the section “The four main signs”.'),
  ('22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, 'mk', 'Од кој елемент треба да започне проверката на имејл што тврди дека постои од вашата компанија?', 'Имејлот го содржи логото на компанијата и името на колега кого добро го знаете.', 'Доменот го открива вистинскиот испратени. Каде се наоѓа: во делот „Четирите главни знаци“.'),
  ('977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, 'sq', 'Cilat nga këto janë shenja tipike të një email-i phishing? Zgjidh të gjitha që vlejnë.', 'Mesazhi përmban një afat kohor, një kërkesë për të dhëna dhe një lidhje me tekst tërthiq.', 'Shenjat vijnë nga struktura, jo nga pamja. Ku gjendet: në pjesën “Katër shenjat kryesore”.'),
  ('977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, 'en', 'Which of these are typical signs of a phishing email? Select all that apply.', 'The message contains a deadline, a request for data and a link with awkward text.', 'The signs come from the structure, not the look. Find this: in the section “The four main signs”.'),
  ('977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, 'mk', 'Кои од овае се типични знаци на фишинг имејл? Изберете ги сите што важат.', 'Пораката содржи рок, барање за податоци и линк со незгоден текст.', 'Знаците доаѓаат од структурата, не од изгледот. Каде се наоѓа: во делот „Четирите главни знаци“.'),
  ('0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, 'sq', 'Një mësues merr email nga “prindi i nxënësit”: “Jam në spital, mësoni menjëherë detyrat e fëmijës.” Mesazhi ka një lidhje “Shkarko orarin”. Cili është veprimi i duhur?', 'Emaili përmban numrin e saktë të shkollës dhe emrin e saktë të nxënësit.', 'Verifikimi kalon nga kanali që kemi ne. Ku gjendet: në pjesën “Shembull praktik”.'),
  ('0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, 'en', 'A teacher receives an email from “a student''s parent”: “I am in hospital, please send me my child''s homework right away.” The message carries a “Download the schedule” link. What is the correct action?', 'The email contains the correct school number and the correct student name.', 'Verification runs through the channel we have. Find this: in the section “A practical example”.'),
  ('0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, 'mk', 'Наставник добива имејл од „родител на ученикот“: „Сем во болница, ве молам испратете ги веднаш домашните задачи.“ Пораката содржи линк „Преземи го распоредот“. Кој е вистинскиот постапок?', 'Имејлот го содржи точниот број на училиштето и точниот ученик.', 'Проверката оди преку каналот што го имаме. Каде се наоѓа: во делот „Практичен пример“.'),
  ('6b12c801-4afa-5887-b863-38a64ad204c9'::uuid, 'sq', 'Një email me logon të saktë dhe emër të saktë të kompanisë është gjithmonë i sigurt.', 'Logotika dhe emri i kompanisë janë të sakta në rreshtin e parë.', 'Pamja e rremë e beson në logon dhe emrin. Ku gjendet: në pjesën “Mesazhi imiton, jo falsifikon”.'),
  ('6b12c801-4afa-5887-b863-38a64ad204c9'::uuid, 'en', 'An email with the correct logo and the correct company name is always safe.', 'The logo and the company name in the header are accurate.', 'The fake appearance relies on the logo and the name. Find this: in the section “The message imitates, it does not fake”.'),
  ('6b12c801-4afa-5887-b863-38a64ad204c9'::uuid, 'mk', 'Имејл со точно лого и точно име на компанијата секогаш е безбеден.', 'Логото и името на компанијата во заглавјето се точни.', 'Измамничкиот изглед се потпира врз логото и името. Каде се наоѓа: во делот „Пораката имитира, не измамува“.'),
  ('5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, 'sq', 'Cili është mënyra më e sigurt për të parë ku çon një lidhje brenda një email-i?', 'Teksti i lidhjes thotë “Shkarko orarin”, por adresa nuk është e shfaqur.', 'Vetë adresa e plotë tregon pronarin e faqes. Ku gjendet: në pjesën “Katër shenjat kryesore”.'),
  ('5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, 'en', 'What is the safest way to see where a link inside an email actually leads?', 'The link text says “Download the schedule”, but the address is not visible.', 'Only the full address reveals the owner of the page. Find this: in the section “The four main signs”.'),
  ('5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, 'mk', 'Кој е најбезбедниот начин да се види каде води линкот во имејлот?', 'Текстот на линкот вели „Преземи го распоредот“, но адресата не е видлива.', 'Само целата адреса го открива сопственикот на страницата. Каде се наоѓа: во делот „Четирите главни знаци“.'),
  ('b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, 'sq', 'Ku shkruhet domeni i vërtetë i dërguesit në një adresë email-i?', 'Emri i shfaqur i dërguesit është “Drejtoria e Përgjithshme”, por adresa nuk është ajo që pritej.', 'Domeni është pjesa pas @. Ku gjendet: në pjesën “Si kontrollohet domeni i dërguesit”.'),
  ('b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, 'en', 'Where in an email address is the real sender domain written?', 'The display name of the sender is “General Directorate”, but the address is not the expected one.', 'The domain is the part after the @. Find this: in the section “How to check the sender''s domain”.'),
  ('b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, 'mk', 'Каде во адресата на имејлот се запишува вистинскиот домен на испратениот?', 'Прикажаното име на испратениот е „Генерална управа“, но адресата не е очекуваната.', 'Доменот е делот по @. Каде се наоѓа: во делот „Како да се провери доменот на испратениот“.'),
  ('b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, 'sq', 'Çfarë duhet kontrolluar te një adresë email-i para se të përgjigjeni? Zgjidh të gjitha që vlejnë.', 'Adresa përmban një domen të panjohur dhe fjalë që duken si emër qyteti.', 'Kontrollet rreth adresës janë teknike, jo shkruese. Ku gjendet: në pjesën “Si kontrollohet domeni i dërguesit”.'),
  ('b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, 'en', 'What should you check in an email address before you reply? Select all that apply.', 'The address contains an unfamiliar domain and a word that looks like a city name.', 'The checks around the address are technical, not wording. Find this: in the section “How to check the sender''s domain”.'),
  ('b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, 'mk', 'Што треба да проверите во адресата на имејлот пред да одговорите? Изберете ги сите што важат.', 'Адресата содржи непознат домен и збор што личи на име на град.', 'Проверките околу адресата се технички, не зборувачки. Каде се наоѓа: во делот „Како да се провери доменот на испратениот“.'),
  ('868db36e-7268-5228-8745-b506c3b6de26'::uuid, 'sq', 'Një mësues merr email me subjektin “Ndryshim i orarit” nga “sekretaria@shkolla-shqiponie.info”, me një lidhje “Shkarko orarin e ri”. Ku duhet kontrolluar më së pari nëse emaili është i vërtetë?', 'Mesazhi është i qartë, i shkurtër dhe shumë i ngjashëm me mesazhet e vërteta të shkollës.', 'Kontrolli bëhet jashtë mesazhit. Ku gjendet: në pjesën “Shembull praktik”.'),
  ('868db36e-7268-5228-8745-b506c3b6de26'::uuid, 'en', 'A teacher receives an email titled “Schedule change” from “secretary@school-shqiponie.info” with a “Download the new schedule” link. Where should the teacher check first whether the email is genuine?', 'The message is clear, short and very similar to the school''s genuine messages.', 'The check happens outside the message. Find this: in the section “A practical example”.'),
  ('868db36e-7268-5228-8745-b506c3b6de26'::uuid, 'mk', 'Наставник добива имејл со наслов „Промена на распоредот“ од „sekretaria@shkola-shqiponie.info“ со линк „Преземи го новиот распоред“. Каде прво треба да провери дали имејлот е вистински?', 'Пораката е јасна, кратка и многу слична со вистинските пораки на училиштето.', 'Проверката се врши надвор од пораката. Каде се наоѓа: во делот „Практичен пример“.'),
  ('fe4c9f4b-b65b-5b2d-afd1-3b556f639c71'::uuid, 'sq', 'Nëse mesazhi kërkon të hapni një lidhje për të verifikuar identitetin tuaj, kjo është mënyra më e sigurt për të verifikuar.', 'Mesazhi thotë se faqja e lidhjes është faqja zyrtare e institucionit.', 'Verifikimi bëhet jashtë mesazhit. Ku gjendet: në pjesën “Parimi i verifikimit në kanal tjetër”.'),
  ('fe4c9f4b-b65b-5b2d-afd1-3b556f639c71'::uuid, 'en', 'If a message asks you to open a link to verify your identity, that is the safest way to verify.', 'The message states that the linked page is the official page of the institution.', 'Verification happens outside the message. Find this: in the section “The principle of verification through another channel”.'),
  ('fe4c9f4b-b65b-5b2d-afd1-3b556f639c71'::uuid, 'mk', 'Ако пораката бара да отворите линк за да го проверите идентитетот, тоа е најбезбедниот начин на проверка.', 'Пораката вели дека страницата на линкот е официјалната страница на институцијата.', 'Проверката се врши надвор од пораката. Каде се наоѓа: во делот „Принципот на проверка преку друг канал“.'),
  ('04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, 'sq', 'Një lidhje çon te një faqe me një domen që nuk i ngjan emrit të institucionit. Çfarë duhet bërë?', 'Faqe pretendon se është faqja e portalit të punonjësve të kompanisë.', 'Adresa e faqes kontrollohet nga burimi yt. Ku gjendet: në pjesën “Si kontrollohet një lidhje”.'),
  ('04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, 'en', 'A link leads to a page whose domain does not resemble the institution''s name. What should you do?', 'The page claims to be the employee portal page of the company.', 'The page address is checked against your own source. Find this: in the section “How to check a link”.'),
  ('04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, 'mk', 'Линк води до страница со домен што не личи на името на институцијата. Што треба да направите?', 'Страницата се претставува како страница на порталот за вработени во компанијата.', 'Адресата на страницата се проверува од вашиот извор. Каде се наоѓа: во делот „Како да се провери линк“.'),
  ('b607119f-a39c-5d58-84cf-612918c07fed'::uuid, 'sq', 'Pse phishing-i në telefon është veçanërisht i rrezikshëm për një punonjës?', 'Telefonata vjen nga një numër i panjohur, në orën 9:15, dhe zëri është i qetë dhe i sigurt.', 'Telefoni i mbin hoqësinë e kontrollit të shkruar. Ku gjendet: në pjesën “Mesazhi ka dalë nga email-i”.'),
  ('b607119f-a39c-5d58-84cf-612918c07fed'::uuid, 'en', 'Why is phishing over the phone especially dangerous for an employee?', 'The call comes from an unknown number at 9:15, and the voice is calm and confident.', 'The phone removes the written check. Find this: in the section “The message has left the email”.'),
  ('b607119f-a39c-5d58-84cf-612918c07fed'::uuid, 'mk', 'Зошто фишингот преку телефон е особено опасен за вработен човек?', 'Повикот доаѓа од непознат број во 9:15, а гласот е тивок и сигурен.', 'Телефонот го отстранува писмениот контрола. Каде се наоѓа: во делот „Пораката го напуштила имејлот“.'),
  ('d590b097-432b-5164-b70b-2dea59b3aed6'::uuid, 'sq', 'Cilat janë pjesë të skriptit tipik të vishing-ut? Zgjidh të gjitha që vlejnë.', 'Thirrësi thotë se punon për bankën dhe se llogaria është bllokuar deri në mbrëmje.', 'Skripti ndërtohet nga tri pjesë të njohura. Ku gjendet: në pjesën “Vishing: phishing-i në telefon”.'),
  ('d590b097-432b-5164-b70b-2dea59b3aed6'::uuid, 'en', 'Which parts belong to the typical vishing script? Select all that apply.', 'The caller says they work for a bank and that the account will stay blocked until the evening.', 'The script is built from three known parts. Find this: in the section “Vishing: phishing over the phone”.'),
  ('d590b097-432b-5164-b70b-2dea59b3aed6'::uuid, 'mk', 'Кои делови се вклучуваат во типичниот сценарио на вишингот? Изберете ги сите што важат.', 'Повиквачот вели дека работи за банка и дека сметката ќе остане блокирана до вечерта.', 'Сценариото се гради од три познати делови. Каде се наоѓа: во делот „Вишинг: фишинг преку телефон“.'),
  ('36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, 'sq', 'Një prind merr mesazh në WhatsApp nga numri i shkollës: “Sot nuk mbahet mësimi, konfirmoni këtu”, me lidhje që kërkon numrin e kartës dhe një kod bankor. Cili veprim është i saktë?', 'Mesazhi përmban emrin e fëmijës dhe orarin e zakonshëm të njoftimeve.', 'Numri që e keni ju zëvendëson numrin që vjen. Ku gjendet: në pjesën “Shembull praktik”.'),
  ('36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, 'en', 'A parent receives a WhatsApp message from the school number: “No class today, confirm here”, with a link that asks for the card number and a banking code. What is the right action?', 'The message contains the child''s name and the usual time for school notices.', 'The number you have replaces the one that arrived. Find this: in the section “A practical example”.'),
  ('36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, 'mk', 'Родител добива порака на WhatsApp од бројот на училиштето: „Денес нема час, потврдете тука“, со линк што го бара бројот на картата и банкарски код. Кој постапок е вистинскиот?', 'Пораката го содржи името на детето и вообичаеното време за известувања на училиштето.', 'Бројот што го имате го заменува оној што дошол. Каде се наоѓа: во делот „Практичен пример“.'),
  ('40e11946-3968-5cff-b402-e6a2b265172f'::uuid, 'sq', 'Numri i telefonit që shfaqet në mesazh të një banke është provë se banka ju ka kontaktuar.', 'Mesazhi përmend llogarinë tuaj dhe kërkon konfirmim brenda dy orëve.', 'Numri mund të maskohet ose të falsifikohet. Ku gjendet: në pjesën “Si mbrohemi në telefon dhe mesazh”.'),
  ('40e11946-3968-5cff-b402-e6a2b265172f'::uuid, 'en', 'The phone number shown in a bank message proves that the bank contacted you.', 'The message mentions your account and asks for confirmation within two hours.', 'A number can be masked or spoofed. Find this: in the section “How we protect ourselves on the phone and in messages”.'),
  ('40e11946-3968-5cff-b402-e6a2b265172f'::uuid, 'mk', 'Телефонскиот број што се прикажува во банкарска порака е доказ дека банката ве контактирала.', 'Пораката ја споменува вашата сметка и бара потврда во рок од два часа.', 'Бројот може да биде прикриен или имитиран. Каде се наоѓа: во делот „Како се заштитуваме преку телефон и во пораки“.'),
  ('579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, 'sq', 'Nëpunësi ju thërret dhe kërkon kodin që sapo erdhi me SMS për të verifikuar “profilin” e punës. Çfarë bëni?', 'Thirrësi nuk jep emër mbiemër dhe thotë se është nga një ekip tjetër.', 'Askush nuk ka të drejtë kodi. Ku gjendet: në pjesën “Si mbrohemi në telefon dhe mesazh”.'),
  ('579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, 'en', 'A colleague calls and asks for the code that just arrived by SMS to verify a “work profile”. What do you do?', 'The caller gives no name and says they are from another team.', 'Nobody has a right to the code. Find this: in the section “How we protect ourselves on the phone and in messages”.'),
  ('579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, 'mk', 'Колега ви се јавува и бара кодот што токму дошол по SMS за да го провери „работниот профил“. Што правите?', 'Повиквачот не дава име и претставува дека е од друг тим.', 'Никој нема право на кодот. Каде се наоѓа: во делот „Како се заштитуваме преку телефон и во пораки“.'),
  ('b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, 'sq', 'Mesazhi thotë: “Llogaria juaj do të mbyllet brenda 2 orëve nëse nuk veproni tani.” Cili është qëllimi kryesor i kësaj fjorie?', 'Mesazhi vjen në numrin e punës në orën 16:40 dhe përmend një afat kohor brenda pak orësh.', 'Afati i shkurtër shërben si nxitje për veprim. Ku gjendet: në pjesën “Urgjenca artificiale”.'),
  ('b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, 'en', 'The message says: “Your account will be closed within 2 hours unless you act now.” What is the main purpose of that sentence?', 'The message arrives on the work phone number at 16:40 and mentions a deadline of a few hours.', 'The short deadline works as a push to act. Find this: in the section “Artificial urgency”.'),
  ('b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, 'mk', 'Пораката вели: „Вашата сметка ќе биде затворена во рок од 2 часа ако не дејствувате сега.“ Која е главната цел на таа реченица?', 'Пораката пристигнува на работниот телефон во 16:40 и го споменува рок од неколку часа.', 'Краткиот рок служи како поттик за дејствие. Каде се наоѓа: во делот „Вештата итна стресност“.'),
  ('1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, 'sq', 'Cili nga këto shenja tregojnë se një mesazh përdor urgjencë artificiale? (zgjidh të gjitha që vlejnë)', 'Lejonja ka tri versione: njëri mbi kartelë, njëri në tabelë, njëri në mur.', 'Logoja dhe nënshkrimi nuk tregojnë urgjencë. Ku gjendet: në pjesën “Urgjenca artificiale”.'),
  ('1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, 'en', 'Which of these signs show that a message uses artificial urgency? (choose all that apply)', 'The notice exists in three versions: one on a card, one on a board, one on the wall.', 'A logo and a signature do not signal urgency. Find this: in the section “Artificial urgency”.'),
  ('1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, 'mk', 'Кои од овие знаци покажуваат дека пораката користи вештата итна стресност? (изберете ги сите што важат)', 'Соопштението постои во три верзии: едно на картичка, едно на табла, едно на ѕидот.', 'Логото и потписот не го означуваат итноста. Каде се наоѓа: во делот „Вештата итна стресност“.'),
  ('5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, 'sq', 'Ju jeni nëpunës i llogarisë. Ju vjen një SMS nga një numër i brendshëm që thotë se llogaria e pagës do të mbyllet nesër dhe kërkon konfirmim të të dhënave nëpërmjet një lidhjeje. Çfarë duhet të bëni?', 'SMS-i vjen në orën 17:10, me emrin tuaj dhe numrin tuaj të kartës personale. Nuk keni kërkuar ndryshim të llogarisë.', 'Numri i brendshëm nuk e vërteton mesazhin. Ku gjendet: në pjesën “Rregulli i ri”.'),
  ('5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, 'en', 'You are a payroll clerk. You receive an SMS from an internal number saying the salary account will be closed tomorrow and asking you to confirm the details through a link. What should you do?', 'The SMS arrives at 17:10, with your name and your personal card number. You requested no change to the account.', 'An internal number does not authenticate the message. Find this: in the section “The new rule”.'),
  ('5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, 'mk', 'Вие сте службеник во сметководството. Добивате SMS од внатрешен број дека сметката за плата ќе се затвори утре и бара потврда на податоците преку врска. Што треба да направите?', 'SMS-от пристигнува во 17:10, со вашето име и вашиот личен број на карта. Вие не побаравте промена на сметката.', 'Внатрешниот број не ја потврдува пораката. Каде се наоѓа: во делот „Новото правило“.'),
  ('ccf74447-d3ab-5bb8-afd5-9a5972d96f38'::uuid, 'sq', 'Frika se llogaria do të mbyllet është teknikë më e dobët se urgjenca e thjeshtë, sepse nuk shkakton aq panik.', 'Mesazhi përmend gjoba, humbje të drejtave dhe bllokim të pagave.', 'Frika është më e fortë se urgjenca. Ku gjendet: në pjesën “Frika e humbjes së llogarisë”.'),
  ('ccf74447-d3ab-5bb8-afd5-9a5972d96f38'::uuid, 'en', 'The fear that the account will be closed is a weaker technique than plain urgency, because it does not cause as much panic.', 'The message mentions fines, loss of entitlements and blocked salaries.', 'Fear is stronger than urgency. Find this: in the section “The fear of losing the account”.'),
  ('ccf74447-d3ab-5bb8-afd5-9a5972d96f38'::uuid, 'mk', 'Стравот дека сметката ќе се затвори е послаба техника од обичната итност, бидејќи не предизвикува толку паника.', 'Пораката ги споменува пари, губење на права и блокирани плати.', 'Стравот е посилен од итноста. Каде се наоѓа: во делот „Стравот од губење на сметката“.'),
  ('504a8ed2-528c-573b-9445-39ee4df91631'::uuid, 'sq', 'Kur vjen një kërkesë me afat kohor shumë të shkurtër nga një institucion që ju nuk e kontaktuat, cili është reagimi i saktë?', 'Bazat e verifikimit janë të printuara në kartën që keni dhe në faqen zyrtare të institucionit.', 'Verifikimi bëhet jashtë mesazhit. Ku gjendet: në pjesën “Rregulli i ri”.'),
  ('504a8ed2-528c-573b-9445-39ee4df91631'::uuid, 'en', 'A request with a very short deadline arrives from an institution you did not contact. What is the correct reaction?', 'The verification details are printed on the card you hold and on the official website of the institution.', 'Verification happens outside the message. Find this: in the section “The new rule”.'),
  ('504a8ed2-528c-573b-9445-39ee4df91631'::uuid, 'mk', 'Добивате барање со многу краток рок од институција што не сте ја контактирале. Која е правилната реакција?', 'Податоците за проверка се испечатени на картата што ја имате и на официјалната веб-страница на институцијата.', 'Проверката се прави надвор од пораката. Каде се наоѓа: во делот „Новото правило“.'),
  ('c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, 'sq', 'Mesazhi thotë: “Jam shefi juaj, jam në takim. Më dërgojeni menjëherë numrin e kartës për një pagesë.” Çfarë tregon kjo fjalë?', 'Mesazhi vjen nga një numër i ri që nuk e kishte ruajtur më parë punonjësi.', 'Roli i përdorur për të shmangur verifikimin. Ku gjendet: në pjesën “Zëri i autoritetit”.'),
  ('c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, 'en', 'The message says: “I am your manager, I am in a meeting. Send me your card number right away for a payment.” What does this sentence reveal?', 'The message comes from a new number that the employee had never saved before.', 'The role is used to skip verification. Find this: in the section “The voice of authority”.'),
  ('c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, 'mk', 'Пораката вели: „Јас сум вашиот раководител, сум на состанок. Испратете ми го веднаш бројот на картата за едно плаќање.“ Што го открива таа реченица?', 'Пораката доаѓа од нов бројот што работникот никогаш претходно не го зачувал.', 'Улогата се користи за да се прескокне проверката. Каде се наоѓа: во делот „Гласот на авторитетот“.'),
  ('225b5755-03f3-5719-9748-672092e84314'::uuid, 'sq', 'Cili janë shenjat tipike të premtimit të papritur që duhet t''ju ngrejnë dyshimin? (zgjidh të gjitha që vlejnë)', 'Mesazhi ofron një shpërblim për punën që nuk kërkohet zyrtarisht nga organizata.', 'Emri dhe gjatësia nuk janë shenja premtimi. Ku gjendet: në pjesën “Premtimi i papritur”.'),
  ('225b5755-03f3-5719-9748-672092e84314'::uuid, 'en', 'Which are the typical signs of an implausible promise that should raise your doubts? (choose all that apply)', 'The message offers a reward for work that is not officially requested by the organisation.', 'A name and length are not signs of a promise. Find this: in the section “The unearned promise”.'),
  ('225b5755-03f3-5719-9748-672092e84314'::uuid, 'mk', 'Кои се типичните знаци на неверојатно ветено што треба да ги зголемат вашите сомнежи? (изберете ги сите што важат)', 'Пораката нуди награда за работа што организацијата официјално не ја бара.', 'Името и должината не се знаци за ветено. Каде се наоѓа: во делот „Ветеното без заслуга“.'),
  ('eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, 'sq', 'Një mësuesi merr mesazh nga “drejtoria e shkollës”, e cila kërkon numrin e kartës së saj për një pagesë urgjente. Çfarë duhet të bëjë mësuesi?', 'Mesazhi thotë se pagesa bëhet për një festë të shkollës dhe duhet përfunduar “sot para mbledhjes së mësuesve”.', 'Verifikimi bëhet në kanale të njohura, jo me mesazhin. Ku gjendet: në pjesën “Verifikimi që i shpërthen mashtrimit”.'),
  ('eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, 'en', 'A teacher receives a message from “the school principal” asking for her card number for an urgent payment. What should the teacher do?', 'The message says the payment is for a school celebration and must be completed “today before the teachers'' meeting”.', 'Verification happens in known channels, not inside the message. Find this: in the section “Verification that breaks the trick”.'),
  ('eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, 'mk', 'Наставничка добива порака од „директорот на училиштето“ што го бара бројот на нејзината карта за итно плаќање. Што треба да направи наставничката?', 'Пораката вели дека плаќањето е за школска прослава и мора да заврши „денес пред состанокот на наставниците“.', 'Проверката се прави во познати канали, не во самата порака. Каде се наоѓа: во делот „Проверката што ја раскинува мамичката“.'),
  ('f4b111da-55d7-5754-b4e9-a010a024db96'::uuid, 'sq', 'Një kërkesë nga një kolegë me rol të lartë është e sigurt, sepse roli i tij është i njohur nga të gjithë.', 'Mesazhi përdor titullin e drejtësit, por nuk jep asnjë kontakt tjetër për verifikim.', 'Roli bind, por nuk vërteton mesazhin. Ku gjendet: në pjesën “Zëri i autoritetit”.'),
  ('f4b111da-55d7-5754-b4e9-a010a024db96'::uuid, 'en', 'A request from a colleague in a senior role is safe, because their role is well known to everyone.', 'The message uses the director''s title but offers no other contact for verification.', 'The role persuades, it does not authenticate. Find this: in the section “The voice of authority”.'),
  ('f4b111da-55d7-5754-b4e9-a010a024db96'::uuid, 'mk', 'Барањето од колега со поголема улога е безбедно, бидејќи неговата улога е добро позната на сите.', 'Пораката ја користи титулата на директорот, но не дава друг контакт за проверка.', 'Улогата убедува, но не ја потврдува пораката. Каде се наоѓа: во делот „Гласот на авторитетот“.'),
  ('c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, 'sq', 'Një “shef” ju kërkon kodin që vjen me SMS gjatë një pune. Cili janë reagimet e sakta? (zgjidh të gjitha që vlejnë)', 'Mesazhi vjen gjithashtu nga telefoni personal i shefit, në orën e pasdite.', 'Kodi nuk ndahet dhe kërkesa verifikohet veçmas. Ku gjendet: në pjesën “Verifikimi që i shpërthen mashtrimit”.'),
  ('c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, 'en', 'A “manager” asks you for the code that arrives by SMS while you are at work. Which reactions are correct? (choose all that apply)', 'The message arrives from the manager''s personal phone, in the afternoon.', 'The code is not shared and the request is verified separately. Find this: in the section “Verification that breaks the trick”.'),
  ('c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, 'mk', 'Еден „раководител“ бара кодот што го добивате по SMS за време на работа. Кои се правилните реакции? (изберете ги сите што важат)', 'Пораката пристигнува од личниот телефон на раководителот, попладне.', 'Кодот не се дели и барањето се проверува одделно. Каде се наоѓа: во делот „Проверката што ја раскинува мамичката“.'),
  ('82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, 'sq', 'Çfarë e bën phishing-in me QR më të vështirë për t''u zbuluar para se të klikohet?', 'Mesazhi vjen me një vizatim të vetëm në mes, pa asnjë adresë të shkruar.', 'Mungesa e adresës së shkruar e bën kontrollin të pamundur. Ku gjendet: në pjesën “Phishing me QR”.'),
  ('82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, 'en', 'What makes QR phishing harder to spot before anything is opened?', 'The message arrives with a single image in the middle and no written address at all.', 'The missing written address makes checking impossible. Find this: in the section “QR phishing”.'),
  ('82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, 'mk', 'Што го прави фишингот со QR код потешко за откривање пред да се отвори нешто?', 'Пораката пристигнува со една слика во средината, без никаква испишана адреса.', 'Недостатокот на испишана адреса ја прави проверката невозможна. Каде се наоѓа: во делот „Фишинг со QR код“.'),
  ('8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, 'sq', 'Cili janë shenjat që një përrallë po përdoret për të justifikuar një kërkesë? (zgjidh të gjitha që vlejnë)', 'Mesazhi fillon me një rast personal dhe përfundon me një kërkesë për veprim.', 'Nënshkrimi dhe lista nuk tregojnë përrallë. Ku gjendet: në pjesën “Përrallë si justifikim”.'),
  ('8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, 'en', 'Which signs show that a story is being used to justify a request? (choose all that apply)', 'The message starts with a personal situation and ends with a request for action.', 'A signature and a list do not reveal a story. Find this: in the section “A story as an excuse”.'),
  ('8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, 'mk', 'Кои знаци покажуваат дека приказна се користи за оправдавање на барање? (изберете ги сите што важат)', 'Пораката започнува со лична ситуација и завршува со барање за дејствие.', 'Потписот и списокот не го откриваат приказната. Каде се наоѓа: во делот „Приказна како оправдание“.'),
  ('2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, 'sq', 'Në oborrin e shkollës, një plakatë thotë “Skanoni për kreditin tuaj të ushqimit” me një kod QR. Një mësues e skanon dhe faqja kërkon hyrje në llogarinë e shkollës për konfirmim. Çfarë duhet të bëjë mësuesi?', 'Kodi është vendosur mbi një tabelë ku zgjedh rastësi nga nxënës dhe prindër; askush nuk e njeh vendin ku është vendosur.', 'Vetëm kanali zyrtar e vërteton iniciativën. Ku gjendet: në pjesën “Çfarë të bëni”.'),
  ('2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, 'en', 'In the school yard, a poster reads “Scan for your meal credit” with a QR code. A teacher scans it and the page asks for a school account login to confirm. What should the teacher do?', 'The code is placed on a board that students and parents pass by at random; nobody knows who put it there.', 'Only the official channel confirms the initiative. Find this: in the section “What to do”.'),
  ('2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, 'mk', 'Во училишниот двор, на огласот пишува „Скенирајте за вашиот кредит за храна“ со QR код. Наставникот го сканира и страницата бара најава на училишната сметка за потврда. Што треба да направи наставникот?', 'Кодот е поставен на табла покрај која минуваат на случајно ученици и родители; никој не знае кој го поставил.', 'Само официјалниот канал ја потврдува иницијативата. Каде се наоѓа: во делот „Што да направите“.'),
  ('7358eab0-e905-5e06-8d55-f42ba44f8c3d'::uuid, 'sq', 'Njoftimi i verifikimit në telefon është i sigurt, sepse prej tij nuk kërkohet fjalëkalimi.', 'Njoftimi del pak para se të hapni një faqe që keni parë më parë.', 'Një klik mund të konfirmojë hyrjen e plotë. Ku gjendet: në pjesën “Verifikimi me një klik”.'),
  ('7358eab0-e905-5e06-8d55-f42ba44f8c3d'::uuid, 'en', 'A verification notification on the phone is safe, because it does not ask for a password.', 'The notification appears shortly before you open a page you have seen before.', 'One click can confirm a full login. Find this: in the section “One-click verification”.'),
  ('7358eab0-e905-5e06-8d55-f42ba44f8c3d'::uuid, 'mk', 'Известувањето за потврда на телефонот е безбедно, бидејќи не бара лозинка.', 'Известувањето се појавува нешто пред да отворите страница што сте ја виделе порано.', 'Еден клик може да ја потврди целосната најава. Каде се наоѓа: во делот „Потврда со еден клик“.'),
  ('e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, 'sq', 'Pse phishing-i me QR është veçanërisht i rrezikshëm në telefon?', 'Shumica e punonjësve përdorin telefonin e punës për shumë punëra, ndërsa ekrani është i vogël.', 'Hapja automatike heq kohën për kontroll. Ku gjendet: në pjesën “Phishing me QR”.'),
  ('e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, 'en', 'Why is QR phishing especially dangerous on a phone?', 'Most employees use the work phone for many tasks, while the screen is small.', 'Automatic opening removes the time for checking. Find this: in the section “QR phishing”.'),
  ('e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, 'mk', 'Зошто фишингот со QR код е особено опасен на телефон?', 'Повеќетото вработени го користат работниот телефон за многу работи, а екранот е мал.', 'Автоматското отворање го одзема времето за проверка. Каде се наоѓа: во делот „Фишинг со QR код“.'),
  ('8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, 'sq', 'Merrni email nga një kolegë që kërkon t''i dërgoni një skedar me të dhëna personale të punonjësve. Cili është hapi i parë i saktë?', 'Mesazhi vjen nga një kolegë që zakonisht të shkruan në email, me ndarje të ngjyrës dhe logon e kompanisë.', 'Verifikimi ndodhë jashtë mesazhit. Ku gjendet: te rregulli në fillim, një kanal, një kërkesë, dy burime.'),
  ('8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, 'en', 'You receive an email from a colleague asking you to send a file with employees'' personal data. What is the correct first step?', 'The message comes from a colleague who normally writes by email, with the company logo and a familiar signature.', 'Verification happens outside the message. Find this: in the opening rule, one channel, one request, two sources.'),
  ('8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, 'mk', 'Добивате е-мејл од колега кој бара да му испратите фајл со лични податоци на вработените. Кој е првиот точен чекор?', 'Пораката доаѓа од колега кој обично пишува по е-мејл, со лого на компанијата и препознатлив потпис.', 'Проверката се врши надвор од пораката. Каде се наоѓа: во правилото на почетокот, еден канал, едно барање, два извори.'),
  ('18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, 'sq', 'Cili janë hapat e saktë kur kontrolloni domenin e një adrese email-i?', 'Adresa që ju vjen përfunduon me `paga-emproni.com`, ndërsa faqja zyrtare e organizatës përdor `paga-emproni.com.al`.', 'Domeni lexohet nga e djathta majtas dhe krahasohet me faqen zyrtare. Ku gjendet: te pika e parë e procedurës, kontrollo domenin.'),
  ('18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, 'en', 'Which steps are correct when you check the domain of an email address?', 'The address you received ends in `payroll-update.com`, while the official page of the organisation uses `payroll-update.com.al`.', 'The domain is read from right to left and compared with the official page. Find this: in the first step of the procedure, check the domain.'),
  ('18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, 'mk', 'Кои чекори се точни кога го проверувате доменот на една е-мејл адреса?', 'Адресата што ја добивте завршува со `paga-emproni.com`, а официјалната страница на организацијата користи `paga-emproni.com.al`.', 'Доменот се чита оддесно налево и се споредува со официјалната страница. Каде се наоѓа: во првиот чекор на постапката, провери го доменот.'),
  ('d580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, 'sq', 'Mësuesja dërgon mesazh në mesazhet: ''Për të regjistruar nxënësit për konkursin, më dërgo listën e emrave dhe numrat e telefonit brenda një orë, nëse jo, humbni vendin.'' Çfarë bën studenti?', 'Mesazhi vjen nga numri personal i mësueses, jo nga adresa e shkollës, dhe përmbledh një afat kohor.', 'Afati i shkurtër dhe numri personal janë shenja që kërkesa duhet verifikuar. Ku gjendet: te shembulli praktik me mësuesen.'),
  ('d580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, 'en', 'A teacher sends a message: ''To register the students for the competition, send me the list of names and phone numbers within an hour, otherwise you lose the place.'' What does the student do?', 'The message arrives from the teacher''s personal number, not from the school address, and it contains a deadline.', 'The short deadline and the personal number are signals that the request must be verified. Find this: in the practical example with the teacher.'),
  ('d580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, 'mk', 'Наставницата праќа порака: „За да ги регистрирате учениците за натпревар, испратете ми список со имиња и телефонски броеви во рок од еден час, инаку го губите местото.“ Што прави ученикот?', 'Пораката доаѓа од личниот број на наставницата, а не од адресата на училиштето, и содржи краен рок.', 'Краткиот рок и личниот број се сигнали дека барањето мора да се провери. Каде се наоѓа: во примерот од практиката со наставницата.'),
  ('1511e195-276a-5b55-9596-49740bd751ec'::uuid, 'sq', 'Asnjë punonjës i vërtetë nuk kërkon nga kolegët fjalëkalimin, kodin e verifikimit ose kodin e njëfazorësit.', 'Mesazhi vjen nga një menaxher që thotë se është jashtë zyrës dhe nuk mund të zbresë në sistem.', 'Kërkesat për kode vijnë gjithmonë nga mashtruesit. Ku gjendet: te pika e tretë e procedurës, kërko konfirmim verbal.'),
  ('1511e195-276a-5b55-9596-49740bd751ec'::uuid, 'en', 'No genuine employee ever asks colleagues for a password, a verification code or a one-time code.', 'The message comes from a manager who says they are out of the office and cannot log into the system.', 'Requests for codes always come from deceivers. Find this: in the third step of the procedure, ask for verbal confirmation.'),
  ('1511e195-276a-5b55-9596-49740bd751ec'::uuid, 'mk', 'Никој вистински вработен никогаш не бара од колегите лозинка, код за потврда или еднократен код.', 'Пораката доаѓа од раководител кој вели дека е надвор од канцеларијата и не може да се најави во системот.', 'Барањата за кодови секогаш доаѓаат од измамничите. Каде се наоѓа: во третиот чекор на постапката, барај потврда усно.'),
  ('fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, 'sq', 'Nëse nuk e ke numrin e njohur të personit që kërkon ndihmë, cilat janë veprimet e sakta?', 'Telefoni yt nuk ka asnjë kontakt të ruajtur për ekipin që ka dërguar mesazhin.', 'Burimi i numrit duhet të jetë i pavarur nga mesazhi. Ku gjendet: te shembulli praktik ku kërkesa verifikohet në sistemin zyrtar.'),
  ('fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, 'en', 'If you do not have the known number of the person asking for help, which actions are correct?', 'Your phone holds no saved contact for the team that sent the message.', 'The source of the number must be independent of the message. Find this: in the practical example where the request is checked in the official system.'),
  ('fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, 'mk', 'Ако го немате познатиот број на лицето што бара помош, кои се точните постапки?', 'Вашиот телефон не содржи зачуван контакт за тимот што ја испратил пораката.', 'Изворот на бројот мора да биде независен од пораката. Каде се наоѓа: во примерот каде барањето се проверува во официјалниот систем.'),
  ('f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, 'sq', 'Çfarë duhet bërë me një email të dyshimtë para se të ndërtohet ndonjë veprim tjetër?', 'Emaili ka një bashkëngjitje dhe një buton që shkruan ''Shfaq detajet e llogarisë suaj''.', 'Raportimi ruaj provën dhe ndihmon bllokimin. Ku gjendet: te këshilla e tretë, mos e fshij para se ta raportosh.'),
  ('f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, 'en', 'What should you do with a suspicious email before taking any other step?', 'The email has an attachment and a button reading ''Show your account details''.', 'Reporting preserves the evidence and enables the block. Find this: in the third rule, do not delete before reporting.'),
  ('f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, 'mk', 'Што треба да направите со сомнежен е-мејл пред да преземете какво било друго чекор?', 'Е-мејлот има прилог и копче со текст „Прикажи ги деталите на вашата сметка“.', 'Пријавувањето ја зачувува доказот и овозможува блокирање. Каде се наоѓа: во третото правило, не бриши пред да пријавиш.'),
  ('f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, 'sq', 'Cila janë veprimet e sakta kur hasur një mesazh të dyshimtë?', 'Mesazhi vjen nga një adresë që nuk i ngjan fare email-eve që merr zakonisht nga kontakti yt.', 'Tre rregullat mbulojnë klikimin, përgjigjen dhe fshirjen. Ku gjendet: te tri rregullat për mesazhin e dyshimtë.'),
  ('f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, 'en', 'Which actions are correct when you encounter a suspicious message?', 'The message comes from an address that does not resemble the emails you usually get from this contact.', 'The three rules cover clicking, replying and deleting. Find this: in the three rules for a suspicious message.'),
  ('f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, 'mk', 'Кои се точните постапки кога ќе најдете сомнежна порака?', 'Пораката доаѓа од адреса што не личи на е-мејлите што обично добивате од овој контакт.', 'Трите правила ги покриваат кликнувањето, одговарањето и бришењето. Каде се наоѓа: во трите правила за сомнежна порака.'),
  ('2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, 'sq', 'Një punonjës ka klikuar një lidhje dhe emaili i kërkoi të hyjë në llogarinë e tij. Çfarë bën tani?', 'Faqja që u hap kërkon emailin dhe fjalëkalimin, njësoj si faqja reale e shërbimit.', 'Pas klikimit rregulli është ndërprerje, ndërrim dhe njoftim. Ku gjendet: te nëntitë si të veprosh pas klikimit.'),
  ('2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, 'en', 'An employee clicked a link and the page asked them to sign in to their account. What do they do now?', 'The page that opened asks for the email and the password, exactly like the real service page.', 'After a click the rule is disconnect, change and notify. Find this: in the section on what to do if you already clicked.'),
  ('2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, 'mk', 'Еден вработен кликнал на линк и страницата го побарала да се најави во својата сметка. Што прави сега?', 'Страницата што се отвори го побара е-мејлот и лозинката, точно како вистинската страница на сервисот.', 'По клик правилото е прекин, промена и известување. Каде се наоѓа: во делот што следува по клик.'),
  ('c37b54f5-9e25-5c69-9b13-8201fe8a0f80'::uuid, 'sq', 'Raportimi i një mesazhi të dyshimtë është i papërdorshëm, sepse krijon shumë punë për ekipin e sigurisë.', 'Dy kolegë raportuan dy mesazhe të ngjashme gjatë javës, me nga e njëjtë temë.', 'Çdo raport mbron dikë tjetër dhe mëson filtrin. Ku gjendet: te shembulli praktik me bashkëngjitjen.'),
  ('c37b54f5-9e25-5c69-9b13-8201fe8a0f80'::uuid, 'en', 'Reporting a suspicious message is pointless, because it creates extra work for the security team.', 'Two colleagues reported two similar messages during the week, both about the same topic.', 'Every report protects someone else and teaches the filter. Find this: in the practical example with the attachment.'),
  ('c37b54f5-9e25-5c69-9b13-8201fe8a0f80'::uuid, 'mk', 'Пријавувањето на сомнежна порака е бескорисно, бидејќи создава дополнителна работа за тимот за безбедност.', 'Два колеги во текот на неделата пријавиле две слични пораки, обете за истата тема.', 'Секое пријавување заштитува некој друг и го учи филтерот. Каде се наоѓа: во примерот од практиката со прилогот.'),
  ('48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, 'sq', 'Pse është e rëndësishme të mos i përcjellësh mesazhin e dyshimtë kolegëve?', 'Një koleg i besueshëm te shkruan: ''A nuk ta gjen të çuditshëm këtë email? Po mendoj t''jua dërgoj të gjithëve.''', 'Përcellimja shton një rrezik të ri, jo zgjidhje. Ku gjendet: te këshilla ''Mos e përcjell mesazhin kolegëve''.'),
  ('48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, 'en', 'Why is it important not to forward a suspicious message to colleagues?', 'A trusted colleague writes: ''Do you find this email odd? I am thinking of forwarding it to everyone.''', 'Forwarding adds a new risk, it does not solve anything. Find this: in the advice not to forward the message to colleagues.'),
  ('48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, 'mk', 'Зошто е важно да не ја препраќате сомнежната порака на колегите?', 'Доверлив колега пишува: „Не ти дели ми изгледа чудно овој е-мејл? Мислам да им го испратам на сите.“', 'Препраќањето додава нов ризик, а не решава ништо. Каде се наоѓа: во советот да не се препраќа на колегите.'),
  ('9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, 'sq', 'Cili është roli i vërtetë i filtrave të spam-it në organizatë?', 'Një punonjës pyet pse me pakujdesi nuk i ka parë të gjitha lidhjet në emailet e punës.', 'Filtri kap shumicën, prandaj nevojiten edhe vigjilenca dhe raportimi. Ku gjendet: te hyrja e parë, filtrat janë rrjeti i sigurisë.'),
  ('9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, 'en', 'What is the real role of spam filters inside an organisation?', 'An employee wonders why they rarely have to look at every link in work emails.', 'The filter catches most, so vigilance and reporting are still needed. Find this: in the opening, filters are a net, not a wall.'),
  ('9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, 'mk', 'Која е вистинската улога на филтрите за спам во организацијата?', 'Еден вработен се прашува зошто речиси никогаш не мора да ги гледа сите линкови во работните е-мејлови.', 'Филтерот фаќа повеќето, па се потребни будноста и пријавувањето. Каде се наоѓа: во почетокот, филтрите се мрежа, не ѕид.'),
  ('459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, 'sq', 'Cila janë mënyrat që e mbajnë edukimin e sigurisë të dobishëm në një organizatë?', 'Kursi i sigurisë në organizatë u mbajt një herë në vit dhe punonjësit nuk kishin asnjë material tjetër pas tij.', 'Edukimi funksionon kur është i shkurtër, i rregullt dhe praktik. Ku gjendet: te edukimi i vazhdueshëm.'),
  ('459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, 'en', 'Which practices keep security education useful inside an organisation?', 'The organisation''s security course was held once a year, and employees received no further material afterwards.', 'Education works when it is short, regular and practical. Find this: in the section on continuous education.'),
  ('459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, 'mk', 'Кои практики го одржуваат едукацијата за безбедност корисна во организацијата?', 'Курсот за безбедност во организацијата се одржувал еднаш годишно и вработените не добилеа друг материјал потоа.', 'Едукацијата функционира кога е кратка, редовна и практична. Каде се наоѓа: во делот за континуирана едукација.'),
  ('4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, 'sq', 'Një prind i thotë studentit se ka hapur një mesazh që i kërkonte të paguante ''një lëvere të përgjithshme'' për të marrë një bursë. Çfarë duhet bërë studenti?', 'Mesazhi erdhe nga një numër i panjohur dhe përmbante një ndarje page për të paguar me një kartë banke.', 'Ndihma qëndron te mesazhi dhe te hapat, jo te faji. Ku gjendet: te si të ndihmosh dikë pa e akuzuar.'),
  ('4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, 'en', 'A parent tells the student they opened a message asking them to pay a ''small processing fee'' to receive a scholarship. What should the student do?', 'The message came from an unknown number and included a payment page asking for a bank card.', 'The help is about the message and the steps, not about blame. Find this: in the section on helping someone without accusing them.'),
  ('4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, 'mk', 'Еден родител му кажува на ученикот дека отворил порака во која се бара да плати „мала такса“ за да добие стипендија. Што треба да направи ученикот?', 'Пораката доаѓаше од непознат број и содржеше страница за плаќање со банкарска картичка.', 'Помошта е за пораката и за чекорите, не за вината. Каде се наоѓа: во делот за помош без обвинување.'),
  ('845a8102-88b1-54de-8488-324d91f1031d'::uuid, 'sq', 'Një punonjës që raporton një email të dyshimtë duhet të ndjehet i turpëruar për ''zhurmën'' që i ka krijuar ekipit të sigurisë.', 'Gjashtë punonjës raportuan brenda një ore mesazhe të ngjashme me një temë të njëjtë.', 'Raportet janë informacion, jo zhurmë. Ku gjendet: te shpjegimi se çdo raport e bën filtrin më të mirë.'),
  ('845a8102-88b1-54de-8488-324d91f1031d'::uuid, 'en', 'An employee who reports a suspicious email should feel embarrassed about the ''noise'' they have created for the security team.', 'Six employees reported similar messages with the same subject within one hour.', 'Reports are information, not noise. Find this: in the explanation that every report improves the filter.'),
  ('845a8102-88b1-54de-8488-324d91f1031d'::uuid, 'mk', 'Вработенот што пријавил сомнежен е-мејл треба да се чувствува непријатно поради „бучавата“ што ја создал за тимот за безбедност.', 'Шест вработени пријавиле во текот на еден час слични пораки со истата тема.', 'Рапортите се информации, а не бучава. Каде се наоѓа: во објаснението дека секој рапорт го подобрува филтерот.'),
  ('a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, 'sq', 'Kur të ndihmosh dikë që ka qenë objektiv i mashtrimit, cilat janë veprimet e sakta?', 'Kolegu ka hyrë në llogarinë e punës nga telefoni i tij pasi hapi një faqe të rremë.', 'Rruga e sigurt është raportim, ndërrim fjalëkalimi dhe kontroll sesionesh. Ku gjendet: te ndihma pa e akuzuar, tri gjërat konkrete.'),
  ('a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, 'en', 'When you help someone who was targeted by a deception, which actions are correct?', 'A colleague signed in to the work account from their phone after opening a fake page.', 'The safe path is reporting, changing the password and checking the sessions. Find this: in the section on helping without accusing, the three concrete steps.'),
  ('a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, 'mk', 'Кога му помагате на некој што бил мета на измамничество, кои се точните постапки?', 'Колегата се најавил во работната сметка од својот телефон откако отворил лажна страница.', 'Безбедниот пат е пријава, промена на лозинката и проверка на сесиите. Каде се наоѓа: во делот за помош без обвинување, трите конкретни чекори.'),
  ('a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, 'sq', 'Çfarë duhet bërë i pari pasi keni klikuar një lidhje të dyshimtë?', 'Neni një punonjës në zyrë. Hapni një skedar që merrni nga një mesazh dhe faqja ngarkohet për shumë sekonda.', 'Ndarja e menjëhershme e ndalon vazhdimin e shkarkimit. Ku gjendet: te ndarja “Rruga e parë veprimesh”.'),
  ('a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, 'en', 'What should be done first after you click a suspicious link?', 'You are an employee in the office. You open a file received in a message and the page keeps loading for many seconds.', 'Immediate disconnection stops any further download. Find this: in the section “The first sequence of steps”.'),
  ('a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, 'mk', 'Што треба да се направи прво по кликнување на сомнеживата врска?', 'Вработен сте во канцеларијата. Отворате документ добиен во порака и страницата се вчитува долго.', 'Моменталното прекинување го спречува понатамушното преземање. Каде се наоѓа: во делот „Првата низа постапки“.'),
  ('3b86767b-553c-57c2-b063-c7024597e320'::uuid, 'sq', 'Cilat veprime janë të sakta pas një klikimi në lidhje mashtruese?', 'Një orë pas klikimit punonjësi ende nuk ka raportuar asgjë.', 'Të tria veprimet ruajnë mundësinë e ndërhyrjes në kohë. Ku gjendet: te “Rruga e parë veprimesh” dhe “Çfarë ndodh pas raportimit”.'),
  ('3b86767b-553c-57c2-b063-c7024597e320'::uuid, 'en', 'Which actions are correct after clicking a deceptive link?', 'An hour after the click, the employee still has not reported anything.', 'These three actions preserve the option of a timely intervention. Find this: in “The first sequence of steps” and “What happens after the report”.'),
  ('3b86767b-553c-57c2-b063-c7024597e320'::uuid, 'mk', 'Кои постапки се точни по кликнување на измамничка врска?', 'Еден час по кликот, вработениот сè уште не пријавил ништо.', 'Трите постапки го зачувуваат можноста за итна интервенција. Каде се наоѓа: во „Првата низа постапки“ и „Што се случува по пријавувањето“.'),
  ('bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, 'sq', 'Çfarë duhet të bëjë punonjësja në këtë situatë?', 'Një punonjëse hap një skedar që i erdhi me email nga një koleg dhe hyri në një faqe që kërkonte të ridërtohej për verifikim te faqja e bankës. Ajo nuk dëshiron ta thotë këtë kolegu, sepse i ka dhënë shumë punë vitin e fundit.', 'Nuk ka rëndësi kush është mashtruesi, ka rëndësi sa shpejt ndalohet shkarkimi. Ku gjendet: te “Rruga e parë veprimesh”.'),
  ('bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, 'en', 'What should the employee do in this situation?', 'An employee opens a file that arrived by email from a colleague and lands on a page that redirects to a bank page for verification. She does not want to tell that colleague, because he gave her a lot of work last year.', 'Who the deceiver is does not matter, stopping the download fast does. Find this: in “The first sequence of steps”.'),
  ('bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, 'mk', 'Што треба да направи вработената во оваа ситуација?', 'Вработена отвора документ добиен преку мејл од колега и стигнува на страница што го пренасочува на банковска страница за верификација. Таа не сака да му каже на тој колега, бидејќи минатата година му даде многу работа.', 'Не е важно кој е измамникот, важно е брзо да се запре преземањето. Каде се наоѓа: во „Првата низа постапки“.'),
  ('d4524283-7749-5b66-88c9-86941484053f'::uuid, 'sq', 'Raporti i parë i incidentit pritet të jetë i plotë dhe i verifikuar plotësisht nga vetë punonjësi.', 'Punonjësi ka gjashtë minuta për të shkruar mesazhin e parë të raportimit.', 'Mjafton një mesazh i shkurtër me tri fakte për të nisur punën. Ku gjendet: te “Si raportohet”.'),
  ('d4524283-7749-5b66-88c9-86941484053f'::uuid, 'en', 'The first incident report is expected to be complete and fully verified by the employee.', 'The employee has six minutes to write the first report message.', 'A short message with three facts is enough to start the work. Find this: in “How to report”.'),
  ('d4524283-7749-5b66-88c9-86941484053f'::uuid, 'mk', 'Првиот извештај за инцидентот се очекува да биде целосен и целосно проверен од самиот вработен.', 'Вработениот има шест минути да го напише првото известување.', 'Доста е кратка порака со три факти за да започне работата. Каде се наоѓа: во „Како се известува“.'),
  ('d5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, 'sq', 'Çfarë informacioni duhet të përfshihet në raportin e parë të incidentit?', 'Ekipi i sigurisë merr një mesazh nga një punonjës dhe duhet të vendosë çfarë të bëjë më tej.', 'Raporti i mirë është i shkurtër dhe faktor, jo i gjatë dhe i hamenduar. Ku gjendet: te “Si raportohet”.'),
  ('d5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, 'en', 'What information should the first incident report contain?', 'The security team receives a message from an employee and must decide what to do next.', 'A good report is short and factual, not long and speculative. Find this: in “How to report”.'),
  ('d5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, 'mk', 'Кои информации треба да ги содржи првиот извештај за инцидентот?', 'Тимот за безбедност добива порака од вработен и мора да одлучи што да прави понатаму.', 'Добар извештај е краток и фактолошки, а не долг и со гадање. Каде се наоѓа: во „Како се известува“.'),
  ('d0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, 'sq', 'Çfarë do të thotë rregulli i dyfishtë kur ndryshon të dhëna financiare?', 'Një furnitor dërgon email me numrin e ri të llogarisë dhe kërkon konfirmim brenda një ore.', 'Kanali i dytë e prish kontrollin e mashtruesit mbi mesazhin. Ku gjendet: te “Rregulli i dyfishtë”.'),
  ('d0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, 'en', 'What does the double-check rule mean when financial data changes?', 'A supplier sends an email with a new account number and asks for confirmation within one hour.', 'A second channel breaks the deceiver’s control of the message. Find this: in “The double-check rule”.'),
  ('d0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, 'mk', 'Што значи правилото на двојна проверка кога се менуваат финансиски податоци?', 'Добавувачот испраќа мејл со новиот број на сметката и бара потврда во рок од еден час.', 'Вториот канал ја руши контролата на измамникот над пораката. Каде се наоѓа: во „Правилото на двојна проверка“.'),
  ('7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, 'sq', 'Cilat janë shenja tipike të phishing-it në kërkesat për furnizime?', 'Një email i ri erdhi nga një furnitor me kërkesë për ndryshim të të dhënave bankare.', 'Të katër shenjat janë tipike për kërkesat mashtruese. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.'),
  ('7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, 'en', 'What are typical signs of phishing in supplier requests?', 'A new email arrived from a supplier with a request to change bank details.', 'All four signs are typical of deceptive requests. Find this: in “Phishing in contracts and supplies”.'),
  ('7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, 'mk', 'Кои се типични знаци на фишинг во барањата на добавувачите?', 'Нов мејл пристигна од добавувач со барање за промена на банковски податоци.', 'Сите четири знаци се типични за измамнички барања. Каде се наоѓа: во „Фишинг во договори и набавки“.'),
  ('70871840-b874-5122-aa7e-9a64159efafe'::uuid, 'sq', 'Çfarë duhet të bëjë menaxheri i furnizimeve para se të ndryshojë numrin e llogarisë?', 'Menaxheri i furnizimeve merr një email nga “furnitori i njohur” me kërkesë për të ndryshuar numrin e llogarisë bankare para nënshkrimit të kontratës. Afati është katër orë.', 'Verifikimi duhet të nisë nga marrëdhënia ekzistuese, jo nga emaili. Ku gjendet: te “Rregulli i dyfishtë”.'),
  ('70871840-b874-5122-aa7e-9a64159efafe'::uuid, 'en', 'What should the procurement manager do before changing the account number?', 'The procurement manager receives an email from the “known supplier” asking to change the bank account number before the contract is signed. The deadline is four hours.', 'Verification must start from the existing relationship, not from the email. Find this: in “The double-check rule”.'),
  ('70871840-b874-5122-aa7e-9a64159efafe'::uuid, 'mk', 'Што треба да направи менаџерот за набавки пред да го смени бројот на сметката?', 'Менаџерот за набавки добива мејл од „познатиот добавувач“ со барање да се смени бројот на банковска сметка пред потпишувањето на договорот. Рокот е четири часа.', 'Потврдата мора да започне од постоечкиот однос, а не од мејлот. Каде се наоѓа: во „Правилото на двојна проверка“.'),
  ('ecf6f2ef-044f-5198-a579-2eef31b06bbe'::uuid, 'sq', 'Ndryshimi i numrit të llogarisë bankare të një furnitori mund të pranohet me email nëse mesazhi vjen nga adresa e saktë e tij.', 'Adresa e shkruar në mesazh përputhet me atë të kontratës, por doma inje për lidhjen.', 'Adresa e saktë nuk e justifikon ndryshimin e llogarisë. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.'),
  ('ecf6f2ef-044f-5198-a579-2eef31b06bbe'::uuid, 'en', 'A change of the supplier''s bank account number can be accepted by email if the message comes from its correct address.', 'The address written in the message matches the one in the contract, but the link points elsewhere.', 'A correct address does not justify a change of account. Find this: in “Phishing in contracts and supplies”.'),
  ('ecf6f2ef-044f-5198-a579-2eef31b06bbe'::uuid, 'mk', 'Промената на бројот на банковска сметка на добавувачот може да се прифати по мејл ако пораката доаѓа од неговата точна адреса.', 'Адресата напишана во пораката се совпаѓа со оваа во договорот, но врската води на друго место.', 'Точната адреса не го оправдува менувањето на сметката. Каде се наоѓа: во „Фишинг во договори и набавки“.'),
  ('9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, 'sq', 'Çfarë duhet të përmbajë një raport i shkurtër i incidentit?', 'Punonjësi sapo ka zbuluar një mesazh mashtrues dhe ka vetëm pak kohë para se të shkruajë.', 'Tre fakte të shkurtra mjafton për të nisur ndërhyrjen. Ku gjendet: te “Pse kanali i raportimit ka rëndësi”.'),
  ('9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, 'en', 'What should a short incident report contain?', 'An employee has just discovered a deceptive message and has only a short time to write.', 'Three short facts are enough to start the intervention. Find this: in “Why the reporting channel matters”.'),
  ('9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, 'mk', 'Што треба да содржи краток извештај за инцидентот?', 'Вработенот штотуку открил измамничка порака и има само кратко време да напише.', 'Три кратки факти се доволни за да започне интервенцијата. Каде се наоѓа: во „Зошто е важен каналот за пријавување“.'),
  ('bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, 'sq', 'Pse trajnimi i sigurisë konsiderohet mbrojtje kryesore në organizatë?', 'Filtrimi i postës bllokon mesazhet mashtruese të njohura, por një mesazh i ri kalon çdo javë.', 'Rruga e parë nuk mund të zbulohet nga asnjë filtr. Ku gjendet: te “Trajnimi si mbrojtje, jo si detyrë”.'),
  ('bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, 'en', 'Why is security training considered a primary protection in an organisation?', 'Mail filtering blocks known deceptive messages, but a new one gets through every week.', 'The first line cannot be uncovered by any filter. Find this: in “Training as protection, not as paperwork”.'),
  ('bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, 'mk', 'Зошто обучувањето за безбедност се смета за главна заштита во организацијата?', 'Филтрирањето на пошта ги блокира познатите измамнички пораки, но нова се пробива секоја недела.', 'Првата линија не може да ја открие ниту еден филтер. Каде се наоѓа: во „Обучувањето како заштита, а не како документација“.'),
  ('02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, 'sq', 'Çfarë duhet të përmbajë një politikë e mirë e sigurisë?', 'Stafi nuk e ka parë politikën që prezantohet në një faqe të gjatë me ligjërime.', 'Politika e qartë u përgjigjet pyetjesve që i ka çdo punonjës. Ku gjendet: te “Politika e sigurisë si mjet i thjeshtë”.'),
  ('02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, 'en', 'What should a good security policy contain?', 'Staff have never seen the policy, presented as a long page of legal wording.', 'A clear policy answers the questions every employee has. Find this: in “The security policy as a simple tool”.'),
  ('02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, 'mk', 'Што треба да содржи добра политика за безбедност?', 'Персоналот никогаш не ја видел политиката, претставена како долга страница со правни формули.', 'Јасната политика им одговара на прашањата на секој вработен. Каде се наоѓа: во „Политиката за безбедност како едноставна алатка“.'),
  ('f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, 'sq', 'Çfarë vendimi është i përshtatshëm për menaxhmentin?', 'Menaxheri merr një raport me shumën e llogaritur të një phishing-i të suksesshëm: tetë orë pune të bllokuara, dhjetë orë të specialistit të jashtëm dhe verifikim i dyzet pagesave. Pyet veten ku duhet investuar.', 'Numri i matur orienton investimin te pika më e ndjeshme. Ku gjendet: te “Vendimi që merr menaxhmenti”.'),
  ('f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, 'en', 'Which decision is appropriate for management?', 'A manager receives a report with the calculated cost of a successful phishing: eight blocked working hours, ten hours of the external specialist and the verification of forty payments. They ask where to invest.', 'The measured number points the investment at the weakest spot. Find this: in “The decision management takes”.'),
  ('f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, 'mk', 'Која одлука е соодветна за менаџментот?', 'Менаџерот добива извештај со пресметаниот трошок на успешен фишинг: осум блокирани работни часа, десет часа на надворешниот специалист и проверка на четириесет плаќања. Го прашува прашањето каде да инвестира.', 'Измерениот број ја насочува инвестицијата кон најслабото место. Каде се наоѓа: во „Одлуката што го донесува менаџментот“.'),
  ('a38d6c35-7dd5-5d88-95ae-ec25435aa4b4'::uuid, 'sq', 'Matja e kostos së një incidenti shërben për të vendosur ku të investohet mbrojtja, jo për të ndëshkuar stafin.', 'Menaxhmenti diskuton buxhetin vjetor të sigurisë pas një incidenti.', 'Shuma e matur shërben për investime, jo për ndëshkime. Ku gjendet: te “Vendimi që merr menaxhmenti”.'),
  ('a38d6c35-7dd5-5d88-95ae-ec25435aa4b4'::uuid, 'en', 'Measuring the cost of an incident serves to decide where to invest in protection, not to punish the staff.', 'Management discusses the annual security budget after an incident.', 'The measured amount is used for investments, not for blame. Find this: in “The decision management takes”.'),
  ('a38d6c35-7dd5-5d88-95ae-ec25435aa4b4'::uuid, 'mk', 'Мерењето на трошотот на инцидентот служи за одлучување каде да се инвестира во заштита, а не за казнување на персоналот.', 'Менаџментот го разговара годишниот буџет за безбедност по инцидентот.', 'Измерениот износ се користи за инвестиции, не за вина. Каде се наоѓа: во „Одлуката што го донесува менаџментот“.'),
  ('0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, 'sq', 'Cilët janë elementet e një trajnimi efektiv të sigurisë?', 'Menaxheri planifikon ciklin e radhës të trajnimit të sigurisë për ekipin.', 'Trajnimi efektiv është praktikë e shkurtër dhe e përsëritur. Ku gjendet: te “Trajnimi si mbrojtje, jo si detyrë”.'),
  ('0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, 'en', 'What are the elements of effective security training?', 'A manager is planning the next round of security training for the team.', 'Effective training is short, repeated practice. Find this: in “Training as protection, not as paperwork”.'),
  ('0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, 'mk', 'Кои се елементите на ефективното обучување за безбедност?', 'Менаџерот го планира следниот круг обучување за безбедност за тимот.', 'Ефективното обучување е кратка, повторена вежба. Каде се наоѓа: во „Обучувањето како заштита, а не како документација“.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- --------------------------------------------------------------- quiz_options
insert into public.quiz_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('751e4d58-0353-5153-9c70-50f069c38bed'::uuid, '22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, true, 1),
  ('f229d91a-400a-5c12-8c08-f5fdd7bebd01'::uuid, '22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, false, 2),
  ('69a69dee-16b7-54d9-9a63-71830c1ce120'::uuid, '22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, false, 3),
  ('4d863d2a-1d19-594b-ba51-231c8feed284'::uuid, '22d507b8-31ce-567b-927e-a5b7df5d402a'::uuid, false, 4),
  ('1f9f9348-898a-522d-8ae2-71dd576aa4c6'::uuid, '977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, true, 1),
  ('0e48c4c1-5367-5bef-a5d3-46413389ace6'::uuid, '977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, true, 2),
  ('f0eb12ba-6570-5ec4-8f63-6c4e5753c1b8'::uuid, '977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, true, 3),
  ('482d3b6e-f33b-55ba-8ce6-3f9701c58aea'::uuid, '977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, true, 4),
  ('19e56116-bba3-5a21-8671-68e6c28ad61b'::uuid, '977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, false, 5),
  ('6644551b-f3bb-5396-bf54-2b7e82edf610'::uuid, '977b1c8a-29a6-5932-bea6-339b3a96d7de'::uuid, false, 6),
  ('b70c19db-74da-5a8e-8dd5-3c419b417083'::uuid, '0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, true, 1),
  ('12a85815-3210-5f56-ae4e-eb671f3d821d'::uuid, '0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, false, 2),
  ('896769d0-d276-5a35-a5a6-b0cb769f618c'::uuid, '0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, false, 3),
  ('bb60fe3d-93f9-5c7c-9c7f-fe937aa495bf'::uuid, '0e2ebb1e-2168-5a56-a710-fb4dab7301a2'::uuid, false, 4),
  ('e3f48493-67d7-52e7-a8b1-527b98bc2da2'::uuid, '6b12c801-4afa-5887-b863-38a64ad204c9'::uuid, false, 1),
  ('a2cc4eb4-d54a-586e-8146-edb0f1caa5c5'::uuid, '6b12c801-4afa-5887-b863-38a64ad204c9'::uuid, true, 2),
  ('46ce0159-8edc-51a5-a0eb-14cb53ecefbc'::uuid, '5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, true, 1),
  ('63d5fb44-4273-5af2-acc7-36b7b25d6982'::uuid, '5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, false, 2),
  ('7f19dbb3-baa6-5c2b-a641-803f4f67f016'::uuid, '5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, false, 3),
  ('b93f2a68-9202-5bb1-9b79-39e99c314457'::uuid, '5f4f241f-62bb-5202-91c6-575e644cb88c'::uuid, false, 4),
  ('500dc332-b2d0-5d3e-a6b3-20f81b086a39'::uuid, 'b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, true, 1),
  ('db199cc9-6c9c-5130-90d2-85c66807d29d'::uuid, 'b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, false, 2),
  ('9f7af9cb-cb99-5b4c-afd0-8541da3bd0f3'::uuid, 'b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, false, 3),
  ('f2f89f29-731c-53ea-9494-07e12ae54a15'::uuid, 'b0df1229-396b-5614-b6ac-f819b9ac8f2a'::uuid, false, 4),
  ('70e31c23-f057-521c-9385-041b0b8e7c71'::uuid, 'b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, true, 1),
  ('d4680ba8-f97c-5ff9-96e3-81a18da511e7'::uuid, 'b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, true, 2),
  ('f75e774e-5cad-5ea1-9eb7-80caf1df65c8'::uuid, 'b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, true, 3),
  ('d804122c-4052-59da-8b79-b88072879f36'::uuid, 'b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, false, 4),
  ('de5c327c-5573-5c23-9009-79a7cd91314c'::uuid, 'b4dd5dd7-c9e7-55db-8e82-028a8b40096a'::uuid, false, 5),
  ('7284c211-1e09-557f-adea-59df95074549'::uuid, '868db36e-7268-5228-8745-b506c3b6de26'::uuid, true, 1),
  ('21687823-3680-5775-9196-d2e25c8dcd06'::uuid, '868db36e-7268-5228-8745-b506c3b6de26'::uuid, false, 2),
  ('4d623290-076b-5420-b7b5-80f589b129e3'::uuid, '868db36e-7268-5228-8745-b506c3b6de26'::uuid, false, 3),
  ('f169088d-335b-5531-bf5b-6860f3fb2447'::uuid, '868db36e-7268-5228-8745-b506c3b6de26'::uuid, false, 4),
  ('716b5e02-2a5e-51b8-a3ec-35c9a3255534'::uuid, 'fe4c9f4b-b65b-5b2d-afd1-3b556f639c71'::uuid, false, 1),
  ('3e2234f4-1ad3-54be-9255-914d7f33992c'::uuid, 'fe4c9f4b-b65b-5b2d-afd1-3b556f639c71'::uuid, true, 2),
  ('96aba790-3a1e-5388-b870-7cb6b420099b'::uuid, '04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, true, 1),
  ('c00075ab-a7f3-5c3e-a806-75a0c04e1e9d'::uuid, '04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, false, 2),
  ('70f876c7-ca6c-5ebf-bb61-2a94018247b4'::uuid, '04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, false, 3),
  ('0a14640e-4544-5810-bfc5-89f2dd2e52bf'::uuid, '04b997a3-1270-5fee-a967-f1b653fa3523'::uuid, false, 4),
  ('edd5c9b5-f662-5fe4-93c8-70b56605fcba'::uuid, 'b607119f-a39c-5d58-84cf-612918c07fed'::uuid, true, 1),
  ('024d1984-369e-5482-8cd3-572892275e60'::uuid, 'b607119f-a39c-5d58-84cf-612918c07fed'::uuid, false, 2),
  ('cebe871c-487b-51bc-ad33-751fdf9fb9a7'::uuid, 'b607119f-a39c-5d58-84cf-612918c07fed'::uuid, false, 3),
  ('e1000140-db1d-52cb-a107-b18042e1d5c6'::uuid, 'b607119f-a39c-5d58-84cf-612918c07fed'::uuid, false, 4),
  ('a43c49bc-aa60-5b15-a967-8ed11a5db117'::uuid, 'd590b097-432b-5164-b70b-2dea59b3aed6'::uuid, true, 1),
  ('53c049f5-ef70-592e-8bb5-7558eed047db'::uuid, 'd590b097-432b-5164-b70b-2dea59b3aed6'::uuid, true, 2),
  ('a83a248c-021f-5652-a11b-b9c4a7fc5d67'::uuid, 'd590b097-432b-5164-b70b-2dea59b3aed6'::uuid, true, 3),
  ('975eef48-548a-5c2e-b8cb-f24eb34a3f9b'::uuid, 'd590b097-432b-5164-b70b-2dea59b3aed6'::uuid, false, 4),
  ('c95c1d46-32d1-510e-857c-726960bbbd4c'::uuid, 'd590b097-432b-5164-b70b-2dea59b3aed6'::uuid, false, 5),
  ('4b226735-68bb-5787-8b22-362789dd27ab'::uuid, '36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, true, 1),
  ('71002199-d3a7-582f-9a70-ba8122f572c1'::uuid, '36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, false, 2),
  ('8f7f44ad-ce5e-5450-8670-5840604569cd'::uuid, '36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, false, 3),
  ('bcbb4e50-43fc-5ebf-afd3-2eaa23fc1213'::uuid, '36f4f59c-a3ef-56a4-b14a-cd8f3ab918d9'::uuid, false, 4),
  ('5d6d37ab-7c8d-5221-95cb-fdb8777fa23f'::uuid, '40e11946-3968-5cff-b402-e6a2b265172f'::uuid, false, 1),
  ('dedc52e8-a8fe-5ef2-8e46-1550ecd05be6'::uuid, '40e11946-3968-5cff-b402-e6a2b265172f'::uuid, true, 2),
  ('69110df8-2de8-53b2-be65-e7d3eb1af1f9'::uuid, '579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, true, 1),
  ('49b99e29-43dc-5f45-b2c3-717531d0e0ac'::uuid, '579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, false, 2),
  ('8660b126-8b5f-584f-a797-55ce7ecb4185'::uuid, '579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, false, 3),
  ('6f9d6280-d0c5-56b3-9d32-ec0a0a4e75bf'::uuid, '579ab388-26bc-5e46-9c3d-42aa71f85299'::uuid, false, 4),
  ('bc146622-d18d-55a3-b059-ef9d48b2443a'::uuid, 'b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, true, 1),
  ('0c7d06cb-4afe-5ac9-8814-8c0daa4a88cc'::uuid, 'b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, false, 2),
  ('6c438b5c-2496-5c35-9426-4f1c72cb47f6'::uuid, 'b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, false, 3),
  ('0bc94a82-ee5c-50f1-aa5c-6961d090b117'::uuid, 'b27e23cc-a921-5b0b-8c32-e318327fb0e9'::uuid, false, 4),
  ('959246e9-f861-5193-9330-3758f3904de4'::uuid, '1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, true, 1),
  ('3af9227b-f6fe-5742-85e0-1262ce3e1129'::uuid, '1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, true, 2),
  ('ffb78277-a880-530a-a8b6-f1673ced5719'::uuid, '1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, false, 3),
  ('f9012ed9-d078-5f35-9e8f-8ced5e7c7901'::uuid, '1d1372c4-7d78-5143-9d0b-4058f373f99d'::uuid, false, 4),
  ('8e5f679f-56f3-54d1-9c0e-2014b39b9be3'::uuid, '5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, true, 1),
  ('d04d15b6-1f68-57cd-80f5-4db994e4fa9e'::uuid, '5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, false, 2),
  ('b8debf8b-7497-50ab-9345-205df27dfd41'::uuid, '5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, false, 3),
  ('3f166d67-959c-597b-94d4-23816b19a904'::uuid, '5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, false, 4),
  ('348d1871-d301-5099-b25a-052905f7f36e'::uuid, '5cea3d61-6ef6-55df-92b2-b4140d46518b'::uuid, false, 5),
  ('1b6caff1-d851-5d4f-b59d-faf4c72cfc32'::uuid, 'ccf74447-d3ab-5bb8-afd5-9a5972d96f38'::uuid, false, 1),
  ('05298f92-2d57-5931-8610-6149a9b06e20'::uuid, 'ccf74447-d3ab-5bb8-afd5-9a5972d96f38'::uuid, true, 2),
  ('05c7f563-253a-5d3c-a6f2-1ba842445589'::uuid, '504a8ed2-528c-573b-9445-39ee4df91631'::uuid, true, 1),
  ('f6eb6a3e-9021-5723-8c81-f61fff56a8b9'::uuid, '504a8ed2-528c-573b-9445-39ee4df91631'::uuid, false, 2),
  ('0f5dac3e-58d3-507e-8fe3-c01af2119941'::uuid, '504a8ed2-528c-573b-9445-39ee4df91631'::uuid, false, 3),
  ('781edf0c-c434-5939-9851-df5f94f6ad24'::uuid, 'c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, true, 1),
  ('7cd5dbf6-da0e-52d4-8d90-a9d135767733'::uuid, 'c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, false, 2),
  ('4bc5fa0a-818d-5cea-b04d-f69bb05bdad8'::uuid, 'c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, false, 3),
  ('d82d8072-e512-52b7-8134-f80b9c768d70'::uuid, 'c02ecc7d-def8-5afc-b6d3-6f55884ea019'::uuid, false, 4),
  ('06bc11e0-c375-5b8f-bcf0-d11f39574627'::uuid, '225b5755-03f3-5719-9748-672092e84314'::uuid, true, 1),
  ('581a97ea-7cce-50fb-abaa-6c2244d621e6'::uuid, '225b5755-03f3-5719-9748-672092e84314'::uuid, true, 2),
  ('1b4c0bfe-eced-54e0-9dc9-1b9688865744'::uuid, '225b5755-03f3-5719-9748-672092e84314'::uuid, true, 3),
  ('6d1ae631-578c-5cfb-87c9-e496d108800d'::uuid, '225b5755-03f3-5719-9748-672092e84314'::uuid, false, 4),
  ('fc83c0a1-f953-5068-a2bd-2365ebb20c8b'::uuid, '225b5755-03f3-5719-9748-672092e84314'::uuid, false, 5),
  ('3f74d17d-282c-5f4c-8144-558cfe3bee7e'::uuid, 'eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, true, 1),
  ('f0c3faa1-c9bd-5339-81cc-8ea0c666d6e5'::uuid, 'eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, false, 2),
  ('2cf54886-dad7-5c9e-966e-d073210e589f'::uuid, 'eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, false, 3),
  ('6451d9b8-5649-578f-ae36-301db45b5e75'::uuid, 'eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, false, 4),
  ('17b798c8-2e7b-5f84-9525-5ba0e3f6cd30'::uuid, 'eeb9fb57-b9bc-59b0-ac63-4ec721ccbfc8'::uuid, false, 5),
  ('93882e96-3729-5f23-abb0-9ce8a8ae4b83'::uuid, 'f4b111da-55d7-5754-b4e9-a010a024db96'::uuid, false, 1),
  ('af0eb8f6-aa32-5966-9414-9acee37e96a5'::uuid, 'f4b111da-55d7-5754-b4e9-a010a024db96'::uuid, true, 2),
  ('a8ef4be0-17ed-5485-be6b-5fc51305280a'::uuid, 'c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, true, 1),
  ('f802a2af-3c9f-5c75-be2d-dd3823090c44'::uuid, 'c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, true, 2),
  ('d2d3ef7d-5021-5d55-b1aa-f3ec8a42f8ee'::uuid, 'c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, false, 3),
  ('76245324-ffb0-5ae3-86bd-d4120a5b61fc'::uuid, 'c7a04114-06aa-5229-badf-1a611f039c9e'::uuid, false, 4),
  ('7c223b96-c765-52df-b6e3-65fd51809342'::uuid, '82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, true, 1),
  ('56fb1a4a-7f86-52f3-b29f-bfef7d9ab824'::uuid, '82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, false, 2),
  ('73ded69e-5af9-5306-8a81-57a03a730549'::uuid, '82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, false, 3),
  ('a70a7b87-ba7e-5a57-8836-ed01a5b33af5'::uuid, '82dfe83d-377a-5b19-afe9-57fcb6f2138a'::uuid, false, 4),
  ('114e53ed-f3bb-53e5-8d0f-b8dbd0dedfbb'::uuid, '8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, true, 1),
  ('3b330e9e-fbf4-5988-942b-19935a8cd687'::uuid, '8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, true, 2),
  ('0ec28330-6951-5355-bf22-7464a4b9c6c7'::uuid, '8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, false, 3),
  ('e2fbcb98-59a9-5785-9f0b-f7e4d5b20da7'::uuid, '8e2a498d-e842-5583-a66b-9ab63d4182c0'::uuid, false, 4),
  ('aef8091b-619d-5d47-9457-e4860bce3787'::uuid, '2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, true, 1),
  ('633e96de-ebc0-5b0c-a7c9-57ea605adefe'::uuid, '2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, false, 2),
  ('56bf2793-0d8e-5bd7-837a-64da6c461c5b'::uuid, '2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, false, 3),
  ('b97ca443-2d5c-5586-9833-66e644654ebb'::uuid, '2ede8801-1bf7-5114-8aad-b9a236446017'::uuid, false, 4),
  ('ba103ea9-4ced-51de-a15f-4d35a33f173a'::uuid, '7358eab0-e905-5e06-8d55-f42ba44f8c3d'::uuid, false, 1),
  ('0aedde04-5cc6-5f3e-bd87-303a8a8214ba'::uuid, '7358eab0-e905-5e06-8d55-f42ba44f8c3d'::uuid, true, 2),
  ('198d6694-4bba-505d-bae2-0110a8a115ca'::uuid, 'e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, true, 1),
  ('962a76b7-1727-5b48-8810-da9a30a1c69c'::uuid, 'e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, false, 2),
  ('b9e99216-20b6-5606-b747-ba4a04b9f174'::uuid, 'e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, false, 3),
  ('c38c5e8b-3fd5-52e7-b867-e86c9784ba65'::uuid, 'e2dd656b-5b82-58df-afea-d3de1ebddc62'::uuid, false, 4),
  ('65c17916-ec46-590a-a04f-0116b6dd6ff8'::uuid, '8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, false, 1),
  ('b6f0a744-4faf-5b0e-a18c-6e3f0be55f6b'::uuid, '8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, true, 2),
  ('4cb8466a-49bd-5876-9bf3-8042d27ad7cb'::uuid, '8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, false, 3),
  ('03d2c076-64ab-5593-8370-1a7dec96cea8'::uuid, '8f1daadf-491a-5fc4-8e3b-2828fbf27de9'::uuid, false, 4),
  ('99c2f6ce-a94d-525c-8162-7aa4397370ba'::uuid, '18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, true, 1),
  ('60b54b99-02d0-514e-ba9b-a27143bba534'::uuid, '18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, true, 2),
  ('94ecea1a-662b-513f-802b-853312976891'::uuid, '18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, false, 3),
  ('d4cc9a7b-ee7f-5873-8bec-70b33d2d4ef5'::uuid, '18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, false, 4),
  ('e11dbc46-cd96-5cb8-a5f2-50a19b1bdcd0'::uuid, '18d17d03-dc2c-514d-82d7-07ad21ec70ae'::uuid, true, 5),
  ('2150a9fc-98c9-5ea2-873f-505a2f79ad1d'::uuid, 'd580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, false, 1),
  ('478daf81-aced-59b5-afd6-d9ada1664f12'::uuid, 'd580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, true, 2),
  ('f036f27a-1da4-5e4f-9ffa-643e2074256a'::uuid, 'd580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, false, 3),
  ('a7f431e4-f4e4-5d81-8c25-14e2a8acc74a'::uuid, 'd580c2fd-f90c-583e-b9c9-816c8953a22b'::uuid, false, 4),
  ('c03e5134-e2ba-5689-9789-e1364bdf0390'::uuid, '1511e195-276a-5b55-9596-49740bd751ec'::uuid, true, 1),
  ('79cdf5aa-bc26-5a1d-9283-80c77eacb6d3'::uuid, '1511e195-276a-5b55-9596-49740bd751ec'::uuid, false, 2),
  ('584a55e1-910f-5211-bb8d-8c802897c967'::uuid, 'fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, true, 1),
  ('3859ef07-83c9-5d57-baad-bf52c3109fec'::uuid, 'fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, false, 2),
  ('89069aed-c663-5cd0-840d-253bc4bb73cb'::uuid, 'fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, true, 3),
  ('81b904a4-1b60-512e-9226-652499d85f64'::uuid, 'fdfabcc2-8ba0-54aa-ac5d-3a8ada17624d'::uuid, false, 4),
  ('16aa27ed-4bf1-5ad7-adb4-2af6cc9f3c52'::uuid, 'f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, false, 1),
  ('d1490c4c-9a60-5758-a57b-415dcfcf11d0'::uuid, 'f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, true, 2),
  ('6b16d0b7-f741-5078-9598-24a82555646d'::uuid, 'f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, false, 3),
  ('35a6c27c-a69a-516d-86f9-57cb1825bd5a'::uuid, 'f398b1db-6abd-5fd2-939a-4f4ec0208c2b'::uuid, false, 4),
  ('148b1bd2-4cc0-5032-b3f8-1df047e56592'::uuid, 'f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, true, 1),
  ('e5ce234b-644b-51dd-a880-d9a7aab1ec86'::uuid, 'f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, true, 2),
  ('92412471-e3d9-50ec-897b-c6f7e96cea85'::uuid, 'f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, false, 3),
  ('f626db1e-07f7-5766-9c69-304788108fed'::uuid, 'f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, false, 4),
  ('2623bdb7-c310-5a20-91ed-87168a57ab13'::uuid, 'f27372ae-f3ca-5207-92d2-0893b3fbd90b'::uuid, true, 5),
  ('0e065083-6dcb-5608-8a98-41e137995a8d'::uuid, '2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, false, 1),
  ('f6ba5b2e-b0e8-5bde-b631-e13ce5be51d7'::uuid, '2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, false, 2),
  ('4279bc16-58a1-5770-8d78-51b26e2fae66'::uuid, '2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, true, 3),
  ('77a93280-d33b-5f9e-9b18-bf8d0f508faf'::uuid, '2c53a1f8-149d-5534-8f8c-f07c579dd071'::uuid, false, 4),
  ('42376996-78e9-51e7-a053-5a1ab4699653'::uuid, 'c37b54f5-9e25-5c69-9b13-8201fe8a0f80'::uuid, false, 1),
  ('e4592549-bd11-5ee7-86d0-ac459ac0e64c'::uuid, 'c37b54f5-9e25-5c69-9b13-8201fe8a0f80'::uuid, true, 2),
  ('2907fbf7-f145-51b6-ac5c-007bba41287a'::uuid, '48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, false, 1),
  ('c7162bc7-bc2e-5a82-af2f-9c0dc7ebbbd4'::uuid, '48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, true, 2),
  ('5db2dd81-d299-525d-9611-3f4d09fec511'::uuid, '48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, false, 3),
  ('07bcd8b8-3928-5adf-be56-d225bef15cd3'::uuid, '48b1d2a9-79c8-5ccf-8b89-08adf5df7d47'::uuid, false, 4),
  ('007c3794-2f19-5387-8afe-e2238b33e6ef'::uuid, '9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, false, 1),
  ('f0a0568c-c7ec-556c-b1f3-74b4763e3f45'::uuid, '9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, true, 2),
  ('0a509a3c-b491-55fa-a976-fd938aff49f2'::uuid, '9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, false, 3),
  ('3deae002-ec3a-5236-8283-a4f80b5e9c96'::uuid, '9272eaa8-23b3-5980-8486-17d1d5714e0b'::uuid, false, 4),
  ('7a2322db-873e-5818-8199-838ded00c909'::uuid, '459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, true, 1),
  ('9c00fa51-33b6-5953-91a1-b1e13c8d619c'::uuid, '459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, true, 2),
  ('0ecf809b-9712-5839-9642-02fecd1813c9'::uuid, '459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, false, 3),
  ('39f2cd93-79d8-58b8-a0de-555a06ed3c3c'::uuid, '459bac33-82fe-5de3-b73f-9b45dd998c08'::uuid, true, 4),
  ('7b96dc96-7023-5cba-9bfc-c2241a13d84e'::uuid, '4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, false, 1),
  ('bd6da0f0-bbee-5f2f-8f53-a2ae0610866c'::uuid, '4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, false, 2),
  ('888eebdc-38db-57f0-b837-ad1242b4f827'::uuid, '4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, true, 3),
  ('1bfd7049-267d-586b-b4a2-3b3884632e59'::uuid, '4e2b00f2-8f03-54cb-bf1e-0ddc02b6c0ea'::uuid, false, 4),
  ('aa37a30e-ba11-58fc-92eb-e4e83ae1d5d3'::uuid, '845a8102-88b1-54de-8488-324d91f1031d'::uuid, false, 1),
  ('7efae73a-96eb-5021-be74-7bb42109b440'::uuid, '845a8102-88b1-54de-8488-324d91f1031d'::uuid, true, 2),
  ('8f03d194-13ee-5538-bf52-75721ff48a2b'::uuid, 'a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, true, 1),
  ('dfac0956-0b5b-5b98-9f72-2e3364c93e6d'::uuid, 'a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, true, 2),
  ('20cd93d6-60c0-54e9-9a03-9b8de74c4fc8'::uuid, 'a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, false, 3),
  ('1621487b-a6a1-5206-8823-7c7af2d9ed91'::uuid, 'a8155a61-d0e2-53e1-a432-bb588d1192a2'::uuid, true, 4),
  ('f297b19c-ed1b-54df-bd62-213d69a83b5a'::uuid, 'a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, true, 1),
  ('8db75762-c1b3-539d-ad29-5cfd3923bcc5'::uuid, 'a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, false, 2),
  ('d40a2310-7a02-5e6b-a90b-32a1b4ff6135'::uuid, 'a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, false, 3),
  ('58299880-ef8b-5621-8754-e45225a22fb1'::uuid, 'a7a5670c-1919-5fcd-81c3-ba850b356ff3'::uuid, false, 4),
  ('679ed054-0fc5-5e7a-b56b-c1581ba43b4c'::uuid, '3b86767b-553c-57c2-b063-c7024597e320'::uuid, true, 1),
  ('03e8f709-3c35-5d98-a56b-c53de2f13e7b'::uuid, '3b86767b-553c-57c2-b063-c7024597e320'::uuid, true, 2),
  ('c772610f-c533-58ae-a5ec-dfc8f617874a'::uuid, '3b86767b-553c-57c2-b063-c7024597e320'::uuid, true, 3),
  ('0ef56410-c797-5538-a428-14185451be35'::uuid, '3b86767b-553c-57c2-b063-c7024597e320'::uuid, false, 4),
  ('878fdf75-e431-5d63-8330-1e208a2c3bc6'::uuid, '3b86767b-553c-57c2-b063-c7024597e320'::uuid, false, 5),
  ('80320c1f-eaf3-5455-8708-6e69025d65d4'::uuid, 'bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, true, 1),
  ('65875671-e4ee-50a5-85cc-562d0113b183'::uuid, 'bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, false, 2),
  ('a37225bd-dd72-5200-b054-b364a6697c4d'::uuid, 'bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, false, 3),
  ('bf93b83f-9896-5b6d-8d05-a1ee05b7ae82'::uuid, 'bad10e34-fe1c-5b24-807f-a14e7437e13a'::uuid, false, 4),
  ('d42eeb02-39f0-5611-af7f-4b80fcce486b'::uuid, 'd4524283-7749-5b66-88c9-86941484053f'::uuid, false, 1),
  ('1eb42ef0-b352-56bc-afdd-2d3d7bc1470c'::uuid, 'd4524283-7749-5b66-88c9-86941484053f'::uuid, true, 2),
  ('5819724b-ba85-54ba-ad9e-ac7151def280'::uuid, 'd5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, true, 1),
  ('d94edd9f-b4c5-58ce-8087-6c1ea8f9e3c6'::uuid, 'd5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, true, 2),
  ('d4af9f9b-a5d7-5f54-a929-efb8b6a7d7ce'::uuid, 'd5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, true, 3),
  ('4b53f064-fd06-5162-921f-9e6ffe48ebd0'::uuid, 'd5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, false, 4),
  ('aa35a7d0-7d69-5bce-920a-6623bd514a2b'::uuid, 'd5e27869-7585-5723-979c-2c5dd95afbfd'::uuid, false, 5),
  ('0278aac6-fb1f-50f5-9f14-ea42dd6e5914'::uuid, 'd0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, true, 1),
  ('cdf7f070-1b31-5248-908f-a30a8f58c615'::uuid, 'd0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, false, 2),
  ('542d6269-e10f-5fbf-909d-5674bffea244'::uuid, 'd0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, false, 3),
  ('cdc350d0-e0a2-5229-b5b4-0eaa3db1de6e'::uuid, 'd0d58cb8-8392-5c9c-9011-5ecf074a21e5'::uuid, false, 4),
  ('1bc414ed-4dcd-57fe-8291-82803ff8968f'::uuid, '7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, true, 1),
  ('67911942-545b-5a83-a37f-9729fa355a72'::uuid, '7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, true, 2),
  ('b331025e-9635-5249-bb9e-2c25572d4756'::uuid, '7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, true, 3),
  ('7731d2c0-e24f-5269-b6fd-7b4789e92516'::uuid, '7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, true, 4),
  ('49b55906-5bb1-5dfc-91ee-4f8f916785d2'::uuid, '7b893936-07b4-50f5-a9f0-4bd9b255d0c5'::uuid, false, 5),
  ('3bf481a8-ef96-5fa0-a59c-978927137b2c'::uuid, '70871840-b874-5122-aa7e-9a64159efafe'::uuid, true, 1),
  ('0a6c9f18-d899-5f23-a518-c50aa8ca906e'::uuid, '70871840-b874-5122-aa7e-9a64159efafe'::uuid, false, 2),
  ('6350f488-ed64-5fa2-856e-1c77e1b9f4f0'::uuid, '70871840-b874-5122-aa7e-9a64159efafe'::uuid, false, 3),
  ('dbc18dd0-2038-570b-99b5-dd2bda4bc051'::uuid, '70871840-b874-5122-aa7e-9a64159efafe'::uuid, false, 4),
  ('1b0bd9c9-896b-58b6-b24c-e5721fec6510'::uuid, 'ecf6f2ef-044f-5198-a579-2eef31b06bbe'::uuid, false, 1),
  ('7ef40758-1a7b-5f84-afe0-9c2b8dd0666b'::uuid, 'ecf6f2ef-044f-5198-a579-2eef31b06bbe'::uuid, true, 2),
  ('b17a1def-7b82-57e9-978a-d08987319046'::uuid, '9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, true, 1),
  ('89f5020a-2efa-52c8-8c7c-1378dfa84019'::uuid, '9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, true, 2),
  ('fd11921d-6889-54f1-94ad-d21fbf2a6c44'::uuid, '9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, true, 3),
  ('9751264b-9ff3-58d2-8993-41d47dfb7206'::uuid, '9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, false, 4),
  ('1cf063ef-0739-5900-aa31-480864a2b70a'::uuid, '9c0cc214-a007-5a75-8662-5cfaab2e1001'::uuid, false, 5),
  ('4e6542f6-7696-5635-aed0-cb3484cbd3f8'::uuid, 'bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, true, 1),
  ('a2c0b291-9103-56fc-be60-577da20d9802'::uuid, 'bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, false, 2),
  ('f81659bc-1a60-5616-ba3a-521c5627d4f8'::uuid, 'bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, false, 3),
  ('e3bac3cf-eaba-5a35-9854-b25656718ec0'::uuid, 'bbaa6755-f2c0-5a1a-b434-f3f3a1df22a8'::uuid, false, 4),
  ('4a6a74c6-e09a-58f2-a111-d4f71c47cd68'::uuid, '02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, true, 1),
  ('2036a7e9-6fc3-57bc-8e17-58f8148bc466'::uuid, '02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, true, 2),
  ('d07bda35-959b-5dce-94c8-1e1cfa267854'::uuid, '02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, true, 3),
  ('b9cd361a-006a-5901-b72d-7e5ceece68dd'::uuid, '02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, false, 4),
  ('fddb0c06-04a7-56c6-b7ff-5c52516b221b'::uuid, '02842d84-2478-5bc5-b13f-c0ba21f30170'::uuid, false, 5),
  ('20026dbb-3bdc-5f97-a281-b119f87f4984'::uuid, 'f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, true, 1),
  ('5ef402b2-48b2-51a7-afcc-955e8dee04b0'::uuid, 'f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, false, 2),
  ('d2626b72-ec96-5f3f-bd95-7ecd3854ac6d'::uuid, 'f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, false, 3),
  ('73044298-2ba3-5549-bfdd-34be084bce94'::uuid, 'f5c4d693-f1b2-5a28-a30e-3bbe4698fdcb'::uuid, false, 4),
  ('0dafbafe-46ca-57ca-8491-a2ae25668ee9'::uuid, 'a38d6c35-7dd5-5d88-95ae-ec25435aa4b4'::uuid, true, 1),
  ('612286f9-6d7d-5e0d-b72d-168d6248f9a5'::uuid, 'a38d6c35-7dd5-5d88-95ae-ec25435aa4b4'::uuid, false, 2),
  ('4f7947f7-c1a7-581e-871a-56ba8de81328'::uuid, '0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, true, 1),
  ('fccae75e-1683-5582-9889-164306591ce0'::uuid, '0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, true, 2),
  ('36a64e00-d276-5e4b-866a-bc6a891bc3e8'::uuid, '0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, true, 3),
  ('cf563656-9fb6-5fbe-be51-53761b7e8129'::uuid, '0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, false, 4),
  ('44f95fad-55b5-5659-81da-065298a43b47'::uuid, '0502f3bb-6f97-594f-ab0c-ebda64409c81'::uuid, false, 5)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- quiz_option_translations
insert into public.quiz_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('751e4d58-0353-5153-9c70-50f069c38bed'::uuid, 'sq', 'Domeni i vërtetë pas simbolit @, i lexuar nga e majta në të djathtë'),
  ('751e4d58-0353-5153-9c70-50f069c38bed'::uuid, 'en', 'The real domain after the @ symbol, read from left to right'),
  ('751e4d58-0353-5153-9c70-50f069c38bed'::uuid, 'mk', 'Вистинскиот домен по знакот @, прочитан одлево надесно'),
  ('f229d91a-400a-5c12-8c08-f5fdd7bebd01'::uuid, 'sq', 'Logoja që shfaqet në krye të mesazhit'),
  ('f229d91a-400a-5c12-8c08-f5fdd7bebd01'::uuid, 'en', 'The logo shown at the top of the message'),
  ('f229d91a-400a-5c12-8c08-f5fdd7bebd01'::uuid, 'mk', 'Логото што се прикажува на врвот на пораката'),
  ('69a69dee-16b7-54d9-9a63-71830c1ce120'::uuid, 'sq', 'Emri i dërguesit që shkruhet para simbolit @'),
  ('69a69dee-16b7-54d9-9a63-71830c1ce120'::uuid, 'en', 'The sender''s name written before the @ symbol'),
  ('69a69dee-16b7-54d9-9a63-71830c1ce120'::uuid, 'mk', 'Името на испратениот што се пишува пред знакот @'),
  ('4d863d2a-1d19-594b-ba51-231c8feed284'::uuid, 'sq', 'Ngjyra dhe fonti i tekstit të mesazhit'),
  ('4d863d2a-1d19-594b-ba51-231c8feed284'::uuid, 'en', 'The colour and font of the message text'),
  ('4d863d2a-1d19-594b-ba51-231c8feed284'::uuid, 'mk', 'Бојата и фонтот на текстот на пораката'),
  ('1f9f9348-898a-522d-8ae2-71dd576aa4c6'::uuid, 'sq', 'Domeni që i ngjan emrit të institucionit, por nuk është i saktë'),
  ('1f9f9348-898a-522d-8ae2-71dd576aa4c6'::uuid, 'en', 'A domain that resembles the institution''s name but is not it'),
  ('1f9f9348-898a-522d-8ae2-71dd576aa4c6'::uuid, 'mk', 'Домен што личи на името на институцијата, но не е тоа'),
  ('0e48c4c1-5367-5bef-a5d3-46413389ace6'::uuid, 'sq', 'Afat i shkurtër që kërkon veprim brenda pak orësh'),
  ('0e48c4c1-5367-5bef-a5d3-46413389ace6'::uuid, 'en', 'A short deadline that demands action within a few hours'),
  ('0e48c4c1-5367-5bef-a5d3-46413389ace6'::uuid, 'mk', 'Краток рок што бара дејство во неколку часа'),
  ('f0eb12ba-6570-5ec4-8f63-6c4e5753c1b8'::uuid, 'sq', 'Kërkesë për fjalëkalim, PIN ose kod që vjen me mesazh'),
  ('f0eb12ba-6570-5ec4-8f63-6c4e5753c1b8'::uuid, 'en', 'A request for a password, a PIN or a code sent by message'),
  ('f0eb12ba-6570-5ec4-8f63-6c4e5753c1b8'::uuid, 'mk', 'Барање за лозинка, PIN или код добиен по порака'),
  ('482d3b6e-f33b-55ba-8ce6-3f9701c58aea'::uuid, 'sq', 'Lidhje ku teksti i shfaqur nuk përputhet me adresën reale'),
  ('482d3b6e-f33b-55ba-8ce6-3f9701c58aea'::uuid, 'en', 'A link where the visible text does not match the real address'),
  ('482d3b6e-f33b-55ba-8ce6-3f9701c58aea'::uuid, 'mk', 'Линк каде прикажаниот текст не се совпаѓа со вистинската адреса'),
  ('19e56116-bba3-5a21-8671-68e6c28ad61b'::uuid, 'sq', 'Logoja e saktë e institucionit në krye të mesazhit'),
  ('19e56116-bba3-5a21-8671-68e6c28ad61b'::uuid, 'en', 'The exact logo of the institution at the top of the message'),
  ('19e56116-bba3-5a21-8671-68e6c28ad61b'::uuid, 'mk', 'Точното лого на институцијата на врвот на пораката'),
  ('6644551b-f3bb-5396-bf54-2b7e82edf610'::uuid, 'sq', 'Përmbledhje e shkurtër e buletinit të brendshëm'),
  ('6644551b-f3bb-5396-bf54-2b7e82edf610'::uuid, 'en', 'A short summary of the internal newsletter'),
  ('6644551b-f3bb-5396-bf54-2b7e82edf610'::uuid, 'mk', 'Краток извод од внатрешниот билтен'),
  ('b70c19db-74da-5a8e-8dd5-3c419b417083'::uuid, 'sq', 'Kontaktohet shkolla ose familja përmes një numri që ekziston tashmë, jo përmes lidhjes'),
  ('b70c19db-74da-5a8e-8dd5-3c419b417083'::uuid, 'en', 'Contact the school or the family through a number you already have, not through the link'),
  ('b70c19db-74da-5a8e-8dd5-3c419b417083'::uuid, 'mk', 'Се контактира училиштето или семејството преку број што веќе го имате, а не преку линкот'),
  ('12a85815-3210-5f56-ae4e-eb671f3d821d'::uuid, 'sq', 'Klikohet lidhja për të parë çfarë kërkon'),
  ('12a85815-3210-5f56-ae4e-eb671f3d821d'::uuid, 'en', 'The link is clicked to see what it asks for'),
  ('12a85815-3210-5f56-ae4e-eb671f3d821d'::uuid, 'mk', 'Линкот се кликнува за да се види што бара'),
  ('896769d0-d276-5a35-a5a6-b0cb769f618c'::uuid, 'sq', 'Përgjigjet me të njëjtën urgjencë, duke ofruar ndihmë'),
  ('896769d0-d276-5a35-a5a6-b0cb769f618c'::uuid, 'en', 'It is answered with the same urgency, offering help'),
  ('896769d0-d276-5a35-a5a6-b0cb769f618c'::uuid, 'mk', 'Се одговара со истата итност, со понуда на помош'),
  ('bb60fe3d-93f9-5c7c-9c7f-fe937aa495bf'::uuid, 'sq', 'Pyetja i përcillet një kolegu për mendim'),
  ('bb60fe3d-93f9-5c7c-9c7f-fe937aa495bf'::uuid, 'en', 'The question is forwarded to a colleague for an opinion'),
  ('bb60fe3d-93f9-5c7c-9c7f-fe937aa495bf'::uuid, 'mk', 'Прашањето се препраќува на колега за мислење'),
  ('e3f48493-67d7-52e7-a8b1-527b98bc2da2'::uuid, 'sq', 'E saktë'),
  ('e3f48493-67d7-52e7-a8b1-527b98bc2da2'::uuid, 'en', 'True'),
  ('e3f48493-67d7-52e7-a8b1-527b98bc2da2'::uuid, 'mk', 'Тачно'),
  ('a2cc4eb4-d54a-586e-8146-edb0f1caa5c5'::uuid, 'sq', 'E pasaktë'),
  ('a2cc4eb4-d54a-586e-8146-edb0f1caa5c5'::uuid, 'en', 'False'),
  ('a2cc4eb4-d54a-586e-8146-edb0f1caa5c5'::uuid, 'mk', 'Неточно'),
  ('46ce0159-8edc-51a5-a0eb-14cb53ecefbc'::uuid, 'sq', 'Adresa kopjohet dhe shkruhet vetë në shiritin e adresës së browserit'),
  ('46ce0159-8edc-51a5-a0eb-14cb53ecefbc'::uuid, 'en', 'The address is copied and typed by hand into the browser''s address bar'),
  ('46ce0159-8edc-51a5-a0eb-14cb53ecefbc'::uuid, 'mk', 'Адресата се копира и рачно се вне во лентата за адреси во прелистувачот'),
  ('63d5fb44-4273-5af2-acc7-36b7b25d6982'::uuid, 'sq', 'Klikohet lidhja dhe kontrollohet nëse faqja ka ikona të njohura'),
  ('63d5fb44-4273-5af2-acc7-36b7b25d6982'::uuid, 'en', 'The link is clicked and the page is checked for familiar icons'),
  ('63d5fb44-4273-5af2-acc7-36b7b25d6982'::uuid, 'mk', 'Линкот се кликнува и страницата се проверува за познати икони'),
  ('7f19dbb3-baa6-5c2b-a641-803f4f67f016'::uuid, 'sq', 'Ndiqet lidhja sepse dërguesi është i njohur'),
  ('7f19dbb3-baa6-5c2b-a641-803f4f67f016'::uuid, 'en', 'The link is followed because the sender is known'),
  ('7f19dbb3-baa6-5c2b-a641-803f4f67f016'::uuid, 'mk', 'Линкот се следи затоа што испратениот е познат'),
  ('b93f2a68-9202-5bb1-9b79-39e99c314457'::uuid, 'sq', 'Pyetet një koleg që ta hapë dhe të raportojë'),
  ('b93f2a68-9202-5bb1-9b79-39e99c314457'::uuid, 'en', 'A colleague is asked to open it and report back'),
  ('b93f2a68-9202-5bb1-9b79-39e99c314457'::uuid, 'mk', 'Се бара колега да го отвори и да извести'),
  ('500dc332-b2d0-5d3e-a6b3-20f81b086a39'::uuid, 'sq', 'Pas simbolit @, deri te slash-i i parë ose fundi i adresës'),
  ('500dc332-b2d0-5d3e-a6b3-20f81b086a39'::uuid, 'en', 'After the @ symbol, up to the first slash or the end of the address'),
  ('500dc332-b2d0-5d3e-a6b3-20f81b086a39'::uuid, 'mk', 'По знакот @, до првата коса црта или до крајот на адресата'),
  ('db199cc9-6c9c-5130-90d2-85c66807d29d'::uuid, 'sq', 'Në rreshtin e subjektit të mesazhit'),
  ('db199cc9-6c9c-5130-90d2-85c66807d29d'::uuid, 'en', 'In the subject line of the message'),
  ('db199cc9-6c9c-5130-90d2-85c66807d29d'::uuid, 'mk', 'Во редот со насловот на пораката'),
  ('9f7af9cb-cb99-5b4c-afd0-8541da3bd0f3'::uuid, 'sq', 'Në emrin e shfaqur të dërguesit'),
  ('9f7af9cb-cb99-5b4c-afd0-8541da3bd0f3'::uuid, 'en', 'In the display name of the sender'),
  ('9f7af9cb-cb99-5b4c-afd0-8541da3bd0f3'::uuid, 'mk', 'Во прикажаното име на испратениот'),
  ('f2f89f29-731c-53ea-9494-07e12ae54a15'::uuid, 'sq', 'Në fund të paragrafit të parë të mesazhit'),
  ('f2f89f29-731c-53ea-9494-07e12ae54a15'::uuid, 'en', 'At the end of the first paragraph of the message'),
  ('f2f89f29-731c-53ea-9494-07e12ae54a15'::uuid, 'mk', 'На крајот на првиот пасус од пораката'),
  ('70e31c23-f057-521c-9385-041b0b8e7c71'::uuid, 'sq', 'Domeni pas @ përputhet me domenin e njohur të institucionit'),
  ('70e31c23-f057-521c-9385-041b0b8e7c71'::uuid, 'en', 'The domain after the @ matches the known domain of the institution'),
  ('70e31c23-f057-521c-9385-041b0b8e7c71'::uuid, 'mk', 'Доменот по @ се совпаѓа со познатиот домен на институцијата'),
  ('d4680ba8-f97c-5ff9-96e3-81a18da511e7'::uuid, 'sq', 'Adresa fillon me https dhe jo me http'),
  ('d4680ba8-f97c-5ff9-96e3-81a18da511e7'::uuid, 'en', 'The address starts with https and not with http'),
  ('d4680ba8-f97c-5ff9-96e3-81a18da511e7'::uuid, 'mk', 'Адресата започнува со https, а не со http'),
  ('f75e774e-5cad-5ea1-9eb7-80caf1df65c8'::uuid, 'sq', 'Adresa ku përgjigjeti nuk është e njëjtë me dërguesin'),
  ('f75e774e-5cad-5ea1-9eb7-80caf1df65c8'::uuid, 'en', 'The reply-to address is not the same as the sender'),
  ('f75e774e-5cad-5ea1-9eb7-80caf1df65c8'::uuid, 'mk', 'Адресата за одговор не е иста со испратениот'),
  ('d804122c-4052-59da-8b79-b88072879f36'::uuid, 'sq', 'Ngjyra e tekstit të mesazhit është e njëjtë me atë të shkollës'),
  ('d804122c-4052-59da-8b79-b88072879f36'::uuid, 'en', 'The colour of the message text is the same as the school''s'),
  ('d804122c-4052-59da-8b79-b88072879f36'::uuid, 'mk', 'Бојата на текстот на пораката е иста со оној на училиштето'),
  ('de5c327c-5573-5c23-9009-79a7cd91314c'::uuid, 'sq', 'Mesazhi përmend emra të punonjësve të njohur të institucionit'),
  ('de5c327c-5573-5c23-9009-79a7cd91314c'::uuid, 'en', 'The message mentions names of employees you know from the institution'),
  ('de5c327c-5573-5c23-9009-79a7cd91314c'::uuid, 'mk', 'Пораката ги споменува имињата на вработени што ги знаете во институцијата'),
  ('7284c211-1e09-557f-adea-59df95074549'::uuid, 'sq', 'Në kontaktet e shkollës që i ka tashmë, duke thirrur sekretaren'),
  ('7284c211-1e09-557f-adea-59df95074549'::uuid, 'en', 'In the school contacts already on the phone, by calling the secretary'),
  ('7284c211-1e09-557f-adea-59df95074549'::uuid, 'mk', 'Во контактите на училиштето што ги има веќе, со повик на секретарот'),
  ('21687823-3680-5775-9196-d2e25c8dcd06'::uuid, 'sq', 'Në lidhjen brenda emailit, duke e hapur për të parë logon'),
  ('21687823-3680-5775-9196-d2e25c8dcd06'::uuid, 'en', 'In the link inside the email, by opening it to look at the logo'),
  ('21687823-3680-5775-9196-d2e25c8dcd06'::uuid, 'mk', 'Во линкот во имејлот, со отворање за да се види логото'),
  ('4d623290-076b-5420-b7b5-80f589b129e3'::uuid, 'sq', 'Në emrin e skedarit të bashkëngjitur me orarin'),
  ('4d623290-076b-5420-b7b5-80f589b129e3'::uuid, 'en', 'In the name of the attached schedule file'),
  ('4d623290-076b-5420-b7b5-80f589b129e3'::uuid, 'mk', 'Во името на прикачениот документ со распоредот'),
  ('f169088d-335b-5531-bf5b-6860f3fb2447'::uuid, 'sq', 'Në numrin e telefonit që shfaqet në fund të mesazhit'),
  ('f169088d-335b-5531-bf5b-6860f3fb2447'::uuid, 'en', 'In the phone number shown at the end of the message'),
  ('f169088d-335b-5531-bf5b-6860f3fb2447'::uuid, 'mk', 'Во телефонскиот број што се прикажува на крајот на пораката'),
  ('716b5e02-2a5e-51b8-a3ec-35c9a3255534'::uuid, 'sq', 'E saktë'),
  ('716b5e02-2a5e-51b8-a3ec-35c9a3255534'::uuid, 'en', 'True'),
  ('716b5e02-2a5e-51b8-a3ec-35c9a3255534'::uuid, 'mk', 'Тачно'),
  ('3e2234f4-1ad3-54be-9255-914d7f33992c'::uuid, 'sq', 'E pasaktë'),
  ('3e2234f4-1ad3-54be-9255-914d7f33992c'::uuid, 'en', 'False'),
  ('3e2234f4-1ad3-54be-9255-914d7f33992c'::uuid, 'mk', 'Неточно'),
  ('96aba790-3a1e-5388-b870-7cb6b420099b'::uuid, 'sq', 'Të mos hapet dhe adresa të kontrollohet nga libri i institucionit ose aplikacioni zyrtar'),
  ('96aba790-3a1e-5388-b870-7cb6b420099b'::uuid, 'en', 'Not to open it and to check the address from the institution''s booklet or the official app'),
  ('96aba790-3a1e-5388-b870-7cb6b420099b'::uuid, 'mk', 'Да не се отвори и адресата да се провери од брошурата на институцијата или од официјалната апликација'),
  ('c00075ab-a7f3-5c3e-a806-75a0c04e1e9d'::uuid, 'sq', 'Të hapet sepse përmbajtja duket e saktë dhe e njohur'),
  ('c00075ab-a7f3-5c3e-a806-75a0c04e1e9d'::uuid, 'en', 'To open it because the content looks correct and familiar'),
  ('c00075ab-a7f3-5c3e-a806-75a0c04e1e9d'::uuid, 'mk', 'Да се отвори бидејќи содржината изгледа точна и позната'),
  ('70f876c7-ca6c-5ebf-bb61-2a94018247b4'::uuid, 'sq', 'Të hapet në një dritar tjetër për të provuar nëse funksionon'),
  ('70f876c7-ca6c-5ebf-bb61-2a94018247b4'::uuid, 'en', 'To open it in another window to test whether it works'),
  ('70f876c7-ca6c-5ebf-bb61-2a94018247b4'::uuid, 'mk', 'Да се отвори во друг прозорец за да се провери дали работи'),
  ('0a14640e-4544-5810-bfc5-89f2dd2e52bf'::uuid, 'sq', 'Të pyeset dikush në rrjetet sociale nëse faqja është e vërtetë'),
  ('0a14640e-4544-5810-bfc5-89f2dd2e52bf'::uuid, 'en', 'To ask someone on social networks whether the page is genuine'),
  ('0a14640e-4544-5810-bfc5-89f2dd2e52bf'::uuid, 'mk', 'Да се праша некој на социјалните мрежи дали страницата е вистинска'),
  ('edd5c9b5-f662-5fe4-93c8-70b56605fcba'::uuid, 'sq', 'Zëri krijon besim dhe nuk lë kohë për të kontrolluar adresën ose domenin'),
  ('edd5c9b5-f662-5fe4-93c8-70b56605fcba'::uuid, 'en', 'The voice builds trust and leaves no time to check the address or the domain'),
  ('edd5c9b5-f662-5fe4-93c8-70b56605fcba'::uuid, 'mk', 'Гласот создава доверба и не остава време за проверка на адресата или доменот'),
  ('024d1984-369e-5482-8cd3-572892275e60'::uuid, 'sq', 'Telefoni nuk mund të ruajë historikë të mesazheve'),
  ('024d1984-369e-5482-8cd3-572892275e60'::uuid, 'en', 'A phone cannot keep a message history'),
  ('024d1984-369e-5482-8cd3-572892275e60'::uuid, 'mk', 'Телефонот не може да чува историја на пораките'),
  ('cebe871c-487b-51bc-ad33-751fdf9fb9a7'::uuid, 'sq', 'Telefonat nuk mund të lidhen me numra ndërkombëtarë'),
  ('cebe871c-487b-51bc-ad33-751fdf9fb9a7'::uuid, 'en', 'Phones cannot call international numbers'),
  ('cebe871c-487b-51bc-ad33-751fdf9fb9a7'::uuid, 'mk', 'Телефоните не можат да се поврзуваат со меѓународни броеви'),
  ('e1000140-db1d-52cb-a107-b18042e1d5c6'::uuid, 'sq', 'Njerëzit flasin gjithmonë më ngadalë në telefon'),
  ('e1000140-db1d-52cb-a107-b18042e1d5c6'::uuid, 'en', 'People always speak more slowly on the phone'),
  ('e1000140-db1d-52cb-a107-b18042e1d5c6'::uuid, 'mk', 'Луѓето секогаш зборуваат поспоно на телефон'),
  ('a43c49bc-aa60-5b15-a967-8ed11a5db117'::uuid, 'sq', 'Identifikimi si punonjës i një institucioni të njohur'),
  ('a43c49bc-aa60-5b15-a967-8ed11a5db117'::uuid, 'en', 'Identifying as a worker of a well-known institution'),
  ('a43c49bc-aa60-5b15-a967-8ed11a5db117'::uuid, 'mk', 'Претставување како вработен во добро позната институција'),
  ('53c049f5-ef70-592e-8bb5-7558eed047db'::uuid, 'sq', 'Urgjenca që kërkon veprim të menjëhershëm'),
  ('53c049f5-ef70-592e-8bb5-7558eed047db'::uuid, 'en', 'Urgency that demands immediate action'),
  ('53c049f5-ef70-592e-8bb5-7558eed047db'::uuid, 'mk', 'Итност што бара итно дејство'),
  ('a83a248c-021f-5652-a11b-b9c4a7fc5d67'::uuid, 'sq', 'Kërkesa për kod, PIN ose transferim të parave'),
  ('a83a248c-021f-5652-a11b-b9c4a7fc5d67'::uuid, 'en', 'A request for a code, a PIN or a money transfer'),
  ('a83a248c-021f-5652-a11b-b9c4a7fc5d67'::uuid, 'mk', 'Барање за код, ПИН или пренос на пари'),
  ('975eef48-548a-5c2e-b8cb-f24eb34a3f9b'::uuid, 'sq', 'Numri i telefonit që shfaqet është numri zyrtar i institucionit'),
  ('975eef48-548a-5c2e-b8cb-f24eb34a3f9b'::uuid, 'en', 'The phone number shown is the official number of the institution'),
  ('975eef48-548a-5c2e-b8cb-f24eb34a3f9b'::uuid, 'mk', 'Прикажаниот телефонски број е официјалниот број на институцијата'),
  ('c95c1d46-32d1-510e-857c-726960bbbd4c'::uuid, 'sq', 'Mesazhi nuk përmban asnjë kërkesë për para'),
  ('c95c1d46-32d1-510e-857c-726960bbbd4c'::uuid, 'en', 'The message contains no request for money'),
  ('c95c1d46-32d1-510e-857c-726960bbbd4c'::uuid, 'mk', 'Пораката не содржи никакво барање за пари'),
  ('4b226735-68bb-5787-8b22-362789dd27ab'::uuid, 'sq', 'Thirret numri i shkollës nga telefoni personal dhe pyet drejtpërdrejt nëse ka njoftim'),
  ('4b226735-68bb-5787-8b22-362789dd27ab'::uuid, 'en', 'The school number is called from the personal phone and the notice is asked about directly'),
  ('4b226735-68bb-5787-8b22-362789dd27ab'::uuid, 'mk', 'Се јавува на бројот на училиштето од личниот телефон и се прашува директно дали има известување'),
  ('71002199-d3a7-582f-9a70-ba8122f572c1'::uuid, 'sq', 'Klikohet lidhja për të parë çfarë kërkon'),
  ('71002199-d3a7-582f-9a70-ba8122f572c1'::uuid, 'en', 'The link is clicked to see what it asks for'),
  ('71002199-d3a7-582f-9a70-ba8122f572c1'::uuid, 'mk', 'Линкот се кликнува за да се види што бара'),
  ('8f7f44ad-ce5e-5450-8670-5840604569cd'::uuid, 'sq', 'Përgjigjet me emrin e fëmijës për të konfirmuar marrjen'),
  ('8f7f44ad-ce5e-5450-8670-5840604569cd'::uuid, 'en', 'It is answered with the child''s name to confirm receipt'),
  ('8f7f44ad-ce5e-5450-8670-5840604569cd'::uuid, 'mk', 'Се одговара со името на детето за да се потврди примањето'),
  ('bcbb4e50-43fc-5ebf-afd3-2eaa23fc1213'::uuid, 'sq', 'Dërgohet pyetja te shokët e klasës që të kontrollojnë'),
  ('bcbb4e50-43fc-5ebf-afd3-2eaa23fc1213'::uuid, 'en', 'The question is sent to classroom friends to check'),
  ('bcbb4e50-43fc-5ebf-afd3-2eaa23fc1213'::uuid, 'mk', 'Прашањето се испраќа на соучениците за да проверат'),
  ('5d6d37ab-7c8d-5221-95cb-fdb8777fa23f'::uuid, 'sq', 'E saktë'),
  ('5d6d37ab-7c8d-5221-95cb-fdb8777fa23f'::uuid, 'en', 'True'),
  ('5d6d37ab-7c8d-5221-95cb-fdb8777fa23f'::uuid, 'mk', 'Тачно'),
  ('dedc52e8-a8fe-5ef2-8e46-1550ecd05be6'::uuid, 'sq', 'E pasaktë'),
  ('dedc52e8-a8fe-5ef2-8e46-1550ecd05be6'::uuid, 'en', 'False'),
  ('dedc52e8-a8fe-5ef2-8e46-1550ecd05be6'::uuid, 'mk', 'Неточно'),
  ('69110df8-2de8-53b2-be65-e7d3eb1af1f9'::uuid, 'sq', 'Nuk jepet kodi dhe thirrni numrin e punës që e keni ju'),
  ('69110df8-2de8-53b2-be65-e7d3eb1af1f9'::uuid, 'en', 'The code is not given and you call the work number you have yourself'),
  ('69110df8-2de8-53b2-be65-e7d3eb1af1f9'::uuid, 'mk', 'Кодот не се дава и се јавувате на работниот број што го имате сами'),
  ('49b99e29-43dc-5f45-b2c3-717531d0e0ac'::uuid, 'sq', 'Jepet kodi, sepse kodi tregon se mesazhi ishte i vërtetë'),
  ('49b99e29-43dc-5f45-b2c3-717531d0e0ac'::uuid, 'en', 'The code is given, because the code shows the message was genuine'),
  ('49b99e29-43dc-5f45-b2c3-717531d0e0ac'::uuid, 'mk', 'Кодот се дава, бидејќи кодот покажува дека пораката била вистинска'),
  ('8660b126-8b5f-584f-a797-55ce7ecb4185'::uuid, 'sq', 'Jepet vetëm gjysma e parë e kodit për të provuar'),
  ('8660b126-8b5f-584f-a797-55ce7ecb4185'::uuid, 'en', 'Only the first half of the code is given to test it'),
  ('8660b126-8b5f-584f-a797-55ce7ecb4185'::uuid, 'mk', 'Се дава само првата половина од кодот за да се испроба'),
  ('6f9d6280-d0c5-56b3-9d32-ec0a0a4e75bf'::uuid, 'sq', 'Pyetet kush është në pamje para se të jepet kodi'),
  ('6f9d6280-d0c5-56b3-9d32-ec0a0a4e75bf'::uuid, 'en', 'You ask who is on the line before giving the code'),
  ('6f9d6280-d0c5-56b3-9d32-ec0a0a4e75bf'::uuid, 'mk', 'Се прашува кој е на линија пред да се даде кодот'),
  ('bc146622-d18d-55a3-b059-ef9d48b2443a'::uuid, 'sq', 'Të nxitë veprim të menjëhershëm, para se të ketë kohë për verifikim'),
  ('bc146622-d18d-55a3-b059-ef9d48b2443a'::uuid, 'en', 'To push for immediate action, before there is time to verify'),
  ('bc146622-d18d-55a3-b059-ef9d48b2443a'::uuid, 'mk', 'Да поттикне итно дејствие, пред да има време за проверка'),
  ('0c7d06cb-4afe-5ac9-8814-8c0daa4a88cc'::uuid, 'sq', 'Të informojë përdoruesin për një ndryshim të rregullt në shërbim'),
  ('0c7d06cb-4afe-5ac9-8814-8c0daa4a88cc'::uuid, 'en', 'To inform the user about a routine change in the service'),
  ('0c7d06cb-4afe-5ac9-8814-8c0daa4a88cc'::uuid, 'mk', 'Да го извести корисникот за редовна промена во услугата'),
  ('6c438b5c-2496-5c35-9426-4f1c72cb47f6'::uuid, 'sq', 'Të kërkojë ndjesëfalje për një gabim të mëparshëm në sistem'),
  ('6c438b5c-2496-5c35-9426-4f1c72cb47f6'::uuid, 'en', 'To apologise for an earlier mistake in the system'),
  ('6c438b5c-2496-5c35-9426-4f1c72cb47f6'::uuid, 'mk', 'Да се извини за претходна грешка во системот'),
  ('0bc94a82-ee5c-50f1-aa5c-6961d090b117'::uuid, 'sq', 'Të japë këshillë për mbrojtjen e fjalëkalimit'),
  ('0bc94a82-ee5c-50f1-aa5c-6961d090b117'::uuid, 'en', 'To give advice on how to protect a password'),
  ('0bc94a82-ee5c-50f1-aa5c-6961d090b117'::uuid, 'mk', 'Да даде совет за заштита на лозинката'),
  ('959246e9-f861-5193-9330-3758f3904de4'::uuid, 'sq', 'Afati kohor shkruhet shumë shkurt, për shembull “brenda 2 orëve”'),
  ('959246e9-f861-5193-9330-3758f3904de4'::uuid, 'en', 'The deadline is written very short, for example “within 2 hours”'),
  ('959246e9-f861-5193-9330-3758f3904de4'::uuid, 'mk', 'Рокот е напишан многу кратко, на пример „во рок од 2 часа“'),
  ('3af9227b-f6fe-5742-85e0-1262ce3e1129'::uuid, 'sq', 'Kërkesa është e lidhur me një pasojë që i shqetëson menjëherë'),
  ('3af9227b-f6fe-5742-85e0-1262ce3e1129'::uuid, 'en', 'The request is tied to a consequence that worries the recipient right away'),
  ('3af9227b-f6fe-5742-85e0-1262ce3e1129'::uuid, 'mk', 'Барањето е поврзано со последица што веднаш го загрижува добивачот'),
  ('ffb78277-a880-530a-a8b6-f1673ced5719'::uuid, 'sq', 'Mesazhi përmban një logo të një institucioni të njohur'),
  ('ffb78277-a880-530a-a8b6-f1673ced5719'::uuid, 'en', 'The message contains the logo of a well-known institution'),
  ('ffb78277-a880-530a-a8b6-f1673ced5719'::uuid, 'mk', 'Пораката го содржи логото на добро позната институција'),
  ('f9012ed9-d078-5f35-9e8f-8ced5e7c7901'::uuid, 'sq', 'Mesazhi ka një nënshkrim të gjatë në fund'),
  ('f9012ed9-d078-5f35-9e8f-8ced5e7c7901'::uuid, 'en', 'The message ends with a long signature block'),
  ('f9012ed9-d078-5f35-9e8f-8ced5e7c7901'::uuid, 'mk', 'Пораката завршува со долг потпис на крајот'),
  ('8e5f679f-56f3-54d1-9c0e-2014b39b9be3'::uuid, 'sq', 'Të verifikoj mesazhin duke kontaktuar ekipin e llogarisë përmes një kanali tjetër'),
  ('8e5f679f-56f3-54d1-9c0e-2014b39b9be3'::uuid, 'en', 'To verify the message by contacting the payroll team through another channel'),
  ('8e5f679f-56f3-54d1-9c0e-2014b39b9be3'::uuid, 'mk', 'Да ја провери пораката со контакт со тимот за сметководство преку друг канал'),
  ('d04d15b6-1f68-57cd-80f5-4db994e4fa9e'::uuid, 'sq', 'Të klikoj menjëherë lidhjen, sepse mesazhi vjen nga numri i brendshëm i punës'),
  ('d04d15b6-1f68-57cd-80f5-4db994e4fa9e'::uuid, 'en', 'To click the link right away, because the message comes from an internal work number'),
  ('d04d15b6-1f68-57cd-80f5-4db994e4fa9e'::uuid, 'mk', 'Одма да ја отвори врската, бидејќи пораката доаѓа од внатрешен работен број'),
  ('b8debf8b-7497-50ab-9345-205df27dfd41'::uuid, 'sq', 'T''i përgjigjem mesazhit duke kërkuar më shumë detaje për kërkesën'),
  ('b8debf8b-7497-50ab-9345-205df27dfd41'::uuid, 'en', 'To reply to the message asking for more details about the request'),
  ('b8debf8b-7497-50ab-9345-205df27dfd41'::uuid, 'mk', 'Да одговори на пораката барајќи повеќе детали за барањето'),
  ('3f166d67-959c-597b-94d4-23816b19a904'::uuid, 'sq', 'Të ndajë mesazhin me kolegët për të kërkuar mendimin e tyre'),
  ('3f166d67-959c-597b-94d4-23816b19a904'::uuid, 'en', 'To forward the message to colleagues and ask what they think'),
  ('3f166d67-959c-597b-94d4-23816b19a904'::uuid, 'mk', 'Да ја препрати пораката на колегите и да ги праша за нивното мислење'),
  ('348d1871-d301-5099-b25a-052905f7f36e'::uuid, 'sq', 'Të ruaj mesazhin për inspektoratin, në rast se ka problem më vonë'),
  ('348d1871-d301-5099-b25a-052905f7f36e'::uuid, 'en', 'To save the message for the inspectorate, in case there is a problem later'),
  ('348d1871-d301-5099-b25a-052905f7f36e'::uuid, 'mk', 'Да ја зачувам пораката за инспекторатот, во случај на проблем подоцна'),
  ('1b6caff1-d851-5d4f-b59d-faf4c72cfc32'::uuid, 'sq', 'E saktë'),
  ('1b6caff1-d851-5d4f-b59d-faf4c72cfc32'::uuid, 'en', 'True'),
  ('1b6caff1-d851-5d4f-b59d-faf4c72cfc32'::uuid, 'mk', 'Тачно'),
  ('05298f92-2d57-5931-8610-6149a9b06e20'::uuid, 'sq', 'E pasaktë'),
  ('05298f92-2d57-5931-8610-6149a9b06e20'::uuid, 'en', 'False'),
  ('05298f92-2d57-5931-8610-6149a9b06e20'::uuid, 'mk', 'Неточно'),
  ('05c7f563-253a-5d3c-a6f2-1ba842445589'::uuid, 'sq', 'Të kontaktoj institucionin përmes numrit që e kam unë vetë, jo përmes mesazhit'),
  ('05c7f563-253a-5d3c-a6f2-1ba842445589'::uuid, 'en', 'To contact the institution through the number I already have, not through the message'),
  ('05c7f563-253a-5d3c-a6f2-1ba842445589'::uuid, 'mk', 'Да ја контактирам институцијата преку бројот што го имам, а не преку пораката'),
  ('f6eb6a3e-9021-5723-8c81-f61fff56a8b9'::uuid, 'sq', 'Të klikoj lidhjen menjëherë, sepse afati është shumë i shkurtër'),
  ('f6eb6a3e-9021-5723-8c81-f61fff56a8b9'::uuid, 'en', 'To click the link right away, because the deadline is very short'),
  ('f6eb6a3e-9021-5723-8c81-f61fff56a8b9'::uuid, 'mk', 'Одма да ја отвори врската, бидејќи рокот е многу краток'),
  ('0f5dac3e-58d3-507e-8fe3-c01af2119941'::uuid, 'sq', 'Të kërkoj ndihmën e një kolegu për të vendosur nëse mesazhi është i vërtetë'),
  ('0f5dac3e-58d3-507e-8fe3-c01af2119941'::uuid, 'en', 'To ask a colleague for help to decide whether the message is genuine'),
  ('0f5dac3e-58d3-507e-8fe3-c01af2119941'::uuid, 'mk', 'Да побарам помощ од колега за да одлучам дали пораката е вистина'),
  ('781edf0c-c434-5939-9851-df5f94f6ad24'::uuid, 'sq', 'Përdor zërin e autoritetit për të shmangur çdo mundësi verifikimi'),
  ('781edf0c-c434-5939-9851-df5f94f6ad24'::uuid, 'en', 'It uses the voice of authority to avoid any possibility of verification'),
  ('781edf0c-c434-5939-9851-df5f94f6ad24'::uuid, 'mk', 'Го користи гласот на авторитетот за да ја избегне секоја можност за проверка'),
  ('7cd5dbf6-da0e-52d4-8d90-a9d135767733'::uuid, 'sq', 'Tregon se mesazhi është i vërtetë sepse përmend një rol të njohur'),
  ('7cd5dbf6-da0e-52d4-8d90-a9d135767733'::uuid, 'en', 'It shows the message is genuine because it mentions a known role'),
  ('7cd5dbf6-da0e-52d4-8d90-a9d135767733'::uuid, 'mk', 'Покажува дека пораката е вистина бидејќи споменува познат улог'),
  ('4bc5fa0a-818d-5cea-b04d-f69bb05bdad8'::uuid, 'sq', 'Tregon se mesazhi vjen nga një kolegë i vërtetë i ekipit'),
  ('4bc5fa0a-818d-5cea-b04d-f69bb05bdad8'::uuid, 'en', 'It shows the message comes from a genuine colleague on the team'),
  ('4bc5fa0a-818d-5cea-b04d-f69bb05bdad8'::uuid, 'mk', 'Покажува дека пораката доаѓа од вистински колега од тимот'),
  ('d82d8072-e512-52b7-8134-f80b9c768d70'::uuid, 'sq', 'Tregon se kërkesa nuk ka lidhje me punën e personit'),
  ('d82d8072-e512-52b7-8134-f80b9c768d70'::uuid, 'en', 'It shows the request has nothing to do with the person''s work'),
  ('d82d8072-e512-52b7-8134-f80b9c768d70'::uuid, 'mk', 'Покажува дека барањето нема врска со работата на лицето'),
  ('06bc11e0-c375-5b8f-bcf0-d11f39574627'::uuid, 'sq', 'Shuma ose përfitimi është shumë më i lartë se zakonisht'),
  ('06bc11e0-c375-5b8f-bcf0-d11f39574627'::uuid, 'en', 'The amount or the gain is far higher than usual'),
  ('06bc11e0-c375-5b8f-bcf0-d11f39574627'::uuid, 'mk', 'Износот или добивката е многу поголема од вообичаеното'),
  ('581a97ea-7cce-50fb-abaa-6c2244d621e6'::uuid, 'sq', 'Kërkesa nuk kërkon asnjë punë reale dhe asnjë verifikim'),
  ('581a97ea-7cce-50fb-abaa-6c2244d621e6'::uuid, 'en', 'The request asks for no real work and no verification'),
  ('581a97ea-7cce-50fb-abaa-6c2244d621e6'::uuid, 'mk', 'Барањето не бара никаква вистинска работа ниту проверка'),
  ('1b4c0bfe-eced-54e0-9dc9-1b9688865744'::uuid, 'sq', 'Ofrimi shoqërohet me afat kohor që shtyn të veprosh shpejt'),
  ('1b4c0bfe-eced-54e0-9dc9-1b9688865744'::uuid, 'en', 'The offer comes with a deadline that pushes you to act fast'),
  ('1b4c0bfe-eced-54e0-9dc9-1b9688865744'::uuid, 'mk', 'Понудата е придружена со рок што поттикнува брзо дејствување'),
  ('6d1ae631-578c-5cfb-87c9-e496d108800d'::uuid, 'sq', 'Mesazhi përmban emrin tuaj të plotë dhe emrin e kompanisë'),
  ('6d1ae631-578c-5cfb-87c9-e496d108800d'::uuid, 'en', 'The message contains your full name and the company name'),
  ('6d1ae631-578c-5cfb-87c9-e496d108800d'::uuid, 'mk', 'Пораката го содржи вашето целосно име и името на компанијата'),
  ('fc83c0a1-f953-5068-a2bd-2365ebb20c8b'::uuid, 'sq', 'Mesazhi është i gjatë dhe përmban shumë detaje'),
  ('fc83c0a1-f953-5068-a2bd-2365ebb20c8b'::uuid, 'en', 'The message is long and contains many details'),
  ('fc83c0a1-f953-5068-a2bd-2365ebb20c8b'::uuid, 'mk', 'Пораката е долга и содржи многу детали'),
  ('3f74d17d-282c-5f4c-8144-558cfe3bee7e'::uuid, 'sq', 'Të kontrollojë nëse kërkesa ekziston, duke folur me kolegë ose sekretarinë përmes kanaleve të zakonshme të shkollës'),
  ('3f74d17d-282c-5f4c-8144-558cfe3bee7e'::uuid, 'en', 'To check whether the request exists, by talking to colleagues or the secretary through the school''s usual channels'),
  ('3f74d17d-282c-5f4c-8144-558cfe3bee7e'::uuid, 'mk', 'Да провери дали барањето постои, со разговор со колегите или секретарот преку вообичаените канали на училиштето'),
  ('f0c3faa1-c9bd-5339-81cc-8ea0c666d6e5'::uuid, 'sq', 'T''i dërgojë menjëherë numrin e kartës, sepse mesazhi vjen me emrin e drejtores'),
  ('f0c3faa1-c9bd-5339-81cc-8ea0c666d6e5'::uuid, 'en', 'To send the card number right away, because the message uses the principal''s name'),
  ('f0c3faa1-c9bd-5339-81cc-8ea0c666d6e5'::uuid, 'mk', 'Одма да го испрати бројот на картата, бидејќи пораката го користи името на директорот'),
  ('2cf54886-dad7-5c9e-966e-d073210e589f'::uuid, 'sq', 'Të kërkojë nga mashtruesi një fotografi të kartës së identitetit, si dëshmi'),
  ('2cf54886-dad7-5c9e-966e-d073210e589f'::uuid, 'en', 'To ask the sender for a photo of an identity card as proof'),
  ('2cf54886-dad7-5c9e-966e-d073210e589f'::uuid, 'mk', 'Да го побара испратениот фотографија од лична карта како доказ'),
  ('6451d9b8-5649-578f-ae36-301db45b5e75'::uuid, 'sq', 'Të presë një orë për të parë nëse vijnë edhe mesazhe të tjera nga e njëjta adresë'),
  ('6451d9b8-5649-578f-ae36-301db45b5e75'::uuid, 'en', 'To wait an hour and see whether more messages arrive from the same address'),
  ('6451d9b8-5649-578f-ae36-301db45b5e75'::uuid, 'mk', 'Да почека еден час и да види дали пристигаат повеќе пораки од истата адреса'),
  ('17b798c8-2e7b-5f84-9525-5ba0e3f6cd30'::uuid, 'sq', 'Të ruajë mesazhin si provë dhe ta raportojë te policia menjëherë'),
  ('17b798c8-2e7b-5f84-9525-5ba0e3f6cd30'::uuid, 'en', 'To keep the message as evidence and report it to the police immediately'),
  ('17b798c8-2e7b-5f84-9525-5ba0e3f6cd30'::uuid, 'mk', 'Да ја зачува пораката како доказ и веднаш да ја пријави во полицијата'),
  ('93882e96-3729-5f23-abb0-9ce8a8ae4b83'::uuid, 'sq', 'E saktë'),
  ('93882e96-3729-5f23-abb0-9ce8a8ae4b83'::uuid, 'en', 'True'),
  ('93882e96-3729-5f23-abb0-9ce8a8ae4b83'::uuid, 'mk', 'Тачно'),
  ('af0eb8f6-aa32-5966-9414-9acee37e96a5'::uuid, 'sq', 'E pasaktë'),
  ('af0eb8f6-aa32-5966-9414-9acee37e96a5'::uuid, 'en', 'False'),
  ('af0eb8f6-aa32-5966-9414-9acee37e96a5'::uuid, 'mk', 'Неточно'),
  ('a8ef4be0-17ed-5485-be6b-5fc51305280a'::uuid, 'sq', 'Nuk e ndaj kodin me askënd'),
  ('a8ef4be0-17ed-5485-be6b-5fc51305280a'::uuid, 'en', 'I do not share the code with anyone'),
  ('a8ef4be0-17ed-5485-be6b-5fc51305280a'::uuid, 'mk', 'Не го делес кодот со никој'),
  ('f802a2af-3c9f-5c75-be2d-dd3823090c44'::uuid, 'sq', 'E verifikoj kërkesën përmes një kanali tjetër që zgjedh unë vetë'),
  ('f802a2af-3c9f-5c75-be2d-dd3823090c44'::uuid, 'en', 'I verify the request through another channel that I choose myself'),
  ('f802a2af-3c9f-5c75-be2d-dd3823090c44'::uuid, 'mk', 'Го проверам барањето преку друг канал што го избирам јас'),
  ('d2d3ef7d-5021-5d55-b1aa-f3ec8a42f8ee'::uuid, 'sq', 'E dërgoj kodin me mesazh përpara, sepse kërkesa tingëllon bindëse'),
  ('d2d3ef7d-5021-5d55-b1aa-f3ec8a42f8ee'::uuid, 'en', 'I send the code back by message first, because the request sounds convincing'),
  ('d2d3ef7d-5021-5d55-b1aa-f3ec8a42f8ee'::uuid, 'mk', 'Прво го испраќам кодот порака, бидејќи барањето звучи убедливо'),
  ('76245324-ffb0-5ae3-86bd-d4120a5b61fc'::uuid, 'sq', 'E ruaj kodin dhe ta përdor më vonë nëse kërkesa përsëritet'),
  ('76245324-ffb0-5ae3-86bd-d4120a5b61fc'::uuid, 'en', 'I keep the code and use it later if the request is repeated'),
  ('76245324-ffb0-5ae3-86bd-d4120a5b61fc'::uuid, 'mk', 'Го чувам кодот и го користам подоцна ако барањето се повтори'),
  ('7c223b96-c765-52df-b6e3-65fd51809342'::uuid, 'sq', 'Nuk ka adresë web të dukshme që mund të kontrollohet me sy para hapjes'),
  ('7c223b96-c765-52df-b6e3-65fd51809342'::uuid, 'en', 'There is no visible web address that can be checked by eye before opening it'),
  ('7c223b96-c765-52df-b6e3-65fd51809342'::uuid, 'mk', 'Нема видлива веб-адреса што може да се провери со око пред отварањето'),
  ('56fb1a4a-7f86-52f3-b29f-bfef7d9ab824'::uuid, 'sq', 'Mesazhi gjithmonë përmban logon e bankës ose të institucionit'),
  ('56fb1a4a-7f86-52f3-b29f-bfef7d9ab824'::uuid, 'en', 'The message always contains the logo of a bank or institution'),
  ('56fb1a4a-7f86-52f3-b29f-bfef7d9ab824'::uuid, 'mk', 'Пораката секогаш го содржи логото на банка или институција'),
  ('73ded69e-5af9-5306-8a81-57a03a730549'::uuid, 'sq', 'Kodi QR funksionon vetëm në telefon dhe jo në kompjuter'),
  ('73ded69e-5af9-5306-8a81-57a03a730549'::uuid, 'en', 'QR codes work only on a phone and not on a computer'),
  ('73ded69e-5af9-5306-8a81-57a03a730549'::uuid, 'mk', 'QR кодовите работат само на телефон, а не на компјутер'),
  ('a70a7b87-ba7e-5a57-8836-ed01a5b33af5'::uuid, 'sq', 'Faqja ku çon gjithmonë ka të njëjtin dizajn si faqja zyrtare'),
  ('a70a7b87-ba7e-5a57-8836-ed01a5b33af5'::uuid, 'en', 'The destination page always has the same design as the official page'),
  ('a70a7b87-ba7e-5a57-8836-ed01a5b33af5'::uuid, 'mk', 'Страницата на која води секогаш има ист дизајн како официјалната страница'),
  ('114e53ed-f3bb-53e5-8d0f-b8dbd0dedfbb'::uuid, 'sq', 'Kërkesa vjen nga dikush që ju nuk e takoni kurrë'),
  ('114e53ed-f3bb-53e5-8d0f-b8dbd0dedfbb'::uuid, 'en', 'The request comes from someone you have never met'),
  ('114e53ed-f3bb-53e5-8d0f-b8dbd0dedfbb'::uuid, 'mk', 'Барањето доаѓа од некој кого никогаш не сте го сретнале'),
  ('3b330e9e-fbf4-5988-942b-19935a8cd687'::uuid, 'sq', 'Historia ofron një shkak që nuk kërkon asnjë verifikim'),
  ('3b330e9e-fbf4-5988-942b-19935a8cd687'::uuid, 'en', 'The story offers a reason that asks for no verification at all'),
  ('3b330e9e-fbf4-5988-942b-19935a8cd687'::uuid, 'mk', 'Приказна дава причина што не бара никаква проверка'),
  ('0ec28330-6951-5355-bf22-7464a4b9c6c7'::uuid, 'sq', 'Mesazhi përmban një nënshkrim në fund'),
  ('0ec28330-6951-5355-bf22-7464a4b9c6c7'::uuid, 'en', 'The message contains a signature at the end'),
  ('0ec28330-6951-5355-bf22-7464a4b9c6c7'::uuid, 'mk', 'Пораката содржи потпис на крајот'),
  ('e2fbcb98-59a9-5785-9f0b-f7e4d5b20da7'::uuid, 'sq', 'Mesazhi përmban një listë të gjatë punëtorësh të ekipit'),
  ('e2fbcb98-59a9-5785-9f0b-f7e4d5b20da7'::uuid, 'en', 'The message contains a long list of team members'),
  ('e2fbcb98-59a9-5785-9f0b-f7e4d5b20da7'::uuid, 'mk', 'Пораката содржи долг список на членови на тимот'),
  ('aef8091b-619d-5d47-9457-e4860bce3787'::uuid, 'sq', 'Të mos hyjë me llogarinë dhe të verifikojë iniciativën përmes kanalit zyrtar të shkollës'),
  ('aef8091b-619d-5d47-9457-e4860bce3787'::uuid, 'en', 'Not to log in, and to verify the initiative through the school''s official channel'),
  ('aef8091b-619d-5d47-9457-e4860bce3787'::uuid, 'mk', 'Да не се најавува и да ја провери иницијативата преку официјалниот канал на училиштето'),
  ('633e96de-ebc0-5b0c-a7c9-57ea605adefe'::uuid, 'sq', 'Të hyjë me llogarinë, sepse QR-i është vendosur në një tabelë të shkollës'),
  ('633e96de-ebc0-5b0c-a7c9-57ea605adefe'::uuid, 'en', 'To log in, because the QR code is placed on a school notice board'),
  ('633e96de-ebc0-5b0c-a7c9-57ea605adefe'::uuid, 'mk', 'Да се најави, бидејќи QR кодот е поставен на табла на училиштето'),
  ('56bf2793-0d8e-5bd7-837a-64da6c461c5b'::uuid, 'sq', 'Të kontrollojë nëse faqja kërkon vetëm informacion publik'),
  ('56bf2793-0d8e-5bd7-837a-64da6c461c5b'::uuid, 'en', 'To check whether the page only requests public information'),
  ('56bf2793-0d8e-5bd7-837a-64da6c461c5b'::uuid, 'mk', 'Да провери дали страницата бара само јавни информации'),
  ('b97ca443-2d5c-5586-9833-66e644654ebb'::uuid, 'sq', 'Të provojë me një llogari personale, jozyrtare, për të parë nëse kërkon më shumë'),
  ('b97ca443-2d5c-5586-9833-66e644654ebb'::uuid, 'en', 'To test it with a personal, non-official account, to see whether it asks for more'),
  ('b97ca443-2d5c-5586-9833-66e644654ebb'::uuid, 'mk', 'Да го испроба со лична, неофицијална сметка, за да види дали бара повеќе'),
  ('ba103ea9-4ced-51de-a15f-4d35a33f173a'::uuid, 'sq', 'E saktë'),
  ('ba103ea9-4ced-51de-a15f-4d35a33f173a'::uuid, 'en', 'True'),
  ('ba103ea9-4ced-51de-a15f-4d35a33f173a'::uuid, 'mk', 'Тачно'),
  ('0aedde04-5cc6-5f3e-bd87-303a8a8214ba'::uuid, 'sq', 'E pasaktë'),
  ('0aedde04-5cc6-5f3e-bd87-303a8a8214ba'::uuid, 'en', 'False'),
  ('0aedde04-5cc6-5f3e-bd87-303a8a8214ba'::uuid, 'mk', 'Неточно'),
  ('198d6694-4bba-505d-bae2-0110a8a115ca'::uuid, 'sq', 'Telefoni hap faqen automatikisht dhe plotëson fushat e fjalëkalimit vetë, pa mundësi për të parë adresën'),
  ('198d6694-4bba-505d-bae2-0110a8a115ca'::uuid, 'en', 'The phone opens the page by itself and fills in the fields automatically, with no chance to see the address'),
  ('198d6694-4bba-505d-bae2-0110a8a115ca'::uuid, 'mk', 'Телефонот сам ја отвора страницата и сам ги пополнува полињата, без можност да се види адресата'),
  ('962a76b7-1727-5b48-8810-da9a30a1c69c'::uuid, 'sq', 'Sepse telefonat janë gjithmonë më të ngadaltë se kompjuterët'),
  ('962a76b7-1727-5b48-8810-da9a30a1c69c'::uuid, 'en', 'Because phones are always slower than computers'),
  ('962a76b7-1727-5b48-8810-da9a30a1c69c'::uuid, 'mk', 'Затоа што телефоните секогаш се побави од компјутерите'),
  ('b9e99216-20b6-5606-b747-ba4a04b9f174'::uuid, 'sq', 'Sepse ekrani i telefonit është i vogël dhe i pakonfortueshëm për përdorim'),
  ('b9e99216-20b6-5606-b747-ba4a04b9f174'::uuid, 'en', 'Because the phone screen is small and uncomfortable to use'),
  ('b9e99216-20b6-5606-b747-ba4a04b9f174'::uuid, 'mk', 'Затоа што екранот на телефонот е мал и неудобен за користење'),
  ('c38c5e8b-3fd5-52e7-b867-e86c9784ba65'::uuid, 'sq', 'Sepse kodet QR janë të zakonshme në reklama dhe prandaj nuk meren seriozisht'),
  ('c38c5e8b-3fd5-52e7-b867-e86c9784ba65'::uuid, 'en', 'Because QR codes are common in advertising and are therefore not taken seriously'),
  ('c38c5e8b-3fd5-52e7-b867-e86c9784ba65'::uuid, 'mk', 'Затоа што QR кодовите се вообичаени во рекламите и затоа не се земаат сериозно'),
  ('65c17916-ec46-590a-a04f-0116b6dd6ff8'::uuid, 'sq', 'Të hapë skedarin për të parë nëse përmban të dhëna reale'),
  ('65c17916-ec46-590a-a04f-0116b6dd6ff8'::uuid, 'en', 'Open the file to check whether it contains real data'),
  ('65c17916-ec46-590a-a04f-0116b6dd6ff8'::uuid, 'mk', 'Да го отворите фајлот за да проверите дали содржи вистински податоци'),
  ('b6f0a744-4faf-5b0e-a18c-6e3f0be55f6b'::uuid, 'sq', 'Të verifikojë kërkesën në një kanal tjetër, për shembull me numrin e njohur'),
  ('b6f0a744-4faf-5b0e-a18c-6e3f0be55f6b'::uuid, 'en', 'Verify the request through another channel, for example the known phone number'),
  ('b6f0a744-4faf-5b0e-a18c-6e3f0be55f6b'::uuid, 'mk', 'Да го проверите барањето преку друг канал, на пример преку познатиот телефонски број'),
  ('4cb8466a-49bd-5876-9bf3-8042d27ad7cb'::uuid, 'sq', 'Të përgjigjet me ''Po'' dhe të kërkojë më shumë kohë'),
  ('4cb8466a-49bd-5876-9bf3-8042d27ad7cb'::uuid, 'en', 'Reply with ''Yes'' and ask for more time'),
  ('4cb8466a-49bd-5876-9bf3-8042d27ad7cb'::uuid, 'mk', 'Да одговорите со „Да“ и да побарате повеќе време'),
  ('03d2c076-64ab-5593-8370-1a7dec96cea8'::uuid, 'sq', 'Të përcjellë emailin te kolegët që të japin opinionin e tyre'),
  ('03d2c076-64ab-5593-8370-1a7dec96cea8'::uuid, 'en', 'Forward the email to colleagues to get their opinion'),
  ('03d2c076-64ab-5593-8370-1a7dec96cea8'::uuid, 'mk', 'Да ја препратите пораката на колегите за нивно мислење'),
  ('99c2f6ce-a94d-525c-8162-7aa4397370ba'::uuid, 'sq', 'Të lexohet domeni nga e djathta majtas'),
  ('99c2f6ce-a94d-525c-8162-7aa4397370ba'::uuid, 'en', 'Read the domain from right to left'),
  ('99c2f6ce-a94d-525c-8162-7aa4397370ba'::uuid, 'mk', 'Да се прочита доменот оддесно налево'),
  ('60b54b99-02d0-514e-ba9b-a27143bba534'::uuid, 'sq', 'Të shkruhet adresa e plotë në shiritin e adresës dhe të inspektohet vetë'),
  ('60b54b99-02d0-514e-ba9b-a27143bba534'::uuid, 'en', 'Type the full address in the address bar and inspect it yourself'),
  ('60b54b99-02d0-514e-ba9b-a27143bba534'::uuid, 'mk', 'Да се напише целата адреса во лентата за адреси и да се провери лично'),
  ('94ecea1a-662b-513f-802b-853312976891'::uuid, 'sq', 'Të ndahet pjesa e dytë e domenit, për shembull ''.com'' ndaj ''.com.al'''),
  ('94ecea1a-662b-513f-802b-853312976891'::uuid, 'en', 'Split the second part of the domain, for example ''.com'' versus ''.com.al'''),
  ('94ecea1a-662b-513f-802b-853312976891'::uuid, 'mk', 'Да се подели вториот дел од доменот, на пример „.com“ наспроти „.com.al“'),
  ('d4cc9a7b-ee7f-5873-8bec-70b33d2d4ef5'::uuid, 'sq', 'Të pranohet që shenja ''https'' e dëshmon se email-i është i sigurt'),
  ('d4cc9a7b-ee7f-5873-8bec-70b33d2d4ef5'::uuid, 'en', 'Assume that the ''https'' mark proves the email is safe'),
  ('d4cc9a7b-ee7f-5873-8bec-70b33d2d4ef5'::uuid, 'mk', 'Да се претпостави дека знакот „https“ докажува дека е-мејлот е безбеден'),
  ('e11dbc46-cd96-5cb8-a5f2-50a19b1bdcd0'::uuid, 'sq', 'Të kontrollohet se i njëjti domen përdoret edhe në faqen zyrtare të organizatës'),
  ('e11dbc46-cd96-5cb8-a5f2-50a19b1bdcd0'::uuid, 'en', 'Check that the same domain is also used on the organisation''s official page'),
  ('e11dbc46-cd96-5cb8-a5f2-50a19b1bdcd0'::uuid, 'mk', 'Да се провери дека истиот домен се користи и на официјалната страница на организацијата'),
  ('2150a9fc-98c9-5ea2-873f-505a2f79ad1d'::uuid, 'sq', 'Dërgon menjëherë listën që të mos humbë vendin në konkurs'),
  ('2150a9fc-98c9-5ea2-873f-505a2f79ad1d'::uuid, 'en', 'Sends the list immediately so as not to lose the place in the competition'),
  ('2150a9fc-98c9-5ea2-873f-505a2f79ad1d'::uuid, 'mk', 'Да го испрати списокот веднаш за да не го изгуби местото на натпреварот'),
  ('478daf81-aced-59b5-afd6-d9ada1664f12'::uuid, 'sq', 'Verifikon në numrin e njohur të shkollës ose në faqen zyrtare, pastaj vendos'),
  ('478daf81-aced-59b5-afd6-d9ada1664f12'::uuid, 'en', 'Verifies on the school''s known number or official page, then decides'),
  ('478daf81-aced-59b5-afd6-d9ada1664f12'::uuid, 'mk', 'Да провери на познатиот број на училиштето или на официјалната страница, па потоа одлучува'),
  ('f036f27a-1da4-5e4f-9ffa-643e2074256a'::uuid, 'sq', 'Përgjigjet duke kërkuar një ndarje të dytë të kohës'),
  ('f036f27a-1da4-5e4f-9ffa-643e2074256a'::uuid, 'en', 'Replies asking for an extension of time'),
  ('f036f27a-1da4-5e4f-9ffa-643e2074256a'::uuid, 'mk', 'Да одговори барајќи уште едно продолжение на времето'),
  ('a7f431e4-f4e4-5d81-8c25-14e2a8acc74a'::uuid, 'sq', 'Bashkëndodhet me kolegë në grupin e klasës për këshillë'),
  ('a7f431e4-f4e4-5d81-8c25-14e2a8acc74a'::uuid, 'en', 'Consults classmates in the class group chat for advice'),
  ('a7f431e4-f4e4-5d81-8c25-14e2a8acc74a'::uuid, 'mk', 'Да се посоветува со соучениците во групата на одделението'),
  ('c03e5134-e2ba-5689-9789-e1364bdf0390'::uuid, 'sq', 'E saktë'),
  ('c03e5134-e2ba-5689-9789-e1364bdf0390'::uuid, 'en', 'True'),
  ('c03e5134-e2ba-5689-9789-e1364bdf0390'::uuid, 'mk', 'Тачно'),
  ('79cdf5aa-bc26-5a1d-9283-80c77eacb6d3'::uuid, 'sq', 'E pasaktë'),
  ('79cdf5aa-bc26-5a1d-9283-80c77eacb6d3'::uuid, 'en', 'False'),
  ('79cdf5aa-bc26-5a1d-9283-80c77eacb6d3'::uuid, 'mk', 'Неточно'),
  ('584a55e1-910f-5211-bb8d-8c802897c967'::uuid, 'sq', 'Të kërkoshë numrin publik në faqen zyrtare të organizatës dhe ta verifikosh kërkesën atje'),
  ('584a55e1-910f-5211-bb8d-8c802897c967'::uuid, 'en', 'To look for the public number on the organisation''s official page and verify the request there'),
  ('584a55e1-910f-5211-bb8d-8c802897c967'::uuid, 'mk', 'Да го побарате јавниот број на официјалната страница и та проверите барањето таму'),
  ('3859ef07-83c9-5d57-baad-bf52c3109fec'::uuid, 'sq', 'Të shkruash një email tjetër në të njëjtën adresë duke kërkuar konfirmim'),
  ('3859ef07-83c9-5d57-baad-bf52c3109fec'::uuid, 'en', 'To write another email to the same address asking for confirmation'),
  ('3859ef07-83c9-5d57-baad-bf52c3109fec'::uuid, 'mk', 'Да напишете уште еден е-мејл на истата адреса со барање за потврда'),
  ('89069aed-c663-5cd0-840d-253bc4bb73cb'::uuid, 'sq', 'Të kërkosh ndihmë nga ekipi i IT ose menaxheri i sigurisë'),
  ('89069aed-c663-5cd0-840d-253bc4bb73cb'::uuid, 'en', 'To ask the IT team or the security lead for help'),
  ('89069aed-c663-5cd0-840d-253bc4bb73cb'::uuid, 'mk', 'Да побарате помош од тимот за ИТ или од раководителот за безбедност'),
  ('81b904a4-1b60-512e-9226-652499d85f64'::uuid, 'sq', 'Të përdorësh mesazhin e dyshimtë vetëm për të marrë numrin e telefonit'),
  ('81b904a4-1b60-512e-9226-652499d85f64'::uuid, 'en', 'To use the suspicious message itself just to obtain the phone number'),
  ('81b904a4-1b60-512e-9226-652499d85f64'::uuid, 'mk', 'Да ја користите сомнежната порака само за да добиете телефонски број'),
  ('16aa27ed-4bf1-5ad7-adb4-2af6cc9f3c52'::uuid, 'sq', 'Të fshihet emaili, që të mos shqetësojë askënd'),
  ('16aa27ed-4bf1-5ad7-adb4-2af6cc9f3c52'::uuid, 'en', 'Delete the email so that nobody is disturbed'),
  ('16aa27ed-4bf1-5ad7-adb4-2af6cc9f3c52'::uuid, 'mk', 'Да го избришете е-мејлот за да не се загрижува никој'),
  ('d1490c4c-9a60-5758-a57b-415dcfcf11d0'::uuid, 'sq', 'Të raportohet me butonin e dedikuar ose duke e përcjellë te adresa e sigurisë'),
  ('d1490c4c-9a60-5758-a57b-415dcfcf11d0'::uuid, 'en', 'Report it with the dedicated button or by forwarding it to the security address'),
  ('d1490c4c-9a60-5758-a57b-415dcfcf11d0'::uuid, 'mk', 'Да го пријавите со копчето или со препраќање на адресата за безбедност'),
  ('6b16d0b7-f741-5078-9598-24a82555646d'::uuid, 'sq', 'Të ndërrohet menjëherë fjalëkalimi edhe pse nuk është prekur asgjë'),
  ('6b16d0b7-f741-5078-9598-24a82555646d'::uuid, 'en', 'Change the password immediately even though nothing was touched'),
  ('6b16d0b7-f741-5078-9598-24a82555646d'::uuid, 'mk', 'Веднаш да ја смените лозинката иако ништо не е допрено'),
  ('35a6c27c-a69a-516d-86f9-57cb1825bd5a'::uuid, 'sq', 'Të klikohet lidhja për të parë nëse faqja funksionon'),
  ('35a6c27c-a69a-516d-86f9-57cb1825bd5a'::uuid, 'en', 'Click the link to see whether the page works'),
  ('35a6c27c-a69a-516d-86f9-57cb1825bd5a'::uuid, 'mk', 'Да се кликне линкот за да се види дали страницата работи'),
  ('148b1bd2-4cc0-5032-b3f8-1df047e56592'::uuid, 'sq', 'Nuk e klikon butonin dhe nuk hap bashkëngjitjen'),
  ('148b1bd2-4cc0-5032-b3f8-1df047e56592'::uuid, 'en', 'Do not click the button and do not open the attachment'),
  ('148b1bd2-4cc0-5032-b3f8-1df047e56592'::uuid, 'mk', 'Да не кликнете на копчето и да не го отворите прилогот'),
  ('e5ce234b-644b-51dd-a880-d9a7aab1ec86'::uuid, 'sq', 'Nuk përgjigjet, sepse përgjigjja tregon se adresa është aktive'),
  ('e5ce234b-644b-51dd-a880-d9a7aab1ec86'::uuid, 'en', 'Do not reply, because a reply shows that the address is live'),
  ('e5ce234b-644b-51dd-a880-d9a7aab1ec86'::uuid, 'mk', 'Да не одговарате, бидејќи одговорот покажува дека адресата е активна'),
  ('92412471-e3d9-50ec-897b-c6f7e96cea85'::uuid, 'sq', 'E fshij menjëherë emailin që të mos duket më vonë'),
  ('92412471-e3d9-50ec-897b-c6f7e96cea85'::uuid, 'en', 'Delete the email immediately so that it does not come back later'),
  ('92412471-e3d9-50ec-897b-c6f7e96cea85'::uuid, 'mk', 'Веднаш да го избришете е-мејлот за да не се појави подоцна'),
  ('f626db1e-07f7-5766-9c69-304788108fed'::uuid, 'sq', 'E përcjell te kolegët që të shohin nëse duket e qartë'),
  ('f626db1e-07f7-5766-9c69-304788108fed'::uuid, 'en', 'Forward it to colleagues to see whether it looks obvious'),
  ('f626db1e-07f7-5766-9c69-304788108fed'::uuid, 'mk', 'Да ја препратите на колегите да видите дали изгледа очигледно'),
  ('2623bdb7-c310-5a20-91ed-87168a57ab13'::uuid, 'sq', 'E raporton te ekipi i sigurisë ose me butonin e dedikuar'),
  ('2623bdb7-c310-5a20-91ed-87168a57ab13'::uuid, 'en', 'Report it to the security team or with the dedicated button'),
  ('2623bdb7-c310-5a20-91ed-87168a57ab13'::uuid, 'mk', 'Да го пријавите во тимот за безбедност или со копчето'),
  ('0e065083-6dcb-5608-8a98-41e137995a8d'::uuid, 'sq', 'Pret një ditë të shohet nëse ndodh diçka'),
  ('0e065083-6dcb-5608-8a98-41e137995a8d'::uuid, 'en', 'Waits a day to see whether anything happens'),
  ('0e065083-6dcb-5608-8a98-41e137995a8d'::uuid, 'mk', 'Чека еден ден да види дали ќе се случи нешто'),
  ('f6ba5b2e-b0e8-5bde-b631-e13ce5be51d7'::uuid, 'sq', 'Fshij mesazhin dhe vazhdon me punën e tjera'),
  ('f6ba5b2e-b0e8-5bde-b631-e13ce5be51d7'::uuid, 'en', 'Deletes the message and carries on with other work'),
  ('f6ba5b2e-b0e8-5bde-b631-e13ce5be51d7'::uuid, 'mk', 'Ја брише пораката и продолжува со другата работа'),
  ('4279bc16-58a1-5770-8d78-51b26e2fae66'::uuid, 'sq', 'Ndërpren lidhjen me rrjetin, ndërron fjalëkalimin nga një pajisje tjetër dhe njofton ekipin e sigurisë'),
  ('4279bc16-58a1-5770-8d78-51b26e2fae66'::uuid, 'en', 'Disconnects from the network, changes the password from another device and notifies the security team'),
  ('4279bc16-58a1-5770-8d78-51b26e2fae66'::uuid, 'mk', 'Го прекинува врската со мрежата, ја менува лозинката од друг уред и го известува тимот за безбедност'),
  ('77a93280-d33b-5f9e-9b18-bf8d0f508faf'::uuid, 'sq', 'Klikon përsëri lidhjen për të parë nëse funksionon tani'),
  ('77a93280-d33b-5f9e-9b18-bf8d0f508faf'::uuid, 'en', 'Clicks the link again to see whether it works now'),
  ('77a93280-d33b-5f9e-9b18-bf8d0f508faf'::uuid, 'mk', 'Повторно го кликнува линкот за да види дали сега работи'),
  ('42376996-78e9-51e7-a053-5a1ab4699653'::uuid, 'sq', 'E saktë'),
  ('42376996-78e9-51e7-a053-5a1ab4699653'::uuid, 'en', 'True'),
  ('42376996-78e9-51e7-a053-5a1ab4699653'::uuid, 'mk', 'Тачно'),
  ('e4592549-bd11-5ee7-86d0-ac459ac0e64c'::uuid, 'sq', 'E pasaktë'),
  ('e4592549-bd11-5ee7-86d0-ac459ac0e64c'::uuid, 'en', 'False'),
  ('e4592549-bd11-5ee7-86d0-ac459ac0e64c'::uuid, 'mk', 'Неточно'),
  ('2907fbf7-f145-51b6-ac5c-007bba41287a'::uuid, 'sq', 'Sepse kolegët nuk kanë të drejtë ta hapinë mesazhin'),
  ('2907fbf7-f145-51b6-ac5c-007bba41287a'::uuid, 'en', 'Because colleagues are not allowed to open the message'),
  ('2907fbf7-f145-51b6-ac5c-007bba41287a'::uuid, 'mk', 'Бидејќи колегите не смеат да го отворат пораката'),
  ('c7162bc7-bc2e-5a82-af2f-9c0dc7ebbbd4'::uuid, 'sq', 'Sepse çdo marrës i ri rrit rrezikun që edhe ai të klikojë dhe të shkaktojë dëmtim'),
  ('c7162bc7-bc2e-5a82-af2f-9c0dc7ebbbd4'::uuid, 'en', 'Because every new recipient increases the chance that someone else clicks and causes harm'),
  ('c7162bc7-bc2e-5a82-af2f-9c0dc7ebbbd4'::uuid, 'mk', 'Бидејќи секој нов добитник ја зголемува шансата и некој друг да кликне и да направи штета'),
  ('5db2dd81-d299-525d-9611-3f4d09fec511'::uuid, 'sq', 'Sepse sistemi e bllokon automatikisht mesazhin pas përcjelljes'),
  ('5db2dd81-d299-525d-9611-3f4d09fec511'::uuid, 'en', 'Because the system blocks the message automatically after forwarding'),
  ('5db2dd81-d299-525d-9611-3f4d09fec511'::uuid, 'mk', 'Бидејќи системот автоматски го блокира пораката по препраќањето'),
  ('07bcd8b8-3928-5adf-be56-d225bef15cd3'::uuid, 'sq', 'Sepse mesazhi nuk mund të dërguet më pas nga ky llog'),
  ('07bcd8b8-3928-5adf-be56-d225bef15cd3'::uuid, 'en', 'Because the message cannot be sent again from that account'),
  ('07bcd8b8-3928-5adf-be56-d225bef15cd3'::uuid, 'mk', 'Бидејќи пораката повеќе не може да се испрати од таа сметка'),
  ('007c3794-2f19-5387-8afe-e2238b33e6ef'::uuid, 'sq', 'Të bëjnë të pamundur çdo phishing që arrin te përdoruesit'),
  ('007c3794-2f19-5387-8afe-e2238b33e6ef'::uuid, 'en', 'To make every phishing message that reaches users impossible'),
  ('007c3794-2f19-5387-8afe-e2238b33e6ef'::uuid, 'mk', 'Да го направат невозможен секој фишинг што го добиваат корисниците'),
  ('f0a0568c-c7ec-556c-b1f3-74b4763e3f45'::uuid, 'sq', 'Të ndërpresin shumicën e mesazheve të dëmshme dhe të ruajnë kohën e përdoruesve, pa e zëvendësuar vigjilencon'),
  ('f0a0568c-c7ec-556c-b1f3-74b4763e3f45'::uuid, 'en', 'To stop most harmful messages and save users time, without replacing their own vigilance'),
  ('f0a0568c-c7ec-556c-b1f3-74b4763e3f45'::uuid, 'mk', 'Да ги запират повеќето штетни пораки и да им заштедат време на корисниците, без да ја заменат будноста'),
  ('0a509a3c-b491-55fa-a976-fd938aff49f2'::uuid, 'sq', 'Të shënojnë automatikisht çdo email që i dërgohet punonjësit'),
  ('0a509a3c-b491-55fa-a976-fd938aff49f2'::uuid, 'en', 'To automatically label every email sent to employees'),
  ('0a509a3c-b491-55fa-a976-fd938aff49f2'::uuid, 'mk', 'Да ги означуваат автоматски сите е-мејлови што им се испраќаат на вработените'),
  ('3deae002-ec3a-5236-8283-a4f80b5e9c96'::uuid, 'sq', 'Të bllokojnë çdo email që vjen nga jashtë organizatës'),
  ('3deae002-ec3a-5236-8283-a4f80b5e9c96'::uuid, 'en', 'To block every email that comes from outside the organisation'),
  ('3deae002-ec3a-5236-8283-a4f80b5e9c96'::uuid, 'mk', 'Да ги блокираат сите е-мејлови што доаѓаат од надвор од организацијата'),
  ('7a2322db-873e-5818-8199-838ded00c909'::uuid, 'sq', 'Të përsëriten shkurt trajnime me skenarë nga puna e përditshme'),
  ('7a2322db-873e-5818-8199-838ded00c909'::uuid, 'en', 'To repeat short training sessions built on everyday work scenarios'),
  ('7a2322db-873e-5818-8199-838ded00c909'::uuid, 'mk', 'Да се повторуваат кратки обуки со сценарија од секојдневната работа'),
  ('9c00fa51-33b6-5953-91a1-b1e13c8d619c'::uuid, 'sq', 'Të përdoren simulime të phishing-it për të matur gatishmërinë, me njoftim për stafin'),
  ('9c00fa51-33b6-5953-91a1-b1e13c8d619c'::uuid, 'en', 'To use phishing simulations to measure readiness, with staff informed beforehand'),
  ('9c00fa51-33b6-5953-91a1-b1e13c8d619c'::uuid, 'mk', 'Да се користат симулации на фишинг за мерење на подготовоста, со известување на персоналот'),
  ('0ecf809b-9712-5839-9642-02fecd1813c9'::uuid, 'sq', 'Të ndërpritet çdo diskutim pas trajnimit të parë'),
  ('0ecf809b-9712-5839-9642-02fecd1813c9'::uuid, 'en', 'To stop all discussion after the first training session'),
  ('0ecf809b-9712-5839-9642-02fecd1813c9'::uuid, 'mk', 'Да се престане секоја дискусија по првата обука'),
  ('39f2cd93-79d8-58b8-a0de-555a06ed3c3c'::uuid, 'sq', 'Të përditësohet materiali kur dalin lloje të reja mashtrimi'),
  ('39f2cd93-79d8-58b8-a0de-555a06ed3c3c'::uuid, 'en', 'To update the material whenever new kinds of deception appear'),
  ('39f2cd93-79d8-58b8-a0de-555a06ed3c3c'::uuid, 'mk', 'Да се ажурира материјалот кога се појавуваат нови видови измамничество'),
  ('7b96dc96-7023-5cba-9bfc-c2241a13d84e'::uuid, 'sq', 'I thotë prindit se ka bërë gabim dhe ta ndëshmojë'),
  ('7b96dc96-7023-5cba-9bfc-c2241a13d84e'::uuid, 'en', 'Tells the parent they made a mistake and apologises'),
  ('7b96dc96-7023-5cba-9bfc-c2241a13d84e'::uuid, 'mk', 'Му кажува на родителот дека направил грешка и се извинува'),
  ('bd6da0f0-bbee-5f2f-8f53-a2ae0610866c'::uuid, 'sq', 'I thotë se mesazhi ishte i rremë dhe se prindi duhet të ndryshojë menjëherë çdo gjë'),
  ('bd6da0f0-bbee-5f2f-8f53-a2ae0610866c'::uuid, 'en', 'Says the message was fake and that the parent must change everything right away'),
  ('bd6da0f0-bbee-5f2f-8f53-a2ae0610866c'::uuid, 'mk', 'Ве дека пораката била лажна и дека родителот мора веднаш да смени сè'),
  ('888eebdc-38db-57f0-b837-ad1242b4f827'::uuid, 'sq', 'Diskutojnë mesazhin, ndihmojnë prindin ta raportojë dhe të kontrollojë llogaritë e prekura pa e akuzuar'),
  ('888eebdc-38db-57f0-b837-ad1242b4f827'::uuid, 'en', 'Discusses the message, helps the parent report it and check the affected accounts, without blaming'),
  ('888eebdc-38db-57f0-b837-ad1242b4f827'::uuid, 'mk', 'Го разговараат пораката, му помага на родителот да ја пријави и да ги провери засегнатите сметки, без обвинување'),
  ('1bfd7049-267d-586b-b4a2-3b3884632e59'::uuid, 'sq', 'E përcjell mesazhin në grupin e familjes që të paralajmërojnë të tjerët'),
  ('1bfd7049-267d-586b-b4a2-3b3884632e59'::uuid, 'en', 'Forwards the message to the family group to warn the others'),
  ('1bfd7049-267d-586b-b4a2-3b3884632e59'::uuid, 'mk', 'Ја препраќа пораката во групата на семејството за да ги предупреди останатите'),
  ('aa37a30e-ba11-58fc-92eb-e4e83ae1d5d3'::uuid, 'sq', 'E saktë'),
  ('aa37a30e-ba11-58fc-92eb-e4e83ae1d5d3'::uuid, 'en', 'True'),
  ('aa37a30e-ba11-58fc-92eb-e4e83ae1d5d3'::uuid, 'mk', 'Тачно'),
  ('7efae73a-96eb-5021-be74-7bb42109b440'::uuid, 'sq', 'E pasaktë'),
  ('7efae73a-96eb-5021-be74-7bb42109b440'::uuid, 'en', 'False'),
  ('7efae73a-96eb-5021-be74-7bb42109b440'::uuid, 'mk', 'Неточно'),
  ('8f03d194-13ee-5538-bf52-75721ff48a2b'::uuid, 'sq', 'Fokusoheni te mesazhi dhe te hapat e sigurta, jo te personi'),
  ('8f03d194-13ee-5538-bf52-75721ff48a2b'::uuid, 'en', 'Focus on the message and the safe steps, not on the person'),
  ('8f03d194-13ee-5538-bf52-75721ff48a2b'::uuid, 'mk', 'Да се фокусирате на пораката и на безбедните чекори, не на човекот'),
  ('dfac0956-0b5b-5b98-9f72-2e3364c93e6d'::uuid, 'sq', 'Kontrolloni sesionet e hapura dhe llogaritë e prekura nga pajisjet e ndikshuara'),
  ('dfac0956-0b5b-5b98-9f72-2e3364c93e6d'::uuid, 'en', 'Check the active sessions and the affected accounts on the impacted devices'),
  ('dfac0956-0b5b-5b98-9f72-2e3364c93e6d'::uuid, 'mk', 'Да ги проверите активните сесии и засегнатите сметки на погодените уреди'),
  ('20cd93d6-60c0-54e9-9a03-9b8de74c4fc8'::uuid, 'sq', 'Ndani menjëherë në grup kush ka ''rënë'' në grackë'),
  ('20cd93d6-60c0-54e9-9a03-9b8de74c4fc8'::uuid, 'en', 'Share immediately in a group who has ''fallen'' for it'),
  ('20cd93d6-60c0-54e9-9a03-9b8de74c4fc8'::uuid, 'mk', 'Веднаш во групата да споделите кој „пал“ во капканот'),
  ('1621487b-a6a1-5206-8823-7c7af2d9ed91'::uuid, 'sq', 'Ndihmoni të ndërtojnë një rrugë të sigurt: raportim, ndërrim fjalëkalimi, kontroll i sesioneve'),
  ('1621487b-a6a1-5206-8823-7c7af2d9ed91'::uuid, 'en', 'Help them build a safe path: report, change the password, check the sessions'),
  ('1621487b-a6a1-5206-8823-7c7af2d9ed91'::uuid, 'mk', 'Да им помогнете да изградат безбеден пат: пријава, промена на лозинката, проверка на сесиите'),
  ('f297b19c-ed1b-54df-bd62-213d69a83b5a'::uuid, 'sq', 'Të shkëputet lidhja e internetit ose të fiket rrëfaktori i punës'),
  ('f297b19c-ed1b-54df-bd62-213d69a83b5a'::uuid, 'en', 'Disconnect from the internet or switch off the work router'),
  ('f297b19c-ed1b-54df-bd62-213d69a83b5a'::uuid, 'mk', 'Да се прекине интернет конекцијата или да се изгасне работниот рутер'),
  ('8db75762-c1b3-539d-ad29-5cfd3923bcc5'::uuid, 'sq', 'Të mbyllet faqja dhe të vazhdohet puna, sepse skedari nuk ka shkaktuar dëm'),
  ('8db75762-c1b3-539d-ad29-5cfd3923bcc5'::uuid, 'en', 'Close the page and carry on working, since the file caused no harm'),
  ('8db75762-c1b3-539d-ad29-5cfd3923bcc5'::uuid, 'mk', 'Да се затвори страницата и да се продолжи со работата, бидејќи документот не наштетил'),
  ('d40a2310-7a02-5e6b-a90b-32a1b4ff6135'::uuid, 'sq', 'Të ndryshohet fjalëkalimi më vonë, pas mbledhjes javore'),
  ('d40a2310-7a02-5e6b-a90b-32a1b4ff6135'::uuid, 'en', 'Change the password later, after the weekly meeting'),
  ('d40a2310-7a02-5e6b-a90b-32a1b4ff6135'::uuid, 'mk', 'Да се промени лозинката подоцна, по неделниот состанок'),
  ('58299880-ef8b-5621-8754-e45225a22fb1'::uuid, 'sq', 'Të fshihet emaili që kolegët të mos shqetësohen'),
  ('58299880-ef8b-5621-8754-e45225a22fb1'::uuid, 'en', 'Delete the email so that colleagues do not worry'),
  ('58299880-ef8b-5621-8754-e45225a22fb1'::uuid, 'mk', 'Да се избрише мејлуот за да не се возмурат колегите'),
  ('679ed054-0fc5-5e7a-b56b-c1581ba43b4c'::uuid, 'sq', 'Njoftoni kanalin e raportimit sa më shpejt'),
  ('679ed054-0fc5-5e7a-b56b-c1581ba43b4c'::uuid, 'en', 'Notify the reporting channel as soon as possible'),
  ('679ed054-0fc5-5e7a-b56b-c1581ba43b4c'::uuid, 'mk', 'Да го известите каналот за пријавување што е можно поскоро'),
  ('03e8f709-3c35-5d98-a56b-c53de2f13e7b'::uuid, 'sq', 'Ruani emailin dhe skedarin si prova, pa i fshirë'),
  ('03e8f709-3c35-5d98-a56b-c53de2f13e7b'::uuid, 'en', 'Keep the email and the file as evidence and do not delete them'),
  ('03e8f709-3c35-5d98-a56b-c53de2f13e7b'::uuid, 'mk', 'Да ги зачувате мејлуот и документот како докази и да не ги бришете'),
  ('c772610f-c533-58ae-a5ec-dfc8f617874a'::uuid, 'sq', 'Kontrolloni postin për mesazhe të dërguara nga llogaria juaj'),
  ('c772610f-c533-58ae-a5ec-dfc8f617874a'::uuid, 'en', 'Check your mailbox for messages sent from your own account'),
  ('c772610f-c533-58ae-a5ec-dfc8f617874a'::uuid, 'mk', 'Да ги проверите своите пораки за испратени од вашата сметка'),
  ('0ef56410-c797-5538-a428-14185451be35'::uuid, 'sq', 'Dërgoni një njoftim te të gjithë kolegët se keni klikuar'),
  ('0ef56410-c797-5538-a428-14185451be35'::uuid, 'en', 'Send a notice to all colleagues that you clicked'),
  ('0ef56410-c797-5538-a428-14185451be35'::uuid, 'mk', 'Да испратите известување до сите колеги дека сте кликнале'),
  ('878fdf75-e431-5d63-8330-1e208a2c3bc6'::uuid, 'sq', 'Pretni deri nesër për të parë nëse del ndonjë problem'),
  ('878fdf75-e431-5d63-8330-1e208a2c3bc6'::uuid, 'en', 'Wait until tomorrow to see whether any problem appears'),
  ('878fdf75-e431-5d63-8330-1e208a2c3bc6'::uuid, 'mk', 'Да почекате до утре да видите дали ќе се појави проблем'),
  ('80320c1f-eaf3-5455-8708-6e69025d65d4'::uuid, 'sq', 'Të njoftojë menjëherë kanalin e raportimit dhe të ndiqë rrjedhën e parë veprimesh'),
  ('80320c1f-eaf3-5455-8708-6e69025d65d4'::uuid, 'en', 'Notify the reporting channel immediately and follow the first sequence of steps'),
  ('80320c1f-eaf3-5455-8708-6e69025d65d4'::uuid, 'mk', 'Веднаш да го извести каналот за пријавување и да ја следи првата низа постапки'),
  ('65875671-e4ee-50a5-85cc-562d0113b183'::uuid, 'sq', 'Të pretë deri të nesër për të parë nëse llogaria ka ndryshuar'),
  ('65875671-e4ee-50a5-85cc-562d0113b183'::uuid, 'en', 'Wait until tomorrow to see whether the account has changed'),
  ('65875671-e4ee-50a5-85cc-562d0113b183'::uuid, 'mk', 'Да почека до утре да види дали сметката се променила'),
  ('a37225bd-dd72-5200-b054-b364a6697c4d'::uuid, 'sq', 'Të shkruajë përsëri kolegut për të kërkuar sqarim'),
  ('a37225bd-dd72-5200-b054-b364a6697c4d'::uuid, 'en', 'Reply to the colleague asking for clarification'),
  ('a37225bd-dd72-5200-b054-b364a6697c4d'::uuid, 'mk', 'Да му одговори на колегата барајќи појаснување'),
  ('bf93b83f-9896-5b6d-8d05-a1ee05b7ae82'::uuid, 'sq', 'Të fshijë emailin dhe të mos u thotë askujt'),
  ('bf93b83f-9896-5b6d-8d05-a1ee05b7ae82'::uuid, 'en', 'Delete the email and tell nobody'),
  ('bf93b83f-9896-5b6d-8d05-a1ee05b7ae82'::uuid, 'mk', 'Да го избрише мејлуот и да не каже на никого'),
  ('d42eeb02-39f0-5611-af7f-4b80fcce486b'::uuid, 'sq', 'E saktë'),
  ('d42eeb02-39f0-5611-af7f-4b80fcce486b'::uuid, 'en', 'True'),
  ('d42eeb02-39f0-5611-af7f-4b80fcce486b'::uuid, 'mk', 'Тачно'),
  ('1eb42ef0-b352-56bc-afdd-2d3d7bc1470c'::uuid, 'sq', 'E pasaktë'),
  ('1eb42ef0-b352-56bc-afdd-2d3d7bc1470c'::uuid, 'en', 'False'),
  ('1eb42ef0-b352-56bc-afdd-2d3d7bc1470c'::uuid, 'mk', 'Неточно'),
  ('5819724b-ba85-54ba-ad9e-ac7151def280'::uuid, 'sq', 'Çfarë lidhje u klikua dhe në çfarë ore'),
  ('5819724b-ba85-54ba-ad9e-ac7151def280'::uuid, 'en', 'Which link was clicked and at what time'),
  ('5819724b-ba85-54ba-ad9e-ac7151def280'::uuid, 'mk', 'Која врска е кликната и во кое време'),
  ('d94edd9f-b4c5-58ce-8087-6c1ea8f9e3c6'::uuid, 'sq', 'A u vendos fjalëkalimi dhe a u shfaq ndonjë dritarje kërkese'),
  ('d94edd9f-b4c5-58ce-8087-6c1ea8f9e3c6'::uuid, 'en', 'Whether a password was entered and whether a prompt appeared'),
  ('d94edd9f-b4c5-58ce-8087-6c1ea8f9e3c6'::uuid, 'mk', 'Дали е внесена лозинка и дали се појавил прозорец со барање'),
  ('d4af9f9b-a5d7-5f54-a929-efb8b6a7d7ce'::uuid, 'sq', 'Çfarë vepruat menjëherë pas klikimit'),
  ('d4af9f9b-a5d7-5f54-a929-efb8b6a7d7ce'::uuid, 'en', 'What you did immediately after the click'),
  ('d4af9f9b-a5d7-5f54-a929-efb8b6a7d7ce'::uuid, 'mk', 'Што сте направиле веднаш по кликот'),
  ('4b53f064-fd06-5162-921f-9e6ffe48ebd0'::uuid, 'sq', 'Kush mendoni ju se është mashtruesi'),
  ('4b53f064-fd06-5162-921f-9e6ffe48ebd0'::uuid, 'en', 'Who you think the deceiver is'),
  ('4b53f064-fd06-5162-921f-9e6ffe48ebd0'::uuid, 'mk', 'Кој мислите дека е измамникот'),
  ('aa35a7d0-7d69-5bce-920a-6623bd514a2b'::uuid, 'sq', 'Cilin koleg duhet të ndëshktoni'),
  ('aa35a7d0-7d69-5bce-920a-6623bd514a2b'::uuid, 'en', 'Which colleague should be punished'),
  ('aa35a7d0-7d69-5bce-920a-6623bd514a2b'::uuid, 'mk', 'Кој колега треба да се казни'),
  ('0278aac6-fb1f-50f5-9f14-ea42dd6e5914'::uuid, 'sq', 'Verifikimi bëhet me një kanal të dytë, jo me përgjigje në të njëjtin mesazh'),
  ('0278aac6-fb1f-50f5-9f14-ea42dd6e5914'::uuid, 'en', 'Verification happens through a second channel, not by replying to the same message'),
  ('0278aac6-fb1f-50f5-9f14-ea42dd6e5914'::uuid, 'mk', 'Потврдата се врши преку втор канал, а не со одговор во истата порака'),
  ('cdf7f070-1b31-5248-908f-a30a8f58c615'::uuid, 'sq', 'Deri sa të arrijë përgjigja nga furnitori nuk nevojitet asnjë veprim tjetër'),
  ('cdf7f070-1b31-5248-908f-a30a8f58c615'::uuid, 'en', 'No further action is needed until the supplier replies'),
  ('cdf7f070-1b31-5248-908f-a30a8f58c615'::uuid, 'mk', 'Не е потребно никакво друго дејствие сè додека добавувачот не одговори'),
  ('542d6269-e10f-5fbf-909d-5674bffea244'::uuid, 'sq', 'Mjafton një konfirmim i shkurtër me email nga një koleg'),
  ('542d6269-e10f-5fbf-909d-5674bffea244'::uuid, 'en', 'A short confirmation by email from a colleague is enough'),
  ('542d6269-e10f-5fbf-909d-5674bffea244'::uuid, 'mk', 'Доста е кратка потврда по мејл од колега'),
  ('cdc350d0-e0a2-5229-b5b4-0eaa3db1de6e'::uuid, 'sq', 'Verifikimi kërkohet vetëm kur shuma kalon një pragë të caktuar'),
  ('cdc350d0-e0a2-5229-b5b4-0eaa3db1de6e'::uuid, 'en', 'Verification is only required when the amount passes a certain threshold'),
  ('cdc350d0-e0a2-5229-b5b4-0eaa3db1de6e'::uuid, 'mk', 'Потврдата е потребна само кога износот ја надминува одредената граница'),
  ('1bc414ed-4dcd-57fe-8291-82803ff8968f'::uuid, 'sq', 'Ndryshim i numrit të llogarisë bankare'),
  ('1bc414ed-4dcd-57fe-8291-82803ff8968f'::uuid, 'en', 'A change of the bank account number'),
  ('1bc414ed-4dcd-57fe-8291-82803ff8968f'::uuid, 'mk', 'Промена на бројот на банковска сметка'),
  ('67911942-545b-5a83-a37f-9729fa355a72'::uuid, 'sq', 'Afat shumë i shkurtër për të dhënë miratimin'),
  ('67911942-545b-5a83-a37f-9729fa355a72'::uuid, 'en', 'A very short deadline to give the approval'),
  ('67911942-545b-5a83-a37f-9729fa355a72'::uuid, 'mk', 'Многу краток рок за давање согласност'),
  ('b331025e-9635-5249-bb9e-2c25572d4756'::uuid, 'sq', 'Email që nuk i ngjan tonit të zakonshëm të paletit'),
  ('b331025e-9635-5249-bb9e-2c25572d4756'::uuid, 'en', 'An email that does not match the usual tone of the partner'),
  ('b331025e-9635-5249-bb9e-2c25572d4756'::uuid, 'mk', 'Порака што не одговара на вообичаениот тон на партнерот'),
  ('7731d2c0-e24f-5269-b6fd-7b4789e92516'::uuid, 'sq', 'Lidhje që dërgon te faqe që nuk është domain-i i zyrtar'),
  ('7731d2c0-e24f-5269-b6fd-7b4789e92516'::uuid, 'en', 'A link that leads to a page outside the official domain'),
  ('7731d2c0-e24f-5269-b6fd-7b4789e92516'::uuid, 'mk', 'Врска што води до страница надвор од официјалниот домен'),
  ('49b55906-5bb1-5dfc-91ee-4f8f916785d2'::uuid, 'sq', 'Faturë me të njëjtat të dhëna bankare si faktura e mëparshme'),
  ('49b55906-5bb1-5dfc-91ee-4f8f916785d2'::uuid, 'en', 'An invoice with the same bank details as the previous invoice'),
  ('49b55906-5bb1-5dfc-91ee-4f8f916785d2'::uuid, 'mk', 'Фактура со истите банковски податоци како претходната фактура'),
  ('3bf481a8-ef96-5fa0-a59c-978927137b2c'::uuid, 'sq', 'Të telefonojë furnitorin me numrin nga kontrata ekzistuese dhe të kërkojë konfirmim të shkruar'),
  ('3bf481a8-ef96-5fa0-a59c-978927137b2c'::uuid, 'en', 'Call the supplier on the number from the existing contract and ask for written confirmation'),
  ('3bf481a8-ef96-5fa0-a59c-978927137b2c'::uuid, 'mk', 'Да се јави на добавувачот со бројот од постоечкиот договор и да побара писмена потврда'),
  ('0a6c9f18-d899-5f23-a518-c50aa8ca906e'::uuid, 'sq', 'Të pranojë ndryshimin sepse dokumenti duket i rregullt dhe afati është i shkurtër'),
  ('0a6c9f18-d899-5f23-a518-c50aa8ca906e'::uuid, 'en', 'Accept the change because the document looks tidy and the deadline is short'),
  ('0a6c9f18-d899-5f23-a518-c50aa8ca906e'::uuid, 'mk', 'Да ја прифати промената бидејќи документот изгледа уредно и рокот е краток'),
  ('6350f488-ed64-5fa2-856e-1c77e1b9f4f0'::uuid, 'sq', 'Të kërkojë nga një koleg që ta verifikojë me mesazh'),
  ('6350f488-ed64-5fa2-856e-1c77e1b9f4f0'::uuid, 'en', 'Ask a colleague to verify it by message'),
  ('6350f488-ed64-5fa2-856e-1c77e1b9f4f0'::uuid, 'mk', 'Да побара од колега да ја провери со порака'),
  ('dbc18dd0-2038-570b-99b5-dd2bda4bc051'::uuid, 'sq', 'Të ndryshojë vetëm llogarinë bankare dhe të ruajë të vjetrën si rezervë'),
  ('dbc18dd0-2038-570b-99b5-dd2bda4bc051'::uuid, 'en', 'Change only the bank account and keep the old one as a backup'),
  ('dbc18dd0-2038-570b-99b5-dd2bda4bc051'::uuid, 'mk', 'Да ја смени само банковската сметка и да ја задржи старата како резолва'),
  ('1b0bd9c9-896b-58b6-b24c-e5721fec6510'::uuid, 'sq', 'E saktë'),
  ('1b0bd9c9-896b-58b6-b24c-e5721fec6510'::uuid, 'en', 'True'),
  ('1b0bd9c9-896b-58b6-b24c-e5721fec6510'::uuid, 'mk', 'Тачно'),
  ('7ef40758-1a7b-5f84-afe0-9c2b8dd0666b'::uuid, 'sq', 'E pasaktë'),
  ('7ef40758-1a7b-5f84-afe0-9c2b8dd0666b'::uuid, 'en', 'False'),
  ('7ef40758-1a7b-5f84-afe0-9c2b8dd0666b'::uuid, 'mk', 'Неточно'),
  ('b17a1def-7b82-57e9-978a-d08987319046'::uuid, 'sq', 'Çfarë ndodhi'),
  ('b17a1def-7b82-57e9-978a-d08987319046'::uuid, 'en', 'What happened'),
  ('b17a1def-7b82-57e9-978a-d08987319046'::uuid, 'mk', 'Што се случи'),
  ('89f5020a-2efa-52c8-8c7c-1378dfa84019'::uuid, 'sq', 'Kur ndodhi'),
  ('89f5020a-2efa-52c8-8c7c-1378dfa84019'::uuid, 'en', 'When it happened'),
  ('89f5020a-2efa-52c8-8c7c-1378dfa84019'::uuid, 'mk', 'Кога се случи'),
  ('fd11921d-6889-54f1-94ad-d21fbf2a6c44'::uuid, 'sq', 'Çfarë vepruat'),
  ('fd11921d-6889-54f1-94ad-d21fbf2a6c44'::uuid, 'en', 'What you did'),
  ('fd11921d-6889-54f1-94ad-d21fbf2a6c44'::uuid, 'mk', 'Што сте направиле'),
  ('9751264b-9ff3-58d2-8993-41d47dfb7206'::uuid, 'sq', 'Një vlerësim i plotë i fajtorit'),
  ('9751264b-9ff3-58d2-8993-41d47dfb7206'::uuid, 'en', 'A full assessment of the culprit'),
  ('9751264b-9ff3-58d2-8993-41d47dfb7206'::uuid, 'mk', 'Целосна проценка на виновникот'),
  ('1cf063ef-0739-5900-aa31-480864a2b70a'::uuid, 'sq', 'Një propozim mëseje ndëshkimi për kolegët'),
  ('1cf063ef-0739-5900-aa31-480864a2b70a'::uuid, 'en', 'A proposed punishment for the colleagues'),
  ('1cf063ef-0739-5900-aa31-480864a2b70a'::uuid, 'mk', 'Предлог за казнување на колегите'),
  ('4e6542f6-7696-5635-aed0-cb3484cbd3f8'::uuid, 'sq', 'Sepse mbulon çdo orë të ditës, ndërsa filtrimi nuk e ndalon mesazhin nga kolegu i besuar'),
  ('4e6542f6-7696-5635-aed0-cb3484cbd3f8'::uuid, 'en', 'Because it works every hour of the day, while filtering does not stop the message from a trusted colleague'),
  ('4e6542f6-7696-5635-aed0-cb3484cbd3f8'::uuid, 'mk', 'Бидејќи работи секој час од деноноќе, а филтрирањето не ја забарува пораката од доверлив колега'),
  ('a2c0b291-9103-56fc-be60-577da20d9802'::uuid, 'sq', 'Sepse zëvendëson plotësisht filtrimin e postës dhe antivirusin'),
  ('a2c0b291-9103-56fc-be60-577da20d9802'::uuid, 'en', 'Because it fully replaces mail filtering and antivirus software'),
  ('a2c0b291-9103-56fc-be60-577da20d9802'::uuid, 'mk', 'Бидејќи целосно го заменува филтрирањето на пошта и антивирусната програма'),
  ('f81659bc-1a60-5616-ba3a-521c5627d4f8'::uuid, 'sq', 'Sepse kërkon vetëm një orë në vit për çdo punonjës'),
  ('f81659bc-1a60-5616-ba3a-521c5627d4f8'::uuid, 'en', 'Because it requires only one hour per year for each employee'),
  ('f81659bc-1a60-5616-ba3a-521c5627d4f8'::uuid, 'mk', 'Бидејќи бара само еден час годишно за секој вработен'),
  ('e3bac3cf-eaba-5a35-9854-b25656718ec0'::uuid, 'sq', 'Sepse është kusht i licencës së softverit të organizatës'),
  ('e3bac3cf-eaba-5a35-9854-b25656718ec0'::uuid, 'en', 'Because it is a condition of the organisation''s software licence'),
  ('e3bac3cf-eaba-5a35-9854-b25656718ec0'::uuid, 'mk', 'Бидејќи е услов на лиценцата на софтверот во организацијата'),
  ('4a6a74c6-e09a-58f2-a111-d4f71c47cd68'::uuid, 'sq', 'Kush raporton dhe në çfarë kanali'),
  ('4a6a74c6-e09a-58f2-a111-d4f71c47cd68'::uuid, 'en', 'Who reports and through which channel'),
  ('4a6a74c6-e09a-58f2-a111-d4f71c47cd68'::uuid, 'mk', 'Кој пријавува и преку кој канал'),
  ('2036a7e9-6fc3-57bc-8e17-58f8148bc466'::uuid, 'sq', 'Brenda çfarë afati duhet bërë raporti'),
  ('2036a7e9-6fc3-57bc-8e17-58f8148bc466'::uuid, 'en', 'Within what deadline the report must be made'),
  ('2036a7e9-6fc3-57bc-8e17-58f8148bc466'::uuid, 'mk', 'Во кој рок мора да се направи пријавата'),
  ('d07bda35-959b-5dce-94c8-1e1cfa267854'::uuid, 'sq', 'Çfarë ndodh me fjalëkalimin që është dhënë'),
  ('d07bda35-959b-5dce-94c8-1e1cfa267854'::uuid, 'en', 'What happens to the password that was entered'),
  ('d07bda35-959b-5dce-94c8-1e1cfa267854'::uuid, 'mk', 'Што се случува со лозинката што била внесена'),
  ('b9cd361a-006a-5901-b72d-7e5ceece68dd'::uuid, 'sq', 'Lista e plotë e punonjësve që kanë bërë gabime më parë'),
  ('b9cd361a-006a-5901-b72d-7e5ceece68dd'::uuid, 'en', 'The full list of employees who made mistakes in the past'),
  ('b9cd361a-006a-5901-b72d-7e5ceece68dd'::uuid, 'mk', 'Целосната листа на вработени што направиле грешки во минатото'),
  ('fddb0c06-04a7-56c6-b7ff-5c52516b221b'::uuid, 'sq', 'Modeli i fjalëkalimeve të përdorura nga stafi'),
  ('fddb0c06-04a7-56c6-b7ff-5c52516b221b'::uuid, 'en', 'The pattern of passwords used by the staff'),
  ('fddb0c06-04a7-56c6-b7ff-5c52516b221b'::uuid, 'mk', 'Шаблонот на лозинките што ги користат вработените'),
  ('20026dbb-3bdc-5f97-a281-b119f87f4984'::uuid, 'sq', 'Të investohet në filtrim më të mirë të postës ose trajnim shtesë për ekipin, bazuar në shumën e llogaritur'),
  ('20026dbb-3bdc-5f97-a281-b119f87f4984'::uuid, 'en', 'To invest in better mail filtering or extra training for the team, based on the calculated amount'),
  ('20026dbb-3bdc-5f97-a281-b119f87f4984'::uuid, 'mk', 'Да се инвестира во подобро филтрирање на поштата или во дополнителна обука за тимот, врз основа на пресметаниот износ'),
  ('5ef402b2-48b2-51a7-afcc-955e8dee04b0'::uuid, 'sq', 'Të ndërpriten menjëherë të gjithë punonjësit që kanë qenë pjesë e zinxhirit'),
  ('5ef402b2-48b2-51a7-afcc-955e8dee04b0'::uuid, 'en', 'To immediately suspend all employees who were part of the chain'),
  ('5ef402b2-48b2-51a7-afcc-955e8dee04b0'::uuid, 'mk', 'Веднаш да се суспендираат сите вработени што биле дел од ланецот'),
  ('d2626b72-ec96-5f3f-bd95-7ecd3854ac6d'::uuid, 'sq', 'Të mos ndërpritet asgjë, sepse incidenti u mbyll vetë'),
  ('d2626b72-ec96-5f3f-bd95-7ecd3854ac6d'::uuid, 'en', 'Not to interrupt anything, because the incident closed itself'),
  ('d2626b72-ec96-5f3f-bd95-7ecd3854ac6d'::uuid, 'mk', 'Да не се прекине ништо, бидејќи инцидентот сам се затвори'),
  ('73044298-2ba3-5549-bfdd-34be084bce94'::uuid, 'sq', 'Të ndahen shpenzimet te njësia që ka pësuar dëmin'),
  ('73044298-2ba3-5549-bfdd-34be084bce94'::uuid, 'en', 'To split the costs onto the unit that suffered the damage'),
  ('73044298-2ba3-5549-bfdd-34be084bce94'::uuid, 'mk', 'Да се поделат трошоците на единицата што го претрпела штетата'),
  ('0dafbafe-46ca-57ca-8491-a2ae25668ee9'::uuid, 'sq', 'E saktë'),
  ('0dafbafe-46ca-57ca-8491-a2ae25668ee9'::uuid, 'en', 'True'),
  ('0dafbafe-46ca-57ca-8491-a2ae25668ee9'::uuid, 'mk', 'Тачно'),
  ('612286f9-6d7d-5e0d-b72d-168d6248f9a5'::uuid, 'sq', 'E pasaktë'),
  ('612286f9-6d7d-5e0d-b72d-168d6248f9a5'::uuid, 'en', 'False'),
  ('612286f9-6d7d-5e0d-b72d-168d6248f9a5'::uuid, 'mk', 'Неточно'),
  ('4f7947f7-c1a7-581e-871a-56ba8de81328'::uuid, 'sq', 'Një mesazh i rremë praktik për punonjësit çdo tremujor'),
  ('4f7947f7-c1a7-581e-871a-56ba8de81328'::uuid, 'en', 'A realistic deceptive message for employees every quarter'),
  ('4f7947f7-c1a7-581e-871a-56ba8de81328'::uuid, 'mk', 'Една реална измамничка порака за вработените секој квартал'),
  ('fccae75e-1683-5582-9889-164306591ce0'::uuid, 'sq', 'Simulim phishing-i me reagim nga ekipi'),
  ('fccae75e-1683-5582-9889-164306591ce0'::uuid, 'en', 'A phishing simulation with feedback from the team'),
  ('fccae75e-1683-5582-9889-164306591ce0'::uuid, 'mk', 'Фишинг симулација со повратна информација од тимот'),
  ('36a64e00-d276-5e4b-866a-bc6a891bc3e8'::uuid, 'sq', 'Sesion ku punonjësit nisin rastet e tyre'),
  ('36a64e00-d276-5e4b-866a-bc6a891bc3e8'::uuid, 'en', 'A session where employees raise their own cases'),
  ('36a64e00-d276-5e4b-866a-bc6a891bc3e8'::uuid, 'mk', 'Сесија на која вработените ги подигнуваат своите случаеви'),
  ('cf563656-9fb6-5fbe-be51-53761b7e8129'::uuid, 'sq', 'Një prezantim i gjatë një herë në vit para pranimit të sistemit'),
  ('cf563656-9fb6-5fbe-be51-53761b7e8129'::uuid, 'en', 'One long presentation per year before the system rollout'),
  ('cf563656-9fb6-5fbe-be51-53761b7e8129'::uuid, 'mk', 'Една долга презентација годишно пред вклучувањето на системот'),
  ('44f95fad-55b5-5659-81da-065298a43b47'::uuid, 'sq', 'Test me shkrim të fjalëkalimeve të përdorura nga stafi'),
  ('44f95fad-55b5-5659-81da-065298a43b47'::uuid, 'en', 'A written test of the passwords used by the staff'),
  ('44f95fad-55b5-5659-81da-065298a43b47'::uuid, 'mk', 'Тест со пишување на лозинките што ги користат вработените')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ------------------------------------------------------------ exam_questions
insert into public.exam_questions (id, course_id, type, sort_order, points)
select v.id, c.id, v.type, v.sort_order, v.points
from (values
  ('254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, 'single', 1, 10),
  ('ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, 'multi', 2, 10),
  ('db8ba018-344a-5280-a2b3-66662e99e230'::uuid, 'scenario', 3, 10),
  ('914c0d38-de1b-54f6-a4b5-b081ff7cd743'::uuid, 'true_false', 4, 10),
  ('2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, 'single', 5, 10),
  ('ca3cf890-710a-544f-947f-55c487f50b75'::uuid, 'single', 6, 10),
  ('c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, 'multi', 7, 10),
  ('b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, 'scenario', 8, 10),
  ('f4d7054b-910c-5fb0-9aaf-3bce28dfc16a'::uuid, 'true_false', 9, 10),
  ('a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, 'multi', 10, 10),
  ('a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, 'single', 11, 10),
  ('c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, 'multi', 12, 10),
  ('72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, 'scenario', 13, 10),
  ('e9d80c79-ba10-585b-84d7-9f5ca5e4f4e8'::uuid, 'true_false', 14, 10),
  ('da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, 'single', 15, 10),
  ('0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, 'single', 16, 10),
  ('0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, 'multi', 17, 15),
  ('bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, 'scenario', 18, 10),
  ('994702fb-8200-58c9-aa0c-ec68456f4c0a'::uuid, 'true_false', 19, 5),
  ('b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, 'multi', 20, 15)
) as v(id, type, sort_order, points)
cross join (select id from public.courses where slug = 'phishing-social-engineering') c
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ exam_question_translations
insert into public.exam_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, 'sq', 'Një punonjës merr kërkesë për të ndryshuar të dhënat bankare nga një mesazh. Cili është rregulli i saktë?', 'Mesazhi vjen nga adresa e dukshme e kontrollit të cilës dërgon ndryshimet gjatë gjendjes së jashtëme.', 'Ndryshimet zbatohen nga burimi zyrtar. Ku gjendet: në pjesën “Parimi i verifikimit në kanal tjetër”.'),
  ('254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, 'en', 'An employee receives a request to change bank details through a message. What is the correct rule?', 'The message comes from the visible address of the person who sends changes while on leave.', 'Changes are applied from the official source. Find this: in the section “The principle of verification through another channel”.'),
  ('254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, 'mk', 'Вработен добива барање за промена на банкарски податоци преку порака. Кој е правилното правило?', 'Пораката доаѓа од видливиот адрес на контролерот што испраќа промени за време на отсутство.', 'Промените се применуваат од официјалниот извор. Каде се наоѓа: во делот „Принципот на проверка преку друг канал“.'),
  ('ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, 'sq', 'Cilat janë shenja që tregojnë se një mesazh është phishing, pavarësisht nga ku vjen? Zgjidh të gjitha që vlejnë.', 'Mesazhi vjen nga një kanal i panjohur dhe përmban një afat kohor të shkurtër.', 'Tri shenja të njëjtat në çdo kanal. Ku gjendet: në pjesën “Katër shenjat kryesore”.'),
  ('ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, 'en', 'Which signs show that a message is phishing, no matter where it comes from? Select all that apply.', 'The message comes from an unknown channel and contains a short deadline.', 'The same three signs in every channel. Find this: in the section “The four main signs”.'),
  ('ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, 'mk', 'Кои знаци покажуваат дека пораката е фишинг, без оглед на тоа од каде доаѓа? Изберете ги сите што важат.', 'Пораката доаѓа од непознат канал и содржи краток рок.', 'Истите три знаци во секој канал. Каде се наоѓа: во делот „Четирите главни знаци“.'),
  ('db8ba018-344a-5280-a2b3-66662e99e230'::uuid, 'sq', 'Një nxënës merr mesazh: “Uregull i ri i shkollës: paguaje 5 euro në këtë lidhje për të ruajtur vendin në klasë”, me afat deri nesër. Cili është veprimi i duhur?', 'Mesazhi përmban emrin e shkollës dhe logon, dhe duket për një nxënës të vetëm.', 'Rregulli i rremë kontrollohet jashtë mesazhit. Ku gjendet: në pjesën “Parimi i verifikimit në kanal tjetër”.'),
  ('db8ba018-344a-5280-a2b3-66662e99e230'::uuid, 'en', 'A student receives a message: “New school rule: pay 5 euros on this link to keep your place in the class”, with a deadline of tomorrow. What is the correct action?', 'The message contains the school name and the logo, and looks aimed at a single student.', 'The false rule is checked outside the message. Find this: in the section “The principle of verification through another channel”.'),
  ('db8ba018-344a-5280-a2b3-66662e99e230'::uuid, 'mk', 'Ученик добива порака: „Ново правило во училиштето: платете 5 евра на овој линк за да го задржите местото во одделението“, со рок до утре. Кој е вистинскиот постапок?', 'Пораката го содржи името и логото на училиштето и изгледа насочена кон еден ученик.', 'Лажното правило се проверува надвор од пораката. Каде се наоѓа: во делот „Принципот на проверка преку друг канал“.'),
  ('914c0d38-de1b-54f6-a4b5-b081ff7cd743'::uuid, 'sq', 'Nëse një mesazh përmend emrin tuaj dhe informacionet personale, atëherë me siguri ka ardhur nga personi që thuhet.', 'Mesazhi përmend shkollën, klasën dhe orarin që mësuesi e ka dhënë javën e kaluar.', 'Të dhënat personale janë të lehta për t''u gjetur. Ku gjendet: në pjesën “Smishing: phishing-i në mesazh”.'),
  ('914c0d38-de1b-54f6-a4b5-b081ff7cd743'::uuid, 'en', 'If a message mentions your name and personal details, it has certainly come from the person it names.', 'The message mentions the school, the class and the schedule the teacher gave last week.', 'Personal details are easy to find. Find this: in the section “Smishing: phishing in messages”.'),
  ('914c0d38-de1b-54f6-a4b5-b081ff7cd743'::uuid, 'mk', 'Ако пораката ги споменува вашето име и личните податоци, тогаш секако дошла од лицето што се наведува.', 'Пораката ги споменува училиштето, одделението и распоредот што наставникот го дал минатата недела.', 'Личните податоци се лесно наоѓаат. Каде се наоѓа: во делот „Смишинг: фишинг во пораки“.'),
  ('2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, 'sq', 'Një punonjës merr telefonat nga numri zyrtar i informacionit teknik dhe kërkohet të hapet një faqe për “riparim të sistemit”. Çfarë duhet bërë?', 'Numri që shfaqet është numri i printuar në udhëzuesin e punonjësve të rinj.', 'Numri zyrtar nuk e zëvendëson kontrollin. Ku gjendet: në pjesën “Vishing: phishing-i në telefon”.'),
  ('2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, 'en', 'An employee receives a call from the official technical support number and is asked to open a page for a “system repair”. What should be done?', 'The number shown is the number printed in the onboarding guide for new employees.', 'An official number does not replace verification. Find this: in the section “Vishing: phishing over the phone”.'),
  ('2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, 'mk', 'Вработен добива повик од официјалниот број на техничката поддршка и од него се бара да отвори страница за „поправка на системот“. Што треба да се направи?', 'Прикажаниот број е бројот испечатен во водичот за новите вработени.', 'Официјалниот број не ја заменува проверката. Каде се наоѓа: во делот „Вишинг: фишинг преку телефон“.'),
  ('ca3cf890-710a-544f-947f-55c487f50b75'::uuid, 'sq', 'Një mesazh kërkon që të ndani kodin që vjen me SMS, me arsyen “për konfirmim”. Cili është rregulli i saktë?', 'Mesazhi vjen nga një numër që nuk e njihni, në orën 21:15.', 'Asnjë kërkesë nuk e vlen arsyeja për të dhënë kodin. Ku gjendet: në pjesën “Verifikimi që i shpërthen mashtrimit”.'),
  ('ca3cf890-710a-544f-947f-55c487f50b75'::uuid, 'en', 'A message asks you to share the code that arrives by SMS, with the reason “for confirmation”. What is the correct rule?', 'The message comes from a number you do not know, at 21:15.', 'No request justifies handing over a code. Find this: in the section “Verification that breaks the trick”.'),
  ('ca3cf890-710a-544f-947f-55c487f50b75'::uuid, 'mk', 'Порачка бара да го споделите кодот што го добивате по SMS, со причина „за потврда“. Која е правилната правило?', 'Пораката доаѓа од непознат број, во 21:15.', 'Ниту едно барање не го оправдува давањето код. Каде се наоѓа: во делот „Проверката што ја раскинува мамичката“.'),
  ('c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, 'sq', 'Cili nga këto tregojnë se një mesazh është përpjekje phishing-i? (zgjidh të gjitha që vlejnë)', 'Mesazhi përmban edhe një dhuratë që nuk i përshtatet asnjë situate reale pune.', 'Ngrohtësia dhe qartësia nuk janë shenja phishing-i. Ku gjendet: në pjesën “Emocionet si karburant”.'),
  ('c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, 'en', 'Which of these indicate that a message is a phishing attempt? (choose all that apply)', 'The message also includes a gift that does not fit any real work situation.', 'Warmth and clarity are not phishing signs. Find this: in the section “Emotions as fuel”.'),
  ('c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, 'mk', 'Кои од овие покажуваат дека пораката е обид за фишинг? (изберете ги сите што важат)', 'Пораката содржи и подарок што не одговара на никаква реална работна ситуација.', 'Топлината и јасноста не се знаци за фишинг. Каде се наоѓа: во делот „Емоциите како гориво“.'),
  ('b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, 'sq', 'Një student merr mesazh nga “universiteti” që thotë se shpenzimi i semestrit është vonuar dhe regjistrimi do të anulohet sot, me një lidhje pagesë. Çfarë duhet të bëjë studenti?', 'Mesazhi përmban emrin e fakultetit dhe numrin e studentit, dhe studenti nuk ka marrë asnjë njoftim tjetër përpagesën.', 'Kontrolli bëhet në portalin që hapet vetë. Ku gjendet: në pjesën “Rregulli i ri”.'),
  ('b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, 'en', 'A student receives a message from “the university” saying the tuition fee is overdue and enrolment will be cancelled today, with a payment link. What should the student do?', 'The message contains the faculty name and the student number, and the student has received no other payment notice.', 'Checking happens in the portal you open yourself. Find this: in the section “The new rule”.'),
  ('b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, 'mk', 'Студент добива порака од „универзитетот“ дека семајската такса е задоцната и уписувањето ќе биде откажано денес, со врска за плаќање. Што треба да направи студентот?', 'Пораката го содржи името на факултетот и бројот на студентот, а студентот не добил никакво друго известување за плаќањето.', 'Проверката се прави во порталата што ја отворате сами. Каде се наоѓа: во делот „Новото правило“.'),
  ('f4d7054b-910c-5fb0-9aaf-3bce28dfc16a'::uuid, 'sq', 'Një mesazh që përdor emrin tuaj dhe detaje personale të sakta është i sigurt, sepse vetëm ai që i njeh detajet mund ta dërgojë.', 'Mesazhi përmban emrin e shkollës, emrin e mësuesit dhe orën e mbledhjes së prindërve.', 'Të dhënat personale janë publike dhe mashtruesit i gjejnë. Ku gjendet: në pjesën “Emocionet si karburant”.'),
  ('f4d7054b-910c-5fb0-9aaf-3bce28dfc16a'::uuid, 'en', 'A message that uses your name and accurate personal details is safe, because only someone who knows those details could have sent it.', 'The message contains the school name, the teacher''s name and the time of the parents'' meeting.', 'Personal details are public and deceivers find them. Find this: in the section “Emotions as fuel”.'),
  ('f4d7054b-910c-5fb0-9aaf-3bce28dfc16a'::uuid, 'mk', 'Пораката што го користи вашето име и точни лични податоци е безбедна, бидејќи само некој што ги знае тие податоци можел да ја испрати.', 'Пораката ги содржи името на училиштето, името на наставникот и времето на состанокот со родителите.', 'Личните податоци се јавни и измамниците ги наоѓаат. Каде се наоѓа: во делот „Емоциите како гориво“.'),
  ('a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, 'sq', 'Cili janë hapat e sakta për një punonjës që ka klikuar në një lidhje të dyshimt? (zgjidh të gjitha që vlejnë)', 'Punonjësi ka futur emrin dhe fjalëkalimin, por nuk ka hapur ende asnjë sesion të ri.', 'Veprimet e para pas klikimit janë mbrojtja e fjalëkalimit dhe kontrolli i llogarive. Ku gjendet: në pjesën “Rregulli i ri”.'),
  ('a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, 'en', 'Which are the correct steps for an employee who clicked a suspicious link? (choose all that apply)', 'The employee typed the name and the password but has not yet opened any new session.', 'The first actions after a click are protecting the password and checking accounts. Find this: in the section “The new rule”.'),
  ('a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, 'mk', 'Кои се правилните чекори за вработен кој кликнал на сомнежна врска? (изберете ги сите што важат)', 'Вработниот го внесе корисничкото име и лозинката, но сè уште не отворил ниту една нова сесија.', 'Првите чекори по кликот се заштита на лозинката и проверка на сметките. Каде се наоѓа: во делот „Новото правило“.'),
  ('a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, 'sq', 'Një email thotë se llogaria do të mbyllet ''brenda dy orësh'' nëse nuk verifikohet. Çfarë tregon kjo?', 'Në fund të mesazhit ka një buton të kuq që thotë ''Ruaj llogarinë tani''.', 'Urgjenca e rreme është shenjë e njohur e mashtrimit. Ku gjendet: te shembulli praktik me bashkëngjitjen dhe në rregullat e mesazhit të dyshimtë.'),
  ('a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, 'en', 'An email says the account will be closed ''within two hours'' unless it is verified. What does this indicate?', 'At the bottom of the message there is a red button reading ''Save my account now''.', 'Extreme urgency is a known sign of deception. Find this: in the practical example with the attachment and in the rules for a suspicious message.'),
  ('a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, 'mk', 'Е-мејлот вели дека сметката ќе се затвори „во рок од два часа“ ако не се потврди. Што тоа значи?', 'На дното на пораката има црвено копче со текст „Зачувај ја мојата сметка сега“.', 'Исклучителната итност е познат знак на измамничество. Каде се наоѓа: во примерот со прилогот и во правилата за сомнежна порака.'),
  ('c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, 'sq', 'Cili janë shenjat tipike që një email është i rremë?', 'Adresa lexohet ''fletëpunës@em3il-korporatëv.com'' dhe nënshkrimi nuk përputhet me tonin e zakonshëm të kolegës.', 'Shenjat vijnë nga struktura e mesazhit, jo nga logoja. Ku gjendet: te përmbledhja e mbrojtjes dhe te shembulli i adresës.'),
  ('c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, 'en', 'Which are typical signs that an email is fake?', 'The address reads ''payroll@emai1-corporate.com'' and the signature does not match the colleague''s usual tone.', 'The signs come from the structure of the message, not from the logo. Find this: in the protection summary and in the example of the address.'),
  ('c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, 'mk', 'Кои се типичните знаци дека еден е-мејл е измамнички?', 'Адресата гласи „плата@емаил-корпоратив.com“ а потписот не одговара на вообичаениот тон на колегата.', 'Знаците доаѓаат од структурата на пораката, не од логото. Каде се наоѓа: во заклучокот за заштитата и во примерот со адресата.'),
  ('72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, 'sq', 'Dikush ju telefonon dhe thotë se është nga ekipi i IT, duke kërkuar kodin që ju vjen me SMS për ndërrimin e fjalëkalimit. Çfarë bëni?', 'Telefonata vjen nga një numër që nuk është në listën e numrave të njohur të ekipit të IT.', 'Askush që kërkon kodin nuk është IT-ja, edhe nëse thotë kështu. Ku gjendet: te rregulli ''mos përgjigj'' dhe te procedura e verifikimit me numrin e njohur.'),
  ('72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, 'en', 'Someone calls you, claims to be from the IT team, and asks for the code that arrived by SMS to change the password. What do you do?', 'The call comes from a number that is not on the known list of IT team numbers.', 'Someone asking for a code is not IT, even if they say so. Find this: in the rule about not replying and in the procedure that uses the known number.'),
  ('72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, 'mk', 'Некој ви звони, се претставува како екипот за ИТ и бара кодот што ви пристигнал по SMS за промена на лозинката. Што правите?', 'Повикот доаѓа од број што не е на листата на познатите броеви на тимот за ИТ.', 'Некој што бара код не е ИТ, дури и да се претставува како ИТ. Каде се наоѓа: во правилото „не одговарај“ и во постапката со познатиот број.'),
  ('e9d80c79-ba10-585b-84d7-9f5ca5e4f4e8'::uuid, 'sq', 'Nëse dikush ka hapur një skedar të bashkëngjitur të panjohur, mjafton ta fshish dhe të vazhdosh me punën të tjera.', 'Kolegu ka hapur një skedar me emrin ''Fatura_2026_11.pdf.exe'' dhe fjalëkalimi i tij tani nuk punon.', 'Pas hapjes së skedarit duhet ndërprerë rrjeti dhe ndërruar fjalëkalimi. Ku gjendet: te nëntitë si të veprosh pas klikimit.'),
  ('e9d80c79-ba10-585b-84d7-9f5ca5e4f4e8'::uuid, 'en', 'If someone has opened an unknown attachment, it is enough to delete it and carry on with the other work.', 'A colleague opened a file named ''Invoice_2026_11.pdf.exe'' and their password now no longer works.', 'After opening a file you must disconnect and change the password. Find this: in the section on what to do if you already clicked.'),
  ('e9d80c79-ba10-585b-84d7-9f5ca5e4f4e8'::uuid, 'mk', 'Ако некој отворил непознат прилог, доволно е да го избрише и да продолжи со другата работа.', 'Колегата отворил фајл со име „Фактура_2026_11.pdf.exe“ а лозинката повеќе не му работи.', 'По отворање на фајл треба да се прекине мрежата и да се смени лозинката. Каде се наоѓа: во делот што следува по клик.'),
  ('da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, 'sq', 'Cili është qëllimi kryesor i butonit ''Raporto phishing'' në klientin e emailit?', 'Pas klikimit të butonit mesazhi zhduket nga posta dhe ekipi i sigurisë merr njoftim brenda pak minutash.', 'Butoni ushtron tri funksione njëherësh. Ku gjendet: te këshilla ''Si raportohet mesazhi''.'),
  ('da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, 'en', 'What is the main purpose of the ''Report phishing'' button in the mail client?', 'After clicking the button the message disappears from the inbox and the security team gets a notification within minutes.', 'The button does three jobs at once. Find this: in the advice on how to report a message.'),
  ('da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, 'mk', 'Која е главната цел на копчето „Пријави фишинг“ во клиентот за пошта?', 'По кликнувањето на копчето пораката исчезнува од поштовата кутија а тимот за безбедност добија известување за неколку минути.', 'Копчето истовремено врши три работи. Каде се наоѓа: во советот за тоа како се пријавува порака.'),
  ('0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, 'sq', 'Cila nga këto është shenja më e fortë se një email i punës është mashtrim?', 'Një email i ri erdhi nga një furnitor me kërkesë për ndryshim të të dhënave bankare.', 'Ndryshimi i të dhënave bankare kërkon verifikim të dyfishtë. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.'),
  ('0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, 'en', 'Which of these is the strongest sign that a work email is deceptive?', 'A new email arrived from a supplier with a request to change bank details.', 'A change of bank details requires double verification. Find this: in “Phishing in contracts and supplies”.'),
  ('0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, 'mk', 'Кој од ова е најсилниот знак дека една работна порака е измамничка?', 'Нов мејл пристигна од добавувач со барање за промена на банковски податоци.', 'Промената на банковски податоци бара двојна проверка. Каде се наоѓа: во „Фишинг во договори и набавки“.'),
  ('0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, 'sq', 'Cilat janë shenja që një mesazh mund të jetë mashtrim në ambientin e punës?', 'Një mesazh i ri i panjohur që përmban një lidhje dhe një kërkesë për veprim urgjent.', 'Të katër shenjat janë të zakonshme në mesazhet mashtruese. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.'),
  ('0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, 'en', 'Which signs suggest that a message may be deception in the workplace?', 'A new unknown message containing a link and a request for urgent action.', 'All four signs are common in deceptive messages. Find this: in “Phishing in contracts and supplies”.'),
  ('0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, 'mk', 'Кои знаци укажуваат дека една порака може да биде измамство во работната средина?', 'Нова непозната порака што содржи врска и барање за итна акција.', 'Сите четири знаци се вообичаени во измамничките пораки. Каде се наоѓа: во „Фишинг во договори и набавки“.'),
  ('bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, 'sq', 'Çfarë duhet të bëjë punonjësi në këtë situatë?', 'Një kontrollues i llogarisë te furnitori thërret punonjësin gjatë pushimit dhe kërkon konfirmim të ndryshimit të numrit të llogarisë, duke thënë se menaxheri e ka miratuar tashmë.', 'Verifikimi nuk pritet nga emaili që e kërkon ndryshimin. Ku gjendet: te “Rregulli i dyfishtë”.'),
  ('bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, 'en', 'What should the employee do in this situation?', 'An accountant at the supplier calls the employee during leave and asks for confirmation of the account change, saying the manager has already approved it.', 'Verification must not come from the email that requests the change. Find this: in “The double-check rule”.'),
  ('bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, 'mk', 'Што треба да направи вработениот во оваа ситуација?', 'Счетоводителот кај добавувачот го телефонира вработениот за време на одмор и бара потврда за промената на бројот на сметката, велејќи дека менаџерот веќе ја одобрил.', 'Потврдата не смее да доаѓа од мејлот што го бара промената. Каде се наоѓа: во „Правилото на двојна проверка“.'),
  ('994702fb-8200-58c9-aa0c-ec68456f4c0a'::uuid, 'sq', 'Nëse një email phishing-i nuk ka lidhje të klikueshme, ai nuk mund të shkaktojë dëm.', 'Mesazhi përmban vetëm një shtojcë me emër fajlie dhe një buton që imitojnë rinovimin e dokumenteve.', 'Shtojcat dhe butonat janë njësoj të rrezikshëm sa lidhjet. Ku gjendet: te “Rruga e parë veprimesh”.'),
  ('994702fb-8200-58c9-aa0c-ec68456f4c0a'::uuid, 'en', 'If a phishing email has no clickable link, it cannot cause harm.', 'The message contains only an attachment with a suggestive file name and buttons imitating a document renewal.', 'Attachments and buttons are just as risky as links. Find this: in “The first sequence of steps”.'),
  ('994702fb-8200-58c9-aa0c-ec68456f4c0a'::uuid, 'mk', 'Ако фишинг мејлутот нема кликабилна врска, тој не може да наштети.', 'Пораката содржи само прилог со suggestive име на фајл и копчиња кои имитираат продолжување на документ.', 'Прилозите и копчињата се подеднакво опасни како врските. Каде се наоѓа: во „Првата низа постапки“.'),
  ('b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, 'sq', 'Cilët shpenzime hyjnë në koston e një incidenti të sigurisë?', 'Menaxhmenti po përgatit një raport vjetor me shpenzimet që shkaktuan incidentet e sigurisë.', 'Kostoja matet nga pasojat e incidentit, jo nga shpenzimet e zakonshme. Ku gjendet: te “Si matet kostoja e një incidenti”.'),
  ('b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, 'en', 'Which costs are included in the cost of a security incident?', 'Management is preparing an annual report with the expenses caused by security incidents.', 'The cost is measured by the consequences of the incident, not by routine expenses. Find this: in “How the cost of an incident is measured”.'),
  ('b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, 'mk', 'Кои трошоци влегуваат во цената на еден инцидент за безбедност?', 'Менаџментот подготвува годишен извештај со трошоците предизвикани од инцидентите за безбедност.', 'Трошотот се мери по последиците од инцидентот, а не по редовните трошоци. Каде се наоѓа: во „Како се мери трошотот на еден инцидент“.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- ------------------------------------------------------------ exam_options
insert into public.exam_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('1808ca84-a064-5989-b94a-9b40c6ec1601'::uuid, '254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, true, 1),
  ('ee8edf0b-a7ec-5793-abca-b4ee8637315f'::uuid, '254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, false, 2),
  ('799f8015-ae04-509e-a08f-f6307b38af77'::uuid, '254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, false, 3),
  ('21f50ca7-bcfd-54c7-86f8-2a7786b32111'::uuid, '254a0612-aa01-52ab-89b6-2e89ded45f09'::uuid, false, 4),
  ('497fd50c-3de7-57c5-971b-1525959aba49'::uuid, 'ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, true, 1),
  ('bb93d0cd-5e29-5725-8d68-95601d39d66b'::uuid, 'ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, true, 2),
  ('e6265b13-8612-568d-9df0-ca586cd0dd27'::uuid, 'ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, true, 3),
  ('b066f187-472e-5d79-bc85-ca4163fbf304'::uuid, 'ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, false, 4),
  ('9976566d-d89d-5b7e-b5fc-a688109aaeb6'::uuid, 'ddae972b-1e66-595e-96b9-272f147d53d7'::uuid, false, 5),
  ('8683508e-95ca-5049-b31c-ad6954cfeb65'::uuid, 'db8ba018-344a-5280-a2b3-66662e99e230'::uuid, true, 1),
  ('fea653c4-eaa9-5c9b-a35b-635f9d4bf3fb'::uuid, 'db8ba018-344a-5280-a2b3-66662e99e230'::uuid, false, 2),
  ('08ddc377-62ad-53c0-8b39-4bb756065f29'::uuid, 'db8ba018-344a-5280-a2b3-66662e99e230'::uuid, false, 3),
  ('c9ee9d94-6a0d-5962-95e1-570c8c58faae'::uuid, 'db8ba018-344a-5280-a2b3-66662e99e230'::uuid, false, 4),
  ('d0b42dc5-33f2-5ca8-a6c5-535dc8676065'::uuid, '914c0d38-de1b-54f6-a4b5-b081ff7cd743'::uuid, false, 1),
  ('6073b9e3-c483-5e8b-8166-3aa525806aeb'::uuid, '914c0d38-de1b-54f6-a4b5-b081ff7cd743'::uuid, true, 2),
  ('b478a7b1-bcf3-5844-a262-4798fa12885b'::uuid, '2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, true, 1),
  ('7c12cfa2-992f-5956-8562-564675b52492'::uuid, '2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, false, 2),
  ('9402998b-c1f2-5cae-b2f7-ecf1785e2071'::uuid, '2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, false, 3),
  ('643dece0-be83-59ea-b999-2a41bbc64514'::uuid, '2a8d4f61-1c86-535b-93fa-abe752f01afb'::uuid, false, 4),
  ('725ec40c-bd41-5d05-9cb4-69c6cd180256'::uuid, 'ca3cf890-710a-544f-947f-55c487f50b75'::uuid, true, 1),
  ('09c931df-9956-53c2-aa1e-47c55d01b48c'::uuid, 'ca3cf890-710a-544f-947f-55c487f50b75'::uuid, false, 2),
  ('cad37eff-7dee-50eb-93bd-43d446cd5856'::uuid, 'ca3cf890-710a-544f-947f-55c487f50b75'::uuid, false, 3),
  ('7d62c1db-b2ca-5eb9-b1b6-b640577eb5ea'::uuid, 'ca3cf890-710a-544f-947f-55c487f50b75'::uuid, false, 4),
  ('c60e7c7d-55bd-524d-9ec0-76da7f6eeb2f'::uuid, 'c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, true, 1),
  ('d6e63815-2759-50d1-9b17-7e8b268d7d9a'::uuid, 'c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, true, 2),
  ('e05dc6fa-b5a0-5334-94de-4f2517ed3736'::uuid, 'c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, true, 3),
  ('cd9079f7-11e3-5266-8280-e1e35d572305'::uuid, 'c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, false, 4),
  ('79629f34-5c69-5e1a-80c4-15ec63f6e77b'::uuid, 'c6642e2d-bcb0-5f40-bb4f-656d723b5abc'::uuid, false, 5),
  ('cedabaf8-3435-5063-9ba2-cddb45c44f09'::uuid, 'b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, true, 1),
  ('62efe4fd-aa11-5b9c-aca5-a9c76e586624'::uuid, 'b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, false, 2),
  ('662927c8-b556-5d9b-92d6-87744aa76845'::uuid, 'b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, false, 3),
  ('c5c3f7ee-0633-5713-9bb0-bf3c34b31dcc'::uuid, 'b9d214e7-4524-508b-b907-041ae9b4ce93'::uuid, false, 4),
  ('0b29e742-91e1-5811-8fd9-af14dd5d84f8'::uuid, 'f4d7054b-910c-5fb0-9aaf-3bce28dfc16a'::uuid, false, 1),
  ('ea9881fd-95ed-5d91-9f3a-083cafdbbf0c'::uuid, 'f4d7054b-910c-5fb0-9aaf-3bce28dfc16a'::uuid, true, 2),
  ('ec15dd14-2ccd-55ae-a0e5-1d67dbe452f6'::uuid, 'a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, true, 1),
  ('7359f742-7bd5-56e7-9631-3074bff55a01'::uuid, 'a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, true, 2),
  ('26265d27-1062-5c1f-88ac-e027b5a47474'::uuid, 'a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, true, 3),
  ('97dd7b75-9439-5088-b088-636541a2722a'::uuid, 'a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, false, 4),
  ('5068b27b-8b57-5710-8a03-b0e01a36b3cc'::uuid, 'a486cc08-99e0-5859-beab-236a1c18eefc'::uuid, false, 5),
  ('0691649f-fc28-5ab6-aa02-2ff7d49abce1'::uuid, 'a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, false, 1),
  ('5cb7a8b1-df95-5bd4-b6c6-ce69962873cd'::uuid, 'a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, true, 2),
  ('36b2fd04-6766-5921-b9c7-e626f9f84407'::uuid, 'a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, false, 3),
  ('cb975c88-cee9-5974-b969-289bdc7dc83d'::uuid, 'a7826018-dda7-5367-9179-0c623f5c5fd4'::uuid, false, 4),
  ('a4eefcbf-8745-5a4f-8e52-a0648ed170e0'::uuid, 'c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, true, 1),
  ('6fee951b-336e-5548-8e74-760cdaec08b0'::uuid, 'c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, true, 2),
  ('32497536-5940-5fbc-89f1-121ad1f0e187'::uuid, 'c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, true, 3),
  ('42a28161-fa90-57c6-a59f-850b271c86d5'::uuid, 'c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, false, 4),
  ('97f03d21-b781-5b4c-a4eb-05c4b77b686c'::uuid, 'c8204948-d474-55cd-8b4d-31258e8ebf15'::uuid, true, 5),
  ('e6d4494e-9dcf-5d6e-92e3-98bdb9eaf2c3'::uuid, '72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, false, 1),
  ('5d288f9f-f67a-5cf4-93ce-b78254468b23'::uuid, '72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, false, 2),
  ('5d017666-f1e0-5f56-8445-3ec91cf52797'::uuid, '72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, true, 3),
  ('e77c4b7a-5d65-5031-802d-49118f981f56'::uuid, '72e79b52-c066-592f-ab5a-9162bbe7e896'::uuid, false, 4),
  ('99fe8622-e1df-5f79-9f14-8dbc9310e8a1'::uuid, 'e9d80c79-ba10-585b-84d7-9f5ca5e4f4e8'::uuid, false, 1),
  ('b2263ce6-8734-54bc-a8e3-eb780ec0bdec'::uuid, 'e9d80c79-ba10-585b-84d7-9f5ca5e4f4e8'::uuid, true, 2),
  ('7af10251-d433-57cf-80f6-bf41ce7d6ec8'::uuid, 'da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, false, 1),
  ('32af0d39-977e-5942-b723-ce135b884a98'::uuid, 'da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, true, 2),
  ('c17d34da-0cb8-53c9-b7e2-b95150836fad'::uuid, 'da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, false, 3),
  ('60839a71-bfce-59a1-aa2b-ff0897ef4ae4'::uuid, 'da4a8aea-c887-5ec9-a02f-0745799139db'::uuid, false, 4),
  ('d8220dd9-6661-54be-aa77-6b711014436c'::uuid, '0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, true, 1),
  ('ea354982-feda-52f8-b973-55f7e2acd36c'::uuid, '0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, false, 2),
  ('34fe467a-5f27-5456-baf8-e053d5fe0add'::uuid, '0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, false, 3),
  ('e549f099-c4c6-529e-b077-1e8d41b4e55c'::uuid, '0d5c0c4b-bfd8-5051-aca4-7460945e537a'::uuid, false, 4),
  ('88d6b1f1-0267-55ff-ab53-5255c3297100'::uuid, '0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, true, 1),
  ('1a8cc345-6675-57ae-b6a4-5cb27bce3730'::uuid, '0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, true, 2),
  ('59efb0f9-2ed9-5ca7-9419-4f3f1d0b6a74'::uuid, '0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, true, 3),
  ('2a61687d-c01a-54e1-a80c-6c760e63af53'::uuid, '0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, true, 4),
  ('cb4d48af-a78e-587e-9bf9-db7f097827c1'::uuid, '0994dcb6-7341-52e7-816b-0305f6ebb3fd'::uuid, false, 5),
  ('4c3455f5-89da-5bc1-aae8-0f5dce399266'::uuid, 'bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, true, 1),
  ('4d792477-aa36-5568-82ae-12c6c1fd7bb9'::uuid, 'bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, false, 2),
  ('e59dd39f-f697-57b6-a155-928094f231bf'::uuid, 'bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, false, 3),
  ('ebc8e48c-1914-5369-9342-2c2769fe23d6'::uuid, 'bf1e42b9-e35e-5e65-8f23-acac3d0bbdbc'::uuid, false, 4),
  ('22df161e-5449-57dc-b11d-2fdc31c104ef'::uuid, '994702fb-8200-58c9-aa0c-ec68456f4c0a'::uuid, false, 1),
  ('17beb9b0-400b-5469-805c-adfb4df0c4e6'::uuid, '994702fb-8200-58c9-aa0c-ec68456f4c0a'::uuid, true, 2),
  ('a95dcb05-5718-5ff1-a419-d97cf255c026'::uuid, 'b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, true, 1),
  ('b6fb0ccb-fa7b-5d27-8a4c-84cd0a633490'::uuid, 'b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, true, 2),
  ('38476e6d-d096-5811-9465-ca5aefa3ca6c'::uuid, 'b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, true, 3),
  ('f7f72b3f-9bf2-5f6f-904e-b62ec5d075e7'::uuid, 'b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, false, 4),
  ('3b8d2827-6c9b-5148-9a91-b595b4354011'::uuid, 'b368254a-08a8-566e-80ef-914fdc2532dc'::uuid, false, 5)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- exam_option_translations
insert into public.exam_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('1808ca84-a064-5989-b94a-9b40c6ec1601'::uuid, 'sq', 'Kërkesa nuk plotësohet nga mesazhi; ndryshimi bëhet nga kanali zyrtar i punës'),
  ('1808ca84-a064-5989-b94a-9b40c6ec1601'::uuid, 'en', 'The request is not carried out from the message; the change is made through the official work channel'),
  ('1808ca84-a064-5989-b94a-9b40c6ec1601'::uuid, 'mk', 'Барањето не се исполнува од пораката; промената се прави преку официјалниот работен канал'),
  ('ee8edf0b-a7ec-5793-abca-b4ee8637315f'::uuid, 'sq', 'Ndryshimi bëhet nëse mesazhi përmban logon e punës'),
  ('ee8edf0b-a7ec-5793-abca-b4ee8637315f'::uuid, 'en', 'The change is made if the message carries the work logo'),
  ('ee8edf0b-a7ec-5793-abca-b4ee8637315f'::uuid, 'mk', 'Промената се прави ако пораката го содржи работното лого'),
  ('799f8015-ae04-509e-a08f-f6307b38af77'::uuid, 'sq', 'Ndryshimi bëhet nëse kërkesa vjen brenda orarit të punës'),
  ('799f8015-ae04-509e-a08f-f6307b38af77'::uuid, 'en', 'The change is made if the request arrives during working hours'),
  ('799f8015-ae04-509e-a08f-f6307b38af77'::uuid, 'mk', 'Промената се прави ако барањето пристигне во работното време'),
  ('21f50ca7-bcfd-54c7-86f8-2a7786b32111'::uuid, 'sq', 'Ndryshimi bëhet për shuma të vogla, pa nevojë për verifikim'),
  ('21f50ca7-bcfd-54c7-86f8-2a7786b32111'::uuid, 'en', 'The change is made for small amounts, with no need to verify'),
  ('21f50ca7-bcfd-54c7-86f8-2a7786b32111'::uuid, 'mk', 'Промената се прави за мали износи, без потреба за проверка'),
  ('497fd50c-3de7-57c5-971b-1525959aba49'::uuid, 'sq', 'Afat kohor që shtohet për të hequr kohën e kontrollit'),
  ('497fd50c-3de7-57c5-971b-1525959aba49'::uuid, 'en', 'A deadline added to remove the time for checking'),
  ('497fd50c-3de7-57c5-971b-1525959aba49'::uuid, 'mk', 'Рок додаден за да го отстрани времето за проверка'),
  ('bb93d0cd-5e29-5725-8d68-95601d39d66b'::uuid, 'sq', 'Lidhje që fshih adresën e vërtetë të faqes'),
  ('bb93d0cd-5e29-5725-8d68-95601d39d66b'::uuid, 'en', 'A link that hides the real address of the page'),
  ('bb93d0cd-5e29-5725-8d68-95601d39d66b'::uuid, 'mk', 'Линк што ја прикрива вистинската адреса на страницата'),
  ('e6265b13-8612-568d-9df0-ca586cd0dd27'::uuid, 'sq', 'Kërkesë për kod, fjalëkalim ose PIN'),
  ('e6265b13-8612-568d-9df0-ca586cd0dd27'::uuid, 'en', 'A request for a code, a password or a PIN'),
  ('e6265b13-8612-568d-9df0-ca586cd0dd27'::uuid, 'mk', 'Барање за код, лозинка или ПИН'),
  ('b066f187-472e-5d79-bc85-ca4163fbf304'::uuid, 'sq', 'Përdorimi i shkronjave të mëdha në subjekt'),
  ('b066f187-472e-5d79-bc85-ca4163fbf304'::uuid, 'en', 'The use of capital letters in the subject'),
  ('b066f187-472e-5d79-bc85-ca4163fbf304'::uuid, 'mk', 'Употребата на големи букви во насловот'),
  ('9976566d-d89d-5b7e-b5fc-a688109aaeb6'::uuid, 'sq', 'Gjatësia e mesazhit dhe numri i fjalëve'),
  ('9976566d-d89d-5b7e-b5fc-a688109aaeb6'::uuid, 'en', 'The length of the message and the number of words'),
  ('9976566d-d89d-5b7e-b5fc-a688109aaeb6'::uuid, 'mk', 'Должината на пораката и бројот на зборови'),
  ('8683508e-95ca-5049-b31c-ad6954cfeb65'::uuid, 'sq', 'Nuk paguhet dhe pyetet mësuesi ose nënxënësi të kontrollojë nëse ekziston ky rregull'),
  ('8683508e-95ca-5049-b31c-ad6954cfeb65'::uuid, 'en', 'Nothing is paid and the teacher or classmates are asked to check whether this rule exists'),
  ('8683508e-95ca-5049-b31c-ad6954cfeb65'::uuid, 'mk', 'Не се плаќа и се прашува наставникот или соучениците да проверат дали постои такво правило'),
  ('fea653c4-eaa9-5c9b-a35b-635f9d4bf3fb'::uuid, 'sq', 'Paguhet, sepse shuma është e ulët dhe rreziku i vogël'),
  ('fea653c4-eaa9-5c9b-a35b-635f9d4bf3fb'::uuid, 'en', 'It is paid, because the amount is small and the risk is low'),
  ('fea653c4-eaa9-5c9b-a35b-635f9d4bf3fb'::uuid, 'mk', 'Се плаќа, бидејќи износот е мал и ризикот е мал'),
  ('08ddc377-62ad-53c0-8b39-4bb756065f29'::uuid, 'sq', 'Paguhet gjysma për të provuar nëse faqja është e vërtetë'),
  ('08ddc377-62ad-53c0-8b39-4bb756065f29'::uuid, 'en', 'Half is paid to test whether the page is genuine'),
  ('08ddc377-62ad-53c0-8b39-4bb756065f29'::uuid, 'mk', 'Се плаќа половината за да се провери дали страницата е вистинска'),
  ('c9ee9d94-6a0d-5962-95e1-570c8c58faae'::uuid, 'sq', 'Dërgohet mesazh më tej te shokët që ta shohin'),
  ('c9ee9d94-6a0d-5962-95e1-570c8c58faae'::uuid, 'en', 'The message is forwarded to friends so they can look at it'),
  ('c9ee9d94-6a0d-5962-95e1-570c8c58faae'::uuid, 'mk', 'Пораката се препраќа на пријателите да ја видат'),
  ('d0b42dc5-33f2-5ca8-a6c5-535dc8676065'::uuid, 'sq', 'E saktë'),
  ('d0b42dc5-33f2-5ca8-a6c5-535dc8676065'::uuid, 'en', 'True'),
  ('d0b42dc5-33f2-5ca8-a6c5-535dc8676065'::uuid, 'mk', 'Тачно'),
  ('6073b9e3-c483-5e8b-8166-3aa525806aeb'::uuid, 'sq', 'E pasaktë'),
  ('6073b9e3-c483-5e8b-8166-3aa525806aeb'::uuid, 'en', 'False'),
  ('6073b9e3-c483-5e8b-8166-3aa525806aeb'::uuid, 'mk', 'Неточно'),
  ('b478a7b1-bcf3-5844-a262-4798fa12885b'::uuid, 'sq', 'Kërkesa kontrollohet nga ekipi yt ose nga faqja zyrtare e punës, jo nga mesazhi'),
  ('b478a7b1-bcf3-5844-a262-4798fa12885b'::uuid, 'en', 'The request is checked with your own team or on the official work page, not from the message'),
  ('b478a7b1-bcf3-5844-a262-4798fa12885b'::uuid, 'mk', 'Барањето се проверува со вашиот тим или на официјалната работна страница, а не од пораката'),
  ('7c12cfa2-992f-5956-8562-564675b52492'::uuid, 'sq', 'Faqja hapet sepse numri i telefonit është zyrtar'),
  ('7c12cfa2-992f-5956-8562-564675b52492'::uuid, 'en', 'The page is opened because the phone number is official'),
  ('7c12cfa2-992f-5956-8562-564675b52492'::uuid, 'mk', 'Страницата се отвори бидејќи телефонскиот број е официјален'),
  ('9402998b-c1f2-5cae-b2f7-ecf1785e2071'::uuid, 'sq', 'Futet fjalëkalimi për të shpejtuar ndihmën'),
  ('9402998b-c1f2-5cae-b2f7-ecf1785e2071'::uuid, 'en', 'The password is entered to speed up the help'),
  ('9402998b-c1f2-5cae-b2f7-ecf1785e2071'::uuid, 'mk', 'Се внесува лозинката за да се забрза помошта'),
  ('643dece0-be83-59ea-b999-2a41bbc64514'::uuid, 'sq', 'Kërkohet që thirrësi të dërgojë me email të njëjtën kërkesë'),
  ('643dece0-be83-59ea-b999-2a41bbc64514'::uuid, 'en', 'The caller is asked to send the same request by email'),
  ('643dece0-be83-59ea-b999-2a41bbc64514'::uuid, 'mk', 'Се бара од повиквачот да го испрати истото барање по имејл'),
  ('725ec40c-bd41-5d05-9cb4-69c6cd180256'::uuid, 'sq', 'Kodi nuk ndahet me askënd dhe kërkesa kontrollohet përmes një kanali që e zgjedh vetë'),
  ('725ec40c-bd41-5d05-9cb4-69c6cd180256'::uuid, 'en', 'The code is not shared with anyone, and the request is checked through a channel you choose yourself'),
  ('725ec40c-bd41-5d05-9cb4-69c6cd180256'::uuid, 'mk', 'Кодот не се дели со никој, а барањето се проверува преку канал што го избирате сами'),
  ('09c931df-9956-53c2-aa1e-47c55d01b48c'::uuid, 'sq', 'Kodi ndahet nëse mesazhi vjen nga numri i bankës'),
  ('09c931df-9956-53c2-aa1e-47c55d01b48c'::uuid, 'en', 'The code is shared if the message comes from the bank''s number'),
  ('09c931df-9956-53c2-aa1e-47c55d01b48c'::uuid, 'mk', 'Кодот се дели ако пораката доаѓа од бројот на банката'),
  ('cad37eff-7dee-50eb-93bd-43d446cd5856'::uuid, 'sq', 'Kodi ndahet nëse kërkesa vjen nga një kolegë i njohur'),
  ('cad37eff-7dee-50eb-93bd-43d446cd5856'::uuid, 'en', 'The code is shared if the request comes from a colleague you know'),
  ('cad37eff-7dee-50eb-93bd-43d446cd5856'::uuid, 'mk', 'Кодот се дели ако барањето доаѓа од познат колега'),
  ('7d62c1db-b2ca-5eb9-b1b6-b640577eb5ea'::uuid, 'sq', 'Kodi ndahet vetëm nëse mesazhi përmend emrin tuaj të plotë'),
  ('7d62c1db-b2ca-5eb9-b1b6-b640577eb5ea'::uuid, 'en', 'The code is shared only if the message mentions your full name'),
  ('7d62c1db-b2ca-5eb9-b1b6-b640577eb5ea'::uuid, 'mk', 'Кодот се дели само ако пораката го споменува вашето целосно име'),
  ('c60e7c7d-55bd-524d-9ec0-76da7f6eeb2f'::uuid, 'sq', 'Afati kohor është shumë i shkurtër dhe i theksuar'),
  ('c60e7c7d-55bd-524d-9ec0-76da7f6eeb2f'::uuid, 'en', 'The deadline is very short and heavily emphasised'),
  ('c60e7c7d-55bd-524d-9ec0-76da7f6eeb2f'::uuid, 'mk', 'Рокот е многу краток и е наглашен'),
  ('d6e63815-2759-50d1-9b17-7e8b268d7d9a'::uuid, 'sq', 'Kërkohet një veprim që ju zakonisht nuk do ta kishit bërë'),
  ('d6e63815-2759-50d1-9b17-7e8b268d7d9a'::uuid, 'en', 'An action is demanded that you would normally not take'),
  ('d6e63815-2759-50d1-9b17-7e8b268d7d9a'::uuid, 'mk', 'Се бара дејствие што вообичаено не би го направиле'),
  ('e05dc6fa-b5a0-5334-94de-4f2517ed3736'::uuid, 'sq', 'Përfitimi i ofruar vjen nga jashtë, si pagesa, kredi ose dhuratë'),
  ('e05dc6fa-b5a0-5334-94de-4f2517ed3736'::uuid, 'en', 'The offered gain comes from outside, such as a payment, a credit or a gift'),
  ('e05dc6fa-b5a0-5334-94de-4f2517ed3736'::uuid, 'mk', 'Понуđениот добиток доаѓа од надвор, како плаќање, кредит или подарок'),
  ('cd9079f7-11e3-5266-8280-e1e35d572305'::uuid, 'sq', 'Mesazhi fillon me një salutim miqësor dhe ton të ngrohtë'),
  ('cd9079f7-11e3-5266-8280-e1e35d572305'::uuid, 'en', 'The message begins with a friendly greeting and a warm tone'),
  ('cd9079f7-11e3-5266-8280-e1e35d572305'::uuid, 'mk', 'Пораката започнува со пријателски поздрав и топол тон'),
  ('79629f34-5c69-5e1a-80c4-15ec63f6e77b'::uuid, 'sq', 'Mesazhi është shkruar në një stil të thjeshtë dhe të qartë'),
  ('79629f34-5c69-5e1a-80c4-15ec63f6e77b'::uuid, 'en', 'The message is written in a simple and clear style'),
  ('79629f34-5c69-5e1a-80c4-15ec63f6e77b'::uuid, 'mk', 'Пораката е напишана во едноставен и јасен стил'),
  ('cedabaf8-3435-5063-9ba2-cddb45c44f09'::uuid, 'sq', 'Të hyjë në portalin e universitetit duke shkruar vetë adresën dhe të kontrollojë nëse pagesa është vërtetë vonuar'),
  ('cedabaf8-3435-5063-9ba2-cddb45c44f09'::uuid, 'en', 'To open the university portal by typing the address himself and to check whether the fee really is overdue'),
  ('cedabaf8-3435-5063-9ba2-cddb45c44f09'::uuid, 'mk', 'Да отвори порталата на универзитетот со сама да ја испише адресата и да провери дали таксата навистина е задоцната'),
  ('62efe4fd-aa11-5b9c-aca5-a9c76e586624'::uuid, 'sq', 'Të paguajë menjëherë nëpërmjet lidhjes, sepse regjistrimi është në rrezik'),
  ('62efe4fd-aa11-5b9c-aca5-a9c76e586624'::uuid, 'en', 'To pay right away through the link, because enrolment is at risk'),
  ('62efe4fd-aa11-5b9c-aca5-a9c76e586624'::uuid, 'mk', 'Одма да плати преку врската, бидејќи уписувањето е во опасност'),
  ('662927c8-b556-5d9b-92d6-87744aa76845'::uuid, 'sq', 'Të dërgojë mesazhin kolegëve për të parë nëse e kanë marrë edhe ata'),
  ('662927c8-b556-5d9b-92d6-87744aa76845'::uuid, 'en', 'To forward the message to classmates to see whether they got it too'),
  ('662927c8-b556-5d9b-92d6-87744aa76845'::uuid, 'mk', 'Да ја препрати пораката на колегите за да види дали и тие ја добиле'),
  ('c5c3f7ee-0633-5713-9bb0-bf3c34b31dcc'::uuid, 'sq', 'Të dërgojë një foto të kartës së studentit për të dëshmuar identitetin'),
  ('c5c3f7ee-0633-5713-9bb0-bf3c34b31dcc'::uuid, 'en', 'To send a photo of the student card to prove their identity'),
  ('c5c3f7ee-0633-5713-9bb0-bf3c34b31dcc'::uuid, 'mk', 'Да испрати фотографија од студентската карта за да го докаже идентитетот'),
  ('0b29e742-91e1-5811-8fd9-af14dd5d84f8'::uuid, 'sq', 'E saktë'),
  ('0b29e742-91e1-5811-8fd9-af14dd5d84f8'::uuid, 'en', 'True'),
  ('0b29e742-91e1-5811-8fd9-af14dd5d84f8'::uuid, 'mk', 'Тачно'),
  ('ea9881fd-95ed-5d91-9f3a-083cafdbbf0c'::uuid, 'sq', 'E pasaktë'),
  ('ea9881fd-95ed-5d91-9f3a-083cafdbbf0c'::uuid, 'en', 'False'),
  ('ea9881fd-95ed-5d91-9f3a-083cafdbbf0c'::uuid, 'mk', 'Неточно'),
  ('ec15dd14-2ccd-55ae-a0e5-1d67dbe452f6'::uuid, 'sq', 'Ndryshon menjëherë fjalëkalimin në sistemin e punës'),
  ('ec15dd14-2ccd-55ae-a0e5-1d67dbe452f6'::uuid, 'en', 'Changes the password in the work system immediately'),
  ('ec15dd14-2ccd-55ae-a0e5-1d67dbe452f6'::uuid, 'mk', 'Веднаш ја менува лозинката во работниот систем'),
  ('7359f742-7bd5-56e7-9631-3074bff55a01'::uuid, 'sq', 'Kontrollon llogaritë financiare dhe historikun e transaksioneve'),
  ('7359f742-7bd5-56e7-9631-3074bff55a01'::uuid, 'en', 'Checks the financial accounts and the transaction history'),
  ('7359f742-7bd5-56e7-9631-3074bff55a01'::uuid, 'mk', 'Ги проверува финансиските сметки и историјата на трансакциите'),
  ('26265d27-1062-5c1f-88ac-e027b5a47474'::uuid, 'sq', 'Merr kontakt me ekipin e sigurisë ose me menaxhmentin'),
  ('26265d27-1062-5c1f-88ac-e027b5a47474'::uuid, 'en', 'Contacts the security team or the management'),
  ('26265d27-1062-5c1f-88ac-e027b5a47474'::uuid, 'mk', 'Се јавува на тимот за безбедност или на раководството'),
  ('97dd7b75-9439-5088-b088-636541a2722a'::uuid, 'sq', 'Pret që problemi të zhduket vetë pas një ore'),
  ('97dd7b75-9439-5088-b088-636541a2722a'::uuid, 'en', 'Waits for the problem to disappear on its own after an hour'),
  ('97dd7b75-9439-5088-b088-636541a2722a'::uuid, 'mk', 'Чека проблемот да исчезне сам по еден час'),
  ('5068b27b-8b57-5710-8a03-b0e01a36b3cc'::uuid, 'sq', 'I kthen mesazhin mashtruesit për të pyetur nëse është i vërtetë'),
  ('5068b27b-8b57-5710-8a03-b0e01a36b3cc'::uuid, 'en', 'Replies to the deceiver to ask whether the message is genuine'),
  ('5068b27b-8b57-5710-8a03-b0e01a36b3cc'::uuid, 'mk', 'Одговара на измамникот за да праша дали пораката е вистина'),
  ('0691649f-fc28-5ab6-aa02-2ff7d49abce1'::uuid, 'sq', 'Ngjyrat e shkëlqyer dhe shkronja e madhe tregojnë se mesazhi është i sigurt'),
  ('0691649f-fc28-5ab6-aa02-2ff7d49abce1'::uuid, 'en', 'The bright colours and capital letters show that the message is safe'),
  ('0691649f-fc28-5ab6-aa02-2ff7d49abce1'::uuid, 'mk', 'Живописните бои и големите букви покажуваат дека пораката е безбедна'),
  ('5cb7a8b1-df95-5bd4-b6c6-ce69962873cd'::uuid, 'sq', 'Afati shumë i shkurtër është shenjë tipike, sepse presioni i shpejtë i shtyn njerëzit të veprojnë pa kontroll'),
  ('5cb7a8b1-df95-5bd4-b6c6-ce69962873cd'::uuid, 'en', 'The very short deadline is a typical sign, because fast pressure pushes people to act without checking'),
  ('5cb7a8b1-df95-5bd4-b6c6-ce69962873cd'::uuid, 'mk', 'Много краткиот рок е типичен знак, бидејќи брзтиот притисок ги потурка луѓето да делуваат без проверка'),
  ('36b2fd04-6766-5921-b9c7-e626f9f84407'::uuid, 'sq', 'Mesazhi duhet të ketë shënime ligjore në fund për të qenë i vlefshëm'),
  ('36b2fd04-6766-5921-b9c7-e626f9f84407'::uuid, 'en', 'The message must carry legal notes at the end to be valid'),
  ('36b2fd04-6766-5921-b9c7-e626f9f84407'::uuid, 'mk', 'Пораката мора да има правни забелешки на крајот за да биде валидна'),
  ('cb975c88-cee9-5974-b969-289bdc7dc83d'::uuid, 'sq', 'Afati i shkurtër tregon se organizata është e shpejtë dhe e organizuar'),
  ('cb975c88-cee9-5974-b969-289bdc7dc83d'::uuid, 'en', 'The short deadline shows that the organisation is fast and well organised'),
  ('cb975c88-cee9-5974-b969-289bdc7dc83d'::uuid, 'mk', 'Краткиот рок покажува дека организацијата е брза и добро организирана'),
  ('a4eefcbf-8745-5a4f-8e52-a0648ed170e0'::uuid, 'sq', 'Shkronja ''l'' ose ''1'' të ngjashme brenda adresës dhe domen që nuk i ngjan kompanisë'),
  ('a4eefcbf-8745-5a4f-8e52-a0648ed170e0'::uuid, 'en', 'A similar ''l'' or ''1'' inside the address and a domain that does not resemble the company'),
  ('a4eefcbf-8745-5a4f-8e52-a0648ed170e0'::uuid, 'mk', 'Сличното „l“ или „1“ во адресата и домен што не личи на компанијата'),
  ('6fee951b-336e-5548-8e74-760cdaec08b0'::uuid, 'sq', 'Nënshkrimi ose struktura që nuk përputhet me emailet e tjera të njëjtit njeri'),
  ('6fee951b-336e-5548-8e74-760cdaec08b0'::uuid, 'en', 'A signature or structure that does not match the other emails of the same person'),
  ('6fee951b-336e-5548-8e74-760cdaec08b0'::uuid, 'mk', 'Потпис или структура што не одговара на другите е-мејлови на истиот човек'),
  ('32497536-5940-5fbc-89f1-121ad1f0e187'::uuid, 'sq', 'Prania e një lidhjeje ose një skedari bashkëngjitur që nuk kërkohen nga puna'),
  ('32497536-5940-5fbc-89f1-121ad1f0e187'::uuid, 'en', 'The presence of a link or an attachment that the work does not require'),
  ('32497536-5940-5fbc-89f1-121ad1f0e187'::uuid, 'mk', 'Постоењето на линк или прилог што работата не го бара'),
  ('42a28161-fa90-57c6-a59f-850b271c86d5'::uuid, 'sq', 'Prania e logos së organizatës në krye të mesazhit'),
  ('42a28161-fa90-57c6-a59f-850b271c86d5'::uuid, 'en', 'The presence of the organisation''s logo at the top of the message'),
  ('42a28161-fa90-57c6-a59f-850b271c86d5'::uuid, 'mk', 'Постоењето на логото на организацијата на почетокот на пораката'),
  ('97f03d21-b781-5b4c-a4eb-05c4b77b686c'::uuid, 'sq', 'Përdorimi i fjalëve ''i shpejtë'' dhe ''i rëndësishëm'' në subjekt'),
  ('97f03d21-b781-5b4c-a4eb-05c4b77b686c'::uuid, 'en', 'The use of words like ''urgent'' and ''important'' in the subject line'),
  ('97f03d21-b781-5b4c-a4eb-05c4b77b686c'::uuid, 'mk', 'Употребата на зборовите „брзо“ и „важно“ во насловот'),
  ('e6d4494e-9dcf-5d6e-92e3-98bdb9eaf2c3'::uuid, 'sq', 'Jepni kodin, sepse kërkesa vjen nga ekipi i IT'),
  ('e6d4494e-9dcf-5d6e-92e3-98bdb9eaf2c3'::uuid, 'en', 'Give the code, because the request comes from the IT team'),
  ('e6d4494e-9dcf-5d6e-92e3-98bdb9eaf2c3'::uuid, 'mk', 'Му го давате кодот, бидејќи барањето доаѓа од тимот за ИТ'),
  ('5d288f9f-f67a-5cf4-93ce-b78254468b23'::uuid, 'sq', 'Jepni gjysmen e kodit, sepse është mjaftueshëm për të filluar ndërrimin'),
  ('5d288f9f-f67a-5cf4-93ce-b78254468b23'::uuid, 'en', 'Give half of the code, because that is enough to start the change'),
  ('5d288f9f-f67a-5cf4-93ce-b78254468b23'::uuid, 'mk', 'Му давате половина од кодот, бидејќи тоа е доволно за да започне промената'),
  ('5d017666-f1e0-5f56-8445-3ec91cf52797'::uuid, 'sq', 'Nuk jepni kodin, ndaloni punëvënien dhe kontrolloni kërkesën te ekipi i IT nga numri i njohur'),
  ('5d017666-f1e0-5f56-8445-3ec91cf52797'::uuid, 'en', 'Do not give the code, end the call, and check the request with the IT team on the known number'),
  ('5d017666-f1e0-5f56-8445-3ec91cf52797'::uuid, 'mk', 'Не го давате кодот, го прекинувате разговорот и го проверувате барањето кај тимот за ИТ на познатиот број'),
  ('e77c4b7a-5d65-5031-802d-49118f981f56'::uuid, 'sq', 'Kërkoni që personi të japë emrin e shefit para se të jepni kodin'),
  ('e77c4b7a-5d65-5031-802d-49118f981f56'::uuid, 'en', 'Ask the caller to give the boss''s name before you give the code'),
  ('e77c4b7a-5d65-5031-802d-49118f981f56'::uuid, 'mk', 'Барате да ви го каже името на шефот пред да му го дадете кодот'),
  ('99fe8622-e1df-5f79-9f14-8dbc9310e8a1'::uuid, 'sq', 'E saktë'),
  ('99fe8622-e1df-5f79-9f14-8dbc9310e8a1'::uuid, 'en', 'True'),
  ('99fe8622-e1df-5f79-9f14-8dbc9310e8a1'::uuid, 'mk', 'Тачно'),
  ('b2263ce6-8734-54bc-a8e3-eb780ec0bdec'::uuid, 'sq', 'E pasaktë'),
  ('b2263ce6-8734-54bc-a8e3-eb780ec0bdec'::uuid, 'en', 'False'),
  ('b2263ce6-8734-54bc-a8e3-eb780ec0bdec'::uuid, 'mk', 'Неточно'),
  ('7af10251-d433-57cf-80f6-bf41ce7d6ec8'::uuid, 'sq', 'Të fshijë mesazhin pa lënë asnjë gjurmë'),
  ('7af10251-d433-57cf-80f6-bf41ce7d6ec8'::uuid, 'en', 'To delete the message without leaving any trace'),
  ('7af10251-d433-57cf-80f6-bf41ce7d6ec8'::uuid, 'mk', 'Да го избрише пораката без да остави трага'),
  ('32af0d39-977e-5942-b723-ce135b884a98'::uuid, 'sq', 'Të dërgojë mesazhin dhe të dhënat teknike te ekipi i sigurisë, ta bllokojë dërgesin dhe të përmirësojë filtrat'),
  ('32af0d39-977e-5942-b723-ce135b884a98'::uuid, 'en', 'To send the message and its technical data to the security team, block the sender and improve the filters'),
  ('32af0d39-977e-5942-b723-ce135b884a98'::uuid, 'mk', 'Да го испрати пораката и техничките податоци во тимот за безбедност, да го блокира испраќачот и да ги подобри филтрите'),
  ('c17d34da-0cb8-53c9-b7e2-b95150836fad'::uuid, 'sq', 'Të krijojë automatikisht një email për të gjitha kolegët'),
  ('c17d34da-0cb8-53c9-b7e2-b95150836fad'::uuid, 'en', 'To automatically create an email for all colleagues'),
  ('c17d34da-0cb8-53c9-b7e2-b95150836fad'::uuid, 'mk', 'Да создаде автоматски е-мејл за сите колеги'),
  ('60839a71-bfce-59a1-aa2b-ff0897ef4ae4'::uuid, 'sq', 'Të ndryshojë fjalëkalimin e llogarisë suaj'),
  ('60839a71-bfce-59a1-aa2b-ff0897ef4ae4'::uuid, 'en', 'To change the password of your own account'),
  ('60839a71-bfce-59a1-aa2b-ff0897ef4ae4'::uuid, 'mk', 'Да ја смени лозинката на вашата сопствена сметка'),
  ('d8220dd9-6661-54be-aa77-6b711014436c'::uuid, 'sq', 'Ndryshimi i numrit të llogarisë bankare për pagesat'),
  ('d8220dd9-6661-54be-aa77-6b711014436c'::uuid, 'en', 'A change of the bank account number for payments'),
  ('d8220dd9-6661-54be-aa77-6b711014436c'::uuid, 'mk', 'Промена на бројот на банковска сметка за плаќања'),
  ('ea354982-feda-52f8-b973-55f7e2acd36c'::uuid, 'sq', 'Logot e organizatës në fund të mesazhit'),
  ('ea354982-feda-52f8-b973-55f7e2acd36c'::uuid, 'en', 'The organisation''s logo at the end of the message'),
  ('ea354982-feda-52f8-b973-55f7e2acd36c'::uuid, 'mk', 'Логото на организацијата на крајот на пораката'),
  ('34fe467a-5f27-5456-baf8-e053d5fe0add'::uuid, 'sq', 'Përgjigja brenda një ore pune'),
  ('34fe467a-5f27-5456-baf8-e053d5fe0add'::uuid, 'en', 'A reply within one working hour'),
  ('34fe467a-5f27-5456-baf8-e053d5fe0add'::uuid, 'mk', 'Одговор во рок од еден работен час'),
  ('e549f099-c4c6-529e-b077-1e8d41b4e55c'::uuid, 'sq', 'Faleminderit për bashkëpunimin e vazhdueshëm'),
  ('e549f099-c4c6-529e-b077-1e8d41b4e55c'::uuid, 'en', 'A thank-you for the continued cooperation'),
  ('e549f099-c4c6-529e-b077-1e8d41b4e55c'::uuid, 'mk', 'Благодариност за понатамушната соработка'),
  ('88d6b1f1-0267-55ff-ab53-5255c3297100'::uuid, 'sq', 'Domain që nuk i ngjan domain-it të partnerit'),
  ('88d6b1f1-0267-55ff-ab53-5255c3297100'::uuid, 'en', 'A domain that does not resemble the partner''s domain'),
  ('88d6b1f1-0267-55ff-ab53-5255c3297100'::uuid, 'mk', 'Домен што не личи на доменот на партнерот'),
  ('1a8cc345-6675-57ae-b6a4-5cb27bce3730'::uuid, 'sq', 'Urgjencë artificiale dhe kërkesë për të shmangur kontrollet'),
  ('1a8cc345-6675-57ae-b6a4-5cb27bce3730'::uuid, 'en', 'Artificial urgency and a request to skip the controls'),
  ('1a8cc345-6675-57ae-b6a4-5cb27bce3730'::uuid, 'mk', 'Вешта итност и барање да се избегнат контролите'),
  ('59efb0f9-2ed9-5ca7-9419-4f3f1d0b6a74'::uuid, 'sq', 'Instalim i softverit nga një lidhje e panjohur'),
  ('59efb0f9-2ed9-5ca7-9419-4f3f1d0b6a74'::uuid, 'en', 'Installation of software from an unknown link'),
  ('59efb0f9-2ed9-5ca7-9419-4f3f1d0b6a74'::uuid, 'mk', 'Инсталирање софтвер од непозната врска'),
  ('2a61687d-c01a-54e1-a80c-6c760e63af53'::uuid, 'sq', 'Mungesa e një arsyeje të qartë për kërkesën'),
  ('2a61687d-c01a-54e1-a80c-6c760e63af53'::uuid, 'en', 'The absence of a clear reason for the request'),
  ('2a61687d-c01a-54e1-a80c-6c760e63af53'::uuid, 'mk', 'Отсуството на јасен повод за барањето'),
  ('cb4d48af-a78e-587e-9bf9-db7f097827c1'::uuid, 'sq', 'Numri i fjalëve të gjata në mesazh'),
  ('cb4d48af-a78e-587e-9bf9-db7f097827c1'::uuid, 'en', 'The number of long words in the message'),
  ('cb4d48af-a78e-587e-9bf9-db7f097827c1'::uuid, 'mk', 'Бројот на долги зборови во пораката'),
  ('4c3455f5-89da-5bc1-aae8-0f5dce399266'::uuid, 'sq', 'Të mos ndryshojë asgjë dhe të verifikojë kërkesën me kanal të dytë pas kthimit në punë'),
  ('4c3455f5-89da-5bc1-aae8-0f5dce399266'::uuid, 'en', 'To change nothing and verify the request through a second channel after returning to work'),
  ('4c3455f5-89da-5bc1-aae8-0f5dce399266'::uuid, 'mk', 'Да не менува ништо и да ја провери барањето преку втор канал по враќањето на работа'),
  ('4d792477-aa36-5568-82ae-12c6c1fd7bb9'::uuid, 'sq', 'Të ndryshojë numrin meqë menaxheri e ka miratuar sipas kontrolluesit'),
  ('4d792477-aa36-5568-82ae-12c6c1fd7bb9'::uuid, 'en', 'To change the number since the manager approved it according to the accountant'),
  ('4d792477-aa36-5568-82ae-12c6c1fd7bb9'::uuid, 'mk', 'Да го смени бројот бидејќи менаџерот го одобрил според счетоводителот'),
  ('e59dd39f-f697-57b6-a155-928094f231bf'::uuid, 'sq', 'T''i japë numrin e ri menjëherë që furnizimi të mos vonohet'),
  ('e59dd39f-f697-57b6-a155-928094f231bf'::uuid, 'en', 'To give the new number immediately so the supply is not delayed'),
  ('e59dd39f-f697-57b6-a155-928094f231bf'::uuid, 'mk', 'Веднаш да го даде новиот број за набавката да не се одложи'),
  ('ebc8e48c-1914-5369-9342-2c2769fe23d6'::uuid, 'sq', 'Të kërkojë që kontrolluesi të dërgojë email me nënshkrimin e menaxherit'),
  ('ebc8e48c-1914-5369-9342-2c2769fe23d6'::uuid, 'en', 'To ask the accountant to send an email with the manager''s signature'),
  ('ebc8e48c-1914-5369-9342-2c2769fe23d6'::uuid, 'mk', 'Да побара од счетоводителот да испрати мејл со потписот на менаџерот'),
  ('22df161e-5449-57dc-b11d-2fdc31c104ef'::uuid, 'sq', 'E saktë'),
  ('22df161e-5449-57dc-b11d-2fdc31c104ef'::uuid, 'en', 'True'),
  ('22df161e-5449-57dc-b11d-2fdc31c104ef'::uuid, 'mk', 'Тачно'),
  ('17beb9b0-400b-5469-805c-adfb4df0c4e6'::uuid, 'sq', 'E pasaktë'),
  ('17beb9b0-400b-5469-805c-adfb4df0c4e6'::uuid, 'en', 'False'),
  ('17beb9b0-400b-5469-805c-adfb4df0c4e6'::uuid, 'mk', 'Неточно'),
  ('a95dcb05-5718-5ff1-a419-d97cf255c026'::uuid, 'sq', 'Orët e punonjësit që nuk mund të punojë'),
  ('a95dcb05-5718-5ff1-a419-d97cf255c026'::uuid, 'en', 'The hours of the employee who cannot work'),
  ('a95dcb05-5718-5ff1-a419-d97cf255c026'::uuid, 'mk', 'Часовите на вработениот што не може да работи'),
  ('b6fb0ccb-fa7b-5d27-8a4c-84cd0a633490'::uuid, 'sq', 'Kostoja e specialistit të jashtëm'),
  ('b6fb0ccb-fa7b-5d27-8a4c-84cd0a633490'::uuid, 'en', 'The cost of the external specialist'),
  ('b6fb0ccb-fa7b-5d27-8a4c-84cd0a633490'::uuid, 'mk', 'Трошокот на надворешниот специалист'),
  ('38476e6d-d096-5811-9465-ca5aefa3ca6c'::uuid, 'sq', 'Kostoja e zëvendësimit të pajisjeve të prekura'),
  ('38476e6d-d096-5811-9465-ca5aefa3ca6c'::uuid, 'en', 'The cost of replacing the affected devices'),
  ('38476e6d-d096-5811-9465-ca5aefa3ca6c'::uuid, 'mk', 'Трошокот за замена на оштетените уреди'),
  ('f7f72b3f-9bf2-5f6f-904e-b62ec5d075e7'::uuid, 'sq', 'Kostoja e trajnimit vjetor të gjithë stafit'),
  ('f7f72b3f-9bf2-5f6f-904e-b62ec5d075e7'::uuid, 'en', 'The cost of the annual training for the whole staff'),
  ('f7f72b3f-9bf2-5f6f-904e-b62ec5d075e7'::uuid, 'mk', 'Трошокот за годишното обучување на целиот персонал'),
  ('3b8d2827-6c9b-5148-9a91-b595b4354011'::uuid, 'sq', 'Kostoja e licencës vjetore të antivirusit'),
  ('3b8d2827-6c9b-5148-9a91-b595b4354011'::uuid, 'en', 'The cost of the annual antivirus licence'),
  ('3b8d2827-6c9b-5148-9a91-b595b4354011'::uuid, 'mk', 'Трошокот за годишната лиценца на антивирусот')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ---------------------------------------------------------------------
-- Fundi i seed-it. Kursi mbetet is_published = false deri ta shqyrtoje admini.
-- ---------------------------------------------------------------------
