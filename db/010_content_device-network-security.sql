-- ====================================================================
-- Sirota — seed i kursit 'device-network-security'
-- Gjeneruar nga services/courses/device-network-security/ (mos e edito me dore).
--   python tools/gen_course_seeds.py
-- ====================================================================

-- ----------------------------------------------------------------------- kursi
insert into public.courses (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)
values ('7eca03fc-5cb1-55ad-a348-470ab92be906'::uuid, 'device-network-security', 'employees', 'basics', 140, false, 30, 12)
on conflict (slug) do update
  set audience          = excluded.audience,
      level             = excluded.level,
      duration_min      = excluded.duration_min,
      cert_valid_months = excluded.cert_valid_months;

-- ----------------------------------------------------------- course_translations
insert into public.course_translations (course_id, lang, title, summary, description_md)
select v.course_id, v.lang, v.title, v.summary, v.description_md
from (values
  ('7eca03fc-5cb1-55ad-a348-470ab92be906'::uuid, 'sq', 'Pajisjet dhe rrjetet', 'Telefoni, laptop-i, Wi-Fi-ja e hotelit dhe disku i jashtëm — si t''i mbani të sigurta dhe çfarë të bëni kur diçka shkon keq.', 'Shumica e ndërhyrimeve nuk vijnë nga hakerët e famshëm, por nga pajisjet që përdorim çdo ditë: telefon pa përditësim, laptop me disk të pa kriptuar, Wi-Fi publik ku dikush kërkon të ndërtojë një faqe të rreme, ose një skedar i marrë nga një mik që ''nuk është gjë i rëndësishëm''. Ky kurs mëson t''i mbani pajisjet tuaja të pastra, të njohni rreziqet e rrjeteve publike dhe të kemi plan kur pajisja humbet ose infektohet.'),
  ('7eca03fc-5cb1-55ad-a348-470ab92be906'::uuid, 'en', 'Devices and networks', 'Phone, laptop, hotel Wi-Fi and external drives — how to keep them safe and what to do when something goes wrong.', 'Most breaches do not come from famous hackers, but from the devices we use every day: a phone without updates, a laptop with an unencrypted disk, public Wi-Fi where someone builds a fake login page, or a file from a friend that ''isn''t important''. This course teaches you to keep your devices clean, recognise the risks of public networks and have a plan when a device is lost or infected.'),
  ('7eca03fc-5cb1-55ad-a348-470ab92be906'::uuid, 'mk', 'Уреди и мрежи', 'Телефон, лаптоп, хотелски Wi-Fi и надворешен диск — како да ги чувате безбедни и што да правите кога нешто оди по зло.', 'Повеќето проби не доаѓаат од познати хакери, туку од уредите што ги користиме секој ден: телефон без ажурирања, лаптоп со нешифриран диск, јавен Wi-Fi каде некој гради лажна страница за најава, или датотека од пријател што ''не е важна''. Овој курс ќе вежбате да ги одржувате уредите чисти, да ги препознавате ризиците на јавните мрежи и да имате план кога уредот ќе се изгуби или зарази.')
) as v(course_id, lang, title, summary, description_md)
on conflict (course_id, lang) do update
  set title         = excluded.title,
      summary       = excluded.summary,
      description_md = excluded.description_md;

-- ----------------------------------------------------------------------- modulet
insert into public.modules (id, course_id, sort_order, level)
select v.id, c.id, v.sort_order, v.level
from (values
  ('c75eed15-9591-5895-8085-4128d6726959'::uuid, 1, 'basics'),
  ('3cd5c86d-a461-5657-b910-3858eebaa079'::uuid, 2, 'intermediate'),
  ('e8e0214e-f7cf-5b9c-b4b6-5759262ac8d6'::uuid, 3, 'advanced'),
  ('63e61f4e-bdca-54d2-890e-6b0b269ac753'::uuid, 4, 'advanced')
) as v(id, sort_order, level)
cross join (select id from public.courses where slug = 'device-network-security') c
on conflict (id) do update
  set course_id  = excluded.course_id,
      sort_order = excluded.sort_order,
      level      = excluded.level;

-- ---------------------------------------------------------- module_translations
insert into public.module_translations (module_id, lang, title, intro_md)
select v.module_id, v.lang, v.title, null
from (values
  ('c75eed15-9591-5895-8085-4128d6726959'::uuid, 'sq', 'Pajisjet dhe përditësimet'),
  ('c75eed15-9591-5895-8085-4128d6726959'::uuid, 'en', 'Devices and updates'),
  ('c75eed15-9591-5895-8085-4128d6726959'::uuid, 'mk', 'Уреди и ажурирања'),
  ('3cd5c86d-a461-5657-b910-3858eebaa079'::uuid, 'sq', 'Rrjetet dhe Wi-Fi'),
  ('3cd5c86d-a461-5657-b910-3858eebaa079'::uuid, 'en', 'Networks and Wi-Fi'),
  ('3cd5c86d-a461-5657-b910-3858eebaa079'::uuid, 'mk', 'Мрежи и Wi-Fi'),
  ('e8e0214e-f7cf-5b9c-b4b6-5759262ac8d6'::uuid, 'sq', 'Të dhënat dhe backup-et'),
  ('e8e0214e-f7cf-5b9c-b4b6-5759262ac8d6'::uuid, 'en', 'Data and backups'),
  ('e8e0214e-f7cf-5b9c-b4b6-5759262ac8d6'::uuid, 'mk', 'Податоци и резервни копии'),
  ('63e61f4e-bdca-54d2-890e-6b0b269ac753'::uuid, 'sq', 'Hyrja fizike dhe kërcënimet'),
  ('63e61f4e-bdca-54d2-890e-6b0b269ac753'::uuid, 'en', 'Physical access and threats'),
  ('63e61f4e-bdca-54d2-890e-6b0b269ac753'::uuid, 'mk', 'Физички пристап и закани')
) as v(module_id, lang, title)
on conflict (module_id, lang) do update set title = excluded.title;

-- --------------------------------------------------------------------- leksionet
insert into public.lessons
  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status, level, illustration)
select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, 80, v.is_kids, true, 'draft', v.level, v.illustration
from (values
  ('4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'c75eed15-9591-5895-8085-4128d6726959'::uuid, 'perditesimet-e-sigurise', 1, 6, false, 'basics', ''),
  ('c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'c75eed15-9591-5895-8085-4128d6726959'::uuid, 'aplikacionet-dhe-burimet-e-besueshme', 2, 6, false, 'basics', ''),
  ('761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'c75eed15-9591-5895-8085-4128d6726959'::uuid, 'bllokimi-kriptimi-dhe-baterija', 3, 7, false, 'basics', ''),
  ('36434493-db64-5099-9040-64f6bbe3626c'::uuid, '3cd5c86d-a461-5657-b910-3858eebaa079'::uuid, 'rrjetet-publike', 1, 6, false, 'intermediate', ''),
  ('01ac74a3-9728-540b-a194-f373983864f4'::uuid, '3cd5c86d-a461-5657-b910-3858eebaa079'::uuid, 'rrjeti-reme-dhe-vpn', 2, 7, false, 'intermediate', ''),
  ('5959b904-772d-59c9-82eb-c0529733fed9'::uuid, '3cd5c86d-a461-5657-b910-3858eebaa079'::uuid, 'routeri-hotspoti-dhe-puna', 3, 7, false, 'intermediate', ''),
  ('b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'e8e0214e-f7cf-5b9c-b4b6-5759262ac8d6'::uuid, 'te-dhenat-sensitive', 1, 6, false, 'advanced', ''),
  ('70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'e8e0214e-f7cf-5b9c-b4b6-5759262ac8d6'::uuid, 'backupet-321', 2, 7, false, 'advanced', ''),
  ('fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'e8e0214e-f7cf-5b9c-b4b6-5759262ac8d6'::uuid, 'pajisjet-e-dhena-jashte', 3, 6, false, 'advanced', ''),
  ('5d044396-9941-5139-8263-8c575adadb02'::uuid, '63e61f4e-bdca-54d2-890e-6b0b269ac753'::uuid, 'hyrja-fizike-pajisjet', 1, 6, false, 'advanced', ''),
  ('80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, '63e61f4e-bdca-54d2-890e-6b0b269ac753'::uuid, 'kercenimet-nga-brenda', 2, 6, false, 'advanced', ''),
  ('4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, '63e61f4e-bdca-54d2-890e-6b0b269ac753'::uuid, 'siguria-fizike-dhe-ransomware', 3, 7, false, 'advanced', '')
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
  ('4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'sq', 'Pse janë të rëndësishme përditësimet e sigurisë', '## Përditësimi i sigurisë, jo thjesht një version i ri

Çdo program që përdorni — telefoni, laptopi, shfletuesi, edhe routeri — ka në kodin e tij vende ku gabon. Sulmuesit i njohin këto vende dhe i përdorin automatikisht për të gjetur pajisjet që nuk kanë marrë përditësim. Nuk kërkohet ndonjë aftësi e veçantë: mjafton që pajisja të jetë online dhe të jetë pak më e vjetër se versioni i fundit.

Një përditësim i sigurisë është zakonisht një version i vogël që mbulon një problem të vetëm. Nuk e ndryshon pamjen e pajisjes dhe nuk shton funkcione të reja, por heq një derë që dikush tjetër tashmë e ka gjetur. Përditësimi i funksionit, nga ana tjetër, sjell gjëra të reja: një kamera më e mirë, bateri që zgjat më shumë, ndërfaqe e ridizajnuar.

Arsyeja e vërtetë për të përditësuar nuk është dëshira për gjëra të reja. Është kostoja që krijojnë sulmuesit kur gjejnë një derë. Sa më shumë vonoheni, aq më shumë kohë kanë për të përdorur atë derë.

## Nga vijnë përditësimet

Tre burime duhet kontrolluar rregullisht:

- **Sistemi operativ** — telefoni dhe laptopi. Përditësimet vijnë vetë, por shumica e njerëzve zgjedh "Më vonë" dhe harron.
- **Aplikacionet** — shfletuesi, programi i email-it dhe aplikacionet e punës. Ato përditësohen njëra nga njëra dhe shpesh pas shumë muajsh.
- **Pajisjet e rrjetit** — routeri. Firmware-i i tij harrohet më shumë se çdo gjë tjetër, sepse nuk e ndryshon asgjë që shihet në ekran.

## Si ta bëni pa harruar

1. Ndezni përditësimet automatike, përfshi instalimin vetëm në Wi-Fi.
2. Kontrolloni një herë në javë vendin ku shfaqet njoftimi i përditësimit.
3. Rinisni pajisjen pas përditësimit. Shumica e përditësimeve të sigurisë zbatohen vetëm pas rindërtimit.
4. Mos e shkarkoni përditësimin nga një lidhje që ju vjen në mesazh, edhe nëse duket si njoftim zyrtar.

## Shembull praktik

Një punonjëse ka telefonin gjithnjë në versionin e parë të lëshimit të fabrikës dhe nuk e ka ndryshuar kurrë. Një mbrëmje, një mesazh i panjohur me një "lidhje falas" për një biletë koncerti e bind telefonin të hapë një faqe të rreme. Aplikacioni që u shkarkua shfrytëzon një dobësi të njohur që ishte përditësuar dy muaj më parë. Askush nuk ka qenë i pakujdesshëm: thjesht pajisja nuk e ka marrë asnjë përditësim.

Nëse ajo do të kishte pasur përditësimet automatike, ajo faqe do të kishte qenë thjesht një faqe e zbrazët.

### Përmbledhje

- Përditësimi i sigurisë mbyll një derë që tashmë e dinë të gjithë.
- Aktivizojeni përditësimet automatike dhe kontrollojeni një herë në javë.
- Rinisni pajisjen pas çdo përditësimi të sigurisë.
', '- Të dalloni përditësimin e sigurisë nga përditësimi i funksionit
- Të aktivizoni përditësimet automatike dhe t''i kontrolloni rregullisht
- Të shmangni instalimin e përditësimeve nga lidhje në mesazhe'),
  ('4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'en', 'Why security updates matter', '## Security updates, not just a new version

Every program you use — phone, laptop, browser, even the router — has places in its code where it gets things wrong. Attackers know these places and use them automatically to find devices that have not been updated. No special skill is required: the device only has to be online and slightly older than the latest version.

A security update is usually a small release that fixes one single problem. It does not change how the device looks and adds no new features, but it removes a gap that somebody else has already found. A feature update, on the other hand, brings new things: a better camera, a longer-lasting battery, a redesigned interface.

The real reason to update is not the wish for new things. It is the cost that attackers create when they find a gap. The longer you postpone, the more time they have to use it.

## Where updates come from

Three sources need a regular check:

- **The operating system** — phone and laptop. Updates arrive on their own, but most people choose "Later" and forget.
- **Applications** — the browser, the email app and the apps used for work. They update one by one and often many months late.
- **Network devices** — the router. Its firmware is forgotten more than anything else, because it changes nothing you can see on screen.

## How to do it without forgetting

1. Turn automatic updates on, including installing over Wi-Fi.
2. Once a week, check the place where the update notice appears.
3. Restart the device after an update. Most security updates only take effect after a restart.
4. Never download an update from a link that arrives by message, even if it looks official.

## A practical example

An employee keeps her phone on the very first release from the factory and never changes it. One evening, a message from an unknown sender with a "free concert ticket" link convinces the phone to open a fake page. The downloaded app exploits a known weakness that was patched two months earlier. Nobody was careless: the device simply never received an update.

With automatic updates on, that page would have been an empty page.

### Summary

- A security update closes a gap that everybody already knows about.
- Turn on automatic updates and check once a week.
- Restart the device after every security update.
', '- Tell a security update apart from a feature update
- Turn on automatic updates and check them regularly
- Avoid installing updates from links that arrive by message'),
  ('4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'mk', 'Зошто се важни безбедносните ажурирања', '## Безбедносно ажурирање, не само нова верзија

Секоја програма што ја користите — телефон, лаптоп, прелистувач, дури и рутерот — има места во својот код каде што работи неправилно. Нападувачите ги знаат овие места и автоматски ги користат за да ги најдат уредите што не се ажурирале. Не се потребни никакви специјални вештини: доволно е уредот да е онлајн и да е малку стариј од најновата верзија.

Безбедносното ажурирање обично е мала верзија што поправува само еден проблем. Не го менува изгледот на уредот и не додава нови можности, но го отстранува пробата што некој веќе ја открил. Ажурирањето со нови можности, од друга страна, носи нови работи: подобра камера, подолго траење на батеријата, преработен интерфејс.

Вистинската причина да се ажурира не е желбата за нови работи. Тоа е цената што ја создаваат нападувачите кога ќе го откријат пробот. Колку подолго го одложувате, толку повеќе време имаат да го искористат.

## Од каде доаѓаат ажурирањата

Три извори треба редовно да се проверуваат:

- **Оперативниот систем** — телефонот и лаптопот. Ажурирањата доаѓаат сами, но повеќето луѓе избираат "Подоцна" и забораваат.
- **Апликациите** — прелистувачот, апликацијата за е-пошта и апликациите што се користат за работа. Тие се ажурираат една по една и често со месеци заостанување.
- **Мрежните уреди** — рутерот. Неговиот фирмвер е најзабораен од сè, бидејќи не менува ништо што се гледа на екранот.

## Како да го направите без да заборавите

1. Вклучете ги автоматските ажурирања, вклучително и инсталирањето преку Wi-Fi.
2. Еднаш неделно проверете го местото каде што се појавува известувањето за ажурирање.
3. Рестартирајте го уредот по ажурирањето. Повеќето безбедносни ажурирања се применуваат само по рестартирање.
4. Никогаш не преземајте ажурирање од линк што ви го испраќа порака, дури и да изгледа како официјално известување.

## Пример од практиката

Една вработена го чува телефонот на првото фабричко издание и никогаш не го менува. Една вечер, порака од непознат испратич со линк за "бесплатна карта" го наведе телефонот да ја отвори лажна страница. Преземаната апликација ја искористува позната слабост што била поправена пред два месеци. Никој не беше небрежен: уредот само никогаш не добил ажурирање.

Со автоматски ажурирања, таа страница би била само празна страница.

### Заклучок

- Безбедносното ажурирање го затвора пробот што го знаат сите.
- Вклучете ги автоматските ажурирања и проверувајте еднаш неделно.
- Рестартирајте го уредот по секое безбедносно ажурирање.
', '- Да ја разликувате безбедносното ажурирање од ажурирањето со нови можности
- Да ги вклучите автоматските ажурирања и редовно да ги проверувате
- Да го избегнувате инсталирањето ажурирања од линкови во пораки'),
  ('c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'sq', 'Aplikacionet e pasiudhëshme dhe burimet e besueshme', '## Çfarë është një aplikacion i pasiudhëshëm

Një aplikacion i pasiudhëshëm është çdo program që nuk e ka bërë prodhuesi i sistemit tuaj operativ ose kompania që e ka shitur pajisjen. Paku me temat, lojëra falas që premtojnë "më shumë hapësirë", programet e "pastrimit" të telefonit dhe ndihmat virtuale janë shembujt klasikë. Disa janë plotësisht të padëmshme; shumë ekzistojnë për të shitur reklama; disa janë vërtet të rrezikshëm.

## Pse të hiqen

Arsyeja kryesore është e zakonshme, por e vërtetë: aplikacioni që nuk ju duhet mbetet ende i hapur në sfond dhe vazhdon të konsumojë bateri, të dhëna dhe band. Por disa aplikacione kërkojnë leje që nuk kanë asnjë lidhje me punën e tyre — qasje në kontakte, fotografi, pozicion ose mikrofon. Lejet e tepërt janë problem edhe kur vetë aplikacioni është i nënshtëruar.

Një punonjës ka instaluar një "kalkulator të akumulueshëm" që kërkonte qasje në kontakte dhe pozicion. Asnjëra prej kërkesave nuk i duhej. Aplikacioni ngjyroi një kopje të librit të adresave te një server dhe punonjësi nuk e kuptoi kurrë ku shkonte informacioni i tij.

## Lejet: më pak është më mirë

Para se të pranoni një leje, pyesni veten:

- A e ka nevojë kjo aplikacion për punën që po bëni?
- A mund ta bëni pa këtë leje?
- A e keni ndryshuar lejen më vonë, kur të keni kuptuar çfarë bënte vërtet aplikacioni?

Shumica e sistemeve operative lejojnë të tërhiqni një leje pasi të jetë dhënë. Bëjeni këtë rregull: hapni cilësimet e aplikacionit, shikoni listën e lejeve dhe hiqni ato që janë pa vend.

## Vetëm nga burime të besueshme

Aplikacionet instalohen nga dy vende: dyqani i sistemit operativ ose faqja e prodhuesit të pajisjes. Nga askush tjetër, jo.

- Shmangni instalimin manual nga një skedar që ju vjen me mesazh ose nga një faqe e gjetur në internet.
- Kontrolloni emrin e zhvilluesit. Për një bankë ose një shërbim zyrtar, emri duhet të jetë i saktë dhe i njohur.
- Shikoni vlerësimet dhe numrin e shkarkimeve, por mos i prisni shumë: një aplikacion i rremë mund të ketë mijëra shkarkime të rreme.
- Preferojeni versionin zyrtar edhe kur një kopje duket më e lirë.

Një student instalon një aplikacion falas "kripëzues" që i duhej për një lojë. Faqja dërgoi një skedar që jo vetëm shtoi reklama, por edhe fshiku mesazhet e tij. Instalimi nga një faqe e panjohur ishte vendi ku filloi i gjithë problemi.

### Përmbledhje

- Hiqni çdo aplikacion që nuk e përdorni.
- Shikoni lejet dhe tërhiqni ato që janë të tepërt.
- Instaloni vetëm nga dyqani zyrtar ose faqja e prodhuesit.
', '- Të dalloni aplikacionin e pasiudhëshëm nga ai zyrtar ose i besueshëm
- Të kontrolloni lejet që kërkojnë aplikacionet dhe t''i heqni ato që s''ju duhen
- Të instaloni aplikacionet vetëm nga dyqani zyrtar ose faqja e prodhuesit'),
  ('c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'en', 'Unwanted apps and trusted sources', '## What an unwanted app is

An unwanted app is any program that was not made by the maker of your operating system or by the company that sold you the device. Wallpaper and theme packs, fake system cleaners, "phone booster" utilities and free games that promise extra storage are the classic examples. Some are completely harmless; many exist to sell advertising; a few are genuinely dangerous.

## Why they should be removed

The usual reason is boring but real: an app you never use still runs in the background, consuming battery, data and bandwidth. But some apps ask for permissions that have nothing to do with their job — access to contacts, photos, location or the microphone. Too many permissions are a problem even when the app itself is harmless.

An employee installed a "battery calculator" that asked for contacts and location. The app needed neither. It quietly uploaded a copy of the address book to a server, and the employee never found out where the data went.

## Permissions: less is more

Before accepting a permission, ask yourself:

- Does this app need it for the job I am doing?
- Can the job be done without it?
- Have I changed this permission later, once I knew what the app really did?

Most operating systems let you withdraw a permission after you have given it. Make it a rule: open the app settings, read the permission list and remove what is not needed.

## Only from trusted sources

Apps are installed from two places: the operating system store or the device maker''s own page. From nobody else.

- Avoid manual installation from a file sent in a message or downloaded from a page you found by searching.
- Check the developer name. For a bank app or an official service, the name must be exactly right and familiar.
- Look at the ratings and the number of downloads, but do not expect much: a fake app can have thousands of fake downloads.
- Prefer the official version even when a copy is cheaper.

A student installed a free "file unlocker" needed for a game. The page delivered a file that not only added advertising but also deleted the student''s messages. The installation from an unknown page was where the problem started.

### Summary

- Remove every app you do not use.
- Review permissions and withdraw the ones that are not needed.
- Install only from the official store or the device maker''s page.
', '- Tell an unwanted app apart from an official or trusted one
- Review the permissions apps request and remove the ones you do not need
- Install apps only from the official store or the maker''s own page'),
  ('c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'mk', 'Несаксани апликации и доверливи извори', '## Што е несаксана апликација

Несаксана апликација е секоја програма што не ја направил производителот на вашиот оперативен систем или компанијата што ви ја продала уредот. Пакети со тапети и теми, лажни „чистилки”, апликации за „зајакнување” на телефонот и бесплатни игри што обещаваат повеќе меморија се класични примери. Некои се сосема безопасни; многу постојат за да продаваат реклами; неколку навистина се опасни.

## Зошто треба да се отстранат

Обичаната причина е едноставна, но вистинска: апликација што никогаш не ја користте сепак се извршува во заднината и троши батерија, податоци и интернет. Но некои апликации бараат дозволи што немаат никаква врска со нивната работа — пристап до контакти, фотографии, локација или микрофон. Премногу дозволи се проблем дури и кога самата апликација е безопасна.

Еден вработен инсталирал „пресметувач на батерија” што барал контакти и локација. Апликацијата не му требаше ниту едното ниту другото. Таа тивка испратила копија од адресната книшка на сервер, а вработениот никогаш не дознал каде одеа податоците.

## Дозволите: помалку е повеќе

Пред да прифатите дозвола, прашајте се:

- Дали ја има потребата апликацијата за работата што ја правите?
- Дали работата може да се заврши без неа?
- Дали сте ја менувале оваа дозвола подоцна, кога разбравте што навистина прави апликацијата?

Повеќето оперативни системи дозволуваат да ја повлечете дозволата откако сте ја дале. Направете го правилото: отворете ја поставката на апликацијата, прегледајте ја листата на дозволи и отстранете што не е потребно.

## Само од доверливи извори

Апликациите се инсталираат од две места: продавницата на оперативниот систем или страницата на производителот на уредот. Од никого друго.

- Избегнувајте рачно инсталирање од датотека испратена порака или прекачена од страница која ја најдовте со пребарајте.
- Проверете го името на развивачот. За апликација на банка или официјална услуга, името мора да биде точно и познато.
- Погледнете ги оценките и бројот на преземања, но не очекувајте многу: лажна апликација може да има илјадни лажни реземања.
- Преферирајте ја официјалната верзија дури и кога копијата изгледа поевтина.

Еден студент инсталирал бесплатен „отклучувач на датотеки” што му бил потребен за игра. Страницата достави датотека што не само додаде реклами, туку и ги избриша пораките на студентот. Инсталацијата од непозната страница беше почетокот на проблемот.

### Заклучок

- Отстранете ја секоја апликација што не ја користите.
- Прегледајте ги дозволите и повлечете ги непотребните.
- Инсталирајте само од официјалната продавница или од страницата на производителот.
', '- Да разликувате несаксана апликација од официјална или доверлива
- Да ги проверите дозволите што ги бараат апликациите и да ги отстраните непотребните
- Да инсталирате апликации само од официјалната продавница или од страницата на производителот'),
  ('761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'sq', 'Bllokimi, kriptimi dhe mbrojtja e pajisjes', '## Bllokimi i ekranit: rreshti i parë i mbrojtjes

Bllokimi i ekranit është rreshti i parë i mbrojtjes. Një kod me gjashtë shifra është shumë më i vështirë për t''u thyer se sa katër, ndërsa një kod me katër shifra mund të thyhet për minuta në një pajisje të dedikikuar për thyerjen e tyre. Rregulli praktik: gjashtë shifra ose më shumë, një kombim që nuk lidhet me vitin tuaj të lindjes dhe asnjë kod që mund ta thuash me zë të lartë në telefon.

Biometria është shumë e mirë, por nuk e zëvendëson kodin. Gishti është pjesë e trupit dhe dikush mund ta detyrojë. Prandaj telefoni kërkon kodin edhe kur hapet me gisht. Mos e shkarkoni këtë hap: ruajeni kodin në kokë është pikërisht ajo që ju lejon të zhbërtheni ekranin nga distanca.

Aktivizoni edhe bllokimin automatik pas një minute ose dy. Një telefon i lënë i hapur në tavolinë e kafesë është më i rrezikshëm se sa mendon.

## Kriptimi: diskut që nuk lexohet

Kriptimi i diskut e shkruan gjithçka që pajisja ruan në një formë të padukshme pa një çelës. Edhe nëse dikush e heq diskun ose e thyen pajisjen, pa çelës nuk lexon asgjë: as foto, as mesazhe, as dokumente pune. Në Windows kjo quhet BitLocker, në macOS FileVault, ndërsa te telefoni kriptimi zakonisht është i ndezur bashkë me vendosjen në përdorim.

Kontrolloni që është vërtet aktiv, jo vetëm i pranishëm. Në Windows shtypni tasten Windows dhe kërkoni "Device encryption" ose hapni Settings > Privacy & security > Device encryption. Nëse pajisja nuk e mbështet kriptimin e plotë të diskut, një fjalëkalim i fortë dhe bllokim i menjëhershëm janë shumë më të mira se asgjë.

## Sistemi i freskët

"Sistemi i freskët" është mekanizmi që lejon pajisjen të nisë vetëm një sistem operativ të nënshkruar nga prodhuesi. Nëse dikush përpiqet të nisë një version të ndryshuar ose të heqë kontrollet, pajisja duhet të refuzojë. Kjo mbron nga sulmet që fshihen para se sistemi të nisë.

Rreziku i "root" ose "jailbreak" është i qartë: hiqni mbrojtjen dhe fitoni pak kontroll, por hapni derë për çdo aplikacion që instaloni. Nëse ju nevojiten ndryshime të tilla, përdorni pajisje të dedikikuar, jo telefonin e punës.

## Kur nuk jeni pranë pajisjes

- Mbyllni ekranin dhe aktivizoni bllokimin automatik para se të largoheni nga tryeza.
- Vendosni gjurmëzën e gjetjes së pajisjes (Find My / Find My Device), që të mund të bllokoni distancë.
- Mos e lini të lidhur në kabllo të panjohur në një kafene: portat e USB mund të shërbejnë për të nxirë të dhëna.
- Për baterinë, mos e lërni të lidhur në 100% gjithë natën dhe mbajeni pajisjen larg nxehtësisë; bateria e nxehur konsumohet më shpejt.

Një prind harroi telefonin në autobus. Falë gjurmëzës së gjetjes, e bllokoi nga distanca dhe fshiu të dhënat para se dikush të mundte t''i hapte. Asnjëra nga këto dy gjëra nuk do të ishte e mundur pa kodin e fortë dhe pa kriptimin e ndezur.

### Përmbledhje

- Gjashtë shifra, bllokim automatik dhe kod edhe kur përdorni biometrinë.
- Sigurohuni që kriptimi i diskut është vërtet i ndezur.
- Mos e shpërfillni sistemin e freskët dhe ruajeni pajisjen kur largoheni.
', '- Të zgjidhni dhe aktivizoni një bllokim të fortë të ekranit me kod dhe biometri
- Të kuptoni çfarë mbulon kriptimi i diskut dhe si siguroheni që është aktiv
- Të mbroteni pajisjen dhe baterinë kur nuk jeni pranë saj'),
  ('761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'en', 'Screen lock, encryption and device protection', '## The screen lock: the first line of defence

The screen lock is the first line of defence. A six-digit code is much harder to break than four, while a four-digit code can be guessed in minutes on a dedicated device. The practical rule is: six digits or more, a combination unrelated to your birth year, and never a code you would say out loud on the phone.

Biometrics are excellent, but they do not replace the code. A finger is part of your body and somebody can force it. That is why the phone still asks for the code even when it opens with a fingerprint. Do not skip that step: keeping the code in your head is exactly what allows you to wipe the screen remotely.

Also turn on the automatic lock after one or two minutes. A phone left open on a café table is more dangerous than most people think.

## Encryption: a disk nobody can read

Disk encryption writes everything the device stores in an unreadable form without a key. Even if somebody removes the disk or breaks the device, without the key they read nothing: no photos, no messages, no work documents. On Windows this is called BitLocker, on macOS FileVault, and on phones encryption is usually on once the device is set up.

Check that it is really enabled, not merely present. On Windows press the Windows key and search for "Device encryption" or open Settings > Privacy & security > Device encryption. If the device cannot do full-disk encryption, a strong password and an immediate lock are still far better than nothing.

## Secure boot

"Secure boot" is the mechanism that lets a device start only an operating system signed by its maker. If somebody tries to run a modified version or to remove the checks, the device must refuse. This blocks attacks that hide before the system starts.

The risk of rooting or jailbreaking is clear: you remove the protection and gain a little control, but you open the door for every app you install. If you need such changes, use a dedicated device, not the work phone.

## When you are away from the device

- Lock the screen and enable the automatic lock before you leave the desk.
- Turn on the device-finding feature (Find My / Find My Device) so you can lock it remotely.
- Do not leave it plugged into an unknown cable in a café: USB ports can be used to steal data.
- For the battery, do not leave it charging at 100% all night and keep the device away from heat; a hot battery wears out faster.

A parent left their phone on a bus. Thanks to the find-my-device feature they locked it remotely and wiped the data before anybody could open it. Neither of those two steps would have been possible without the strong code and with encryption switched on.

### Summary

- Six digits, automatic lock, and a code even when biometrics are used.
- Make sure disk encryption is really switched on.
- Do not defeat secure boot, and protect the device when you are away.
', '- Choose and enable a strong screen lock with a code and biometrics
- Understand what disk encryption covers and check that it is really on
- Protect the device and its battery when you are away from it'),
  ('761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'mk', 'Заклучување, шифрирање и заштита на уредот', '## Заклучувањето на екранот: првата линија на одбрана

Заклучувањето на екранот е првата линија на одбрана. Шестцифрен код е многу потешко да се пробие од четрицифрен, а код од четири цифри може да се погоди за минути на уред наменет само за тоа. Практичното правило е: шест цифри или повеќе, комбинација што не е поврзана со годината на раѓање, и никогаш код што би го кажале наглас по телефон.

Биометријата е одлична, но не го заменува кодот. Прст е дел од телото и некој може да го присили. Затоа телефонот сè уште го бара кодот дури и кога се отвора со отпечаток. Не го прескокнувајте тој чекор: чувањето на кодот во главата е токму тоа што ви овозможува да го избришете екранот од далечина.

Вклучете го и автоматското заклучување по една или две минути. Телефон оставен отворен на маса во кафе е поопасен отколку што повеќето луѓе мислат.

## Шифрирање: диск што никој не може да го прочита

Шифрирањето на дискот ги запишува сите работи што уредот ги чува во нечитлив облик без клуч. Дури и ако некој го извади дискот или го раствори уредот, без клуч не чита ништо: ниту фотографии, ниту пораки, ниту работни документи. На Windows тоа се вика BitLocker, на macOS FileVault, а на телефоните шифрирањето обично е вклучено уште при поставувањето.

Проверете дека навистина е вклучено, а не само дека постои. На Windows притиснете го клучот Windows и пребарајте "Device encryption" или отворете Settings > Privacy & security > Device encryption. Ако уредот не поддржува целосно шифрирање на дискот, силна лозинка и моментално заклучување се сепак многу подобри од ништо.

## Безбеднотно стартување

"Secure boot" е механизмот што му дозволува на уредот да се стартува само со оперативен систем потпишан од производителот. Ако некој се обиде да стартува изменета верзија или да ги отстрани проверките, уредот мора да го одбие. Ова ги блокира нападите што се скриваат пред да се стартува системот.

Ризикот од rooting или jailbreaking е јасен: го отстранувате заштитата и добивате малку контрола, но отворате врата на секоја апликација што ја инсталирате. Ако ви се потребни такви промени, користете уред наменет само за тоа, не работниот телефон.

## Кога сте надвор од уредот

- Заклучете го екранот и вклучете го автоматското заклучување пред да заминете од работното место.
- Вклучете ја функцијата за наоѓање на уредот (Find My / Find My Device) за да можете да го заклучите од далечина.
- Не го оставајте приключен во непознат кабел во кафе: USB портите можат да се користат за крадење податоци.
- За батеријата, не ја оставајте да се полни на 100% цела ноќ и чувајте го уредот подалеку од топлина; загретата батерија се троши побрзо.

Еден родител го заборавил телефонот во автобус. Благодарејќи на функцијата за наоѓање, го заклучил од далечина и ги избришал податоците пред некој да може да го отвори. Ниту еден од овие два чекора не би бил можен без силниот код и со вклучено шифрирање.

### Заклучок

- Шест цифри, автоматско заклучување и код дури и кога се користи биометријата.
- Проверете дека шифрирањето на дискот навистина е вклучено.
- Не го заобиколувајте безбеднотното стартување и чувајте го уредот кога сте надвор.
', '- Да изберете и вклучите силно заклучување на екранот со код и биометрија
- Да разберете што покрива шифрирањето на дискот и да проверите дека е навистина вклучено
- Да ја заштитите pajisјата и батеријата кога сте надвор од неа'),
  ('36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'sq', 'Çfarë ndodh kur lidhesh me një rrjet publik', '## Çfarë është një rrjet publik

Rrjeti i hotelit, kafejes apo universitetit është një router i përbashkët: të gjitha pajisjet ndërtojnë një rrjet të vetëm për të shpërndarë internetin. Kur lidheni, pajisja merr një adresë të brendshme dhe e kalon trafikun përmes routerit të hotelit. Para se të kaloni në internet shfaqet një faqe ku kërkohen të dhëna ose kushte përdorimi; kjo quhet portali captive. Është e zakonshme dhe e ligjshme, por është edhe vendi ku mësohen zakonet e gabuar: njerëzit lidhen me një emër rrjeti pa e pyetur kush e ka vënë.

## Çfarë mund ta shohë operatori i rrjetit

Në një rrjet pa kriptim, operatori dhe çdokush në të njëjtin rrjet mund ta shohin trafikun nga pajisja juaj: cilat faqe po hapni, sa gjatë qëndroni dhe çfarë kalon pa kriptim. Kjo nuk kërkon haker të aftë, por thjesht logjistikë të zakonshme. Lidhja e sigurë e faqeve mbron përmbajtjen, prandaj fjalëkalimi i punës që vendosni mbi një faqe me https është i mbrojtur. Por ajo nuk mbron gjithçka: emrin e rrjetit që po ndani, orarin tuaj dhe çdo aplikacion që nuk përdor kriptim.

## Kur rreziku bëhet i pranishëm

Rreziku më i madh nuk është rrjeti, por gjërat që lidhen pa pyetje. Telefoni ruan rrjetet me emra të njohur dhe u lidhet vetë, edhe në hotel. Një laptop mund të ketë gjithashtu aktive rrjetet e printuesit dhe të bashkëpunesit. Kur dikush krijon një rrjet me të njëjtin emër, pajisja juaj lidhet me të pa asnjë paralajmërim. Edhe dritarja “kërko në rrjet” ose “kontrollo pajisjet e lidhura” mund të fshihet nga vetë pajisja juaj.

## Shembull praktik

Një punonjës në konferencë në hotel hap laptop-in për të dërguar një prezantim. Telefoni i tij lidhet vetë me rrjetin “Hotel-Guest” me një kod që stafi e shkruan në tabelën e pranimit. Gjithçka duket normale: faqe me kushte përdorimi, kod, pastaj internet. Megjithatë, ai hyn në panelin e punës dhe fut fjalëkalimin. Lidhja e sigurë e faqes e mbron atë, por sesioni i hapur mbetet i dukshëm për çdokush në të njëjtin rrjet dhe askush nuk kontrollon cilësinë e asaj pajisjeje.

## Rregullat për të dhënat në rrjet publik

Tri rregulla të thjeshta mbullojnë shumicën e rrezikut. E para: puna, banka dhe dokumentet me të dhëna personale bëhen në një rrjet të besuar ose përmes tunelit të sigurt të punës, jo në Wi-Fi të hotelit. E dyta: nuk pranohet asnjë rrjet me emër të ngjashëm me një që e njohni, edhe nëse fjalëkalimi duket i saktë. E treta: nëse nuk mund ta shmangni rrjetin publik, e shkarkoni punën mbi celularin tuaj dhe ndezni një hotspot vetë, kështu lidhja juaj nuk kalon nëpër rrjetin e huaj.', '- Të shpjegoj pse rrjeti i hotelit, kafejes apo universitetit nuk është rrjeti yt.
- Të dalloj çfarë mund ta shohë operatori i rrjetit dhe çfarë mbrojnë vetëm lidhjet e sigurta.
- Të zbatoj tre rregulla për të dhënat që përdor në një rrjet të panjohur.'),
  ('36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'en', 'What happens when you join a public network', '## What a public network actually is

The network in a hotel, a café or a university is one shared router: every device joins a single network whose only purpose is to distribute internet access. When you join, your device receives an internal address and sends its traffic through the hotel''s router. Before you reach the internet, a page appears asking for details or terms of use; this is called a captive portal. It is normal and legitimate, but it is also the place where bad habits are learned: people connect to a network name without ever asking who set it up.

## What the network operator can see

On a network without encryption, the operator and anyone else on the same network can see the traffic leaving your device: which pages you open, how long you stay, and whatever content travels unencrypted. This requires no skilled attacker, only ordinary infrastructure. A secure connection protects the content of the pages, so the work password you type into an https page is protected. But it does not protect everything: the name of the network you are on, your working hours, and any application that does not encrypt its traffic.

## When the risk becomes real

The biggest risk is not the network itself, but the things that connect without asking. A phone remembers networks by name and joins them on its own, even in a hotel. A laptop may keep the printer network and the office network saved. When someone creates a network with the same name, your device joins it without a single warning. Even the “find my network” or “connected devices” panel can be hidden by the very device you are using.

## A practical example

An employee at a conference in a hotel opens the laptop to send a presentation. His phone joins a network called “Hotel-Guest” by itself, with a code the hotel staff wrote on the reception board. Everything looks normal: a terms page, the code, then internet access. He signs in to the work panel and types his password. The secure connection of the page protects it, but the open session stays visible to anyone on the same network, and nobody checked the quality of that device.

## Rules for data on a public network

Three simple rules cover most of the risk. First: work, banking and documents with personal data are done on a trusted network or through the secure work tunnel, not on hotel Wi-Fi. Second: never accept a network whose name is similar to one you know, even when the password looks right. Third: if you cannot avoid the public network, move the work to your phone and switch on your own hotspot, so your traffic never crosses the foreign network.', '- To explain why the hotel, café or university network is not your network.
- To tell apart what the network operator can see and what only secure connections protect.
- To apply three rules for the data you handle on an unknown network.'),
  ('36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'mk', 'Што се случува кога се приклучувате на јавна мрежа', '## Што навистина е јавна мрежа

Мрежата во хотел, кафе или на универзитет е еден заеднички рутер: сите уреди се вклучуваат во една мрежа со единствена цел да се распредели интернетот. Кога се приклучувате, вашиот уред добива внатрешна адреса и го испраќа сообраќајот преку хотелскиот рутер. Пред да стигнете до интернетот се појавува страница што бара податоци или услови за користење; тоа се вика captive портал. Тоа е нормално и легитимно, но тоа е и местото каде се учат лошите навики: луѓето се поврзуваат со име на мрежа без никогаш да прашат кој ја поставил.

## Што може да го види операторот на мрежата

Во мрежа без шифрирање, операторот и секој друг на истата мрежа можат да го видат сообраќајот што го напушта вашиот уред: кои страници ги отворате, колку долго останувате и што содржина минува без шифрирање. За тоа не е потребен вешт нападувач, само обична инфраструктура. Безбедната врска ги штити содржините на страниците, па работната лозинка што ја внесувате во https страница е заштитена. Но таа не штити сè: името на мрежата на која сте, вашиот работен распоред и секоја апликација што не шифрира сообраќај.

## Кога ризикот станува реален

Најголемиот ризик не е мрежата, туку работите што се поврзуваат без прашање. Телефонот ги памети мрежите по име и се поврзува сам, дури и во хотел. Лаптопот може да ги чува мрежата на принтерот и на канцеларијата запаметени. Кога некој создава мрежа со исто име, вашиот уред се поврзува со неа без ниту едно предупредување. Дури и панелот „пронајди ја мојата мрежа“ може да биде скриен од самиот уред што го користите.

## Практичен пример

Вработен на конференција во хотел го отвора лаптопот за да испрати презентација. Телефонот сам се поврзува со мрежата „Hotel-Guest“ со код што персоналот го запишал на таблицата за прием. Сè изгледа нормално: страница со услови, кодот, па потоа интернет. Тој се најавува на работниот панел и ја внесува лозинката. Безбедната врска на страницата ја штити, но отворената сесија останува видлива за секој на истата мрежа и никој не проверува со какв квалитет е тој уред.

## Правила за податоците на јавна мрежа

Три едноставни правила го покриваат поголемиот дел од ризикот. Прво: работата, банката и документите со лични податоци се прават на доверлива мрежа или преку сигурниот работен тунел, а не на хотелскиот Wi-Fi. Второ: никогаш не се прифаќа мрежа со име слично на некоја што ја знаете, дури и ако лозинката изгледа точно. Трето: ако не можете да ја избегнете јавната мрежа, пренесете ја работата на вашиот телефон и вклучете сопствен хотспот, па вашиот сообраќај никогаш не минува низ туѓата мрежа.', '- Да го објаснам зошто мрежата на хотелот, кафето или универзитетот не е вашата мрежа.
- Да разликувам што може да го види операторот на мрежата и што го штијат само сигурните врски.
- Да ги применам трите правила за податоците што ги користим на непозната мрежа.'),
  ('01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'sq', 'Rrjeti i rremë dhe VPN-ja', '## Si ndërtohet rrjeti i rremë

Rrjeti i rremë (në anglisht “evil twin”) është një rrjet Wi-Fi që imito një rrjet që ekziston vërtet: të njëjtin emër, ndonjëherë të njëjtin tip ekrani dhe të njëjtën shpejtësi. Ndërtimi nuk kërkon aftësi të veçanta: mjafton një router i vogël dhe një laptop. Sulmuesi e vendos pranë vërtetit dhe pret që pajisjet të lidhen me të. Kur telefoni juaj i njohur emrin e rrjetit, ai e lidhet automatikisht me atë që duket më i forti, pra me rrjetin e rremë. Nga ai moment, trafiku kalon nëpër pajisjen e sulmuesit, i cili mund ta shohë, ta ndryshojë ose ta bllokojë.

## Shenjat paralajmëruese

Shenja më e dukshme është paralajmërimi i certifikatës: faqja e bankës ose e postës elektronike thotë se lidhja nuk është e sigurt, sepse rrjeti i rremë nuk ka certifikatën e vërtetë. Shenja të tjera janë më pak të dukshme: emri që dallohet vetëm nga një shkronjë ose një pikë, mungesa e internetit në një rrjet që duhet të funksionojë, dhe faqe që kërkojnë informacion që asnjë portal i vërtetë nuk kërkon, si numrin e kartës bankare. Askush nuk duhet të jetë gjeni për t’i parë: rregulla e vetme e sigurt është të mos hysh në një rrjet që nuk e ke verifikuar.

## Çfarë është VPN-ja

VPN-ja krijon një tunel të kriptuar ndërmjet pajisjes suaj dhe një serveri që i besoni. Trafiku nuk kalon më i hapur nëpër rrjetin publik, por i paketuar dhe i fshehur brenda tunelit, kështu dikush në të njëjtin Wi-Fi nuk e sheh. VPN-ja nuk e bën pajisjen të pastër, nuk e mbron nga phishing-i dhe nuk e zgjidh problemin e një pajisjeje të infektuar.

## Kur ndihmon dhe kur nuk ndihmon

Ndihmon kur lidheni me një rrjet publik dhe duhet të punoni, kur organizata juaj kërkon dalje nga rrjeti i brendshëm, dhe kur nuk doni që hoteli të shohë cilat faqe hapni. Nuk ndihmon kundër faqeve të rreme, kundër fjalëkalimeve të vjedhura dhe kundër asaj që dikush ju bind të instaloni diçka. Kujdes edhe te VPN-të falas me reklama: shpesh ato mbledhin dhe shpërndajnë të dhënat e përdoruesve, prandaj përdorni vetëm një ofrues të njohur ose VPN-në e organizatës suaj.

## Shembull praktik

Një punonjëse takohet me një klient në një kafene. Telefoni i saj lidhet vetë me rrjetin “Cafe-Free”. Faqja e bankës shfaq një paralajmërim certifikate, por ajo ka nxitur nga një mesazh që thotë se rrjeti kërkon verifikim të ri. Nëse hyn, fut fjalëkalimin dhe kodin, të dhënat shkojnë te personi që e ka ngritur rrjetin. Nëse fillon nga telefoni, ndez hotspot-in e vet dhe lidhet me rrjetin e klientit vetëm për faqen që duhet, rreziku bie ndjeshëm.', '- Të përcaktoj se si ndërtohet një rrjet i rremë dhe çfarë e dallon nga rrjeti i vërtetë.
- Të shpjegoj çfarë bën VPN-ja dhe çfarë nuk bën.
- Të zgjedh rastet kur VPN-ja është e nevojshme dhe kur është vetëm mashtrim.'),
  ('01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'en', 'The evil twin and the VPN', '## How an evil twin is built

An evil twin is a Wi-Fi network that imitates a network that really exists: the same name, sometimes the same screen and the same speed. Building one requires no special skill: a small router and a laptop are enough. The attacker places it next to the genuine one and waits for devices to join. When your phone recognises the network name, it connects automatically to whichever looks stronger, which is the fake one. From that moment the traffic passes through the attacker’s device, which can watch it, change it or block it.

## The warning signs

The most visible sign is a certificate warning: the bank page or the webmail says the connection is not secure, because the fake network does not hold the genuine certificate of the site. Other signs are subtler: a name that differs by one letter or a single dot, no internet on a network that should work, and pages that ask for information no real portal would request, such as a bank card number. You do not need to be an expert to notice them: the only safe rule is not to trust a network you have not verified.

## What a VPN is

A VPN creates an encrypted tunnel between your device and a server you trust. Traffic no longer crosses the public network in the open, but it is packaged and hidden inside the tunnel, so someone on the same Wi-Fi cannot read it. A VPN does not clean your device, does not protect you from phishing and does not fix a compromised machine.

## When it helps and when it does not

It helps when you join a public network and have to work, when your organisation requires you to reach internal systems, and when you do not want the hotel to see which pages you open. It does not help against fake websites, stolen passwords, or against someone convincing you to install something. Be careful with free VPNs full of ads: they often collect and resell user data, so use a known provider or the VPN of your organisation.

## A practical example

An employee meets a client in a café. Her phone joins the network “Cafe-Free” on its own. The bank page shows a certificate warning, but she has been urged on by a message saying the network requires a new verification. If she signs in and types the password and the code, the data goes to whoever built the network. If she starts from her phone, switches on her own hotspot and uses the client’s network only for the one page she needs, the risk drops sharply.', '- To identify how an evil twin network is built and what sets it apart from the real one.
- To explain what a VPN does and what it does not do.
- To decide when a VPN is genuinely needed and when it is only a sales pitch.'),
  ('01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'mk', 'Лажниот близнак и VPN', '## Како се гради лажниот близнак

Лажниот близнак (англиски „evil twin“) е Wi-Fi мрежа што ја имитира мрежа која навистина постои: исто име, понекогаш ист тип на екран и иста брзина. Изградбата не бара посебни вешти: доволно се мал рутер и лаптоп. Нападувачот го поставува до вистинскиот и чека уредите да се приклучат. Кога вашиот телефон го препознава името на мрежата, тој автоматски се приклучува кон оној што изгледа посилна, односно на лажната. Од тој момент сообраќајот минува низ уредот на нападувачот, кој може да го гледа, да го менува или да го блокира.

## Предупредувачките знаци

Највидливиот знак е предупредувањето за сертификатот: страницата на банката или на електронската пошта вели дека врската не е безбедна, бидејќи лажната мрежа го нема вистинскиот сертификат. Другите знаци се посуптилни: име што се разликува само по една буква или точка, нема интернет на мрежа што треба да работи, и страници што бараат податоци што ниту еден вистински портал не ги бара, како бројот на банковска карта. Не треба да бидете експерт за да ги забележите: единственото безбедно правило е да не му верувате на мрежа што не сте ја провериле.

## Што е VPN

VPN создава шифриран тунел меѓу вашиот уред и сервер на кој му доверувате. Сообраќајот повеќе не минува отворено низ јавната мрежа, туку е спакован и скриен во тунелот, па некој на истата Wi-Fi мрежа не може да го прочита. VPN не го чисти уредот, не заштитува од фишинг и не го решава проблемот со заразен уред.

## Кога помага и кога не помага

Помага кога се приклучувате на јавна мрежа и треба да работите, кога вашата организација бара пристап до внатрешни системи, и кога не сакате хотелот да ги види страниците што ги отворате. Не помага против лажни веб-страници, против украдени лозинки и против некој кој убедува да инсталирате нешто. Внимавајте и со бесплатните VPN со реклами: тие често собираат и продаваат податоци на корисниците, па користe само познат провајдер или VPN-то на вашата организација.

## Практичен пример

Вработена има средба со клиент во кафе. Нејзиниот телефон сам се приклучува на мрежата „Cafe-Free“. Страницата на банката покажува предупредување за сертификатот, но таа е поттикната од порака што вели дека мрежата бара нова проверка. Ако се најави и ги внесе лозинката и кодот, податоците остануваат кај оној што ја поставил мрежата. Ако почне од својот телефон, ја вклучи сопствената мрежа и на клиентската мрежа ја отвори само страницата што ја треба, ризикот многу опаѓа.', '- Да го утврдам како се гради лажна мрежа и што ја одликува од вистинската.
- Да го објаснам што прави VPN и што не прави.
- Да одлучам кога VPN навистина е потребен и кога е само продажба.'),
  ('5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'sq', 'Routeri i shtëpisë, hotspot-i dhe puna në distancë', '## Routeri i shtëpisë

Routeri është porta e shtëpisë suaj drejt internetit dhe, njëkohësisht, i gjithë rrjetit familjar. Me një konfigurim të gabuar ai bëhet pikërisht ajo që duhet një sulmues: hapje për botën e jashtë. Tri veprime e bëjnë të sigurt. E para, ndryshoni fjalëkalimin e paracaktuar të administratorit, që zakonisht është gjithmonë i njëjtë për të gjitha modelet. E dyta, zgjidhni një fjalëkalim Wi-Fi të fortë dhe përdorni kriptimin më të ri që routeri mbështet. E treta, përditësoni firmware-në: versionet e vjetra kanë dobësi të njohura që prodhuesi i ka rregulluar, dhe routerët e vjetër janë jashtë mbështetjes së prodhuesit.

## Hotspot-i personal

Hotspot-i i telefonit është më i sigurt se Wi-Fi-ja e hotelit, sepse lidhja kalon drejtpërdrejt nga telefoni juaj dhe jo nëpër një rrjet të huaj. Por nuk është magjike: telefonit i duhet një fjalëkalim i fortë, duhet fikur kur nuk përdoret, dhe duhet ruajtur vetëm pajisjet që i besoni. Mos e ndani lidhjen me hotspote me miqtë ose me persona që nuk njihni, sepse çdo pajisje e lidhur shikon rrjetin dhe mund të shohë punën që bëni.

## Ndarja e punës nga jeta personale

Kur punon nga shtëpia, rrjeti juaj është pjesë e asaj që ju identifikon para organizatës. Ndajini: përdorni rrjetin e punës për pajisjet e punës dhe rrjetin e vizitorëve për telefonin personal, ose vendosni një router të veçantë për punën. Mos e lidhni rrjetin personal me rrjetin e punës me një kabllo ose me ndarje të lidhjeve, sepse kjo i lejon një pajisje të infektuar të arrijë deri te skedarët e kompanisë. Edhe mbi rrjetin tuaj personal, rregullat e organizatës për të dhënat mbeten në fuqi.

## Shembull praktik

Një punonjëse punon nga shtëpia me një router që i ka dhënë shërbimi teknik i kompanisë. Routeri ka fjalëkalimin e paracaktuar të administratorit, Wi-Fi në WPA2 dhe firmware të vitit të kaluar. Një fqinjë e viziton dhe i kërkohet të lidhet me internet. Për të ndihmuar, punonjësja jep fjalëkalimin e Wi-Fi-së dhe shtron një kabllo nga routeri te laptopi i fqinjës për të shkarkuar një skedar të madh. Të gjitha këto janë hapa që krijojnë një rrugë të hapur drejt rrjetit të punës.

## Përmbledhje

Routeri i shtëpisë mbrohet me fjalëkalim, kriptim dhe përditësime. Hotspot-i personal është alternativë e sigurt ndaj rrjetit publik, por vetëm me rregulla. Rrjeti i punës dhe ai personal mbeten të ndara, sepse një pajisje e huazuar nuk duhet të arrijë te asgjë që i takon kompanisë.', '- Të siguroj routerin e shtëpisë me fjalëkalim të fortë, kriptim të fortë dhe përditësime të rregullta.
- Të përdor hotspot-in personal si mjet të sigurt dhe me kufi.
- Të ndajë rrjetin e punës nga rrjeti personal për të mbrojtur të dhënat e kompanisë.'),
  ('5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'en', 'The home router, the hotspot and remote work', '## The home router

The router is the door of your home to the internet and, at the same time, to the whole family network. With the wrong settings it becomes exactly what an attacker wants: an opening to the outside world. Three actions make it safe. First, change the default administrator password, which is usually the same for every model. Second, choose a strong Wi-Fi password and use the newest encryption the router supports. Third, update the firmware: old versions have known weaknesses that the manufacturer has fixed, and older routers are no longer supported by the maker.

## The personal hotspot

A phone hotspot is safer than hotel Wi-Fi, because the connection goes directly from your phone instead of through a foreign network. But it is not magic: the phone needs a strong password, it should be switched off when it is not in use, and only devices you trust should be allowed to join. Do not share the hotspot with friends or with people you do not know, because every connected device can see the network and may see the work you are doing.

## Separating work from personal life

When you work from home, your network is part of what identifies you to the organisation. Keep them apart: use the work network for work devices and the guest network for your personal phone, or put a separate router in place for work. Do not bridge the personal network to the work network with a cable or with connection sharing, because that lets an infected device reach the company files. Even on your personal network, the organisation’s rules for data still apply.

## A practical example

An employee works from home with a router provided by the company’s technical service. The router still has the default administrator password, Wi-Fi on WPA2 and firmware from last year. A relative visits and asks to connect to the internet. To help, the employee gives out the Wi-Fi password and plugs a cable from the router to the relative’s laptop to download a large file. Every one of those steps opens a path towards the work network.

## Summary

The home router is protected with a password, encryption and updates. The personal hotspot is a safe alternative to a public network, but only with rules. The work network and the personal one stay separate, because a borrowed device must never reach anything that belongs to the company.', '- To secure the home router with a strong password, strong encryption and regular updates.
- To use a personal hotspot as a safe and limited tool.
- To separate the work network from the personal one in order to protect company data.'),
  ('5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'mk', 'Домашниот рутер, хотспотот и работата од далечина', '## Домашниот рутер

Рутерот е вратата на вашиот дом кон интернетот и, во исто време, кон целата семејна мрежа. Со погрешни поставки тој станува токму тоа што му треба на нападувачот: отвор на надвор. Три постапки го прават безбеден. Прво, сменете ја стандардната лозинка на администраторот, која обично е иста за сите модели. Второ, изберете силна Wi-Fi лозинка и користите го најновото шифрирање што го поддржува рутерот. Трето, ажурирајте го фирмверот: старите верзии имаат познати слабости што произведувачот ги поправил, а постарите рутери повеќе не се поддржани.

## Личниот хотспот

Хотспотот на телефонот е посигурен од хотелскиот Wi-Fi, бидејќи врската оди директно од вашиот телефон, а не преку туѓа мрежа. Но тоа не е магија: телефонот му треба силна лозинка, треба да се гаси кога не се користи, и само уредите на кои им верувате треба да имаат дозвола да се приклучат. Не го делите хотспотот со пријатели или со непознати, бидејќи секој поврзан уред ја гледа мрежата и може да ја види работата што ја правите.

## Одвојување на работата од личниот живот

Кога работите од дома, вашата мрежа е дел од тоа што ве идентификува пред организацијата. Одвојте ги: користете ја работната мрежа за работните уреди и мрежата за гости за личниот телефон, или поставете одделен рутер за работата. Не ја поврзувайте личната мрежа со работната со кабел или со делење на врската, бидејќи тако заразен уред може да стигне до компаниските податоци. Дури и на вашата лична мрежа, правилата на организацијата за податоците остануваат важечки.

## Практичен пример

Вработена работи од дома со рутер што го дала техничката служба на компанијата. Рутерот сè уште ја има стандардната лозинка на администраторот, Wi-Fi на WPA2 и фирмвер од минатата година. Роднина ја посетува и бара да се приклучи на интернет. За да помогне, вработената ја дава Wi-Fi лозинката и вклучува кабел од рутерот во лаптопот на роднината за да преземе голема датотека. Секој од тие чекори отвора пат кон работната мрежа.

## Во кратко

Домашниот рутер се заштитува со лозинка, шифрирање и ажурирања. Личниот хотспот е безбедна алтернатива на јавната мрежа, но само со правила. Работната и личната мрежа остануваат одвоени, бидејќи позајмен уред никогаш не смее да стигне до ништо што му припаѓа на компанијата.', '- Да го обезбедам домашниот рутер со силна лозинка, силно шифрирање и редовни ажурирања.
- Да го користам личниот хотспот како безбедно и ограничено средство.
- Да ги одвојам работната мрежа од личната за да ги заштитам податоците на компанијата.'),
  ('b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'sq', 'Çfarë është e dhëna sensitive dhe pse kërkon kujdes', '## Çfarë është e dhëna sensitive

E dhëna sensitive është çdo informacion që, nëse humbet ose ekspozohet, mund të shkaktojë dëm te personi ose te organizata. Kjo përfshin të dhëna personale (emër, adresë, numër personal, datëlindje), të dhëna financiare (numra kartash, llogari bankare), të dhëna shëndetësi, fjalëkalime pune dhe çdo kombinim tyre. Kur lidhen me një person të identifikueshëm, quhen të dhëna personale dhe kanë detyrime të veçanta: nuk ndryshohen, nuk fshihen dhe nuk përdoren për qëllime të tjera pa arsye legjitime e të dokumentuar.

## Ku qëndrojnë këto të dhëna

Në një organizatë të dhënat nuk qëndrojnë vetëm në një vend: i gjejnë te laptopët, telefonat, tabletët, posta elektronike, mesazhet, serverët e skedarëve, sistemet e arkivit dhe pajisjet e jashtme që lidhen me rrjetin. Edhe kopjitë numërojnë: një faqe e printuar, një backup i vjetër pa kriptim. E njëjta e dhëna është aq e rrezikshme sa herë ka kopje.

## Tre të drejtat themelore

Kush hyn në sistemet e organizatës merr tre detyrime: të qaset vetëm në atë që i duhet për punën, ta mbajë informacionin në gjendje të sigurt dhe ta mos shpërndajë jashtë organizatës pa autorizim. Nëse një punonjës merr një listë me të dhëna klientësh dhe e dërgon në emailin personal, ka shkaktuar incident sigurie edhe pa qëllim të keq.

## Shembull praktik

Një punonjës shitjeje ruajt skedarin me të dhëna klientësh në desktop, e kopjoi në një stilol blu me USB për një takim dhe e fshiu nga emaili, jo nga USB-ja. Dy muaj më vonë stilol blu dhe USB-ja i gëjten një punëtorit të lirë, që i la në sallë. Rezultati: të dhëna jashtë çdo kontrolli, pa asnjë shkak teknik.

## Si mbrohet informacioni

Mbrojtja nuk vjen nga një masë e vetme: klasifikimi i informacionit, kufizimi i qasjes, kriptimi, mbikëqyrja dhe backup-et e planifikuara punojnë së bashku. Ky leksion vendos bazën — çfarë do të thotë ''sensitive'' dhe pse rregullat ekzistojnë.', '- Të identifikoshë llojet e të dhënave sensitive dhe ku qëndrojnë brenda një organizate.
- Të shpjegoshë pse të dhënat personale dhe të sekretitive kërkojnë kontroll të veçantë.
- Të zbatoshë tri të drejtat themelore të qasjes ndaj të dhënave.'),
  ('b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'en', 'What Is Sensitive Data and Why It Needs Care', '## What Sensitive Data Means

Sensitive data is any information that, if lost or exposed, could harm a person or the organisation. It includes personal data (names, addresses, personal numbers, dates of birth), financial data (card numbers, bank accounts), health data, work passwords and any combination of these. When it relates to an identifiable person it is called personal data and carries special duties: it must not be changed, erased or reused for other purposes without a legitimate and documented reason.

## Where the Data Lives

Inside an organisation, data is not kept in one place: staff and students find it on laptops, phones, tablets, in email, in chat messages, on file servers, in document systems and on removable devices connected to the network. Copies count too: a printed sheet, an old unencrypted backup. A piece of data is only as risky as the number of copies that exist.

## Three Basic Rights

Everyone entering the organisation''s systems takes on three duties: access only what the job requires, keep information in a safe state, and do not pass data outside without authorisation. An employee who sends a spreadsheet of client records to personal email has created a security incident, even without bad intent.

## Practical Example

A sales employee saved a client data file on the desktop, copied it to a USB stick for a meeting and deleted it from email but not from the stick. Two months later the USB stick and the drive reached a freelance contractor, who left them on a desk. The result: data outside anyone''s control, with no technical cause.

## How Information Is Protected

Protection never comes from a single measure: classification, access control, encryption, monitoring and planned backups work together. This lesson sets the foundation — what ''sensitive'' means and why the rules exist.', '- Identify the types of sensitive data and where they live inside an organisation.
- Explain why personal and confidential data require special handling.
- Apply the three basic rights of access to data.'),
  ('b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'mk', 'Што е чувствителен податок и зошто бара грижа', '## Што е чувствителен податок

Чувствителен податок е секоја информација која, ако се изгуби или изложи, може да нанесе штета на лице или на организацијата. Тоа се лични податоци (име, адреса, личен број, датум на раѓање), финансиски податоци (броеви на карти, банковски сметки), здравствени податоци, работни лозинки и секоја нивна комбинација. Кога се однесуваат на препознатливо лице, се викаат лични податоци и носат специјални обврски: не смеат да се менуваат, бришат или употребуваат за други намени без легитимна и документирана причина.

## Каде се наоѓаат податоците

Во една организација податоците не се чуваат на едно место: вработените и студентите ги наоѓаат на лаптопи, телефони, таблети, во електронска пошта, во пораки, на сервери за датотеки, во системи за документи и на преносни уреди поврзани со мрежата. Важат и копиите: испечатен лист, стар нешифриран бекап. Еден податок е толку ризичен колку што има копии од него.

## Три основни права

Секој што внесува во системите на организацијата презема три обврски: пристап само кон тоа што му е потребно за работата, чување на информациите во безбедно состојба и неширење надвор без овластување. Вработен што праќа табела со податоци за клиенти на лична пошта создал е инцидент без оглед на намерата.

## Практичен пример

Продавач го зачуваше датотеката на работниот стол, ја копира на флеш меморија за една средба и ја избриша од поштата, но не и од флешката. По два месеци, флешката и дискот стигнаа кај надворешен извршител, кој ги остави на биро. Резултат: податоци надвор од секој контрол, без никаков технички признак.

## Како се заштитуваат информациите

Заштитата никогаш не доаѓа од една мерка: класификација, контрола на пристапот, шифрирање, надгледување и планирани бекапи работат заедно. Овој урок го поставува темелот — што значи ''чувствително'' и зошто правилата постојат.', '- Да ги идентификувате видовите на чувствителни податоци и каде се наоѓаат во една организација.
- Да објасните зошто личните и доверливи податоци бараат специјално постапување.
- Да ги примените трите основни права на пристап до податоците.'),
  ('70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'sq', 'Backup-et: rregulli 3-2-1 dhe planifikimi i rikuperimit', '## Çfarë është backup

Backup është një kopje e pavarur e të dhënave, e ruajtur dikur tjetër ku origjinali, që rikthehet kur origjinali humbet ose korrumptoshet. Fjalët kyçe: pavarur dhe e rikthyeshme. Backup-et mbrojnë nga dështimet njerëzore: fshirje aksidentale, pajisje që prishen, virus, ransomware, punonjës që merr me vete të vetmin kopje.

## Rregulli 3-2-1

Rregulli kërkon tri gjëra: tre kopje të të dhënave (origjinali plus dy backup-e), në dy media të ndryshme, dhe një kopije jashtë vendit të organizatës (offsite). Tri, sepse një aksident prek të gjitha pajisjet në të njëjtin vend; dy media, sepse defekti i diskut nuk ndalohet me të dytin; offsite, sepse backup-i pranë origjinalit nuk mbron asgjë.

## Backup kundër sinkronizimit

Sinkronizimi e bën të njëjtin skedar të duket në disa pajisje. Nëse skedari fshihet ose infektohet, sinkronizimi e shtrin gjithçka njësoj kudo. Prandaj sinkronizimi është i shkëlqyer për punë dhe katastrofë për backup: nuk mbron nga fshirja, e përsërit. Backup-i ruan versionet e vjetra, kështu që kthehesh në një pikë të pastër.

## Shembull praktik

Një punonjës ruajt të dhëna furnitorësh në dosje të sinkronizuar me cloud-in. Javën tjetër, malware kryqëzues enkriptoi skedarët dhe sinkronizimi e shtriu ndryshimin në çdo pajisje. Pa backup të veçantë në duar të dikujt tjetër, të dhënat ekzistojnë vetëm të enkriptuara. Me një backup të testuar nga një koleg tre muaj më parë, rimkërimi zgjidhet brenda orës.

## Planifikimi i rikuperimit

Backup pa plan rimkërimi është vetëm një grumbë skedarësh të paprovuar. Çdo backup ka nevojë për objektiv të kohës së rimkërimit (RTO), objektiv të pikës së rimkërimit (RPO) dhe një pronar të caktuar. Plani testohet rregullisht: testi zbulon heshtje të vjetra, certifika të skaduara e skedarë që nuk hapen.

## Kontrolli i backup-eve

Organizata kontrollon backup-et: a përfunduan, sa kohë më parë u krijuan dhe a janë të sigurta ndryshimet. Dështimet e heshtura janë problem i madh: ruajnë zgënjesin se gjithçka është në rregull derisa të nevojiten.', '- Të aplikoshë rregullin 3-2-1 për backup-et e organizatës.
- Të dalloshë backup-et nga sinkronizimi dhe të shpjegoshë rreziqet e sinkronizimit.
- Të shpjegoshë pse backup-et nuk janë të dobishme pa një plan rikuperimi të testuar.'),
  ('70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'en', 'Backups: The 3-2-1 Rule and Recovery Planning', '## What a Backup Is

A backup is an independent copy of data, stored elsewhere, that can be restored when the original is lost or corrupted. Key words: independent and restorable. Backups protect against human failure: accidental deletion, broken hardware, viruses, ransomware, and staff who leave with the only copy.

## The 3-2-1 Rule

The rule asks three things at once: three copies of the data (original plus two backups), on two different media, and one copy offsite. Three, because one incident affects every device in the same room; two media, because a failing disk is not prevented by ''the second one''; offsite, because a backup next to the original protects against nothing.

## Backup Versus Synchronisation

Synchronisation makes the same file appear on several devices. If the file is deleted or infected, synchronisation spreads that state everywhere. So it is excellent for working and terrible as a backup: it does not protect against deletion, it repeats it. A backup keeps older versions, so you can return to a clean point.

## Practical Example

An employee saved supplier data in a folder synchronised with the cloud. The next week, cross-platform malware encrypted the files and synchronisation spread the change to every device. Without a separate backup held by someone else, the data existed only encrypted. With a restore tested by a colleague three months earlier, recovery took about an hour.

## Recovery Planning

A backup without a recovery plan is a pile of untested files. Each backup needs a recovery time objective (RTO), a recovery point objective (RPO) and an owner. The plan must be tested regularly: a restore test reveals stale credentials, expired certificates and files that no longer open.

## Monitoring Backups

The organisation checks that backups ran, when they were created and whether the changes are trustworthy. Silent failures are a major problem: they keep the impression that everything is fine until a real restore is needed.', '- Apply the 3-2-1 rule to the organisation''s backups.
- Distinguish backups from synchronisation and explain the risks of synchronisation.
- Explain why backups are not useful without a tested recovery plan.'),
  ('70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'mk', 'Бекапи: правилото 3-2-1 и планирањето на враќање', '## Што е бекап

Бекап е независна копија на податоците, чувана на друго место од оригиналот, која може да се врати кога оригиналот ќе се изгуби или корумпира. Клучните зборови се независност и можност за враќање. Бекапите се заштитуваат од човешка грешка: случајно бришење, расипан хардвер, вируси, ранзмуер и вработени што си заминуваат со единствената копија.

## Правилото 3-2-1

Правилото бара три работи одеднаш: три копии од податоците (оригиналот плус два бекапа), на два различни медија, и една копија надвор од просториите на организацијата. Три, затоа што еден инцидент ги зафаќа сите уреди во истата просторија; два медија, затоа што дефектот на дискот не се спречува со вториот; надвор, затоа што бекапот до оригиналот не штити од ништо.

## Бекап наспроти синхронизација

Синхронизацијата прави истата датотека да се појавува на повеќе уреди. Ако датотеката се избрише или се зарази, синхронизацијата го шири тоа состојба насекаде. Затоа таа е одлична за работа, а катастрофална како бекап: не штити од бришење, го повторува. Бекапот ги чува старите верзии, па можете да се вратите на чиста точка.

## Практичен пример

Еден вработен зачува податоци за добавувачи во папка синхронизирана со облакот. Следната недела малвер ги шифрира датотеките, а синхронизацијата ја шири промената до секој уред. Без одделен бекап кај некој друг, податоците постојат само шифрирани. Со тестирано враќање извршено од колега пред три месеци, опоравувањето трае околу еден час.

## Планирање на враќање

Бекап без план за враќање е купчина непроверени датотеки. Секој бекап треба да има цел за време на враќање (RTO), цел за точка на враќање (RPO) и назначен сопственик. Планот се тестира редовно: тестот открива застарени ингредиенти, истечени сертификати и датотеки што повеќе не се отвораат.

## Надгледување на бекапите

Организацијата проверува дали бекапите се извршиле, пред колку време се создадени и дали промените се довербени. Тихте неуспеси се голем проблем: го одржуваат лажниот впечаток дека сè е во ред сè додека не се појави вистинска потреба за враќање.', '- Да го примените правилото 3-2-1 за бекапите на организацијата.
- Да ги разликувате бекапите од синхронизацијата и да ги објасните ризиците на синхронизацијата.
- Да објасните зошто бекапите не се корисни без тестиран план за враќање.'),
  ('fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'sq', 'Pajisjet e jashtme, fshirja e sigurt dhe kriptimi i skedarëve', '## Rreziqet e pajisjeve të jashtme

Pajisjet e jashtme — stilol blu USB, kartela kujtese, hard disk i jashtëm, telefon si disk — janë portë e favorshme për të dhëna jashtë kontrollit të rrjetit. Rreziqet kryesore: humbja fizike e pajisjes, përdorimi në një kompjuter të huaj të infektuar, ruajtja pa kriptim dhe futja e pajisjes së infektuar në rrjet, ku malware përhapet në çdo pajisje.

## Masat e kontrollit

Organizata cakton rregulla të qarta: cilat pajisje lejohen, si regjistrohen dhe kush përgjegjet, si kufizohet transferimi i skedarëve dhe çfarë ndodh me pajisjet e paregjistruara. Pajisjet kriptohen, kanë antivir të freskët dhe fshihen ose kthehen kur dalin nga organizata. Vendime të rëndësishme: ndalimi i pajisjeve personale të paregjistruara, lejimi vetëm i pajisjeve të siguruara nga organizata dhe ndalimi i telefonisë personale në punë.

## Shembull praktik

Një student merr një hard disk të jashtëm me materiale trajnimi dhe e fut në rrjetin e bibliotekës pa menduar. Më pas, diskun e merr një punonjës tjetër dhe e fut në një kompjuter me antivir të vjetruar, ku një skript i fshehur ndërhyn me lejen e përdoruesit.

## Fshirja e sigurt

Fshirja e zakonshme nuk e eliminon të dhënën, vetëm e heq nga tabela; bitit mbeten në disk. Kur ndërron pajisje ose jepet me qira, përdorni fshirje të sigurt: te pajisjet moderne kriptimi i diskut e bën të dhënën të pakuptueshme pa çelësin, ndërsa pasmetrat e mbi-shkrimit nuk janë gjithnjë të besueshme. Fshirja bëhet gjithmonë para se pajisja të dalë nga kontrolli juaj.

## Kriptimi i skedarëve

Kriptimi i skedarëve të rëndësishëm e bën të dhënën të padallë pa çelësin, kudo që të jetë pajisja: në disk të huaj, në email, në foto të printuar. Nëse kriptoni me fjalëkalim të fortë dhe çelësin e mbani jashtë pajisjes, mbrojtja vazhdon edhe pas humbjes së saj. Për të dhëna shumë të rëndësishme, kriptimi duhet i detyrueshëm, me qëndrueshme politika.', '- Të vlerësoni rreziqet e përdorimit të pajisjeve të jashtme USB në rrjetin e organizatës.
- Të zbatoni një metodë fshirjeje të sigurt për të dhënat që nuk duhet të mbeten.
- Të shpjegoni pse kriptimi i skedarëve mbron edhe kur pajisja del nga kontrolli i organizatës.'),
  ('fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'en', 'External Devices, Secure Deletion and File Encryption', '## The Risks of External Devices

External devices — USB sticks, memory cards, external hard drives, phones used as storage — are an easy path for data to leave the organisation''s control. The main risks: losing the device, using it on an infected foreign computer, keeping data without encryption, and plugging an infected device into the network, where malware spreads to every other machine.

## Control Measures

The organisation sets clear rules: which devices are allowed, how they are registered and who is responsible, how file transfer is limited, and what happens with unregistered devices. Devices should be encrypted, keep anti-malware updated, and be wiped or returned when they leave. Important decisions include banning unregistered personal devices, allowing only organisation-issued devices, and banning personal phones on work computers.

## Practical Example

A student took an external drive with training material and plugged it into the library network without thinking. The drive was later picked up by another employee and used on a computer with out-of-date anti-malware, where a hidden script misused the user''s permissions.

## Secure Deletion

Ordinary deletion does not remove data; it only removes the directory entry, and the bits stay on disk. When replacing a device or handing it over, use secure erasure: on modern devices disk encryption is the only reliable method, and overwrite passes are not reliable everywhere. Secure deletion always happens before the device leaves your control.

## File Encryption

Encrypting important files makes data unintelligible without the key, wherever the device is: on a foreign disk, in an email, on a printed photograph. If you encrypt with a strong passphrase and keep the key away from the device, protection continues after the device is lost. For the most important data, encryption should be mandatory, with firm policies.

## Practical Summary

Three rules: registered and encrypted devices, secure deletion before handover, and mandatory encryption for important files.', '- Assess the risks of using external USB devices on the organisation''s network.
- Apply a secure deletion method to data that must not remain.
- Explain why file encryption still protects data when a device leaves the organisation''s control.'),
  ('fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'mk', 'Надворешни уреди, безбедно бришење и шифрирање на датотеките', '## Ризиците од надворешни уреди

Надворешните уреди — флеш меморија, мемориски картички, надворешни хард дискови, телефони користени како складиште — се лесен пат за податоците да излезат од контролата на организацијата. Главните ризици се: загуба на уредот, користење на заразен стран компјутер, чување на податоци без шифрирање и вклучување на заразен уред во мрежата, каде малверот се шири на сите машини.

## Мерки за контрола

Организацијата поставува јасни правила: кои уреди се дозволени, како се регистрираат и кој е одговорен, како се ограничува преносот на датотеки и што се случува со нерегистрираните уреди. Уредите треба да бидат шифрирани, да имаат ажуриран антималвер и да се избришат или вратат кога напуштаат организацијата. Важни одлуки се забраната на лични уреди што не се регистрирани, дозволата само на уреди издадени од организацијата и забраната за лични телефони на работните компјутери.

## Практичен пример

Студент зема надворешен диск со материјали за обуката и без да размислува го вклучува во мрежата на библиотеката. Подоцна дискот го зема друг вработен и го користи на компјутер со застарен антималвер, каде скрипта скриена во папка злоупотребува ги правата на корисникот.

## Безбедно бришење

Обичното бришење не ја отстранува податокот, го отстранува само ставката од директориумот, а битовите остануваат на дискот. При замена или предавање на уред користите безбедно бришење: на модерните уреди единствено сигурниот метод е шифрирањето на дискот, а паметките со презапишување не се сигурни секогаш. Безбедното бришење секогаш мора да се случи пред уредот да ја напушти вашата контрола.

## Шифрирање на датотеките

Шифрирањето на важните датотеки ги прави податоците неразбираеми без клучот, каде и да е уредот: на туѓ диск, во порака, на испечатена фотографија. Ако шифрирате со јака лозинка и клучот го чувате подалеку од уредот, заштитата продолжува и по изгубениот уред. За најважните податоци шифрирањето треба да биде задолжително, со цврсти политики.

## Краток преглед

Три правила: регистрирани и шифрирани уреди, безбедно бришење пред предавање и задолжително шифрирање на важните датотеки.', '- Да ги оцените ризиците од користење надворешни USB уреди во мрежата на организацијата.
- Да примените безбеден метод на бришење на податоците што не смеат да останат.
- Да објасните зошто шифрирањето на датотеките штити дури и кога уредот ја напушта организацијата.'),
  ('5d044396-9941-5139-8263-8c575adadb02'::uuid, 'sq', 'Hyrja fizike në pajisje dhe pajisjet e humbura', '## Pse hyrja fizike ka rëndësi

Siguria e rrjetit nuk e ndërton punë pa kontrollin e pajisjeve që ruajnë të dhënat. Nëse dikush merr fizikisht një laptop, mund ta ndërrojë diskun, të kopjojë të dhënat dhe të fshikë heshtjen me një phishing të rremë që i ngjan mesazhit “e gjetëm pajisjen tënde”. Mesazhi kërkon të logohesh në një faqe që ndodhet realisht, ndërsa formulari i fjalëkalimit dhe sesioni i tyre vijnë te sulmuesi. Kjo quhet phishing i akreditimit dhe është shumë më i rrezikshëm se sa duket.

## Shembull praktik

Një punonjës la qon laptop-in në autobus. Dyshe menjëherë në rrjetin e ndërmarrjes, por nuk e nderron se si një incident kritik. Në vend të kërkimit të laptop-it, bëjnë tri gjëra të menjëhershme: një mesazh te ekipi IT ku thonë se pajisja u zhduke; ndërprerje e sesionit të autentikimit nga telefoni që ishte i lidhur; dhe revizion i log-ve për të parë cilët akte u hapën pas orarit. Vetëm pas kësaj hapet një sesion të ri nga telefoni për të ndërprerë sesionet aktive.

## Çfarë bëhet menjëherë

Hapi i parë është identifikimi i pajisjes dhe çaktivizimi i saj nga distanca, jo kërkimi fizik i saj. Pastaj ndërpriten sesionet, ndërrohet fjalëkalimi, dhe bëhet një kontroll i hollë për të parë nëse u morën të dhëna. Nëse pajisja ishte e enkriptuar me disk të plotë, ndërprerja e sesioneve mbetet masa më e rëndësishme, sepse fjalëkalimi i ri i pamundëson hapjen e sesioneve të vjetra.

## Mesazhi mashtrues

Çdo mesazh që kërkon të identifikohesh për të “gjetur” një pajisje duhet trajtuar si phishing. Kërko hapjen manuale e faqes nga faqja kryesore e organizatës, verifiko domain-in, dhe mos përdor asnjë lidhje që vjen në mesazh.', '- Të shpjegojë pse një pajisje e humbur është një rrezik i tillë pavetëm i të dhënave.
- Të identifikojë hapat e menjëhershëm pas humbjes së laptop-it ose telefonit.
- Të dallojë phishing-in që imitoon mesazhin “e gjetëm pajisjen tënde”.'),
  ('5d044396-9941-5139-8263-8c575adadb02'::uuid, 'en', 'Physical access to devices and lost devices', '## Why physical access matters

Network security is worthless without control over the devices that store the data. If someone physically takes a laptop, they can swap the disk, copy the data, and cover their tracks with a fake phishing message that looks like “I found your device”. The message asks you to sign in to a page that really exists, while the password form and your session go to the attacker. This is credential phishing, and it is far more dangerous than it looks.

## Practical example

An employee leaves the laptop on a bus. It is reported on the corporate network the next day, but not treated as a critical incident. Instead of hunting for the laptop, three things are done immediately: a message to the IT team stating that the device is missing; the sign-in session is terminated from the phone that was linked; and a brief log review to see which assets were opened after working hours. Only after that a new session is opened from the phone to cut off active sessions.

## What to do immediately

The first step is identifying the device and disabling it remotely, not physically searching for it. Then sessions are terminated, the password is changed, and a short check is done to see whether data was taken. If the device was encrypted with full-disk encryption, terminating sessions remains the most important measure, because the new password makes the old sessions impossible to open.

## The fake message

Any message asking you to sign in to “recover” a device must be treated as phishing. Open the site manually from the organisation homepage, verify the domain, and never use a link that arrived in a message.', '- Explain why a lost device is a severe data security risk.
- Identify the immediate steps after a laptop or phone is lost.
- Recognize phishing messages that imitate an “I found your device” notice.'),
  ('5d044396-9941-5139-8263-8c575adadb02'::uuid, 'mk', 'Физички пристап до уреди и изгубени уреди', '## Зошто е важен физичкиот пристап

Безбедноста на мрежата е безвредна без контрола над уредите што ги чуваат податоците. Ако некој физички го зема лаптопот, може да ја замени дискот, да ги копира податоците и да ги прикрие со фалшива phishing порака која изгледа како „Пронајдов вашиот уред“. Пораката бара да се најавите на страница што навистина постои, додека формуларот за лозинка и вашата сесија одат кај нападувачот. Ова се вика credential phishing и е далеку опаснично отколку што изгледа.

## Практичен пример

Еден вработен го остава лаптопот во автобус. Тој следниот ден се пријавува на корпоративната мрежа, но не се третира како критичен инцидент. Наместо барањето на лаптопот, веднаш се прават три работи: порака до ИТ тимот дека уредот исчезнал; сесијата за најава се прекинува од телефонот што бил поврзан; и се прави краток преглед на логовите за да се види кои ресурси се отворени по работното време. Дури потоа се отвора нова сесија од телефонот за да се прекинат активните сесии.

## Што да се прави веднаш

Првиот чекор е да се идентификува уредот и да се оневозможи distancno, а не физичкото барање на уредот. Потоа се прекинуваат сесиите, се менува лозинката и се прави кратка проверка дали податоците се земени. Ако уредот бил со целосно шифрирање на дискот, прекинувањето на сесиите останува најважната мерка, бидејќи новата лозинка ја прави невозможна отворањето на старите сесии.

## Лажната порака

Секоја порака што бара да се најавите за да „ја најдете“ уредот треба да се третира како phishing. Отворете ја страницата рачно од почетната страница на организацијата, проверете го доменот и никогаш не користите линк кој дошол во пораката.', '- Да објасни зошто изгубениот уред е сериозна безбедносна закана за податоците.
- Да ги идентификува непосредните чекори по изгубено лаптоп или телефон.
- Да го препознае phishing пораката што го имитира пораката „Пронајдов вашиот уред“.'),
  ('80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'sq', 'Kërcënimet nga brenda: punonjësit dhe kolonistë', '## Dy lloje kërcënimesh nga brenda

Kërcënimet nga brenda ndahen në të rastësishme dhe të qëllimshme. Të rastësishmet janë shumë më të shpeshta: një punonjës dërgon skedarë me të dhëna personale te familja, një student kopjon materialin e kursit për të ndihmuar shokun, dikush instalon një program pa dijeni. Të qëllimshmet janë më të rralla por shumë më të rrezikshme: kalonim i qëllimshëm i fjalëkalimeve te konkurrenti, dëmtim i log-ve për të fshehur aktivitetin, ose marrje e kopjeve të listave të klientëve para largimit nga puna.

## Shembull praktik

Një punonjës në sektorin e burimeve njerëzore shkarkon një spreadsheet me të dhëna kandidatësh dhe e sinkronizon atë automatikisht me llogarinë e tij personale. Askush nuk e shikon, sepse nuk ka asnjë alarm për ngarkime të mëdha jashtë sistemit. Vetëm kur IT kontrollon rrjedhën e të dhënave pas një ankete të brendshme zbulohet se skedari përmbante edhe numra personalë telefoni dhe adresa kërcënimi.

## Shenjat paralajmëruese

Shenjat nuk janë prova, por janë arsye për të kërkuar kuptim. Disa dosje shkarkohen jashtë orarit normal; një punonjës shkarkon sasie të çmendur të dokumenteve; ai qaset në dosje që nuk i përputhen detyrës së tij; ose ndryshon papritmas fjalëkalimin e tij. Askush nuk duhet t''i gjykojë vetë, por duhet t''i raportojë me fakte dhe pa akuzë.

## Kontrollet e përshtatshme

Rezultat i mirë nuk ështet mbikëqirja e tepërt e çdokut, por kontrolli i qëllimit. Lejohet qasje sipas rolit, me shënime auditimi të qëndrueshme, udhëzime të qarta për të dhënat që mund të shkarkohen, dhe një kanal i sigurt për raportim. Kur një punonjës ka nevojë të punojë me materiale sensitive jashtë zyrës, zgjidhja është që ai të ketë mjet të sigurt, jo që të ndalohet.', '- Të shpjegojë ndryshimin mes kërcënimit të rastësishëm dhe atij të qëllimshëm nga brenda.
- Të identifikojë shenjat paralajmëruese që një punonjës po kontakton të dhëna jashtë organizatës.
- Të përshkruajë kontrollet e duhura që zvogëlojnë rrezikun pa ciklim të besimit.'),
  ('80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'en', 'Insider threats: employees and infiltrators', '## Two kinds of insider threats

Insider threats divide into accidental and intentional. Accidental ones are far more common: an employee sends files containing personal data to family, a student copies course material to help a friend, someone installs a program without knowing. Intentional ones are rarer but much more dangerous: deliberate handover of credentials to a competitor, damaging logs to hide activity, or taking copies of customer lists before leaving the job.

## Practical example

An employee in human resources downloads a spreadsheet with candidate data and syncs it automatically to a personal account. Nobody notices, because there is no alert for large uploads leaving the system. Only when IT checks the data flow after an internal audit is it discovered that the file also contained personal phone numbers and home addresses.

## Warning signs

Signs are not proof, but they are reasons to seek understanding. Some records are downloaded outside normal hours; an employee downloads an unusual volume of documents; they access files that do not match their duties; or they change their password unexpectedly. Nobody should judge alone, but everyone should report with facts and without accusations.

## Proportionate controls

The goal is not to over-monitor everything, but to control purpose. Access follows the role, audit logs are kept reliably, there are clear rules on what may be downloaded, and there is a safe channel for reporting. When an employee genuinely needs to work with sensitive material outside the office, the solution is to give them a safe means, not to forbid the work.', '- Explain the difference between accidental and intentional insider threats.
- Identify warning signs that an employee is moving data outside the organisation.
- Describe proportionate controls that reduce risk without eroding trust.'),
  ('80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'mk', 'Закани одвнатре: вработени и инфилтрирани', '## Два вида внатрешни закани

Внатрешните закани се делат на случајни и намерни. Случајните се многу почести: вработен испраќа датотеки со лични податоци на семејството, студент копира материјал од курсот за да му помогне на друг, некој инсталира програма без да знае. Намерните се поретки, но многу поопасни: намерно предавање на лозинки на конкурент, оштетување на логови за да се прикрие активноста, или земање копии од листите на клиенти пред заминување од работата.

## Практичен пример

Вработен во секторот за човечки ресурси презема табела со податоци на кандидати и автоматски ја синхронизира со својата лична сметка. Никој не забележува, бидејќи нема аларм за големи подигнувања надвор од системот. Тек кога ИТ ја проверува сообраќајот на податоци по внатрешна ревизија се открива дека датотеката содржела и лични телефонски броеви и адреси на живеалишта.

## Знаци за предупредување

Знаците не се доказ, но се причина да се побара разбирање. Некои записи се преземаат надвор од вообичаените часови; вработен резема необично голем број документи; има пристап до датотеки што не одговараат на неговите задачи; или ненадежно го менува својата лозинка. Никој не треба самостојно да суди, но секој треба да пријавува со факти и без обвинувања.

## Соодветни контроли

Целта не е преголемиот надзор над сè, туку контрола на намерата. Пристапот следува улогата, записите за ревизија се чуваат сигурно, постојат јасни правила за тоа што може да се презема, и постои безбеден канал за пријавување. Кога вработен навистина треба да работи со чувствителни материјали надвор од канцеларијата, решението е да му се обезбеди безбеден начин, а да му се забрани работата.', '- Да објасни разликата меѓу случајна и намерна внатрешна закана.
- Да ги идентификува знаците дека вработенот пренесува податоци надвор од организацијата.
- Да опише соодветни контроли што го намалуваат ризикот без да го поткопуваат довербањето.'),
  ('4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'sq', 'Siguria fizike, ransomware-i dhe plani i reagimit', '## Siguria fizike fillon në kabllo

Kablo të lira të rrjetit janë rrugë më e lehtë për sulm se çdo kuti e sigurt. Kablloja që del jashtë kancelarisë duhet të kalë në kanal ose të fiket pas përdorimit. Sokët duhet të mbahen në vend të dukshëm, ndërsa ekrani të bllokohet kur nuk punohet, veçanërisht në hapësirë publike. Zyra ka dy problema praktikë: flokët mbetën në sallë pas largimit të punonjësit, dhe letra me fjalëkalime apo numra kartele mbetën në kuti. Një kabllo e fshehur në sallën e serverave është i njëjti rrezik me një portë të hapur.

## Shembull praktik

Një punonjëse la të dhëna konfidenciale në një konferencë jashtë zyrës. Ajo fokohet te projekti dhe lë laptop-in hapur, me ekranin të dukshëm nga pasuesit. Në fund të takimit, ajo merr një foto të ekranit për shënime, por harron të fshijë fjalëkalimin e ruajtur në shiritin e shfletuesit. Fotografia përfundon te grupi i projektit, i cili përfshin edhe një person nga një kompani tjetër.

## Ransomware-i dhe backup-et

Ransomware-i është malware që kodifikon skedarët dhe kërkon shpërblim. Mbrojtja kryesore nuk është vetëm antivirusi, por backup-et që sulmi nuk mund t''i shkatërrojë. Rregulli i artë është trikopje: një kopje në vend fizikisht të ndryshëm, një offline ose e izoluar, dhe një e testuar rregullisht. Një backup i vetëm i fshehur brenda të njëjtit disk ose rreti nuk mbrojt, sepse malware-i e arrin. Backup-i që nuk është provuar nuk është backup.

## Hapat e parë pas incidentit

Hapi i parë është të ndalesh dhe të stabilizohet, jo të fshihet dëshmi. Shkruaj mesazhin e parë me faktet: çfarë ndodhi, kur, cilat pajisje janë përfshirë. Pastaj ndërpritet sistemi nga rrëti për të ndaluar përhapjen, ruhen provat, dhe njoftohen IT-ja dhe përgjegjësit. Nuk fshihet asnjë skedar dhe nuk ndërrohet pajisje para se ekipi të japë udhëzime. Më pas vijnë rivendosimi i pastër nga imazhi i njohur, rikthimi i backup-eve dhe ndërrimi i kredencialeve.', '- Të zbatohen masa bazë të sigurisë fizike për kabllot, zyrën dhe ekranin.
- Të shpjegojë si mbrohen backup-et nga ransomware-i dhe si provohen.
- Të renditë hapat e parë pas një incidenti dhe të identifikojë rolin e secilit.'),
  ('4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'en', 'Physical security, ransomware and the response plan', '## Physical security starts with the cable

Loose network cables are an easier route for an attacker than any locked cabinet. A cable running outside the office should pass through a channel or be stowed after use. Sockets must stay visible, and the screen must be locked when work pauses, especially in public areas. Two practical office problems are keys left after an employee leaves, and letters with passwords or card numbers left in a drawer. A cable hidden in a server room is as risky as an open door.

## Practical example

An employee takes confidential data to an event outside the office. She focuses on the project and leaves the laptop open, its screen visible from behind. At the end of the meeting she takes a photo of the screen for notes, but forgets to delete the saved password in the browser toolbar. The photo ends up in the project group, which also includes a person from another company.

## Ransomware and backups

Ransomware is malware that encrypts files and demands payment. The main defence is not antivirus alone, but backups the attack cannot destroy. The golden rule is three copies: one in a physically different place, one offline or isolated, and one tested regularly. A single backup hidden on the same disk or network protects nothing, because the malware reaches it. A backup that has not been tested is not a backup.

## First steps after an incident

The first step is to stop and stabilise, not to hide evidence. Write the first message with facts: what happened, when, which devices are involved. Then disconnect the system from the network to stop the spread, preserve the evidence, and notify IT and those responsible. Do not delete any file and do not replace any device before the team gives instructions. Only then come a clean reinstallation from a known-good image, restoring backups and rotating credentials.', '- Apply basic physical security measures for cables, the office and the screen.
- Explain how backups are protected from ransomware and how they are tested.
- Sequence the first steps after an incident and identify each role.'),
  ('4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'mk', 'Физичка безбедност, ransomware и план за реагирање', '## Физичката безбедност започнува со кабелот

Слободните мрежни кабли се подобен пат за нападувачот од кој било заклучен метален шкаф. Кабелот што излегува надвор од канцеларијата треба да помине низ канал или да се прибере по употреба. Сокетите мора да остана на видно место, а екранот да се заклучува кога работата запира, особено на јавни места. Два практични проблема во канцеларијата се клучевите оставени во просторијата откако вработениот си заминал, и писмата со лозинки или броеви на картички оставени во фиока. Кабел скриен во серверска соба е исто толку опасен како отворена врата.

## Практичен пример

Вработената зема доверливи податоци на настан надвор од канцеларијата. Та е фокусирана на проектот и го остава лаптопот отворен, а екранот видлив одзади. На крајот на состанокот прави фотографија од екранот за своите белешки, но заборава да ја избрише зачуваната лозинка во лентата на прелистувачот. Фотографијата завршува во групата на проектот, во која влегува и лице од друга компанија.

## Ransomware и backup-и

Ransomware е злонамерен софтвер што ги шифрира датотеките и бара откуп. Главната одбрана не е само антивирусното, туку backup-ите што нападот не може да ги уништи. Златното правило е три копии: една чувана на физички различно место, една офлајн или изолирана, и една редовно тестирана. Еден backup скриен на истиот диск или во истата мрежа не заштитува, бидејќи истиот малвер го достигнува. Backup што не е тестиран не е backup.

## Први чекори по инцидентот

Првиот чекор е да се застане и стабилизира, а не да се сокрие доказот. Напишете ја првата порака со фактите: што се случи, кога, кои уреди се вклучени. Потоа системот се откачува од мрежата за да се запри ширењето, се зачувуваат доказите и се известуваат ИТ и одговорните лица. Не бришете ниту една датотека и не менувајте уред пред тимот да даде упатства. Потоа следуваат чистата инсталација од познат исправен слика, враќањето на backup-ите и промената на податоците за најава.', '- Да се применат основните мерки за физичка безбедност за каблите, канцеларијата и екранот.
- Да се објасни како backup-ите се заштитуваат од ransomware и како се тестираат.
- Да се подредат првите чекори по инцидент и да се утврди улогата на секој.')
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
  ('b820c0c6-440c-55de-a6b9-bfb1dd475909'::uuid, '4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'single', 1, 10),
  ('897ef283-9cd7-569c-8af7-758bd978f970'::uuid, '4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'multi', 2, 10),
  ('6901b5e2-51e5-5128-98a3-738fcdbc4b31'::uuid, '4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'scenario', 3, 10),
  ('a83aebc8-073c-53ba-9106-8e7df1d954a1'::uuid, '4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'true_false', 4, 10),
  ('70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, '4306bed1-3b18-5e83-9fd4-7d665e68f6c6'::uuid, 'multi', 5, 10),
  ('f0aef2c2-c028-52a5-bcac-2a88b0c4c826'::uuid, 'c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'single', 1, 10),
  ('88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, 'c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'multi', 2, 10),
  ('75659a2c-6b26-56a4-bd2d-5de9d2f818c6'::uuid, 'c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'scenario', 3, 10),
  ('b6a67735-119a-50de-834b-fb13cbcb1833'::uuid, 'c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'true_false', 4, 10),
  ('1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, 'c4d4d44f-cd32-5084-b584-b5f6e13e8e5c'::uuid, 'multi', 5, 10),
  ('8c335e42-4ec9-59ed-b2bb-f43a54d02167'::uuid, '761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'single', 1, 10),
  ('4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, '761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'multi', 2, 10),
  ('5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, '761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'scenario', 3, 10),
  ('3586101b-88af-53f7-9da3-859110627c84'::uuid, '761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'true_false', 4, 10),
  ('9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, '761d657e-a7bd-5400-aef2-3ea8d71ac839'::uuid, 'multi', 5, 10),
  ('09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, '36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'single', 1, 10),
  ('82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, '36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'multi', 2, 10),
  ('f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, '36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'scenario', 3, 10),
  ('19407099-84cc-5425-8a1e-39cb28c86514'::uuid, '36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'true_false', 4, 10),
  ('f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, '36434493-db64-5099-9040-64f6bbe3626c'::uuid, 'single', 5, 10),
  ('2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, '01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'single', 1, 10),
  ('32c41161-3e38-5f77-848d-426a5c316a46'::uuid, '01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'multi', 2, 10),
  ('5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, '01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'scenario', 3, 10),
  ('8f86d212-745a-57f6-969f-907f4c4d27a9'::uuid, '01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'true_false', 4, 10),
  ('514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, '01ac74a3-9728-540b-a194-f373983864f4'::uuid, 'multi', 5, 10),
  ('6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, '5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'single', 1, 10),
  ('dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, '5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'multi', 2, 10),
  ('77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, '5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'scenario', 3, 10),
  ('3199bffe-7e46-5e79-a7dd-bd82b2555a38'::uuid, '5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'true_false', 4, 10),
  ('2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, '5959b904-772d-59c9-82eb-c0529733fed9'::uuid, 'single', 5, 10),
  ('c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, 'b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'single', 1, 10),
  ('bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, 'b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'multi', 2, 15),
  ('dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, 'b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'scenario', 3, 15),
  ('e802ca79-5b33-5af5-9008-d9fc6982df93'::uuid, 'b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'true_false', 4, 10),
  ('55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, 'b33aea20-687b-54c2-8e44-262e9f9559b4'::uuid, 'single', 5, 10),
  ('149c3824-3105-5901-ab0a-154725ce6362'::uuid, '70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'single', 1, 10),
  ('62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, '70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'multi', 2, 15),
  ('246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, '70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'scenario', 3, 15),
  ('181535a4-63e9-54fb-afaf-c038ef1094c2'::uuid, '70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'true_false', 4, 10),
  ('db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, '70ae609f-a497-557a-8a55-07b07d861a03'::uuid, 'single', 5, 10),
  ('8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, 'fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'single', 1, 10),
  ('13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, 'fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'multi', 2, 15),
  ('ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, 'fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'scenario', 3, 15),
  ('c45c0b74-54a9-5617-a236-3d12a7fdcfe5'::uuid, 'fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'true_false', 4, 10),
  ('822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, 'fa56b876-5769-5d32-8d02-078ab0a9f09d'::uuid, 'single', 5, 10),
  ('4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, '5d044396-9941-5139-8263-8c575adadb02'::uuid, 'single', 1, 10),
  ('b644b77f-c637-50dc-9372-c252038af0a7'::uuid, '5d044396-9941-5139-8263-8c575adadb02'::uuid, 'multi', 2, 15),
  ('f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, '5d044396-9941-5139-8263-8c575adadb02'::uuid, 'scenario', 3, 15),
  ('43c1c307-3022-5fb0-a7bc-7f8357c4d383'::uuid, '5d044396-9941-5139-8263-8c575adadb02'::uuid, 'true_false', 4, 10),
  ('66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, '5d044396-9941-5139-8263-8c575adadb02'::uuid, 'single', 5, 10),
  ('2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, '80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'single', 1, 10),
  ('a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, '80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'multi', 2, 15),
  ('f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, '80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'scenario', 3, 15),
  ('739065d2-f261-5f37-bbf1-fe4ab00f2603'::uuid, '80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'true_false', 4, 10),
  ('a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, '80ac719e-61c0-550c-addc-069cf2ef255c'::uuid, 'single', 5, 10),
  ('d33f5872-153a-58f3-990f-599994af9865'::uuid, '4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'single', 1, 10),
  ('04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, '4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'multi', 2, 15),
  ('6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, '4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'scenario', 3, 15),
  ('c0c62500-0490-5f3c-941a-782ce393fdae'::uuid, '4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'true_false', 4, 10),
  ('094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, '4289eeaa-f45a-52e2-9563-3cafe0ed68d2'::uuid, 'single', 5, 10)
) as v(id, lesson_id, type, sort_order, points)
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ quiz_question_translations
insert into public.quiz_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('b820c0c6-440c-55de-a6b9-bfb1dd475909'::uuid, 'sq', 'Çfarë është një përditësim i sigurisë?', 'Telefoni juaj tregon një njoftim për version të ri. Duhet të zgjidhni nëse do ta shkarkoni.', 'Ai mbyll një derë që tashmë dihet nga të gjithë. Ku gjendet: te seksioni ''Përditësimi i sigurisë, jo thjesht një version i ri''.'),
  ('b820c0c6-440c-55de-a6b9-bfb1dd475909'::uuid, 'en', 'What is a security update?', 'Your phone shows a notice for a new version. You must decide whether to download it.', 'It closes a gap that everybody already knows about. Find this: in the section ''Security updates, not just a new version''.'),
  ('b820c0c6-440c-55de-a6b9-bfb1dd475909'::uuid, 'mk', 'Што е безбедносно ажурирање?', 'Телефонот ви покажува известување за нова верзија. Треба да одлучите дали да ја преземате.', 'Тој го затвора пробел што веќе го знаат сите. Каде се наоѓа: во делот „Безбедносно ажурирање, не само нова верзија”.'),
  ('897ef283-9cd7-569c-8af7-758bd978f970'::uuid, 'sq', 'Cili janë vendet ku duhet kontrolluar për përditësime? Zgjidhni të gjitha opsionet që vlejnë.', 'Lista e punëve nuk ka shënuar askënd për përditësimet e muajit të kaluar.', 'Tre burime kërkojnë kontroll të rregullt; banka nuk është i vetmi. Ku gjendet: te lista ''Nga vijnë përditësimet''.'),
  ('897ef283-9cd7-569c-8af7-758bd978f970'::uuid, 'en', 'Which places must be checked for updates? Select all options that apply.', 'The work checklist does not mention any updates from last month.', 'Three sources need a regular check, and the bank is not one of them. Find this: in the list ''Where updates come from''.'),
  ('897ef283-9cd7-569c-8af7-758bd978f970'::uuid, 'mk', 'Кои места треба да се проверуваат за ажурирања? Изберете ги сите точни одговори.', 'Листата на задачите не споменува ниту едно ажурирање од минатиот месец.', 'Три извори бараат редовна проверка, а банката не е еден од нив. Каде се наоѓа: во листата „Од каде доаѓаат ажурирањата”.'),
  ('6901b5e2-51e5-5128-98a3-738fcdbc4b31'::uuid, 'sq', 'Një punonjëse merr mesazh nga numri i rrjetit të punës: “Përditësimi i sistemit, kliko këtu brenda një ore”. Telefoni i saj është dy versione mbrapa. Çfarë duhet bërë?', 'Mesazhi duket si njoftim i rregullt nga sektori i IT, me logon e kompanisë në krye dhe detyrën afatfundit brenda.', 'Lidhja e rreme synon të mashtrojë për të marrë kontrollin e pajisjes. Ku gjendet: te pika 4 e listës ''Si ta bëni pa harruar''.'),
  ('6901b5e2-51e5-5128-98a3-738fcdbc4b31'::uuid, 'en', 'An employee gets a message from the work network number: “System update, click here within an hour”. Her phone is two versions behind. What should she do?', 'The message looks like a regular notice from the IT department, with the company logo on top and a deadline inside.', 'The fake link aims to trick you into giving up control of the device. Find this: in point 4 of the list ''How to do it without forgetting''.'),
  ('6901b5e2-51e5-5128-98a3-738fcdbc4b31'::uuid, 'mk', 'Една вработена добива порака од бројот на работната мрежа: „Ажурирање на системот, кликнете тука во рок од еден час”. Нејзиниот телефон е за две верзии назад. Што треба да направи?', 'Пораката изгледа како редовно известување од ИТ одделението, со логото на компанијата на врвот и рокот во текстот.', 'Фалшивиот линк цели да ве намали да го предадете контролата над уредот. Каде се наоѓа: во точка 4 од листата „Како да го направите без да заборавите”.'),
  ('a83aebc8-073c-53ba-9106-8e7df1d954a1'::uuid, 'sq', 'Përditësimet e sigurisë zbatohen plotësisht edhe pa rindërtim të pajisjes.', 'Pas instalimit të përditësimit, telefoni vazhdon të funksionojë si më parë.', 'Shumica kërkon rindërtim për t''u zbatuar. Ku gjendet: te pika 3 e listës ''Si ta bëni pa harruar''.'),
  ('a83aebc8-073c-53ba-9106-8e7df1d954a1'::uuid, 'en', 'Security updates fully take effect without restarting the device.', 'After the update is installed, the phone keeps working exactly as before.', 'Most of them need a restart before they apply. Find this: in point 3 of the list ''How to do it without forgetting''.'),
  ('a83aebc8-073c-53ba-9106-8e7df1d954a1'::uuid, 'mk', 'Безбедносните ажурирања целосно се применуваат без рестартирање на уредот.', 'По инсталирањето на ажурирањето, телефонот продолжува да работи исто како порано.', 'Повеќето бараат рестартирање пред да се применат. Каде се наоѓа: во точка 3 од листата „Како да го направите без да заборавите”.'),
  ('70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, 'sq', 'Çfarë duhet kontrolluar te routeri juaj? Zgjidhni të gjitha opsionet që vlejnë.', 'Routeri është vendosur në vitrinë e zyrës dhe askush nuk e ka prekur që në vitin e parë.', 'Routeri harrohet më shumë se çdo pajisje tjetër. Ku gjendet: te nënntë pika e tretë e listës ''Nga vijnë përditësimet''.'),
  ('70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, 'en', 'What should you check on your router? Select all options that apply.', 'The router sits in the office cupboard and nobody has touched it since it was installed.', 'The router is forgotten more than any other device. Find this: in the third bullet of the list ''Where updates come from''.'),
  ('70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, 'mk', 'Што треба да проверите кај вашиот рутер? Изберете ги сите точни одговори.', 'Рутерот стои во шкафот во канцеларијата и никој не го допирал од поставувањето.', 'Рутерот се заборава повеќе од кој било друг уред. Каде се наоѓа: во третата точка од листата „Од каде доаѓаат ажурирањата”.'),
  ('f0aef2c2-c028-52a5-bcac-2a88b0c4c826'::uuid, 'sq', 'Çfarë e bën një aplikacion të pasiudhëshëm?', 'Telefoni juaj ka mbi dyqind aplikacione të instaluara dhe shumica nuk i hapni kurrë.', 'Vendi i origjinës e bën një aplikacion të besueshëm ose jo. Ku gjendet: te ''Çfarë është një aplikacion i pasiudhëshëm''.'),
  ('f0aef2c2-c028-52a5-bcac-2a88b0c4c826'::uuid, 'en', 'What makes an app unwanted?', 'Your phone has more than two hundred installed apps and you never open most of them.', 'Who produced it decides whether an app is trustworthy. Find this: in ''What an unwanted app is''.'),
  ('f0aef2c2-c028-52a5-bcac-2a88b0c4c826'::uuid, 'mk', 'Што прави една апликација несаксана?', 'На вашиот телефон има повеќе од двеста инсталирани апликации и повеќето никогаш не ги отворате.', 'Кто го произвел одлучува дали апликацијата е доверлива. Каде се наоѓа: во делот „Што е несаксана апликација”.'),
  ('88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, 'sq', 'Cilat janë shenjat që një aplikacion duhet hequr? Zgjidhni të gjitha opsionet që vlejnë.', 'Bateria e telefonit del jashtë para drekës edhe pse nuk ju duket se përdorni shumë.', 'Lejet e tepërt dhe puna e vazhdueshme në sfond janë shenjat e vërteta. Ku gjendet: te ''Pse të hiqen''.'),
  ('88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, 'en', 'What are the signs that an app should be removed? Select all options that apply.', 'Your phone battery runs out before lunch even though you do not feel you use it much.', 'Excess permissions and constant background work are the real signs. Find this: in ''Why they should be removed''.'),
  ('88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, 'mk', 'Кои се знаци дека една апликација треба да се отстрани? Изберете ги сите точни одговори.', 'Батеријата на телефонот се троши пред ручекот иако не ви се чини дека го користите многу.', 'Премногу дозволи и постојаната работа во заднината се вистинските знаци. Каде се наоѓа: во делот „Зошто треба да се отстранат”.'),
  ('75659a2c-6b26-56a4-bd2d-5de9d2f818c6'::uuid, 'sq', 'Një student gjen një faqe që ofron një aplikacion falas për të “zbuluar” skedarët e një lojë. Aplikacioni kërkon qasje në të gjitha fotografitë. Çfarë duhet bërë?', 'Faqja duket e rregullt dhe ka shkarkime të shumta. Studenti e ka lojën e instaluar dhe dëshiron ta vazhdojë.', 'Shumë shkarkime nuk janë garanci për siguri. Ku gjendet: te ''Vetëm nga burime të besueshme''.'),
  ('75659a2c-6b26-56a4-bd2d-5de9d2f818c6'::uuid, 'en', 'A student finds a page offering a free app to “unlock” game files. The app asks for access to all photos. What should be done?', 'The page looks ordinary and shows a high number of downloads. The student already has the game and wants to keep playing.', 'A high number of downloads is no guarantee of safety. Find this: in ''Only from trusted sources''.'),
  ('75659a2c-6b26-56a4-bd2d-5de9d2f818c6'::uuid, 'mk', 'Еден студент наоѓа страница што нуди бесплатна апликација за „отклучување” на датотеки од игра. Апликацијата бара пристап до сите фотографии. Што треба да се направи?', 'Страницата изгледа обична и покажува голем број преземања. Студентот веќе ја има инсталирано играта и сака да продолжи.', 'Големиот број реземања не е гаранција за безбедност. Каде се наоѓа: во делот „Само од доверливи извори”.'),
  ('b6a67735-119a-50de-834b-fb13cbcb1833'::uuid, 'sq', 'Një aplikacion pa pagesë është gjithmonë i sigurt, sepse nuk ka gjë për të farkuar.', 'Një aplikacion falas shfaq reklama në çdo ekran dhe kërkon qasje në mikrofon.', 'Shumë aplikacione falë ekzistojnë pikërisht për reklama. Ku gjendet: te paragrafi i dytë i ''Çfarë është një aplikacion i pasiudhëshëm''.'),
  ('b6a67735-119a-50de-834b-fb13cbcb1833'::uuid, 'en', 'A free app is always safe, because there is nothing to gain from it.', 'A free app shows adverts on every screen and asks for access to the microphone.', 'Many free apps exist precisely because of the advertising. Find this: in the second paragraph of ''What an unwanted app is''.'),
  ('b6a67735-119a-50de-834b-fb13cbcb1833'::uuid, 'mk', 'Бесплатната апликација секогаш е безбедна, бидејќи нема што да се добие од неа.', 'Една бесплатна апликација прикажува реклами на секој екран и бара пристап до микрофонот.', 'Многу бесплатни апликации постојат токму поради рекламите. Каде се наоѓа: во вториот параграф од „Што е несаксана апликација”.'),
  ('1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, 'sq', 'Para se të pranoni një leje, çfarë pyetje duhet t''ju bëni vetes? Zgjidhni të gjitha opsionet që vlejnë.', 'Një aplikacion kalendarri kërkon qasje në kontakte dhe në pozicion kur nuk i duhet asnjëra.', 'Pyetjet e duhura janë dy: nevoja dhe alternativeja. Ku gjendet: te lista me tri pyetje në ''Lejet: më pak është më mirë''.'),
  ('1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, 'en', 'Before accepting a permission, which questions should you ask yourself? Select all options that apply.', 'A calendar app asks for contacts and location although it needs neither.', 'The right questions are two: need, and alternative. Find this: in the three-question list in ''Permissions: less is more''.'),
  ('1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, 'mk', 'Пред да прифатите дозвола, какви прашања треба да си ги поставите? Изберете ги сите точни одговори.', 'Една апликација за календар бара контакти и локација иако не ги потребува ниту едното.', 'Точните прашања се две: потребата и алтернативата. Каде се наоѓа: во листата со три прашања во „Дозволите: помалку е повеќе”.'),
  ('8c335e42-4ec9-59ed-b2bb-f43a54d02167'::uuid, 'sq', 'Sa shifra duhet të ketë një kod i fortë për bllokimin e ekranit?', 'Kompania ju rekomandon një kod me katër shifra sepse është më i shpejtë për t''u mbajtur mend.', 'Gjashtë shifra e bëjnë thyerjen shumë më të shtrenjtë. Ku gjendet: te ''Bllokimi i ekranit: rreshti i parë i mbrojtjes''.'),
  ('8c335e42-4ec9-59ed-b2bb-f43a54d02167'::uuid, 'en', 'How many digits should a strong screen lock code have?', 'The company suggests a four-digit code because it is quicker to remember.', 'Six digits make breaking the code far more expensive. Find this: in ''The screen lock: the first line of defence''.'),
  ('8c335e42-4ec9-59ed-b2bb-f43a54d02167'::uuid, 'mk', 'Со колку цифри треба да има силен код за заклучување на екранот?', 'Компанијата препорачува код со четири цифри бидејќи е полесно за запаметување.', 'Шестцифрениот код го прави кршењето многу поскапо. Каде се наоѓа: во делот „Заклучувањето на екранот: првата линија на одбрана”.'),
  ('4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, 'sq', 'Çfarë bën kriptimi i diskut? Zgjidhni të gjitha opsionet që vlejnë.', 'Laptopi i punës ka hyrë në repartin e teknikës ku ekzistojnë disa pajisje pa kontroll.', 'Kriptimi mbulon të dhënat, jo pajisjen. Ku gjendet: te ''Kriptimi: diskut që nuk lexohet''.'),
  ('4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, 'en', 'What does disk encryption do? Select all options that apply.', 'The work laptop has entered the technical room where several devices are lying around.', 'Encryption covers the data, not the device. Find this: in ''Encryption: a disk nobody can read''.'),
  ('4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, 'mk', 'Што прави шифрирањето на дискот? Изберете ги сите точни одговори.', 'Работниот лаптоп е влегол во просторијата со техника каде што лежат неколку уреди без надзор.', 'Шифрирањето ги покрива податоците, не уредот. Каде се наоѓа: во делот „Шифрирање: диск што никој не може да го прочита”.'),
  ('5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, 'sq', 'Një prind gjen telefonin e fëmijës në një tavolinë në kafene. Fëmija nuk e ka kthyer ende. Çfarë veprimi ka më shumë rëndësi tani?', 'Telefoni ka ekranin të hapur dhe ende është hyrë në një panel pune. Nëna nuk e ka aktivizuar gjurmëzën e gjetjes.', 'Bllokimi i menjëhershëm largon rrezikun më shpejt se çdo veprim tjetër. Ku gjendet: te pika 2 e listës ''Kur nuk jeni pranë pajisjes''.'),
  ('5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, 'en', 'A parent finds the child''s phone on a café table. The child has not returned it yet. What matters most right now?', 'The phone screen is open and still logged into a work panel. The mother has not switched on the find-my-device feature.', 'An immediate lock removes the risk faster than anything else. Find this: in point 2 of the list ''When you are away from the device''.'),
  ('5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, 'mk', 'Еден родител го наоѓа телефонот на маса во кафе. Детето сè уште не се вратило. Што е најважно сега?', 'Екранот на телефонот е отворен и сè уште е најавен во работна панел. Мајката не ја вклучила функцијата за наоѓање на уредот.', 'Итното заклучување го отстранува ризикот побрзо од сè друго. Каде се наоѓа: во точка 2 од листата „Кога сте надвор од уредот”.'),
  ('3586101b-88af-53f7-9da3-859110627c84'::uuid, 'sq', 'Sistemi i freskët (secure boot) lejon pajisjen të nisë vetëm një sistem operativ të nënshkruar nga prodhuesi.', 'Një punonjës dëgjon se dikush ka instaluar një version të ndryshuar të sistemit për të marrë më shumë funksione.', 'Po, ky është qëllimi i tij: të shkojë vetëm me softuer të nënshkruar. Ku gjendet: te ''Sistemi i freskët''.'),
  ('3586101b-88af-53f7-9da3-859110627c84'::uuid, 'en', 'Secure boot lets the device start only an operating system signed by its maker.', 'An employee hears that somebody installed a modified system version to get more features.', 'Yes, that is its purpose: to boot only signed software. Find this: in ''Secure boot''.'),
  ('3586101b-88af-53f7-9da3-859110627c84'::uuid, 'mk', 'Безбеднотното стартување му дозволува на уредот да се стартува само со оперативен систем потпишан од производителот.', 'Еден вработен слушнал дека некој инсталирал изменета верзија на системот за да добие повеќе можности.', 'Да, тоа е неговата цел: да се стартува само со потпишан софтвер. Каде се наоѓа: во делот „Безбеднотно стартување”.'),
  ('9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, 'sq', 'Cilat veprime janë të këshilluara kur largoheni nga pajisja? Zgjidhni të gjitha opsionet që vlejnë.', 'Ditet e fundit të takimit nuk ka qenë i qetë dhe punonjësit dalin nga zyra pak para orarit.', 'Bllokimi dhe gjurma e gjetjes janë këshillat kryesore. Ku gjendet: te lista ''Kur nuk jeni pranë pajisjes''.'),
  ('9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, 'en', 'Which actions are recommended when you are away from the device? Select all options that apply.', 'The last days of the meeting have been busy and people leave the office shortly before closing time.', 'Locking and finding the device are the key recommendations. Find this: in the list ''When you are away from the device''.'),
  ('9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, 'mk', 'Кои дејствия се препорачани кога сте надвор од уредот? Изберете ги сите точни одговори.', 'Последните денови на состанокот беа зафатени и луѓето излегуваат од канцеларијата малку пред крајот на работното време.', 'Заклучувањето и наоѓањето на уредот се главните препораки. Каде се наоѓа: во листата „Кога сте надвор од уредот”.'),
  ('09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, 'sq', 'Çfarë mbron lidhja e sigurë (https) dhe çfarë nuk mbron?', 'Puntuesi hap një faqe pune në rrjetin e hotelit dhe shikon adresën e rrjetit që përdor.', 'Siguria e faqes nuk fsheh metadatat e rrjetit. Ku gjendet: në pjesën “Çfarë mund ta shohë operatori i rrjetit”.'),
  ('09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, 'en', 'What does a secure connection (https) protect, and what does it not protect?', 'An employee opens a work page on the hotel network and looks at the network name in use.', 'Page security does not hide network metadata. Find this: in the section “What the network operator can see”.'),
  ('09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, 'mk', 'Што го штити сигурната врска (https), а што не го штити?', 'Вработенот отвора работна страница на хотелската мрежа и го гледа името на мрежата што ја користи.', 'Безбедноста на страницата не ги крие метаподатоците на мрежата. Каде се наоѓа: во делот „Што може да го види операторот на мрежата“.'),
  ('82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, 'sq', 'Cilat nga këto tregojnë rrezik që lidhja juaj në rrjet publik të mos jetë e sigurt? (zgjidh të gjitha që vlejnë)', 'Telefoni lidhet vetë me rrjetin me emër të njohur, ndërsa laptop-i ende ka ruajtur rrjetin e printuesit.', 'Lidhja e vetëkudhet dhe pa kriptim janë rreziqet reale. Ku gjendet: në pjesën “Kur rreziku bëhet i pranishëm”.'),
  ('82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, 'en', 'Which of these show a risk that your connection on a public network is not safe? (choose all that apply)', 'The phone joins a known network name by itself, while the laptop still keeps the printer network saved.', 'Automatic joining and unencrypted traffic are the real risks. Find this: in the section “When the risk becomes real”.'),
  ('82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, 'mk', 'Кои од овие покажуваат ризик дека вашата врска на јавна мрежа не е безбедна? (изберете ги сите што важат)', 'Телефонот сам се поврзува со познато име на мрежа, а лаптопот сè уште го чува мрежата на принтерот.', 'Автоматското поврзување и нешифрираниот сообраќај се вистинските ризици. Каде се наоѓа: во делот „Кога ризикот станува реален“.'),
  ('f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, 'sq', 'Një punonjës në konferencë në hotel duhet të hyjë në panelin e punës. Telefoni i tij lidhet vetë me rrjetin “Hotel-Guest” me një kod që stafi i hotelit ka shkruar në tabelën e pranimit. Çfarë do t’i këshillonit ju?', 'Puntuesi ka vetëm këtë rrjet përpara dhe i duhet të përfundujë parazantimin brenda orës.', 'Tre rregullat themelore zbatohen njësoj në çdo situatë. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.'),
  ('f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, 'en', 'An employee at a hotel conference needs to sign in to the work panel. His phone joins the network “Hotel-Guest” on its own, with a code the hotel staff wrote on the reception board. What would you advise?', 'The employee has only this network available and must finish the presentation within the hour.', 'The three basic rules apply in every situation. Find this: in the section “Rules for data on a public network”.'),
  ('f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, 'mk', 'Вработен на конференција во хотел треба да се најави на работниот панел. Неговиот телефон сам се поврзува со мрежата „Hotel-Guest“, со код што персоналот на хотелот го запишал на таблицата за прием. Што би му советувале?', 'Вработенот има само оваа мрежа на располагање и мора да ја заврши презентацијата во рок од еден час.', 'Трите основни правила важат во секоја ситуација. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.'),
  ('19407099-84cc-5425-8a1e-39cb28c86514'::uuid, 'sq', 'Në një rrjet publik është e sigurt të lidhni automatikisht me rrjetin e hotelit, sepse emri i tij është i shkruar në tabelën e pranimit.', 'Stafi i hotelit shkruan emrin e rrjetit dhe një kod të rastësishëm në një tabelë pranimi.', 'Emri i rrjetit nuk dëshmon kush e ka ngritur. Ku gjendet: në pjesën “Kur rreziku bëhet i pranishëm”.'),
  ('19407099-84cc-5425-8a1e-39cb28c86514'::uuid, 'en', 'On a public network it is safe to join the hotel network automatically, because its name is written on the reception board.', 'The hotel staff writes the network name and a random code on a reception board.', 'A network name does not prove who set it up. Find this: in the section “When the risk becomes real”.'),
  ('19407099-84cc-5425-8a1e-39cb28c86514'::uuid, 'mk', 'На јавна мрежа е безбедно да се приклучите автоматски на хотелската мрежа, бидејќи името е напишано на таблицата за прием.', 'Персоналот на хотелот го запишува името на мрежата и случаен код на таблица за прием.', 'Името на мрежата не докажува кој ја поставил. Каде се наоѓа: во делот „Кога ризикот станува реален“.'),
  ('f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, 'sq', 'Cili është rregulli më i sigurt kur duhet të punosh në një rrjet publik?', 'Puntuesi ka vetëm një laptop dhe një telefon, dhe nuk ka qasje në asnjë rrjet privat.', 'Lidhja e sigurt vjen nga pajisja juaj, jo nga rrjeti i huaj. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.'),
  ('f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, 'en', 'What is the safest rule when you have to work on a public network?', 'The employee has only a laptop and a phone, and no access to any private network.', 'The secure connection comes from your own device, not from the foreign network. Find this: in the section “Rules for data on a public network”.'),
  ('f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, 'mk', 'Која е најбезбедната правило кога треба да работите на јавна мрежа?', 'Вработенот има само лаптоп и телефон и нема пристап до никаква приватна мрежа.', 'Безбедната врска доаѓа од вашиот уред, не од туѓата мрежа. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.'),
  ('2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, 'sq', 'Telefoni juaj lidhet vetë me një rrjet të quajtur “Cafe-Free”. Cila është shenja më e fortë se mund të jetë rrjet i rremë?', 'Rrjeti është i hapur, pa fjalëkalim, dhe faqja e bankës shfaq një paralajmërim certifikate.', 'Certifikata e vërtetë nuk mund të kopjohet, prandaj del paralajmërimi. Ku gjendet: në pjesën “Shenjat paralajmëruese”.'),
  ('2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, 'en', 'Your phone joins a network called “Cafe-Free” on its own. Which sign most strongly suggests an evil twin?', 'The network is open, with no password, and the bank page shows a certificate warning.', 'A genuine certificate cannot be copied, so the warning appears. Find this: in the section “The warning signs”.'),
  ('2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, 'mk', 'Вашиот телефон сам се приклучува на мрежа наречена „Cafe-Free“. Кој знак најсилно укажува дека е тоа лажен близнак?', 'Мрежата е отворена, без лозинка, а страницата на банката покажува предупредување за сертификат.', 'Вистинскиот сертификат не може да се копира, па се јавува предупредувањето. Каде се наоѓа: во делот „Предупредувачките знаци“.'),
  ('32c41161-3e38-5f77-848d-426a5c316a46'::uuid, 'sq', 'Cili nga këto janë shenja paralajmëruese për një rrjet të rremë? (zgjidh të gjitha që vlejnë)', 'Emri i rrjetit është një karakter më i shkurtër se ai që prisni dhe një faqe kërkon numrin e kartës.', 'Interneti i thyer është problem teknik, jo shenjë mashtrimi. Ku gjendet: në pjesën “Shenjat paralajmëruese”.'),
  ('32c41161-3e38-5f77-848d-426a5c316a46'::uuid, 'en', 'Which of these are warning signs of an evil twin network? (choose all that apply)', 'The network name is one character shorter than expected, and one page asks for a card number.', 'Broken internet is a technical fault, not a sign of deception. Find this: in the section “The warning signs”.'),
  ('32c41161-3e38-5f77-848d-426a5c316a46'::uuid, 'mk', 'Кои од овие се предупредувачки знаци за лажна мрежа? (изберете ги сите што важат)', 'Името на мрежата е за еден знак пократко од очекуваното, а една страница бара број на карта.', 'Испорнатиот интернет е технички дефект, а не знак за измама. Каде се наоѓа: во делот „Предупредувачките знаци“.'),
  ('5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, 'sq', 'Në një kafe, dikush ofron një “VPN falas” që duhet instaluar brenda një minute për të hyrë në internetin e falas. Çfarë do t’i këshillonit një punonjësi?', 'Oferta vjen nga një punonjës i panjohur që ju kërkon të ndërtoni një kod në telefon.', 'Instalimi i pakontrolluar është rreziku, jo mungesa e VPN-së. Ku gjendet: në pjesën “Kur ndihmon dhe kur nuk ndihmon”.'),
  ('5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, 'en', 'In a café, someone offers a “free VPN” that must be installed within a minute to reach free internet. What would you advise an employee?', 'The offer comes from an unknown person who asks you to type a code on your phone.', 'The uncontrolled installation is the risk, not the missing VPN. Find this: in the section “When it helps and when it does not”.'),
  ('5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, 'mk', 'Во кафе, некој нуди „бесплатен VPN“ што треба да се инсталира за една минута за да се добие бесплатен интернет. Што би му советувале на вработен?', 'Понудата доаѓа од непознато лице што бара да внесете код на телефонот.', 'Ризикот е во неконтролираната инсталација, а не во отсуството на VPN. Каде се наоѓа: во делот „Кога помага и кога не помага“.'),
  ('8f86d212-745a-57f6-969f-907f4c4d27a9'::uuid, 'sq', 'Një VPN ju mbron plotësisht nga phishing-i dhe nga faqet e rreme.', 'Mesazhi ju ofron një punë të shpejtë dhe kërkon të hyni në një faqe përmes një lidhjeje të re.', 'VPN-ja mbron lidhjen, jo besueshmërinë e faqes. Ku gjendet: në pjesën “Çfarë është VPN-ja”.'),
  ('8f86d212-745a-57f6-969f-907f4c4d27a9'::uuid, 'en', 'A VPN protects you fully against phishing and fake websites.', 'A message offers you a quick job and asks you to open a page through a new link.', 'A VPN protects the connection, not the trustworthiness of the site. Find this: in the section “What a VPN is”.'),
  ('8f86d212-745a-57f6-969f-907f4c4d27a9'::uuid, 'mk', 'VPN целосно ве заштитува од фишинг и од лажни веб-страници.', 'Пораката ви нуди брза работа и бара да отворите страница преку нова врска.', 'VPN ја штити врската, а не довербата во страницата. Каде се наоѓа: во делот „Што е VPN“.'),
  ('514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, 'sq', 'Kur është e dobishme VPN-ja në punë? (zgjidh të gjitha që vlejnë)', 'Organizata ka një rregull të shkruar për daljen nga rrjeti i brendshëm kur punon jashtë zyrës.', 'VPN-ja ndryshon rrugën e trafikut, jo kështu edhe besueshmërinë e faqes. Ku gjendet: në pjesën “Kur ndihmon dhe kur nuk ndihmon”.'),
  ('514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, 'en', 'When is a VPN genuinely useful at work? (choose all that apply)', 'The organisation has a written rule about reaching internal systems when working away from the office.', 'A VPN changes the route of the traffic, not the trustworthiness of the page. Find this: in the section “When it helps and when it does not”.'),
  ('514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, 'mk', 'Кога VPN навистина е корисен на работа? (изберете ги сите што важат)', 'Организацијата има писмено правило за пристап до внатрешните системи кога се работи надвор од канцеларијата.', 'VPN го менува патот на сообраќајот, а не и довербата во страницата. Каде се наоѓа: во делот „Кога помага и кога не помага“.'),
  ('6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, 'sq', 'Cili është hapi i parë kur instaloni routerin e shtëpisë?', 'Routeri sapo është nxjerrë nga kutija dhe ende nuk është konfiguruar fare.', 'Fjalëkalimi i paracaktuar është i njohur nga të gjithë. Ku gjendet: në pjesën “Routeri i shtëpisë”.'),
  ('6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, 'en', 'What is the first step when you set up a home router?', 'The router has just been taken out of the box and is not configured at all.', 'The default password is known to everyone. Find this: in the section “The home router”.'),
  ('6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, 'mk', 'Кој е првиот чекор кога го поставувате домашниот рутер?', 'Рутерот штото излезе од кутијата сè уште воопшто не е конфигуриран.', 'Стандардната лозинка ја знае сите. Каде се наоѓа: во делот „Домашниот рутер“.'),
  ('dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, 'sq', 'Cilat nga këto janë praktika të sakta për të mbajtur të sigurt routerin e shtëpisë? (zgjidh të gjitha që vlejnë)', 'Routeri është tre vjet i vjetër dhe punon mirë, ndërsa interneti nuk prishet dot.', 'WPS e lejon lidhje pa fjalëkalim, prandaj është rrezik. Ku gjendet: në pjesën “Routeri i shtëpisë”.'),
  ('dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, 'en', 'Which of these are correct practices for keeping the home router secure? (choose all that apply)', 'The router is three years old and works fine, and the internet has not broken.', 'WPS allows connecting without a password, which is a risk. Find this: in the section “The home router”.'),
  ('dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, 'mk', 'Кои од овие се точни практики за одржување на безбедноста на домашниот рутер? (изберете ги сите што важат)', 'Рутерот е три години стар и работи добро, а интернетот не се расипува.', 'WPS дозволува поврзување без лозинка, што е ризик. Каде се наоѓа: во делот „Домашниот рутер“.'),
  ('77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, 'sq', 'Në një udhëtim pune, punonjësi ndez hotspot-in e telefonit për të lidhur laptopin dhe për të shkarkuar një skedar të punës. Çfarë duhet të kujdeset?', 'Në hapësirë ka edhe një kolegë dhe një fëmijë që kërkojnë gjithashtu internet.', 'Hotspot-i mbron vetëm kur rregullat zbatohen. Ku gjendet: në pjesën “Hotspot-i personal”.'),
  ('77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, 'en', 'On a work trip, an employee switches on the phone hotspot to connect a laptop and download a work file. What should they watch out for?', 'In the space there are also a colleague and a child who both want internet access.', 'A hotspot protects you only when the rules are followed. Find this: in the section “The personal hotspot”.'),
  ('77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, 'mk', 'На деловно патување, вработенот го вклучува хотспотот на телефонот за да поврзе лаптоп и да преземе работна датотека. На што треба да внимава?', 'Во просторијата се наоѓаат и колега и дете што и двете бараат пристап до интернет.', 'Хотспотот заштитува само кога правилата се почитуваат. Каде се наоѓа: во делот „Личниот хотспот“.'),
  ('3199bffe-7e46-5e79-a7dd-bd82b2555a38'::uuid, 'sq', 'Një hotspot personal është i sigurt vetëm nëse fjalëkalimi i tij është i fortë dhe vetëm pajisjet e besuara mund të lidhen me të.', 'Hotspot-i mbetet i ndezur gjithë mbrëmjeni në tavolinë e punës së hotelit.', 'Hotspot-i pa fjalëkalim është i hapur për çdokënd. Ku gjendet: në pjesën “Hotspot-i personal”.'),
  ('3199bffe-7e46-5e79-a7dd-bd82b2555a38'::uuid, 'en', 'A personal hotspot is safe only if its password is strong and only trusted devices can join it.', 'The hotspot stays switched on all evening on the hotel desk.', 'A hotspot without a password is open to anyone. Find this: in the section “The personal hotspot”.'),
  ('3199bffe-7e46-5e79-a7dd-bd82b2555a38'::uuid, 'mk', 'Личниот хотспот е безбеден само ако лозинката е силна и само доверливи уреди можат да се приклучат на него.', 'Хотспотот останува включен цела вечер на рецепцијата на хотелот.', 'Хотспот без лозинка е отворен за секогој. Каде се наоѓа: во делот „Личниот хотспот“.'),
  ('2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, 'sq', 'Cila është mënyra më e mirë për të mbrojtur të dhënat e punës kur punon nga shtëpia?', 'Në shtëpi ka një telefon personal, një tablet fëmijër dhe një laptop pune.', 'Ndarja e rrjeteve e ndalon rrugën nga pajisja e huazuar te puna. Ku gjendet: në pjesën “Ndarja e punës nga jeta personale”.'),
  ('2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, 'en', 'What is the best way to protect work data when you work from home?', 'At home there is a personal phone, a children’s tablet and a work laptop.', 'Separating the networks blocks the path from a borrowed device to the work. Find this: in the section “Separating work from personal life”.'),
  ('2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, 'mk', 'Кој е најдобриот начин да ги заштитите работните податоци кога работите од дома?', 'Дома има личен телефон, детски таблет и работен лаптоп.', 'Одвојувањето на мрежите го блокира патот од позајмениот уред до работата. Каде се наоѓа: во делот „Одвојување на работата од личниот живот“.'),
  ('c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, 'sq', 'Cila nga të mëposhtmet është e dhëna sensitive sipas kuptimin e këtij moduli?', 'Një punonjës pranon një listë me numra të kartave bankare të klientëve për një procedurë verifikimi.', 'Numrat e kartave bankare janë të dhëna financiare, ndërsa pjesa tjetër nuk është sensitive. Ku gjendet: pjesa ''Çfarë është e dhëna sensitive''.'),
  ('c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, 'en', 'Which of the following is sensitive data according to this module?', 'A staff member receives a list of customer bank card numbers for a verification procedure.', 'Bank card numbers are financial data, while the others are not sensitive. Find this: the ''What Sensitive Data Means'' section.'),
  ('c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, 'mk', 'Според овој модул, кое од следновоето е чувствителен податок?', 'Еден вработен добива список со броеви на банковски карти на клиенти за постапка за верификација.', 'Броевите на банковски карти се финансиски податоци, а останатите не се чувствителни. Каде се наоѓа: делот „Што е чувствителен податок“.'),
  ('bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, 'sq', 'Cili janë vendet ku mund të gjenden të dhënat e një organizate?', 'Një auditues po kontrollon ku mund të ketë mbetur informacion i klasifikuar pas një projekti.', 'Të dhënat ekzistojnë në shumë vende dhe në çdo kopje të tyre. Ku gjendet: pjesa ''Ku qëndrojnë këto të dhëna''.'),
  ('bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, 'en', 'Where can an organisation''s data be found?', 'An auditor is checking where classified information might have remained after a project.', 'Data exists in many places, including every copy of it. Find this: the ''Where the Data Lives'' section.'),
  ('bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, 'mk', 'Каде можат да се наоѓаат податоците на една организација?', 'Еден ревизор проверува каде може да останала класифицирани информации по еден проект.', 'Податоците постојат на многу места, вклучително во секоја копија. Каде се наоѓа: делот „Каде се наоѓаат податоците“.'),
  ('dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, 'sq', 'Çfarë duhet të bëjë punonjësi pasi dëgjon se një skedar me të dhëna klientësh i është dërguar gabimisht në emailin personal?', 'Një punonjës dërgon me gabim një skedar Excel me të dhëna identifikimi të klientëve në emailin e tij personal, ndërkohë që i pari e ka provuar vetë nëse dosja është mbyllur. Ai nuk i thotë askujt dhe pret që gabimi të mos vihet re.', 'Dërgimi i gabim i të dhënave është incident sigurie që duhet raportuar menjëherë. Ku gjendet: pjesa ''Tre të drejtat themelore''.'),
  ('dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, 'en', 'What should the employee do after learning a file with customer data was mistakenly sent to their personal email?', 'An employee mistakenly sends an Excel file with customer identity data to their personal email, after first checking that the folder was closed. They tell nobody and assume the mistake will go unnoticed.', 'A mistaken data send is a security incident and must be reported at once. Find this: the ''Three Basic Rights'' section.'),
  ('dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, 'mk', 'Што треба да направи вработениот откако дознал дека датотека со податоци за клиенти била погрешно испратена на неговата лична пошта?', 'Еден вработен погрешно испраќа Excel датотека со податоци за идентификација на клиенти на својата лична пошта, откако претходно проверил дали папката е затворена. Тој не кажува ниту на кого и се надева дека грешката нема да се забележи.', 'Погрешно испратени податоци се инцидент и мора да се пријави веднаш. Каде се наоѓа: делот „Три основни права“.'),
  ('e802ca79-5b33-5af5-9008-d9fc6982df93'::uuid, 'sq', 'Është e vërtetë se një e dhëna është vetëm aq e rrezikshme sa numri i kopjeve të saj.', 'Një student mendon se fshirja e një skedari nga laptopi e zgjidh plotësisht problemin.', 'Kopjet shtesë rrisin rrezikun, sepse çdo kopje është pikë sulmi tjetër. Ku gjendet: pjesa ''Ku qëndrojnë këto të dhëna''.'),
  ('e802ca79-5b33-5af5-9008-d9fc6982df93'::uuid, 'en', 'It is true that a piece of data is only as risky as the number of copies that exist.', 'A student believes that deleting a file from the laptop fully solves the problem.', 'Extra copies increase the risk because each one is another attack point. Find this: the ''Where the Data Lives'' section.'),
  ('e802ca79-5b33-5af5-9008-d9fc6982df93'::uuid, 'mk', 'Точно е дека еден податок е толку ризичен колку бројот на неговите копии.', 'Еден студент мисли дека бришењето на датотеката од лаптопот целосно го решава проблемот.', 'Додадните копии го зголемуваат ризикот, бидејќи секоја е нова точка на напад. Каде се наоѓа: делот „Каде се наоѓаат податоците“.'),
  ('55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, 'sq', 'Cili është kuptimi i saktë i ''të drejtës së qasjes'' sipas modulit?', 'Një punonjës i thërret nga një koleg për një skedar të listës së pagave për një projekt që nuk i përket.', 'Parimi i qasjes së bazë në nevojë kufizon qasjen vetëm te ajo që duhet për punën. Ku gjendet: pjesa ''Tre të drejtat themelore''.'),
  ('55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, 'en', 'What is the correct meaning of the ''right of access'' in this module?', 'A colleague asks an employee for the payroll list file for an unrelated project.', 'The need-to-know principle limits access to what the job requires. Find this: the ''Three Basic Rights'' section.'),
  ('55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, 'mk', 'Што е точниот значење на „правото на пристап“ според модулот?', 'Еден колега бара од вработен датотеката со листата на плати за неповрзан проект.', 'Принципот на потреба од знаење го ограничува пристапот на тоа што го бара работата. Каде се наоѓа: делот „Три основни права“.'),
  ('149c3824-3105-5901-ab0a-154725ce6362'::uuid, 'sq', 'Çfarë thotë rregulli 3-2-1 për backup-et?', 'Një punonjës po planifikon ku do ta ruajë backup-in e laptopit të punës.', 'Rregulli kërkon tre kopje, dy media dhe një kopije offsite. Ku gjendet: pjesa ''Rregulli 3-2-1''.'),
  ('149c3824-3105-5901-ab0a-154725ce6362'::uuid, 'en', 'What does the 3-2-1 rule say about backups?', 'An employee is planning where to keep the backup of a work laptop.', 'The rule requires three copies, two media and one offsite copy. Find this: the ''The 3-2-1 Rule'' section.'),
  ('149c3824-3105-5901-ab0a-154725ce6362'::uuid, 'mk', 'Што вели правилото 3-2-1 за бекапите?', 'Еден вработен планира каде да го чува бекапот на работниот лаптоп.', 'Правилото бара три копии, два медија и една offsite копија. Каде се наоѓа: делот „Правилото 3-2-1“.'),
  ('62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, 'sq', 'Cili janë shenjat paralajmëruese se një backup nuk është i përdorshëm?', 'Një menaxher po kontrollon cilësinë e backup-eve të departamentit para se të ndërrojë ofruesin e cloud-it.', 'Mungesa e testit, skedarët e pakuptueshëm dhe dështimet e heshtura tregojnë backup të pasueshëm. Ku gjendet: pjesa ''Planifikimi i rikuperimit''.'),
  ('62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, 'en', 'Which are warning signs that a backup is not usable?', 'A manager is checking the quality of the department''s backups before switching cloud provider.', 'No test, unreadable files and silent failures point to an unreliable backup. Find this: the ''Recovery Planning'' section.'),
  ('62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, 'mk', 'Кои се предупредувачките знаци дека еден бекап не е употреблив?', 'Еден менаџер ја проверува квалитетот на бекапите на одделението пред да го смени облачниот провајдер.', 'Нема тест, нечитливи датотеки и тивки неуспеси укажуваат на несигурен бекап. Каде се наоѓа: делот „Планирање на враќање“.'),
  ('246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, 'sq', 'Çfarë ka shkaktuar problemin në këtë skenar dhe cili është zgjidhja e duhur?', 'Një punonjës fshira një dosje me dokumente projektimi që ishte gjithashtu sinkronizuar me llogarinë e cloud-it. Marrja e skedarëve nga pajisja e ndërrimit dështoi sepse sinkronizimi e kishte vendosur gjithçka në gjendje të fshirë. Ekziston një backup i javës së kaluar, por askush nuk e ka provuar kurrë të rikthehet.', 'Sinkronizimi përsërit fshirjen, ndërsa backup-i mund të kthejë versionin e pastër nëse testohet. Ku gjendet: pjesa ''Backup kundër sinkronizimit''.'),
  ('246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, 'en', 'What caused the problem in this scenario and what is the correct fix?', 'An employee deleted a folder of project documents that was synchronised with the cloud account. Recovery from the replacement device failed because synchronisation had already put everything into a deleted state. A backup from last week exists, but nobody has ever tested restoring it.', 'Synchronisation repeated the deletion, while a tested backup can restore the clean version. Find this: the ''Backup Versus Synchronisation'' section.'),
  ('246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, 'mk', 'Што го предизвикало проблемот во овој сценариј и кое е вистинското решение?', 'Еден вработен избриша папка со проектни документи што била синхронизирана со облачниот акаунт. Враќањето од замената уред не успеало бидејќи синхронизацијата веќе го ставила сè на бриштето состојба. Постои бекап од минатата недела, но никој никогаш не го тестирал враќањето.', 'Синхронизацијата го повтори бришењето, а тестиран бекап може да ја врати чистата верзија. Каде се наоѓа: делот „Бекап наспроти синхронизација“.'),
  ('181535a4-63e9-54fb-afaf-c038ef1094c2'::uuid, 'sq', 'Është e vërtetë se sinkronizimi automatik i skedarëve mbron të dhënat nga fshirja aksidentale.', 'Një punonjës mendon se, me sinkronizimin aktiv, nuk ka nevojë për backup të veçantë.', 'Sinkronizimi e përsërit fshirjen në çdo pajisje, prandaj nuk mbron. Ku gjendet: pjesa ''Backup kundër sinkronizimit''.'),
  ('181535a4-63e9-54fb-afaf-c038ef1094c2'::uuid, 'en', 'It is true that automatic file synchronisation protects data from accidental deletion.', 'An employee thinks that with active synchronisation there is no need for a separate backup.', 'Synchronisation repeats the deletion across devices, so it offers no protection. Find this: the ''Backup Versus Synchronisation'' section.'),
  ('181535a4-63e9-54fb-afaf-c038ef1094c2'::uuid, 'mk', 'Точно е дека автоматската синхронизација на датотеки ги заштитува податоците од случајно бришење.', 'Еден вработен мисли дека со активната синхронизација нема потреба од одделен бекап.', 'Синхронизацијата го повторува бришењето на сите уреди, па затоа не штити. Каде се наоѓа: делот „Бекап наспроти синхронизација“.'),
  ('db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, 'sq', 'Çfarë do të thotë RPO në planifikimin e rikuperimit?', 'Një organizatë deklaron se mund të pranojë humbje deri një ditë të të dhënave pas një defekti.', 'RPO mat sa të dhëna lejohet të humbin; RTO mat sa shpejt duhet rikthyer. Ku gjendet: pjesa ''Planifikimi i rikuperimit''.'),
  ('db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, 'en', 'What does RPO mean in recovery planning?', 'An organisation states it can accept the loss of up to one day of data after a failure.', 'RPO measures how much data may be lost; RTO measures how fast it must return. Find this: the ''Recovery Planning'' section.'),
  ('db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, 'mk', 'Што значи RPO во планирањето на враќање?', 'Една организација наведува дека може да прифати загуб до еден ден податоци по дефект.', 'RPO мери колку податоци смеат да се изгубат; RTO мери колку брзо мора да се вратат. Каде се наоѓа: делот „Планирање на враќање“.'),
  ('8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, 'sq', 'Cili është rreziku më i madh kur një pajisje e infektuar futet në rrjetin e organizatës?', 'Një hard disk i jashtëm, i përdorur më parë në një kompjuter të huaj, futet në stacionin e punës të një punonjësi.', 'Një pajisje e infektuar e ndot të gjithë rrjetin nga brenda saj. Ku gjendet: pjesa ''Rreziqet e pajisjeve të jashtme''.'),
  ('8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, 'en', 'What is the biggest risk when an infected device is plugged into the organisation''s network?', 'An external hard drive, previously used on a foreign computer, is plugged into an employee''s workstation.', 'An infected device contaminates the whole network from inside. Find this: the ''The Risks of External Devices'' section.'),
  ('8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, 'mk', 'Кој е најголемиот ризик кога заразен уред се вклучува во мрежата на организацијата?', 'Надворешен хард диск, кој претходно се користел на стран компјутер, се вклучува во работната станица на еден вработен.', 'Заразениот уред ја загадува целата мрежа одвнатре. Каде се наоѓа: делот „Ризиците од надворешни уреди“.'),
  ('13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, 'sq', 'Cilat masa të kontrollit për pajisjet e jashtme rekomandohen në modul?', 'Një organizatë po shkruan politikën e saj mbi pajisjet e jashtme pas një incidenti me një stilol blu.', 'Regjistrimi, kriptimi, kufizimi i pajisjeve personale dhe antivirusi janë masa kryesore. Ku gjendet: pjesa ''Masat e kontrollit''.'),
  ('13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, 'en', 'Which control measures for external devices are recommended in the module?', 'An organisation is drafting its external device policy after an incident involving a USB stick.', 'Registration, encryption, restricting personal devices and anti-malware are the key measures. Find this: the ''Control Measures'' section.'),
  ('13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, 'mk', 'Кои мерки за контрола на надворешни уреди се препорачани во модулот?', 'Една организација ја пишува политиката за надворешни уреди по инцидент со флеш меморија.', 'Регистрација, шифрирање, ограничување на лични уреди и антималвер се главните мерки. Каде се наоѓа: делот „Мерки за контрола“.'),
  ('ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, 'sq', 'Çfarë duhet të ndodhë me hard diskun e jashtëm para se të jepet për përdorim tjetër?', 'Një punonjës ka një disk të jashtëm me video trajnimi dhe dokumente të brendshme. Organizata vendos ta zëvendësojë diskun me një të ri. Diskun e mbajt ende punonjësi në shtëpi.', 'Fshirja e zakonshme nuk mjafton; duhet fshirje e sigurt, ndërsa kriptimi mbetet kudo. Ku gjendet: pjesa ''Fshirja e sigurt''.'),
  ('ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, 'en', 'What must happen to the external hard drive before it is handed over for reuse?', 'An employee has an external drive with training videos and internal documents. The organisation decides to replace it with a new one. The employee still keeps the old drive at home.', 'Normal deletion is not enough; secure erasure is required, with encryption as the second layer. Find this: the ''Secure Deletion'' section.'),
  ('ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, 'mk', 'Што мора да се случи со надворешниот хард диск пред да се предаде за понатамошна употреба?', 'Еден вработен има надворешен диск со видеа за обуката и внатрешни документи. Организацијата решава да го замени со нов. Стариот диск сè уште го чува вработениот дома.', 'Обичното бришење не е доволно; потребно е безбедно бришење, а шифрирањето останува како втора заштита. Каде се наоѓа: делот „Безбедно бришење“.'),
  ('c45c0b74-54a9-5617-a236-3d12a7fdcfe5'::uuid, 'sq', 'Është e vërtetë se fshirja e zakonshme e një skedari e bën të dhënën të pakuptueshme në disk.', 'Një punonjës pret se pas fshirjes së skedarit, askush nuk mund ta rigjejë atë.', 'Fshirja heq vetëm vendin në tabelë; bitet mbeten në disk. Ku gjendet: pjesa ''Fshirja e sigurt''.'),
  ('c45c0b74-54a9-5617-a236-3d12a7fdcfe5'::uuid, 'en', 'It is true that ordinary file deletion makes the data unintelligible on the disk.', 'An employee assumes that after the file is deleted, nobody can recover it.', 'Deletion removes only the directory entry; the bits stay on the disk. Find this: the ''Secure Deletion'' section.'),
  ('c45c0b74-54a9-5617-a236-3d12a7fdcfe5'::uuid, 'mk', 'Точно е дека обичното бришење на датотеката ја прави податокот неразбирлив на дискот.', 'Еден вработен претпоставува дека по бришењето на датотеката, никој не може да ја врати.', 'Бришењето го отстранува само ставката; битовите остануваат на дискот. Каде се наоѓа: делот „Безбедно бришење“.'),
  ('822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, 'sq', 'Pse kriptimi vazhdon të mbrojë të dhënat edhe pasi pajisja është humbur?', 'Një telefon me fjalëkalim të fortë dhe çelësin e ruajtur në dikë tjetër humbet në një trotuar.', 'Pa çelësin e kriptimit, të dhëna nuk lexohet kudo. Ku gjendet: pjesa ''Kriptimi i skedarëve''.'),
  ('822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, 'en', 'Why does encryption keep protecting data even after the device is lost?', 'A phone with a strong passphrase, whose key is stored by someone else, is lost on a pavement.', 'Without the encryption key, the data cannot be read anywhere. Find this: the ''File Encryption'' section.'),
  ('822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, 'mk', 'Зошто шифрирањето продолжува да штити податоците дури и по изгубениот уред?', 'Телефон со јака лозинка, чиј клуч го чува некој друг, се изгуби на тротоарот.', 'Без клучот за шифрирање, податоците не може да се читаат никаде. Каде се наоѓа: делот „Шифрирање на датотеките“.'),
  ('4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, 'sq', 'Cili është hapi i parë i saktë kur një laptop personal i punës është raportuar i humbur?', 'Një punonjës vëren se nuk e gjen laptop-in që e kishte lënë në zyrë. E sheh mesazhin “Ne e gjetëm pajisjen tuaj, identifikohuni për ta rimarrur”.', 'Çaktivizimi nga distanca vjen i pari. Ku gjendet: te ''Çfarë bëhet menjëherë''.'),
  ('4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, 'en', 'What is the correct first step when an employee laptop is reported lost?', 'An employee realises the laptop left at the office is missing. They also see a message: “We found your device, sign in to retrieve it”.', 'Remote disabling comes first. Find this: in ''What to do immediately''.'),
  ('4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, 'mk', 'Кој е првиот точен чекор кога лаптоп на вработен е пријавен како изгубен?', 'Еден вработен забележува дека го нема лаптопот оставен во канцеларијата. Го гледа и пораката „Го најдовме вашиот уред, најавете се за да го преземете“.', 'Оневозможувањето оддалечено доаѓа прво. Каде се наоѓа: во „Што да се прави веднаш“.'),
  ('b644b77f-c637-50dc-9372-c252038af0a7'::uuid, 'sq', 'Cilit informacione mund t''i përdorë sulmuesi nga një mesazh phishing që imitoon gjetjen e pajisjes?', 'Mesazhi kërkon emrin e punonjësit, ID-në e punës dhe të dhëna kartele; faqja që hapet ngjan krejt e vërtetë.', 'Të dhënat mbledhura shërbejnë për maskim. Ku gjendet: te ''Mesazhi mashtrues''.'),
  ('b644b77f-c637-50dc-9372-c252038af0a7'::uuid, 'en', 'Which information can an attacker use from a phishing message imitating a found device?', 'The message asks for the employee name, work ID and card details; the opened page looks completely genuine.', 'The collected details support impersonation. Find this: in ''The fake message''.'),
  ('b644b77f-c637-50dc-9372-c252038af0a7'::uuid, 'mk', 'Кој информации може да ги користи нападувачот од phishing порака што го имитира пронајдувањето уред?', 'Пораката бара име на вработениот, работна бројка и податоци од картичката; отворената страница изгледа целосно автентична.', 'Собраните податоци служат за прикривање. Каде се наоѓа: во „Лажната порака“.'),
  ('f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, 'sq', 'Nëse laptop-i nuk është i enkriptuar dhe mund të hyjë dikush në të, cili është rreziku më i madh?', 'Laptop-i ka një disk pa kriptografim të plotë. Është i lidhur me rrjetin e ndërmarrjes dhe punonjësi ka sesione të hapura për sistemin e kontabilitetit dhe postën elektronike.', 'Pa enkriptim, sesionet mbeten të hapura. Ku gjendet: te ''Shembull praktik''.'),
  ('f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, 'en', 'If the laptop is not encrypted and someone can log in, what is the biggest risk?', 'The laptop has a disk without full encryption. It is connected to the corporate network and the employee has open sessions for the accounting system and email.', 'Without encryption, the sessions stay open. Find this: in ''Practical example''.'),
  ('f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, 'mk', 'Ако лаптопот не е шифриран и некој може да се најави, кој е најголемиот ризик?', 'Лаптопот има диск без целосно шифрирање. Тој е поврзан со корпоративната мрежа и вработениот има отворени сесии за сметководствениот систем и е-поштата.', 'Без шифрирање, сесиите остануваат отворени. Каде се наоѓа: во „Практичен пример“.'),
  ('43c1c307-3022-5fb0-a7bc-7f8357c4d383'::uuid, 'sq', 'Një mesazh që kërkon identifikim për të gjetur një pajisje të humbur duhet gjithmonë të hapet nga lidhja në mesazh.', 'IT dërgon një njoftim se një pajisje u gjet në një zyrë tjetër dhe kërkon konfirmim të identitetit.', 'Lidhja verifikohet nga faqja kryesore. Ku gjendet: te ''Mesazhi mashtrues''.'),
  ('43c1c307-3022-5fb0-a7bc-7f8357c4d383'::uuid, 'en', 'A message asking you to sign in to recover a lost device should always be opened through the link in the message.', 'IT sends a notice that a device was found in another office and asks for identity confirmation.', 'The link is verified from the homepage. Find this: in ''The fake message''.'),
  ('43c1c307-3022-5fb0-a7bc-7f8357c4d383'::uuid, 'mk', 'Порака што бара најава за да се најде изгубен уред секогаш треба да се отвори преку линкот во пораката.', 'ИТ испраќа известување дека уредот е пронајден во друга канцеларија и бара потврда на идентитетот.', 'Линкот се проверува од почетната страница. Каде се наоѓа: во „Лажната порака“.'),
  ('66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, 'sq', 'Çfarë duhet bërë me të dhënat e kartelës që mund të jenë ruajtur në një pajisje të humbur?', 'Punonjësi kishte të dhëna kartele të ruajtura në shfletues për pagesa të ndryshme dhe disa i ka shkruar në një skedar teksti.', 'Të dhënat e kartelës bllokohen menjëherë. Ku gjendet: te ''Çfarë bëhet menjëherë''.'),
  ('66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, 'en', 'What should be done with card details that may be stored on a lost device?', 'The employee had card details saved in the browser for various sites and had written some in a text file.', 'Card details are blocked immediately. Find this: in ''What to do immediately''.'),
  ('66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, 'mk', 'Што треба да се стори со податоците од картичката што можат да се чуваат на изгубен уред?', 'Вработениот имаше податоци од картичка зачувани во прелистувачот за различни сајтови и некои ги запишал во текстуален документ.', 'Податоците од картичка се блокираат веднаш. Каде се наоѓа: во „Што да се прави веднаш“.'),
  ('2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, 'sq', 'Cila është ndryshimi kryesor mes kërcënimit të rastësishëm dhe atij të qëllimshëm nga brenda?', 'Një punonjës shtypi te “Gmail” një dokument me listën e pagave, duke menduar se është adresa e grupit. Mesazhi shkruhet me emrin e grupit, por merr në një adresë personale jashtë organizatës.', 'Qëllimi e dallon rastësishmen nga qëllimshmi. Ku gjendet: te ''Dy lloje kërcënimesh nga brenda''.'),
  ('2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, 'en', 'What is the main difference between an accidental and an intentional insider threat?', 'An employee typed a document with the payroll list into “Gmail”, thinking it was the group address. The message was written to the group name, but went to a personal address outside the organisation.', 'Intent separates accidental from intentional. Find this: in ''Two kinds of insider threats''.'),
  ('2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, 'mk', 'Која е главната разлика меѓу случајната и намерната внатрешна закана?', 'Еден вработен напиша документ со платна листа во „Gmail“, мислејќи дека е адресата на групата. Пораката е напишана со името на групата, но отиде на лична адреса надвор од организацијата.', 'Намерата го разликува случајниот од намерниот. Каде се наоѓа: во „Два вида внатрешни закани“.'),
  ('a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, 'sq', 'Cili janë shenja paralajmëruese që një punonjës mund të po ngarkojë të dhëna jashtë organizatës?', 'Gjatë tre javëve të fundit, një punonjës ka shkarkuar mbi treqind dokumente nga një dosje që nuk i përkon punës së tij.', 'Shenjat tregojnë devijim nga përdorimi normal. Ku gjendet: te ''Shenjat paralajmëruese''.'),
  ('a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, 'en', 'Which are warning signs that an employee may be moving data outside the organisation?', 'During the last three weeks, an employee has downloaded more than three hundred documents from a folder that does not match their work.', 'The signs show a deviation from normal use. Find this: in ''Warning signs''.'),
  ('a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, 'mk', 'Кои се знаци за предупредување дека вработенот може да пренесува податоци надвор од организацијата?', 'Во последните три недели, еден вработен презема повеќе од триста документи од папка што не одговара на неговата работа.', 'Знаците покажуваат отстапка од нормалната употреба. Каде се наоѓа: во „Знаци за предупредување“.'),
  ('f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, 'sq', 'Si duhet vepruar me një raport për shkarkim të çmendur të dokumenteve nga një punonjës?', 'Një sistemi i sigurimit raporton një shkarkim masiv nga një dosje e klientëve. Punonjësi thotë se po bënte “copa pune për një kolegë”.', 'Faktet vjenë para çdo ndërhyrjeje. Ku gjendet: te ''Shenjat paralajmëruese''.'),
  ('f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, 'en', 'How should a report about unusual document downloads by an employee be handled?', 'The security system reports a mass download from a client folder. The employee says they were “copying work for a colleague”.', 'Facts come before any intervention. Find this: in ''Warning signs''.'),
  ('f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, 'mk', 'Како треба да се постапи со известувањето за необично подигнување документи од страна на вработенот?', 'Системот за безбедност го пријавува масовното подигнување од папка на клиент. Вработениот вели дека правел „копија за колега“.', 'Фактите доаѓаат пред секоја интервенција. Каде се наоѓа: во „Знаци за предупредување“.'),
  ('739065d2-f261-5f37-bbf1-fe4ab00f2603'::uuid, 'sq', 'Mbikëqirja e vazhdueshme në çdo hap të punës së një punonjësi është e domosdoshme për sigurinë.', 'Menaxhmenti propozon që çdo punonjës të ketë regjistrim të vazhdueshëm të ekranit dhe çdo klik të regjistrohet për kontroll.', 'Kontrolli i qëllimit mjafton. Ku gjendet: te ''Kontrollet e përshtatshme''.'),
  ('739065d2-f261-5f37-bbf1-fe4ab00f2603'::uuid, 'en', 'Continuous monitoring of every step of an employee’s work is necessary for security.', 'Management proposes that every employee have continuous screen recording and every click logged for review.', 'Purpose-based control is enough. Find this: in ''Proportionate controls''.'),
  ('739065d2-f261-5f37-bbf1-fe4ab00f2603'::uuid, 'mk', 'Постојаното следење на секој чекор на работата на вработениот е неопходно за безбедноста.', 'Менаџментот предлага секој вработен да има постојано снимање на екранот и секој клик да се запишува за преглед.', 'Контролата по намера е доволна. Каде се наоѓа: во „Соодветни контроли“.'),
  ('a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, 'sq', 'Çfarë duhet të ofrojë organizata për një punonjës që duhet të punojë me material sensitive jashtë zyrës?', 'Një specialist i financës duhet të diskutojë një raport me klientin jashtë zyrës dhe nuk ka pajisje të sigurt.', 'Siguria ofron mjetin e sigurt. Ku gjendet: te ''Kontrollet e përshtatshme''.'),
  ('a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, 'en', 'What should the organisation provide for an employee who needs to work with sensitive material outside the office?', 'A finance specialist needs to discuss a report with a client outside the office and has no secure device.', 'Security provides the secure means. Find this: in ''Proportionate controls''.'),
  ('a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, 'mk', 'Што треба да му обезбеди организацијата на вработен кој мора да работи со чувствителен материјал надвор од канцеларијата?', 'Специалист за финансии треба да разговара за извештај со клиент надвор од канцеларијата и нема безбеден уред.', 'Безбедноста го обезбедува сигурното средство. Каде се наоѓа: во „Соодветни контроли“.'),
  ('d33f5872-153a-58f3-990f-599994af9865'::uuid, 'sq', 'Cili është rregulli i artë për backup-et kundër ransomware-it?', 'Një organizatë ka një server backup-u i vetëm, i lidhur me të njëjtin rrjet punës dhe i kryer njëherë në muaj pa asnjë provë të rikuperimit.', 'Tri kopje, tri vende të ndryshme. Ku gjendet: te ''Ransomware-i dhe backup-et''.'),
  ('d33f5872-153a-58f3-990f-599994af9865'::uuid, 'en', 'What is the golden rule for backups against ransomware?', 'An organisation has a single backup server, connected to the same work network, with a monthly job and no restore test.', 'Three copies, three different places. Find this: in ''Ransomware and backups''.'),
  ('d33f5872-153a-58f3-990f-599994af9865'::uuid, 'mk', 'Кој е златното правило за backup-ите против ransomware?', 'Една организација има само еден backup сервер, поврзан со истата работна мрежа и месечно извршување без никаков тест за враќање.', 'Три копии, три различни места. Каде се наоѓа: во „Ransomware и backup-и“.'),
  ('04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, 'sq', 'Cila masa fizike ndihmojnë në zyrë për të ulur rrezikun e qasjes së paautorizuar?', 'Në një zyrë të përbashkët, kabllot e rrjetit shtrihen nëpër tavolinë, ndërsa letrat me kredenciale janë në kutinë e nxënësit.', 'Kabllot dhe ekrani janë pika e parë. Ku gjendet: te ''Siguria fizike fillon në kabllo''.'),
  ('04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, 'en', 'Which physical measures help in the office to reduce the risk of unauthorised access?', 'In a shared office, network cables run across the tables, while letters with credentials sit in a drawer.', 'Cables and the screen come first. Find this: in ''Physical security starts with the cable''.'),
  ('04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, 'mk', 'Кои физички мерки помагаат во канцеларијата за да ја намалат ризикот од неовластен пристап?', 'Во заедничка канцеларија, мрежните кабли минат низ масите, а писмата со податоци за најава лежат во фиока.', 'Каблите и екранот се на прво место. Каде се наоѓа: во „Физичката безбедност започнува со кабелот“.'),
  ('6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, 'sq', 'Çfarë duhet bërë i pari pas zbulimit se një server është infektuar nga ransomware-i?', 'Mëngjesi një punonjëse gjen një njoftim se disa skedarë janë kodifikuar dhe kërkohet pagesë. Ajo njofton ekipin dhe pyet çfarë të bëjë.', 'Ndërprerja e rrjetit ndërpret përhapjen. Ku gjendet: te ''Hapat e parë pas incidentit''.'),
  ('6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, 'en', 'What must be done first after discovering that a server is infected with ransomware?', 'In the morning an employee finds a notice that several files are encrypted and a payment is demanded. She notifies the team and asks what to do.', 'Disconnecting the network stops the spread. Find this: in ''First steps after an incident''.'),
  ('6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, 'mk', 'Што треба да се стори прво по откривањето дека серверот е заразен со ransomware?', 'Наутро една вработена наоѓа известување дека неколку датотеки се шифрирани и се бара платa. Та известува екипот и праша што да прави.', 'Прекинувањето на мрежата го запри ширењето. Каде се наоѓа: во „Први чекори по инцидентот“.'),
  ('c0c62500-0490-5f3c-941a-782ce393fdae'::uuid, 'sq', 'Një backup që nuk është provuar të rikuperimit nuk konsiderohet backup i vlefshëm.', 'Ekipi ka backup-et të konfiguruar dhe të planifikuara, por nuk ka kryer asnjë provë rikuperimi që nga viti i kaluar.', 'Vetëm prova e rikuperimit e vërteton. Ku gjendet: te ''Ransomware-i dhe backup-et''.'),
  ('c0c62500-0490-5f3c-941a-782ce393fdae'::uuid, 'en', 'A backup that has never been restore-tested is not considered a valid backup.', 'The team has backups configured and scheduled, but has run no restore test since last year.', 'Only the restore test proves it. Find this: in ''Ransomware and backups''.'),
  ('c0c62500-0490-5f3c-941a-782ce393fdae'::uuid, 'mk', 'Backup што никогаш не е тестиран за враќање не се смета за валиден backup.', 'Екипот има backup-и поставени и закажани, но не е извршил ниту еден тест за враќање од минатата година.', 'Само тестот за враќање го докажува. Каде се наоѓа: во „Ransomware и backup-и“.'),
  ('094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, 'sq', 'Gjatë një incidenti, çfarë nuk duhet bërë me pajisjet dhe skedarët e dyshuar?', 'Një punonjës dëshiron të fshijë disa skedarë të dyshuar dhe të rivendosë laptop-in vetë para se të arrijë ekipi i IT.', 'Provet duhet ruajtur për analizë. Ku gjendet: te ''Hapat e parë pas incidentit''.'),
  ('094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, 'en', 'During an incident, what should not be done with the suspect devices and files?', 'An employee wants to delete some suspect files and reinstall the laptop himself before the IT team arrives.', 'Evidence must be preserved for analysis. Find this: in ''First steps after an incident''.'),
  ('094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, 'mk', 'За време на инцидент, што не треба да се прави со сомнежните уреди и датотеки?', 'Еден вработен сака да избрише неколку сомнежни датотеки и сам да го преинсталира лаптопот пред да пристигне ИТ тимот.', 'Доказите треба да се зачуваат за анализа. Каде се наоѓа: во „Први чекори по инцидентот“.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- --------------------------------------------------------------- quiz_options
insert into public.quiz_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('a37aa954-2649-5f8e-b130-f8b19027feef'::uuid, 'b820c0c6-440c-55de-a6b9-bfb1dd475909'::uuid, true, 1),
  ('fe6842da-ee0c-57a9-9167-c046ad2e9e2f'::uuid, 'b820c0c6-440c-55de-a6b9-bfb1dd475909'::uuid, false, 2),
  ('46cff619-1586-5f2c-9e82-c82f89c44aa2'::uuid, 'b820c0c6-440c-55de-a6b9-bfb1dd475909'::uuid, false, 3),
  ('c97c52ce-2367-5c5f-b560-af281ec7fc48'::uuid, '897ef283-9cd7-569c-8af7-758bd978f970'::uuid, true, 1),
  ('07afa974-bcdc-5269-8aa0-a972e004344e'::uuid, '897ef283-9cd7-569c-8af7-758bd978f970'::uuid, true, 2),
  ('af6aa2aa-d594-50fe-b1d8-c0000c2ae555'::uuid, '897ef283-9cd7-569c-8af7-758bd978f970'::uuid, false, 3),
  ('fc3924cc-18d6-59ea-9b53-24058db93d05'::uuid, '897ef283-9cd7-569c-8af7-758bd978f970'::uuid, true, 4),
  ('ba117474-1042-5ffb-9480-f9c265fbcd18'::uuid, '6901b5e2-51e5-5128-98a3-738fcdbc4b31'::uuid, false, 1),
  ('74bef440-a68e-5047-9025-1827eebe9ec3'::uuid, '6901b5e2-51e5-5128-98a3-738fcdbc4b31'::uuid, true, 2),
  ('bbf08b6a-5a30-5463-baca-5e9051c148c3'::uuid, '6901b5e2-51e5-5128-98a3-738fcdbc4b31'::uuid, false, 3),
  ('fbddde9a-6523-50f9-8274-f3ff81433dd0'::uuid, 'a83aebc8-073c-53ba-9106-8e7df1d954a1'::uuid, false, 1),
  ('140b59a8-a6b0-5393-b5f8-32be6dd9d96a'::uuid, 'a83aebc8-073c-53ba-9106-8e7df1d954a1'::uuid, true, 2),
  ('bd7392cf-744f-5ca9-9dd9-06a3538baab2'::uuid, '70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, true, 1),
  ('541cc2f3-d5ef-56cf-9c53-bde7bfe6bfc4'::uuid, '70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, true, 2),
  ('b7502706-4458-5c0f-a2a5-3da01f48f4b8'::uuid, '70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, false, 3),
  ('837b6810-3927-5954-91e5-45b37f9ab6f6'::uuid, '70a2bf74-4e16-53ff-bf95-4be0ab45a522'::uuid, false, 4),
  ('d4a540e8-a2df-58af-a77f-f04ee2b1826a'::uuid, 'f0aef2c2-c028-52a5-bcac-2a88b0c4c826'::uuid, true, 1),
  ('5c8dd585-e94e-56b5-80a6-ff1191900c95'::uuid, 'f0aef2c2-c028-52a5-bcac-2a88b0c4c826'::uuid, false, 2),
  ('a728faf5-95e7-52fe-963e-9e85d4943673'::uuid, 'f0aef2c2-c028-52a5-bcac-2a88b0c4c826'::uuid, false, 3),
  ('164421dc-afe2-5393-9b0d-fb23e332de9a'::uuid, '88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, true, 1),
  ('1c9b4471-53ae-5361-a8ed-e04629a7ae86'::uuid, '88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, true, 2),
  ('4e9fa8ab-b53b-5f4f-a726-fabeeebb58df'::uuid, '88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, false, 3),
  ('104846d3-4bfc-5254-84b2-434c3c5876e9'::uuid, '88c7ac6d-7222-587c-86bb-9d3dc3aa8b1d'::uuid, false, 4),
  ('6601cd41-5c51-50d4-bb7c-7fc2f7cba9b2'::uuid, '75659a2c-6b26-56a4-bd2d-5de9d2f818c6'::uuid, false, 1),
  ('dcb73010-7d7f-5332-8138-7ca170ae150d'::uuid, '75659a2c-6b26-56a4-bd2d-5de9d2f818c6'::uuid, false, 2),
  ('49d4a0f9-dade-5fc9-a6af-4d3ea4fd3518'::uuid, '75659a2c-6b26-56a4-bd2d-5de9d2f818c6'::uuid, true, 3),
  ('fc2f56ca-0730-50ea-bd6c-69a8cc6d6524'::uuid, 'b6a67735-119a-50de-834b-fb13cbcb1833'::uuid, false, 1),
  ('b1ccfb04-e15b-5bb7-ba59-2df66c561890'::uuid, 'b6a67735-119a-50de-834b-fb13cbcb1833'::uuid, true, 2),
  ('cb013e76-5879-543b-a207-fdb4aaa72d18'::uuid, '1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, true, 1),
  ('6dfcf11d-99b6-58a7-a8d5-b20913ee78d0'::uuid, '1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, true, 2),
  ('2d20fd55-c488-5e33-ac3e-154635aa56a3'::uuid, '1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, false, 3),
  ('72a2e363-59dd-55a5-a170-9ba9e17ece0a'::uuid, '1e4d1646-c216-5e17-9086-3d6307592de9'::uuid, false, 4),
  ('f2e5c949-a2aa-5d4a-8344-a2f227bb4cc3'::uuid, '8c335e42-4ec9-59ed-b2bb-f43a54d02167'::uuid, false, 1),
  ('8de6e772-b1df-5f7e-a2c4-15aacfc2c744'::uuid, '8c335e42-4ec9-59ed-b2bb-f43a54d02167'::uuid, true, 2),
  ('fb1333b8-91ff-5c00-830f-7dc425545b86'::uuid, '8c335e42-4ec9-59ed-b2bb-f43a54d02167'::uuid, false, 3),
  ('ae008fa1-5791-53f0-8195-2a58ab1d23de'::uuid, '4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, true, 1),
  ('070c2791-a9f2-5663-828f-5d7589d2a339'::uuid, '4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, true, 2),
  ('712ebd98-f234-50cf-90c9-260f64d4ec7a'::uuid, '4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, false, 3),
  ('3367a208-f5c3-5502-96a6-27aeaf76335a'::uuid, '4fa4804d-d11d-5760-901c-b3d45d8ff00e'::uuid, false, 4),
  ('f2726d88-102a-5a1d-a404-ef5d7d1b4e7e'::uuid, '5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, true, 1),
  ('bb5aec06-b923-5680-b17d-47a41fad639c'::uuid, '5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, false, 2),
  ('53178e42-0fed-552c-a70c-e463ab50a0b5'::uuid, '5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, false, 3),
  ('40d37567-4927-514e-b5d8-067d4e385d60'::uuid, '5fe319ae-9d8e-5e0f-9c9a-6e02ba457cf9'::uuid, false, 4),
  ('30608734-1bb3-579e-add1-aeae83cd3cc9'::uuid, '3586101b-88af-53f7-9da3-859110627c84'::uuid, true, 1),
  ('3770c758-e2ca-5385-b2b1-34af88da1a73'::uuid, '3586101b-88af-53f7-9da3-859110627c84'::uuid, false, 2),
  ('c18bafa3-42ae-59e0-9fd7-c7b4c0b8c4d5'::uuid, '9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, true, 1),
  ('18167aa2-0904-56b2-8943-50f270505591'::uuid, '9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, true, 2),
  ('bc663fc4-9670-519d-b254-180a17095f97'::uuid, '9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, false, 3),
  ('34329533-8a74-569f-9fc6-e2f0580c055e'::uuid, '9e25333d-1aae-5b26-89d8-2013dc1ea757'::uuid, false, 4),
  ('d985ab28-31e1-53d1-833a-422b71deb8cf'::uuid, '09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, true, 1),
  ('c242ded7-7836-586d-98b5-c4012d711d28'::uuid, '09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, false, 2),
  ('384f7c24-917b-5bda-8a10-f587f5cc5791'::uuid, '09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, false, 3),
  ('f182b673-58c8-554f-875b-b844b516c213'::uuid, '09b3152a-568a-5dfc-828c-bf6bce3e17e0'::uuid, false, 4),
  ('ce788dae-92b1-5f2b-8a95-e85732be4fc2'::uuid, '82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, true, 1),
  ('67ae709f-d5fc-5bfc-9fa2-21f21a7e60ad'::uuid, '82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, true, 2),
  ('ddfc1f76-7740-5c9f-8686-ce05a8166a00'::uuid, '82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, false, 3),
  ('382c11b7-566d-5068-aa55-88932952265d'::uuid, '82e6288c-c02c-573c-b0e7-88336e51211a'::uuid, false, 4),
  ('2b008522-46c7-5712-a55e-bab70e8f8476'::uuid, 'f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, true, 1),
  ('bfe07cb2-5c8e-5649-9708-b816a8f08068'::uuid, 'f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, false, 2),
  ('42d4d0fe-a11b-5f9e-96ad-889cf9293dd6'::uuid, 'f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, false, 3),
  ('2dafd380-cdca-52fd-8741-9645c1e5b2da'::uuid, 'f3adf0b4-c93d-5a2b-afbb-67a8eaa3414e'::uuid, false, 4),
  ('ed28e08d-9b61-52d7-afa2-891bee1a37d9'::uuid, '19407099-84cc-5425-8a1e-39cb28c86514'::uuid, false, 1),
  ('c3d14b28-f608-5041-abcc-b66574bdcceb'::uuid, '19407099-84cc-5425-8a1e-39cb28c86514'::uuid, true, 2),
  ('443dce4e-4c18-516e-9743-2fadfeaf6201'::uuid, 'f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, true, 1),
  ('669157b3-a4cb-51c8-b0dd-dd532624a397'::uuid, 'f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, false, 2),
  ('c1b6005c-37d5-576a-b5ee-43795b445a24'::uuid, 'f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, false, 3),
  ('fe87a8a5-e157-5acd-b3c2-bc63199ee6fc'::uuid, 'f5e674c6-8a78-5cff-a834-9180d78e343d'::uuid, false, 4),
  ('69841329-5134-50ca-9bbf-cb6a2b9dbfa7'::uuid, '2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, true, 1),
  ('df34b650-96c8-59cf-ba80-f4461c0e3956'::uuid, '2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, false, 2),
  ('e7991bcd-8c61-5c9c-ab33-17434c00bfc1'::uuid, '2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, false, 3),
  ('0f77d518-f658-50af-b20a-165f14172176'::uuid, '2b4c24b8-35ff-5ecc-8dd3-dd2a991a1601'::uuid, false, 4),
  ('ac9b9761-dd6c-52fa-adb9-192b7cef03ad'::uuid, '32c41161-3e38-5f77-848d-426a5c316a46'::uuid, true, 1),
  ('52c4eda0-69aa-5465-b8f6-bd2d48b431ea'::uuid, '32c41161-3e38-5f77-848d-426a5c316a46'::uuid, true, 2),
  ('e023d1de-5c3d-59f6-906f-19af2626ed02'::uuid, '32c41161-3e38-5f77-848d-426a5c316a46'::uuid, true, 3),
  ('fed37710-54d2-5f31-908b-2cb0c047f12c'::uuid, '32c41161-3e38-5f77-848d-426a5c316a46'::uuid, false, 4),
  ('e10da45f-b4e6-5485-a5e7-3a35b14c77c0'::uuid, '5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, true, 1),
  ('5cbe4f76-1a55-5980-a8cd-74dd8947335e'::uuid, '5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, false, 2),
  ('719eff44-4b22-55cd-ac72-6d06ba3a9845'::uuid, '5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, false, 3),
  ('97d5d849-8a34-51b8-ac82-36c66ee2ccec'::uuid, '5bca68ad-d8a7-5707-ad74-3e42d8f62cc8'::uuid, false, 4),
  ('5f6e6e59-af92-5354-8cce-77d9e607a7e1'::uuid, '8f86d212-745a-57f6-969f-907f4c4d27a9'::uuid, false, 1),
  ('031d8630-f0eb-5f49-bc52-24eabf25cefe'::uuid, '8f86d212-745a-57f6-969f-907f4c4d27a9'::uuid, true, 2),
  ('4ce322c7-b9d1-570f-8231-8468ec8a5fef'::uuid, '514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, true, 1),
  ('1189a0b5-30f0-570c-b6db-d71465724d19'::uuid, '514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, true, 2),
  ('80901db7-1007-5e21-a606-fc60e5fe518c'::uuid, '514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, true, 3),
  ('efbba7c7-602f-59a8-b327-aee223cf326f'::uuid, '514ee0cd-b32a-54a4-bb14-087d42514b7c'::uuid, false, 4),
  ('b92ba8fe-37cc-584f-bc02-c90ef1b515e7'::uuid, '6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, true, 1),
  ('8c3d6cf1-1e2b-569d-9c68-86f0a9d781b7'::uuid, '6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, false, 2),
  ('b40e4ecc-d1dd-5966-b8fe-221dc1efb4a8'::uuid, '6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, false, 3),
  ('c7a6676a-6f5c-505a-89c6-5889b07b3d35'::uuid, '6e034db1-740a-5068-8e09-bf11ddd4a270'::uuid, false, 4),
  ('f4c4ed2f-e675-5a48-96d6-5ee2aca07a34'::uuid, 'dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, true, 1),
  ('3c1f21fb-9369-5ee9-b37d-08e2d9514c3d'::uuid, 'dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, true, 2),
  ('45e352e1-565f-55ef-bdc6-6a0a512a42f3'::uuid, 'dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, true, 3),
  ('933ea2bf-9079-56ba-a785-7e351b87a362'::uuid, 'dd8449c4-22c5-57a4-9a63-41bcb94b3e99'::uuid, false, 4),
  ('847b19c6-58fe-52fd-be7d-8eddf1a09e23'::uuid, '77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, true, 1),
  ('d414c21d-b9bc-59bc-94ed-fd7673ddc8aa'::uuid, '77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, false, 2),
  ('b1a05737-c5c3-5b07-90f5-edebdcd5c805'::uuid, '77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, false, 3),
  ('5c200121-5d23-52f1-927c-a9c193e55edc'::uuid, '77e45a33-d941-5114-ae3c-64b8df40e9e7'::uuid, false, 4),
  ('d0ac2207-b965-5b1e-96eb-c830bb98457b'::uuid, '3199bffe-7e46-5e79-a7dd-bd82b2555a38'::uuid, true, 1),
  ('a2a07c6e-baf9-59e0-9ee8-11ff2996ff1b'::uuid, '3199bffe-7e46-5e79-a7dd-bd82b2555a38'::uuid, false, 2),
  ('71178c00-1444-5717-b0db-c21913d48bc6'::uuid, '2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, true, 1),
  ('d75100fb-a2a8-53b6-9405-6e465c444687'::uuid, '2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, false, 2),
  ('1bbea822-48c5-5d6f-9ff4-bff2cd22dbb9'::uuid, '2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, false, 3),
  ('d0ea7c86-55cf-593a-ba9d-431e7281c1b5'::uuid, '2f79b21c-b26b-53e3-be5e-45277594ac72'::uuid, false, 4),
  ('0a54054d-16c6-52f9-8aab-99b8278e7375'::uuid, 'c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, true, 1),
  ('2413b9de-c48d-57da-9d9b-d402ac12a3c6'::uuid, 'c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, false, 2),
  ('867fc580-c010-5532-943f-c0346533b8b7'::uuid, 'c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, false, 3),
  ('2ee26679-c957-5a44-b9c5-10b24e35d7e9'::uuid, 'c0f01644-3e2a-588c-bf29-1c96303f6345'::uuid, false, 4),
  ('5cb95585-7472-5065-ba0f-d6fe6128ef69'::uuid, 'bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, true, 1),
  ('1fd64f04-7cd3-501b-af35-6f7f7b8e9c84'::uuid, 'bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, true, 2),
  ('3055c1cd-454d-581f-bf41-dbc325a38e95'::uuid, 'bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, true, 3),
  ('076f3527-023f-5fe8-8250-7f7aacd0d89d'::uuid, 'bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, false, 4),
  ('322c46cc-1ea6-5daa-a37e-94663b9cbc10'::uuid, 'bca9265f-5add-5a46-8e09-1c9841744b72'::uuid, false, 5),
  ('0ab6c02d-d785-50ea-aec7-2a68be247341'::uuid, 'dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, true, 1),
  ('b17a3c84-61e1-55a2-9c6a-ecdd2c7f20c4'::uuid, 'dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, false, 2),
  ('37950658-bd28-567c-a684-ec1981bdb9ea'::uuid, 'dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, false, 3),
  ('4333d0e2-7114-5187-be5f-423f7dec9ee6'::uuid, 'dce3bce7-8254-5974-abc0-7d64df87ea68'::uuid, false, 4),
  ('1d2961b2-9646-57c7-b593-79f013fba2f4'::uuid, 'e802ca79-5b33-5af5-9008-d9fc6982df93'::uuid, true, 1),
  ('155e9f0d-680d-53b3-9894-53a2b90755d6'::uuid, 'e802ca79-5b33-5af5-9008-d9fc6982df93'::uuid, false, 2),
  ('63ea61e3-bd04-57d0-af86-4445391b1aa8'::uuid, '55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, true, 1),
  ('e437982d-356e-5fd8-93e4-512e4c5082ab'::uuid, '55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, false, 2),
  ('bc7276bc-b588-56fd-932c-c614173a0cc0'::uuid, '55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, false, 3),
  ('979f0311-f56e-52ed-b1e0-4be04894afcd'::uuid, '55cd7917-699e-5ddd-858c-0fbe0e50d3b5'::uuid, false, 4),
  ('7379c392-069d-5204-b416-6debdbf047ff'::uuid, '149c3824-3105-5901-ab0a-154725ce6362'::uuid, true, 1),
  ('3af2a233-d591-5a9d-b864-4779a7d6fb34'::uuid, '149c3824-3105-5901-ab0a-154725ce6362'::uuid, false, 2),
  ('110703e5-26c2-5a6a-9fd6-4b4842ba73ed'::uuid, '149c3824-3105-5901-ab0a-154725ce6362'::uuid, false, 3),
  ('e2939db2-13fa-578e-b182-22bd8c939ac1'::uuid, '149c3824-3105-5901-ab0a-154725ce6362'::uuid, false, 4),
  ('c274873e-adfa-599b-9f1f-7915b9458f9c'::uuid, '62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, true, 1),
  ('ecbe7511-ea56-59c3-8236-b2871824bf41'::uuid, '62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, true, 2),
  ('cbc16699-3f26-5b9d-b50a-8a6d645c7969'::uuid, '62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, true, 3),
  ('121a69da-1ddb-53f6-b799-8d360a5c374b'::uuid, '62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, false, 4),
  ('a78719b4-7119-562c-b4bf-d41a68c6162c'::uuid, '62e73cc5-9329-5e6f-b7cd-6df03e5a8e10'::uuid, false, 5),
  ('33ea1422-1e7e-568c-873a-0a26fe9668c6'::uuid, '246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, true, 1),
  ('4a81d782-5dff-5fd6-8664-733dc1ad4954'::uuid, '246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, false, 2),
  ('0ac836bd-a999-536f-acd9-9593ea33fa18'::uuid, '246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, false, 3),
  ('54ae0285-8f8e-511f-9db2-57004a1eb90a'::uuid, '246d6a6e-67ac-5c27-bbba-8b8a54393d6d'::uuid, false, 4),
  ('e656d591-8fa4-5f4e-a496-57fe3421cb60'::uuid, '181535a4-63e9-54fb-afaf-c038ef1094c2'::uuid, true, 1),
  ('c49a8852-8593-54ba-af1c-a14cfc50a878'::uuid, '181535a4-63e9-54fb-afaf-c038ef1094c2'::uuid, false, 2),
  ('cd2eea0e-ecab-556b-9a86-6742131239f1'::uuid, 'db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, true, 1),
  ('6d74c1f4-7d88-5e33-abdf-c6ba6afb6042'::uuid, 'db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, false, 2),
  ('7f92b4c9-2679-5396-9206-66663cd0bb7e'::uuid, 'db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, false, 3),
  ('9fc3af3c-e8cb-511b-a08c-17283fbebe6d'::uuid, 'db85a1e8-7657-5a0a-944b-990462a13d86'::uuid, false, 4),
  ('d0c84d6a-3aa5-5578-834d-b40d5dd44a8b'::uuid, '8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, true, 1),
  ('712cee1a-c3d7-5a3b-ad96-4301d91b4202'::uuid, '8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, false, 2),
  ('94a77ac6-2515-5998-b5d4-49bbe5b8eb7a'::uuid, '8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, false, 3),
  ('caff05bc-29fe-59a3-a6f1-782bbf7c3d4f'::uuid, '8ec3b10a-728f-5cee-8a75-f376909d9b2e'::uuid, false, 4),
  ('8499cadd-fc87-5a98-b27f-e5afcbc21b24'::uuid, '13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, true, 1),
  ('3c7db480-40f6-56a8-b42a-d30bc17e65f2'::uuid, '13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, true, 2),
  ('db16f624-9eca-5b69-b69f-9d35858d4b96'::uuid, '13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, true, 3),
  ('80d700f9-375e-5025-ba5e-29c162410450'::uuid, '13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, false, 4),
  ('77636990-5518-5996-8c20-30c5d5e37a15'::uuid, '13883e66-925f-5026-8cc6-13de4e86edf7'::uuid, false, 5),
  ('9433b097-c7e6-52e5-aec2-44f63bf6a983'::uuid, 'ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, true, 1),
  ('8292de17-767e-5a18-966c-2532f1d82904'::uuid, 'ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, false, 2),
  ('5de344fa-6664-559b-9f4d-c6308ea808ef'::uuid, 'ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, false, 3),
  ('1cd97ffc-cc1d-5206-98a1-141af762b025'::uuid, 'ffd7bb74-2ca0-5b51-a58c-c461e7776db4'::uuid, false, 4),
  ('8e0e8e8e-2710-57c5-a009-e52b14712e27'::uuid, 'c45c0b74-54a9-5617-a236-3d12a7fdcfe5'::uuid, true, 1),
  ('a83c72c4-b3ff-5910-8685-dbe62717a43c'::uuid, 'c45c0b74-54a9-5617-a236-3d12a7fdcfe5'::uuid, false, 2),
  ('9d9eed58-d23f-5048-ba20-172f24e37e1f'::uuid, '822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, true, 1),
  ('98982dc9-c788-508d-93cd-4d697b1e2e4e'::uuid, '822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, false, 2),
  ('532b17b0-2aad-5d3c-9a5f-59ffbc3843b3'::uuid, '822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, false, 3),
  ('b636b1a0-a69c-5077-9118-5c2717b45218'::uuid, '822675fb-ba18-50cb-a4a5-f5abb36565a8'::uuid, false, 4),
  ('5dd69da8-ee92-5fe4-95d5-beabe6d50c46'::uuid, '4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, true, 1),
  ('a8ac93ac-4eeb-5019-9e61-9d670daa5f9a'::uuid, '4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, false, 2),
  ('4d4a8778-b5df-50ad-8b1a-451a87a1d051'::uuid, '4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, false, 3),
  ('a418329a-d09d-507d-b0d5-e3a5c43c2d39'::uuid, '4a3dedf3-0b6c-5e99-b698-dab9ff66f7b8'::uuid, false, 4),
  ('34089cb0-b1bc-5018-bed8-93ddf8a44d9a'::uuid, 'b644b77f-c637-50dc-9372-c252038af0a7'::uuid, true, 1),
  ('144ef3b4-939c-5df1-bf7f-ac274565e7f5'::uuid, 'b644b77f-c637-50dc-9372-c252038af0a7'::uuid, true, 2),
  ('ef7913ee-1639-5563-8326-1d76894e30c1'::uuid, 'b644b77f-c637-50dc-9372-c252038af0a7'::uuid, true, 3),
  ('a4c6eeab-aae9-5277-a779-1a348fccaf1b'::uuid, 'b644b77f-c637-50dc-9372-c252038af0a7'::uuid, false, 4),
  ('89e87152-1fdb-5c6e-8f71-2f81e0716185'::uuid, 'f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, false, 1),
  ('258e1c31-f648-5a30-a7d1-f3eeb6b4aff2'::uuid, 'f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, true, 2),
  ('69f8c964-f99a-5518-adb9-f76a3fb9a2ab'::uuid, 'f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, false, 3),
  ('a8f39fcf-523c-5d55-b263-82c227940d2d'::uuid, 'f145b190-5eb0-55ee-8173-fa14ab55803d'::uuid, false, 4),
  ('4e0f9f56-b312-50d5-bbc3-c6909aee9249'::uuid, '43c1c307-3022-5fb0-a7bc-7f8357c4d383'::uuid, false, 1),
  ('df193336-5937-50f5-b125-64123e426a4f'::uuid, '43c1c307-3022-5fb0-a7bc-7f8357c4d383'::uuid, true, 2),
  ('554c80a5-0293-5fcf-ac35-afd828d6bfbc'::uuid, '66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, false, 1),
  ('8fec6e62-6782-5a19-83af-335429d4d9cd'::uuid, '66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, true, 2),
  ('705687a0-a765-56a3-ab1e-5f5b41b67138'::uuid, '66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, false, 3),
  ('195b0d57-f3e6-50c9-a4d1-2590c787efc1'::uuid, '66c32ebe-2a96-5947-9cf1-b620be548e40'::uuid, false, 4),
  ('d395d07c-bc23-5702-be1a-5a89cb5005fb'::uuid, '2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, false, 1),
  ('b289f730-18cc-5886-834d-e81fef9afb04'::uuid, '2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, true, 2),
  ('910eddb2-15c4-5ed7-8cc5-8f78e742e1b2'::uuid, '2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, false, 3),
  ('4f0199b6-d5f1-5060-9e73-f59b81dd354d'::uuid, '2a686c03-00ac-5ee7-a81b-3018baf50266'::uuid, false, 4),
  ('6083b496-877b-5c81-9547-11800af54752'::uuid, 'a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, true, 1),
  ('9dc3898d-7670-575e-a22f-500b932081c7'::uuid, 'a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, true, 2),
  ('9c94708d-8828-55a5-8474-f6ba18db2c87'::uuid, 'a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, true, 3),
  ('436688d6-8578-5101-9377-73eeb94dcd54'::uuid, 'a2cc3c84-882b-5131-b508-76fc12bf5153'::uuid, false, 4),
  ('70cc58c6-aade-5b23-a957-c05cff28e308'::uuid, 'f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, false, 1),
  ('6a555306-d3fe-58f5-bb97-b559b94b795b'::uuid, 'f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, true, 2),
  ('1f1609d8-034c-5bd7-b810-c000ad66236a'::uuid, 'f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, false, 3),
  ('236043d9-3f9f-59ab-9b61-1e4932a3df11'::uuid, 'f49be5cc-a986-5952-a6d7-30662dfcff60'::uuid, false, 4),
  ('88d8e112-893b-5681-afdd-7b4dca24b7ab'::uuid, '739065d2-f261-5f37-bbf1-fe4ab00f2603'::uuid, false, 1),
  ('a8c5e5e5-f4d3-5b28-887e-7942d9bf7215'::uuid, '739065d2-f261-5f37-bbf1-fe4ab00f2603'::uuid, true, 2),
  ('bf97c2f0-e7ba-5aa2-ae9a-fe82591ab7db'::uuid, 'a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, false, 1),
  ('a9f4a817-442a-5691-b1f1-c47832a08b89'::uuid, 'a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, true, 2),
  ('fe71b5c3-8980-5a7e-b93e-9bbeb8ddda54'::uuid, 'a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, false, 3),
  ('dbe749c1-a038-5fd6-9831-42c7915eefdf'::uuid, 'a8b5e5e1-f3cf-59b6-99e9-f816403400d6'::uuid, false, 4),
  ('16959825-9b6c-5a78-8f15-c92c5221e0b9'::uuid, 'd33f5872-153a-58f3-990f-599994af9865'::uuid, false, 1),
  ('7a8a5a64-7131-58b9-a133-e6eb168b9f43'::uuid, 'd33f5872-153a-58f3-990f-599994af9865'::uuid, true, 2),
  ('40229b4e-fb0b-5037-ae46-b8105a916a04'::uuid, 'd33f5872-153a-58f3-990f-599994af9865'::uuid, false, 3),
  ('2fd90ece-d5f5-5151-9c43-5c91b4afe68b'::uuid, 'd33f5872-153a-58f3-990f-599994af9865'::uuid, false, 4),
  ('0bb8ea11-3270-5405-aa45-e33fa608f22b'::uuid, '04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, true, 1),
  ('9ff8a2ca-bf64-53b1-82fc-83073c0286ae'::uuid, '04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, true, 2),
  ('1a33a0e9-16ba-53a0-b0a1-fac6945e0648'::uuid, '04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, true, 3),
  ('95dc8935-c1e4-5179-8852-1635aa69e3e8'::uuid, '04d213f5-642b-5e46-a2ef-e9e5703691a0'::uuid, false, 4),
  ('4db15473-90d1-5aab-9c12-913bd581bf73'::uuid, '6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, true, 1),
  ('5fa6cd9e-85bb-539f-be23-ee5e5541a170'::uuid, '6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, false, 2),
  ('dc0ebb4c-35c8-5066-bdd9-1e5e393a0a5f'::uuid, '6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, false, 3),
  ('7ef065b8-0742-53b3-a6c5-2044245a3a78'::uuid, '6d045577-32fd-5117-ba5e-bde5077c0299'::uuid, false, 4),
  ('b19c2c1b-cea2-5871-9a2f-611b609211ac'::uuid, 'c0c62500-0490-5f3c-941a-782ce393fdae'::uuid, true, 1),
  ('2fe7a02d-db54-5dee-923b-67ea1e390cf4'::uuid, 'c0c62500-0490-5f3c-941a-782ce393fdae'::uuid, false, 2),
  ('5dbae7a5-8df5-5c30-a7d3-2f98cc31a29f'::uuid, '094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, false, 1),
  ('e31318bc-b900-5f55-ba7b-b3d0f4eec8a6'::uuid, '094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, true, 2),
  ('26f8000f-3e44-5876-bbad-226c93c36e25'::uuid, '094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, false, 3),
  ('df719c3c-52e8-519c-9b7d-1dddb41c6027'::uuid, '094c8589-94dd-5266-a625-43a8a6d1b3e8'::uuid, false, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- quiz_option_translations
insert into public.quiz_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('a37aa954-2649-5f8e-b130-f8b19027feef'::uuid, 'sq', 'Një version që mbulon një dobësi të njohur dhe e mbyll'),
  ('a37aa954-2649-5f8e-b130-f8b19027feef'::uuid, 'en', 'A release that covers a known weakness and closes it'),
  ('a37aa954-2649-5f8e-b130-f8b19027feef'::uuid, 'mk', 'Верзија што ја покрива познатата слабост и ја затвора'),
  ('fe6842da-ee0c-57a9-9167-c046ad2e9e2f'::uuid, 'sq', 'Një version që shton vetëm funksione të reja si kamera më e mirë'),
  ('fe6842da-ee0c-57a9-9167-c046ad2e9e2f'::uuid, 'en', 'A release that only adds new features such as a better camera'),
  ('fe6842da-ee0c-57a9-9167-c046ad2e9e2f'::uuid, 'mk', 'Верзија што додава само нови можности, како подобра камера'),
  ('46cff619-1586-5f2c-9e82-c82f89c44aa2'::uuid, 'sq', 'Një version që fshihet automatikisht nga prodhuesi'),
  ('46cff619-1586-5f2c-9e82-c82f89c44aa2'::uuid, 'en', 'A release that is hidden automatically by the manufacturer'),
  ('46cff619-1586-5f2c-9e82-c82f89c44aa2'::uuid, 'mk', 'Верзија што автоматски се крие од производителот'),
  ('c97c52ce-2367-5c5f-b560-af281ec7fc48'::uuid, 'sq', 'Sistemi operativ i telefonit dhe i laptopit'),
  ('c97c52ce-2367-5c5f-b560-af281ec7fc48'::uuid, 'en', 'The operating system of the phone and the laptop'),
  ('c97c52ce-2367-5c5f-b560-af281ec7fc48'::uuid, 'mk', 'Оперативниот систем на телефонот и на лаптопот'),
  ('07afa974-bcdc-5269-8aa0-a972e004344e'::uuid, 'sq', 'Shfletuesi dhe programi i email-it'),
  ('07afa974-bcdc-5269-8aa0-a972e004344e'::uuid, 'en', 'The browser and the email application'),
  ('07afa974-bcdc-5269-8aa0-a972e004344e'::uuid, 'mk', 'Прелистувачот и апликацијата за е-пошта'),
  ('af6aa2aa-d594-50fe-b1d8-c0000c2ae555'::uuid, 'sq', 'Vetëm aplikacionet e bankës'),
  ('af6aa2aa-d594-50fe-b1d8-c0000c2ae555'::uuid, 'en', 'Only the banking applications'),
  ('af6aa2aa-d594-50fe-b1d8-c0000c2ae555'::uuid, 'mk', 'Само банкарските апликации'),
  ('fc3924cc-18d6-59ea-9b53-24058db93d05'::uuid, 'sq', 'Routeri dhe firmware-i i tij'),
  ('fc3924cc-18d6-59ea-9b53-24058db93d05'::uuid, 'en', 'The router and its firmware'),
  ('fc3924cc-18d6-59ea-9b53-24058db93d05'::uuid, 'mk', 'Рутерот и неговиот фирмвер'),
  ('ba117474-1042-5ffb-9480-f9c265fbcd18'::uuid, 'sq', 'Të klikojë menjëherë lidhjen para se të skadojë afati'),
  ('ba117474-1042-5ffb-9480-f9c265fbcd18'::uuid, 'en', 'To click the link right away before the deadline expires'),
  ('ba117474-1042-5ffb-9480-f9c265fbcd18'::uuid, 'mk', 'Да го кликне линкот веднаш пред да истече рокот'),
  ('74bef440-a68e-5047-9025-1827eebe9ec3'::uuid, 'sq', 'Të verifikojë njoftimin nga kanali zyrtar i IT-së dhe të përditësojë pajisjen vetë'),
  ('74bef440-a68e-5047-9025-1827eebe9ec3'::uuid, 'en', 'To verify the notice through the official IT channel and update the device herself'),
  ('74bef440-a68e-5047-9025-1827eebe9ec3'::uuid, 'mk', 'Да ја провери известувањето преку официјалниот ИТ канал и самата да го ажурира уредот'),
  ('bbf08b6a-5a30-5463-baca-5e9051c148c3'::uuid, 'sq', 'Ta fshijë mesazhin dhe të presë të kontaktohet dikush'),
  ('bbf08b6a-5a30-5463-baca-5e9051c148c3'::uuid, 'en', 'To delete the message and wait for someone to contact her'),
  ('bbf08b6a-5a30-5463-baca-5e9051c148c3'::uuid, 'mk', 'Да ја избрише пораката и да чека некој да ја контактира'),
  ('fbddde9a-6523-50f9-8274-f3ff81433dd0'::uuid, 'sq', 'E saktë'),
  ('fbddde9a-6523-50f9-8274-f3ff81433dd0'::uuid, 'en', 'True'),
  ('fbddde9a-6523-50f9-8274-f3ff81433dd0'::uuid, 'mk', 'Тачно'),
  ('140b59a8-a6b0-5393-b5f8-32be6dd9d96a'::uuid, 'sq', 'E pasaktë'),
  ('140b59a8-a6b0-5393-b5f8-32be6dd9d96a'::uuid, 'en', 'False'),
  ('140b59a8-a6b0-5393-b5f8-32be6dd9d96a'::uuid, 'mk', 'Неточно'),
  ('bd7392cf-744f-5ca9-9dd9-06a3538baab2'::uuid, 'sq', 'Nëse firmware-i i tij është i përditësuar'),
  ('bd7392cf-744f-5ca9-9dd9-06a3538baab2'::uuid, 'en', 'Whether its firmware is up to date'),
  ('bd7392cf-744f-5ca9-9dd9-06a3538baab2'::uuid, 'mk', 'Дали неговиот фирмвер е ажуриран'),
  ('541cc2f3-d5ef-56cf-9c53-bde7bfe6bfc4'::uuid, 'sq', 'Nëse ka mbetur pa përditësim për muaj të tërë'),
  ('541cc2f3-d5ef-56cf-9c53-bde7bfe6bfc4'::uuid, 'en', 'Whether it has gone a whole month without an update'),
  ('541cc2f3-d5ef-56cf-9c53-bde7bfe6bfc4'::uuid, 'mk', 'Дали останал цел месец без ажурирање'),
  ('b7502706-4458-5c0f-a2a5-3da01f48f4b8'::uuid, 'sq', 'Nëse portat e tij janë të reja'),
  ('b7502706-4458-5c0f-a2a5-3da01f48f4b8'::uuid, 'en', 'Whether its ports are new'),
  ('b7502706-4458-5c0f-a2a5-3da01f48f4b8'::uuid, 'mk', 'Дали неговите портови се нови'),
  ('837b6810-3927-5954-91e5-45b37f9ab6f6'::uuid, 'sq', 'Nëse prodhuesi ka nxjerrë një model të ri'),
  ('837b6810-3927-5954-91e5-45b37f9ab6f6'::uuid, 'en', 'Whether the manufacturer has released a new model'),
  ('837b6810-3927-5954-91e5-45b37f9ab6f6'::uuid, 'mk', 'Дали производителот објави нов модел'),
  ('d4a540e8-a2df-58af-a77f-f04ee2b1826a'::uuid, 'sq', 'Kush e ka bërë: nuk është prodhuesi i sistemit operativ ose kompania që e ka shitur pajisjen'),
  ('d4a540e8-a2df-58af-a77f-f04ee2b1826a'::uuid, 'en', 'Who made it: it is not the maker of the operating system or the company that sold the device'),
  ('d4a540e8-a2df-58af-a77f-f04ee2b1826a'::uuid, 'mk', 'Кој го направил: не е производителот на оперативниот систем или компанијата што го продала уредот'),
  ('5c8dd585-e94e-56b5-80a6-ff1191900c95'::uuid, 'sq', 'Faktë që nuk kushton asnjë para'),
  ('5c8dd585-e94e-56b5-80a6-ff1191900c95'::uuid, 'en', 'The fact that it costs nothing'),
  ('5c8dd585-e94e-56b5-80a6-ff1191900c95'::uuid, 'mk', 'Фактот дека не чини ништо'),
  ('a728faf5-95e7-52fe-963e-9e85d4943673'::uuid, 'sq', 'Faktë që nuk ekziston më në dyqan'),
  ('a728faf5-95e7-52fe-963e-9e85d4943673'::uuid, 'en', 'The fact that it is no longer in the store'),
  ('a728faf5-95e7-52fe-963e-9e85d4943673'::uuid, 'mk', 'Фактот дека повеќе не е во продавницата'),
  ('164421dc-afe2-5393-9b0d-fb23e332de9a'::uuid, 'sq', 'Kërkon leje për kontakte, fotografi ose mikrofon pa nevojë'),
  ('164421dc-afe2-5393-9b0d-fb23e332de9a'::uuid, 'en', 'It asks for contacts, photos or the microphone without any need'),
  ('164421dc-afe2-5393-9b0d-fb23e332de9a'::uuid, 'mk', 'Бара дозволи за контакти, фотографии или микрофон без потреба'),
  ('1c9b4471-53ae-5361-a8ed-e04629a7ae86'::uuid, 'sq', 'Vazhdon të punojë në sfond dhe të konsumojë bateri'),
  ('1c9b4471-53ae-5361-a8ed-e04629a7ae86'::uuid, 'en', 'It keeps running in the background and eating the battery'),
  ('1c9b4471-53ae-5361-a8ed-e04629a7ae86'::uuid, 'mk', 'Продолжува да работи во заднината и да троши батерија'),
  ('4e9fa8ab-b53b-5f4f-a726-fabeeebb58df'::uuid, 'sq', 'Ka ikona të bukura dhe ngjyra të mira'),
  ('4e9fa8ab-b53b-5f4f-a726-fabeeebb58df'::uuid, 'en', 'It has pretty icons and nice colours'),
  ('4e9fa8ab-b53b-5f4f-a726-fabeeebb58df'::uuid, 'mk', 'Има убави икони и убави бои'),
  ('104846d3-4bfc-5254-84b2-434c3c5876e9'::uuid, 'sq', 'Është në versionin e fundit të disponueshëm'),
  ('104846d3-4bfc-5254-84b2-434c3c5876e9'::uuid, 'en', 'It is the latest available version'),
  ('104846d3-4bfc-5254-84b2-434c3c5876e9'::uuid, 'mk', 'Е во најновата достапна верзија'),
  ('6601cd41-5c51-50d4-bb7c-7fc2f7cba9b2'::uuid, 'sq', 'Ta instalojë, sepse faqja ka shumë shkarkime dhe duket e besueshme'),
  ('6601cd41-5c51-50d4-bb7c-7fc2f7cba9b2'::uuid, 'en', 'To install it, because the page has many downloads and looks trustworthy'),
  ('6601cd41-5c51-50d4-bb7c-7fc2f7cba9b2'::uuid, 'mk', 'Да ја инсталира, бидејќи страницата има многу реземања и изгледа доверлива'),
  ('dcb73010-7d7f-5332-8138-7ca170ae150d'::uuid, 'sq', 'Ta instalojë nga dyqani i sistemit operativ dhe t''i japë të gjitha lejet që kërkon'),
  ('dcb73010-7d7f-5332-8138-7ca170ae150d'::uuid, 'en', 'To install it from the operating system store and grant all the permissions it asks for'),
  ('dcb73010-7d7f-5332-8138-7ca170ae150d'::uuid, 'mk', 'Да ја инсталира од продавницата на оперативниот систем и да ги даде сите барани дозволи'),
  ('49d4a0f9-dade-5fc9-a6af-4d3ea4fd3518'::uuid, 'sq', 'Ta shkarkojë vetëm nga burim zyrtar dhe të mos japë leje për fotografitë që s''i duhen'),
  ('49d4a0f9-dade-5fc9-a6af-4d3ea4fd3518'::uuid, 'en', 'To download it only from an official source and not to grant photo permissions that are not needed'),
  ('49d4a0f9-dade-5fc9-a6af-4d3ea4fd3518'::uuid, 'mk', 'Да ја преземе само од официјален извор и да не дава дозволи за фотографии што не му се потребни'),
  ('fc2f56ca-0730-50ea-bd6c-69a8cc6d6524'::uuid, 'sq', 'E saktë'),
  ('fc2f56ca-0730-50ea-bd6c-69a8cc6d6524'::uuid, 'en', 'True'),
  ('fc2f56ca-0730-50ea-bd6c-69a8cc6d6524'::uuid, 'mk', 'Тачно'),
  ('b1ccfb04-e15b-5bb7-ba59-2df66c561890'::uuid, 'sq', 'E pasaktë'),
  ('b1ccfb04-e15b-5bb7-ba59-2df66c561890'::uuid, 'en', 'False'),
  ('b1ccfb04-e15b-5bb7-ba59-2df66c561890'::uuid, 'mk', 'Неточно'),
  ('cb013e76-5879-543b-a207-fdb4aaa72d18'::uuid, 'sq', 'A e ka nevojë aplikacioni për punën që po bëni?'),
  ('cb013e76-5879-543b-a207-fdb4aaa72d18'::uuid, 'en', 'Does the app need it for the job I am doing?'),
  ('cb013e76-5879-543b-a207-fdb4aaa72d18'::uuid, 'mk', 'Дали ја има потребата апликацијата за работата што ја правите?'),
  ('6dfcf11d-99b6-58a7-a8d5-b20913ee78d0'::uuid, 'sq', 'A mund ta bëni punën pa këtë leje?'),
  ('6dfcf11d-99b6-58a7-a8d5-b20913ee78d0'::uuid, 'en', 'Can I do the job without this permission?'),
  ('6dfcf11d-99b6-58a7-a8d5-b20913ee78d0'::uuid, 'mk', 'Дали можам да ја завршам работата без оваа дозвола?'),
  ('2d20fd55-c488-5e33-ac3e-154635aa56a3'::uuid, 'sq', 'A ka aplikacioni shumë shkarkime?'),
  ('2d20fd55-c488-5e33-ac3e-154635aa56a3'::uuid, 'en', 'Does the app have many downloads?'),
  ('2d20fd55-c488-5e33-ac3e-154635aa56a3'::uuid, 'mk', 'Дали апликацијата има многу реземања?'),
  ('72a2e363-59dd-55a5-a170-9ba9e17ece0a'::uuid, 'sq', 'A e ka bërë kompania që më ka shitur pajisjen?'),
  ('72a2e363-59dd-55a5-a170-9ba9e17ece0a'::uuid, 'en', 'Was it made by the company that sold me the device?'),
  ('72a2e363-59dd-55a5-a170-9ba9e17ece0a'::uuid, 'mk', 'Дали ја направила компанијата што ми го продала уредот?'),
  ('f2e5c949-a2aa-5d4a-8344-a2f227bb4cc3'::uuid, 'sq', 'Katër, sepse janë më të lehta për t''u mbajtur mend'),
  ('f2e5c949-a2aa-5d4a-8344-a2f227bb4cc3'::uuid, 'en', 'Four, because they are easier to remember'),
  ('f2e5c949-a2aa-5d4a-8344-a2f227bb4cc3'::uuid, 'mk', 'Четири, бидејќи се полесно паметијат'),
  ('8de6e772-b1df-5f7e-a2c4-15aacfc2c744'::uuid, 'sq', 'Gjashtë ose më shumë, sepse kodi i shkurtër thyhet shumë më shpejt'),
  ('8de6e772-b1df-5f7e-a2c4-15aacfc2c744'::uuid, 'en', 'Six or more, because a short code is broken much faster'),
  ('8de6e772-b1df-5f7e-a2c4-15aacfc2c744'::uuid, 'mk', 'Шест или повеќе, бидејќи краткиот код се крши многу побрзо'),
  ('fb1333b8-91ff-5c00-830f-7dc425545b86'::uuid, 'sq', 'Një, por i ndryshuar çdo muaj'),
  ('fb1333b8-91ff-5c00-830f-7dc425545b86'::uuid, 'en', 'One, but changed every month'),
  ('fb1333b8-91ff-5c00-830f-7dc425545b86'::uuid, 'mk', 'Еден, но менуван секој месец'),
  ('ae008fa1-5791-53f0-8195-2a58ab1d23de'::uuid, 'sq', 'E shkruan të dhënat në një formë të padukshme pa çelës'),
  ('ae008fa1-5791-53f0-8195-2a58ab1d23de'::uuid, 'en', 'It writes the data in an unreadable form without a key'),
  ('ae008fa1-5791-53f0-8195-2a58ab1d23de'::uuid, 'mk', 'Ги запишува податоците во нечитлив облик без клуч'),
  ('070c2791-a9f2-5663-828f-5d7589d2a339'::uuid, 'sq', 'Bën të pamundur leximin e mesazheve pa çelës'),
  ('070c2791-a9f2-5663-828f-5d7589d2a339'::uuid, 'en', 'It makes reading messages impossible without the key'),
  ('070c2791-a9f2-5663-828f-5d7589d2a339'::uuid, 'mk', 'Го прави невозможно читањето пораки без клуч'),
  ('712ebd98-f234-50cf-90c9-260f64d4ec7a'::uuid, 'sq', 'Bën pajisjen të mos ndërtohet pas një dëmtimi'),
  ('712ebd98-f234-50cf-90c9-260f64d4ec7a'::uuid, 'en', 'It makes the device impossible to start after a damage'),
  ('712ebd98-f234-50cf-90c9-260f64d4ec7a'::uuid, 'mk', 'Го прави уредот невозможен за стартување по оштетување'),
  ('3367a208-f5c3-5502-96a6-27aeaf76335a'::uuid, 'sq', 'Fshihet vetëvetiu kur pajisja largohet nga shtëpia'),
  ('3367a208-f5c3-5502-96a6-27aeaf76335a'::uuid, 'en', 'It switches itself off when the device leaves the house'),
  ('3367a208-f5c3-5502-96a6-27aeaf76335a'::uuid, 'mk', 'Се гаси сама кога уредот го напушта домот'),
  ('f2726d88-102a-5a1d-a404-ef5d7d1b4e7e'::uuid, 'sq', 'Të bllokojë ekranin nga distanca ose të ndryshojë kodin e hyrjes'),
  ('f2726d88-102a-5a1d-a404-ef5d7d1b4e7e'::uuid, 'en', 'To lock the screen remotely or to change the login password'),
  ('f2726d88-102a-5a1d-a404-ef5d7d1b4e7e'::uuid, 'mk', 'Да го заклучи екранот од далечина или да ја смени лозинката за најава'),
  ('bb5aec06-b923-5680-b17d-47a41fad639c'::uuid, 'sq', 'Të presë që fëmija ta kthejë telefonin pa bërë asgjë'),
  ('bb5aec06-b923-5680-b17d-47a41fad639c'::uuid, 'en', 'To wait for the child to return the phone without doing anything'),
  ('bb5aec06-b923-5680-b17d-47a41fad639c'::uuid, 'mk', 'Да чека детето да го врати телефонот без да прави ништо'),
  ('53178e42-0fed-552c-a70c-e463ab50a0b5'::uuid, 'sq', 'Të fshijë të gjitha fotografitë e fëmijës'),
  ('53178e42-0fed-552c-a70c-e463ab50a0b5'::uuid, 'en', 'To delete all the child''s photos'),
  ('53178e42-0fed-552c-a70c-e463ab50a0b5'::uuid, 'mk', 'Да ги избрише сите фотографии на детето'),
  ('40d37567-4927-514e-b5d8-067d4e385d60'::uuid, 'sq', 'Të shpallë numrin e telefonit në një faqe publike'),
  ('40d37567-4927-514e-b5d8-067d4e385d60'::uuid, 'en', 'To post the phone number on a public page'),
  ('40d37567-4927-514e-b5d8-067d4e385d60'::uuid, 'mk', 'Да го објави телефонскиот број на јавна страница'),
  ('30608734-1bb3-579e-add1-aeae83cd3cc9'::uuid, 'sq', 'E saktë'),
  ('30608734-1bb3-579e-add1-aeae83cd3cc9'::uuid, 'en', 'True'),
  ('30608734-1bb3-579e-add1-aeae83cd3cc9'::uuid, 'mk', 'Тачно'),
  ('3770c758-e2ca-5385-b2b1-34af88da1a73'::uuid, 'sq', 'E pasaktë'),
  ('3770c758-e2ca-5385-b2b1-34af88da1a73'::uuid, 'en', 'False'),
  ('3770c758-e2ca-5385-b2b1-34af88da1a73'::uuid, 'mk', 'Неточно'),
  ('c18bafa3-42ae-59e0-9fd7-c7b4c0b8c4d5'::uuid, 'sq', 'Mbyllni ekranin dhe aktivizoni bllokimin automatik'),
  ('c18bafa3-42ae-59e0-9fd7-c7b4c0b8c4d5'::uuid, 'en', 'Lock the screen and enable the automatic lock'),
  ('c18bafa3-42ae-59e0-9fd7-c7b4c0b8c4d5'::uuid, 'mk', 'Заклучете го екранот и вклучете го автоматското заклучување'),
  ('18167aa2-0904-56b2-8943-50f270505591'::uuid, 'sq', 'Aktivizoni gjurmëzën e gjetjes së pajisjes'),
  ('18167aa2-0904-56b2-8943-50f270505591'::uuid, 'en', 'Switch on the device-finding feature'),
  ('18167aa2-0904-56b2-8943-50f270505591'::uuid, 'mk', 'Вклучете ја функцијата за наоѓање на уредот'),
  ('bc663fc4-9670-519d-b254-180a17095f97'::uuid, 'sq', 'Lëreni të lidhur në një kabllo USB të panjohur për të karikuar baterinë'),
  ('bc663fc4-9670-519d-b254-180a17095f97'::uuid, 'en', 'Leave it plugged into an unknown USB cable to charge the battery'),
  ('bc663fc4-9670-519d-b254-180a17095f97'::uuid, 'mk', 'Да го оставите приключен во непознат USB кабел за да се полни батеријата'),
  ('34329533-8a74-569f-9fc6-e2f0580c055e'::uuid, 'sq', 'Hiqni gjurmëzën e gjetjes për të kursyer baterinë'),
  ('34329533-8a74-569f-9fc6-e2f0580c055e'::uuid, 'en', 'Remove the device-finding feature to save battery'),
  ('34329533-8a74-569f-9fc6-e2f0580c055e'::uuid, 'mk', 'Да ја отстраните функцијата за наоѓање за да ја штедите батеријата'),
  ('d985ab28-31e1-53d1-833a-422b71deb8cf'::uuid, 'sq', 'Mbron vetëm përmbajtjen e faqeve; nuk mbron emrin e rrjetit që po ndani'),
  ('d985ab28-31e1-53d1-833a-422b71deb8cf'::uuid, 'en', 'It protects the content of the pages; it does not hide the name of the network you are on'),
  ('d985ab28-31e1-53d1-833a-422b71deb8cf'::uuid, 'mk', 'Го штити содржината на страниците; не го крие името на мрежата на која сте'),
  ('c242ded7-7836-586d-98b5-c4012d711d28'::uuid, 'sq', 'Mbron gjithçka, përfshirë emrin e rrjetit dhe orarin tuaj'),
  ('c242ded7-7836-586d-98b5-c4012d711d28'::uuid, 'en', 'It protects everything, including the network name and your working hours'),
  ('c242ded7-7836-586d-98b5-c4012d711d28'::uuid, 'mk', 'Го штити сè, вклучително името на мрежата и вашиот работен распоред'),
  ('384f7c24-917b-5bda-8a10-f587f5cc5791'::uuid, 'sq', 'Nuk mbron asgjë, sepse vetëm VPN-ja mbron të dhënat'),
  ('384f7c24-917b-5bda-8a10-f587f5cc5791'::uuid, 'en', 'It protects nothing, because only a VPN protects data'),
  ('384f7c24-917b-5bda-8a10-f587f5cc5791'::uuid, 'mk', 'Не штити ништо, бидејќи само VPN ги штити податоците'),
  ('f182b673-58c8-554f-875b-b844b516c213'::uuid, 'sq', 'Mbron vetëm të dhënat që dërgohen, jo faqet që hapni'),
  ('f182b673-58c8-554f-875b-b844b516c213'::uuid, 'en', 'It protects only the data you send, not the pages you open'),
  ('f182b673-58c8-554f-875b-b844b516c213'::uuid, 'mk', 'Го штити само податокот што го испраќате, не страниците што ги отворате'),
  ('ce788dae-92b1-5f2b-8a95-e85732be4fc2'::uuid, 'sq', 'Pajisja lidhet automatikisht me rrjetin me emër të njohur, pa asnjë njoftim'),
  ('ce788dae-92b1-5f2b-8a95-e85732be4fc2'::uuid, 'en', 'The device joins a known network name automatically, without any notice'),
  ('ce788dae-92b1-5f2b-8a95-e85732be4fc2'::uuid, 'mk', 'Уредот автоматски се поврзува со познато име на мрежа, без никакво известување'),
  ('67ae709f-d5fc-5bfc-9fa2-21f21a7e60ad'::uuid, 'sq', 'Operatori i rrjetit mund të shohë cilat faqe po hapni dhe sa gjatë qëndroni'),
  ('67ae709f-d5fc-5bfc-9fa2-21f21a7e60ad'::uuid, 'en', 'The network operator can see which pages you open and how long you stay'),
  ('67ae709f-d5fc-5bfc-9fa2-21f21a7e60ad'::uuid, 'mk', 'Операторот на мрежата може да види кои страници ги отворате и колку долго останувате'),
  ('ddfc1f76-7740-5c9f-8686-ce05a8166a00'::uuid, 'sq', 'Faqet janë gjithmonë të sigurta sepse janë faqe të njohura të institucioneve'),
  ('ddfc1f76-7740-5c9f-8686-ce05a8166a00'::uuid, 'en', 'The pages are always safe because they are well-known institutional pages'),
  ('ddfc1f76-7740-5c9f-8686-ce05a8166a00'::uuid, 'mk', 'Страниците се секогаш безбедни бидејќи се познати страници на институциите'),
  ('382c11b7-566d-5068-aa55-88932952265d'::uuid, 'sq', 'Rrjeti i universitetit është automatikisht më i sigurt se ai i hotelit'),
  ('382c11b7-566d-5068-aa55-88932952265d'::uuid, 'en', 'The university network is automatically safer than the hotel one'),
  ('382c11b7-566d-5068-aa55-88932952265d'::uuid, 'mk', 'Универзитетската мрежа автоматски е посигурна од хотелската'),
  ('2b008522-46c7-5712-a55e-bab70e8f8476'::uuid, 'sq', 'Të kryejë punën përmes hotspot-it të vet, ose të presë derisa të ketë një rrjet të besuar'),
  ('2b008522-46c7-5712-a55e-bab70e8f8476'::uuid, 'en', 'To do the work through his own hotspot, or to wait until a trusted network is available'),
  ('2b008522-46c7-5712-a55e-bab70e8f8476'::uuid, 'mk', 'Да ја заврши работата преку сопствениот хотспот, или да почека докато има доверлива мрежа'),
  ('bfe07cb2-5c8e-5649-9708-b816a8f08068'::uuid, 'sq', 'Të hyjë menjëherë, sepse faqja ka simbolin e sigurisë dhe kodi erdhi nga hoteli'),
  ('bfe07cb2-5c8e-5649-9708-b816a8f08068'::uuid, 'en', 'To sign in immediately, because the page shows the padlock and the code came from the hotel'),
  ('bfe07cb2-5c8e-5649-9708-b816a8f08068'::uuid, 'mk', 'Да се најави веднаш, бидејќи страницата има катиница и кодот доаѓаше од хотелот'),
  ('42d4d0fe-a11b-5f9e-96ad-889cf9293dd6'::uuid, 'sq', 'Të krijojë një rrjet me të njëjtin emër që stafi i hotelit ta shohë më mirë'),
  ('42d4d0fe-a11b-5f9e-96ad-889cf9293dd6'::uuid, 'en', 'To create a network with the same name so the hotel staff sees him better'),
  ('42d4d0fe-a11b-5f9e-96ad-889cf9293dd6'::uuid, 'mk', 'Да создаде мрежа со исто име за персоналот на хотелот да го види подобро'),
  ('2dafd380-cdca-52fd-8741-9645c1e5b2da'::uuid, 'sq', 'Të dërgojë fjalëkalimin e punës me email tek kolegët për ta ruajtur'),
  ('2dafd380-cdca-52fd-8741-9645c1e5b2da'::uuid, 'en', 'To email his work password to colleagues to keep it safe'),
  ('2dafd380-cdca-52fd-8741-9645c1e5b2da'::uuid, 'mk', 'Да ја испрати работната лозинка по е-пошта на колегите за да ја чува'),
  ('ed28e08d-9b61-52d7-afa2-891bee1a37d9'::uuid, 'sq', 'E saktë'),
  ('ed28e08d-9b61-52d7-afa2-891bee1a37d9'::uuid, 'en', 'True'),
  ('ed28e08d-9b61-52d7-afa2-891bee1a37d9'::uuid, 'mk', 'Тачно'),
  ('c3d14b28-f608-5041-abcc-b66574bdcceb'::uuid, 'sq', 'E pasaktë'),
  ('c3d14b28-f608-5041-abcc-b66574bdcceb'::uuid, 'en', 'False'),
  ('c3d14b28-f608-5041-abcc-b66574bdcceb'::uuid, 'mk', 'Неточно'),
  ('443dce4e-4c18-516e-9743-2fadfeaf6201'::uuid, 'sq', 'Të përdorësh hotspot-in e telefonit ose rrjetin e sigurt të punës, jo Wi-Fi-në e hotelit'),
  ('443dce4e-4c18-516e-9743-2fadfeaf6201'::uuid, 'en', 'To use your phone hotspot or the trusted work network, not the hotel Wi-Fi'),
  ('443dce4e-4c18-516e-9743-2fadfeaf6201'::uuid, 'mk', 'Да користите хотспот на телефонот или доверливата работна мрежа, а не хотелскиот Wi-Fi'),
  ('669157b3-a4cb-51c8-b0dd-dd532624a397'::uuid, 'sq', 'Të përdorësh Wi-Fi-në e hotelit, por të mos punosh me të dhëna personale'),
  ('669157b3-a4cb-51c8-b0dd-dd532624a397'::uuid, 'en', 'To use the hotel Wi-Fi, but to avoid working with personal data'),
  ('669157b3-a4cb-51c8-b0dd-dd532624a397'::uuid, 'mk', 'Да користите хотелскиот Wi-Fi, но да не работите со лични податоци'),
  ('c1b6005c-37d5-576a-b5ee-43795b445a24'::uuid, 'sq', 'Të kërkosh kodin e rrjetit nga çdo punonjës që ndodhet atje'),
  ('c1b6005c-37d5-576a-b5ee-43795b445a24'::uuid, 'en', 'To ask the other employees for the network code'),
  ('c1b6005c-37d5-576a-b5ee-43795b445a24'::uuid, 'mk', 'Да го побарате мрежниот код од секој вработен што е таму'),
  ('fe87a8a5-e157-5acd-b3c2-bc63199ee6fc'::uuid, 'sq', 'Të lidhesh me rrjetin që ka emrin më të ngjashëm me atë të shtëpisë'),
  ('fe87a8a5-e157-5acd-b3c2-bc63199ee6fc'::uuid, 'en', 'To join the network whose name is most similar to your home network'),
  ('fe87a8a5-e157-5acd-b3c2-bc63199ee6fc'::uuid, 'mk', 'Да се приклучите на мрежата чие име е најслично со вашата домашна мрежа'),
  ('69841329-5134-50ca-9bbf-cb6a2b9dbfa7'::uuid, 'sq', 'Faqja shfaq një paralajmërim për certifikatën e faqes'),
  ('69841329-5134-50ca-9bbf-cb6a2b9dbfa7'::uuid, 'en', 'The page shows a warning about the site certificate'),
  ('69841329-5134-50ca-9bbf-cb6a2b9dbfa7'::uuid, 'mk', 'Страницата покажува предупредување за сертификатот на страницата'),
  ('df34b650-96c8-59cf-ba80-f4461c0e3956'::uuid, 'sq', 'Emri i rrjetit përmban fjalën “Free”'),
  ('df34b650-96c8-59cf-ba80-f4461c0e3956'::uuid, 'en', 'The network name contains the word “Free”'),
  ('df34b650-96c8-59cf-ba80-f4461c0e3956'::uuid, 'mk', 'Името на мрежата го содржи зборот „Free“'),
  ('e7991bcd-8c61-5c9c-ab33-17434c00bfc1'::uuid, 'sq', 'Rrjeti kërkon një kod para se të hapet interneti'),
  ('e7991bcd-8c61-5c9c-ab33-17434c00bfc1'::uuid, 'en', 'The network asks for a code before the internet opens'),
  ('e7991bcd-8c61-5c9c-ab33-17434c00bfc1'::uuid, 'mk', 'Мрежата бара код пред да се отвори интернетот'),
  ('0f77d518-f658-50af-b20a-165f14172176'::uuid, 'sq', 'Rrjeti është më i ngadaltë se zakonisht'),
  ('0f77d518-f658-50af-b20a-165f14172176'::uuid, 'en', 'The network is slower than usual'),
  ('0f77d518-f658-50af-b20a-165f14172176'::uuid, 'mk', 'Мрежата е поспора од обично'),
  ('ac9b9761-dd6c-52fa-adb9-192b7cef03ad'::uuid, 'sq', 'Emri i rrjetit është pothuajse i njëjtë me një rrjet që e përdorni rregullisht'),
  ('ac9b9761-dd6c-52fa-adb9-192b7cef03ad'::uuid, 'en', 'The network name is almost identical to one you use regularly'),
  ('ac9b9761-dd6c-52fa-adb9-192b7cef03ad'::uuid, 'mk', 'Името на мрежата е речиси идентично со една што ја користите редовно'),
  ('52c4eda0-69aa-5465-b8f6-bd2d48b431ea'::uuid, 'sq', 'Faqet hapen me një paralajmërim për certifikatën'),
  ('52c4eda0-69aa-5465-b8f6-bd2d48b431ea'::uuid, 'en', 'The pages open with a certificate warning'),
  ('52c4eda0-69aa-5465-b8f6-bd2d48b431ea'::uuid, 'mk', 'Страниците се отвораат со предупредување за сертификатот'),
  ('e023d1de-5c3d-59f6-906f-19af2626ed02'::uuid, 'sq', 'Një faqe kërkon informacion që asnjë portal i vërtetë nuk kërkon'),
  ('e023d1de-5c3d-59f6-906f-19af2626ed02'::uuid, 'en', 'A page asks for information that no real portal would request'),
  ('e023d1de-5c3d-59f6-906f-19af2626ed02'::uuid, 'mk', 'Една страница бара податоци што ниту еден вистински портал не ги бара'),
  ('fed37710-54d2-5f31-908b-2cb0c047f12c'::uuid, 'sq', 'Interneti nuk funksionon fare në atë rrjet'),
  ('fed37710-54d2-5f31-908b-2cb0c047f12c'::uuid, 'en', 'The internet does not work at all on that network'),
  ('fed37710-54d2-5f31-908b-2cb0c047f12c'::uuid, 'mk', 'Интернетот воопшто не работи на таа мрежа'),
  ('e10da45f-b4e6-5485-a5e7-3a35b14c77c0'::uuid, 'sq', 'Të mos instalohet asgjë; të përdoret vetëm VPN e njohur ose e organizatës, ose fare pa VPN'),
  ('e10da45f-b4e6-5485-a5e7-3a35b14c77c0'::uuid, 'en', 'To install nothing, and to use only a known VPN or the company one, or no VPN at all'),
  ('e10da45f-b4e6-5485-a5e7-3a35b14c77c0'::uuid, 'mk', 'Да не се инсталира ништо, да се користи само познат VPN или оној на организацијата, или воопшто без VPN'),
  ('5cbe4f76-1a55-5980-a8cd-74dd8947335e'::uuid, 'sq', 'Të instalohet menjëherë, sepse një VPN falas është gjithmonë i sigurt'),
  ('5cbe4f76-1a55-5980-a8cd-74dd8947335e'::uuid, 'en', 'To install it immediately, because a free VPN is always safe'),
  ('5cbe4f76-1a55-5980-a8cd-74dd8947335e'::uuid, 'mk', 'Да се инсталира веднаш, бидејќи бесплатниот VPN секогаш е безбеден'),
  ('719eff44-4b22-55cd-ac72-6d06ba3a9845'::uuid, 'sq', 'Të instalohet vetëm nëse aplikacioni kërkon leje vetëm për internet'),
  ('719eff44-4b22-55cd-ac72-6d06ba3a9845'::uuid, 'en', 'To install it only if the app asks for internet permission alone'),
  ('719eff44-4b22-55cd-ac72-6d06ba3a9845'::uuid, 'mk', 'Да се инсталира само ако апликацијата бара дозвола единствено за интернет'),
  ('97d5d849-8a34-51b8-ac82-36c66ee2ccec'::uuid, 'sq', 'Të jepet kodi i kërkuar për të kontrolluar se a funksionon VPN-ja'),
  ('97d5d849-8a34-51b8-ac82-36c66ee2ccec'::uuid, 'en', 'To give the requested code to check that the VPN works'),
  ('97d5d849-8a34-51b8-ac82-36c66ee2ccec'::uuid, 'mk', 'Да се даде бараниот код за да се провери дали VPN работи'),
  ('5f6e6e59-af92-5354-8cce-77d9e607a7e1'::uuid, 'sq', 'E saktë'),
  ('5f6e6e59-af92-5354-8cce-77d9e607a7e1'::uuid, 'en', 'True'),
  ('5f6e6e59-af92-5354-8cce-77d9e607a7e1'::uuid, 'mk', 'Тачно'),
  ('031d8630-f0eb-5f49-bc52-24eabf25cefe'::uuid, 'sq', 'E pasaktë'),
  ('031d8630-f0eb-5f49-bc52-24eabf25cefe'::uuid, 'en', 'False'),
  ('031d8630-f0eb-5f49-bc52-24eabf25cefe'::uuid, 'mk', 'Неточно'),
  ('4ce322c7-b9d1-570f-8231-8468ec8a5fef'::uuid, 'sq', 'Kur duhet të lidheni me një rrjet publik për punë të ndjeshme'),
  ('4ce322c7-b9d1-570f-8231-8468ec8a5fef'::uuid, 'en', 'When you must join a public network for sensitive work'),
  ('4ce322c7-b9d1-570f-8231-8468ec8a5fef'::uuid, 'mk', 'Кога мора да се приклучите на јавна мрежа за деликатна работа'),
  ('1189a0b5-30f0-570c-b6db-d71465724d19'::uuid, 'sq', 'Kur politika e organizatës kërkon dalje nga rrjeti i brendshëm'),
  ('1189a0b5-30f0-570c-b6db-d71465724d19'::uuid, 'en', 'When the organisation policy requires reaching internal systems'),
  ('1189a0b5-30f0-570c-b6db-d71465724d19'::uuid, 'mk', 'Кога политиката на организацијата бара пристап до внатрешните системи'),
  ('80901db7-1007-5e21-a606-fc60e5fe518c'::uuid, 'sq', 'Kur nuk doni që hoteli të shohë cilat faqe hapni'),
  ('80901db7-1007-5e21-a606-fc60e5fe518c'::uuid, 'en', 'When you do not want the hotel to see which pages you open'),
  ('80901db7-1007-5e21-a606-fc60e5fe518c'::uuid, 'mk', 'Кога не сакате хотелот да ги види страниците што ги отворате'),
  ('efbba7c7-602f-59a8-b327-aee223cf326f'::uuid, 'sq', 'Kur doni të hapni një faqe që mendoni se është mashtrim'),
  ('efbba7c7-602f-59a8-b327-aee223cf326f'::uuid, 'en', 'When you want to open a page you suspect is a fake one'),
  ('efbba7c7-602f-59a8-b327-aee223cf326f'::uuid, 'mk', 'Кога сакате да отворите страница за која мислите дека е лажна'),
  ('b92ba8fe-37cc-584f-bc02-c90ef1b515e7'::uuid, 'sq', 'Të ndryshoni fjalëkalimin e paracaktuar të administratorit dhe të zgjidhni fjalëkalim të fortë për Wi-Fi'),
  ('b92ba8fe-37cc-584f-bc02-c90ef1b515e7'::uuid, 'en', 'To change the default administrator password and to choose a strong Wi-Fi password'),
  ('b92ba8fe-37cc-584f-bc02-c90ef1b515e7'::uuid, 'mk', 'Да ја смените стандардната лозинка на администраторот и да изберете силна Wi-Fi лозинка'),
  ('8c3d6cf1-1e2b-569d-9c68-86f0a9d781b7'::uuid, 'sq', 'Të ndryshoni vetëm emrin e rrjetit që të mos zbulohet se është shtëpia juaj'),
  ('8c3d6cf1-1e2b-569d-9c68-86f0a9d781b7'::uuid, 'en', 'To change only the network name so nobody finds out it is your home'),
  ('8c3d6cf1-1e2b-569d-9c68-86f0a9d781b7'::uuid, 'mk', 'Да го смените само името на мрежата за да не се открие дека е вашиот дом'),
  ('b40e4ecc-d1dd-5966-b8fe-221dc1efb4a8'::uuid, 'sq', 'Të mbani fjalëkalimin e paracaktuar për që ta mbani mend lehtë'),
  ('b40e4ecc-d1dd-5966-b8fe-221dc1efb4a8'::uuid, 'en', 'To keep the default password so that you can remember it easily'),
  ('b40e4ecc-d1dd-5966-b8fe-221dc1efb4a8'::uuid, 'mk', 'Да ја задржите стандардната лозинка за да ја паметите лесно'),
  ('c7a6676a-6f5c-505a-89c6-5889b07b3d35'::uuid, 'sq', 'Të vendosni një fjalëkalim sa më i shkurtër për të hyrë më shpejt'),
  ('c7a6676a-6f5c-505a-89c6-5889b07b3d35'::uuid, 'en', 'To set a password as short as possible so you connect faster'),
  ('c7a6676a-6f5c-505a-89c6-5889b07b3d35'::uuid, 'mk', 'Да поставите најможно кратка лозинка за да се поврзувате побрзо'),
  ('f4c4ed2f-e675-5a48-96d6-5ee2aca07a34'::uuid, 'sq', 'Të përditësohet firmware-i i routerit'),
  ('f4c4ed2f-e675-5a48-96d6-5ee2aca07a34'::uuid, 'en', 'To update the router firmware'),
  ('f4c4ed2f-e675-5a48-96d6-5ee2aca07a34'::uuid, 'mk', 'Да се ажурира фирмверот на рутерот'),
  ('3c1f21fb-9369-5ee9-b37d-08e2d9514c3d'::uuid, 'sq', 'Të përdoret kriptimi më i ri që routeri mbështet'),
  ('3c1f21fb-9369-5ee9-b37d-08e2d9514c3d'::uuid, 'en', 'To use the newest encryption the router supports'),
  ('3c1f21fb-9369-5ee9-b37d-08e2d9514c3d'::uuid, 'mk', 'Да се користи најновото шифрирање што го поддржува рутерот'),
  ('45e352e1-565f-55ef-bdc6-6a0a512a42f3'::uuid, 'sq', 'Të ndryshohet fjalëkalimi i paracaktuar i administratorit'),
  ('45e352e1-565f-55ef-bdc6-6a0a512a42f3'::uuid, 'en', 'To change the default administrator password'),
  ('45e352e1-565f-55ef-bdc6-6a0a512a42f3'::uuid, 'mk', 'Да ја смените стандардната лозинка на администраторот'),
  ('933ea2bf-9079-56ba-a785-7e351b87a362'::uuid, 'sq', 'Të aktivizohet WPS për të lidhur më shpejt pa fjalëkalim'),
  ('933ea2bf-9079-56ba-a785-7e351b87a362'::uuid, 'en', 'To enable WPS so you can connect faster without a password'),
  ('933ea2bf-9079-56ba-a785-7e351b87a362'::uuid, 'mk', 'Да се вклучи WPS за да се поврзувате побрзо без лозинка'),
  ('847b19c6-58fe-52fd-be7d-8eddf1a09e23'::uuid, 'sq', 'Të lidhë vetëm pajisjet e besuara, të përdorë fjalëkalim të fortë dhe ta fikë hotspot-in pas përdorimit'),
  ('847b19c6-58fe-52fd-be7d-8eddf1a09e23'::uuid, 'en', 'To allow only trusted devices, to use a strong password, and to switch the hotspot off after use'),
  ('847b19c6-58fe-52fd-be7d-8eddf1a09e23'::uuid, 'mk', 'Да дозволи само доверливи уреди, да користи силна лозинка и да го гаси хотспотот по употребата'),
  ('d414c21d-b9bc-59bc-94ed-fd7673ddc8aa'::uuid, 'sq', 'Të ndajë hotspot-in me të gjithë në hapësirë që të mos duhet të shpjegojë'),
  ('d414c21d-b9bc-59bc-94ed-fd7673ddc8aa'::uuid, 'en', 'To share the hotspot with everyone in the space so he does not have to explain'),
  ('d414c21d-b9bc-59bc-94ed-fd7673ddc8aa'::uuid, 'mk', 'Да го сподели хотспотот со сите во просторијата за да не мора да објаснува'),
  ('b1a05737-c5c3-5b07-90f5-edebdcd5c805'::uuid, 'sq', 'Të ruajë hotspot-in aktiv gjatë gjithë ditës për rastet e papritura'),
  ('b1a05737-c5c3-5b07-90f5-edebdcd5c805'::uuid, 'en', 'To keep the hotspot active all day in case of emergencies'),
  ('b1a05737-c5c3-5b07-90f5-edebdcd5c805'::uuid, 'mk', 'Да го држи хотспотот активен цел ден за неочекувани случаи'),
  ('5c200121-5d23-52f1-927c-a9c193e55edc'::uuid, 'sq', 'Të vendosë fjalëkalim që përmban emrin e qytetit për ta mbajtur mend'),
  ('5c200121-5d23-52f1-927c-a9c193e55edc'::uuid, 'en', 'To set a password containing the city name so he can remember it'),
  ('5c200121-5d23-52f1-927c-a9c193e55edc'::uuid, 'mk', 'Да постави лозинка што го содржи името на градот за да ја памети'),
  ('d0ac2207-b965-5b1e-96eb-c830bb98457b'::uuid, 'sq', 'E saktë'),
  ('d0ac2207-b965-5b1e-96eb-c830bb98457b'::uuid, 'en', 'True'),
  ('d0ac2207-b965-5b1e-96eb-c830bb98457b'::uuid, 'mk', 'Тачно'),
  ('a2a07c6e-baf9-59e0-9ee8-11ff2996ff1b'::uuid, 'sq', 'E pasaktë'),
  ('a2a07c6e-baf9-59e0-9ee8-11ff2996ff1b'::uuid, 'en', 'False'),
  ('a2a07c6e-baf9-59e0-9ee8-11ff2996ff1b'::uuid, 'mk', 'Неточно'),
  ('71178c00-1444-5717-b0db-c21913d48bc6'::uuid, 'sq', 'Të përdoret rrjeti i vizitorëve për pajisjet personale dhe një rrjet i veçantë për punën, pa i lidhur njëra me tjetrën'),
  ('71178c00-1444-5717-b0db-c21913d48bc6'::uuid, 'en', 'To use the guest network for personal devices and a separate network for work, without bridging them'),
  ('71178c00-1444-5717-b0db-c21913d48bc6'::uuid, 'mk', 'Да ја користите мрежата за гости за личните уреди и одделна мрежа за работата, без да се поврзуваат'),
  ('d75100fb-a2a8-53b6-9405-6e465c444687'::uuid, 'sq', 'Të lidhet telefoni personal me rrjetin e punës që të shkarkohet më shpejt'),
  ('d75100fb-a2a8-53b6-9405-6e465c444687'::uuid, 'en', 'To connect the personal phone to the work network so downloads are faster'),
  ('d75100fb-a2a8-53b6-9405-6e465c444687'::uuid, 'mk', 'Да се поврже личниот телефон со работната мрежа за побрзо преземање'),
  ('1bbea822-48c5-5d6f-9ff4-bff2cd22dbb9'::uuid, 'sq', 'Të përdoret një rrjet i vetëm për të gjitha pajisjet për shkak të thjeshtësisë'),
  ('1bbea822-48c5-5d6f-9ff4-bff2cd22dbb9'::uuid, 'en', 'To use a single network for all devices for the sake of simplicity'),
  ('1bbea822-48c5-5d6f-9ff4-bff2cd22dbb9'::uuid, 'mk', 'Да се користи една мрежа за сите уреди поради едноставноста'),
  ('d0ea7c86-55cf-593a-ba9d-431e7281c1b5'::uuid, 'sq', 'Të ndërpritet puna çdo herë kur ndryshon rrjeti'),
  ('d0ea7c86-55cf-593a-ba9d-431e7281c1b5'::uuid, 'en', 'To pause the work every time the network changes'),
  ('d0ea7c86-55cf-593a-ba9d-431e7281c1b5'::uuid, 'mk', 'Да се запира работата секој пат кога се менува мрежата'),
  ('0a54054d-16c6-52f9-8aab-99b8278e7375'::uuid, 'sq', 'Lista me numrat e kartave bankare të klientëve'),
  ('0a54054d-16c6-52f9-8aab-99b8278e7375'::uuid, 'en', 'The list of customer bank card numbers'),
  ('0a54054d-16c6-52f9-8aab-99b8278e7375'::uuid, 'mk', 'Списокот со броеви на банковски карти на клиентите'),
  ('2413b9de-c48d-57da-9d9b-d402ac12a3c6'::uuid, 'sq', 'Menuja e kantierit të ndërtimit'),
  ('2413b9de-c48d-57da-9d9b-d402ac12a3c6'::uuid, 'en', 'The canteen menu'),
  ('2413b9de-c48d-57da-9d9b-d402ac12a3c6'::uuid, 'mk', 'Менито на кантината на градилиштето'),
  ('867fc580-c010-5532-943f-c0346533b8b7'::uuid, 'sq', 'Orari i takimeve të brendshme'),
  ('867fc580-c010-5532-943f-c0346533b8b7'::uuid, 'en', 'The schedule of internal meetings'),
  ('867fc580-c010-5532-943f-c0346533b8b7'::uuid, 'mk', 'Распоредот на внатрешните состанци'),
  ('2ee26679-c957-5a44-b9c5-10b24e35d7e9'::uuid, 'sq', 'Banneri i brendshëm i kompanisë'),
  ('2ee26679-c957-5a44-b9c5-10b24e35d7e9'::uuid, 'en', 'The company internal banner'),
  ('2ee26679-c957-5a44-b9c5-10b24e35d7e9'::uuid, 'mk', 'Внатрешниот банер на компанијата'),
  ('5cb95585-7472-5065-ba0f-d6fe6128ef69'::uuid, 'sq', 'Në serverat e skedarëve dhe në pajisjet e rrjetit'),
  ('5cb95585-7472-5065-ba0f-d6fe6128ef69'::uuid, 'en', 'On file servers and networked devices'),
  ('5cb95585-7472-5065-ba0f-d6fe6128ef69'::uuid, 'mk', 'На серверите за датотеки и на мрежните уреди'),
  ('1fd64f04-7cd3-501b-af35-6f7f7b8e9c84'::uuid, 'sq', 'Në mesazhet dhe në postën elektronike'),
  ('1fd64f04-7cd3-501b-af35-6f7f7b8e9c84'::uuid, 'en', 'In chat messages and email'),
  ('1fd64f04-7cd3-501b-af35-6f7f7b8e9c84'::uuid, 'mk', 'Во пораките и во електронската пошта'),
  ('3055c1cd-454d-581f-bf41-dbc325a38e95'::uuid, 'sq', 'Në kopjet e ruajtura, si backup-et e vjetra'),
  ('3055c1cd-454d-581f-bf41-dbc325a38e95'::uuid, 'en', 'In saved copies, such as old backups'),
  ('3055c1cd-454d-581f-bf41-dbc325a38e95'::uuid, 'mk', 'Во зачуваните копии, како старите бекапи'),
  ('076f3527-023f-5fe8-8250-7f7aacd0d89d'::uuid, 'sq', 'Vetëm në serverin qendror të organizatës'),
  ('076f3527-023f-5fe8-8250-7f7aacd0d89d'::uuid, 'en', 'Only on the organisation''s central server'),
  ('076f3527-023f-5fe8-8250-7f7aacd0d89d'::uuid, 'mk', 'Само на централниот сервер на организацијата'),
  ('322c46cc-1ea6-5daa-a37e-94663b9cbc10'::uuid, 'sq', 'Vetëm në arkivin fizik të dokumenteve'),
  ('322c46cc-1ea6-5daa-a37e-94663b9cbc10'::uuid, 'en', 'Only in the physical document archive'),
  ('322c46cc-1ea6-5daa-a37e-94663b9cbc10'::uuid, 'mk', 'Само во физичкиот архив на документите'),
  ('0ab6c02d-d785-50ea-aec7-2a68be247341'::uuid, 'sq', 'Të raportojë menjëherë incidentin, ta fshijë të dhënën dhe të ndjekë procedurën e organizatës'),
  ('0ab6c02d-d785-50ea-aec7-2a68be247341'::uuid, 'en', 'Report the incident immediately, delete the data and follow the organisation''s procedure'),
  ('0ab6c02d-d785-50ea-aec7-2a68be247341'::uuid, 'mk', 'Веднаш да го пријави инцидентот, да ги избрише податоците и да ја следи процедурата на организацијата'),
  ('b17a3c84-61e1-55a2-9c6a-ecdd2c7f20c4'::uuid, 'sq', 'Të presë një muaj dhe të shpresojë se askush nuk e ka parë'),
  ('b17a3c84-61e1-55a2-9c6a-ecdd2c7f20c4'::uuid, 'en', 'Wait a month and hope nobody noticed'),
  ('b17a3c84-61e1-55a2-9c6a-ecdd2c7f20c4'::uuid, 'mk', 'Да почека еден месец и да се надева дека никој не го забележал'),
  ('37950658-bd28-567c-a684-ec1981bdb9ea'::uuid, 'sq', 'Të krijojë një kopje të dytë për siguri dhe ta mbajë në email'),
  ('37950658-bd28-567c-a684-ec1981bdb9ea'::uuid, 'en', 'Create a second copy for safety and keep it in email'),
  ('37950658-bd28-567c-a684-ec1981bdb9ea'::uuid, 'mk', 'Да создаде втора копија за сигурност и да ја чува во поштата'),
  ('4333d0e2-7114-5187-be5f-423f7dec9ee6'::uuid, 'sq', 'Të ndryshonë vetëm emrin e skedarit dhe ta dërgojë përsëri'),
  ('4333d0e2-7114-5187-be5f-423f7dec9ee6'::uuid, 'en', 'Only rename the file and send it again'),
  ('4333d0e2-7114-5187-be5f-423f7dec9ee6'::uuid, 'mk', 'Да го промени само името на датотеката и да ја испрати повторно'),
  ('1d2961b2-9646-57c7-b593-79f013fba2f4'::uuid, 'sq', 'E saktë'),
  ('1d2961b2-9646-57c7-b593-79f013fba2f4'::uuid, 'en', 'True'),
  ('1d2961b2-9646-57c7-b593-79f013fba2f4'::uuid, 'mk', 'Тачно'),
  ('155e9f0d-680d-53b3-9894-53a2b90755d6'::uuid, 'sq', 'E pasaktë'),
  ('155e9f0d-680d-53b3-9894-53a2b90755d6'::uuid, 'en', 'False'),
  ('155e9f0d-680d-53b3-9894-53a2b90755d6'::uuid, 'mk', 'Неточно'),
  ('63ea61e3-bd04-57d0-af86-4445391b1aa8'::uuid, 'sq', 'Qasje vetëm në të dhënat që nevojiten për punën e tyre'),
  ('63ea61e3-bd04-57d0-af86-4445391b1aa8'::uuid, 'en', 'Access only to the data needed for their own work'),
  ('63ea61e3-bd04-57d0-af86-4445391b1aa8'::uuid, 'mk', 'Пристап само до податоците што им се потребни за нивната работа'),
  ('e437982d-356e-5fd8-93e4-512e4c5082ab'::uuid, 'sq', 'Qasje i plotë në çdo sistem të organizatës për lehtësi'),
  ('e437982d-356e-5fd8-93e4-512e4c5082ab'::uuid, 'en', 'Full access to every system for convenience'),
  ('e437982d-356e-5fd8-93e4-512e4c5082ab'::uuid, 'mk', 'Целосен пристап до сите системи за практичност'),
  ('bc7276bc-b588-56fd-932c-c614173a0cc0'::uuid, 'sq', 'Qasje vetëm te përmbajtja që është publike'),
  ('bc7276bc-b588-56fd-932c-c614173a0cc0'::uuid, 'en', 'Access only to content that is public'),
  ('bc7276bc-b588-56fd-932c-c614173a0cc0'::uuid, 'mk', 'Пристап само до содржината што е јавна'),
  ('979f0311-f56e-52ed-b1e0-4be04894afcd'::uuid, 'sq', 'Qasje pasi të kërkohet leje nga menaxhmenti'),
  ('979f0311-f56e-52ed-b1e0-4be04894afcd'::uuid, 'en', 'Access once management permission is requested'),
  ('979f0311-f56e-52ed-b1e0-4be04894afcd'::uuid, 'mk', 'Пристап откако ќе се побара дозвола од менаџментот'),
  ('7379c392-069d-5204-b416-6debdbf047ff'::uuid, 'sq', 'Tre kopje, në dy media të ndryshme, me një jashtë vendit të organizatës'),
  ('7379c392-069d-5204-b416-6debdbf047ff'::uuid, 'en', 'Three copies, on two different media, with one offsite'),
  ('7379c392-069d-5204-b416-6debdbf047ff'::uuid, 'mk', 'Три копии, на два различни медија, со една надвор од организацијата'),
  ('3af2a233-d591-5a9d-b864-4779a7d6fb34'::uuid, 'sq', 'Dy kopje, të dyja në të njëjtin disk të rrjetit'),
  ('3af2a233-d591-5a9d-b864-4779a7d6fb34'::uuid, 'en', 'Two copies, both on the same network disk'),
  ('3af2a233-d591-5a9d-b864-4779a7d6fb34'::uuid, 'mk', 'Две копии, двете на истиот мрежен диск'),
  ('110703e5-26c2-5a6a-9fd6-4b4842ba73ed'::uuid, 'sq', 'Një kopje e vetme, por të kriptuar plotësisht'),
  ('110703e5-26c2-5a6a-9fd6-4b4842ba73ed'::uuid, 'en', 'A single copy, but fully encrypted'),
  ('110703e5-26c2-5a6a-9fd6-4b4842ba73ed'::uuid, 'mk', 'Една единствена копија, но целосно шифрирана'),
  ('e2939db2-13fa-578e-b182-22bd8c939ac1'::uuid, 'sq', 'Tre kopje, por të gjitha në pajisjen e sigurimit online'),
  ('e2939db2-13fa-578e-b182-22bd8c939ac1'::uuid, 'en', 'Three copies, but all on the online backup appliance'),
  ('e2939db2-13fa-578e-b182-22bd8c939ac1'::uuid, 'mk', 'Три копии, но сите на уредот за онлајн резервно копирање'),
  ('c274873e-adfa-599b-9f1f-7915b9458f9c'::uuid, 'sq', 'Asnjë test rimkërimi nuk është bërë kurrë'),
  ('c274873e-adfa-599b-9f1f-7915b9458f9c'::uuid, 'en', 'No restore test has ever been performed'),
  ('c274873e-adfa-599b-9f1f-7915b9458f9c'::uuid, 'mk', 'Никогаш не е извршен тест за враќање'),
  ('ecbe7511-ea56-59c3-8236-b2871824bf41'::uuid, 'sq', 'Skedarët e backup-ut nuk hapen dot'),
  ('ecbe7511-ea56-59c3-8236-b2871824bf41'::uuid, 'en', 'The backup files no longer open'),
  ('ecbe7511-ea56-59c3-8236-b2871824bf41'::uuid, 'mk', 'Датотеките од бекапот повеќе не се отвораат'),
  ('cbc16699-3f26-5b9d-b50a-8a6d645c7969'::uuid, 'sq', 'Dështimet raportohen vetëm një herë në muaj'),
  ('cbc16699-3f26-5b9d-b50a-8a6d645c7969'::uuid, 'en', 'Failures are only reported once a month'),
  ('cbc16699-3f26-5b9d-b50a-8a6d645c7969'::uuid, 'mk', 'Неуспесите се пријавуваат само еднаш месечно'),
  ('121a69da-1ddb-53f6-b799-8d360a5c374b'::uuid, 'sq', 'Backup-et ruhen në një server të dedikuar me autentikim'),
  ('121a69da-1ddb-53f6-b799-8d360a5c374b'::uuid, 'en', 'Backups are stored on a dedicated server with authentication'),
  ('121a69da-1ddb-53f6-b799-8d360a5c374b'::uuid, 'mk', 'Бекапите се чуваат на посветен сервер со автентификација'),
  ('a78719b4-7119-562c-b4bf-d41a68c6162c'::uuid, 'sq', 'Backup-et mbahen në një rast të mërzitur dhe kontrollohen javërisht'),
  ('a78719b4-7119-562c-b4bf-d41a68c6162c'::uuid, 'en', 'Backups are kept in a restorable state and checked weekly'),
  ('a78719b4-7119-562c-b4bf-d41a68c6162c'::uuid, 'mk', 'Бекапите се чуваат во состојба што може да се врати и се проверуваат неделно'),
  ('33ea1422-1e7e-568c-873a-0a26fe9668c6'::uuid, 'sq', 'Sinkronizimi e përsëriti fshirjen dhe backup-u duhet testuar për rimkërim'),
  ('33ea1422-1e7e-568c-873a-0a26fe9668c6'::uuid, 'en', 'Synchronisation repeated the deletion and the backup must be restore-tested'),
  ('33ea1422-1e7e-568c-873a-0a26fe9668c6'::uuid, 'mk', 'Синхронизацијата го повтори бришењето и бекапот мора да се тестира за враќање'),
  ('4a81d782-5dff-5fd6-8664-733dc1ad4954'::uuid, 'sq', 'Skedari nuk është fshirë, por thjesht është jashtë rrjetit'),
  ('4a81d782-5dff-5fd6-8664-733dc1ad4954'::uuid, 'en', 'The file is not deleted, it is just off the network'),
  ('4a81d782-5dff-5fd6-8664-733dc1ad4954'::uuid, 'mk', 'Датотеката не е избришена, туку е надвор од мрежата'),
  ('0ac836bd-a999-536f-acd9-9593ea33fa18'::uuid, 'sq', 'Organizata nuk ka nevojë për backup sepse ka cloud'),
  ('0ac836bd-a999-536f-acd9-9593ea33fa18'::uuid, 'en', 'The organisation does not need backups because it has cloud'),
  ('0ac836bd-a999-536f-acd9-9593ea33fa18'::uuid, 'mk', 'Организацијата не треба бекапи бидејќи има облак'),
  ('54ae0285-8f8e-511f-9db2-57004a1eb90a'::uuid, 'sq', 'Backup-i duhet fshirë për të ruajtur hapësirë'),
  ('54ae0285-8f8e-511f-9db2-57004a1eb90a'::uuid, 'en', 'The backup should be deleted to free up space'),
  ('54ae0285-8f8e-511f-9db2-57004a1eb90a'::uuid, 'mk', 'Бекапот треба да се избрише за да се ослобиди простор'),
  ('e656d591-8fa4-5f4e-a496-57fe3421cb60'::uuid, 'sq', 'E pasaktë'),
  ('e656d591-8fa4-5f4e-a496-57fe3421cb60'::uuid, 'en', 'False'),
  ('e656d591-8fa4-5f4e-a496-57fe3421cb60'::uuid, 'mk', 'Неточно'),
  ('c49a8852-8593-54ba-af1c-a14cfc50a878'::uuid, 'sq', 'E saktë'),
  ('c49a8852-8593-54ba-af1c-a14cfc50a878'::uuid, 'en', 'True'),
  ('c49a8852-8593-54ba-af1c-a14cfc50a878'::uuid, 'mk', 'Тачно'),
  ('cd2eea0e-ecab-556b-9a86-6742131239f1'::uuid, 'sq', 'Pranueshmëria e humbjes maksimale të të dhënave'),
  ('cd2eea0e-ecab-556b-9a86-6742131239f1'::uuid, 'en', 'The maximum acceptable data loss'),
  ('cd2eea0e-ecab-556b-9a86-6742131239f1'::uuid, 'mk', 'Максималното прифатливо загубување на податоци'),
  ('6d74c1f4-7d88-5e33-abdf-c6ba6afb6042'::uuid, 'sq', 'Koha maksimale e rikuperimit të shërbimit'),
  ('6d74c1f4-7d88-5e33-abdf-c6ba6afb6042'::uuid, 'en', 'The maximum time to restore service'),
  ('6d74c1f4-7d88-5e33-abdf-c6ba6afb6042'::uuid, 'mk', 'Максималното време за враќање на услугата'),
  ('7f92b4c9-2679-5396-9206-66663cd0bb7e'::uuid, 'sq', 'Numri i pajisjeve që mbështeten nga backup-et'),
  ('7f92b4c9-2679-5396-9206-66663cd0bb7e'::uuid, 'en', 'The number of devices covered by backups'),
  ('7f92b4c9-2679-5396-9206-66663cd0bb7e'::uuid, 'mk', 'Бројот на уреди што се покриени со бекапи'),
  ('9fc3af3c-e8cb-511b-a08c-17283fbebe6d'::uuid, 'sq', 'Tarifa vjetore e pajisjeve së backup-it'),
  ('9fc3af3c-e8cb-511b-a08c-17283fbebe6d'::uuid, 'en', 'The yearly cost of backup devices'),
  ('9fc3af3c-e8cb-511b-a08c-17283fbebe6d'::uuid, 'mk', 'Годишната цена на уредите за бекап'),
  ('d0c84d6a-3aa5-5578-834d-b40d5dd44a8b'::uuid, 'sq', 'Malware përhapet në pajisjet e tjera të rrjetit'),
  ('d0c84d6a-3aa5-5578-834d-b40d5dd44a8b'::uuid, 'en', 'Malware spreads to the other devices on the network'),
  ('d0c84d6a-3aa5-5578-834d-b40d5dd44a8b'::uuid, 'mk', 'Малверот се шири на другите уреди во мрежата'),
  ('712cee1a-c3d7-5a3b-ad96-4301d91b4202'::uuid, 'sq', 'Bateria e pajisjes harxhohet më shpejt'),
  ('712cee1a-c3d7-5a3b-ad96-4301d91b4202'::uuid, 'en', 'The device battery drains faster'),
  ('712cee1a-c3d7-5a3b-ad96-4301d91b4202'::uuid, 'mk', 'Батеријата на уредот се троши побрзо'),
  ('94a77ac6-2515-5998-b5d4-49bbe5b8eb7a'::uuid, 'sq', 'Të dhënat fshihen vetë nga pajisja'),
  ('94a77ac6-2515-5998-b5d4-49bbe5b8eb7a'::uuid, 'en', 'The data deletes itself from the device'),
  ('94a77ac6-2515-5998-b5d4-49bbe5b8eb7a'::uuid, 'mk', 'Податоците сами се бришат од уредот'),
  ('caff05bc-29fe-59a3-a6f1-782bbf7c3d4f'::uuid, 'sq', 'Rrjeti bëhet më i shpejtë'),
  ('caff05bc-29fe-59a3-a6f1-782bbf7c3d4f'::uuid, 'en', 'The network becomes faster'),
  ('caff05bc-29fe-59a3-a6f1-782bbf7c3d4f'::uuid, 'mk', 'Мрежата станува побрза'),
  ('8499cadd-fc87-5a98-b27f-e5afcbc21b24'::uuid, 'sq', 'Regjistrimi i pajisjeve dhe caktimi i përgjegjësit'),
  ('8499cadd-fc87-5a98-b27f-e5afcbc21b24'::uuid, 'en', 'Registering devices and assigning an owner'),
  ('8499cadd-fc87-5a98-b27f-e5afcbc21b24'::uuid, 'mk', 'Регистрација на уредите и назначување одговорно лице'),
  ('3c7db480-40f6-56a8-b42a-d30bc17e65f2'::uuid, 'sq', 'Kriptimi i pajisjeve dhe antivir i përditësuar'),
  ('3c7db480-40f6-56a8-b42a-d30bc17e65f2'::uuid, 'en', 'Encrypting devices and keeping anti-malware updated'),
  ('3c7db480-40f6-56a8-b42a-d30bc17e65f2'::uuid, 'mk', 'Шифрирање на уредите и ажуриран антималвер'),
  ('db16f624-9eca-5b69-b69f-9d35858d4b96'::uuid, 'sq', 'Kufizimi i pajisjeve personale dhe ndalimi i lidhjes së telefonisë'),
  ('db16f624-9eca-5b69-b69f-9d35858d4b96'::uuid, 'en', 'Restricting personal devices and banning phone connection'),
  ('db16f624-9eca-5b69-b69f-9d35858d4b96'::uuid, 'mk', 'Ограничување на лични уреди и забрана за поврзување на телефонот'),
  ('80d700f9-375e-5025-ba5e-29c162410450'::uuid, 'sq', 'Lejimi i pakufizuar i të gjitha pajisjeve për punë'),
  ('80d700f9-375e-5025-ba5e-29c162410450'::uuid, 'en', 'Unrestricted use of all devices for work'),
  ('80d700f9-375e-5025-ba5e-29c162410450'::uuid, 'mk', 'Неконтролирано користење на сите уреди за работа'),
  ('77636990-5518-5996-8c20-30c5d5e37a15'::uuid, 'sq', 'Pagesa e pajisjeve në para të gatshme'),
  ('77636990-5518-5996-8c20-30c5d5e37a15'::uuid, 'en', 'Paying for devices in cash'),
  ('77636990-5518-5996-8c20-30c5d5e37a15'::uuid, 'mk', 'Плаќање на уредите во готовина'),
  ('9433b097-c7e6-52e5-aec2-44f63bf6a983'::uuid, 'sq', 'Të fshihet me metodë të sigurt dhe të kriptohet nëse mbahet për përdorim privat'),
  ('9433b097-c7e6-52e5-aec2-44f63bf6a983'::uuid, 'en', 'To be securely erased and encrypted if kept for private use'),
  ('9433b097-c7e6-52e5-aec2-44f63bf6a983'::uuid, 'mk', 'Да се избрише безбедно и да се шифрира ако се чува за приватна употреба'),
  ('8292de17-767e-5a18-966c-2532f1d82904'::uuid, 'sq', 'Të kthehet i paprekur nëpër zyrinë'),
  ('8292de17-767e-5a18-966c-2532f1d82904'::uuid, 'en', 'To be returned untouched to the office'),
  ('8292de17-767e-5a18-966c-2532f1d82904'::uuid, 'mk', 'Да се врати недопрен во канцеларијата'),
  ('5de344fa-6664-559b-9f4d-c6308ea808ef'::uuid, 'sq', 'Të fshihet vetëm nga dosja, meqë kështu është mjaftueshëm'),
  ('5de344fa-6664-559b-9f4d-c6308ea808ef'::uuid, 'en', 'To be deleted from the folder only, since that is enough'),
  ('5de344fa-6664-559b-9f4d-c6308ea808ef'::uuid, 'mk', 'Да се избрише само од папката, бидејќи тоа е доволно'),
  ('1cd97ffc-cc1d-5206-98a1-141af762b025'::uuid, 'sq', 'T''i ndërtohet vetë çmimi për ta mbajtur si pajisje personale'),
  ('1cd97ffc-cc1d-5206-98a1-141af762b025'::uuid, 'en', 'To be repainted personally and kept as a personal device'),
  ('1cd97ffc-cc1d-5206-98a1-141af762b025'::uuid, 'mk', 'Да се префарба лично и да се чува како личен уред'),
  ('8e0e8e8e-2710-57c5-a009-e52b14712e27'::uuid, 'sq', 'E pasaktë'),
  ('8e0e8e8e-2710-57c5-a009-e52b14712e27'::uuid, 'en', 'False'),
  ('8e0e8e8e-2710-57c5-a009-e52b14712e27'::uuid, 'mk', 'Неточно'),
  ('a83c72c4-b3ff-5910-8685-dbe62717a43c'::uuid, 'sq', 'E saktë'),
  ('a83c72c4-b3ff-5910-8685-dbe62717a43c'::uuid, 'en', 'True'),
  ('a83c72c4-b3ff-5910-8685-dbe62717a43c'::uuid, 'mk', 'Тачно'),
  ('9d9eed58-d23f-5048-ba20-172f24e37e1f'::uuid, 'sq', 'Sepa të dhëna pa çelësin është e pakuptueshme, kudo që të jetë pajisja'),
  ('9d9eed58-d23f-5048-ba20-172f24e37e1f'::uuid, 'en', 'Because data without the key is unintelligible wherever the device is'),
  ('9d9eed58-d23f-5048-ba20-172f24e37e1f'::uuid, 'mk', 'Затоа податокот без клуч е неразбирлив, каде и да се наоѓа уредот'),
  ('98982dc9-c788-508d-93cd-4d697b1e2e4e'::uuid, 'sq', 'Sepa pajisja ka pasur kriptim të integruar nga fabrika'),
  ('98982dc9-c788-508d-93cd-4d697b1e2e4e'::uuid, 'en', 'Because the device has factory-embedded encryption'),
  ('98982dc9-c788-508d-93cd-4d697b1e2e4e'::uuid, 'mk', 'Затоа уредот има фабрички вградено шифрирање'),
  ('532b17b0-2aad-5d3c-9a5f-59ffbc3843b3'::uuid, 'sq', 'Sepa të dhënat zhvillohen vetëm në rrjetin e organizatës'),
  ('532b17b0-2aad-5d3c-9a5f-59ffbc3843b3'::uuid, 'en', 'Because the data only develops on the organisation''s network'),
  ('532b17b0-2aad-5d3c-9a5f-59ffbc3843b3'::uuid, 'mk', 'Затоа податоците се развиваат само во мрежата на организацијата'),
  ('b636b1a0-a69c-5077-9118-5c2717b45218'::uuid, 'sq', 'Sepa pajisja u fshih nga kompania para se të humbte'),
  ('b636b1a0-a69c-5077-9118-5c2717b45218'::uuid, 'en', 'Because the company wiped the device before it was lost'),
  ('b636b1a0-a69c-5077-9118-5c2717b45218'::uuid, 'mk', 'Затоа компанијата го избриша уредот пред да се изгуби'),
  ('5dd69da8-ee92-5fe4-95d5-beabe6d50c46'::uuid, 'sq', 'Identifiko pajisjen dhe çaktivizoje nga distanca, pastaj ndërprit sesionet'),
  ('5dd69da8-ee92-5fe4-95d5-beabe6d50c46'::uuid, 'en', 'Identify the device and disable it remotely, then terminate sessions'),
  ('5dd69da8-ee92-5fe4-95d5-beabe6d50c46'::uuid, 'mk', 'Идентификувај го уредот и оневозможи го оддалечено, потоа прекини ги сесиите'),
  ('a8ac93ac-4eeb-5019-9e61-9d670daa5f9a'::uuid, 'sq', 'Kliko lidhjen e mesazhit dhe identifikohu për të kontrolluar nëse është e vërtetë'),
  ('a8ac93ac-4eeb-5019-9e61-9d670daa5f9a'::uuid, 'en', 'Click the link in the message and sign in to check if it is real'),
  ('a8ac93ac-4eeb-5019-9e61-9d670daa5f9a'::uuid, 'mk', 'Кликни го линкот од пораката и најави се за да провериш дали е вистински'),
  ('4d4a8778-b5df-50ad-8b1a-451a87a1d051'::uuid, 'sq', 'Prite deri në fund të ditës nëse dikush e kthen laptop-in'),
  ('4d4a8778-b5df-50ad-8b1a-451a87a1d051'::uuid, 'en', 'Wait until the end of the day in case someone returns the laptop'),
  ('4d4a8778-b5df-50ad-8b1a-451a87a1d051'::uuid, 'mk', 'Почекај до крајот на денот во случај некој да го врати лаптопот'),
  ('a418329a-d09d-507d-b0d5-e3a5c43c2d39'::uuid, 'sq', 'Ndërro vetëm fjalëkalimin dhe vazhdo punën normalisht'),
  ('a418329a-d09d-507d-b0d5-e3a5c43c2d39'::uuid, 'en', 'Only change the password and continue working normally'),
  ('a418329a-d09d-507d-b0d5-e3a5c43c2d39'::uuid, 'mk', 'Смени ја само лозинката и продолжи нормално со работа'),
  ('34089cb0-b1bc-5018-bed8-93ddf8a44d9a'::uuid, 'sq', 'Emrin dhe adresën e postës, që mund të përdoren për mesazhe të personalizuara'),
  ('34089cb0-b1bc-5018-bed8-93ddf8a44d9a'::uuid, 'en', 'The name and email address, which can be used for personalised messages'),
  ('34089cb0-b1bc-5018-bed8-93ddf8a44d9a'::uuid, 'mk', 'Името и е-поштата, кои можат да се користат за персонализирани пораки'),
  ('144ef3b4-939c-5df1-bf7f-ac274565e7f5'::uuid, 'sq', 'Të dhënat e kartelës bankare të hyrjes në rrjetin e brendshëm'),
  ('144ef3b4-939c-5df1-bf7f-ac274565e7f5'::uuid, 'en', 'The bank card details for the corporate network login'),
  ('144ef3b4-939c-5df1-bf7f-ac274565e7f5'::uuid, 'mk', 'Податоците од банковската картичка за најава во внатрешната мрежа'),
  ('ef7913ee-1639-5563-8326-1d76894e30c1'::uuid, 'sq', 'Emrin e punonjësit dhe ID-në e punës për të maskuar identitetin e vërtetë'),
  ('ef7913ee-1639-5563-8326-1d76894e30c1'::uuid, 'en', 'The employee name and work ID to disguise the real identity'),
  ('ef7913ee-1639-5563-8326-1d76894e30c1'::uuid, 'mk', 'Името на вработениот и работната бројка за да се прикрие вистинскиот идентитет'),
  ('a4c6eeab-aae9-5277-a779-1a348fccaf1b'::uuid, 'sq', 'Asnjë informacion të dobishëm për sulmuesin'),
  ('a4c6eeab-aae9-5277-a779-1a348fccaf1b'::uuid, 'en', 'No useful information for the attacker'),
  ('a4c6eeab-aae9-5277-a779-1a348fccaf1b'::uuid, 'mk', 'Никаква корисна информација за нападувачот'),
  ('89e87152-1fdb-5c6e-8f71-2f81e0716185'::uuid, 'sq', 'Vetëm humbja e kohës së punës deri në zëvendësimin e pajisjes'),
  ('89e87152-1fdb-5c6e-8f71-2f81e0716185'::uuid, 'en', 'Only lost working time until the device is replaced'),
  ('89e87152-1fdb-5c6e-8f71-2f81e0716185'::uuid, 'mk', 'Само изгубено работно време до замена на уредот'),
  ('258e1c31-f648-5a30-a7d1-f3eeb6b4aff2'::uuid, 'sq', 'Aksesi i plotë në sesionet e hapura dhe në të dhënat e ruajtura pa mbrojtje'),
  ('258e1c31-f648-5a30-a7d1-f3eeb6b4aff2'::uuid, 'en', 'Full access to the open sessions and to the stored data without protection'),
  ('258e1c31-f648-5a30-a7d1-f3eeb6b4aff2'::uuid, 'mk', 'Целосен пристап до отворените сесии и до зачуваните податоци без заштита'),
  ('69f8c964-f99a-5518-adb9-f76a3fb9a2ab'::uuid, 'sq', 'Rreziku është vetëm nëse rrëfizohet sinjali i Wi-Fi'),
  ('69f8c964-f99a-5518-adb9-f76a3fb9a2ab'::uuid, 'en', 'The risk exists only if the Wi-Fi signal is weak'),
  ('69f8c964-f99a-5518-adb9-f76a3fb9a2ab'::uuid, 'mk', 'Ризикот постои само ако сигналот на Wi-Fi е слаб'),
  ('a8f39fcf-523c-5d55-b263-82c227940d2d'::uuid, 'sq', 'Pajisja mbetet e sigurt sepse ka antivirus të instaluar'),
  ('a8f39fcf-523c-5d55-b263-82c227940d2d'::uuid, 'en', 'The device remains secure because antivirus is installed'),
  ('a8f39fcf-523c-5d55-b263-82c227940d2d'::uuid, 'mk', 'Уредот останува безбеден бидејќи има инсталиран антивирус'),
  ('4e0f9f56-b312-50d5-bbc3-c6909aee9249'::uuid, 'sq', 'E saktë'),
  ('4e0f9f56-b312-50d5-bbc3-c6909aee9249'::uuid, 'en', 'True'),
  ('4e0f9f56-b312-50d5-bbc3-c6909aee9249'::uuid, 'mk', 'Тачно'),
  ('df193336-5937-50f5-b125-64123e426a4f'::uuid, 'sq', 'E pasaktë'),
  ('df193336-5937-50f5-b125-64123e426a4f'::uuid, 'en', 'False'),
  ('df193336-5937-50f5-b125-64123e426a4f'::uuid, 'mk', 'Неточно'),
  ('554c80a5-0293-5fcf-ac35-afd828d6bfbc'::uuid, 'sq', 'Asgjë, sepse fjalëkalimi i ri e bën të pavështshme përdorimin e tyre'),
  ('554c80a5-0293-5fcf-ac35-afd828d6bfbc'::uuid, 'en', 'Nothing, because the new password makes them unusable'),
  ('554c80a5-0293-5fcf-ac35-afd828d6bfbc'::uuid, 'mk', 'Ништо, бидејќи новата лозинка ги прави неупотребливи'),
  ('8fec6e62-6782-5a19-83af-335429d4d9cd'::uuid, 'sq', 'Bllokohen kartelat nga banka dhe ndërrohen kredencialet e ndërbytura'),
  ('8fec6e62-6782-5a19-83af-335429d4d9cd'::uuid, 'en', 'The bank cards are blocked and the exposed credentials are changed'),
  ('8fec6e62-6782-5a19-83af-335429d4d9cd'::uuid, 'mk', 'Банковските картички се блокираат и изложените податоци за најава се менуваат'),
  ('705687a0-a765-56a3-ab1e-5f5b41b67138'::uuid, 'sq', 'Ruhen si më parë derisa pajisja të gjendet për t''i fshirë'),
  ('705687a0-a765-56a3-ab1e-5f5b41b67138'::uuid, 'en', 'They are kept as is until the device is found and deleted'),
  ('705687a0-a765-56a3-ab1e-5f5b41b67138'::uuid, 'mk', 'Остануваат како што се до откривањето на уредот и бришењето'),
  ('195b0d57-f3e6-50c9-a4d1-2590c787efc1'::uuid, 'sq', 'Ndërrohet vetëm fjalëkalimi i postës elektronike'),
  ('195b0d57-f3e6-50c9-a4d1-2590c787efc1'::uuid, 'en', 'Only the email password is changed'),
  ('195b0d57-f3e6-50c9-a4d1-2590c787efc1'::uuid, 'mk', 'Се менува само лозинката за е-поштата'),
  ('d395d07c-bc23-5702-be1a-5a89cb5005fb'::uuid, 'sq', 'I rastësishmi nuk ka pasoja ligjore dhe asnjëherë nuk kërkon veprim'),
  ('d395d07c-bc23-5702-be1a-5a89cb5005fb'::uuid, 'en', 'The accidental one has no legal consequence and never requires action'),
  ('d395d07c-bc23-5702-be1a-5a89cb5005fb'::uuid, 'mk', 'Случајниот нема правна последица и никогаш не бара постапување'),
  ('b289f730-18cc-5886-834d-e81fef9afb04'::uuid, 'sq', 'Të qëllimshmi përfshin qëllim për të përfituar ose për të dëmtuar'),
  ('b289f730-18cc-5886-834d-e81fef9afb04'::uuid, 'en', 'The intentional one involves intent to benefit or to cause damage'),
  ('b289f730-18cc-5886-834d-e81fef9afb04'::uuid, 'mk', 'Намерниот вклучува намера за добивка или за нанесување штета'),
  ('910eddb2-15c4-5ed7-8cc5-8f78e742e1b2'::uuid, 'sq', 'I rastësishmi është gjithmonë më i rrezikshëm se i qëllimshmi'),
  ('910eddb2-15c4-5ed7-8cc5-8f78e742e1b2'::uuid, 'en', 'The accidental one is always more dangerous than the intentional one'),
  ('910eddb2-15c4-5ed7-8cc5-8f78e742e1b2'::uuid, 'mk', 'Случајниот секогаш е опаснија од намерниот'),
  ('4f0199b6-d5f1-5060-9e73-f59b81dd354d'::uuid, 'sq', 'I qëllimshmi zbulohet vetëm kur ka dëmtuar të dhëna financiare'),
  ('4f0199b6-d5f1-5060-9e73-f59b81dd354d'::uuid, 'en', 'The intentional one is discovered only after financial data is damaged'),
  ('4f0199b6-d5f1-5060-9e73-f59b81dd354d'::uuid, 'mk', 'Намерниот се открива само по оштетувањето на финансиски податоци'),
  ('6083b496-877b-5c81-9547-11800af54752'::uuid, 'sq', 'Shkarkime të mëdha në një kohë shumë të shkurtër'),
  ('6083b496-877b-5c81-9547-11800af54752'::uuid, 'en', 'Large downloads within a very short time'),
  ('6083b496-877b-5c81-9547-11800af54752'::uuid, 'mk', 'Големи подигнувања во многу кратко време'),
  ('9dc3898d-7670-575e-a22f-500b932081c7'::uuid, 'sq', 'Qasje në dosje që nuk përputhen me rolin e punës'),
  ('9dc3898d-7670-575e-a22f-500b932081c7'::uuid, 'en', 'Access to folders that do not match the work role'),
  ('9dc3898d-7670-575e-a22f-500b932081c7'::uuid, 'mk', 'Пристап до папки што не одговараат на улогата на работа'),
  ('9c94708d-8828-55a5-8474-f6ba18db2c87'::uuid, 'sq', 'Ndryshim i papritmas i fjalëkalimit të punës'),
  ('9c94708d-8828-55a5-8474-f6ba18db2c87'::uuid, 'en', 'An unexpected change of the work password'),
  ('9c94708d-8828-55a5-8474-f6ba18db2c87'::uuid, 'mk', 'Ненадежна промена на работната лозинка'),
  ('436688d6-8578-5101-9377-73eeb94dcd54'::uuid, 'sq', 'Përdorimi i postës elektronike gjatë orarit normal të punës'),
  ('436688d6-8578-5101-9377-73eeb94dcd54'::uuid, 'en', 'Use of email during normal working hours'),
  ('436688d6-8578-5101-9377-73eeb94dcd54'::uuid, 'mk', 'Користење е-пошта во вообичаените работни часови'),
  ('70cc58c6-aade-5b23-a957-c05cff28e308'::uuid, 'sq', 'Menjëherë ndalohet çdo qasje e tij dhe punëdhënësi njoftohet për shkarkimin'),
  ('70cc58c6-aade-5b23-a957-c05cff28e308'::uuid, 'en', 'Block all their access immediately and notify the employer about the download'),
  ('70cc58c6-aade-5b23-a957-c05cff28e308'::uuid, 'mk', 'Веднаш се блокира целиот пристап и работодавачот се известува за подигнувањето'),
  ('6a555306-d3fe-58f5-bb97-b559b94b795b'::uuid, 'sq', 'Dokumentohen faktet, kontrollohet nëse dosja i përket detyrës, dhe pyetet punonjësi pa akuzë'),
  ('6a555306-d3fe-58f5-bb97-b559b94b795b'::uuid, 'en', 'Document the facts, check whether the folder matches the job duties, and question the employee without accusation'),
  ('6a555306-d3fe-58f5-bb97-b559b94b795b'::uuid, 'mk', 'Се документираат фактите, се проверува дали папката соодветствува на задачите и вработениот се прашува без обвинување'),
  ('1f1609d8-034c-5bd7-b810-c000ad66236a'::uuid, 'sq', 'Shkarkimet shihen si zakon dhe nuk raportohen, sepse IT nuk ka kohë'),
  ('1f1609d8-034c-5bd7-b810-c000ad66236a'::uuid, 'en', 'The downloads are treated as routine and not reported, because IT has no time'),
  ('1f1609d8-034c-5bd7-b810-c000ad66236a'::uuid, 'mk', 'Подигнувањата се сметат за рутина и не се пријавуваат, бидејќи ИТ нема време'),
  ('236043d9-3f9f-59ab-9b61-1e4932a3df11'::uuid, 'sq', 'Ndërpriten të gjitha licencat e organizatës për një ngjarje të vetëm'),
  ('236043d9-3f9f-59ab-9b61-1e4932a3df11'::uuid, 'en', 'All organisation licences are suspended for a single event'),
  ('236043d9-3f9f-59ab-9b61-1e4932a3df11'::uuid, 'mk', 'Сите лиценци на организацијата се суспендираат за еден единствен настан'),
  ('88d8e112-893b-5681-afdd-7b4dca24b7ab'::uuid, 'sq', 'E saktë'),
  ('88d8e112-893b-5681-afdd-7b4dca24b7ab'::uuid, 'en', 'True'),
  ('88d8e112-893b-5681-afdd-7b4dca24b7ab'::uuid, 'mk', 'Тачно'),
  ('a8c5e5e5-f4d3-5b28-887e-7942d9bf7215'::uuid, 'sq', 'E pasaktë'),
  ('a8c5e5e5-f4d3-5b28-887e-7942d9bf7215'::uuid, 'en', 'False'),
  ('a8c5e5e5-f4d3-5b28-887e-7942d9bf7215'::uuid, 'mk', 'Неточно'),
  ('bf97c2f0-e7ba-5aa2-ae9a-fe82591ab7db'::uuid, 'sq', 'Lejim i përkohshëm për të dërguar materialin me postë elektronike'),
  ('bf97c2f0-e7ba-5aa2-ae9a-fe82591ab7db'::uuid, 'en', 'A temporary permission to email the material'),
  ('bf97c2f0-e7ba-5aa2-ae9a-fe82591ab7db'::uuid, 'mk', 'Привремено дозволување за испраќање на материјалот по е-пошта'),
  ('a9f4a817-442a-5691-b1f1-c47832a08b89'::uuid, 'sq', 'Një mjet të sigurt dhe të enkriptuar për punën jashtë zyrës'),
  ('a9f4a817-442a-5691-b1f1-c47832a08b89'::uuid, 'en', 'A secure, encrypted means for working outside the office'),
  ('a9f4a817-442a-5691-b1f1-c47832a08b89'::uuid, 'mk', 'Безбеден и шифриран начин за работа надвор од канцеларијата'),
  ('fe71b5c3-8980-5a7e-b93e-9bbeb8ddda54'::uuid, 'sq', 'Ndalesa për të diskutuar çdo temë me klientë jashtë zyrës'),
  ('fe71b5c3-8980-5a7e-b93e-9bbeb8ddda54'::uuid, 'en', 'A rule that all client topics may not be discussed outside the office'),
  ('fe71b5c3-8980-5a7e-b93e-9bbeb8ddda54'::uuid, 'mk', 'Правило дека сите теми со клиенти не можат да се дискутираат надвор од канцеларијата'),
  ('dbe749c1-a038-5fd6-9831-42c7915eefdf'::uuid, 'sq', 'Leje për të përdorur një pajisje personale të siguruar vetë'),
  ('dbe749c1-a038-5fd6-9831-42c7915eefdf'::uuid, 'en', 'Permission to use a personal device secured by themselves'),
  ('dbe749c1-a038-5fd6-9831-42c7915eefdf'::uuid, 'mk', 'Дозвола да се користи личен уред што самиот го обезбедува'),
  ('16959825-9b6c-5a78-8f15-c92c5221e0b9'::uuid, 'sq', 'Një backup i vetëm në të njëjtin disk është i mjaftueshëm'),
  ('16959825-9b6c-5a78-8f15-c92c5221e0b9'::uuid, 'en', 'One backup on the same disk is enough'),
  ('16959825-9b6c-5a78-8f15-c92c5221e0b9'::uuid, 'mk', 'Еден backup на истиот диск е доволен'),
  ('7a8a5a64-7131-58b9-a133-e6eb168b9f43'::uuid, 'sq', 'Tri kopje: një në vend tjetër, një e izoluar offline dhe një e testuar rregullisht'),
  ('7a8a5a64-7131-58b9-a133-e6eb168b9f43'::uuid, 'en', 'Three copies: one elsewhere, one offline and isolated, and one tested regularly'),
  ('7a8a5a64-7131-58b9-a133-e6eb168b9f43'::uuid, 'mk', 'Три копии: една на друго место, една офлајн и изолирана, и една редовно тестирана'),
  ('40229b4e-fb0b-5037-ae46-b8105a916a04'::uuid, 'sq', 'Mjafton backup-i ditor, sepse ransomware-i nuk prek backup-et'),
  ('40229b4e-fb0b-5037-ae46-b8105a916a04'::uuid, 'en', 'A daily backup is enough, because ransomware does not touch backups'),
  ('40229b4e-fb0b-5037-ae46-b8105a916a04'::uuid, 'mk', 'Доволен е дневниот backup, бидејќи ransomware не ги допира backup-ите'),
  ('2fd90ece-d5f5-5151-9c43-5c91b4afe68b'::uuid, 'sq', 'Backup-et duhet të jenë të fshehura për të penguar vjedhjen nga brenda'),
  ('2fd90ece-d5f5-5151-9c43-5c91b4afe68b'::uuid, 'en', 'Backups should be hidden to prevent insider theft'),
  ('2fd90ece-d5f5-5151-9c43-5c91b4afe68b'::uuid, 'mk', 'Backup-ите треба да се скриваат за да се спречи крадежот одвнатре'),
  ('0bb8ea11-3270-5405-aa45-e33fa608f22b'::uuid, 'sq', 'Kalimi i kabllove përmes kanaleve ose ruajtja e tyre pas përdorimit'),
  ('0bb8ea11-3270-5405-aa45-e33fa608f22b'::uuid, 'en', 'Routing cables through channels or stowing them after use'),
  ('0bb8ea11-3270-5405-aa45-e33fa608f22b'::uuid, 'mk', 'Спроведување на каблите низ канали или чување по употреба'),
  ('9ff8a2ca-bf64-53b1-82fc-83073c0286ae'::uuid, 'sq', 'Loket dhe dokumentet me kredenciale të mbahen në vend të sigurt'),
  ('9ff8a2ca-bf64-53b1-82fc-83073c0286ae'::uuid, 'en', 'Keys and documents with credentials kept in a secure place'),
  ('9ff8a2ca-bf64-53b1-82fc-83073c0286ae'::uuid, 'mk', 'Клучевите и документите со податоци за најава се чуваат на безбедно место'),
  ('1a33a0e9-16ba-53a0-b0a1-fac6945e0648'::uuid, 'sq', 'Ekrani mbyllet ose bllokohet kur puna ndalet në hapësirë publike'),
  ('1a33a0e9-16ba-53a0-b0a1-fac6945e0648'::uuid, 'en', 'The screen is locked or closed when work stops in public spaces'),
  ('1a33a0e9-16ba-53a0-b0a1-fac6945e0648'::uuid, 'mk', 'Екранот се заклучува или се гаси кога работата запира на јавни места'),
  ('95dc8935-c1e4-5179-8852-1635aa69e3e8'::uuid, 'sq', 'Mbajtja e të gjitha pajisjeve të punës në një tavolinë të vetme'),
  ('95dc8935-c1e4-5179-8852-1635aa69e3e8'::uuid, 'en', 'Keeping all work devices on one single table'),
  ('95dc8935-c1e4-5179-8852-1635aa69e3e8'::uuid, 'mk', 'Држење на сите работни уреди на една единствена маса'),
  ('4db15473-90d1-5aab-9c12-913bd581bf73'::uuid, 'sq', 'Të shkaktohet menjëherë ndërprerja e rrjetit për të ndaluar përhapjen'),
  ('4db15473-90d1-5aab-9c12-913bd581bf73'::uuid, 'en', 'Immediately disconnect the network to stop the spread'),
  ('4db15473-90d1-5aab-9c12-913bd581bf73'::uuid, 'mk', 'Веднаш да се прекине мрежата за да се запри ширењето'),
  ('5fa6cd9e-85bb-539f-be23-ee5e5541a170'::uuid, 'sq', 'Të fshihet njoftimi që punonjësit të mos u bëjnë ankth'),
  ('5fa6cd9e-85bb-539f-be23-ee5e5541a170'::uuid, 'en', 'Hide the notice so employees are not alarmed'),
  ('5fa6cd9e-85bb-539f-be23-ee5e5541a170'::uuid, 'mk', 'Да се прикрие известувањето за да не се исплашат вработените'),
  ('dc0ebb4c-35c8-5066-bdd9-1e5e393a0a5f'::uuid, 'sq', 'Të pagukshë shpërblimin për të zgjidhur sa më shpejt'),
  ('dc0ebb4c-35c8-5066-bdd9-1e5e393a0a5f'::uuid, 'en', 'Pay the ransom to resolve it as quickly as possible'),
  ('dc0ebb4c-35c8-5066-bdd9-1e5e393a0a5f'::uuid, 'mk', 'Да се плати откупот за да се реши што е можно поскоро'),
  ('7ef065b8-0742-53b3-a6c5-2044245a3a78'::uuid, 'sq', 'Të fshihen të gjitha skedarët e kodifikuar dhe të nisë ri'),
  ('7ef065b8-0742-53b3-a6c5-2044245a3a78'::uuid, 'en', 'Delete all encrypted files and start over'),
  ('7ef065b8-0742-53b3-a6c5-2044245a3a78'::uuid, 'mk', 'Да се избришат сите шифрирани датотеки и да се почне со ново'),
  ('b19c2c1b-cea2-5871-9a2f-611b609211ac'::uuid, 'sq', 'E saktë'),
  ('b19c2c1b-cea2-5871-9a2f-611b609211ac'::uuid, 'en', 'True'),
  ('b19c2c1b-cea2-5871-9a2f-611b609211ac'::uuid, 'mk', 'Тачно'),
  ('2fe7a02d-db54-5dee-923b-67ea1e390cf4'::uuid, 'sq', 'E pasaktë'),
  ('2fe7a02d-db54-5dee-923b-67ea1e390cf4'::uuid, 'en', 'False'),
  ('2fe7a02d-db54-5dee-923b-67ea1e390cf4'::uuid, 'mk', 'Неточно'),
  ('5dbae7a5-8df5-5c30-a7d3-2f98cc31a29f'::uuid, 'sq', 'Të fshihet çdo skedar i dyshuar'),
  ('5dbae7a5-8df5-5c30-a7d3-2f98cc31a29f'::uuid, 'en', 'Delete every suspect file'),
  ('5dbae7a5-8df5-5c30-a7d3-2f98cc31a29f'::uuid, 'mk', 'Да се избрише секоја сомнежна датотека'),
  ('e31318bc-b900-5f55-ba7b-b3d0f4eec8a6'::uuid, 'sq', 'Të ndërrohet pajisja ose të fshihet ndonjë provë para udhëzimeve të ekipit'),
  ('e31318bc-b900-5f55-ba7b-b3d0f4eec8a6'::uuid, 'en', 'Replace the device or destroy any evidence before the team’s instructions'),
  ('e31318bc-b900-5f55-ba7b-b3d0f4eec8a6'::uuid, 'mk', 'Да се замени уредот или да се уништи доказ пред упатствата на тимот'),
  ('26f8000f-3e44-5876-bbad-226c93c36e25'::uuid, 'sq', 'Të rregullohet pajisja menjëherë nëse nuk ka shumë punë'),
  ('26f8000f-3e44-5876-bbad-226c93c36e25'::uuid, 'en', 'Fix the device immediately if there is no urgent work'),
  ('26f8000f-3e44-5876-bbad-226c93c36e25'::uuid, 'mk', 'Да се поправи уредот веднаш ако нема итна работа'),
  ('df719c3c-52e8-519c-9b7d-1dddb41c6027'::uuid, 'sq', 'Të pritet gjithmonë deri në ardhjen e ekipit të IT'),
  ('df719c3c-52e8-519c-9b7d-1dddb41c6027'::uuid, 'en', 'Always wait for the IT team to arrive'),
  ('df719c3c-52e8-519c-9b7d-1dddb41c6027'::uuid, 'mk', 'Секогаш да се чека пристигањето на ИТ тимот')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ------------------------------------------------------------ exam_questions
insert into public.exam_questions (id, course_id, type, sort_order, points)
select v.id, c.id, v.type, v.sort_order, v.points
from (values
  ('de5edbb2-411f-5491-9f77-97f816fe230d'::uuid, 'single', 1, 10),
  ('39434509-f3da-5731-bd2f-1f372d802926'::uuid, 'multi', 2, 10),
  ('984bb07a-c923-5151-841d-1482b489724a'::uuid, 'scenario', 3, 10),
  ('d584b348-8538-5b64-9728-4872d246676b'::uuid, 'true_false', 4, 10),
  ('6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, 'multi', 5, 10),
  ('a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, 'single', 6, 10),
  ('bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, 'multi', 7, 10),
  ('a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, 'scenario', 8, 10),
  ('6d755f78-3350-51f8-ba7b-7de8567156a2'::uuid, 'true_false', 9, 10),
  ('2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, 'single', 10, 10),
  ('7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, 'single', 11, 10),
  ('e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, 'multi', 12, 15),
  ('b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, 'scenario', 13, 15),
  ('15d7f9b8-a9f3-5611-8e27-045aeb2af26b'::uuid, 'true_false', 14, 10),
  ('ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, 'single', 15, 10),
  ('c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, 'single', 16, 10),
  ('b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, 'multi', 17, 15),
  ('b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, 'scenario', 18, 15),
  ('7eb53a73-faee-5f55-99fe-840993e10b0d'::uuid, 'true_false', 19, 10),
  ('28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, 'single', 20, 10)
) as v(id, type, sort_order, points)
cross join (select id from public.courses where slug = 'device-network-security') c
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ exam_question_translations
insert into public.exam_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('de5edbb2-411f-5491-9f77-97f816fe230d'::uuid, 'sq', 'Një koleg dëgjon se ka gjetur një aplikacion falas për “pastrimin” e telefonit dhe do ta ndajë me grupin. Çfarë duhet të bëjë punonjësi?', 'Kolegu është i njohur dhe ka qenë përgjegjës për pajisjet e ekipit, prandaj besimi ndaj tij është i lartë.', 'Besimi te kolegu nuk zëvendëson kontrollin e burimit. Ku gjendet: te ''Vetëm nga burime të besueshme''.'),
  ('de5edbb2-411f-5491-9f77-97f816fe230d'::uuid, 'en', 'A colleague says he found a free app to “clean” the phone and offers to share it with the group. What should the employee do?', 'The colleague is well known and has been responsible for the team’s devices, so the trust towards him is high.', 'Trust in a colleague does not replace checking the source. Find this: in ''Only from trusted sources''.'),
  ('de5edbb2-411f-5491-9f77-97f816fe230d'::uuid, 'mk', 'Еден колега вели дека нашал бесплатна апликација за „чистење” на телефонот и сака да ја сподели со групата. Што треба да направи вработениот?', 'Колегата е добро познат и бил одговорен за уредите на тимот, па довербата кон него е висока.', 'Довербата во колегата не ја замена за проверката на изворот. Каде се наоѓа: во делот „Само од доверливи извори”.'),
  ('39434509-f3da-5731-bd2f-1f372d802926'::uuid, 'sq', 'Cili janë shenjat që një pajisje ka mbetur pa përditësuar? Zgjidhni të gjitha opsionet që vlejnë.', 'Në listën e kontrollit të muajit nuk ka asnjë shënim për përditësime, edhe pse pajisjet kanë qenë në përdorim çdo ditë.', 'Versioni i vjetër dhe njoftimi i harruar janë shenjat. Ku gjendet: te shembulli praktik i leksionit të parë.'),
  ('39434509-f3da-5731-bd2f-1f372d802926'::uuid, 'en', 'Which signs show that a device has not been updated? Select all options that apply.', 'The monthly checklist has no note about updates, even though the devices have been used every day.', 'The old version and the ignored notice are the signs. Find this: in the practical example of the first lesson.'),
  ('39434509-f3da-5731-bd2f-1f372d802926'::uuid, 'mk', 'Кои се знаци дека еден уред не е ажуриран? Изберете ги сите точни одговори.', 'На месечниот контролен список нема ниту една забелешка за ажурирања, иако уредите се користеле секој ден.', 'Старата верзија и заборавеното известување се знаците. Каде се наоѓа: во примерот од практиката во првиот лекс.'),
  ('984bb07a-c923-5151-841d-1482b489724a'::uuid, 'sq', 'Një laptop pune i rinovuar vjen nga servisi ku u ndërrua disku. Në ekran kërkohet një fjalëkalim që pronari nuk e njeh. Çfarë duhet bërë?', 'Zëvendësi i servisit thotë se mund ta zhbërthejë diskun me pak punë, por kërkon një pagesë shtesë. Pronari ka ruajtur vetëm fjalëkalimin e llogarisë, jo çelësin e kriptimit.', 'Çelësi i kriptimit nuk zbërthehet me përpjekje ose para. Ku gjendet: te ''Kriptimi: diskut që nuk lexohet''.'),
  ('984bb07a-c923-5151-841d-1482b489724a'::uuid, 'en', 'A refurbished work laptop comes back from the service where its disk was replaced. The screen asks for a password the owner does not know. What should be done?', 'The service representative says the disk can be unlocked with a little work, but asks for extra money. The owner has saved only the account password, not the encryption key.', 'An encryption key is not unlocked by effort or money. Find this: in ''Encryption: a disk nobody can read''.'),
  ('984bb07a-c923-5151-841d-1482b489724a'::uuid, 'mk', 'Реновиран работен лаптоп се враќа од сервисот каде што е заменен дискот. На екранот се бара лозинка што сопственикот не ја знае. Што треба да се направи?', 'Претставникот на сервисот вели дека дискот може да се отклучи со малку работа, но бара дополнителни пари. Сопственикот го зачувал само лозинката за сметката, не и клучот за шифрирање.', 'Клучот за шифрирање не се отвора со напор или со пари. Каде се наоѓа: во делот „Шифрирање: диск што никој не може да го прочита”.'),
  ('d584b348-8538-5b64-9728-4872d246676b'::uuid, 'sq', 'Nëse pajisja është e kriptuar dhe ka një bllokim të fortë, askush nuk mund të lexojë mesazhet edhe nëse e heq pajisjen.', 'Telefoni është gjetur jashtë dhe pronari nuk e ka parë askënd tjetër ta hapë atë para se të arrijë te ndihma e policisë.', 'Kriptimi mbulon edhe mesazhet, jo vetëm fotot. Ku gjendet: te shembulli i fjalëkalimit në ''Kriptimi: diskut që nuk lexohet''.'),
  ('d584b348-8538-5b64-9728-4872d246676b'::uuid, 'en', 'If the device is encrypted and has a strong lock, nobody can read the messages even if they take the device away.', 'The phone was found outside and the owner has not seen anyone else open it before the police arrived.', 'Encryption covers the messages too, not only the photos. Find this: in the password example in ''Encryption: a disk nobody can read''.'),
  ('d584b348-8538-5b64-9728-4872d246676b'::uuid, 'mk', 'Ако уредот е шифриран и има силно заклучување, никој не може да ги прочита пораките дури и ако го однесе уредот.', 'Телефонот е пронајден надвор и сопственикот не видел никој друг да го отвори пред да пристигне полицијата.', 'Шифрирањето ги покрива и пораките, не само фотографиите. Каде се наоѓа: во примерот со лозинката во „Шифрирање: диск што никој не може да го прочита”.'),
  ('6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, 'sq', 'Si mund ta mbani baterinë e telefonit në gjendje më të mirë? Zgjidhni të gjitha opsionet që vlejnë.', 'Telefoni gjithnjë ka qenë i lidhur në karikues gjatë natës dhe i lënë në sallën e takimeve ku është nxehtë.', 'Ngarkimi i vazhdueshëm dhe nxehtësia janë problemet kryesore. Ku gjendet: te pika 4 e listës ''Kur nuk jeni pranë pajisjes''.'),
  ('6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, 'en', 'How can you keep the phone battery in better shape? Select all options that apply.', 'The phone has always been plugged in overnight and left in the meeting room where it gets hot.', 'Constant charging and heat are the two real problems. Find this: in point 4 of the list ''When you are away from the device''.'),
  ('6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, 'mk', 'Како да ја одржувате батеријата на телефонот во подобра состојба? Изберете ги сите точни одговори.', 'Телефонот секогаш бил приключен преку ноќ и остануван во салата за состаноци каде што е топло.', 'Постојаното полнење и топлината се вистинските проблеми. Каде се наоѓа: во точка 4 од листата „Кога сте надвор од уредот”.'),
  ('a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, 'sq', 'Cili nga këto është rregulli më i sigurt kur duhet të punosh në rrjetin publik të universitetit?', 'Biblioteka ofron një rrjet pa fjalëkalim dhe punonjësit janë në mesin e një shumicës së nxënësve.', 'Rrjeti publik nuk bëhet i sigurt me fjalëkalim. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.'),
  ('a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, 'en', 'Which of these is the safest rule when you have to work on a public university network?', 'The library offers a network without a password, and employees are in the middle of a crowd of students.', 'A public network does not become safe because of a password. Find this: in the section “Rules for data on a public network”.'),
  ('a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, 'mk', 'Која е најбезбедната правило кога треба да работите на јавната мрежа на универзитетот?', 'Библиотеката нуди мрежа без лозинка, а вработените се наоѓаат меѓу голем број студенти.', 'Јавната мрежа не станува безбедна со лозинка. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.'),
  ('bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, 'sq', 'Cili nga këto masa zvogëlojnë rrezikun kur punoni në një rrjet të panjohur? (zgjidh të gjitha që vlejnë)', 'Gjatë një udhëtimi pune, pajisja duhet të lidhet me një rrjet që nuk është ai i kompanisë.', 'Lidhja automatike e shmangur, ndërsa VPN-ja e besuar e shton. Ku gjendet: në pjesën “Kur ndihmon dhe kur nuk ndihmon”.'),
  ('bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, 'en', 'Which of these measures reduce the risk when you work on an unknown network? (choose all that apply)', 'During a work trip, the device has to connect to a network that is not the company one.', 'Automatic joining removed, while a trusted VPN adds protection. Find this: in the section “When it helps and when it does not”.'),
  ('bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, 'mk', 'Кои од овие мерки ја намалуваат ризикот кога работите на непозната мрежа? (изберете ги сите што важат)', 'За време на деловно патување, уредот мора да се поврзе со мрежа што не е компаниската.', 'Автоматското поврзување е отстрането, а доверливиот VPN додава заштита. Каде се наоѓа: во делот „Кога помага и кога не помага“.'),
  ('a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, 'sq', 'Një punonjëse në konferencë duhet të shkarkojë një skedar konfidencial nga paneli i punës. Rrjeti i hotelit kërkon që të regjistroheni me email-in tuaj përpara se të shfaqet interneti. Çfarë do t’i këshillonit ju?', 'Prezantimi fillon pas një gjyshe dhe punonjësja ka vetëm një telefon dhe një laptop.', 'Të dhënat konfidenciale nuk kalojnë në rrjet të panjohur. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.'),
  ('a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, 'en', 'An employee at a conference must download a confidential file from the work panel. The hotel network asks you to sign in with your email before the internet appears. What would you advise?', 'The presentation starts in half an hour and the employee has only a phone and a laptop.', 'Confidential data should not travel over an unknown network. Find this: in the section “Rules for data on a public network”.'),
  ('a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, 'mk', 'Вработена на конференција мора да преземе доверлива датотека од работниот панел. Хотелската мрежа бара да се најавите со вашата е-пошта пред да се појави интернетот. Што би ѝ советувале?', 'Презентацијата започнува за половина час, а вработената има само телефон и лаптоп.', 'Доверливите податоци не треба да патуваат низ непозната мрежа. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.'),
  ('6d755f78-3350-51f8-ba7b-7de8567156a2'::uuid, 'sq', 'Një VPN e fsheh adresën tuaj të IP nga rrjeti publik dhe e kripton lidhjen me serverin e VPN-së.', 'Në një rrjet publik pa kriptim, një VPN e vendos mes pajisjes dhe serverit të vet.', 'Tuneli i kriptuar fshihet nga rrjeti lokal. Ku gjendet: në pjesën “Çfarë është VPN-ja”.'),
  ('6d755f78-3350-51f8-ba7b-7de8567156a2'::uuid, 'en', 'A VPN hides your IP address from the public network and encrypts the connection to the VPN server.', 'On an unencrypted public network, a VPN places itself between the device and its server.', 'The encrypted tunnel is hidden from the local network. Find this: in the section “What a VPN is”.'),
  ('6d755f78-3350-51f8-ba7b-7de8567156a2'::uuid, 'mk', 'VPN ја крие вашата IP адреса од јавната мрежа и го шифрира поврзокот со серверот на VPN.', 'На нешифрана јавна мрежа, VPN се поставува меѓу уредот и серверот.', 'Шифрираниот тунел е скриен од локалната мрежа. Каде се наоѓа: во делот „Што е VPN“.'),
  ('2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, 'sq', 'Pse duhet përditësuar firmware-i i routerit të shtëpisë?', 'Routeri punon normalisht dhe interneti nuk ka pasur probleme që në fillim.', 'Versionet e vjetra kanë dobësi të njohura dhe të rregulluara. Ku gjendet: në pjesën “Routeri i shtëpisë”.'),
  ('2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, 'en', 'Why should the firmware of the home router be updated?', 'The router works normally and the internet has not had problems so far.', 'Old versions carry known weaknesses that have been fixed. Find this: in the section “The home router”.'),
  ('2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, 'mk', 'Зошто треба да се ажурира фирмверот на домашниот рутер?', 'Рутерот работи нормално и интернетот до сега немал проблеми.', 'Старите версии носат познати слабости што се поправени. Каде се наоѓа: во делот „Домашниот рутер“.'),
  ('7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, 'sq', 'Një punonjës duhet të ruajë një skedar me të dhëna të ndjeshme për një projekt. Cila praktikë është më e përshtatshme?', 'Projekti zgjat gjatë javës dhe skedari duhet të editohet nga dy anëtarë të ekipit.', 'Serveri i organizatës me qasje të kufizuar dhe kriptim ofron kontroll të vazhdueshëm. Ku gjendet: leksionet ''Backup kundër sinkronizimit'' dhe ''Kriptimi i skedarëve''.'),
  ('7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, 'en', 'An employee needs to keep a file with sensitive data for a project. Which practice is most appropriate?', 'The project stretches over a week and the file must be edited by two team members.', 'The organisation''s server with restricted access and encryption gives continuous control. Find this: the ''Backup Versus Synchronisation'' and ''File Encryption'' lessons.'),
  ('7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, 'mk', 'Еден вработен треба да чува датотека со чувствителни податоци за еден проект. Која практика е најсоодветна?', 'Проектот трае со недели и датотеката мора да се уредува од два члена на тимот.', 'Серверот на организацијата со ограничен пристап и шифрирање дава постојана контрола. Каде се наоѓа: уроките „Бекап наспроти синхронизација“ и „Шифрирање на датотеките“.'),
  ('e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, 'sq', 'Cili elementë i planit të rimkërimit duhet të përcaktohen për backup-et?', 'Një ekip po shkruan planin e rimkërimit për sistemin e dokumenteve para se të ndërrojë platformën.', 'RTO, RPO dhe pronari i backup-eve janë elementet kryesore të planit. Ku gjendet: leksioni ''Planifikimi i rikuperimit''.'),
  ('e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, 'en', 'Which elements of the recovery plan must be defined for backups?', 'A team is writing the recovery plan for the document system before switching platforms.', 'RTO, RPO and a named backup owner are the core elements of the plan. Find this: the ''Recovery Planning'' lesson.'),
  ('e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, 'mk', 'Кои елементи на планот за враќање треба да се дефинираат за бекапите?', 'Еден тим го пишува планот за враќање за системот на документи пред да ја смени платформата.', 'RTO, RPO и назначениот сопственик на бекапите се главните елементи. Каде се наоѓа: урокот „Планирање на враќање“.'),
  ('b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, 'sq', 'Cila veprimi mbrojtës duhet ndërmarrë së pari në këtë situatë?', 'Të nesërmen, pak para se të nisë, punonjësi zbulon se një stilol blu me listën e të dhënave të klientëve mungon nga tavolina e tij. Dosja ishte plotësisht e fshehur në fund të tabelës.', 'Humbja e një pajisjeje me të dhëna kërkon raportim të menjëhershëm dhe fshirje ose kriptim të saj. Ku gjendet: leksioni ''Rreziqet e pajisjeve të jashtme''.'),
  ('b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, 'en', 'Which protective action should be taken first in this situation?', 'Tomorrow morning, shortly before setting off, the employee notices that a USB stick with the customer data list is missing from the desk. The folder was fully visible at the bottom of the table.', 'Losing a device with data requires immediate reporting and wiping or encrypting it. Find this: the ''The Risks of External Devices'' lesson.'),
  ('b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, 'mk', 'Која заштитна постапка треба прво да се преземе во оваа ситуација?', 'Утре наутро, нешто пред заминувањето, вработениот забележува дека флеш меморија со списокот на податоци за клиенти ја нема на бирото. Папката била целосно видлива на дното на масата.', 'Загубата на уред со податоци бара итна пријава и бришење или шифрирање. Каде се наоѓа: урокот „Ризиците од надворешни уреди“.'),
  ('15d7f9b8-a9f3-5611-8e27-045aeb2af26b'::uuid, 'sq', 'Është e vërtetë se një backup i ruajtur vetëm në të njëjtin vend me origjinalin mbron nga një aksident i përbashkët.', 'Një ndërtesë reagon ndaj tymit dhe uji i fytij arrin deri te kati i serverit.', 'Prandaj rregulli 3-2-1 kërkon një kopije jashtë vendit. Ku gjendet: leksioni ''Rregulli 3-2-1''.'),
  ('15d7f9b8-a9f3-5611-8e27-045aeb2af26b'::uuid, 'en', 'It is true that a backup kept in the same location as the original protects against a shared accident.', 'A fire alarm triggers and the sprinkler water reaches the server rack.', 'That is why the 3-2-1 rule requires one copy offsite. Find this: the ''The 3-2-1 Rule'' lesson.'),
  ('15d7f9b8-a9f3-5611-8e27-045aeb2af26b'::uuid, 'mk', 'Точно е дека бекап чуван на истото место со оригиналот се заштитува од заедничка несреќа.', 'Пожарната аларма се активира и водата од системот за гаснње стигнува до серверскиот шкаф.', 'Затоа правилото 3-2-1 бара една копија надвор од просториите. Каде се наоѓа: урокот „Правилото 3-2-1“.'),
  ('ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, 'sq', 'Një organizatë dëshiron të klasifikojë informacionin e saj. Cili shkallë duhet të marrë informacioni që përmban të dhëna identitete të punonjësve?', 'Një tabelë përmban emrat, adresat dhe numrat e identifikimit të të punësuarve.', 'Të dhënat e identitetit të punonjësve janë sensitive dhe kërkojnë klasifikim dhe qasje të kufizuar. Ku gjendet: leksioni ''Çfarë është e dhëna sensitive''.'),
  ('ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, 'en', 'An organisation wants to classify its information. Which level should information containing employee identity data receive?', 'A spreadsheet contains the names, addresses and identity numbers of all employees.', 'Employee identity data is sensitive and requires classification and restricted access. Find this: the ''What Sensitive Data Means'' lesson.'),
  ('ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, 'mk', 'Една организација сака да ја класифицира информацијата. На кое ниво треба да биде информацијата што содржи податоци за идентификација на вработените?', 'Една табела ги содржи имињата, адресите и идентификационите броеви на сите вработени.', 'Податоците за идентификација на вработените се чувствителни и бараат класификација и ограничен пристап. Каде се наоѓа: урокот „Што е чувствителен податок“.'),
  ('c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, 'sq', 'Cila masë mbron më shumë pas një incidenti që ka përfshirë një pajisje personale?', 'Pajisja personale u përdor për qasje në sistemin e punës me një aplikacion që ruajte fjalëkalimin automatikisht.', 'Sesionet dhe kredencialet ndërrohen. Ku gjendet: te ''Çfarë bëhet menjëherë''.'),
  ('c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, 'en', 'Which measure protects most after an incident involving a personal device?', 'The personal device was used to access the work system with an app that stored the password automatically.', 'Sessions and credentials are rotated. Find this: in ''What to do immediately''.'),
  ('c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, 'mk', 'Која мерка најмногу штити по инцидент кој вклучува личен уред?', 'Личниот уред се користел за пристап до работниот систем со апликација што автоматски го чуваше лозинката.', 'Сессиите и податоците за најава се менуваат. Каде се наоѓа: во „Што да се прави веднаш“.'),
  ('b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, 'sq', 'Çfarë duhet përfshirë mesazhi i parë i raportit të incidentit?', 'Një punonjës raporton se ka parë një mesazh të çuditshëm që kërkonte të ndërtohesh një punëtor i zyrës.', 'Faktet, pajisjet dhe hapat e ndjekur. Ku gjendet: te ''Hapat e parë pas incidentit''.'),
  ('b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, 'en', 'What should the first incident report message include?', 'An employee reports seeing a strange message asking to set up an office worker.', 'The facts, devices and steps taken. Find this: in ''First steps after an incident''.'),
  ('b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, 'mk', 'Што треба да содржи првата порака за известување за инцидентот?', 'Еден вработен известува дека видел чуден порака што барало да се постави канцелариски работник.', 'Фактите, уредите и презентите чекори. Каде се наоѓа: во „Први чекори по инцидентот“.'),
  ('b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, 'sq', 'Si duhet të trajtohet një punonjës që ka shkarkuar një skedar konfidencial jashtë organizatës?', 'Skedari përmban listën e pagave të punonjësve dhe u dërgua te një adresë personale, por nuk u dërgua askund tjetër dhe nuk u hap nga askush.', 'Përhapja e mundshme justifikon hetimin. Ku gjendet: te ''Shenjat paralajmëruese''.'),
  ('b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, 'en', 'How should an employee who has downloaded a confidential file outside the organisation be treated?', 'The file contains the payroll list and was sent to one personal address, but was not forwarded further and was not opened by anyone.', 'Possible exposure justifies the investigation. Find this: in ''Warning signs''.'),
  ('b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, 'mk', 'Како треба да се постапи со вработениот што презел доверлив документ надвор од организацијата?', 'Датотеката содржи листа на плати на вработените и е испратена на една лична адреса, но не е препратена понатаму и не е отворена од никој.', 'Можното ширење го оправдува истрагата. Каде се наоѓа: во „Знаци за предупредување“.'),
  ('7eb53a73-faee-5f55-99fe-840993e10b0d'::uuid, 'sq', 'Një ekip që mbulon një ndërmarrje duhet të ketë një plan të shkruar për reagim ndaj incidentit me rolet e përcaktuara.', 'Ndërmarrja ka një listë kontakti dhe disa udhëzime të shkurtra për rastet më të zakonshme, por asgjë për situatat komplekse.', 'Pa rol të caktuar reagimi vonohet. Ku gjendet: te ''Hapat e parë pas incidentit''.'),
  ('7eb53a73-faee-5f55-99fe-840993e10b0d'::uuid, 'en', 'A team covering an organisation must have a written incident response plan with defined roles.', 'The organisation has a contact list and brief notes for the most common cases, but nothing for complex situations.', 'Without roles the response is delayed. Find this: in ''First steps after an incident''.'),
  ('7eb53a73-faee-5f55-99fe-840993e10b0d'::uuid, 'mk', 'Екип што го покрива една организација мора да има писмен план за реагирање при инцидент со дефинирани улоги.', 'Организацијата има контакт листа и кратки белешки за најчестите случаи, но ништо за сложените ситуации.', 'Без улоги реагирањето се одложува. Каде се наоѓа: во „Први чекори по инцидентот“.'),
  ('28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, 'sq', 'Pse është e rëndësishme të krijohen role të qarta brenda ekipit të sigurisë?', 'Gjatë një incidenti, tre njerëz thanë se do ta ndjekin rastin dhe askush nuk e mori përgjegjësinë për veprimet e para.', 'Qartësia e rolit shkurton kohën. Ku gjendet: te ''Hapat e parë pas incidentit''.'),
  ('28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, 'en', 'Why is it important to create clear roles within the security team?', 'During an incident, three people said they would handle the case and nobody took ownership of the first actions.', 'Role clarity shortens the time. Find this: in ''First steps after an incident''.'),
  ('28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, 'mk', 'Зошто е важно да се создадат јасни улоги во тимот за безбедност?', 'За време на инцидент, три лица рекле дека ќе го следат случајот и никој не ја презел одговорноста за првите чекори.', 'Јасноста на улогата го скратува времето. Каде се наоѓа: во „Први чекори по инцидентот“.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- ------------------------------------------------------------ exam_options
insert into public.exam_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('8c48458d-503d-5064-bb9f-8f55cf5a048a'::uuid, 'de5edbb2-411f-5491-9f77-97f816fe230d'::uuid, false, 1),
  ('b634ea6a-1e93-5cc4-a8fa-c68668697ece'::uuid, 'de5edbb2-411f-5491-9f77-97f816fe230d'::uuid, true, 2),
  ('a079e95e-a51b-54b9-82a1-f32161042527'::uuid, 'de5edbb2-411f-5491-9f77-97f816fe230d'::uuid, false, 3),
  ('83609261-ac06-522d-acb7-4afdba763e2c'::uuid, '39434509-f3da-5731-bd2f-1f372d802926'::uuid, true, 1),
  ('4766e6d8-5123-5789-8df2-6c14e7c6ec10'::uuid, '39434509-f3da-5731-bd2f-1f372d802926'::uuid, true, 2),
  ('083a0973-4553-5684-9e8a-41863d8fbe9c'::uuid, '39434509-f3da-5731-bd2f-1f372d802926'::uuid, false, 3),
  ('170206b4-1fc7-532e-a0ac-514ce133b18c'::uuid, '39434509-f3da-5731-bd2f-1f372d802926'::uuid, false, 4),
  ('395a51a0-86f0-5536-9b0e-f104c11426e5'::uuid, '984bb07a-c923-5151-841d-1482b489724a'::uuid, false, 1),
  ('a0ba68c2-f1c4-54be-8476-0f6358bca571'::uuid, '984bb07a-c923-5151-841d-1482b489724a'::uuid, true, 2),
  ('3fcae1dd-1288-54c7-a71c-5c07827431f5'::uuid, '984bb07a-c923-5151-841d-1482b489724a'::uuid, false, 3),
  ('08c05286-bfe9-5e32-b3a9-a346981d7f3a'::uuid, 'd584b348-8538-5b64-9728-4872d246676b'::uuid, true, 1),
  ('d2873b22-c5f3-5d1d-9413-e70e444c87c0'::uuid, 'd584b348-8538-5b64-9728-4872d246676b'::uuid, false, 2),
  ('e7223577-b012-5bc3-bf93-96daba7362e0'::uuid, '6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, true, 1),
  ('2db6abeb-7c31-505f-8bdf-01c91807861f'::uuid, '6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, true, 2),
  ('bfc1a088-6afe-5edd-9044-d86ef05f3ce4'::uuid, '6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, false, 3),
  ('a90dd77e-0939-5eca-8c3c-2459dcbce66f'::uuid, '6cde7a85-dada-5f60-93bb-80da9a95cacc'::uuid, false, 4),
  ('96e91438-356e-524b-bc71-a6e0e8e6715f'::uuid, 'a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, true, 1),
  ('09687ed0-15f0-5012-9d1f-fc169e71193d'::uuid, 'a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, false, 2),
  ('12049241-0c12-5987-a5ed-8c35cf9865c6'::uuid, 'a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, false, 3),
  ('ee90952b-11b6-588a-ac3a-1ae85e0c29cf'::uuid, 'a98148de-67b1-5b77-8e1e-af57c4d05142'::uuid, false, 4),
  ('cd8dbe2f-2d11-5714-872c-721535faf9be'::uuid, 'bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, true, 1),
  ('dcdcc813-456e-579d-a8e5-f86eeec32353'::uuid, 'bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, true, 2),
  ('17102c67-2e58-56ec-90b9-f937fc0a5cde'::uuid, 'bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, true, 3),
  ('4bb76c65-5adf-59b8-ba88-ba9c241cc80f'::uuid, 'bcd1d53d-c292-5d1a-838b-195da87a663b'::uuid, false, 4),
  ('4bd33a12-9355-5690-acf0-8096a9a6ddb5'::uuid, 'a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, true, 1),
  ('82ccb2a3-7a1a-5c67-bdfa-20cb43614d02'::uuid, 'a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, false, 2),
  ('4ef175b2-7f10-5b5a-8b71-88b861dfa32c'::uuid, 'a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, false, 3),
  ('c7e8fe3a-ac6c-54c7-ba42-e2459bed137d'::uuid, 'a1b39e66-6f02-5c6f-b74c-c4068387bd9a'::uuid, false, 4),
  ('13b3b4c4-176e-5ba5-b6ad-f73ad116f18a'::uuid, '6d755f78-3350-51f8-ba7b-7de8567156a2'::uuid, true, 1),
  ('4842508e-4c1d-5f0c-a646-face303a06c3'::uuid, '6d755f78-3350-51f8-ba7b-7de8567156a2'::uuid, false, 2),
  ('ae9cd0c6-0fab-51af-934e-bfd7615506fa'::uuid, '2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, true, 1),
  ('bc72b550-6950-5a29-9698-1e845e68b277'::uuid, '2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, false, 2),
  ('d3dc4c60-836e-5334-9c7b-60d6af82886c'::uuid, '2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, false, 3),
  ('3649500d-b440-52cd-8abd-f95a8a195751'::uuid, '2e282fe0-ae45-54f2-87c8-dae45c08c17f'::uuid, false, 4),
  ('3e50269a-40a5-5fe5-87da-dc4b0ba52758'::uuid, '7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, true, 1),
  ('313005bd-792c-5aaf-bf9c-289dcb3ad7b3'::uuid, '7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, false, 2),
  ('6c11eeb9-4908-5de5-bfa7-1a9a4ca75c4b'::uuid, '7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, false, 3),
  ('743f82f2-6808-5da1-af64-0b8da564d3b9'::uuid, '7fec08c0-0c9a-561f-ad61-71bea07a095b'::uuid, false, 4),
  ('a45f0bf1-4940-5338-af0a-c716ab5a6221'::uuid, 'e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, true, 1),
  ('5b9c58c2-3d7e-5c82-8b65-65da185a2ffb'::uuid, 'e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, true, 2),
  ('1208dae6-671a-5caa-ad87-ba62cd1a4047'::uuid, 'e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, true, 3),
  ('fb4fe111-bf88-54c2-85f8-d1b3caa51481'::uuid, 'e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, false, 4),
  ('79787698-9002-5ed6-a200-76b729207d29'::uuid, 'e3772b7b-9e43-57c4-9b4a-f6bbb524576f'::uuid, false, 5),
  ('0c73fbd6-a377-59cf-9e92-317deee42d9b'::uuid, 'b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, true, 1),
  ('e144da40-d256-52dd-ae41-8472c5cc9875'::uuid, 'b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, false, 2),
  ('d548eb11-9b8c-5fa6-be8a-eca8be371fbc'::uuid, 'b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, false, 3),
  ('a9271c37-2c0f-5dd0-8ae8-1e143d79f65f'::uuid, 'b6680c94-1f50-5b11-b9b5-f65e562848a0'::uuid, false, 4),
  ('38f384a6-4528-5238-a19e-9a4112fadb57'::uuid, '15d7f9b8-a9f3-5611-8e27-045aeb2af26b'::uuid, true, 1),
  ('55e7a3bf-fe11-55ec-84a9-22ef8f003545'::uuid, '15d7f9b8-a9f3-5611-8e27-045aeb2af26b'::uuid, false, 2),
  ('0df7d919-cffa-5fe8-bdf0-a065a130b387'::uuid, 'ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, true, 1),
  ('89c78324-194b-5d9b-8761-049f422d35df'::uuid, 'ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, false, 2),
  ('08ac4759-8dd9-5ed9-8646-1bfde162fbb6'::uuid, 'ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, false, 3),
  ('ed939e74-676d-5c85-a4e5-081bedb617ca'::uuid, 'ae8f3369-e06a-5e1a-84de-60baaab0aee2'::uuid, false, 4),
  ('a103f492-2ab0-55ab-852e-b1bb7819c364'::uuid, 'c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, true, 1),
  ('a266a2ca-f5a5-50b0-9b03-f4a1137a0a36'::uuid, 'c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, false, 2),
  ('37511d91-cf21-535b-aeca-1026d0abe8b2'::uuid, 'c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, false, 3),
  ('8a6cec65-7377-50bf-8478-7b3c70375a5a'::uuid, 'c97bd50e-8a82-59bc-b764-0d69bc884a7c'::uuid, false, 4),
  ('b2c6eb8d-e9c3-50f8-b723-4c7f3c49c50a'::uuid, 'b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, true, 1),
  ('d8e43415-f37c-5d45-9bad-22e2797ce3ec'::uuid, 'b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, true, 2),
  ('6ed2f3bb-67e9-59ad-9fec-a39e42bf5671'::uuid, 'b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, true, 3),
  ('3bcc15be-dc78-50d9-a102-b400b4234aff'::uuid, 'b550d932-ce78-5b7e-bcba-e663a99d0e93'::uuid, false, 4),
  ('afec44ff-e07b-5dba-a746-5386a12dcba2'::uuid, 'b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, false, 1),
  ('12477fb2-4073-5f8c-a456-dfbf4dad51ea'::uuid, 'b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, true, 2),
  ('2d678af0-4dfe-5f48-80b5-7f9bec20f327'::uuid, 'b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, false, 3),
  ('00f2dd38-f51f-5a39-9be4-e047a5ff3235'::uuid, 'b6ed165b-699f-5f9e-816d-0c184d8c4bf4'::uuid, false, 4),
  ('50b6658f-69b8-58e6-a92a-625443c2fbe8'::uuid, '7eb53a73-faee-5f55-99fe-840993e10b0d'::uuid, true, 1),
  ('b92d3f5a-7623-5647-a780-e7b6c7b79221'::uuid, '7eb53a73-faee-5f55-99fe-840993e10b0d'::uuid, false, 2),
  ('47ea08ab-05da-5c9c-be1a-8ef3cae46764'::uuid, '28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, true, 1),
  ('1cce1c4f-7579-5a3f-80b8-0770f89825a6'::uuid, '28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, false, 2),
  ('73509dba-4e19-5614-9c3b-6ad942958901'::uuid, '28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, false, 3),
  ('c65850b0-1b97-52f0-b7b7-529c0bc86afc'::uuid, '28257de9-701c-5434-81db-d2ea9f940f5d'::uuid, false, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- exam_option_translations
insert into public.exam_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('8c48458d-503d-5064-bb9f-8f55cf5a048a'::uuid, 'sq', 'Ta shkarkojë dhe ta provojë, sepse kolegu është i besuar'),
  ('8c48458d-503d-5064-bb9f-8f55cf5a048a'::uuid, 'en', 'To download it and try it, because the colleague is trusted'),
  ('8c48458d-503d-5064-bb9f-8f55cf5a048a'::uuid, 'mk', 'Да ја преземе и проба, бидејќи колегата е доверлив'),
  ('b634ea6a-1e93-5cc4-a8fa-c68668697ece'::uuid, 'sq', 'Të kërkojë burimin zyrtar dhe ta instalojë vetëm nga dyqani i sistemit operativ ose faqja e prodhuesit'),
  ('b634ea6a-1e93-5cc4-a8fa-c68668697ece'::uuid, 'en', 'To ask for the official source and install it only from the operating system store or the maker’s page'),
  ('b634ea6a-1e93-5cc4-a8fa-c68668697ece'::uuid, 'mk', 'Да побара официјален извор и да ја инсталира само од продавницата на оперативниот систем или од страницата на производителот'),
  ('a079e95e-a51b-54b9-82a1-f32161042527'::uuid, 'sq', 'Të mos e prekë fare, sepse telefonit nuk i nevojiten pastrues'),
  ('a079e95e-a51b-54b9-82a1-f32161042527'::uuid, 'en', 'Not to touch it at all, because a phone does not need a cleaner'),
  ('a079e95e-a51b-54b9-82a1-f32161042527'::uuid, 'mk', 'Да не го допираат воопшто, бидејќи телефонот не му треба чистилка'),
  ('83609261-ac06-522d-acb7-4afdba763e2c'::uuid, 'sq', 'Njoftimi i përditësimit qëndron në ekran për javë të tërë'),
  ('83609261-ac06-522d-acb7-4afdba763e2c'::uuid, 'en', 'The update notice stays on the screen for whole weeks'),
  ('83609261-ac06-522d-acb7-4afdba763e2c'::uuid, 'mk', 'Известувањето за ажурирање останува на екранот со цели недели'),
  ('4766e6d8-5123-5789-8df2-6c14e7c6ec10'::uuid, 'sq', 'Pajisja është ende versioni i parë i lëshimit të fabrikës'),
  ('4766e6d8-5123-5789-8df2-6c14e7c6ec10'::uuid, 'en', 'The device is still the very first release from the factory'),
  ('4766e6d8-5123-5789-8df2-6c14e7c6ec10'::uuid, 'mk', 'Уредот сè уште е првото фабричко издание'),
  ('083a0973-4553-5684-9e8a-41863d8fbe9c'::uuid, 'sq', 'Pajisja ngarkohet vetëm me kabllo dhe jo pa kabllo'),
  ('083a0973-4553-5684-9e8a-41863d8fbe9c'::uuid, 'en', 'The device only charges with a cable and never wirelessly'),
  ('083a0973-4553-5684-9e8a-41863d8fbe9c'::uuid, 'mk', 'Уредот се полни само со кабел и никогаш безжично'),
  ('170206b4-1fc7-532e-a0ac-514ce133b18c'::uuid, 'sq', 'Ekrani i pajisjes është i vogël'),
  ('170206b4-1fc7-532e-a0ac-514ce133b18c'::uuid, 'en', 'The screen of the device is small'),
  ('170206b4-1fc7-532e-a0ac-514ce133b18c'::uuid, 'mk', 'Екранот на уредот е мал'),
  ('395a51a0-86f0-5536-9b0e-f104c11426e5'::uuid, 'sq', 'Të pranojë zgjidhjen e servisit dhe të marrë laptopin'),
  ('395a51a0-86f0-5536-9b0e-f104c11426e5'::uuid, 'en', 'To accept the service’s solution and take the laptop'),
  ('395a51a0-86f0-5536-9b0e-f104c11426e5'::uuid, 'mk', 'Да ја прифати решението на сервисот и да го земе лаптопот'),
  ('a0ba68c2-f1c4-54be-8476-0f6358bca571'::uuid, 'sq', 'Të kërkojë çelësin nga pronari i mëparshëm ose nga kopja e ruajtur e organizatës, dhe ta rrumbullakojë diskun nëse nuk gjendet'),
  ('a0ba68c2-f1c4-54be-8476-0f6358bca571'::uuid, 'en', 'To ask for the key from the previous owner or from the organisation’s backup, and to wipe the disk if it cannot be found'),
  ('a0ba68c2-f1c4-54be-8476-0f6358bca571'::uuid, 'mk', 'Да го побара клучот од претходниот сопственик или од резервната копија на организацијата, а ако не се најде, да го избрише дискот'),
  ('3fcae1dd-1288-54c7-a71c-5c07827431f5'::uuid, 'sq', 'Të provojë disa fjalëkalime të zakonshme në fushën e fjalëkalimit'),
  ('3fcae1dd-1288-54c7-a71c-5c07827431f5'::uuid, 'en', 'To try a few common passwords in the password field'),
  ('3fcae1dd-1288-54c7-a71c-5c07827431f5'::uuid, 'mk', 'Да проби неколку вообичаени лозинки во полето за лозинка'),
  ('08c05286-bfe9-5e32-b3a9-a346981d7f3a'::uuid, 'sq', 'E saktë'),
  ('08c05286-bfe9-5e32-b3a9-a346981d7f3a'::uuid, 'en', 'True'),
  ('08c05286-bfe9-5e32-b3a9-a346981d7f3a'::uuid, 'mk', 'Тачно'),
  ('d2873b22-c5f3-5d1d-9413-e70e444c87c0'::uuid, 'sq', 'E pasaktë'),
  ('d2873b22-c5f3-5d1d-9413-e70e444c87c0'::uuid, 'en', 'False'),
  ('d2873b22-c5f3-5d1d-9413-e70e444c87c0'::uuid, 'mk', 'Неточно'),
  ('e7223577-b012-5bc3-bf93-96daba7362e0'::uuid, 'sq', 'Mos e lërni të lidhur në 100% gjithë natën'),
  ('e7223577-b012-5bc3-bf93-96daba7362e0'::uuid, 'en', 'Do not leave it charging at 100% all night'),
  ('e7223577-b012-5bc3-bf93-96daba7362e0'::uuid, 'mk', 'Не го оставајте приключен на 100% цела ноќ'),
  ('2db6abeb-7c31-505f-8bdf-01c91807861f'::uuid, 'sq', 'Mbajeni pajisjen larg nxehtësisë dhe diellit'),
  ('2db6abeb-7c31-505f-8bdf-01c91807861f'::uuid, 'en', 'Keep the device away from heat and direct sunlight'),
  ('2db6abeb-7c31-505f-8bdf-01c91807861f'::uuid, 'mk', 'Чувајте го уредот подалеку од топлина и сонце'),
  ('bfc1a088-6afe-5edd-9044-d86ef05f3ce4'::uuid, 'sq', 'Mbajeni gjithnjë në banja që të ftohet'),
  ('bfc1a088-6afe-5edd-9044-d86ef05f3ce4'::uuid, 'en', 'Always keep it in the fridge to cool it down'),
  ('bfc1a088-6afe-5edd-9044-d86ef05f3ce4'::uuid, 'mk', 'Секогаш чувајте го во фрижидер за да се олади'),
  ('a90dd77e-0939-5eca-8c3c-2459dcbce66f'::uuid, 'sq', 'Lërini baterinë të shkarkuar plotësisht çdo javë'),
  ('a90dd77e-0939-5eca-8c3c-2459dcbce66f'::uuid, 'en', 'Let the battery drain completely once a week'),
  ('a90dd77e-0939-5eca-8c3c-2459dcbce66f'::uuid, 'mk', 'Нека батеријата да се разреди целосно секоја недела'),
  ('96e91438-356e-524b-bc71-a6e0e8e6715f'::uuid, 'sq', 'Të shkarkoni punën në telefon dhe të përdorni hotspot-in e tij'),
  ('96e91438-356e-524b-bc71-a6e0e8e6715f'::uuid, 'en', 'To move the work to your phone and use its hotspot'),
  ('96e91438-356e-524b-bc71-a6e0e8e6715f'::uuid, 'mk', 'Да ја пренесете работата на телефонот и да го користите неговиот хотспот'),
  ('09687ed0-15f0-5012-9d1f-fc169e71193d'::uuid, 'sq', 'Të përdorni rrjetin e universitetit me një fjalëkalim të fortë, sepse fjalëkalimi e mbron çdo mashtrim'),
  ('09687ed0-15f0-5012-9d1f-fc169e71193d'::uuid, 'en', 'To use the university network with a strong password, because the password blocks every deception'),
  ('09687ed0-15f0-5012-9d1f-fc169e71193d'::uuid, 'mk', 'Да ја користите мрежата на универзитетот со силна лозинка, бидејќи лозинката ја блокира секоја измама'),
  ('12049241-0c12-5987-a5ed-8c35cf9865c6'::uuid, 'sq', 'Të përdorni rrjetin e universitetit vetëm për lexim, sepse leximi nuk ka rrezik'),
  ('12049241-0c12-5987-a5ed-8c35cf9865c6'::uuid, 'en', 'To use the university network for reading only, because reading carries no risk'),
  ('12049241-0c12-5987-a5ed-8c35cf9865c6'::uuid, 'mk', 'Да ја користите мрежата на универзитетот само за читање, бидејќи читањето носи нема ризик'),
  ('ee90952b-11b6-588a-ac3a-1ae85e0c29cf'::uuid, 'sq', 'Të kërkoni nga biblioteka një kod që ndryshohet çdo orë'),
  ('ee90952b-11b6-588a-ac3a-1ae85e0c29cf'::uuid, 'en', 'To ask the library for a code that changes every hour'),
  ('ee90952b-11b6-588a-ac3a-1ae85e0c29cf'::uuid, 'mk', 'Да побарате од библиотеката код што се менува секој час'),
  ('cd8dbe2f-2d11-5714-872c-721535faf9be'::uuid, 'sq', 'Të lidheni vetëm pasi ta verifikoni emrin dhe pronarin e rrjetit'),
  ('cd8dbe2f-2d11-5714-872c-721535faf9be'::uuid, 'en', 'To connect only after verifying the name and the owner of the network'),
  ('cd8dbe2f-2d11-5714-872c-721535faf9be'::uuid, 'mk', 'Да се приклучите само по проверка на името и сопственикот на мрежата'),
  ('dcdcc813-456e-579d-a8e5-f86eeec32353'::uuid, 'sq', 'Të përdorni një VPN të besuar nga organizata juaj'),
  ('dcdcc813-456e-579d-a8e5-f86eeec32353'::uuid, 'en', 'To use a trusted VPN from your organisation'),
  ('dcdcc813-456e-579d-a8e5-f86eeec32353'::uuid, 'mk', 'Да користите доверлив VPN од вашата организација'),
  ('17102c67-2e58-56ec-90b9-f937fc0a5cde'::uuid, 'sq', 'Të shmangni hyrjen në llogaritë sensitive gjatë qëndrimit në rrjet publik'),
  ('17102c67-2e58-56ec-90b9-f937fc0a5cde'::uuid, 'en', 'To avoid signing in to sensitive accounts while on the public network'),
  ('17102c67-2e58-56ec-90b9-f937fc0a5cde'::uuid, 'mk', 'Да избегнувате најава на чувствителни сметки додека сте на јавната мрежа'),
  ('4bb76c65-5adf-59b8-ba88-ba9c241cc80f'::uuid, 'sq', 'Të aktivizoni lidhjen automatike me çdo rrjet me emër të njohur'),
  ('4bb76c65-5adf-59b8-ba88-ba9c241cc80f'::uuid, 'en', 'To enable automatic connection to every known network name'),
  ('4bb76c65-5adf-59b8-ba88-ba9c241cc80f'::uuid, 'mk', 'Да ја вклучите автоматската врска со секоја позната мрежа'),
  ('4bd33a12-9355-5690-acf0-8096a9a6ddb5'::uuid, 'sq', 'Të ndezë hotspot-in e telefonit dhe ta shkarkojë skedarin nga paneli i punës atje'),
  ('4bd33a12-9355-5690-acf0-8096a9a6ddb5'::uuid, 'en', 'To switch on the phone hotspot and download the file from the work panel there'),
  ('4bd33a12-9355-5690-acf0-8096a9a6ddb5'::uuid, 'mk', 'Да го вклучи хотспотот на телефонот и да ја преземе датотеката од работниот панел таму'),
  ('82ccb2a3-7a1a-5c67-bdfa-20cb43614d02'::uuid, 'sq', 'Të regjistrohet me email-in e punës që të kalojë më shpejt'),
  ('82ccb2a3-7a1a-5c67-bdfa-20cb43614d02'::uuid, 'en', 'To sign in with her work email to get through faster'),
  ('82ccb2a3-7a1a-5c67-bdfa-20cb43614d02'::uuid, 'mk', 'Да се најави со работната е-пошта за да помине побрзо'),
  ('4ef175b2-7f10-5b5a-8b71-88b861dfa32c'::uuid, 'sq', 'Të lidhet me rrjetin që ka emrin e hotelit, sepse skedari nuk është i rëndësishëm'),
  ('4ef175b2-7f10-5b5a-8b71-88b861dfa32c'::uuid, 'en', 'To join the network with the hotel’s name, because the file is not important'),
  ('4ef175b2-7f10-5b5a-8b71-88b861dfa32c'::uuid, 'mk', 'Да се приклучи на мрежата со името на хотелот, бидејќи датотеката не е важна'),
  ('c7e8fe3a-ac6c-54c7-ba42-e2459bed137d'::uuid, 'sq', 'Të kërkojë nga një kolegë që ka qenë atje më parë kodin e rrjetit'),
  ('c7e8fe3a-ac6c-54c7-ba42-e2459bed137d'::uuid, 'en', 'To ask a colleague who has been there before for the network code'),
  ('c7e8fe3a-ac6c-54c7-ba42-e2459bed137d'::uuid, 'mk', 'Да побара од колега што порано бил таму мрежниот код'),
  ('13b3b4c4-176e-5ba5-b6ad-f73ad116f18a'::uuid, 'sq', 'E saktë'),
  ('13b3b4c4-176e-5ba5-b6ad-f73ad116f18a'::uuid, 'en', 'True'),
  ('13b3b4c4-176e-5ba5-b6ad-f73ad116f18a'::uuid, 'mk', 'Тачно'),
  ('4842508e-4c1d-5f0c-a646-face303a06c3'::uuid, 'sq', 'E pasaktë'),
  ('4842508e-4c1d-5f0c-a646-face303a06c3'::uuid, 'en', 'False'),
  ('4842508e-4c1d-5f0c-a646-face303a06c3'::uuid, 'mk', 'Неточно'),
  ('ae9cd0c6-0fab-51af-934e-bfd7615506fa'::uuid, 'sq', 'Sepse përditësimet mbyllin dobësitë e siguritet të zbuluara në versionet e vjetra'),
  ('ae9cd0c6-0fab-51af-934e-bfd7615506fa'::uuid, 'en', 'Because updates close the security weaknesses found in old versions'),
  ('ae9cd0c6-0fab-51af-934e-bfd7615506fa'::uuid, 'mk', 'Затоа што ажурирањата ги затвораат слабостите во безбедноста откриени во старите верзии'),
  ('bc72b550-6950-5a29-9698-1e845e68b277'::uuid, 'sq', 'Sepse përditësimet e bëjnë gjithmonë Wi-Fi-në më të shpejtë'),
  ('bc72b550-6950-5a29-9698-1e845e68b277'::uuid, 'en', 'Because updates always make the Wi-Fi faster'),
  ('bc72b550-6950-5a29-9698-1e845e68b277'::uuid, 'mk', 'Затоа што ажурирањата секогаш го забрзуваат Wi-Fi'),
  ('d3dc4c60-836e-5334-9c7b-60d6af82886c'::uuid, 'sq', 'Sepse firmware-i nuk nevojitet fare për routerët modernë'),
  ('d3dc4c60-836e-5334-9c7b-60d6af82886c'::uuid, 'en', 'Because firmware is not needed at all for modern routers'),
  ('d3dc4c60-836e-5334-9c7b-60d6af82886c'::uuid, 'mk', 'Затоа што фирмверот воопшто не е потребен за модерните рутери'),
  ('3649500d-b440-52cd-8abd-f95a8a195751'::uuid, 'sq', 'Sepse përditësimet heqin nevojën e fjalëkalimit'),
  ('3649500d-b440-52cd-8abd-f95a8a195751'::uuid, 'en', 'Because updates remove the need for a password'),
  ('3649500d-b440-52cd-8abd-f95a8a195751'::uuid, 'mk', 'Затоа што ажурирањата ја отстрануваат потребата од лозинка'),
  ('3e50269a-40a5-5fe5-87da-dc4b0ba52758'::uuid, 'sq', 'Të ruajtë në serverin e organizatës me qasje të kufizuar dhe kriptim të aktivizuar'),
  ('3e50269a-40a5-5fe5-87da-dc4b0ba52758'::uuid, 'en', 'To store it on the organisation''s server with restricted access and encryption enabled'),
  ('3e50269a-40a5-5fe5-87da-dc4b0ba52758'::uuid, 'mk', 'Да се чува на серверот на организацијата со ограничен пристап и вклучено шифрирање'),
  ('313005bd-792c-5aaf-bf9c-289dcb3ad7b3'::uuid, 'sq', 'Të ruajtë në emailin personal për t''i qasur nga kudo'),
  ('313005bd-792c-5aaf-bf9c-289dcb3ad7b3'::uuid, 'en', 'To store it in personal email so it can be reached from anywhere'),
  ('313005bd-792c-5aaf-bf9c-289dcb3ad7b3'::uuid, 'mk', 'Да се чува во личната пошта за да има пристап од секаде'),
  ('6c11eeb9-4908-5de5-bfa7-1a9a4ca75c4b'::uuid, 'sq', 'Të ruajtë në një stilol blu pa fjalëkalim, që të mos harrohet'),
  ('6c11eeb9-4908-5de5-bfa7-1a9a4ca75c4b'::uuid, 'en', 'To keep it on an unencrypted USB stick so it is not forgotten'),
  ('6c11eeb9-4908-5de5-bfa7-1a9a4ca75c4b'::uuid, 'mk', 'Да се чува на флеш меморија без шифрирање, за да не се заборави'),
  ('743f82f2-6808-5da1-af64-0b8da564d3b9'::uuid, 'sq', 'T''i dërgohet të gjithëve anëtarëve të ekipit me mesazh'),
  ('743f82f2-6808-5da1-af64-0b8da564d3b9'::uuid, 'en', 'To send it to all team members by message'),
  ('743f82f2-6808-5da1-af64-0b8da564d3b9'::uuid, 'mk', 'Да им се испрати на сите членови на тимот по порака'),
  ('a45f0bf1-4940-5338-af0a-c716ab5a6221'::uuid, 'sq', 'Objektivi i kohës së rimkërimit (RTO)'),
  ('a45f0bf1-4940-5338-af0a-c716ab5a6221'::uuid, 'en', 'The recovery time objective (RTO)'),
  ('a45f0bf1-4940-5338-af0a-c716ab5a6221'::uuid, 'mk', 'Целта за време на враќање (RTO)'),
  ('5b9c58c2-3d7e-5c82-8b65-65da185a2ffb'::uuid, 'sq', 'Objektivi i pikës së rimkërimit (RPO)'),
  ('5b9c58c2-3d7e-5c82-8b65-65da185a2ffb'::uuid, 'en', 'The recovery point objective (RPO)'),
  ('5b9c58c2-3d7e-5c82-8b65-65da185a2ffb'::uuid, 'mk', 'Целта за точка на враќање (RPO)'),
  ('1208dae6-671a-5caa-ad87-ba62cd1a4047'::uuid, 'sq', 'Një pronar i caktuar i backup-eve'),
  ('1208dae6-671a-5caa-ad87-ba62cd1a4047'::uuid, 'en', 'A named owner for the backups'),
  ('1208dae6-671a-5caa-ad87-ba62cd1a4047'::uuid, 'mk', 'Назначен сопственик на бекапите'),
  ('fb4fe111-bf88-54c2-85f8-d1b3caa51481'::uuid, 'sq', 'Emrat e shtesave të dizajnit të rrjetit'),
  ('fb4fe111-bf88-54c2-85f8-d1b3caa51481'::uuid, 'en', 'The names of the network design consultants'),
  ('fb4fe111-bf88-54c2-85f8-d1b3caa51481'::uuid, 'mk', 'Имињата на консултантите за дизајн на мрежата'),
  ('79787698-9002-5ed6-a200-76b729207d29'::uuid, 'sq', 'Lista e furnizuesve të pajisjeve të rrjetit'),
  ('79787698-9002-5ed6-a200-76b729207d29'::uuid, 'en', 'The list of network equipment suppliers'),
  ('79787698-9002-5ed6-a200-76b729207d29'::uuid, 'mk', 'Списокот на добавувачи на мрежна опрема'),
  ('0c73fbd6-a377-59cf-9e92-317deee42d9b'::uuid, 'sq', 'Të raportojë menjëherë humbjen dhe të fshihë pajisjen nëse gjendet, për ta kriptuar ose fshirë'),
  ('0c73fbd6-a377-59cf-9e92-317deee42d9b'::uuid, 'en', 'Report the loss immediately and wipe the device if found, to encrypt or erase it'),
  ('0c73fbd6-a377-59cf-9e92-317deee42d9b'::uuid, 'mk', 'Да ја пријави загубата веднаш и да го избрише уредот ако се најде, со шифрирање или чистење'),
  ('e144da40-d256-52dd-ae41-8472c5cc9875'::uuid, 'sq', 'Të presë disa ditë për të parë nëse dikush e kthen'),
  ('e144da40-d256-52dd-ae41-8472c5cc9875'::uuid, 'en', 'Wait a few days to see whether someone returns it'),
  ('e144da40-d256-52dd-ae41-8472c5cc9875'::uuid, 'mk', 'Да почека неколку дена да види дали некој го враќа'),
  ('d548eb11-9b8c-5fa6-be8a-eca8be371fbc'::uuid, 'sq', 'Të ndërrojë fjalëkalimin e llogarisë dhe të vazhdojë normalisht'),
  ('d548eb11-9b8c-5fa6-be8a-eca8be371fbc'::uuid, 'en', 'Change the account password and carry on as normal'),
  ('d548eb11-9b8c-5fa6-be8a-eca8be371fbc'::uuid, 'mk', 'Да ја смени лозинката на сметката и да продолжи нормално'),
  ('a9271c37-2c0f-5dd0-8ae8-1e143d79f65f'::uuid, 'sq', 'Të kërkojë ndjesë në dyqanin e kartelave falas'),
  ('a9271c37-2c0f-5dd0-8ae8-1e143d79f65f'::uuid, 'en', 'Look for the stick in the shop''s free card display'),
  ('a9271c37-2c0f-5dd0-8ae8-1e143d79f65f'::uuid, 'mk', 'Да го бара уредот во излогот со бесплатни карти во продавницата'),
  ('38f384a6-4528-5238-a19e-9a4112fadb57'::uuid, 'sq', 'E pasaktë'),
  ('38f384a6-4528-5238-a19e-9a4112fadb57'::uuid, 'en', 'False'),
  ('38f384a6-4528-5238-a19e-9a4112fadb57'::uuid, 'mk', 'Неточно'),
  ('55e7a3bf-fe11-55ec-84a9-22ef8f003545'::uuid, 'sq', 'E saktë'),
  ('55e7a3bf-fe11-55ec-84a9-22ef8f003545'::uuid, 'en', 'True'),
  ('55e7a3bf-fe11-55ec-84a9-22ef8f003545'::uuid, 'mk', 'Тачно'),
  ('0df7d919-cffa-5fe8-bdf0-a065a130b387'::uuid, 'sq', 'Të klasifikuar, me qasje të kufizuar dhe detyrime shtesë mbrojtjeje'),
  ('0df7d919-cffa-5fe8-bdf0-a065a130b387'::uuid, 'en', 'Classified, with restricted access and additional protection duties'),
  ('0df7d919-cffa-5fe8-bdf0-a065a130b387'::uuid, 'mk', 'Класифицирана, со ограничен пристап и дополнителни обврски за заштита'),
  ('89c78324-194b-5d9b-8761-049f422d35df'::uuid, 'sq', 'Publike, sepse është informacion i punonjësve të brendshëm'),
  ('89c78324-194b-5d9b-8761-049f422d35df'::uuid, 'en', 'Public, because it is internal employee information'),
  ('89c78324-194b-5d9b-8761-049f422d35df'::uuid, 'mk', 'Јавна, бидејќи е тоа внатрешна информација за вработените'),
  ('08ac4759-8dd9-5ed9-8646-1bfde162fbb6'::uuid, 'sq', 'E pakualifikuar, sepse nuk është informacion për klientë'),
  ('08ac4759-8dd9-5ed9-8646-1bfde162fbb6'::uuid, 'en', 'Unclassified, because it is not client information'),
  ('08ac4759-8dd9-5ed9-8646-1bfde162fbb6'::uuid, 'mk', 'Некатегоризирана, бидејќи не е информација за клиенти'),
  ('ed939e74-676d-5c85-a4e5-081bedb617ca'::uuid, 'sq', 'Të fshihet krejtësisht, sepse nuk duhet për asnjë punë'),
  ('ed939e74-676d-5c85-a4e5-081bedb617ca'::uuid, 'en', 'To be removed entirely, because it is needed for no work'),
  ('ed939e74-676d-5c85-a4e5-081bedb617ca'::uuid, 'mk', 'Да се отстрани целосно, бидејќи не е потребна за никаква работа'),
  ('a103f492-2ab0-55ab-852e-b1bb7819c364'::uuid, 'sq', 'Ndërprerja e sesioneve dhe ndërrimi i fjalëkalimeve të ndërbytura'),
  ('a103f492-2ab0-55ab-852e-b1bb7819c364'::uuid, 'en', 'Terminating sessions and rotating the exposed credentials'),
  ('a103f492-2ab0-55ab-852e-b1bb7819c364'::uuid, 'mk', 'Прекинување на сесиите и промена на изложените податоци за најава'),
  ('a266a2ca-f5a5-50b0-9b03-f4a1137a0a36'::uuid, 'sq', 'Shpresimi se fjalëkalimi i personalit nuk u përdor në të njëjtën kohë'),
  ('a266a2ca-f5a5-50b0-9b03-f4a1137a0a36'::uuid, 'en', 'Hoping the personal password is not reused elsewhere'),
  ('a266a2ca-f5a5-50b0-9b03-f4a1137a0a36'::uuid, 'mk', 'Надевајќи дека личната лозинка не се користи на друго место'),
  ('37511d91-cf21-535b-aeca-1026d0abe8b2'::uuid, 'sq', 'Pastrimi i memories së shfletuesit nga pajisja personale'),
  ('37511d91-cf21-535b-aeca-1026d0abe8b2'::uuid, 'en', 'Clearing the browser cache on the personal device'),
  ('37511d91-cf21-535b-aeca-1026d0abe8b2'::uuid, 'mk', 'Чистење на кешот на прелистувачот на личниот уред'),
  ('8a6cec65-7377-50bf-8478-7b3c70375a5a'::uuid, 'sq', 'Ndryshimi i gjuhës së ndërfaqes së pajisjes'),
  ('8a6cec65-7377-50bf-8478-7b3c70375a5a'::uuid, 'en', 'Changing the device interface language'),
  ('8a6cec65-7377-50bf-8478-7b3c70375a5a'::uuid, 'mk', 'Промена на јазикот на интерфејсот на уредот'),
  ('b2c6eb8d-e9c3-50f8-b723-4c7f3c49c50a'::uuid, 'sq', 'Çfarë ndodhi dhe kur'),
  ('b2c6eb8d-e9c3-50f8-b723-4c7f3c49c50a'::uuid, 'en', 'What happened and when'),
  ('b2c6eb8d-e9c3-50f8-b723-4c7f3c49c50a'::uuid, 'mk', 'Што се случи и кога'),
  ('d8e43415-f37c-5d45-9bad-22e2797ce3ec'::uuid, 'sq', 'Cilat pajisje dhe sisteme janë përfshirë'),
  ('d8e43415-f37c-5d45-9bad-22e2797ce3ec'::uuid, 'en', 'Which devices and systems are involved'),
  ('d8e43415-f37c-5d45-9bad-22e2797ce3ec'::uuid, 'mk', 'Кои уреди и системи се вклучени'),
  ('6ed2f3bb-67e9-59ad-9fec-a39e42bf5671'::uuid, 'sq', 'Hapat e ndjekur ndërsa u vëzhguan faktet'),
  ('6ed2f3bb-67e9-59ad-9fec-a39e42bf5671'::uuid, 'en', 'The steps already taken while the facts were observed'),
  ('6ed2f3bb-67e9-59ad-9fec-a39e42bf5671'::uuid, 'mk', 'Чекорите што веќе се презентираа додека се забележуваа фактите'),
  ('3bcc15be-dc78-50d9-a102-b400b4234aff'::uuid, 'sq', 'Gjykime mbi krimin e mundshëm dhe fajësinë e mundshme'),
  ('3bcc15be-dc78-50d9-a102-b400b4234aff'::uuid, 'en', 'Judgements about the likely crime and likely culprit'),
  ('3bcc15be-dc78-50d9-a102-b400b4234aff'::uuid, 'mk', 'Проценки за веројатното прекршение и веројатниот виновник'),
  ('afec44ff-e07b-5dba-a746-5386a12dcba2'::uuid, 'sq', 'Me kënaqësi, sepse nuk ka pasur pasoja reale'),
  ('afec44ff-e07b-5dba-a746-5386a12dcba2'::uuid, 'en', 'With relief, because no real consequence occurred'),
  ('afec44ff-e07b-5dba-a746-5386a12dcba2'::uuid, 'mk', 'Со задоволство, бидејќи немало вистински последици'),
  ('12477fb2-4073-5f8c-a456-dfbf4dad51ea'::uuid, 'sq', 'Si incident sigurie që kërkon hetim, edhe nëse nuk u dëmtua asgjë'),
  ('12477fb2-4073-5f8c-a456-dfbf4dad51ea'::uuid, 'en', 'As a security incident requiring investigation, even if nothing was harmed'),
  ('12477fb2-4073-5f8c-a456-dfbf4dad51ea'::uuid, 'mk', 'Како безбедносен инцидент што бара истрага, дури и ако ништо не е оштетено'),
  ('2d678af0-4dfe-5f48-80b5-7f9bec20f327'::uuid, 'sq', 'Si një gabim të zakonshëm pa nevojë për asnjë veprim'),
  ('2d678af0-4dfe-5f48-80b5-7f9bec20f327'::uuid, 'en', 'As an ordinary mistake requiring no action'),
  ('2d678af0-4dfe-5f48-80b5-7f9bec20f327'::uuid, 'mk', 'Како обична грешка без потреба за какво било дејство'),
  ('00f2dd38-f51f-5a39-9be4-e047a5ff3235'::uuid, 'sq', 'Si problem i vetëm i performancës së punonjësit'),
  ('00f2dd38-f51f-5a39-9be4-e047a5ff3235'::uuid, 'en', 'As a performance issue only'),
  ('00f2dd38-f51f-5a39-9be4-e047a5ff3235'::uuid, 'mk', 'Само како праша на извршувањето на работата'),
  ('50b6658f-69b8-58e6-a92a-625443c2fbe8'::uuid, 'sq', 'E saktë'),
  ('50b6658f-69b8-58e6-a92a-625443c2fbe8'::uuid, 'en', 'True'),
  ('50b6658f-69b8-58e6-a92a-625443c2fbe8'::uuid, 'mk', 'Тачно'),
  ('b92d3f5a-7623-5647-a780-e7b6c7b79221'::uuid, 'sq', 'E pasaktë'),
  ('b92d3f5a-7623-5647-a780-e7b6c7b79221'::uuid, 'en', 'False'),
  ('b92d3f5a-7623-5647-a780-e7b6c7b79221'::uuid, 'mk', 'Неточно'),
  ('47ea08ab-05da-5c9c-be1a-8ef3cae46764'::uuid, 'sq', 'Sepse kështu shmanget përsëritja e punës dhe humbja e kohës'),
  ('47ea08ab-05da-5c9c-be1a-8ef3cae46764'::uuid, 'en', 'Because it avoids duplicated work and lost time'),
  ('47ea08ab-05da-5c9c-be1a-8ef3cae46764'::uuid, 'mk', 'Затоа што се избегнуваат двојната работа и изгубеното време'),
  ('1cce1c4f-7579-5a3f-80b8-0770f89825a6'::uuid, 'sq', 'Sepse ndajtja e roleve zvogëlon numrin e përgjigjeve të nevojshme'),
  ('1cce1c4f-7579-5a3f-80b8-0770f89825a6'::uuid, 'en', 'Because splitting roles reduces the number of answers needed'),
  ('1cce1c4f-7579-5a3f-80b8-0770f89825a6'::uuid, 'mk', 'Затоа што делењето на улогите го намалува бројот на потребни одговори'),
  ('73509dba-4e19-5614-9c3b-6ad942958901'::uuid, 'sq', 'Sepse pa role askush nuk ka të drejtë të përdorë rrjetin'),
  ('73509dba-4e19-5614-9c3b-6ad942958901'::uuid, 'en', 'Because without roles nobody has the right to use the network'),
  ('73509dba-4e19-5614-9c3b-6ad942958901'::uuid, 'mk', 'Затоа што без улоги никој нема право да ја користи мрежата'),
  ('c65850b0-1b97-52f0-b7b7-529c0bc86afc'::uuid, 'sq', 'Sepse rolet e qarta janë të detyrueshme vetëm për ekipin e IT-së'),
  ('c65850b0-1b97-52f0-b7b7-529c0bc86afc'::uuid, 'en', 'Because clear roles are mandatory only for the IT team'),
  ('c65850b0-1b97-52f0-b7b7-529c0bc86afc'::uuid, 'mk', 'Затоа што јасните улоги се задолжителни само за ИТ тимот')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ---------------------------------------------------------------------
-- Fundi i seed-it. Kursi mbetet is_published = false deri ta shqyrtoje admini.
-- ---------------------------------------------------------------------
