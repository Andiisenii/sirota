-- ====================================================================
-- Sirota — seed i kursit 'siguria-kibernetike-femijet-6-10'
-- Gjeneruar nga services/courses/siguria-kibernetike-femijet-6-10/ (mos e edito me dore).
--   python tools/gen_course_seeds.py
-- ====================================================================

-- ----------------------------------------------------------------------- kursi
insert into public.courses (id, slug, audience, level, duration_min, is_published, sort_order, cert_valid_months)
values ('7db747f5-0b64-57cc-80b4-815e9ad27ac9'::uuid, 'siguria-kibernetike-femijet-6-10', 'kids_6_10', 'basics', 90, false, 50, 12)
on conflict (slug) do update
  set audience          = excluded.audience,
      level             = excluded.level,
      duration_min      = excluded.duration_min,
      cert_valid_months = excluded.cert_valid_months;

-- ----------------------------------------------------------- course_translations
insert into public.course_translations (course_id, lang, title, summary, description_md)
select v.course_id, v.lang, v.title, v.summary, v.description_md
from (values
  ('7db747f5-0b64-57cc-80b4-815e9ad27ac9'::uuid, 'sq', 'Siguria kibernetike për fëmijë 6–10 vjeç', 'Mëso të kujdesesh në internet: çfarë është bota dixhitale, si të mbash një sekret, kënd të besueshëm dhe si të thuash ''jo'' kur diçka të shqetëson.', 'Ky kurs është për fëmijë 6 deri 10 vjeç dhe për prindërit që i shoqërojnë. Çdo leksion është i shkurtër, me ilustrime dhe histori që e shpjegon çdo gjë me fjalë të thjeshta. Fëmija mëson tre gjëra: se çdo gjë që shkruan në internet mund të shihet nga të tjerë, se fjalëkalimi është si një sekret që nuk i thuhet askujt, dhe se kur diçka e bën të ndihet pasigurt, ai/ajo mund t''i thotë një të rrituri që e beson.

Pas leksioneve ka një kuiz me pyetje dhe një provim i vogël me certifikatë, që e kupton se fëmija e mblodhi idenë.'),
  ('7db747f5-0b64-57cc-80b4-815e9ad27ac9'::uuid, 'en', 'Cyber safety for children aged 6–10', 'Learn to be careful online: what the digital world is, how to keep a secret, who is a trusted adult and how to say no when something feels wrong.', 'This course is for children aged 6 to 10 and for the parents who support them. Every lesson is short, with illustrations and a story that explains everything in simple words. The child learns three things: that anything written online can be seen by others, that a password is like a secret nobody should be told, and that when something makes them feel unsafe they can tell a trusted adult.

Each lesson ends with a quiz and the course finishes with a small exam and a certificate that shows the child understood the idea.'),
  ('7db747f5-0b64-57cc-80b4-815e9ad27ac9'::uuid, 'mk', 'Кибер безбедност за деца од 6–10 години', 'Научете да бидете внимателни на интернет: што е дигиталниот свет, како да чувате тајна, кој е доверлив возрасен и како да кажете „не“ кога нешто не изгледа добро.', 'Овој курс е наменет за деца од 6 до 10 години и за родителите што ги поддржуваат. Секој урок е краток, со илустрации и приказна која го објаснува сèто со едноставни зборови. Детето учи три работи: дека сè што се пишува на интернет можат да го видат и другите, дека лозинката е како тајна што не смее да му се каже на никому, и дека кога нешто го насочува несигурно, може да му каже на доверлив возрасен.

Секој урок завршува со квиз, а курсот со мал испит и сертификат.')
) as v(course_id, lang, title, summary, description_md)
on conflict (course_id, lang) do update
  set title         = excluded.title,
      summary       = excluded.summary,
      description_md = excluded.description_md;

-- ----------------------------------------------------------------------- modulet
insert into public.modules (id, course_id, sort_order, level)
select v.id, c.id, v.sort_order, v.level
from (values
  ('5ef9720b-45f9-5210-b1f1-f8c1ac35fb03'::uuid, 1, 'basics'),
  ('fd3277ce-9588-50b0-9fea-7bb9049cdce8'::uuid, 2, 'basics'),
  ('bc479001-6902-5977-a410-d31d91c6b361'::uuid, 3, 'basics'),
  ('67ccb7ee-08e1-5829-bb28-842060e9c71b'::uuid, 4, 'basics')
) as v(id, sort_order, level)
cross join (select id from public.courses where slug = 'siguria-kibernetike-femijet-6-10') c
on conflict (id) do update
  set course_id  = excluded.course_id,
      sort_order = excluded.sort_order,
      level      = excluded.level;

-- ---------------------------------------------------------- module_translations
insert into public.module_translations (module_id, lang, title, intro_md)
select v.module_id, v.lang, v.title, null
from (values
  ('5ef9720b-45f9-5210-b1f1-f8c1ac35fb03'::uuid, 'sq', 'Bota dixhitale'),
  ('5ef9720b-45f9-5210-b1f1-f8c1ac35fb03'::uuid, 'en', 'The digital world'),
  ('5ef9720b-45f9-5210-b1f1-f8c1ac35fb03'::uuid, 'mk', 'Дигиталниот свет'),
  ('fd3277ce-9588-50b0-9fea-7bb9049cdce8'::uuid, 'sq', 'Rregullat e mia dhe të rriturit'),
  ('fd3277ce-9588-50b0-9fea-7bb9049cdce8'::uuid, 'en', 'My rules and the grown-ups'),
  ('fd3277ce-9588-50b0-9fea-7bb9049cdce8'::uuid, 'mk', 'Моите правила и возрасните'),
  ('bc479001-6902-5977-a410-d31d91c6b361'::uuid, 'sq', 'Si më mbroj'),
  ('bc479001-6902-5977-a410-d31d91c6b361'::uuid, 'en', 'How I protect myself'),
  ('bc479001-6902-5977-a410-d31d91c6b361'::uuid, 'mk', 'Како се заштитувам'),
  ('67ccb7ee-08e1-5829-bb28-842060e9c71b'::uuid, 'sq', 'Bashkë me prindin dhe mësuesin'),
  ('67ccb7ee-08e1-5829-bb28-842060e9c71b'::uuid, 'en', 'Working with my parent and my teacher'),
  ('67ccb7ee-08e1-5829-bb28-842060e9c71b'::uuid, 'mk', 'Заедно со родителот и наставникот')
) as v(module_id, lang, title)
on conflict (module_id, lang) do update set title = excluded.title;

-- --------------------------------------------------------------------- leksionet
insert into public.lessons
  (id, module_id, slug, sort_order, duration_min, passing_score, is_kids, is_required, content_status, level, illustration)
select v.id, v.module_id, v.slug, v.sort_order, v.duration_min, 80, v.is_kids, true, 'draft', v.level, v.illustration
from (values
  ('08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, '5ef9720b-45f9-5210-b1f1-f8c1ac35fb03'::uuid, 'cilet-eshte-interneti', 1, 7, true, 'basics', 'kids/6-10/cilet-eshte-interneti.svg'),
  ('aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, '5ef9720b-45f9-5210-b1f1-f8c1ac35fb03'::uuid, 'fjalekalimi-im-sekret', 2, 7, true, 'basics', 'kids/6-10/fjalekalimi-im-sekret.svg'),
  ('5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, '5ef9720b-45f9-5210-b1f1-f8c1ac35fb03'::uuid, 'kush-eshte-miku-im', 3, 7, true, 'basics', 'kids/6-10/kush-eshte-miku-im.svg'),
  ('3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'fd3277ce-9588-50b0-9fea-7bb9049cdce8'::uuid, 'rregullat-e-ekranit', 1, 7, true, 'basics', 'kids/6-10/rregullat-e-ekranit.svg'),
  ('ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'fd3277ce-9588-50b0-9fea-7bb9049cdce8'::uuid, 'te-rriturit-dhe-miqte', 2, 7, true, 'basics', 'kids/6-10/te-rriturit-dhe-miqte.svg'),
  ('16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'fd3277ce-9588-50b0-9fea-7bb9049cdce8'::uuid, 'kur-dicka-me-ngjan', 3, 7, true, 'basics', 'kids/6-10/kur-dicka-me-ngjan.svg'),
  ('3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'bc479001-6902-5977-a410-d31d91c6b361'::uuid, 'te-panjohurit-dhe-te-prishurit', 1, 7, true, 'basics', 'kids/6-10/te-panjohurit-dhe-te-prishurit.svg'),
  ('ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'bc479001-6902-5977-a410-d31d91c6b361'::uuid, 'informacioni-personal', 2, 7, true, 'basics', 'kids/6-10/informacioni-personal.svg'),
  ('9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'bc479001-6902-5977-a410-d31d91c6b361'::uuid, 'si-i-mbaj-fjalekalimet', 3, 7, true, 'basics', 'kids/6-10/si-i-mbaj-fjalekalimet.svg'),
  ('60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, '67ccb7ee-08e1-5829-bb28-842060e9c71b'::uuid, 'bashkesia-me-prindin', 1, 7, true, 'basics', 'kids/6-10/bashkesia-me-prindin.svg'),
  ('0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, '67ccb7ee-08e1-5829-bb28-842060e9c71b'::uuid, 'ne-shkollen-dhe-mesuesi', 2, 7, true, 'basics', 'kids/6-10/ne-shkollen-dhe-mesuesi.svg'),
  ('8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, '67ccb7ee-08e1-5829-bb28-842060e9c71b'::uuid, 'si-te-luaj-me-miku', 3, 7, true, 'basics', 'kids/6-10/si-te-luaj-me-miku.svg')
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
  ('08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'sq', 'Çfarë është interneti dhe kush e sheh', '## Çfarë është interneti
Interneti është një rrjet i madh që lidh telefonat, tabletët dhe kompjuterët. Kur poston një foto, ajo kalon nga telefoni te serveri. Pastaj serveri e dërgon foton te shumë ekrane njëkohësisht. Ky udhëtim quhet postim. Nuk ka magjikëri. Është thjesht një rrugë e gjatë. Në fund të asaj rruge ka shumë njerëz që mund ta shohin.

## Kush mund ta shohë
Në shumicën e faqeve, çdokush mund të shohë një postim që është publik. Kjo do të thotë se edhe njerëz që nuk e njohin fëmijën mund ta shohin. Ndonjë postim mund të ruhet. Dikush mund ta ruajë. Një njeri tjetër mund ta shikojë vite më vonë. Prandaj, çdo gjë që poston, duhet menduar sikur do t''i shikonte një dhomë e plotë. Për fëmijën është e rëndësishme ta kuptojë këtë para se të postojë.

## Çfarë ndodh me një foto që ndahet
Një foto e ndarë nuk zhduket vetë. Ajo mbetet te pajisja, por edhe te serveri dhe te njerëzit që e kanë shkarkuar. Fshirja nga telefoni nuk e fshirë kudo tjetër. Për këtë arsye, pyet veten para se të ndashë një foto. A do ta shihja këtë nëse do t''i shfaqej prindit? Nëse përgjigjja është jo, mos ndaje.

## Pse rriturit duhet ta dinë
Të rriturit e besuar duhet ta dinë çfarë ka parë fëmija. Kjo nuk është spiunim. Është kujdes. Kur fëmija tregon se diçka online i ka bërë turp, i rrituri e dëgjon. Pastaj veprojnë bashkë për ta zgjidhur. Nëse fëmija e thoshte gjithçka vetë, do të kishte problem.', '- Të shpjegojnë me fjalë të thjeshta se çfarë është interneti dhe si shkojnë postonat nga telefoni te për botën.
- Të kuptojnë se kush mund të shikojë çfarë ndajnë online dhe pse një foto nuk zhduket vetë.
- Të thonë prindit ose një të rrituri të besuar kur diçka online i bën të ndihen pasigurt.'),
  ('08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'en', 'What the internet is and who can see it', '## What the internet is
The internet is a big net that connects phones, tablets and computers. When you post a photo, it travels from the phone to a server. Then the server sends the photo to many screens at the same time. This trip is called a post. There is no magic here. It is only a long road. And at the end of that road there are many people who can see it.

## Who can see it
On most pages, anyone can see a post that is public. That means even people who do not know the child can see it. A post can be saved. Someone can keep it. Another person can look at it years later. So everything you post has to be thought about as if a full room would see it. For the child it is important to understand this before posting anything.

## What happens to a shared photo
A shared photo does not disappear by itself. It stays on the device, but also on the server and with the people who downloaded it. Deleting it from the phone does not delete it everywhere else. So ask yourself before you share a photo. Would I like this if my parent saw it? If the answer is no, then do not share it.

## Why the grown-ups need to know
A trusted adult needs to know what the child has seen. This is not spying. It is care. When the child says that something online made her ashamed, the adult listens. Then they solve it together. If the child had to tell everything on her own, she would be in trouble.', '- Explain in simple words what the internet is and how a post travels from the phone to the world.
- Understand who can see what they share online and why a photo does not disappear on its own.
- Tell a parent or a trusted adult when something online makes them feel unsafe.'),
  ('08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'mk', 'Што е интернет и кој го гледа', '## Што е интернетот
Интернетот е голема мрежа што ги поврзува телефоните, таблетите и компјутерите. Кога се објавува фотографија, таа патува од телефонот до серверот. Потоа серверот ја испраќа фотографијата на многу екрани истовремено. Тоа патување се вика објава. Нема магија. Тоа е само долг пат. А на крајот на тој пат има многу луѓе што можат да ја виде.

## Кој може да ја види
На повеќето страници, секој може да ја види објавата што е јавна. Тоа значи дека и луѓе што не го познаваат детето можат да ја виде. Една објава може да се зачува. Некој може да ја задржи. Друг човек може да ја гледа и по многу години. Затоа, сè што објавуваш, помисли го како да би изгледало ако цела соба го гледаше. За детето е важно да го разбере ова пред да објави нешто.

## Што се случува со споделената фотографија
Споделената фотографија не исчезнува сама. Таа останува на уредот, но и на серверот и кај луѓе што ја презеле. Избришувањето од телефонот не ја брише на друго место. Затоа, прашај се пред да споделиш фотографија. Дали би ми се допаднало ова ако мојот родител ме виде? Ако одговорот е не, не споделувај.

## Зошто возрасните треба да знаат
Доверливиот возрасен треба да зна што гледало детето. Тоа не е шпионирање. Тоа е грижа. Кога детето кажува дека нешто онлајн го направило да се срами, возрасниот слуша. Потоа заедно го решаваат проблемот. Ако детето требало сама да каже сè, би имало проблеми.', '- Да го објаснат со едноставни зборови што е интернетот и како патуваат објавите од телефонот до светот.
- Да разберат кој може да ги види објавите што ги споделуваат онлајн и зошто фотографијата не исчезнува сама од себе.
- Да кажат на својот родител или доверлив возрасен кога нешто онлајн ги прави да се чувствуваат несигурно.'),
  ('aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'sq', 'Fjalëkalimi im është sekret', '## Fjalëkalimi është çelësi yt
Imagjino një derë me çelës. Fjalëkalimi yt është çelësi që hap atë derë. Askush nuk ka të drejtë të marrë çelësin nga ti. Nëse dikush të kërkon fjalëkalimin, thuaj: këtë nuk ta ndaj me askënd. Edhe me një shoqe, edhe me një të madh që të kërkon në mesazh. Fjalëkalimi është bërë që të hyjë vetëm ti, jo që dikush të hyjë për ty.

## Fjalëkalimi i thjeshtë fiton
Disa fëmijë mendojnë se sa më e çuditshme është fjalëkalimi, aq më i sigurt është. Nuk është kështu. Fjalëkalimi më i mirë është ai që e mban mend pa e shkruar, por që nuk është thjesht fjala që mban gjithë. Për shembull, lloja e kafshës tënde plus një numër që nuk është viti yt. Fjalëkalimet më të çuditshme janë ato që fëmija harron pas pak javësh.

## Kur e harron fjalëkalimin
Nuk është turp të harrosh. Nuk është turp as të thuash një të rrituri. Fëmija shkon te prindi ose te mësuesja dhe thuaj: e harrova fjalëkalimin, më ndihmo. I rrituri e zgjidh bashkë me të, ose e ndryshon nga kontrolli i llogarisë. Fëmija nuk duhet të provojë dhjetë herë fjalëkalime të gabuara. Nuk duhet të kërkojë ndihmë në internet nga një i panjohur.

## Email-i dhe lojëra nuk janë njësoj
Fjalëkalimi i email-it mbron gjithçka tonë reale: mesazhe, kontakte dhe dhuratë. Fjalëkalimi i lojës mbron vetëm një lojë. Nëse e harron atë të lojës, mund ta ndryshosh vetë. Nëse e harron email-in, problemi është më i madh dhe duhet ndihmë.', '- Të shpjegojnë se fjalëkalimi është një çelës personal dhe nuk i thuhet askujt.
- Të kuptojnë pse një fjalëkalim i thjeshtë dhe i ruajtur është më i mirë se një i çuditshëm që harrohet.
- Të dinë se si të kërkojë ndihmë nga një i rritur i besuar kur harrojnë fjalëkalimin.'),
  ('aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'en', 'My password is a secret', '## The password is your key
Imagine a door with a key. Your password is the key that opens that door. Nobody has the right to take the key from you. If someone asks for your password, say: I do not share this with anyone. Not with a friend, not with an older player who asks in a message. The password is made so that only you can get in, not somebody else for you.

## The simple password wins
Some children think the stranger the password is, the safer it is. That is not true. The best password is one you can remember without writing it down, but that is not only the word everybody knows. For example, the kind of animal your pet is plus a number that is not the year of your birthday. The strangest passwords are the ones a child forgets after a few weeks.

## When you forget the password
Forgetting is not a shame. Asking an adult is not a shame either. The child goes to the parent or the teacher and says: I forgot my password, help me. The adult solves it together with her, or resets it from the account settings. The child should not try ten wrong passwords. She should not ask a stranger on the internet for help.

## Email and game are not the same
The email password protects everything real: messages, contacts and gifts. The game password protects only one game. If you forget the game one, you can change it yourself. If you forget the email one, the problem is bigger and you need help.', '- Explain that a password is a personal key and is not told to anyone.
- Understand why a simple and well-kept password is better than a strange one that gets forgotten.
- Know how to ask a trusted adult for help when the password is forgotten.'),
  ('aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'mk', 'Лозинката е тајна', '## Лозинката е твојот клуч
Замисли врата со клуч. Твојата лозинка е клучот што ја отвора таа врата. Никој нема право да ти го земе клучот. Ако некој ти ја бара лозинката, кажи: ова не го споделувам со никого. Ниту со другар, ниту со поголем играч што прашува по порака. Лозинката е направена за да влезеш само ти, а не некој друг за тебе.

## Едноставната лозинка победува
Некои деца мислат дека колку што е почудна лозинката, толку е посигурна. Тоа не е точно. Најдобрата лозинка е таа што можеш да ја запаметиш без да ја запишуваш, но што не е само зборот што го знаат сите. На пример, видот на твојот миленик плус број што не е годината на твојот роденден. Најчудните лозинки се оние што детето ги заборава по неколку недели.

## Кога ја забораваш лозинката
Да ја заборавиш не е срам. Да побараш возрасен не е срам. Детето оди кај родителот или наставникот и вели: ја заборавав лозинката, помогни ми. Возрасниот го решава тоа заедно со него, или ја менува од поставките на сметката. Детето не треба да проба десет неточни лозинки. Не треба да бара помош на интернет од непознат.

## Е-поштата и играта не се исто
Лозинката на е-поштата го заштитува сè што е вистинско: пораки, контакти и подароци. Лозинката на играта го заштитува само една игра. Ако ја заборавиш оваа на играта, можеш да ја промениш сам. Ако ја заборавиш оваа на е-поштата, проблемот е поголем и треба помош.', '- Да го објаснат дека лозинката е личен клуч и дека не се кажува на никого.
- Да разберат зошто еднаставна и добро чувана лозинка е подобра од чудна која се заборава.
- Да знаат како да побараат помош од доверлив возрасен кога ја забораваат лозинката.'),
  ('5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'sq', 'Kush është miku im online', '## Shoku im i klasës dhe emri në ekran
Një shok në klasë është dikush që e sheh çdo ditë. Ai të jep fletore, të merr borxh lapsin dhe njeh zërin tënd. Një emër në ekran është thjesht tekst. Nuk e shohë fytyrën. Nuk e dëgjon zërin. Nuk e njeh nga hapi. Mund të jetë çdokush, edhe dikush pa asnjë lidhje me ty. Prandaj çdo emër në internet fillon si i panjohur, edhe nëse thotë se është shok.

## Kur një i rritur bën kontakt
Disa njerëz që janë plotësisht të rritur shkruajnë në lojëra dhe bëjnë shoqëri me fëmijë. Kjo është e rrezikshme. I rrituri mund ta shohë fëmijën, mund ta nxitë të dalë nga platforma, mund të kërkojë foto ose adresë. Fëmija nuk ka detyrë të jetë i sjellshëm ndaj askujt online. Rregulli është i thjeshtë: çdo i rritur që nuk e njeh personalisht është i panjohur, njësoj si çdo fëmijë e panjohur.

## Pronari i llogarisë është ti
Në lojën tënde ekziston një person që e zotëron llogarinë. Është ti, ose prindi yt nëse llogaria është e tij. Askush tjetër nuk është pronar, edhe nëse ekziston një buton që thotë ndrysho pronarin. Fëmija mund të shohë reklama që premtojnë dhurata për të ndryshuar pronarin ose fjalëkalimin. Nuk ndodh. Nëse ndodh, njofto menjëherë një të rritur.

## Kur je i sigurt dhe kur jo
Nëse ndihesh i sigurt, vazhdo të bësh gjërat që bën zakonisht. Nëse ndihesh pasigurt, diçka nuk të pëlqen, ose merr mesazh që të kërkon ta fshish, ndalohu dhe shko te një i rritur i besuar. Fëmija që ndalohet nuk është i çuditshëm. Është i zgjuar.', '- Të dallojnë shokun e klasës nga emri që shfaqet në ekran.
- Të kuptojnë se një i rritur që bën kontakt online mund të jetë i rrezikshëm dhe se si të veprojnë.
- Të dinë se pronar i llogarisë është vetë fëmija dhe se si të veprojnë kur ndihen të sigurt ose jo.'),
  ('5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'en', 'Who is my online friend', '## My classmate and the name on the screen
A classmate is someone you see every day. She lends you a notebook, she borrows your pencil and she knows your voice. A name on the screen is only text. You do not see the face. You do not hear the voice. You do not know the step. It can be anybody, even someone with no link to you at all. So every name on the internet starts as a stranger, even if it says it is a classmate.

## When an adult makes contact
Some fully grown people write inside games and make friends with children. That is dangerous. The adult can see the child, can push her to leave the platform, can ask for photos or an address. The child does not have to be polite to anyone online. The rule is simple: every adult she does not know in person is a stranger, the same as every unknown child.

## You own the account
In your game there is one person who owns the account. It is you, or your parent if the account is his. Nobody else is the owner, even if there is a button that says change the owner. The child may see ads that promise gifts in exchange for the owner or the password. That does not happen. If it happens, tell a trusted adult at once.

## When you feel safe and when you do not
If you feel safe, keep doing what you normally do. If you feel unsafe, if you do not like something, or if a message asks you to delete something, stop and go to a trusted adult. A child who stops is not strange. It is smart.', '- Tell apart a classmate from a name that appears on the screen.
- Understand that an adult who makes contact online can be dangerous and how to act.
- Know that they are the owner of the account and how to act when they feel safe or not.'),
  ('5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'mk', 'Кој е мојот пријател онлајн', '## Мојот другар во класот и името на екранот
Другар во класот е некој кого го гледаш секој ден. Тој ти дава тетратка, го бара моливот и го знае гласот ти. Името на екранот е само текст. Не го гледаш лицето. Не го слушаш гласот. Не го познаваш по чекорот. Може да биде секој, дури и некој што нема никаква врска со тебе. Затоа секое име во интернет започнува како непознато, дури и ако вели дека е другар.

## Кога возрасен се вклучува
Некои целосно возрасни луѓе пишуваат во игрите и се дружат со деца. Тоа е опасно. Возрасниот може да го види детето, може да го поттикне да излезе од платформата, може да побара фотографии или адреса. Детето не мора да биде учтиво кон никого онлајн. Правилото е едноставно: секој возрасен кого не го зна лично е непознат, исто како и секое непознато дете.

## Сопственик на сметката си ти
Во твојата игра постои еден човек што ја поседува сметката. Тоа си ти, или родителот ако сметката е негова. Никој друг не е сопственик, дури и ако постои копче што вели смени го сопственикот. Детето може да види реклами што обеќават подароци за да го сменат сопственикот или лозинката. Тоа не се случува. Ако се случи, веднаш кажи на доверлив возрасен.

## Кога си сигурен и кога не си
Ако се чувствуваш сигурен, продолжи да го правиш тоа што го правиш обично. Ако не се чувствуваш сигурен, ако нешто не ти се допаѓа, или ако добиеш порака што бара да избришеш нешто, застани и оди кај доверлив возрасен. Детето што застанува не е чудно. Тоа е паметно.', '- Да го разликуваат другарчињето од класот од името што се појавува на екранот.
- Да разберат дека возрасен кој се вклучува онлајн може да биде опасен и како да постапуваат.
- Да знаат дека се сопственик на сметката и како да постапуваат кога се чувствуваат сигурни или не.'),
  ('3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'sq', 'Rregullat e ekranit tim', '## Rregulli i shkruar
Fëmija 9 vjeç i mbahet mend rregullin më shumë se rregullin e thënë nga prindi. Shkruajeni rregullin në një fletore të vogël. Fëmija e mban fletoren afër tabletit ose telefonit. Rregulli duhet të jetë i shkurtër dhe i qartë. Për shembull: „Lojë deri në orën 18:00. Pastaj një orë pa ekran.“ Fëmija i përsërit rregullin vetë, para se të nisë.

## Kur, sa gjatë dhe ku
Tre pyetje i ndihmojnë fëmijën të mbajë rregullin. Kur? Sa gjatë? Ku? Kurdoherë në kuzhë ose në dhomë, jo në dhomë të gjumit. Sa gjatë? Një pjesë e ditës, jo gjithë ditën. Ku? Në një vend të caktur, që fëmija ta gjejë vetë. Rregulli punon më mirë kur është i thjeshtë. Kur rregulli është i qartë, fëmija nuk ka pse të zgjedhë vetëm.

## Pauzat pa ekran
Pauzat pa ekran janë pjesë e rregullit. Çdo gjysmë ore, fëmija ngrihet dhe lëviz. Shikon larg ekranit, ujë mban, apo del jashtë. Kjo nuk është ndërprerje e lojës. Është kohë e fëmijës për trupin dhe sytë. Fëmija 9 vjeç mëson më shumë kur lëviz dhe pastaj kthehet në detyrë. Pas pauzës, fëmija kthehet i qetë.

## Gjumi dhe rregullat e zgjedhura bashkë
Ekrani duhet të jetë larg para gjumit. Një rregull i mirë fshihet në rutinë. Gjumi i mirë mben fëmijën të qetë nesër. Të rriturit dhe fëmija zgjedhin rregullat bashkë. Fëmija zgjedh kur do të luajë, të rriturit zgjedhin sa gjatë. Në fund shkruani rregullin në fletore. Nëse ndryshon, ndryshojeni bashkë dhe shkruajeni përsëri. Rregulli i ri shkruhet në të njëjtën fletore.', '- Të shkruajnë rregullat e ekranit në një fletore, që t''i mbajë mend fëmija.
- Të përcaktojnë kur, sa gjatë dhe ku përdoret ekrani.
- Të bëjnë pauza pa ekran dhe të ruajnë rregullin e gjumit.'),
  ('3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'en', 'My screen rules', '## The rule written down
A 9-year-old remembers a rule better than a rule that was only said to her. Write the rule in a small notebook. The child keeps the notebook close to the tablet or the phone. The rule must be short and clear. For example: ''Play until 18:00. Then one hour without a screen.'' The child repeats the rule herself, before she starts.

## When, how long and where
Three questions help the child keep the rule. When? How long? Where? Always in the same place, for example in the kitchen. Not in the bedroom. How long? One part of the day, not the whole day. Where? In one fixed place, so the child can find it alone. A rule works better when it is simple. When the rule is clear, the child does not have to choose alone.

## Breaks away from the screen
Breaks away from the screen are part of the rule. Every half hour, the child stands up and moves. She looks far away from the screen, drinks water, or goes outside. This is not a break in the game. It is time for the body and the eyes. A 9-year-old learns more when she moves and then comes back to the task. After the break, the child comes back calm.

## Sleep and rules chosen together
The screen must be away before bedtime. A good rule hides in the routine. Good sleep keeps the child calm the next day. Grown-ups and the child choose the rules together. The child chooses when to play, the grown-ups choose how long. At the end, write the rule in the notebook. If it changes, change it together and write it again. The new rule goes in the same notebook.', '- Write the screen rules in a notebook, so the child can remember them.
- Set when, how long and where the screen is used.
- Take breaks away from the screen and keep the sleep rule.'),
  ('3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'mk', 'Правилата на мојот екран', '## Правилото запишано
Детето на 9 години го запаметува правилото подобро отколку што го запаметува кажаното од родителот. Запишете го правилото во мала тетратка. Детето ја чува тетраката близу до таблетот или телефонот. Правилото треба да биде кратко и јасно. На пример: „Игра до 18:00. Потоа еден час без екран.“ Детето го повторува правилото само, пред да започне.

## Кога, колку долго и каде
Три прашања му помагаат на детето да го држи правилото. Кога? Колку долго? Каде? Секогаш на исто место, на пример во кујната или во дневната соба, а не во спалната соба. Колку долго? Еден дел од денот, а не цел ден. Каде? На едно одредено место, за да го најде детето само. Правилото работи подобро кога е едноставно. Кога правилото е јасно, детето не мора да избира само.

## Паузи надвор од екранот
Паузите надвор од екранот се дел од правилото. Секои половина час, детето станува и се движи. Гледа подалеку од екранот, пие вода или излегува надвор. Тоа не е прекинување на играта. Тоа е време за телото и очите на детето. Деветгодишното дете учи повеќе кога се движи и потоа се враќа на задачата. По паузата, детето се враќа смирено.

## Сон и правила избрани заедно
Екранот треба да биде подалеку пред спиењето. Добро правило се крие во рутината. Добриот сон го држи детето спокојно наутро. Возрасните и детето ги избираат правилата заедно. Детето избира кога ќе игра, а возрасните колку долго. На крајот, запишете го правилото во тетратка. Ако се промени, променете го заедно и запишете го повторно. Новото правило останува во истата тетратка.', '- Да ги запишат правилата за екранот во тетратка, за да ги запамети детето.
- Да одредат кога, колку долго и каде се користи екранот.
- Да прават паузи надвор од екранот и да го чуваат правилото за сон.'),
  ('ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'sq', 'Të rriturit dhe ''miqtë'' e tyre online', '## Llogari nuk do të thotë gjithmonë i sigurt
Në internet takohen edhe njerëz të rritur. Disa kanë llogari për punë, për lajme ose për lojëra. Prindërit tuaj kanë llogari private. Ato janë për vetveten dhe për punë. Fëmija nuk ka pse t''i hapë ose t''i lexojë. Edhe një i rritur me llogari nuk është automatikisht i sigurt. I rrituri mund të shkruajë gjëra që nuk duen.

## Rregulli i moshës para takimit
Rregulli më i thjeshtë është ky: pyesni sa vjeç është personi para se të takoheni. Nëse nuk e thotë moshën, nuk takohet. Edhe kur thotë „Jam 30 vjeç“, pyetini bashkë me fëmijën. Fëmija mëson ta thotë vetë: „Sa vjeç je? Kam 9 vjeç.“ Nëse miku virtual nuk i përgjigjet, fëmija largohet.

## Prindërit kanë llogari private
Llogaria private e prindit është si një ditar i mbyllur. Askush nuk e hap. Prindërit nuk kërkojnë fjalëkalimin e tyre. Fëmija nuk e kërkon asnjëherë fjalëkalimin e prindit. Fëmija ka llogari të vet. Rregulli i familjes është i thjeshtë: pajisjet e prindit mbeten private.

## ''Miku'' virtual nuk është miku real
Një ''miku'' virtual është një figurë në ekran. Nuk ka trup, nuk ka zë, nuk ka përqafje. Ai nuk e njeh fëmijën tuaj. Nuk është shoqe i vërtetë. Shoqja e vërtetë e njeh fëmijën në jetë të përditshme. Fëmija i thonë prindit çdo herë kur një ''miku'' i ri kërkon të takohet jashtë lojës. Prindi i thonë fëmijës: ti nuk takosh askënd vetëm.', '- Të kuptojnë se një i rritur me llogari nuk është automatikisht i sigurt.
- Të përdorin rregullin e pyetjes së moshës para se të takohen me dikë online.
- Të dallojnë ''miqtë'' virtualë nga miqtë e vërtetë dhe të dinë se prindërit kanë llogari private.'),
  ('ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'en', 'Grown-ups and their online ''friends''', '## An account is not always safe
On the internet there are grown-ups too. Some have accounts for work, for news or for games. Your parents have private accounts. Those are for themselves and for work. The child has no reason to open them or to read them. Even a grown-up with an account is not automatically safe. A grown-up can write things that are not nice.

## The age rule before meeting
The simplest rule is this: ask how old the person is before you meet. If they do not tell their age, there is no meeting. Even when they say ''I am 30'', ask together with the child. The child learns to say it alone: ''How old are you? I am 9.'' If the virtual friend does not answer, the child walks away.

## Parents have private accounts
The private account of a parent is like a closed diary. Nobody opens it. Parents do not ask for their password. The child never asks for the parent''s password. The child has an account of her own. The family rule is simple: the parents'' devices stay private.

## A virtual friend is not a real friend
A virtual friend is a figure on the screen. There is no body, no voice and no hug. That person does not know your child. That is not a real friend. A real friend knows your child in everyday life. The child tells a parent every time a new ''friend'' asks to meet outside the game. The parent tells the child: you do not meet anyone alone.', '- Understand that a grown-up with an account is not automatically safe.
- Use the rule of asking the age before meeting someone online.
- Tell virtual friends apart from real ones and know that parents have private accounts.'),
  ('ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'mk', 'Возрасните и нивните „пријатели“', '## Сметката не значи секогаш безбедност
На интернет се среќаваат и возрасни. Некои имаат сметки за работа, за вести или за игри. Твоите родители имаат приватни сметки. Тие се за себе си и за работата. Детето нема причина да ги отвора или да ги чита. Дури и возрасен со сметка не е автоматски безбеден. Возрасен може да пишува работи што не се убави.

## Правилото за возраста пред средбата
Наједноставното правило е ова: прашајте на колку години е човекот пред да се сретнете. Ако не ја каже возраста, нема средба. Дури и кога вели „Имам 30 години“, прашајте заедно со детето. Детето учи да го каже самото: „На колку години си? Имам 9 години.“ Ако виртуелниот пријател не одговори, детето си оди.

## Родителите имаат приватни сметки
Приватната сметка на родителот е како затворен дневник. Никој не ја отвора. Родителите не бараат нивна лозинка. Детето никогаш не ја бара лозинката на родителот. Детето има своја сметка. Семејното правило е едноставно: уредите на родителите остануваат приватни.

## Виртуелниот пријател не е вистински пријател
Виртуелниот пријател е фигура на екранот. Нема тело, нема глас, нема прегрст. Тој не го зна твоето дете. Тоа не е вистински пријател. Вистинскиот пријател го зна твоето дете во секојдневниот живот. Детето му кажува на родителот секој пат кога нов „пријател“ бара да се сретне надвор од играта. Родителот му кажува на детето: ти не се среќаваш со никој сама.', '- Да разберат дека возрасен со сметка не е автоматски безбеден.
- Да го користат правилото за прашање на возраста пред средба со некој онлајн.
- Да ги разликуваат виртуелните пријатели од вистинските и да знаат дека родителите имаат приватни сметки.'),
  ('16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'sq', 'Kur diçka më ngjan', '## Kur dikush kërkon foto
Ndonjëri në internet mund të kërkojë foto. Ndonjëri mund të thotë „Dërgo një foto tënd“, ose „trego si ke uniformë“. Rregulli është i thjeshtë: nuk dërgohet foto askujt. Nuk prishet luaj. Fëmija nuk ka nevojë të shpjegojë shumë. Mjafton të thonë: „Jo, nuk dua të dërgoj foto.“

## Fjalët e tua
Fëmija ka fjalë të veta për të thënë jo. „Jo“ është mjaftueshme. „Mërzitë“ është e vërtetë. „Nuk dua“ është e vërtetë. „Jo, mërzitë“ ose „Jo, nuk dua, po të them.“ Kur dikush ndryshon rregullin e lojës, ai nuk e pranon. Edhe nëse bën diçka që fëmija nuk e dëshiron, përgjigjja është jo. Fëmija nuk ka detyrë të jetë i këndshëm për dikë.

## Si t''i thuash një të rrituri
Nuk është turp. Fëmija thotë: „Diçka ndodhi në internet dhe nuk më pëlqeu.“ Prindi dëgjon, nuk e qërton, dhe i falënderon fëmijën për thënien. Fëmija tregon gjithçka: çfarë ndodhi, kush ishte, dhe çfarë tha. Fëmija nuk duhet të provojë vetë se çfarë ka bërë. Nuk duhet të ruajë provat. Vetëm të thonë.

## Çfarë nuk është faj i fëmijës
Nuk është faj i fëmijës nëse dikush kërkon foto. Nuk është faj i fëmijës nëse dikush thyen rregullin. Nuk është faj i fëmijës nëse ndodh një gjë e keqe. Fëmija nuk ka bërë asgjë të gabuar. Fajin e ka i rrituri që e kërkoi këtë gjë, jo fëmija. Prindërit e dinë se fëmija i ka thënë të vërtetën.', '- Të thonë ''jo'' me fjalë të tyre, kur dikush kërkon foto ose ndryshon rregullin.
- Të thonë çfarë ndodhi një të rrituri të besuar, pa turp.
- Të kuptojnë se fëmija nuk është fajëtor kur dikush thyen një rregull.'),
  ('16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'en', 'When something happens to me', '## When someone asks for a photo
Someone on the internet may ask for a photo. Someone may say ''send me a photo of you'', or ''show how your uniform looks''. The rule is simple: no photo is sent to anyone. The game does not break. The child does not have to explain a lot. It is enough to say: ''No, I do not want to send a photo.''

## Your own words
The child has her own words for saying no. ''No'' is enough. ''I do not like it'' is true. ''I do not want'' is true. ''No, I do not like it'' or ''No, I do not want, I am telling you.'' When someone changes the rule of the game, they do not accept it. The same goes for something the child does not want. The child has no duty to be nice to anyone.

## How to tell a trusted adult
It is not a shame. The child says: ''Something happened on the internet and I did not like it.'' The parent listens, does not laugh, and thanks the child for telling. The child tells everything: what happened, who it was, and what they said. The child does not have to prove alone what she has done. She does not have to keep the proof. She only has to say it.

## What is not the child''s fault
It is not the child''s fault if someone asks for a photo. It is not the child''s fault if someone breaks a rule. It is not the child''s fault if something bad happens. The child has done nothing wrong. The fault belongs to the grown-up who asked for it, not to the child. The parents know that the child told them the truth.', '- Say no in their own words, when someone asks for a photo or changes a rule.
- Tell a trusted adult what happened, without shame.
- Understand that the child is not at fault when someone breaks a rule.'),
  ('16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'mk', 'Кога нешто ми се случува', '## Кога некој бара фотографија
Некој на интернет може да побара фотографија. Некој може да каже „Испрати ми фотографија“ или „Покажи како изгледаш“. Правилото е едноставно: не се испраќа фотографија на никој. Играта не се расипува. Детето не мора да објаснува многу. Е доволно да каже: „Не, не сакам да испраќам фотографија.“

## Твоите зборови
Детето има свои зборови за да каже не. „Не“ е доволно. „Не ми се допаѓа“ е точно. „Не сакам“ е точно. „Не, не ми се допаѓа“ или „Не, не сакам, само ти кажувам.“ Кога некој менува правилото на играта, тоа не се прифаќа. Истото важи и за нешто што детето не го сака. Детето не е должно да биде милно за некој.

## Како да му кажеш на доверлив возрасен
Тоа не е срам. Детето вели: „Нешто се случи на интернет и не ми се допадна.“ Родителот слуша, не се смее и му заблагодарува на детето што кажало. Детето кажува сè: што се случи, кој беше и што рече. Детето не мора самостојно да докажува што направило. Не мора да чува докази. Само треба да каже.

## Што не е вина на детето
Не е вина на детето ако некој побара фотографија. Не е вина на детето ако некој го прекрши правилото. Не е вина на детето ако се случи нешто лошо. Детето не направило ништо погрешно. Вината е на возрасниот што го побара тоа, а не на детето. Родителите знаат дека детето им кажало вистина.', '- Да кажат „не“ со свои зборови, кога некој бара фотографија или менува правило.
- Да му кажат на доверлив возрасен што се случило, без срам.
- Да разберат дека детето не е виновно кога некој го прекршува правило.'),
  ('3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'sq', 'Nuk u bëj shok me të panjohurit', '## Një llogari me foto të huaj
Në një lojë online fëmija 9 vjeç gjen një llogari me foto të panjohur. Mesazhi thotë: pse nuk jemi shoqë? Fëmija nuk e njeh atë person. Rregulli i thjeshtë është ky: çdo llogari e panjohur mbetet e panjohur, sa më shumë që duket e bukur.

## Çfarë nuk bën një fëmijë
Fëmija nuk jep emrin e plotë. Nuk tregon emrat e familjes. Nuk thotë ku banon. Nuk thotë ku shkon në shkollë. Nuk dërgon foto të veta ose të familjes. Nuk pranon video ose audio nga një i panjohur. Nuk takohet vetëm me askënd. Nuk hap lidhje që vjen nga mesazhi. Nëse dikush i thërret në telefon, fëmija nuk përgjigjet. Nëse dikush i shkruan, fëmija nuk përgjigjet. Heshtja është një përgjigje e mirë.

## Çfarë thotë një i rritur i besuar
I rrituri i besuar thotë gjithçka shkurt dhe pa akuzë. Ai thotë: kjo është e panjohur, prandaj nuk vazhdojmë. Ai merr telefonin dhe e bën llogarinë të bllokuar. Ai nuk pyet fëmijën pse nuk ka thënë më shumë. Ai thotë: ti ke bërë mirë që nuk ke dhënë informacion. Fëmija nuk ka faj. Rregulli vlen për të gjithë, jo vetëm për fëmijën. Fëmija mëson emrin e vet vetëm nga prindi ose mësuesi.

## Ku ndihet në krizë
Ndonjëherë fëmija nuk tregon menjëherë. Ai mund të ndihet i turpër ose i frikshëm. Fëmija largohet nga ekrani dhe nuk do të luajë më. Zemra i rrahet shpejt. Fëmija nuk do të thotë asgjë për mesazhin. Nëse fëmija ndihet pasigurt, ai thërret një të rritur të besuar. Ai mund të thërretë edhe prindin. Prindërit e dëgjojnë dhe nuk e ngarkojnë me shumë pyetje.', '- Të mos bëhen shok me llogari të panjohura në internet.
- Të kuptojnë çfarë nuk duhet t''u japë një personit të panjohur.
- Të thërretin një të rritur të besuar kur ndihen pasigurt.'),
  ('3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'en', 'I don''t befriend strangers', '## An account with a foreign photo
In an online game the 9-year-old finds an account with a photo of a stranger. The message says: why are we not friends? The child does not know this person. The simple rule is this: every unknown account stays unknown, no matter how nice it looks.

## What a child does not do
The child does not give the full name. The child does not tell family names. The child does not say where they live. The child does not say which school they go to. The child does not send a photo of themselves or of their family. The child does not accept video or audio from a stranger. The child does not meet anyone alone. The child does not open a link that comes in a message. If a stranger calls, the child does not answer. If a stranger writes, the child does not answer. Silence is a good answer.

## What a trusted adult says
A trusted adult says everything short and without blame. They say: this is unknown, so we stop here. They take the phone and block the account. They do not ask the child why she did not say more. They say: you did well by giving no information. The child is not to blame. The rule is for everyone, not only for the child. The child learns her full name only from a parent or a teacher.

## When a child feels in danger
Sometimes the child does not tell at once. She may feel ashamed or scared. The child pulls away from the screen and does not want to play. Her heart beats fast. The child does not want to say anything about the message. If the child feels unsafe, she calls a trusted adult. She can call the parent. The parent listens and does not ask too many questions.', '- To avoid making friends with unknown accounts online.
- To understand what must not be given to a stranger.
- To call a trusted adult when the child feels unsafe.'),
  ('3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'mk', 'Не се дружам со непознати', '## Сметка со туѓа фотографија
Во една онлајн игра детето на 9 години наоѓа сметка со фотографија на непознат човек. Пораката вели: зошто не сме пријатели? Детето не го зна тој човек. Едноставното правило е ова: секоја непозната сметка останува непозната, без оглед колку изгледа убаво.

## Што не прави детето
Детето не го дава своето цело име. Не ги трегон имињата на семејството. Не вели каде живее. Не вели во кое училиште оди. Не праќа фотографија од себе или од семејството. Не прифаќа видео или аудио од непознат човек. Не се среќава сама со никого. Не отвора линк што доаѓа во порака. Ако непознат се јави по телефон, детето не одговара. Ако непознат пишува, детето не одговара. Молчанието е добар одговор.

## Што вели доверливиот возрасен
Доверливиот возрасен вели сè кратко и без обвинување. Тој вели: ова е непознато, затоа не продолжуваме. Тој го зема телефонот и ја блокира сметката. Тој не го прашува детето зошто не рекла повеќе. Тој вели: добро си направила што не дала информации. Детето не е виновно. Правилото важи за сите, не само за детето. Детето го научува своето цело име само од родител или од наставник.

## Кога детето се чувствува небезбедно
Понекогаш детето не веднаш кажува. Тоа може да се чувствува срамно или исплашено. Детето се оддалечува од екранот и не сака да игра. Срцето му бие брзо. Детето не сака да каже ништо за пораката. Ако детето се чувствува небезбедно, тоа повикува доверлив возрасен. Тоа може да го повика и родителот. Родителот слуша и не поставува премногу прашања.', '- Да не се дружат со непознати сметки онлајн.
- Да разбереат што не смее да им се даде на непознат човек.
- Да повикуваат доверлив возрасен кога се чувствуваат небезбедно.'),
  ('ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'sq', 'Çfarë nuk ndahet me askënd', '## Informacioni personal
Informacioni personal është çdo gjë që tregon kush është fëmija. Emri i plotë është pjesë e tij. Emrat e familjes janë pjesë e tij. Adresa e shtëpisë është pjesë e tij. Shkolla ku shkon është pjesë e tij. Mosha është pjesë e tij. Vendbanimi është pjesë e tij. Nëse fëmija jep këto gjëra, ai nuk po fol për veten. Ai po jep informacion që njerëzit ta gjejnë. Në internet askush nuk e njeh fëmijën, prandaj çdo detaj i vogël ndihmon.

## Informacion që të bën të gjesh
Disa gjëra duken të padëmshme, por janë shenjë. Logoja e vogël e shkollës në kënd të faqes. Zëri i autobusit në sfond. Këto gjëra nuk tregojnë emrin, por tregojnë vendin. Për këtë arsye fotot e reja kontrollohen për detaje të tepërt para se t''i dërgojnë.

## Ku duhet t''i përdorim emrin e plotë
Emri i plotë është i nevojshëm vetëm aty ku kërkohet. Në një lojë ku fëmija krijon personazhin e vet, emri është i mirë. Në një lojë ku fitohen medalje, emri shfaqet në tabelë. Nëse fëmija duhet të shkruajë emrin e plotë në një aplikacion, prindi e bën bashkë me të. Në çdo vend tjetër përdor një nick që nuk tregon asgjë për të. Nëse një faqe kërkon emrin e plotë, por nuk i duhet, fëmija e lë bosh.

## Shembull praktik
Fëmija 9 vjeç bën një foto me miqtë para shtëpisë. Në sfond duket tabela e autobusit me numrin e rrugës. Fëmija e dërgon te një shoqe në internet. Shoku e di ku banon, sepse e njeh rrugën. Prindi e vëren këtë dhe i sugjeron fëmijës ta fshijë foton ose ta bëjë përsëri. Mësimi është i qartë: një detaj i vogël mund të tregojë shumë.', '- Të dallojnë informacionin personal nga detajet që tregojnë vendin.
- Të kontrollojnë fotot e reja para se t''i dërgojnë dikush.
- Të vendosin ku duhet përdorur emri i plotë dhe ku jo.'),
  ('ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'en', 'What I don''t share with anyone', '## Personal information
Personal information is everything that says who the child is. The full name is part of it. The family names are part of it. The home address is part of it. The school is part of it. The age is part of it. The neighbourhood is part of it. When the child gives these things, he is not talking about himself. He is giving information so people can find him. On the internet nobody knows the child, so every small detail helps.

## Information that makes you findable
Some things look harmless, but they are signs. The small school logo in the corner of the page. The sound of a bus in the background. These things do not show the name, but they show the place. That is why new photos are checked for extra details before they are sent.

## Where to use the full name
The full name is needed only where it is asked for. In a game where the child creates her character, the name is fine. In a game where medals are won, the name appears on the board. If the child has to write her full name in an app, the parent does it together with her. Everywhere else the child uses a nickname that tells nothing about her. If a page asks for the full name but does not need it, the child leaves it empty.

## Practical example
The 9-year-old makes a photo with friends in front of the house. In the background there is a bus sign with the street number. The child sends it to a friend online. The friend knows where he lives, because he knows the street. The parent notices this and suggests deleting the photo or making a new one. The lesson is clear: one small detail can show a lot.', '- To tell personal information apart from details that show the place.
- To check new photos before sending them to someone.
- To decide where the full name is needed and where it is not.'),
  ('ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'mk', 'Што не споделувам со никој', '## Лични информации
Личните информации се се што покажува кој е детето. Целосното име е дел од нив. Имињата на семејството се дел од нив. Адресата на куќата е дел од нив. Училиштето е дел од нив. Возраста е дел од нив. Кварлот е дел од нив. Кога детето ги дава овие работи, тоа не зборува за себе. Тоа дава информации за да може да се најде. На интернет никој не го зна детето, затоа секој мал детал помага.

## Информации што те прават лесно пронајлив
Некои работи изгледаат безобидни, но се знаци. Малата ознака на училиштето во аголот на страницата. Звукот на автобусот во позадината. Овие работи не го покажуваат името, но го покажуваат местото. Затоа новите фотографии се проверуваат за детали пред да се испратаат.

## Каде да го користиме целосното име
Целосното име е потребно само таму каде што се бара. Во игра каде детето го создава својот лик, името е сосема во ред. Во игра каде се добиваат медали, името се појавува на таблата. Ако детето треба да го запише целосното име во апликација, родителот го прави тоа заедно со него. На сите други места детето користи надомак што не кажува ништо за него. Ако една страница бара целосно име, но не му е потребно, детето го оставува празно.

## Практичен пример
Детето на 9 години прави фотографија со пријателите пред куќата. Во позадината се гледа знак на автобус со бројот на улицата. Детето ја испраќа на еден пријател онлајн. Пријателот зна каде живее, бидејќи ја зна улицата. Родителот го забежува тоа и му предлага на детето да ја избрише фотографијата или да направи нова. Пораката е јасна: еден мал детал може да покаже многу.', '- Да го разликуваат личниот податок од деталите што го покажуваат местото.
- Да ги проверуваат новите фотографии пред да ги испратаат на некој.
- Да решат каде се потребно целосното име и каде не е.'),
  ('9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'sq', 'Si i mbaj fjalëkalimet e mia', '## Një fjalëkalim për çdo llogari
Çdo llogari ka fjalëkalimin e vet. Fjalëkalimi i një llogarie nuk hap llogarinë tjetër. Nëse fëmija përdor të njëjtin fjalëkalim kudo, një vend i fjalëkalimit i jep të gjitha llogaritë. Pra çdo llogari ka fjalëkalim të ndryshëm. Tableti ka fjalëkalimin e vet, telefoni ka të vetin, email-i ka të vetin. Kështu një problem mbetet i vogël.

## Si duhet të jetë fjalëkalimi
Fjalëkalimi duhet të jetë i gjatë dhe i thjeshtë për t''u mbajtur mend. Katër fjalë të pashkakushme janë më të sigurta se një fjalë e vetme. Fëmija nuk e ka shënuar dot. Prindërit e mbajnë fjalëkalimin në një vend të sigurt. Fjalëkalimi nuk është fjalë që fëmija duhet të kujtojë për jetë. Është sekret që ai zgjedh një herë.

## Kur dhe ku shkruhet fjalëkalimi
Fjalëkalimi shkruhet vetëm aty ku kërkohet emri i llogarisë dhe fjalëkalimi. Nëse një faqe thërret hyr, por nuk është llogaria e fëmijës, fjalëkalimi nuk shkruhet atje. Nëse një faqe kërkon fjalëkalimin e një llogarie tjetër, fëmija del menjëherë. Shenjat e faqes së rreme janë të qarta: gabime në shkronja, fjalë që nuk thonë asgjë, ngjyra që duken të huaja dhe një adresë që nuk është ajo që pritej.

## Nëse fjalëkalimi del
Ndonjëherë fjalëkalimi del jashtë. Fëmija e thërret prindin ose një të rritur të besuar. Ai thërret menjëherë: nuk është faj i yt. Fëmija nuk e fshin dhe nuk e ndryshon vetë. Fjalëkalimin e ndryshon me ndihmën e të rriturit, i cili e bën të gjitha llogaritë. Fëmija nuk fshih informacionin. Ai mëson se fjalëkalimi ndryshohet shpejt, por fjalët e mira mbeten.', '- Të përdorin fjalëkalim të ndryshëm për çdo llogari dhe pajisje.
- Të njohin shenjat e një faqeje të rreme para se të shkruajnë fjalëkalimin.
- Të veprojnë si duhet kur fjalëkalimi i tyre del jashtë.'),
  ('9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'en', 'How I keep my passwords safe', '## One password for every account
Every account has its own password. The password of one account does not open another account. If the child uses the same password everywhere, one leak gives away all the accounts. So every account gets a different password. The tablet has its own, the phone has its own, the email has its own. That way a problem stays small.

## How a password should be
The password should be long and simple to remember. Four random words are safer than one word. The child does not have to write it down. The parents keep the password in one safe place. The password is not a word the child must remember for life. It is a secret she picks once.

## When and where the password is typed
The password is typed only where the account name and the password are asked for. If a page calls log in but it is not the child''s account, the password is not typed there. If a page asks for the password of another account, the child leaves at once. The signs of a fake page are clear: spelling mistakes, words that mean nothing, colours that look strange and an address that is not the expected one.

## If the password leaks
Sometimes a password gets out. The child calls a parent or a trusted adult. They say at once: this is not your fault. The child does not delete it and does not change it alone. The password is changed with the help of the adult, who changes it for all the accounts. The child does not hide the information. The child learns that a password can be changed quickly, but good habits stay.', '- To use a different password for every account and device.
- To recognise the signs of a fake page before typing the password.
- To act correctly when their password leaks out.'),
  ('9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'mk', 'Како ги чувам моите лозинки', '## Една лозинка за секоја сметка
Секоја сметка има своја лозинка. Лозинката на една сметка не ја отвора другата. Ако детето ја користи истата лозинка секаде, едно протекување ги дава сите сметки. Затоа секоја сметка добива своја лозинка. Таблетот има своја, телефонот има своја, имејлот има своја. Така проблемот останува мал.

## Како треба да изгледа лозинката
Лозинката треба да биде долга и лесна за запаметување. Четири случајни зборови се посигурни од еден збор. Детето не мора да ја запишува. Родителите ја чуваат лозинката на едно безбедно место. Лозинката не е збор што детето мора да го памети цел живот. Таа е тајна што го избира еднаш.

## Кога и каде се внесува лозинката
Лозинката се внесува само таму каде се бараат корисничкото име и лозинката. Ако страницата вели најави, но не е сметката на детето, таму не се внесува лозинката. Ако страницата бара лозинка од друга сметка, детето веднаш излегува. Знаците на лажната страница се јасни: грешки во буквите, зборови што не значат ништо, бои што изгледаат чудно и адреса што не е онаа што се очекуваше.

## Ако лозинката излезе
Понекогаш лозинката излезе надвор. Детето го повикува родителот или доверлив возрасен. Тие веднаш велат: ова не е твоја вина. Детето не ја брише и не ја менува само. Лозинката ја менуваат заедно со возрасниот, кој го прави тоа за сите сметки. Детето не го крие информацијата. Детето учи дека лозинката може брзо да се смени, но добрите навики остануваат.', '- Да користат различна лозинка за секоја сметка и уред.
- Да ги препознаваат знаците на лажна страница пред да ја внесат лозинката.
- Да постапуваат правилно кога нивната лозинка излезе надвор.'),
  ('60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'sq', 'Bashkë me prindin', '## T''i tregosh prindit çfarë bën
Fëmija tregon prindit çfarë bën në internet sepse kështu ndjehet i sigurt. Ai tregon gjëra të zakonshme: cilat lojëra luaj, kënd ndodhet, kë me shkruar. Prindi nuk spiunon. Ai nuk kontrollon çdo mesazh fshehur. Ai vetëm dëgjon dhe kujton. Besimi ka rëndësi në të dyja anët. Fëmija i beson prindit dhe prindi i beson fëmijës. Kur besimi ekziston, rregullat janë më të lehta. Gjërat e vogla thuhen më shpejt.

## Si t''i thuash jo ose mërzitë
Ndonjëherë fëmija nuk dëshiron diçka. Ai nuk pritet të zotohet gjithmonë. Ai mund të thotë: kjo më mërzit. Ai mund të thotë: jo, s''e dua. Ai mund të thotë: mërzitë ta bëj vetëm. Fjalët e thjeshta janë mjaftueshme. Ai nuk ka nevojë të qëndrojë i tërhequr. Ai nuk duhet të qëndrojë i qortuar nëse thotë jo. Prindi dëgjon, pranon mendimin dhe kërkon shpjegim të shkurtër. Fëmija nuk ka nevojë të japë shpjegim të gjatë.

## Rregullat që vendosen bashkë
Rregullat më të mira vendosen bashkë. Fëmija zgjedh një orë për lojërat. Prindi zgjedh cilat faqe lejohen. Të dyja shkruajnë oraret në një fletore të vogël. Fletorja shfaqet pranë ekranit. Fletorja nuk është dënim. Fletorja është një marrëveshje. Nëse ndodh diçka e papritur, ata e shohin bashkë. Askush nuk e shkelb marrëveshjen vetë.

## Kur rregulli duhet ndryshuar
Rregullat mund të ndryshohen me kohë. Kur fëmija bëhet më i madh, disa rregulla bëhen të tepërt. Kur një lojë bëhet e ndryshme, prindi e shikon përsëri. Ndryshimi bëhet së bashku, me fjalë të qarta. Nuk ndryshon fshehur dhe nuk prishet rregulli nga njëra nga palët. Fëmija mëson se besimi vazhdon edhe kur rregulli ndryshon.', '- Të tregojnë prindit çfarë bëjnë në internet, për besim dhe jo për spiunim.
- Të thonë jo ose mërzitë pa u thyer në lot.
- Të vendosin rregullat bashkë dhe t''i ndryshojnë kur nevojitet.'),
  ('60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'en', 'Working with my parent', '## Showing your parent what you do
The child shows a parent what they do online because it feels safe. They show ordinary things: which games they play, where they are, who they chat with. The parent does not spy. The parent does not read every hidden message. The parent only listens and remembers. Trust matters on both sides. The child trusts the parent and the parent trusts the child. When trust is there, rules are easier. Small things are said much faster.

## How to say no or I do not like it
Sometimes the child does not want something. They do not have to agree every time. They can say: this makes me upset. They can say: no, I do not want to. They can say: I do not like it, I want to do it myself. Simple words are enough. The child does not have to fall apart. The child does not have to keep a straight face when saying no. The parent listens, accepts the opinion and asks for a short reason. The child does not have to give a long speech.

## Rules that you set together
The best rules are set together. The child picks one hour for games. The parent picks which sites are allowed. Both of them write the times in a small notebook. The notebook stays next to the screen. The notebook is not a punishment. The notebook is an agreement. If something unexpected happens, they look at it together. Nobody breaks the agreement alone.

## When a rule has to change
Rules can change with time. When the child gets older, some rules become too much. When a game changes, the parent looks at it again. The change is made together, with clear words. Nothing changes in secret and nobody breaks the rule alone. The child learns that trust goes on even when the rule changes.', '- To show a parent what they do online, for trust and not for spying.
- To say no or I do not like it without breaking down.
- To set the rules together and to change them when needed.'),
  ('60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'mk', 'Заедно со родителот', '## Му покажуваш на родителот што правиш
Детето му покажува на родителот што прави на интернет затоа што така се чувствува безбедно. Тоа му покажува работи од секојдневното: кои игри игра, каде се наоѓа, со кого се пишува. Родителот не шпионира. Родителот не чита секоја скриена порака. Родителот само слуша и запаметува. Довербата е важна на двете страни. Детето му верува на родителот и родителот му верува на детето. Кога има доверба, правилата се полесни. Малите работи се кажуваат многу побрзо.

## Како да кажеш не или не ми се допаѓа
Понекогаш детето не сака нешто. Тоа не мора да се согласи секогаш. Тоа може да вели: ова ми се меси. Тоа може да вели: не, не сакам. Тоа може да вели: не ми се допаѓа, сакам да го направам сама. Едноставни зборови се доволни. Детето не мора да се расплаче. Детето не мора да прави фаса кога вели не. Родителот слуша, го прифаќа мислењето и бара кратко објаснување. Детето не мора да дава долго објаснување.

## Правила што ги поставувате заедно
Најдобрите правила се поставуваат заедно. Детето избира еден саат за игрите. Родителот избира кои страници се дозволени. Двојцата ги пишуваат часовите во мала тетратка. Тетратката стои до екранот. Тетратката не е казна. Тетратката е договор. Ако се случи нешто неочекувано, тие заедно го гледаат тоа. Никој не го крши договорот сам.

## Кога треба да се промени правилото
Правилата можат да се менуваат со време. Кога детето станува поголемо, некои правила стануваат премногу. Кога една игра се менува, родителот повторно ја гледа. Промената се прави заедно, со јасни зборови. Ништо не се менува тајно и никој не го крши правилото сам. Детето учи дека довербата продолжува дури и кога правилото се менува.', '- Да му покажат на родителот што прават онлајн, за доверба, а не за шпионирање.
- Да кажат не или не ми се допаѓа без да се расплакат.
- Да ги поставуваат правилата заедно и да ги менуваат кога е потребно.'),
  ('0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'sq', 'Në shkollë dhe me mësuesin', '## Pajisjet dhe llogaritë e shkollës
Shkolla ka pajisje dhe llogari për nxënësit. Tableti i klasës është pronë e shkollës. Llogaria e shkollës ka fjalëkalim që e dinë mësuesi. Nëse nxënësi e harron, ai thërret mësuesin dhe merr ndihmë. Ai nuk provon vetë të zgjedhë fjalëkalimin e ri. Fjalëkalimi i shkollës nuk përdoret jashtë shkollës. Nëse nxënësi e merr në shtëpi, ai e thërret mësuesin ose prindin.

## Mesazhi që vjen në shkollë
Një ditë tableti i klasës tregon një mesazh. Mesazhi thotë se ka një dhuratë për nxënësin nëse hap një lidhje. Nxënësi nuk e hap. Ai e tregon menjëherë mësuesit. Mësuesi e shikon çështjen me të. Mësuesi nuk e qëllon nxënësin. Mësuesi thotë: mirë që nuk e hapët. Mesazhi i panëprishur mbetet mesazh i panëprishur.

## Kujt i thotë mësuesi
Mësuesi i thotë prindit të nxënësit. Prindi e falënderon mësuesin. Prindi flet me fëmijën pa akuzë. Mësuesi flet edhe me prindin e fëmijës nga klasa, nëse nevojitet. Fëmija nuk mendon se mësuesi ka bërë ndonjë gjë të keqe. Fëmija mëson se mësuesi mbron nxënësin, jo se e spiunon.

## Rregullat e klasës për internetin
Në klasë ekzistojnë rregulla të qarta. Telefoni personal nuk përdoret gjatë orës. Faqet e përshtatshme për moshën janë të lejuara. Dhuratat online nuk zëvendësohen me dhuratë reale. Kur një rregull i ri vjen, mësuesi e shpjegon gjithë klasës. Kur nxënësi mendon se një rregull duhet ndryshuar, ai e thotë mësuesit me respekt.', '- Të gjejnë se kush ka qasje në pajisjet dhe llogaritë e shkollës.
- Të thonë menjëherë mësuesit kur vjen një mesazh i çuditshëm.
- Të respektojnë rregullat e klasës për përdorimin e internetit.'),
  ('0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'en', 'At school and with the teacher', '## School devices and school accounts
The school has devices and accounts for the students. The class tablet belongs to the school. The school account has a password that the teacher knows. If a student forgets it, she calls the teacher and gets help. She does not try to choose a new password alone. The school password is not used outside school. If a student takes it home, she calls the teacher or the parent.

## A message that arrives at school
One day the class tablet shows a message. The message says there is a gift for the student if she opens a link. The student does not open it. She shows the teacher at once. The teacher looks at the case with her. The teacher does not blame the student. The teacher says: well done for not opening it. The unopened message stays unopened.

## Who the teacher tells
The teacher tells the parent of the student. The parent thanks the teacher. The parent talks with the child without blame. The teacher also talks with the other parent if it is needed. The child does not think the teacher did something bad. The child learns that the teacher protects the student, not that she spies.

## Class rules for the internet
The class has clear rules. Personal phones are not used during the lesson. Pages that fit the age are allowed. Online gifts are not paid with real gifts. When a new rule comes, the teacher explains it to the whole class. When a student thinks a rule should change, she says it to the teacher with respect.', '- To find out who has access to the school devices and accounts.
- To tell the teacher at once when a strange message arrives.
- To follow the class rules for using the internet.'),
  ('0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'mk', 'Во училиште и со наставникот', '## Уреди и сметки на училиштето
Училиштето има уреди и сметки за учениците. Таблетот во одделението е сопственост на училиштето. Сметката на училиштето има лозинка што ја зна наставникот. Ако ученикот ја заборави, тој го повикува наставникот и добива помош. Тој не се обидува сам да избере нова лозинка. Лозинката на училиштето не се користи надвор од училиштето. Ако ученикот ја земе дома, тој го повикува наставникот или родителот.

## Порака што пристигнува во училиште
Еден ден таблетот во одделението покажува порака. Пораката вели дека има подарок за ученикот ако отвори линк. Ученикот не го отвора. Тој веднаш ја покажува на наставникот. Наставникот го разгледува случајот со него. Наставникот не го обвинува ученикот. Наставникот вели: добро што не си го отворил. Неотворената порака останува неотворена.

## На кого му кажува наставникот
Наставникот му кажува на родителот на ученикот. Родителот му заблагодарува на наставникот. Родителот разговара со детето без обвинување. Наставникот разговара и со другиот родител ако е потребно. Детето не мисли дека наставникот направил нешто лошо. Детето учи дека наставникот го заштитува ученикот, а не шпионира.

## Правила на одделението за интернет
Во одделението има јасни правила. Личните телефони не се користат за време на часот. Страниците што му одговараат на возраста се дозволени. Онлајн подарците не се заменуваат со вистински подароци. Кога доаѓа ново правило, наставникот го објаснува на целото одделение. Кога ученикот мисли дека некој правило треба да се промени, тој му кажува на наставникот со почит.', '- Да откриат кој има пристап до уредите и сметките на училиштето.
- Да му кажат веднаш на наставникот кога ќе дојде чудна порака.
- Да ги почитуваат правилата на одделението за користење интернет.'),
  ('8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'sq', 'Si të luaj me miku', '## Para se të luash
Fëmija kontrollon disa gjëra para se të luaj një lojë online. Ai kontrollon kush e ka bërë lojën. Ai kontrollon sa vjeç duhet të jesh për të luaj. Ai kontrollon nëse ka shumë reklama. Ai kontrollon nëse duhet të paguash para të vërteta. Ai kontrollon lojën edhe me një të rritur të besuar. Nëse diçka nuk duket e mirë, ai nuk luaj.

## Çfarë zgjedh dhe çfarë nuk ndodh
Në lojë ka dhurata që dukeshin interesante. Fëmija zgjedh vetëm dhuratat që janë falas. Ai zgjedh dhuratën që nuk kushton para reale. Ai nuk blen asgjë me para të vërteta. Gjërat që ndodhin brenda lojës nuk janë të vërteta. Një monedhë në lojë nuk blen gjë në botën reale. Një shok virtual nuk është shok i vërtetë. Fëmija e di se brenda lojës askush nuk prek prej tij.

## Koha e luajës dhe ndarja e kohës
Luajra online zë vendin e kohës me shoqëri dhe me pushkim. Fëmija luan një orë në ditë. Fëmija luan vetëm kur ka bërë detyrat. Fëmija ndalon lojën para orarit të gjumit. Kur shoku e thërret në një lojë, fëmija thotë: sot nuk mundem. Fëmija nuk e ndërpret gjithçka për një mesazh.

## Kur lojë ndalohet për siguri
Ndonjëherë lojë duhet ndërprerë. Mesazhi kërkon dhuratë me para reale. Dikush kërkon të dalin nga lojë në një vend tjetër. Fëmija mbyll lojën dhe thërret prindin ose mësuesin. Ai nuk e vazhdon vetëm sepse miqtë po luajnë ende. Fëmija mëson se ndalimi i lojës është gjithmonë zgjidhja e sigurt.', '- Të kontrollojnë një lojë online para se të luajnë.
- Të zgjedrin vetëm dhurata falas dhe të mos paguajnë para reale.
- Të ndajnë kohën e lojës dhe ta ndalin lojën kur kërkohet siguria.'),
  ('8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'en', 'How to play with my friend', '## Before you play
The child checks a few things before playing an online game. They check who made the game. They check how old you must be to play. They check whether there are many adverts. They check whether real money is needed. They check the game also with a trusted adult. If something does not look right, they do not play.

## What to pick and what does not happen
There are gifts in the game that look interesting. The child picks only the free gifts. They pick the gift that does not cost real money. They never buy anything with real money. Things that happen inside the game are not real. A coin in the game buys nothing in the real world. A virtual friend is not a real friend. The child knows that nobody inside the game can touch them.

## Game time and sharing time
Online games take the place of time with friends and of rest. The child plays one hour a day. The child plays only when the homework is done. The child stops the game before bedtime. When a friend calls for a game, the child says: not today. The child does not stop everything for one message.

## When the game stops for safety
Sometimes a game has to stop. A message asks for a gift with real money. Someone asks to leave the game and go somewhere else. The child closes the game and calls a parent or the teacher. They do not go on only because the friends are still playing. The child learns that stopping the game is always the safe choice.', '- To check an online game before playing it.
- To choose only free gifts and to never pay real money.
- To share the game time and to stop the game when safety needs it.'),
  ('8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'mk', 'Како да играм со пријателот', '## Пред да играш
Детето проверува неколку работи пред да игра онлајн игра. Тоа проверува кој ја направил играта. Тоа проверува на која возраст се игра. Тоа проверува дали има многу реклами. Тоа проверува дали се потребни вистински пари. Тоа ја проверува играта и со доверлив возрасен. Ако нешто не изгледа добро, тоа не игра.

## Што се избира и што не се случува
Во играта има подароци што изгледаат интересно. Детето избира само бесплатните подароци. Тоа го избира подарокот што не чини вистински пари. Тоа никогаш не купува ништо со вистински пари. Работите што се случуваат во играта не се вистински. Монетата во играта не купува ништо во реалниот свет. Виртуалниот пријател не е вистински пријател. Детето зна дека во играта никој не може да го допре.

## Време на играње и делење на времето
Онлајн игрите го заменуваат времето со пријателите и времето за одмор. Детето игра еден саат дневно. Детето игра само кога ги завршило задачите. Детето ја застанува играта пред спиењето. Кога пријателот го повикува на игра, детето вели: денес не можам. Детето не се застанува за една порака.

## Кога играта се запостува заради безбедност
Понекогаш играта мора да се запостави. Порака бара подарок со вистински пари. Некој бара да се излезе од играта и да се оди некаде друго. Детето ја затвора играта и го повикува родителот или наставникот. Тоа не продолжува само затоа што пријателите сè уште играат. Детето учи дека застанувањето на играта секогаш е безбедниот избор.', '- Да ја проверат онлајн играта пред да играат.
- Да избираат само бесплатни подароци и да не плаќаат вистински пари.
- Да го деле времето за играње и да ја запостат играта кога е потребна безбедност.')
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
  ('0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, '08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'scenario', 1, 10),
  ('b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, '08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'single', 2, 10),
  ('dd47bc31-29e9-5a92-be7e-e7d3b035d676'::uuid, '08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'true_false', 3, 10),
  ('c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, '08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'multi', 4, 10),
  ('06786f80-0d27-5f8c-ad60-855426c70665'::uuid, '08693816-be87-5e08-9d18-c4f71c8bdb9f'::uuid, 'single', 5, 10),
  ('2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, 'aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'scenario', 1, 10),
  ('a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, 'aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'single', 2, 10),
  ('08f3d2fa-402c-52fe-adf7-3ec42378c8ee'::uuid, 'aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'true_false', 3, 10),
  ('66310585-4bc7-5074-aacc-20486b641820'::uuid, 'aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'multi', 4, 10),
  ('f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, 'aea62a19-8f0d-5987-923b-48955e238cbc'::uuid, 'single', 5, 10),
  ('701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, '5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'scenario', 1, 10),
  ('d6f050d0-89b2-5575-a399-496eceb6a139'::uuid, '5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'single', 2, 10),
  ('10e6a4fd-85cf-5db1-bedd-6c919052ebc1'::uuid, '5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'true_false', 3, 10),
  ('600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, '5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'multi', 4, 10),
  ('310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, '5209f3e9-4915-5082-bbc9-671170662ecf'::uuid, 'single', 5, 10),
  ('1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, '3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'scenario', 1, 10),
  ('49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, '3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'single', 2, 10),
  ('c2bccbb2-52b2-5f12-ab46-b26fed760247'::uuid, '3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'true_false', 3, 10),
  ('52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, '3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'multi', 4, 10),
  ('803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, '3b409bd8-2c8e-5516-bf54-5aa120580f47'::uuid, 'single', 5, 10),
  ('bf605666-32dd-5256-a851-cc36ceab7549'::uuid, 'ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'scenario', 1, 10),
  ('35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, 'ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'single', 2, 10),
  ('023db3e5-7934-5f63-9225-a8aaa996758d'::uuid, 'ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'true_false', 3, 10),
  ('042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, 'ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'multi', 4, 10),
  ('90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, 'ecd5bf0a-5258-53a8-a90d-5732f7291699'::uuid, 'single', 5, 10),
  ('3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, '16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'scenario', 1, 10),
  ('998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, '16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'single', 2, 10),
  ('84bc0b7d-fc79-5f47-b2dc-b1fab7436dde'::uuid, '16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'true_false', 3, 10),
  ('5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, '16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'multi', 4, 10),
  ('515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, '16c3e27e-fa11-5c25-84d1-360ebf08c7d1'::uuid, 'single', 5, 10),
  ('86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, '3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'scenario', 1, 10),
  ('d264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, '3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'single', 2, 10),
  ('accea7a9-f2c0-52d8-bfc3-35fdbb2d4394'::uuid, '3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'true_false', 3, 10),
  ('d8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, '3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'multi', 4, 10),
  ('6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, '3e32ae8f-22fd-53af-8b05-f7e1eab3cd06'::uuid, 'single', 5, 10),
  ('e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, 'ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'scenario', 1, 10),
  ('d71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, 'ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'single', 2, 10),
  ('f1828c2f-5c85-59af-a43e-2a79d57bccc7'::uuid, 'ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'true_false', 3, 10),
  ('e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, 'ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'multi', 4, 10),
  ('ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, 'ca98778f-b845-5a0f-a899-b4eb34636697'::uuid, 'single', 5, 10),
  ('05657955-49d0-5ea6-a307-3c47e067f707'::uuid, '9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'scenario', 1, 10),
  ('df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, '9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'single', 2, 10),
  ('f7625ff6-8ce1-5cc8-b003-440eb6c2b0f1'::uuid, '9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'true_false', 3, 10),
  ('16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, '9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'multi', 4, 10),
  ('57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, '9d303a9e-2e62-5a20-98c1-d8880d9bc344'::uuid, 'single', 5, 10),
  ('2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, '60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'scenario', 1, 10),
  ('878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, '60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'single', 2, 10),
  ('5ccaf929-a88b-5dcf-ba2f-3e28b8555908'::uuid, '60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'true_false', 3, 10),
  ('08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, '60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'multi', 4, 10),
  ('f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, '60f8cdba-b1eb-5d29-a62c-b7f7dae4212a'::uuid, 'single', 5, 10),
  ('7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, '0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'scenario', 1, 10),
  ('644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, '0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'single', 2, 10),
  ('2bc129b4-5f86-5599-84d6-a6b669bdf460'::uuid, '0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'true_false', 3, 10),
  ('d192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, '0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'multi', 4, 10),
  ('c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, '0c39ab29-6bd6-533d-9aab-40fca01a0da3'::uuid, 'single', 5, 10),
  ('899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, '8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'scenario', 1, 10),
  ('5086623c-7096-5951-b08a-a885a22289be'::uuid, '8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'single', 2, 10),
  ('d233f74b-2bcb-564a-ba77-f77ba00aae8a'::uuid, '8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'true_false', 3, 10),
  ('0a45d7da-930e-5618-8000-defa34111d91'::uuid, '8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'multi', 4, 10),
  ('b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, '8f169de3-d0d5-568c-b834-fce2c27d58a1'::uuid, 'single', 5, 10)
) as v(id, lesson_id, type, sort_order, points)
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ quiz_question_translations
insert into public.quiz_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, 'sq', 'Fëmija 9 vjeç poston një foto të dhomës së tij. Në kënd të fotografisë shihet çanta e shkollës me emrin e shkollës. Çfarë duhet bërë?', 'Foto është postuar dhe fëmija e sheh vetë pas pak minutash. Mesazhi i thotë se postimi u nda me shumë njerëz.', 'Fshirja nga telefoni nuk e fshirë kudo tjetër. Ku gjendet: çfarë ndodh me një foto që ndahet.'),
  ('0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, 'en', 'The 9-year-old posts a photo of his room. In the corner of the photo you can see the school bag with the name of the school. What should be done?', 'The photo has been posted and the child sees it again after a few minutes. The message says the post was shared with many people.', 'Deleting on the phone does not delete it everywhere else. Find this: what happens to a shared photo.'),
  ('0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, 'mk', 'Детето на 9 години објавува фотографија од својата соба. Во аголот на фотографијата се гледа ученичката торба со името на училиштето. Што треба да се прави?', 'Фотографијата е објавена и детето ја гледа повторно по неколку минути. Пораката вели дека објавата била споделена со многу луѓе.', 'Избришувањето од телефонот не ја брише на друго место. Каде се наоѓа: делот за споделената фотографија.'),
  ('b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, 'sq', 'Kush mund të shohë një postim që është publik?', null, 'Postimi publik shihet nga kushdo. Ku gjendet: kush mund ta shohë.'),
  ('b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, 'en', 'Who can see a post that is public?', null, 'A public post is seen by anyone. Find this: who can see it.'),
  ('b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, 'mk', 'Кој може да ја види објавата што е јавна?', null, 'Јавната објава ја гледаат сите. Каде се наоѓа: делот кој може да ја види.'),
  ('dd47bc31-29e9-5a92-be7e-e7d3b035d676'::uuid, 'sq', 'Fshirja e një fotoje nga telefoni e bën të zhduar nga çdo vend tjetër.', null, 'Fotografia mbetet edhe te serveri dhe te përdoruesit e tjerë. Ku gjendet: çfarë ndodh me një foto që ndahet.'),
  ('dd47bc31-29e9-5a92-be7e-e7d3b035d676'::uuid, 'en', 'Deleting a photo from the phone makes it disappear from everywhere else.', null, 'The photo stays on the server and with other users. Find this: what happens to a shared photo.'),
  ('dd47bc31-29e9-5a92-be7e-e7d3b035d676'::uuid, 'mk', 'Избришувањето на фотографијата од телефонот ја прави да исчезне од секое друго место.', null, 'Фотографијата останува и на серверот и кај другите корисници. Каде се наоѓа: делот за споделената фотографија.'),
  ('c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, 'sq', 'Çfarë duhet të bëjë fëmija para se të postojë diçka online?', null, 'Mendo, kontrollo dhe pyes. Ku gjendet: çfarë ndodh me një foto që ndahet.'),
  ('c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, 'en', 'What should the child do before posting something online?', null, 'Think, check and ask. Find this: what happens to a shared photo.'),
  ('c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, 'mk', 'Што треба да прави детето пред да објави нешто онлајн?', null, 'Размисли, провери и прашај. Каде се наоѓа: делот за споделената фотографија.'),
  ('06786f80-0d27-5f8c-ad60-855426c70665'::uuid, 'sq', 'Pse të rriturit dhe prindërit duhet ta dinë çfarë ka parë fëmija online?', null, 'Kujdesi nuk është spiunim. Ku gjendet: pse rriturit duhet ta dinë.'),
  ('06786f80-0d27-5f8c-ad60-855426c70665'::uuid, 'en', 'Why do the grown-ups and parents need to know what the child has seen online?', null, 'Care is not spying. Find this: why the grown-ups need to know.'),
  ('06786f80-0d27-5f8c-ad60-855426c70665'::uuid, 'mk', 'Зошто возрасните и родителите треба да го знаат што гледало детето онлајн?', null, 'Грижата не е шпионирање. Каде се наоѓа: делот зошто возрасните треба да знаат.'),
  ('2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, 'sq', 'Në një lojë online, një përfolës i ri i thotë fëmijës: nëse më thua fjalëkalimin tënd, të jap 500 monedha. Çfarë duhet të bëjë fëmija?', 'Fëmija 9 vjeç po luan një lojë ku shkruhen mesazhe me përfolës të tjerë. Njëri prej tyre i kërkon fjalëkalimin e llogarisë.', 'Fjalëkalimi nuk i ndahet askujt. Ku gjendet: fjalëkalimi është çelësi yt.'),
  ('2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, 'en', 'In an online game, a new player tells the child: if you give me your password, I will give you 500 coins. What should the child do?', 'The 9-year-old plays a game where players write messages to each other. One of them asks for the account password.', 'The password is not shared with anyone. Find this: the password is your key.'),
  ('2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, 'mk', 'Во онлајн игра, нов играч му вели на детето: ако ми го кажеш твојата лозинка, ќе ти дадам 500 монети. Што треба да прави детето?', 'Детето на 9 години игра во игра каде играчите си пишуваат пораки. Еден од нив го бара лозинката на сметката.', 'Лозинката не се дели со никого. Каде се наоѓа: делот за лозинката како клуч.'),
  ('a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, 'sq', 'Cili është fjalëkalimi më i mirë për një fëmijë 9 vjeç?', null, 'I thjeshtë dhe i ruajtur. Ku gjendet: fjalëkalimi i thjeshtë fiton.'),
  ('a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, 'en', 'Which is the best password for a 9-year-old?', null, 'Simple and kept secret. Find this: the simple password wins.'),
  ('a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, 'mk', 'Која е најдобрата лозинка за дете на 9 години?', null, 'Едноставна и чувана. Каде се наоѓа: делот за едноставната лозинка.'),
  ('08f3d2fa-402c-52fe-adf7-3ec42378c8ee'::uuid, 'sq', 'Një fjalëkalim që fëmija e harron pas pak javësh nuk është i sigurt.', null, 'Sa më e çuditshme, aq më shpejt harrohet. Ku gjendet: fjalëkalimi i thjeshtë fiton.'),
  ('08f3d2fa-402c-52fe-adf7-3ec42378c8ee'::uuid, 'en', 'A password the child forgets after a few weeks is not safe.', null, 'The stranger it is, the faster it is forgotten. Find this: the simple password wins.'),
  ('08f3d2fa-402c-52fe-adf7-3ec42378c8ee'::uuid, 'mk', 'Лозинка што детето ја заборава по неколку недели не е безбедна.', null, 'Колку што е почудно, толку поскоро се заборава. Каде се наоѓа: делот за едноставната лозинка.'),
  ('66310585-4bc7-5074-aacc-20486b641820'::uuid, 'sq', 'Çfarë duhet të bëjë fëmija kur e harron fjalëkalimin?', null, 'Nuk është turp të kërkosh ndihmë. Ku gjendet: kur e harron fjalëkalimin.'),
  ('66310585-4bc7-5074-aacc-20486b641820'::uuid, 'en', 'What should the child do when the password is forgotten?', null, 'It is not a shame to ask for help. Find this: when you forget the password.'),
  ('66310585-4bc7-5074-aacc-20486b641820'::uuid, 'mk', 'Што треба да прави детето кога ја заборава лозинката?', null, 'Не е срам да побараш помош. Каде се наоѓа: делот кога се ја заборава лозинката.'),
  ('f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, 'sq', 'Pse fjalëkalimi i email-it është më i rëndësishëm se ai i lojës?', null, 'Email-i mban gjithçka reale. Ku gjendet: email-i dhe lojëra nuk janë njësoj.'),
  ('f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, 'en', 'Why is the email password more important than the game password?', null, 'The email holds everything real. Find this: email and game are not the same.'),
  ('f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, 'mk', 'Зошто лозинката на е-поштата е поважна од лозинката на играта?', null, 'Е-поштата го содржи сè вистинското. Каде се наоѓа: делот за е-поштата и играта.'),
  ('701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, 'sq', 'Në lojën online, një i rritur me emër të ri i dërgon mesazh fëmijës dhe thotë se është mësuesi i saj. Fëmija nuk e njeh. Çfarë duhet bërë?', 'Fëmija 9 vjeç ka marrë mesazh nga një përdorues që thotë se ka qenë në klasën e saj dhe se duhet takuar vetëm.', 'Çdo i rritur i panjohur është i panjohur. Ku gjendet: kur një i rritur bën kontakt.'),
  ('701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, 'en', 'In the online game, an adult with a new name sends the child a message and says he is her teacher. The child does not know him. What should be done?', 'The 9-year-old receives a message from a user who says he was in her class and that they should meet alone.', 'Every unknown adult is a stranger. Find this: when an adult makes contact.'),
  ('701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, 'mk', 'Во онлајн играта, возрасен со ново име му пишува на детето и вели дека е нејзиниот наставник. Детето не го зна. Што треба да се прави?', 'Детето на 9 години добива порака од корисник што вели дека бил во нејзиниот клас и дека треба да се сретнат сами.', 'Секој непознат возрасен е непознат. Каде се наоѓа: делот кога возрасен се вклучува.'),
  ('d6f050d0-89b2-5575-a399-496eceb6a139'::uuid, 'sq', 'Cili është ndryshimi kryesor midis një shoku në klasë dhe një emri në ekran?', null, 'Emri në ekran është vetëm tekst. Ku gjendet: shoku im i klasës dhe emri në ekran.'),
  ('d6f050d0-89b2-5575-a399-496eceb6a139'::uuid, 'en', 'What is the main difference between a classmate and a name on the screen?', null, 'The name on the screen is only text. Find this: my classmate and the name on the screen.'),
  ('d6f050d0-89b2-5575-a399-496eceb6a139'::uuid, 'mk', 'Која е главната разлика меѓу другар во класот и име на екранот?', null, 'Името на екранот е само текст. Каде се наоѓа: делот за другарот во класот и името на екранот.'),
  ('10e6a4fd-85cf-5db1-bedd-6c919052ebc1'::uuid, 'sq', 'Nëse ekziston një buton që ndryshon pronarin e llogarisë, atëherë kushdo mund ta marrë llogarinë.', null, 'Pronar i llogarisë është vetë fëmija. Ku gjendet: pronari i llogarisë është ti.'),
  ('10e6a4fd-85cf-5db1-bedd-6c919052ebc1'::uuid, 'en', 'If there is a button that changes the owner of the account, then anybody can take the account.', null, 'The owner of the account is the child herself. Find this: you own the account.'),
  ('10e6a4fd-85cf-5db1-bedd-6c919052ebc1'::uuid, 'mk', 'Ако постои копче што го менува сопственикот на сметката, тогаш секој може да ја земе сметката.', null, 'Сопственик на сметката е самото дете. Каде се наоѓа: делот дека ти си сопственик.'),
  ('600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, 'sq', 'Çfarë duhet të bëjë fëmija kur ndihesh pasigurt në internet?', null, 'Ndalohet, nuk jep informacion dhe kërkon ndihmë. Ku gjendet: kur je i sigurt dhe kur jo.'),
  ('600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, 'en', 'What should the child do when she feels unsafe online?', null, 'Stop, give no information and call for help. Find this: when you feel safe and when you do not.'),
  ('600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, 'mk', 'Што треба да прави детето кога се чувствува несигурно на интернет?', null, 'Застани, не давај информации и побарај помош. Каде се наоѓа: делот кога си сигурен и кога не си.'),
  ('310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, 'sq', 'Kush është pronari i llogarisë së lojës së fëmijës?', null, 'Vetë fëmija ose prindi i tij. Ku gjendet: pronari i llogarisë është ti.'),
  ('310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, 'en', 'Who is the owner of the child''s game account?', null, 'The child herself or her parent. Find this: you own the account.'),
  ('310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, 'mk', 'Кој е сопственикот на игровата сметка на детето?', null, 'Самото дете или неговиот родител. Каде се наоѓа: делот дека ти си сопственик.'),
  ('1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, 'sq', 'Fëmija 9 vjeç thotë se rregulli i orarit nuk i pëlqen dhe do ta ndryshojë vetë. Çfarë duhet bërë?', 'Tableti është në kuzhë. Fëmija mbyll lojën dhe thotë se nuk do të luajë më deri në fund të javës.', 'Rregulli zgjidhet bashkë me fëmijën dhe shkruhet përsëri. Ku gjendet: gjumi dhe rregullat e zgjedhura bashkë.'),
  ('1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, 'en', 'The 9-year-old says she does not like the schedule rule and wants to change it herself. What should be done?', 'The tablet is in the kitchen. The child closes the game and says she will not play until the end of the week.', 'The rule is chosen together with the child and written again. Find this: the sleep and rules chosen together part.'),
  ('1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, 'mk', 'Детето на 9 години вели дека не ја допаѓа правилото за распоредот и сака сама да го смени. Што треба да се прави?', 'Таблетот е во кујната. Детето ја затвора играта и вели дека нема да игра до крајот на неделата.', 'Правилото се избира заедно со детето и се запишува повторно. Каде се наоѓа: делот за сон и заедно избраните правила.'),
  ('49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, 'sq', 'Cila pyetje nuk është pjesë e rregullit të ekranit të fëmijës?', null, 'Tri pyetjet janë kur, sa gjatë dhe ku. Ku gjendet: kur, sa gjatë dhe ku.'),
  ('49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, 'en', 'Which question is not part of the child''s screen rule?', null, 'The three questions are when, how long and where. Find this: the when, how long and where part.'),
  ('49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, 'mk', 'Кој прашање не е дел од правилото за екранот на детето?', null, 'Три прашања се кога, колку долго и каде. Каде се наоѓа: делот за кога, колку долго и каде.'),
  ('c2bccbb2-52b2-5f12-ab46-b26fed760247'::uuid, 'sq', 'Pauzat pa ekran janë pjesë e rregullit të ekranit.', null, 'Pauzat janë pjesë e rregullit, jo ndërprerje e lojës. Ku gjendet: pauzat pa ekran.'),
  ('c2bccbb2-52b2-5f12-ab46-b26fed760247'::uuid, 'en', 'Breaks away from the screen are part of the screen rule.', null, 'Breaks are part of the rule, not a break in the game. Find this: the breaks away from the screen part.'),
  ('c2bccbb2-52b2-5f12-ab46-b26fed760247'::uuid, 'mk', 'Паузите надвор од екранот се дел од правилото за екранот.', null, 'Паузите се дел од правилото, а не прекинување на играта. Каде се наоѓа: делот за паузите надвор од екранот.'),
  ('52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, 'sq', 'Çfarë duhet të përfshijë rregulli i ekranit i shkruar në fletore?', null, 'Kur, sa gjatë dhe ku janë tri pjesët e rregullit. Ku gjendet: kur, sa gjatë dhe ku.'),
  ('52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, 'en', 'What should the screen rule written in the notebook include?', null, 'When, how long and where are the three parts of the rule. Find this: the when, how long and where part.'),
  ('52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, 'mk', 'Што треба да го содржи правилото за екранот запишано во тетраката?', null, 'Кога, колку долго и каде се трите делови на правилото. Каде се наоѓа: делот за кога, колку долго и каде.'),
  ('803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, 'sq', 'Çfarë duhet bërë me ekranin para gjumit sipas rregullit të leksionit?', null, 'Ekrani duhet të jetë larg para gjumit. Ku gjendet: gjumi dhe rregullat e zgjedhura bashkë.'),
  ('803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, 'en', 'What should be done with the screen before bedtime, according to the lesson rule?', null, 'The screen must be away before bedtime. Find this: the sleep and rules chosen together part.'),
  ('803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, 'mk', 'Што треба да се стори со екранот пред спиењето според правилото од урокот?', null, 'Екранот треба да биде подалеку пред спиењето. Каде се наоѓа: делот за сон и заедно избраните правила.'),
  ('bf605666-32dd-5256-a851-cc36ceab7549'::uuid, 'sq', 'Një i rritur i panjohur shkruan në një lojë online dhe fëmija 9 vjeç nuk e njeh. Çfarë duhet bërë?', 'Në një lojë online vjen një mesazh nga një përfolës me emër të rritur. Ai propozon të takohen jashtë lojës.', 'Pyet moshën, mos u tako vetëm, thuaj prindit. Ku gjendet: rregulli i moshës para takimit.'),
  ('bf605666-32dd-5256-a851-cc36ceab7549'::uuid, 'en', 'An unknown grown-up writes inside an online game and the 9-year-old does not know him. What should be done?', 'Inside an online game a message arrives from a player with an adult name. He proposes to meet outside the game.', 'Ask the age, do not meet alone, tell a parent. Find this: the age rule before meeting part.'),
  ('bf605666-32dd-5256-a851-cc36ceab7549'::uuid, 'mk', 'Непознат возрасен пишува во онлајн игра и детето на 9 години не го зна. Што треба да се прави?', 'Во една онлајн игра пристигнува порака од играч со возрасно име. Тој предлага да се сретне надвор од играта.', 'Прашај возраст, не се среќавај сама, кажи на родителот. Каде се наоѓа: делот за правилото за возраста пред средбата.'),
  ('35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, 'sq', 'Cili është rregulli më i thjeshtë para se të takohesh me dikë online?', null, 'Rregulli më i thjeshtë është pyetja e moshës. Ku gjendet: rregulli i moshës para takimit.'),
  ('35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, 'en', 'What is the simplest rule before you meet someone online?', null, 'The simplest rule is asking the age. Find this: the age rule before meeting part.'),
  ('35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, 'mk', 'Кој е наједноставниот правило пред да се сретнете со некој онлајн?', null, 'Наједноставното правило е прашањето за возраста. Каде се наоѓа: делот за правилото за возраста пред средбата.'),
  ('023db3e5-7934-5f63-9225-a8aaa996758d'::uuid, 'sq', 'Një i rritur me llogari në internet është automatikisht i sigurt.', null, 'Llogaria nuk e bën automatikisht të sigurt çdo person. Ku gjendet: llogari nuk do të thotë gjithmonë i sigurt.'),
  ('023db3e5-7934-5f63-9225-a8aaa996758d'::uuid, 'en', 'A grown-up with an account on the internet is automatically safe.', null, 'An account does not make every person safe. Find this: an account is not always safe part.'),
  ('023db3e5-7934-5f63-9225-a8aaa996758d'::uuid, 'mk', 'Возрасен со сметка на интернет е автоматски безбеден.', null, 'Сметката не го прави автоматски безбеден секој човек. Каде се наоѓа: делот за сметката не значи секогаш безбедност.'),
  ('042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, 'sq', 'Çfarë duhet të bëjë fëmija kur një ''miku'' i ri online propozon të takohen?', null, 'Mosha, takimi vetëm dhe i rrituri i besuar. Ku gjendet: ''miku'' virtual nuk është miku real.'),
  ('042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, 'en', 'What should the child do when a new online ''friend'' proposes to meet?', null, 'Age, no meeting alone and a trusted adult. Find this: a virtual friend is not a real friend part.'),
  ('042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, 'mk', 'Што треба да стори детето кога нов „пријател“ онлајн предлага да се сретне?', null, 'Возраста, без средба сами и доверлив возрасен. Каде се наоѓа: делот за виртуелниот пријател не е вистински пријател.'),
  ('90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, 'sq', 'Si duhet të trajtohen llogaritë private të prindërve në familje?', null, 'Llogaritë private mbeten private. Ku gjendet: prindërit kanë llogari private.'),
  ('90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, 'en', 'How should the parents'' private accounts be treated in the family?', null, 'Private accounts stay private. Find this: the parents have private accounts part.'),
  ('90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, 'mk', 'Како треба да се третираат приватните сметки на родителите во семејството?', null, 'Приватните сметки остануваат приватни. Каде се наоѓа: делот за родителите и нивните приватни сметки.'),
  ('3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, 'sq', 'Një përfolës i ri i kërkon fëmijës një foto në një lojë online. Çfarë duhet të bëjë fëmija?', 'Fëmija 9 vjeç është në një lojë online. Mesazhi i ri thotë: dërgo një foto, se të jemi më miq.', 'Jo, pa foto, dhe prindi menjëherë. Ku gjendet: kur dikush kërkon foto.'),
  ('3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, 'en', 'A new player asks the child for a photo inside an online game. What should the child do?', 'The 9-year-old is inside an online game. The new message says: send a photo, so we are better friends.', 'No, no photo, and a parent at once. Find this: when someone asks for a photo part.'),
  ('3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, 'mk', 'Нов играч го бара од детето фотографија во онлајн игра. Што треба да стори детето?', 'Детето на 9 години е во онлајн игра. Новата порака вели: испрати фотографија, за да бидеме подобри пријатели.', 'Не, без фотографија, и веднаш родителот. Каде се наоѓа: делот кога некој бара фотографија.'),
  ('998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, 'sq', 'Cila fjalë përdor fëmija për të thënë jo në mënyrë të vërtetë?', null, 'Fjalët e veta janë të vërteta. Ku gjendet: fjalët e tua.'),
  ('998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, 'en', 'Which words can the child use to say no honestly?', null, 'Her own words are true. Find this: your own words part.'),
  ('998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, 'mk', 'Кои зборови може да користи детето за да каже не искрено?', null, 'Нејзините сопствени зборови се вистински. Каде се наоѓа: делот за твоите зборови.'),
  ('84bc0b7d-fc79-5f47-b2dc-b1fab7436dde'::uuid, 'sq', 'Nëse një i rritur kërkon foto nga fëmija, fajin e ka fëmija.', null, 'Fajin e ka i rrituri, jo fëmija. Ku gjendet: çfarë nuk është faj i fëmijës.'),
  ('84bc0b7d-fc79-5f47-b2dc-b1fab7436dde'::uuid, 'en', 'If a grown-up asks the child for a photo, the fault is the child''s.', null, 'The fault is the grown-up''s, not the child''s. Find this: what is not the child''s fault part.'),
  ('84bc0b7d-fc79-5f47-b2dc-b1fab7436dde'::uuid, 'mk', 'Ако возрасен бара фотографија од детето, вината е на детето.', null, 'Вината е на возрасниот, а не на детето. Каде се наоѓа: делот за тоа што не е вина на детето.'),
  ('5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, 'sq', 'Çfarë duhet bërë fëmija kur diçka online nuk i pëlqen?', null, 'Fjalët e veta, mospranimi i kërkesës dhe i rrituri i besuar. Ku gjendet: si t''i thuash një të rrituri.'),
  ('5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, 'en', 'What should the child do when something online does not please her?', null, 'Her own words, not accepting the request and a trusted adult. Find this: how to tell a trusted adult part.'),
  ('5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, 'mk', 'Што треба да стори детето кога нешто онлајн не му се допаѓа?', null, 'Сопствени зборови, одбивање на барањето и доверлив возрасен. Каде се наоѓа: делот како да му кажеш на доверлив возрасен.'),
  ('515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, 'sq', 'Fëmija i thonë prindit se diçka ndodhi online dhe nuk i pëlqeu. Çfarë duhet bërë prindi?', null, 'Dëgjojmë, falënderojmë, ndihmojmë. Ku gjendet: si t''i thuash një të rrituri.'),
  ('515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, 'en', 'The child tells the parent that something happened online and she did not like it. What should the parent do?', null, 'We listen, we thank, we help. Find this: how to tell a trusted adult part.'),
  ('515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, 'mk', 'Детето му кажува на родителот дека нешто се случило онлајн и не му се допаднало. Што треба да прави родителот?', null, 'Слушаме, благодариме, помагаме. Каде се наоѓа: делот како да му кажеш на доверлив возрасен.'),
  ('86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, 'sq', 'Fëmija 9 vjeç merr mesazh nga një llogari me foto të huaj që thotë: pse nuk jemi shoqë? Mesazhi kërkon edhe emrin e plotë. Çfarë duhet bërë?', 'Në kutinë e mesazheve të lojës shkruan një llogari me foto të fëmijës që rrezon. Mesazhi thotë se edhe ata duan të jenë shokë me të.', 'Çdo llogari e panjohur mbetet e panjohur. Ku gjendet: një llogari me foto të huaj.'),
  ('86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, 'en', 'The 9-year-old receives a message from an account with a foreign photo that says: why are we not friends? The message also asks for her full name. What should be done?', 'In the game''s message box an account writes with a photo of a smiling child. The message says they want to be friends too.', 'Every unknown account stays unknown. Find this: the account with a foreign photo.'),
  ('86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, 'mk', 'Детето на 9 години добива порака од сметка со туѓа фотографија што вели: зошто не сме пријатели? Пораката го бара и целосното име. Што треба да се прави?', 'Во кутијата за пораки во играта пишува една сметка со фотографија на дете кое се смее. Пораката вели дека и тие сакаат да бидат пријатели.', 'Секоја непозната сметка останува непозната. Каде се наоѓа: сметката со туѓа фотографија.'),
  ('d264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, 'sq', 'Cila nga këto nuk bën fëmija me një person të panjohur?', null, 'Fëmija nuk jep emrin e plotë. Ku gjendet: çfarë nuk bën një fëmijë.'),
  ('d264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, 'en', 'Which of these does the child not do with a stranger?', null, 'The child does not give the full name. Find this: what a child does not do.'),
  ('d264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, 'mk', 'Кој од овае не го прави детето со непознат човек?', null, 'Детето не го дава целосното име. Каде се наоѓа: делот што не прави детето.'),
  ('accea7a9-f2c0-52d8-bfc3-35fdbb2d4394'::uuid, 'sq', 'Fëmija mund të takohet vetëm me një person që i ka dërguar një foto.', null, 'Fëmija nuk takohet vetëm me askënd. Ku gjendet: çfarë nuk bën një fëmijë.'),
  ('accea7a9-f2c0-52d8-bfc3-35fdbb2d4394'::uuid, 'en', 'The child may meet alone a person who has sent her a photo.', null, 'The child does not meet anyone alone. Find this: what a child does not do.'),
  ('accea7a9-f2c0-52d8-bfc3-35fdbb2d4394'::uuid, 'mk', 'Детето може да се сретне само со човек што му испратил фотографија.', null, 'Детето не се среќава сама со никого. Каде се наоѓа: делот што не прави детето.'),
  ('d8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, 'sq', 'Cilat nga këto nuk duhet t''i japë fëmija një personit të panjohur?', null, 'Tre nga katër nuk ndahen me të panjohurit. Ku gjendet: çfarë nuk bën një fëmijë.'),
  ('d8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, 'en', 'Which of these must the child not give to a stranger?', null, 'Three of the four are not shared with a stranger. Find this: what a child does not do.'),
  ('d8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, 'mk', 'Кои од овае не смее да му ги даде детето на непознат човек?', null, 'Три од четирите не се споделуваат со непознатиот. Каде се наоѓа: делот што не прави детето.'),
  ('6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, 'sq', 'Çfarë thotë një i rritur i besuar kur vjen një mesazh nga një llogari e panjohur?', null, 'I rrituri i besuar e bllokon llogarinë pa akuzë. Ku gjendet: çfarë thotë një i rritur i besuar.'),
  ('6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, 'en', 'What does a trusted adult say when a message arrives from an unknown account?', null, 'The trusted adult blocks the account without blame. Find this: what a trusted adult says.'),
  ('6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, 'mk', 'Што вели доверливиот возрасен кога пристига порака од непозната сметка?', null, 'Доверливиот возрасен ја блокира сметката без обвинување. Каде се наоѓа: делот што вели доверливиот возрасен.'),
  ('e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, 'sq', 'Fëmija 9 vjeç ka bërë një foto me miqtë. Në sfond duket tabela e autobusit me numrin e rrugës. Shoqja online i dërgon mesazh: sa më thuaj ku banon? Çfarë duhet bërë?', 'Fotografia është dërguar te një shoqe që fëmija e njeh vetëm nga interneti. Në sfond shfaqet numri i rrugës ku banon.', 'Një detaj i vogël tregon vendin. Ku gjendet: informacion që të bën të gjesh.'),
  ('e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, 'en', 'The 9-year-old has made a photo with friends. In the background there is a bus sign with the street number. A friend online sends a message: tell me where you live. What should be done?', 'The photo was sent to a friend the child only knows online. In the background the street number of her home is visible.', 'One small detail shows the place. Find this: the information that makes you findable.'),
  ('e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, 'mk', 'Детето на 9 години направило фотографија со пријателите. Во позадината се гледа знак на автобус со бројот на улицата. Пријателот онлајн испраќа порака: кажи ми каде живееш? Што треба да се прави?', 'Фотографијата е испратена на пријател кого детето го зна само онлајн. Во позадината се видлив бројот на улицата на која живее.', 'Еден мал детал го покажува местото. Каде се наоѓа: информациите што те прават лесно пронајлив.'),
  ('d71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, 'sq', 'Ku duhet të përdorë fëmija emrin e plotë?', null, 'Emri i plotë duhet vetëm aty ku kërkohet. Ku gjendet: ku duhet t''i përdorim emrin e plotë.'),
  ('d71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, 'en', 'Where should the child use her full name?', null, 'The full name is used only where it is asked for. Find this: where to use the full name.'),
  ('d71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, 'mk', 'Каде треба да го користи детето своето целосно име?', null, 'Целосното име се користи само таму каде што се бара. Каде се наоѓа: делот каде да го користиме целосното име.'),
  ('f1828c2f-5c85-59af-a43e-2a79d57bccc7'::uuid, 'sq', 'Detajet si logoja e shkollës ose zëri i autobusit janë të padëmshme dhe nuk tregojnë asgjë.', null, 'Disa gjëra duken të padëmshme, por janë shenjë. Ku gjendet: informacion që të bën të gjesh.'),
  ('f1828c2f-5c85-59af-a43e-2a79d57bccc7'::uuid, 'en', 'Details like the school logo or the sound of a bus are harmless and show nothing.', null, 'Some things look harmless, but they are signs. Find this: the information that makes you findable.'),
  ('f1828c2f-5c85-59af-a43e-2a79d57bccc7'::uuid, 'mk', 'Детали како ознаката на училиштето или звукот на автобусот се безобидни и не покажуваат ништо.', null, 'Некои работи изгледаат безобидни, но се знаци. Каде се наоѓа: информациите што те прават лесно пронајлив.'),
  ('e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, 'sq', 'Cilat nga këto janë pjesë e informacionit personal?', null, 'Informacioni personal tregon kush është fëmija. Ku gjendet: informacioni personal.'),
  ('e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, 'en', 'Which of these are part of personal information?', null, 'Personal information says who the child is. Find this: the personal information part.'),
  ('e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, 'mk', 'Кои од овае се дел од личните информации?', null, 'Личните информации покажуваат кој е детето. Каде се наоѓа: делот за лични информации.'),
  ('ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, 'sq', 'Çfarë duhet bërë me një faqe që kërkon emrin e plotë, por nuk i duhet?', null, 'Fëmija e lë bosh. Ku gjendet: ku duhet t''i përdorim emrin e plotë.'),
  ('ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, 'en', 'What should be done with a page that asks for the full name but does not need it?', null, 'The child leaves it empty. Find this: where to use the full name.'),
  ('ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, 'mk', 'Што треба да се прави со страница што го бара целосното име, но не му е потребно?', null, 'Детето го оставува празно. Каде се наоѓа: делот каде да го користиме целосното име.'),
  ('05657955-49d0-5ea6-a307-3c47e067f707'::uuid, 'sq', 'Fëmija 9 vjeç ka hyrë në një faqe që i kërkonte emrin e llogarisë dhe fjalëkalimin. Faqja ka gabime në shkronja dhe adresë që fëmija nuk e njeh. Fëmija ka shkruar fjalëkalimin. Çfarë duhet bërë?', 'Faqja duket si faqja e zakonshme e lojës, por fjalët janë të gabuara dhe adresa nuk është ajo e vërtetë. Fëmija ka plotësuar fjalëkalimin para se të ndjejë diçka.', 'Fjalëkalimi ndryshohet me ndihmën e të rriturit. Ku gjendet: nëse fjalëkalimi del.'),
  ('05657955-49d0-5ea6-a307-3c47e067f707'::uuid, 'en', 'The 9-year-old entered a page that asked for her account name and password. The page has spelling mistakes and an address she does not know. She has typed the password. What should be done?', 'The page looks like the usual game page, but the words are wrong and the address is not the real one. The child has typed the password before she notices anything.', 'The password is changed with the help of the adult. Find this: the part about a leaked password.'),
  ('05657955-49d0-5ea6-a307-3c47e067f707'::uuid, 'mk', 'Детето на 9 години влезе во страница што го барала корисничкото име и лозинката. Страницата има грешки во буквите и адреса што детето не ја зна. Тоа ја внесе лозинката. Што треба да се прави?', 'Страницата изгледа како обичната страница на играта, но зборовите се погрешни и адресата не е вистинската. Детето ја внесе лозинката пред да забележи нешто.', 'Лозинката се менува со помошта на возрасниот. Каде се наоѓа: делот кога лозинката излезе.'),
  ('df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, 'sq', 'Pse fëmija duhet të ketë fjalëkalim të ndryshëm për çdo llogari?', null, 'Një fjalëkalim i vetëm hap një llogari. Ku gjendet: një fjalëkalim për çdo llogari.'),
  ('df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, 'en', 'Why should the child have a different password for every account?', null, 'One password opens one account. Find this: one password for every account.'),
  ('df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, 'mk', 'Зошто детето треба да има различна лозинка за секоја сметка?', null, 'Една лозинка отвора една сметка. Каде се наоѓа: делот за една лозинка за секоја сметка.'),
  ('f7625ff6-8ce1-5cc8-b003-440eb6c2b0f1'::uuid, 'sq', 'Nëse një faqe thërret hyr, fëmija duhet të shkruajë fjalëkalimin aty.', null, 'Fjalëkalimi shkruhet vetëm aty ku kërkohet. Ku gjendet: kur dhe ku shkruhet fjalëkalimi.'),
  ('f7625ff6-8ce1-5cc8-b003-440eb6c2b0f1'::uuid, 'en', 'If a page calls for log in, the child should type the password there.', null, 'The password is typed only where it is asked for. Find this: when and where the password is typed.'),
  ('f7625ff6-8ce1-5cc8-b003-440eb6c2b0f1'::uuid, 'mk', 'Ако една страница вели најави, детето треба да ја внесе лозинката таму.', null, 'Лозинката се внесува само таму каде се бара. Каде се наоѓа: делот кога и каде се внесува лозинката.'),
  ('16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, 'sq', 'Cilat janë shenja të një faqeje të rreme?', null, 'Shenjat e faqes së rreme janë të qarta. Ku gjendet: kur dhe ku shkruhet fjalëkalimi.'),
  ('16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, 'en', 'Which of these are signs of a fake page?', null, 'The signs of a fake page are clear. Find this: when and where the password is typed.'),
  ('16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, 'mk', 'Кои од овае се знаци на лажна страница?', null, 'Знаците на лажната страница се јасни. Каде се наоѓа: делот кога и каде се внесува лозинката.'),
  ('57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, 'sq', 'Si duhet të jetë fjalëkalimi që të jetë i sigurt dhe i mbajtur mend?', null, 'Katër fjalë të pashkakushme janë më të sigurta se një fjalë e vetme. Ku gjendet: si duhet të jetë fjalëkalimi.'),
  ('57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, 'en', 'How should the password be to be safe and easy to remember?', null, 'Four random words are safer than one word. Find this: how a password should be.'),
  ('57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, 'mk', 'Како треба да биде лозинката за да биде безбедна и лесна за запаметување?', null, 'Четири случајни зборови се посигурни од еден збор. Каде се наоѓа: делот како треба да изгледа лозинката.'),
  ('2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, 'sq', 'Fëmija 8 vjeç nuk i thotë prindit se çfarë bën në internet sepse mendon se prindi do t''i marrë telefonin. Fëmija nuk ka bërë asgjë të keqe, ai thjesht luaj me shokë. Çfarë duhet bërë?', 'Fëmija e fshehu telefonin nën një jastëk. Prindi e gjen dhe pyet pse. Fëmija mendon se prindi do t''i marrë telefonin për gjithmonë.', 'Prindi nuk spiunon, ai dëgjon dhe kujton. Ku gjendet: t''i tregosh prindit çfarë bën.'),
  ('2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, 'en', 'The 8-year-old does not tell the parent what he does online because he thinks the parent will take the phone. He has done nothing wrong, he only plays with friends. What should be done?', 'The child hid the phone under a pillow. The parent finds it and asks why. The child thinks the parent will take the phone forever.', 'The parent does not spy, he listens and remembers. Find this: showing your parent what you do.'),
  ('2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, 'mk', 'Детето на 8 години не му кажува на родителот што прави онлајн затоа што мисли дека родителот ќе го земе телефонот. Тоа не направил ништо лошо, само игра со пријателите. Што треба да се прави?', 'Детето го скрило телефонот под големина јастук. Родителот го нашол и прашува зошто. Детето мисли дека родителот ќе го земе телефонот засекогаш.', 'Родителот не шпионира, тој слуша и запаметува. Каде се наоѓа: му покажуваш на родителот што правиш.'),
  ('878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, 'sq', 'Çfarë thotë fëmija kur diçka nuk i pëlqen dhe nuk dëshiron ta bëjë?', null, 'Fjalët e thjeshta janë mjaftueshme. Ku gjendet: si t''i thuash jo ose mërzitë.'),
  ('878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, 'en', 'What does the child say when something he does not like should not be done?', null, 'Simple words are enough. Find this: how to say no or I do not like it.'),
  ('878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, 'mk', 'Што вели детето кога нешто што не му се допаѓа не треба да се прави?', null, 'Едноставни зборови се доволни. Каде се наоѓа: како да кажеш не или не ми се допаѓа.'),
  ('5ccaf929-a88b-5dcf-ba2f-3e28b8555908'::uuid, 'sq', 'Prindi duhet të kontrollojë çdo mesazh të fëmijës për ta mbajtur të sigurt.', null, 'Prindi nuk spiunon dhe nuk kontrollon çdo mesazh. Ku gjendet: t''i tregosh prindit çfarë bën.'),
  ('5ccaf929-a88b-5dcf-ba2f-3e28b8555908'::uuid, 'en', 'The parent must check every message of the child to keep him safe.', null, 'The parent does not spy and does not check every message. Find this: showing your parent what you do.'),
  ('5ccaf929-a88b-5dcf-ba2f-3e28b8555908'::uuid, 'mk', 'Родителот мора да ја провери секоја порака на детето за да го чува безбеден.', null, 'Родителот не шпионира и не проверува секоја порака. Каде се наоѓа: му покажуваш на родителот што правиш.'),
  ('08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, 'sq', 'Cilat nga këto fjalë mund t''i thotë fëmija prindit pa u thyer?', null, 'Tre fjalë të thjeshta mjaftojnë për të thënë jo. Ku gjendet: si t''i thuash jo ose mërzitë.'),
  ('08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, 'en', 'Which of these words can the child say to the parent without breaking down?', null, 'Three simple words are enough to say no. Find this: how to say no or I do not like it.'),
  ('08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, 'mk', 'Кои од овие зборови може да ги каже детето на родителот без да се расплаче?', null, 'Три едноставни збора се доволни за да се каже не. Каде се наоѓа: како да кажеш не или не ми се допаѓа.'),
  ('f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, 'sq', 'Kur një rregull i ri duhet ndryshuar, si bëhet kjo?', null, 'Ndryshimi bëhet së bashku, me fjalë të qarta. Ku gjendet: kur rregulli duhet ndryshuar.'),
  ('f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, 'en', 'When a rule has to change, how is that done?', null, 'The change is made together, with clear words. Find this: when a rule has to change.'),
  ('f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, 'mk', 'Кога едно правило треба да се промени, како се тоа прави?', null, 'Промената се прави заедно, со јасни зборови. Каде се наоѓа: кога треба да се промени правилото.'),
  ('7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, 'sq', 'Tableti i shkollës tregon një mesazh: ke një dhuratë falas, hap këtë lidhje. Nxënësi nuk e hap lidhjen dhe thërret mësuesin. Çfarë duhet bërë tjetër?', 'Mesazhi vjen në mëngjes, kur klasa ka filluar. Nxënësi nuk e hap lidhjen dhe e thotë mësuesit. Mësuesi e sheh mesazhin në tablet.', 'Mesazhi i panëprishur mbetet mesazh i panëprishur. Ku gjendet: mesazhi që vjen në shkollë.'),
  ('7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, 'en', 'The school tablet shows a message: you have a free gift, open this link. The student does not open the link and calls the teacher. What should be done next?', 'The message arrives in the morning, when the class has started. The student does not open the link and tells the teacher. The teacher sees the message on the tablet.', 'The unopened message stays unopened. Find this: the message that arrives at school.'),
  ('7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, 'mk', 'Таблетот во училиштето покажува порака: имаш бесплатен подарок, отвори го овој линк. Ученикот не го отвора линкот и го повикува наставникот. Што треба да се прави понатаму?', 'Пораката пристигнува наутро, кога одделението веќе почнало. Ученикот не го отвора линкот и му кажува на наставникот. Наставникот го гледа пораката на таблетот.', 'Неотворената порака останува неотворена. Каде се наоѓа: пораката што пристигнува во училиште.'),
  ('644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, 'sq', 'Kush e di fjalëkalimin e llogarisë së shkollës?', null, 'Llogaria e shkollës ka fjalëkalim që e dinë mësuesi. Ku gjendet: pajisjet dhe llogaritë e shkollës.'),
  ('644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, 'en', 'Who knows the password of the school account?', null, 'The school account has a password that the teacher knows. Find this: school devices and school accounts.'),
  ('644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, 'mk', 'Кој ја зна лозинката на сметката на училиштето?', null, 'Сметката на училиштето има лозинка што ја зна наставникот. Каде се наоѓа: уреди и сметки на училиштето.'),
  ('2bc129b4-5f86-5599-84d6-a6b669bdf460'::uuid, 'sq', 'Nxënësi duhet të provojë vetë të zgjedhë një fjalëkalim të ri kur e harron atë të shkollës.', null, 'Nxënësi thërret mësuesin dhe merr ndihmë. Ku gjendet: pajisjet dhe llogaritë e shkollës.'),
  ('2bc129b4-5f86-5599-84d6-a6b669bdf460'::uuid, 'en', 'The student must try alone to choose a new password when she forgets the school one.', null, 'The student calls the teacher and gets help. Find this: school devices and school accounts.'),
  ('2bc129b4-5f86-5599-84d6-a6b669bdf460'::uuid, 'mk', 'Ученикот мора сама да се обиде да избере нова лозинка кога ја заборава училишната.', null, 'Ученикот го повикува наставникот и добива помош. Каде се наоѓа: уреди и сметки на училиштето.'),
  ('d192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, 'sq', 'Cilat nga këto duhet t''i bëjë nxënësi kur vjen një mesazh i çuditshëm në shkollë?', null, 'Mesazhi nuk hapet, nuk përgjigjet dhe tregohet mësuesit. Ku gjendet: mesazhi që vjen në shkollë.'),
  ('d192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, 'en', 'Which of these must the student do when a strange message arrives at school?', null, 'The message is not opened, not answered and is shown to the teacher. Find this: the message that arrives at school.'),
  ('d192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, 'mk', 'Кои од овае мора да ги прави ученикот кога ќе дојде чудна порака во училиште?', null, 'Пораката не се отвора, не се одговара и се покажува на наставникот. Каде се наоѓа: пораката што пристигнува во училиште.'),
  ('c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, 'sq', 'Kujt i thotë mësuesi kur ka problem me një nxënës në internet?', null, 'Mësuesi i thotë prindit të nxënësit. Ku gjendet: kujt i thotë mësuesi.'),
  ('c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, 'en', 'Who does the teacher tell when there is a problem with a student online?', null, 'The teacher tells the parent of the student. Find this: who the teacher tells.'),
  ('c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, 'mk', 'На кого му кажува наставникот кога има проблем со ученик онлајн?', null, 'Наставникот му кажува на родителот на ученикот. Каде се наоѓа: на кого му кажува наставникот.'),
  ('899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, 'sq', 'Në një lojë online vjen një mesazh: dhuro 5 euro dhe fito një llojë të veçantë. Fëmija e di se prindi i ka thënë të mos paguajë para reale. Çfarë duhet bërë?', 'Mesazhi shkruhet nga një llogari që fëmija e njeh vetëm nga lojë. Fëmija ka dhjetë euro në kuti, por prindi i ka thënë të mos paguajë.', 'Fëmija zgjedh vetëm dhuratat falas dhe nuk blen asgjë me para të vërteta. Ku gjendet: çfarë zgjedh dhe çfarë nuk ndodh.'),
  ('899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, 'en', 'In an online game a message arrives: give 5 euros and win a special item. The child knows the parent told her not to pay real money. What should be done?', 'The message comes from an account the child only knows from the game. She has ten euros in a box, but the parent told her not to pay.', 'The child picks only the free gifts and never buys anything with real money. Find this: what to pick and what does not happen.'),
  ('899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, 'mk', 'Во една онлајн игра пристигнува порака: дај 5 евра и освои специјална награда. Детето зна дека родителот му рекол да не плаќа вистински пари. Што треба да се прави?', 'Пораката е од сметка што детето го зна само од играта. Тоа има десет евра во кутија, но родителот му рекол да не плаќа.', 'Детето избира само бесплатните подароци и никогаш не купува со вистински пари. Каде се наоѓа: што се избира и што не се случува.'),
  ('5086623c-7096-5951-b08a-a885a22289be'::uuid, 'sq', 'Çfarë bën një monedhë brenda një loje online?', null, 'Një monedhë në lojë nuk blen gjë në botën reale. Ku gjendet: çfarë zgjedh dhe çfarë nuk ndodh.'),
  ('5086623c-7096-5951-b08a-a885a22289be'::uuid, 'en', 'What does a coin do inside an online game?', null, 'A coin in the game buys nothing in the real world. Find this: what to pick and what does not happen.'),
  ('5086623c-7096-5951-b08a-a885a22289be'::uuid, 'mk', 'Што прави една монета во една онлајн игра?', null, 'Монетата во играта не купува ништо во реалниот свет. Каде се наоѓа: што се избира и што не се случува.'),
  ('d233f74b-2bcb-564a-ba77-f77ba00aae8a'::uuid, 'sq', 'Fëmija duhet ta ndërpresë lojën njëherë kur i kërkohet dhuratë me para reale.', null, 'Fëmija mbyll lojën dhe thërret prindin ose mësuesin. Ku gjendet: kur lojë ndalohet për siguri.'),
  ('d233f74b-2bcb-564a-ba77-f77ba00aae8a'::uuid, 'en', 'The child must stop the game once when she is asked for a gift with real money.', null, 'The child closes the game and calls a parent or the teacher. Find this: when the game stops for safety.'),
  ('d233f74b-2bcb-564a-ba77-f77ba00aae8a'::uuid, 'mk', 'Детето мора да ја запостави играта кога ќе му побараат подарок со вистински пари.', null, 'Детето ја затвора играта и го повикува родителот или наставникот. Каде се наоѓа: кога играта се запостува заради безбедност.'),
  ('0a45d7da-930e-5618-8000-defa34111d91'::uuid, 'sq', 'Çfarë kontrollon fëmija para se të luaj një lojë online?', null, 'Fëmija kontrollon kush e ka bërë lojën, moshën dhe paratë. Ku gjendet: para se të luash.'),
  ('0a45d7da-930e-5618-8000-defa34111d91'::uuid, 'en', 'What does the child check before playing an online game?', null, 'The child checks who made the game, the age and the money. Find this: before you play.'),
  ('0a45d7da-930e-5618-8000-defa34111d91'::uuid, 'mk', 'Што проверува детето пред да игра онлајн игра?', null, 'Детето проверува кој ја направил играта, возраста и парите. Каде се наоѓа: пред да играш.'),
  ('b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, 'sq', 'Kur shoku e thërret në lojë dhe fëmija ka detyrë, çfarë thotë?', null, 'Fëmija thotë: sot nuk mundem dhe nuk e ndërpret gjithçka për një mesazh. Ku gjendet: koha e luajës dhe ndarja e kohës.'),
  ('b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, 'en', 'When the friend calls for a game and the child has homework, what does she say?', null, 'The child says: not today and does not stop everything for one message. Find this: game time and sharing time.'),
  ('b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, 'mk', 'Кога пријателот го повикува на игра, а детето има задачи, што вели?', null, 'Детето вели: денес не можам и не се застанува за една порака. Каде се наоѓа: времето на играње и делење на времето.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- --------------------------------------------------------------- quiz_options
insert into public.quiz_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('6c3c2276-f404-5aa4-b207-4046b96e120e'::uuid, '0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, false, 1),
  ('d949d1ba-44d6-5baa-8b7f-4c8d433663ef'::uuid, '0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, true, 2),
  ('d060eb22-e685-5513-b930-ff0c418a9c90'::uuid, '0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, false, 3),
  ('527e5b2d-d650-5dbb-a86c-8a5e00dc1d47'::uuid, '0c3d8454-7e72-59f7-b906-f51eed896b04'::uuid, false, 4),
  ('21443f4c-909f-5d0f-a78f-e832e65c0bcd'::uuid, 'b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, false, 1),
  ('0436ab13-2ddd-544e-ac56-c26c2bc745a0'::uuid, 'b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, true, 2),
  ('a320e354-11cc-5e48-9054-520074bdeecd'::uuid, 'b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, false, 3),
  ('178756af-aca7-5181-8feb-310b7df8b449'::uuid, 'b27865c9-2b82-5534-9542-7a8b8776313f'::uuid, false, 4),
  ('4826eee0-9828-5c3c-9ff5-1722c8248b29'::uuid, 'dd47bc31-29e9-5a92-be7e-e7d3b035d676'::uuid, false, 1),
  ('b8835e69-1f8e-5461-8343-5fa20dd70cb0'::uuid, 'dd47bc31-29e9-5a92-be7e-e7d3b035d676'::uuid, true, 2),
  ('d8a0ca1f-4df8-54af-a8f9-2a9414b2392f'::uuid, 'c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, true, 1),
  ('6e404ec1-13eb-5c65-b18e-8e0d7148a175'::uuid, 'c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, true, 2),
  ('e6de0317-f822-5368-b824-131206cf18d5'::uuid, 'c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, true, 3),
  ('471167b9-867a-5e3b-b2f3-28ee41e9b7af'::uuid, 'c11b977e-675c-5a9c-b130-d9be8bd0f5be'::uuid, false, 4),
  ('c5c646ed-196a-5f06-a7fc-a3ef75b08c2b'::uuid, '06786f80-0d27-5f8c-ad60-855426c70665'::uuid, false, 1),
  ('27be6980-3dcb-5cbb-a8c7-3b1f8eab487a'::uuid, '06786f80-0d27-5f8c-ad60-855426c70665'::uuid, true, 2),
  ('6ffcc0bd-61ea-560c-9cb2-225b42ccf9a2'::uuid, '06786f80-0d27-5f8c-ad60-855426c70665'::uuid, false, 3),
  ('a8aafae3-7d4a-54d0-93ed-eca2309c6ecf'::uuid, '06786f80-0d27-5f8c-ad60-855426c70665'::uuid, false, 4),
  ('f1511acd-8c83-5181-abdf-d6ffeee0f9cc'::uuid, '2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, false, 1),
  ('cacbef0c-7ee3-5091-90b7-adea8ec32fb4'::uuid, '2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, true, 2),
  ('f0693498-b3a0-5fa2-8891-b788976a03a8'::uuid, '2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, false, 3),
  ('533e767b-0fae-55cf-af06-d86c3d2b4448'::uuid, '2f6aa119-f2c1-55d0-b52b-0c59a3799831'::uuid, false, 4),
  ('db6ee075-807e-5858-8aae-ad3c643b9f16'::uuid, 'a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, false, 1),
  ('3939fcb4-3ad9-56d9-8351-8b29d477fafb'::uuid, 'a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, true, 2),
  ('614f565b-5a99-5fc6-95b4-a1cc34f7d7dd'::uuid, 'a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, false, 3),
  ('b1239011-7a70-5112-912e-6daf83ff736a'::uuid, 'a1156b15-6a3f-5f5e-8172-23076af125b5'::uuid, false, 4),
  ('3b57f7d4-1082-5bfe-8317-bca14925f0a9'::uuid, '08f3d2fa-402c-52fe-adf7-3ec42378c8ee'::uuid, true, 1),
  ('fc7be2a3-0607-5c12-8549-f5f858c8373c'::uuid, '08f3d2fa-402c-52fe-adf7-3ec42378c8ee'::uuid, false, 2),
  ('cf013069-81fa-5684-8402-91b1667b9544'::uuid, '66310585-4bc7-5074-aacc-20486b641820'::uuid, true, 1),
  ('471b33af-5392-5153-8708-08ac6cc7a66c'::uuid, '66310585-4bc7-5074-aacc-20486b641820'::uuid, true, 2),
  ('9d1256d7-d771-5b0a-aee3-a420b368d53f'::uuid, '66310585-4bc7-5074-aacc-20486b641820'::uuid, true, 3),
  ('827b1097-2cbe-57b0-9a50-88c4356725c7'::uuid, '66310585-4bc7-5074-aacc-20486b641820'::uuid, false, 4),
  ('52bf7f97-276e-5719-a345-32b5e5e4db4e'::uuid, 'f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, false, 1),
  ('41e44674-4988-57f9-8455-25e6c43c9db0'::uuid, 'f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, true, 2),
  ('4ea23583-40f3-5ef1-8b36-0ab3a9cb891f'::uuid, 'f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, false, 3),
  ('6fc69f82-7b82-5635-a1d2-d06113870c27'::uuid, 'f87e8088-468e-5037-8d5c-c7e741dec65d'::uuid, false, 4),
  ('d33165ed-936d-5a65-947c-7eb3c149d1fd'::uuid, '701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, false, 1),
  ('b9f8e750-f70d-5571-805c-1d7d41367fd2'::uuid, '701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, true, 2),
  ('92e9fc62-46df-5292-b1ff-fc7eb0bbc6dd'::uuid, '701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, false, 3),
  ('d7a09391-f225-5a4f-ad08-b70a6125208e'::uuid, '701c3b74-3c6c-582c-828c-ffbc79fd9c70'::uuid, false, 4),
  ('28361e99-dde6-5684-8cbf-4eb4d118e763'::uuid, 'd6f050d0-89b2-5575-a399-496eceb6a139'::uuid, false, 1),
  ('7b838f43-4e03-5a3f-83c7-8d59e94225ae'::uuid, 'd6f050d0-89b2-5575-a399-496eceb6a139'::uuid, true, 2),
  ('820ab0e3-e742-53bf-92e1-e90f0a3ce018'::uuid, 'd6f050d0-89b2-5575-a399-496eceb6a139'::uuid, false, 3),
  ('872199e6-faff-5be5-9e46-8faba641d265'::uuid, 'd6f050d0-89b2-5575-a399-496eceb6a139'::uuid, false, 4),
  ('48438c85-376a-5b16-8f75-06bb033dd577'::uuid, '10e6a4fd-85cf-5db1-bedd-6c919052ebc1'::uuid, false, 1),
  ('0ae96f17-0f94-5fe6-9380-501a0a2ad8c1'::uuid, '10e6a4fd-85cf-5db1-bedd-6c919052ebc1'::uuid, true, 2),
  ('b8f466d6-a6f0-50f7-ab14-007b55ae6931'::uuid, '600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, true, 1),
  ('11f941ab-57af-5051-9484-2e1cf35d0e0e'::uuid, '600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, true, 2),
  ('d41e4ba3-13be-5e3c-ba8f-b83607d98170'::uuid, '600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, true, 3),
  ('1a28fadd-9d43-53bb-9cd5-5c9654d802b3'::uuid, '600b7ea5-f56c-5bff-9cd3-6e2f4a16a571'::uuid, false, 4),
  ('8809422d-4287-52ec-95b0-d0153daff066'::uuid, '310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, false, 1),
  ('44874429-0fe3-5582-96a6-4fd8ebf3d88a'::uuid, '310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, true, 2),
  ('30d255f0-ac0a-5be5-82f6-12fe61901b50'::uuid, '310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, false, 3),
  ('3de35176-cec8-5fde-97a5-b38436ef900e'::uuid, '310810e8-ed9e-5c89-813e-6240b891c16f'::uuid, false, 4),
  ('e168e0c3-9071-5d86-80de-53b217215312'::uuid, '1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, false, 1),
  ('57b62708-b473-5805-8ee1-0a2977ce6231'::uuid, '1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, true, 2),
  ('6c837895-2d3a-55aa-b766-edf5e9c60f97'::uuid, '1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, false, 3),
  ('8b446758-8d35-5832-a9cb-850dfa8ce4c9'::uuid, '1ffed2da-3673-52c9-9c2d-41618dacf220'::uuid, false, 4),
  ('1cfeb28b-695a-512a-ad3a-c316659ec897'::uuid, '49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, false, 1),
  ('148c7068-422f-59f1-aeec-0995b7a4b76a'::uuid, '49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, true, 2),
  ('26cb9be2-0c47-5c60-82c7-05339e499f4c'::uuid, '49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, false, 3),
  ('1397e641-7e50-5902-add7-d0c4678abb3c'::uuid, '49e98dfb-76b4-5dc5-9533-8d8a43343a74'::uuid, false, 4),
  ('32736505-4cfc-5fc8-8f86-200c389a1f05'::uuid, 'c2bccbb2-52b2-5f12-ab46-b26fed760247'::uuid, true, 1),
  ('421e54b6-ddc9-52bc-b246-d3dfbead3565'::uuid, 'c2bccbb2-52b2-5f12-ab46-b26fed760247'::uuid, false, 2),
  ('76cabfd2-74bd-5421-af7f-45041ebae017'::uuid, '52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, true, 1),
  ('8dca4bdd-595a-5435-ad8f-c19d4301fd8f'::uuid, '52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, true, 2),
  ('e193f0b2-a34b-54f7-a68a-5f8dacd5e98c'::uuid, '52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, true, 3),
  ('eb6a0a5c-fd01-54d5-9624-1c0c5471e232'::uuid, '52836a63-6daf-58e1-ae33-672ae11f2a28'::uuid, false, 4),
  ('23b829aa-e6a8-5405-b9ac-09a2822f068d'::uuid, '803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, false, 1),
  ('e55bc0da-8409-517a-90f3-6f09754b5164'::uuid, '803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, false, 2),
  ('7b9f670c-d64a-5141-bf90-cd09484b201c'::uuid, '803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, true, 3),
  ('fcfc9f89-51e2-5053-aa4a-74fedd56e7f7'::uuid, '803a41de-3df1-5cb1-9f58-7062c0df5e2d'::uuid, false, 4),
  ('b154b87f-82ac-5fb5-80f4-ff16d11beac8'::uuid, 'bf605666-32dd-5256-a851-cc36ceab7549'::uuid, false, 1),
  ('ed6ecdba-b1f0-5c59-86da-01276eabc665'::uuid, 'bf605666-32dd-5256-a851-cc36ceab7549'::uuid, true, 2),
  ('4ae522ee-8025-5f98-af2d-d5b23c9ab5e2'::uuid, 'bf605666-32dd-5256-a851-cc36ceab7549'::uuid, false, 3),
  ('8398c802-8afe-5dc2-afc0-1f6126e4d392'::uuid, 'bf605666-32dd-5256-a851-cc36ceab7549'::uuid, false, 4),
  ('530dde4b-0f69-57d7-af83-ab5be074e219'::uuid, '35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, true, 1),
  ('81a01edb-2a0f-5f4e-a6b2-1127a2d94956'::uuid, '35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, false, 2),
  ('978f3715-5325-5891-8c4a-e649145a6d53'::uuid, '35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, false, 3),
  ('cc865399-c4a7-5b2e-8642-4afc094ad710'::uuid, '35b3a404-e5b0-5ac7-a724-d172c004c4c6'::uuid, false, 4),
  ('61581ee1-e2ba-57ec-918f-cdf44536e96b'::uuid, '023db3e5-7934-5f63-9225-a8aaa996758d'::uuid, false, 1),
  ('09784ed1-3b8c-536c-8e1e-4ff4602b7bfd'::uuid, '023db3e5-7934-5f63-9225-a8aaa996758d'::uuid, true, 2),
  ('f831f323-4043-5421-8263-4bd4d0ae5da6'::uuid, '042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, true, 1),
  ('8b680060-b426-556f-9729-a9e818253545'::uuid, '042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, true, 2),
  ('bcc2ea5c-e810-51cf-bb68-9e8169908d92'::uuid, '042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, true, 3),
  ('8778011f-2ad7-5184-820c-dc339a9225fd'::uuid, '042a70d7-fc8b-594b-be81-ac805fd54b33'::uuid, false, 4),
  ('a4d87d83-c90f-53d8-aa7e-8aff9c6d80b5'::uuid, '90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, false, 1),
  ('af1f6221-b263-5d11-ad13-db30205f02fc'::uuid, '90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, false, 2),
  ('f8b950ca-7e37-5438-aa05-ae030fc87622'::uuid, '90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, true, 3),
  ('c214071e-6e90-5669-a5d6-71046dd78c77'::uuid, '90f37ab5-e54d-5f89-914f-16960dba50a0'::uuid, false, 4),
  ('d138fdf8-92d9-5595-b02b-bbcd7b83fa19'::uuid, '3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, false, 1),
  ('7f933e28-e249-5fe8-bdfe-653feb4866aa'::uuid, '3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, true, 2),
  ('9431c20c-b17a-5b6a-97a4-3524a4376a41'::uuid, '3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, false, 3),
  ('aea97ea0-7deb-582b-91f2-4ff168a51ef1'::uuid, '3f02d8b2-1c5e-512e-8a10-ae7b773bf46d'::uuid, false, 4),
  ('ef3fbfc6-70af-5452-9aee-2cadff0dc740'::uuid, '998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, false, 1),
  ('2550b5bc-4601-5755-a996-bba5dcefdd18'::uuid, '998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, true, 2),
  ('f7a9e773-4735-5b2f-82d8-6c9b24957cb3'::uuid, '998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, false, 3),
  ('f05d1c97-9169-56fc-8710-b6e063d88636'::uuid, '998454c6-ec60-5d9b-9dd7-239c086952de'::uuid, false, 4),
  ('411d6c82-a497-56a7-96b2-6401172434a2'::uuid, '84bc0b7d-fc79-5f47-b2dc-b1fab7436dde'::uuid, false, 1),
  ('1ea3b1e9-1bd2-53a3-9f67-71a95cfb839e'::uuid, '84bc0b7d-fc79-5f47-b2dc-b1fab7436dde'::uuid, true, 2),
  ('a013a786-385f-5a67-8e0a-46e57c7e257c'::uuid, '5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, true, 1),
  ('7c919cc9-31ec-5979-b1d2-6f8b149971c4'::uuid, '5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, true, 2),
  ('586059e8-a6f5-5b36-a090-8c411fd3e8e0'::uuid, '5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, true, 3),
  ('09a64468-d71a-5e10-9778-d9d716d2c933'::uuid, '5ea57411-2309-57c5-9664-dc7f34f8cb36'::uuid, false, 4),
  ('25d23980-cf8f-596e-aced-36f0d217b1f2'::uuid, '515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, false, 1),
  ('1d976ec7-ce75-5988-b121-e775ee178abf'::uuid, '515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, false, 2),
  ('0ef8d1b5-fba1-5e9c-8efa-b758eafb00b5'::uuid, '515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, true, 3),
  ('feaefe5d-713e-5d2d-89e4-f6d5fd1a5056'::uuid, '515fa84b-8d64-5c29-bddb-4202e25e7596'::uuid, false, 4),
  ('d2bd63b5-f08b-5e7c-bec3-0fbe10a68b68'::uuid, '86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, false, 1),
  ('caa2584d-a03a-58e4-9612-193e53e9eec6'::uuid, '86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, true, 2),
  ('ef1c2954-c495-5598-902b-3aa79114114c'::uuid, '86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, false, 3),
  ('4d4b90c0-7dc6-5f4c-b6b8-ff416cb04122'::uuid, '86357d08-5937-57ee-92d2-2e127f69b61a'::uuid, false, 4),
  ('dd5ea17f-86bc-5fab-9fec-cfcc5f64363b'::uuid, 'd264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, true, 1),
  ('dde00eb5-4062-5904-98f9-4cf6892bf3cf'::uuid, 'd264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, false, 2),
  ('99c11aac-468d-54c7-9ade-acb7228bc2a4'::uuid, 'd264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, false, 3),
  ('c153d0e1-ea2a-54ad-8307-46da237f76ac'::uuid, 'd264bb64-b863-56dd-8e21-192f4bda4cbf'::uuid, false, 4),
  ('3b9f93f4-7f4f-5ea4-b585-f30dc912853b'::uuid, 'accea7a9-f2c0-52d8-bfc3-35fdbb2d4394'::uuid, false, 1),
  ('38d16682-ca19-5019-b2fa-c9f221fe91fc'::uuid, 'accea7a9-f2c0-52d8-bfc3-35fdbb2d4394'::uuid, true, 2),
  ('1d23a8a6-9b83-5e60-9ca3-7581793f1d84'::uuid, 'd8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, true, 1),
  ('18021ada-b77a-56e0-8904-810e36987803'::uuid, 'd8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, true, 2),
  ('b9c57d0c-8226-5383-a6ff-8fdc693840a6'::uuid, 'd8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, true, 3),
  ('1814015f-1465-5e16-b952-d20aea4c733b'::uuid, 'd8fe8ef7-9659-569f-8795-1b8d393e9913'::uuid, false, 4),
  ('69e2518b-fd87-55c9-9b19-1e54a0503589'::uuid, '6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, false, 1),
  ('c5976cea-c7be-53ab-86b0-51ddd6aa4336'::uuid, '6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, true, 2),
  ('9bf9b0cc-45eb-52ce-9890-e36d3f1af2d3'::uuid, '6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, false, 3),
  ('5e5466fd-9386-52e6-bebf-9928b7db3344'::uuid, '6ee9b8f1-7c5c-5a08-9699-db53f6b906bf'::uuid, false, 4),
  ('512d2410-5dc4-5811-a578-b3511074cf8d'::uuid, 'e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, false, 1),
  ('58a70059-752e-57b0-bc4c-758b06d28aac'::uuid, 'e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, true, 2),
  ('f368675d-6b1a-5419-8c58-e692fa81d332'::uuid, 'e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, false, 3),
  ('620d7a03-71e0-55cc-83a6-3d7580375d8b'::uuid, 'e87f5912-a2a4-5f8f-9933-613acd700a37'::uuid, false, 4),
  ('3d871e4e-79f6-5fb5-8543-02ff7141ded4'::uuid, 'd71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, false, 1),
  ('5e93b060-fd8c-50f8-9448-2dd61554ac8f'::uuid, 'd71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, true, 2),
  ('07233f33-2402-5789-a1b1-361405775072'::uuid, 'd71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, false, 3),
  ('2331752d-dd2b-57d9-a77c-aad8732199f2'::uuid, 'd71de0e5-bc8f-5041-b8e2-ec99d9d6bff0'::uuid, false, 4),
  ('e1597071-398f-5d30-b07a-9ae18407d364'::uuid, 'f1828c2f-5c85-59af-a43e-2a79d57bccc7'::uuid, false, 1),
  ('e9be7542-2350-582e-9c8e-e734b391213c'::uuid, 'f1828c2f-5c85-59af-a43e-2a79d57bccc7'::uuid, true, 2),
  ('a8cade65-47ce-5864-9de7-28ff87e5174a'::uuid, 'e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, true, 1),
  ('f6303f33-6ae2-5f79-8332-b1b724608ceb'::uuid, 'e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, true, 2),
  ('97a5a057-56c2-5488-8d96-acbee0fe7e8d'::uuid, 'e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, true, 3),
  ('30e7c19a-9dc1-5a31-b582-648fbff56b48'::uuid, 'e1939343-1643-5a6b-b45e-744c0a531f6e'::uuid, false, 4),
  ('f5b434f6-de9d-57ee-b6b9-7e3bc54c9da5'::uuid, 'ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, false, 1),
  ('159a479d-3776-5e3c-a06f-dce257a0f0df'::uuid, 'ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, true, 2),
  ('683e7133-6cfe-5ecc-a051-491ebd1e4f8d'::uuid, 'ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, false, 3),
  ('0646509f-a16f-552c-b7e5-b98570e84d11'::uuid, 'ea474fa4-c795-52bb-ac66-fe6bd65c2418'::uuid, false, 4),
  ('b8734426-fd59-5c1d-b359-f1da6fa2cdfe'::uuid, '05657955-49d0-5ea6-a307-3c47e067f707'::uuid, false, 1),
  ('6a8ba7cf-baa6-5437-af24-48a10b878c35'::uuid, '05657955-49d0-5ea6-a307-3c47e067f707'::uuid, true, 2),
  ('e9668a3d-ffd3-5659-9688-58c5eb513f54'::uuid, '05657955-49d0-5ea6-a307-3c47e067f707'::uuid, false, 3),
  ('24bc15c9-0c1e-5149-9b02-bbd7c4d05de1'::uuid, '05657955-49d0-5ea6-a307-3c47e067f707'::uuid, false, 4),
  ('416230fb-964e-54ee-8961-86c100125b20'::uuid, 'df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, false, 1),
  ('3005fbef-d99a-581c-85b8-d73bbb478841'::uuid, 'df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, true, 2),
  ('c7a12891-abdc-559a-b59f-7026f42a337f'::uuid, 'df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, false, 3),
  ('f10501b3-88ee-52c9-a94b-00b8b4c4e0ef'::uuid, 'df8ab8ce-c253-532a-b9a2-ef268ed05d98'::uuid, false, 4),
  ('39a8618b-a16f-5dbe-8735-8b0f5d319b9f'::uuid, 'f7625ff6-8ce1-5cc8-b003-440eb6c2b0f1'::uuid, false, 1),
  ('e5c823fe-573f-5957-aa9d-46d88f073e6b'::uuid, 'f7625ff6-8ce1-5cc8-b003-440eb6c2b0f1'::uuid, true, 2),
  ('f2364679-151d-525c-bf9d-b3f04fec0c48'::uuid, '16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, true, 1),
  ('98f11890-15ab-5b1d-b5d5-df52d67de3a9'::uuid, '16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, true, 2),
  ('6336553d-76b4-5e1b-a83d-39963a267b2d'::uuid, '16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, true, 3),
  ('cd0da81e-057b-5ac0-8d98-149e0da8c736'::uuid, '16400433-5dcd-54df-a0c5-92dec1acff47'::uuid, false, 4),
  ('50ca54c6-553c-5994-a220-8c10beaa6b13'::uuid, '57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, false, 1),
  ('e700d629-fcbf-5fe2-ae1c-124281519954'::uuid, '57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, true, 2),
  ('ee64368c-0d6a-5853-81cf-0bdad107f448'::uuid, '57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, false, 3),
  ('109b4684-c124-581a-a4f2-3f9111f402b1'::uuid, '57e3b88f-b0c6-5adb-9824-22fc9469feef'::uuid, false, 4),
  ('5e2dc1da-9780-5936-89cb-b03831c34daf'::uuid, '2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, false, 1),
  ('432b035f-f618-551e-9910-5c515a284a52'::uuid, '2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, true, 2),
  ('6b7554c2-f57a-5396-9a17-90310647f41a'::uuid, '2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, false, 3),
  ('77f82ad5-5519-56fa-9378-f658859d3da3'::uuid, '2787df6f-ad9c-522b-a863-8443434bf05e'::uuid, false, 4),
  ('4bba6ba0-343f-594a-b4e6-c86d427d4d44'::uuid, '878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, true, 1),
  ('37eef0c1-64c6-5c06-ab51-3f5479a74989'::uuid, '878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, false, 2),
  ('556772b2-5165-5a84-b0f6-6dab752dbf49'::uuid, '878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, false, 3),
  ('f50fde2a-8d03-5f1f-903c-2ec8f3d1e274'::uuid, '878cbeaf-af7f-5b1c-8139-e57398a236f7'::uuid, false, 4),
  ('f8653a3c-c343-5794-93a7-8aac4c72d23c'::uuid, '5ccaf929-a88b-5dcf-ba2f-3e28b8555908'::uuid, false, 1),
  ('98d4e1e5-19a1-5cd0-8c2e-9ea72426e7e0'::uuid, '5ccaf929-a88b-5dcf-ba2f-3e28b8555908'::uuid, true, 2),
  ('d197d66a-1d69-5794-ab97-40698e7ef75f'::uuid, '08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, true, 1),
  ('29105054-d1cc-532f-aa91-f4354202a7db'::uuid, '08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, true, 2),
  ('2b68309b-9324-5729-bab0-9077e261c4ce'::uuid, '08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, true, 3),
  ('133edd03-fd01-5ae7-a08f-dfd749a8ba5d'::uuid, '08ef0660-ab87-5ad7-be35-1765c1f9ad4a'::uuid, false, 4),
  ('23f70f86-94fb-5014-a14b-b1e3d85e55f8'::uuid, 'f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, true, 1),
  ('e83ba584-1cd3-552a-8d7c-66df24e7607c'::uuid, 'f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, false, 2),
  ('670741e1-3bc3-56bc-b116-af15bb7e737d'::uuid, 'f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, false, 3),
  ('56baddad-8fc3-5aae-bee8-5c748200b659'::uuid, 'f01f5d1c-5289-531a-bde6-e9fd3879b5c9'::uuid, false, 4),
  ('371dd0bf-739e-5c62-9b75-3c9a9fd45d49'::uuid, '7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, false, 1),
  ('8353b120-0a66-54bd-894e-51cfb4fba67b'::uuid, '7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, true, 2),
  ('6df863ef-d4a1-5a1a-bd99-90c833dc0611'::uuid, '7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, false, 3),
  ('f61a6f74-9711-5312-b9c6-85050bdc118f'::uuid, '7e591e4f-a315-52a2-9080-00040a81f98c'::uuid, false, 4),
  ('03934606-b778-524c-9e6a-04a372ee904a'::uuid, '644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, false, 1),
  ('163da444-1ca8-5fad-a062-257838ccdd81'::uuid, '644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, true, 2),
  ('ba14f78c-414b-50c1-9603-33149993303a'::uuid, '644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, false, 3),
  ('ec7ce899-ba86-5746-93db-f8f3f93f99ba'::uuid, '644ff236-7772-57ec-8f05-25a2985a1e18'::uuid, false, 4),
  ('6e6ab8ed-c921-5e94-994e-15bf7290152b'::uuid, '2bc129b4-5f86-5599-84d6-a6b669bdf460'::uuid, false, 1),
  ('46aa30b7-d997-5362-a1b5-76b60443bb3b'::uuid, '2bc129b4-5f86-5599-84d6-a6b669bdf460'::uuid, true, 2),
  ('489a6bdc-239d-57e4-9824-f43ed8c5827e'::uuid, 'd192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, true, 1),
  ('1ea24e33-114c-51fc-8c9a-28cb6216d4cd'::uuid, 'd192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, true, 2),
  ('d4c4c6dd-37f8-57c8-be61-1dea6536cd91'::uuid, 'd192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, true, 3),
  ('85825d2e-2f7a-5894-b234-989647ba035d'::uuid, 'd192e9ac-d1b0-560d-98ce-5a2ff8fd1191'::uuid, false, 4),
  ('719d11e8-bbd2-597d-b925-69ebd80589ca'::uuid, 'c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, true, 1),
  ('7d2205d6-36e2-5922-926f-d3d69d72a1dc'::uuid, 'c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, false, 2),
  ('582a32ca-760d-5224-9a9d-65975df86ca9'::uuid, 'c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, false, 3),
  ('237a721d-aa50-5f9d-be1d-40081be46fee'::uuid, 'c13a6f07-32b5-5045-8e5f-177a12b1c883'::uuid, false, 4),
  ('796760fd-85e1-5513-8077-eae8edb5d948'::uuid, '899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, false, 1),
  ('c23364cb-5feb-5399-af5b-0cfe37a651e9'::uuid, '899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, false, 2),
  ('ca1da77f-2ba7-511b-a4de-c3cd8449a238'::uuid, '899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, true, 3),
  ('5e45a6b8-2caf-5f90-91ae-3398b7f168e1'::uuid, '899e060c-086d-5f36-8fa1-c732b2402fb2'::uuid, false, 4),
  ('44504905-ba40-5b13-8982-78fbdd016d30'::uuid, '5086623c-7096-5951-b08a-a885a22289be'::uuid, false, 1),
  ('54cbb034-23ca-52f4-a6ba-a109fe44c541'::uuid, '5086623c-7096-5951-b08a-a885a22289be'::uuid, true, 2),
  ('60e87e06-aaf8-520c-9a50-f4180b42e0c1'::uuid, '5086623c-7096-5951-b08a-a885a22289be'::uuid, false, 3),
  ('7d050238-6c15-52aa-831b-743dcc629337'::uuid, '5086623c-7096-5951-b08a-a885a22289be'::uuid, false, 4),
  ('c52d5c24-0dae-52a6-acf5-80b6b6071653'::uuid, 'd233f74b-2bcb-564a-ba77-f77ba00aae8a'::uuid, true, 1),
  ('3fef4685-779a-5c35-a051-3deb567afb0b'::uuid, 'd233f74b-2bcb-564a-ba77-f77ba00aae8a'::uuid, false, 2),
  ('23ea97e1-3eb2-513b-9fce-155a9012383a'::uuid, '0a45d7da-930e-5618-8000-defa34111d91'::uuid, true, 1),
  ('3c1df8c2-d4a8-55f2-94a0-97972f64aaa9'::uuid, '0a45d7da-930e-5618-8000-defa34111d91'::uuid, true, 2),
  ('56631de2-4f47-5890-abdf-5a5005819c9c'::uuid, '0a45d7da-930e-5618-8000-defa34111d91'::uuid, true, 3),
  ('3dbbb72d-a28b-5e81-8841-bf7e3e27af26'::uuid, '0a45d7da-930e-5618-8000-defa34111d91'::uuid, false, 4),
  ('27373d5a-3d6f-587c-a17d-e7d2092e47aa'::uuid, 'b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, false, 1),
  ('1309bd80-927f-526d-b18a-8195ba0c0f16'::uuid, 'b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, false, 2),
  ('dab2cab9-2304-5832-b65b-37b207118704'::uuid, 'b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, true, 3),
  ('a40f0d31-5561-54a3-9a30-1aec9609e54a'::uuid, 'b6a9eb49-dfd3-585d-a126-18b44fd37121'::uuid, false, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- quiz_option_translations
insert into public.quiz_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('6c3c2276-f404-5aa4-b207-4046b96e120e'::uuid, 'sq', 'Të fshijë foton nga telefoni dhe të mbyllë llogarinë'),
  ('6c3c2276-f404-5aa4-b207-4046b96e120e'::uuid, 'en', 'To delete the photo from the phone and close the account'),
  ('6c3c2276-f404-5aa4-b207-4046b96e120e'::uuid, 'mk', 'Да ја избрише фотографијата од телефонот и да ја затвори сметката'),
  ('d949d1ba-44d6-5baa-8b7f-4c8d433663ef'::uuid, 'sq', 'Të thërrasë një të rritur të besuar, të ndryshojë foton dhe të vendosë se çfarë postohet më tej'),
  ('d949d1ba-44d6-5baa-8b7f-4c8d433663ef'::uuid, 'en', 'To call a trusted adult, change the photo and decide what to post next time'),
  ('d949d1ba-44d6-5baa-8b7f-4c8d433663ef'::uuid, 'mk', 'Да повика доверлив возрасен, да ја промени фотографијата и да одлучи што да објавува следниот пат'),
  ('d060eb22-e685-5513-b930-ff0c418a9c90'::uuid, 'sq', 'Të mos bëjë asgjë, sepse është vetëm një foto dhome'),
  ('d060eb22-e685-5513-b930-ff0c418a9c90'::uuid, 'en', 'To do nothing, because it is only a photo of a room'),
  ('d060eb22-e685-5513-b930-ff0c418a9c90'::uuid, 'mk', 'Да не прави ништо, бидејќи тоа е само фотографија од соба'),
  ('527e5b2d-d650-5dbb-a86c-8a5e00dc1d47'::uuid, 'sq', 'Të postojë të njëjtën foto edhe më shumë herë'),
  ('527e5b2d-d650-5dbb-a86c-8a5e00dc1d47'::uuid, 'en', 'To post the same photo many more times'),
  ('527e5b2d-d650-5dbb-a86c-8a5e00dc1d47'::uuid, 'mk', 'Да ја објавува истата фотографија уште многу пати'),
  ('21443f4c-909f-5d0f-a78f-e832e65c0bcd'::uuid, 'sq', 'Vetëm miqtë e fëmijës'),
  ('21443f4c-909f-5d0f-a78f-e832e65c0bcd'::uuid, 'en', 'Only the child''s friends'),
  ('21443f4c-909f-5d0f-a78f-e832e65c0bcd'::uuid, 'mk', 'Само пријателите на детето'),
  ('0436ab13-2ddd-544e-ac56-c26c2bc745a0'::uuid, 'sq', 'Çdokush, edhe njerëz që fëmija nuk i njeh'),
  ('0436ab13-2ddd-544e-ac56-c26c2bc745a0'::uuid, 'en', 'Anyone, even people the child does not know'),
  ('0436ab13-2ddd-544e-ac56-c26c2bc745a0'::uuid, 'mk', 'Секој, дури и луѓе што детето не ги зна'),
  ('a320e354-11cc-5e48-9054-520074bdeecd'::uuid, 'sq', 'Vetëm prindërit e fëmijës'),
  ('a320e354-11cc-5e48-9054-520074bdeecd'::uuid, 'en', 'Only the child''s parents'),
  ('a320e354-11cc-5e48-9054-520074bdeecd'::uuid, 'mk', 'Само родителите на детето'),
  ('178756af-aca7-5181-8feb-310b7df8b449'::uuid, 'sq', 'Vetëm mësuesja e fëmijës'),
  ('178756af-aca7-5181-8feb-310b7df8b449'::uuid, 'en', 'Only the child''s teacher'),
  ('178756af-aca7-5181-8feb-310b7df8b449'::uuid, 'mk', 'Само наставникот на детето'),
  ('4826eee0-9828-5c3c-9ff5-1722c8248b29'::uuid, 'sq', 'E saktë'),
  ('4826eee0-9828-5c3c-9ff5-1722c8248b29'::uuid, 'en', 'True'),
  ('4826eee0-9828-5c3c-9ff5-1722c8248b29'::uuid, 'mk', 'Тачно'),
  ('b8835e69-1f8e-5461-8343-5fa20dd70cb0'::uuid, 'sq', 'E pasaktë'),
  ('b8835e69-1f8e-5461-8343-5fa20dd70cb0'::uuid, 'en', 'False'),
  ('b8835e69-1f8e-5461-8343-5fa20dd70cb0'::uuid, 'mk', 'Неточно'),
  ('d8a0ca1f-4df8-54af-a8f9-2a9414b2392f'::uuid, 'sq', 'Të mendohë se si do ta shihnin të tjerët'),
  ('d8a0ca1f-4df8-54af-a8f9-2a9414b2392f'::uuid, 'en', 'To think about how others would see it'),
  ('d8a0ca1f-4df8-54af-a8f9-2a9414b2392f'::uuid, 'mk', 'Да размисли како би го виделе другите'),
  ('6e404ec1-13eb-5c65-b18e-8e0d7148a175'::uuid, 'sq', 'Të kontrollojë nëse në foto ka emra, adresa ose detaje të shkollës'),
  ('6e404ec1-13eb-5c65-b18e-8e0d7148a175'::uuid, 'en', 'To check if the photo has names, addresses or school details'),
  ('6e404ec1-13eb-5c65-b18e-8e0d7148a175'::uuid, 'mk', 'Да провери дали во фотографијата има имиња, адреси или детали од училиштето'),
  ('e6de0317-f822-5368-b824-131206cf18d5'::uuid, 'sq', 'Të pyesë një të rritur të besuar'),
  ('e6de0317-f822-5368-b824-131206cf18d5'::uuid, 'en', 'To ask a trusted adult'),
  ('e6de0317-f822-5368-b824-131206cf18d5'::uuid, 'mk', 'Да побара доверлив возрасен'),
  ('471167b9-867a-5e3b-b2f3-28ee41e9b7af'::uuid, 'sq', 'Të postojë menjëherë, sepse më vonë nuk do ketë kohë'),
  ('471167b9-867a-5e3b-b2f3-28ee41e9b7af'::uuid, 'en', 'To post right away, because later there will be no time'),
  ('471167b9-867a-5e3b-b2f3-28ee41e9b7af'::uuid, 'mk', 'Да објави веднаш, бидејќи подоцна нема да има време'),
  ('c5c646ed-196a-5f06-a7fc-a3ef75b08c2b'::uuid, 'sq', 'Sepse duhet ta kontrollojnë çdo sekundë të jetës së fëmijës'),
  ('c5c646ed-196a-5f06-a7fc-a3ef75b08c2b'::uuid, 'en', 'Because they have to control every second of the child''s life'),
  ('c5c646ed-196a-5f06-a7fc-a3ef75b08c2b'::uuid, 'mk', 'Бидејќи мора да го контролираат секоја секунда од животот на детето'),
  ('27be6980-3dcb-5cbb-a8c7-3b1f8eab487a'::uuid, 'sq', 'Sepse fëmija mund të mos i thotë vetë dhe atij i duhet ndihmë'),
  ('27be6980-3dcb-5cbb-a8c7-3b1f8eab487a'::uuid, 'en', 'Because the child may not tell on their own and needs help'),
  ('27be6980-3dcb-5cbb-a8c7-3b1f8eab487a'::uuid, 'mk', 'Бидејќи детето може да не каже само и му треба помош'),
  ('6ffcc0bd-61ea-560c-9cb2-225b42ccf9a2'::uuid, 'sq', 'Sepse interneti është vetëm për të rriturit'),
  ('6ffcc0bd-61ea-560c-9cb2-225b42ccf9a2'::uuid, 'en', 'Because the internet is only for adults'),
  ('6ffcc0bd-61ea-560c-9cb2-225b42ccf9a2'::uuid, 'mk', 'Бидејќи интернетот е само за возрасните'),
  ('a8aafae3-7d4a-54d0-93ed-eca2309c6ecf'::uuid, 'sq', 'Sepse prindërit duhet ta bëjnë gjithçka vetë në vend të fëmijës'),
  ('a8aafae3-7d4a-54d0-93ed-eca2309c6ecf'::uuid, 'en', 'Because parents must do everything themselves instead of the child'),
  ('a8aafae3-7d4a-54d0-93ed-eca2309c6ecf'::uuid, 'mk', 'Бидејќи родителите треба да прават сè сами наместо детето'),
  ('f1511acd-8c83-5181-abdf-d6ffeee0f9cc'::uuid, 'sq', 'Të jepë fjalëkalimin, sepse monedat janë vetëm në lojë'),
  ('f1511acd-8c83-5181-abdf-d6ffeee0f9cc'::uuid, 'en', 'To give the password, because the coins are only in the game'),
  ('f1511acd-8c83-5181-abdf-d6ffeee0f9cc'::uuid, 'mk', 'Да ја даде лозинката, бидејќи монетите се само во играта'),
  ('cacbef0c-7ee3-5091-90b7-adea8ec32fb4'::uuid, 'sq', 'Të mos jepë fjalëkalimin dhe t''i thotë menjëherë prindit ose mësueses'),
  ('cacbef0c-7ee3-5091-90b7-adea8ec32fb4'::uuid, 'en', 'To give no password and to tell a parent or the teacher at once'),
  ('cacbef0c-7ee3-5091-90b7-adea8ec32fb4'::uuid, 'mk', 'Да не ја даде лозинката и веднаш да му каже на родителот или на наставничката'),
  ('f0693498-b3a0-5fa2-8891-b788976a03a8'::uuid, 'sq', 'Të shkruajë një fjalëkalim tjetër dhe ta japë atë'),
  ('f0693498-b3a0-5fa2-8891-b788976a03a8'::uuid, 'en', 'To write another password and give that one instead'),
  ('f0693498-b3a0-5fa2-8891-b788976a03a8'::uuid, 'mk', 'Да напише друга лозинка и да ја даде таа'),
  ('533e767b-0fae-55cf-af06-d86c3d2b4448'::uuid, 'sq', 'Të kërkojë monedat më pas, kur të ketë më shumë besim'),
  ('533e767b-0fae-55cf-af06-d86c3d2b4448'::uuid, 'en', 'To ask for the coins later, when the child trusts them more'),
  ('533e767b-0fae-55cf-af06-d86c3d2b4448'::uuid, 'mk', 'Да ги побара монетите подоцна, кога ќе има повеќе доверба'),
  ('db6ee075-807e-5858-8aae-ad3c643b9f16'::uuid, 'sq', 'Një fjalëkalim shumë i çuditshëm me shkronja dhe numra që fëmija nuk e mban mend'),
  ('db6ee075-807e-5858-8aae-ad3c643b9f16'::uuid, 'en', 'A very strange password with letters and numbers the child cannot remember'),
  ('db6ee075-807e-5858-8aae-ad3c643b9f16'::uuid, 'mk', 'Многу чудна лозинка со букви и броеви што детето не ја запаметува'),
  ('3939fcb4-3ad9-56d9-8351-8b29d477fafb'::uuid, 'sq', 'Një fjalëkalim i thjeshtë që fëmija e mban mend dhe e ka të fshehur'),
  ('3939fcb4-3ad9-56d9-8351-8b29d477fafb'::uuid, 'en', 'A simple password the child remembers and keeps secret'),
  ('3939fcb4-3ad9-56d9-8351-8b29d477fafb'::uuid, 'mk', 'Едноставна лозинка што детето ја запаметува и ја чува'),
  ('614f565b-5a99-5fc6-95b4-a1cc34f7d7dd'::uuid, 'sq', 'Emri i shkollës, sepse është gjithmonë pranë'),
  ('614f565b-5a99-5fc6-95b4-a1cc34f7d7dd'::uuid, 'en', 'The name of the school, because it is always nearby'),
  ('614f565b-5a99-5fc6-95b4-a1cc34f7d7dd'::uuid, 'mk', 'Името на училиштето, бидејќи секогаш е блиску'),
  ('b1239011-7a70-5112-912e-6daf83ff736a'::uuid, 'sq', 'Fjalëkalimi i gjithshëm i fëmijës, për të mos harruar'),
  ('b1239011-7a70-5112-912e-6daf83ff736a'::uuid, 'en', 'The child''s usual password, so it is never forgotten'),
  ('b1239011-7a70-5112-912e-6daf83ff736a'::uuid, 'mk', 'Вообичаената лозинка на детето, за да не ја заборави'),
  ('3b57f7d4-1082-5bfe-8317-bca14925f0a9'::uuid, 'sq', 'E saktë'),
  ('3b57f7d4-1082-5bfe-8317-bca14925f0a9'::uuid, 'en', 'True'),
  ('3b57f7d4-1082-5bfe-8317-bca14925f0a9'::uuid, 'mk', 'Тачно'),
  ('fc7be2a3-0607-5c12-8549-f5f858c8373c'::uuid, 'sq', 'E pasaktë'),
  ('fc7be2a3-0607-5c12-8549-f5f858c8373c'::uuid, 'en', 'False'),
  ('fc7be2a3-0607-5c12-8549-f5f858c8373c'::uuid, 'mk', 'Неточно'),
  ('cf013069-81fa-5684-8402-91b1667b9544'::uuid, 'sq', 'T''i thotë prindit ose mësueses se e harroi dhe të kërkojë ndihmë'),
  ('cf013069-81fa-5684-8402-91b1667b9544'::uuid, 'en', 'To tell a parent or the teacher that she forgot it and ask for help'),
  ('cf013069-81fa-5684-8402-91b1667b9544'::uuid, 'mk', 'Да му каже на родителот или на наставничката дека ја заборавила и да побара помош'),
  ('471b33af-5392-5153-8708-08ac6cc7a66c'::uuid, 'sq', 'Të mos provojë një fjalëkalim pas tjetrit'),
  ('471b33af-5392-5153-8708-08ac6cc7a66c'::uuid, 'en', 'To not try one password after another'),
  ('471b33af-5392-5153-8708-08ac6cc7a66c'::uuid, 'mk', 'Да не проба една лозинка по друга'),
  ('9d1256d7-d771-5b0a-aee3-a420b368d53f'::uuid, 'sq', 'Të mos kërkojë ndihmë nga një person i panjohur në internet'),
  ('9d1256d7-d771-5b0a-aee3-a420b368d53f'::uuid, 'en', 'To not ask a stranger on the internet for help'),
  ('9d1256d7-d771-5b0a-aee3-a420b368d53f'::uuid, 'mk', 'Да не бара помош од непознат човек на интернет'),
  ('827b1097-2cbe-57b0-9a50-88c4356725c7'::uuid, 'sq', 'Të kërkojë nga një shok fjalëkalimin e tij'),
  ('827b1097-2cbe-57b0-9a50-88c4356725c7'::uuid, 'en', 'To ask a friend for their password'),
  ('827b1097-2cbe-57b0-9a50-88c4356725c7'::uuid, 'mk', 'Да побара од пријател неговата лозинка'),
  ('52bf7f97-276e-5719-a345-32b5e5e4db4e'::uuid, 'sq', 'Sepse me të fëmija e hap lojën më shpejt'),
  ('52bf7f97-276e-5719-a345-32b5e5e4db4e'::uuid, 'en', 'Because it opens the game faster'),
  ('52bf7f97-276e-5719-a345-32b5e5e4db4e'::uuid, 'mk', 'Бидејќи со неа играта се отвора побрзо'),
  ('41e44674-4988-57f9-8455-25e6c43c9db0'::uuid, 'sq', 'Sepse ai mbron mesazhet, kontaktet dhe gjithçka reale të fëmijës'),
  ('41e44674-4988-57f9-8455-25e6c43c9db0'::uuid, 'en', 'Because it protects the child''s messages, contacts and everything real'),
  ('41e44674-4988-57f9-8455-25e6c43c9db0'::uuid, 'mk', 'Бидејќи ги заштитува пораките, контактите и сè вистинското на детето'),
  ('4ea23583-40f3-5ef1-8b36-0ab3a9cb891f'::uuid, 'sq', 'Sepse fjalëkalimi i lojës nuk ekziston'),
  ('4ea23583-40f3-5ef1-8b36-0ab3a9cb891f'::uuid, 'en', 'Because the game password does not exist'),
  ('4ea23583-40f3-5ef1-8b36-0ab3a9cb891f'::uuid, 'mk', 'Бидејќи лозинката на играта не постои'),
  ('6fc69f82-7b82-5635-a1d2-d06113870c27'::uuid, 'sq', 'Sepse prindërit e harrojnë shpejt'),
  ('6fc69f82-7b82-5635-a1d2-d06113870c27'::uuid, 'en', 'Because parents forget them quickly'),
  ('6fc69f82-7b82-5635-a1d2-d06113870c27'::uuid, 'mk', 'Бидејќи родителите брзо ги забораваат'),
  ('d33165ed-936d-5a65-947c-7eb3c149d1fd'::uuid, 'sq', 'T''i besojë, sepse thotë se ka qenë në klasë'),
  ('d33165ed-936d-5a65-947c-7eb3c149d1fd'::uuid, 'en', 'To trust him, because he says he was in her class'),
  ('d33165ed-936d-5a65-947c-7eb3c149d1fd'::uuid, 'mk', 'Да му верува, бидејќи вели дека бил во класата'),
  ('b9f8e750-f70d-5571-805c-1d7d41367fd2'::uuid, 'sq', 'Të mos vazhdojë bisedën, të mos japë asnjë informacion dhe t''i thotë menjëherë prindit'),
  ('b9f8e750-f70d-5571-805c-1d7d41367fd2'::uuid, 'en', 'To not continue the chat, to give no information and to tell a parent at once'),
  ('b9f8e750-f70d-5571-805c-1d7d41367fd2'::uuid, 'mk', 'Да не го продолжи разговорот, да не даде никакви информации и веднаш да му каже на родителот'),
  ('92e9fc62-46df-5292-b1ff-fc7eb0bbc6dd'::uuid, 'sq', 'Të pyesë mosha, sepse kështu duhet bërë çdo herë'),
  ('92e9fc62-46df-5292-b1ff-fc7eb0bbc6dd'::uuid, 'en', 'To ask for the age, because that is what must be done every time'),
  ('92e9fc62-46df-5292-b1ff-fc7eb0bbc6dd'::uuid, 'mk', 'Да го праша возрастот, бидејќи така треба да се прави секој пат'),
  ('d7a09391-f225-5a4f-ad08-b70a6125208e'::uuid, 'sq', 'Të kërkojë që mesazhi të fshihet nga lojë'),
  ('d7a09391-f225-5a4f-ad08-b70a6125208e'::uuid, 'en', 'To ask for the message to be hidden from the game'),
  ('d7a09391-f225-5a4f-ad08-b70a6125208e'::uuid, 'mk', 'Да побара пораката да биде скриена од играта'),
  ('28361e99-dde6-5684-8cbf-4eb4d118e763'::uuid, 'sq', 'Shoku në klasë ka emër, kurse emri në ekran nuk ka'),
  ('28361e99-dde6-5684-8cbf-4eb4d118e763'::uuid, 'en', 'The classmate has a name, while the name on the screen has none'),
  ('28361e99-dde6-5684-8cbf-4eb4d118e763'::uuid, 'mk', 'Другарот во класот има име, а името на екранот нема'),
  ('7b838f43-4e03-5a3f-83c7-8d59e94225ae'::uuid, 'sq', 'Shokun e klasës e njeh personalisht, ndërsa emri në ekran është vetëm tekst'),
  ('7b838f43-4e03-5a3f-83c7-8d59e94225ae'::uuid, 'en', 'You know the classmate in person, while the name on the screen is only text'),
  ('7b838f43-4e03-5a3f-83c7-8d59e94225ae'::uuid, 'mk', 'Другарот во класот го познаваш лично, а името на екранот е само текст'),
  ('820ab0e3-e742-53bf-92e1-e90f0a3ce018'::uuid, 'sq', 'Shoku në klasë ndryshon herë pas here llojin e flokëve'),
  ('820ab0e3-e742-53bf-92e1-e90f0a3ce018'::uuid, 'en', 'The classmate changes hair style from time to time'),
  ('820ab0e3-e742-53bf-92e1-e90f0a3ce018'::uuid, 'mk', 'Другарот во класот одвреме-навреме го менува стилот на косата'),
  ('872199e6-faff-5be5-9e46-8faba641d265'::uuid, 'sq', 'Emri në ekran gjithmonë është më i ri se shoku në klasë'),
  ('872199e6-faff-5be5-9e46-8faba641d265'::uuid, 'en', 'The name on the screen is always younger than the classmate'),
  ('872199e6-faff-5be5-9e46-8faba641d265'::uuid, 'mk', 'Името на екранот секогаш е помладо од другарот во класот'),
  ('48438c85-376a-5b16-8f75-06bb033dd577'::uuid, 'sq', 'E saktë'),
  ('48438c85-376a-5b16-8f75-06bb033dd577'::uuid, 'en', 'True'),
  ('48438c85-376a-5b16-8f75-06bb033dd577'::uuid, 'mk', 'Тачно'),
  ('0ae96f17-0f94-5fe6-9380-501a0a2ad8c1'::uuid, 'sq', 'E pasaktë'),
  ('0ae96f17-0f94-5fe6-9380-501a0a2ad8c1'::uuid, 'en', 'False'),
  ('0ae96f17-0f94-5fe6-9380-501a0a2ad8c1'::uuid, 'mk', 'Неточно'),
  ('b8f466d6-a6f0-50f7-ab14-007b55ae6931'::uuid, 'sq', 'Të ndalohet dhe të shkojë te një i rritur i besuar'),
  ('b8f466d6-a6f0-50f7-ab14-007b55ae6931'::uuid, 'en', 'To stop and go to a trusted adult'),
  ('b8f466d6-a6f0-50f7-ab14-007b55ae6931'::uuid, 'mk', 'Да застане и да оди кај доверлив возрасен'),
  ('11f941ab-57af-5051-9484-2e1cf35d0e0e'::uuid, 'sq', 'Të mos japë asnjë informacion personal'),
  ('11f941ab-57af-5051-9484-2e1cf35d0e0e'::uuid, 'en', 'To give no personal information'),
  ('11f941ab-57af-5051-9484-2e1cf35d0e0e'::uuid, 'mk', 'Да не даде никакви лични информации'),
  ('d41e4ba3-13be-5e3c-ba8f-b83607d98170'::uuid, 'sq', 'Të mos vazhdojë bisedën me personin që e ka bërë të ndihet pasigurt'),
  ('d41e4ba3-13be-5e3c-ba8f-b83607d98170'::uuid, 'en', 'To not continue the conversation with the person who made her feel unsafe'),
  ('d41e4ba3-13be-5e3c-ba8f-b83607d98170'::uuid, 'mk', 'Да не го продолжи разговорот со лицето што ја направило да се чувствува несигурно'),
  ('1a28fadd-9d43-53bb-9cd5-5c9654d802b3'::uuid, 'sq', 'Të kërkojë që të gjitha fotot e vjetra të fshihen vetë'),
  ('1a28fadd-9d43-53bb-9cd5-5c9654d802b3'::uuid, 'en', 'To ask for all old photos to be deleted by themselves'),
  ('1a28fadd-9d43-53bb-9cd5-5c9654d802b3'::uuid, 'mk', 'Да побара сите стари фотографии да се избришат сами'),
  ('8809422d-4287-52ec-95b0-d0153daff066'::uuid, 'sq', 'Pronari është gjithmonë një i rritur që e mbikëqyr pajisjen'),
  ('8809422d-4287-52ec-95b0-d0153daff066'::uuid, 'en', 'The owner is always an adult who supervises the device'),
  ('8809422d-4287-52ec-95b0-d0153daff066'::uuid, 'mk', 'Сопственикот секогаш е возрасен кој го надгледува уредот'),
  ('44874429-0fe3-5582-96a6-4fd8ebf3d88a'::uuid, 'sq', 'Pronari është fëmija ose prindi i tij, dhe askush tjetër'),
  ('44874429-0fe3-5582-96a6-4fd8ebf3d88a'::uuid, 'en', 'The owner is the child or her parent, and nobody else'),
  ('44874429-0fe3-5582-96a6-4fd8ebf3d88a'::uuid, 'mk', 'Сопственикот е детето или неговиот родител, и никој друг'),
  ('30d255f0-ac0a-5be5-82f6-12fe61901b50'::uuid, 'sq', 'Pronari është administratori i lojës'),
  ('30d255f0-ac0a-5be5-82f6-12fe61901b50'::uuid, 'en', 'The owner is the game administrator'),
  ('30d255f0-ac0a-5be5-82f6-12fe61901b50'::uuid, 'mk', 'Сопственикот е администраторот на играта'),
  ('3de35176-cec8-5fde-97a5-b38436ef900e'::uuid, 'sq', 'Pronari ndryshon sa herë që ndërrohet pajisja'),
  ('3de35176-cec8-5fde-97a5-b38436ef900e'::uuid, 'en', 'The owner changes every time the device is replaced'),
  ('3de35176-cec8-5fde-97a5-b38436ef900e'::uuid, 'mk', 'Сопственикот се менува секој пат кога се менува уредот'),
  ('e168e0c3-9071-5d86-80de-53b217215312'::uuid, 'sq', 'Të hiqet rregulli dhe fëmija të luajë sa të dëshirojë'),
  ('e168e0c3-9071-5d86-80de-53b217215312'::uuid, 'en', 'To drop the rule and let the child play as much as she wants'),
  ('e168e0c3-9071-5d86-80de-53b217215312'::uuid, 'mk', 'Да се откажи правилото и детето да играе колку што сака'),
  ('57b62708-b473-5805-8ee1-0a2977ce6231'::uuid, 'sq', 'Të diskutohet rregulli bashkë me fëmijën, të ndryshohet nëse nevojitet dhe të shkruhet përsëri në fletore'),
  ('57b62708-b473-5805-8ee1-0a2977ce6231'::uuid, 'en', 'To discuss the rule together with the child, change it if needed and write it again in the notebook'),
  ('57b62708-b473-5805-8ee1-0a2977ce6231'::uuid, 'mk', 'Да се разговара за правилото заедно со детето, да се смени ако е потребно и да се запише повторно во тетратка'),
  ('6c837895-2d3a-55aa-b766-edf5e9c60f97'::uuid, 'sq', 'T''i ndalohet plotësisht lojëra për një javë të tërë'),
  ('6c837895-2d3a-55aa-b766-edf5e9c60f97'::uuid, 'en', 'To ban games completely for one whole week'),
  ('6c837895-2d3a-55aa-b766-edf5e9c60f97'::uuid, 'mk', 'Да се забрани целосно играњето за цела недела'),
  ('8b446758-8d35-5832-a9cb-850dfa8ce4c9'::uuid, 'sq', 'Të vendoset rregulli vetëm nga prindi, pa e pyetur fëmijën fare'),
  ('8b446758-8d35-5832-a9cb-850dfa8ce4c9'::uuid, 'en', 'To set the rule only by the parent, without asking the child at all'),
  ('8b446758-8d35-5832-a9cb-850dfa8ce4c9'::uuid, 'mk', 'Да се постави правилото само од родителот, без воопшто да се праша детето'),
  ('1cfeb28b-695a-512a-ad3a-c316659ec897'::uuid, 'sq', 'Kur përdoret ekrani'),
  ('1cfeb28b-695a-512a-ad3a-c316659ec897'::uuid, 'en', 'When the screen is used'),
  ('1cfeb28b-695a-512a-ad3a-c316659ec897'::uuid, 'mk', 'Кога се користи екранот'),
  ('148c7068-422f-59f1-aeec-0995b7a4b76a'::uuid, 'sq', 'Sa gjatë përdoret ekrani'),
  ('148c7068-422f-59f1-aeec-0995b7a4b76a'::uuid, 'en', 'How long the screen is used'),
  ('148c7068-422f-59f1-aeec-0995b7a4b76a'::uuid, 'mk', 'Колку долго се користи екранот'),
  ('26cb9be2-0c47-5c60-82c7-05339e499f4c'::uuid, 'sq', 'Ku përdoret ekrani'),
  ('26cb9be2-0c47-5c60-82c7-05339e499f4c'::uuid, 'en', 'Where the screen is used'),
  ('26cb9be2-0c47-5c60-82c7-05339e499f4c'::uuid, 'mk', 'Каде се користи екранот'),
  ('1397e641-7e50-5902-add7-d0c4678abb3c'::uuid, 'sq', 'Sa ngjyra ka ekrani'),
  ('1397e641-7e50-5902-add7-d0c4678abb3c'::uuid, 'en', 'How many colours the screen has'),
  ('1397e641-7e50-5902-add7-d0c4678abb3c'::uuid, 'mk', 'Колку бои има екранот'),
  ('32736505-4cfc-5fc8-8f86-200c389a1f05'::uuid, 'sq', 'E saktë'),
  ('32736505-4cfc-5fc8-8f86-200c389a1f05'::uuid, 'en', 'True'),
  ('32736505-4cfc-5fc8-8f86-200c389a1f05'::uuid, 'mk', 'Тачно'),
  ('421e54b6-ddc9-52bc-b246-d3dfbead3565'::uuid, 'sq', 'E pasaktë'),
  ('421e54b6-ddc9-52bc-b246-d3dfbead3565'::uuid, 'en', 'False'),
  ('421e54b6-ddc9-52bc-b246-d3dfbead3565'::uuid, 'mk', 'Неточно'),
  ('76cabfd2-74bd-5421-af7f-45041ebae017'::uuid, 'sq', 'Kur do të përdoret ekrani'),
  ('76cabfd2-74bd-5421-af7f-45041ebae017'::uuid, 'en', 'When the screen will be used'),
  ('76cabfd2-74bd-5421-af7f-45041ebae017'::uuid, 'mk', 'Кога ќе се користи екранот'),
  ('8dca4bdd-595a-5435-ad8f-c19d4301fd8f'::uuid, 'sq', 'Sa gjatë do të përdoret ekrani'),
  ('8dca4bdd-595a-5435-ad8f-c19d4301fd8f'::uuid, 'en', 'How long the screen will be used'),
  ('8dca4bdd-595a-5435-ad8f-c19d4301fd8f'::uuid, 'mk', 'Колку долго ќе се користи екранот'),
  ('e193f0b2-a34b-54f7-a68a-5f8dacd5e98c'::uuid, 'sq', 'Ku do të përdoret ekrani'),
  ('e193f0b2-a34b-54f7-a68a-5f8dacd5e98c'::uuid, 'en', 'Where the screen will be used'),
  ('e193f0b2-a34b-54f7-a68a-5f8dacd5e98c'::uuid, 'mk', 'Каде ќе се користи екранот'),
  ('eb6a0a5c-fd01-54d5-9624-1c0c5471e232'::uuid, 'sq', 'Cilat lojëra do të shkarkojë fëmija'),
  ('eb6a0a5c-fd01-54d5-9624-1c0c5471e232'::uuid, 'en', 'Which games the child will download'),
  ('eb6a0a5c-fd01-54d5-9624-1c0c5471e232'::uuid, 'mk', 'Кои игри ќе го презема детето'),
  ('23b829aa-e6a8-5405-b9ac-09a2822f068d'::uuid, 'sq', 'Të mbahet në shtrat, sepse fëmija e do shumë'),
  ('23b829aa-e6a8-5405-b9ac-09a2822f068d'::uuid, 'en', 'To keep it in bed, because the child wants it a lot'),
  ('23b829aa-e6a8-5405-b9ac-09a2822f068d'::uuid, 'mk', 'Да се држи во кревет, бидејќи детето многу го сака'),
  ('e55bc0da-8409-517a-90f3-6f09754b5164'::uuid, 'sq', 'Të përdoret për lojë deri në fund të ditës'),
  ('e55bc0da-8409-517a-90f3-6f09754b5164'::uuid, 'en', 'To use it for games until the end of the day'),
  ('e55bc0da-8409-517a-90f3-6f09754b5164'::uuid, 'mk', 'Да се користи за игра до крајот на денот'),
  ('7b9f670c-d64a-5141-bf90-cd09484b201c'::uuid, 'sq', 'Të shkaktohet larg, që gjumi të jetë i mirë'),
  ('7b9f670c-d64a-5141-bf90-cd09484b201c'::uuid, 'en', 'To switch it off and put it away, so sleep is good'),
  ('7b9f670c-d64a-5141-bf90-cd09484b201c'::uuid, 'mk', 'Да се изгаси и да се стави подалеку, за сонот да биде добар'),
  ('fcfc9f89-51e2-5053-aa4a-74fedd56e7f7'::uuid, 'sq', 'Të mbahet në kuzhë deri në mëngjes të nesërme'),
  ('fcfc9f89-51e2-5053-aa4a-74fedd56e7f7'::uuid, 'en', 'To keep it in the kitchen until the next morning'),
  ('fcfc9f89-51e2-5053-aa4a-74fedd56e7f7'::uuid, 'mk', 'Да остане во кујната до наутрото'),
  ('b154b87f-82ac-5fb5-80f4-ff16d11beac8'::uuid, 'sq', 'Të takohet vetëm, sepse emri i tij tingëllon i rritur'),
  ('b154b87f-82ac-5fb5-80f4-ff16d11beac8'::uuid, 'en', 'To meet him alone, because his name sounds grown-up'),
  ('b154b87f-82ac-5fb5-80f4-ff16d11beac8'::uuid, 'mk', 'Да се срети сама, бидејќи неговото име звучи возрасно'),
  ('ed6ecdba-b1f0-5c59-86da-01276eabc665'::uuid, 'sq', 'Të pyesë sa vjeç është, të mos takohet vetëm dhe t''i thonë menjëherë prindit'),
  ('ed6ecdba-b1f0-5c59-86da-01276eabc665'::uuid, 'en', 'To ask how old he is, not to meet alone and to tell a parent at once'),
  ('ed6ecdba-b1f0-5c59-86da-01276eabc665'::uuid, 'mk', 'Да праша на колку години е, да не се среќава сама и веднаш да му каже на родителот'),
  ('4ae522ee-8025-5f98-af2d-d5b23c9ab5e2'::uuid, 'sq', 'Të kërkojë fjalëkalimin e prindit për të parë mesazhet e tij'),
  ('4ae522ee-8025-5f98-af2d-d5b23c9ab5e2'::uuid, 'en', 'To ask for the parent''s password to read his messages'),
  ('4ae522ee-8025-5f98-af2d-d5b23c9ab5e2'::uuid, 'mk', 'Да го побара лозинката на родителот за да ги чита неговите пораки'),
  ('8398c802-8afe-5dc2-afc0-1f6126e4d392'::uuid, 'sq', 'Të kërkojë që të ndryshojë rregullin e lojës për këtë rast'),
  ('8398c802-8afe-5dc2-afc0-1f6126e4d392'::uuid, 'en', 'To ask for the game rule to be changed for this case'),
  ('8398c802-8afe-5dc2-afc0-1f6126e4d392'::uuid, 'mk', 'Да побара промена на правилото на играта за овој случај'),
  ('530dde4b-0f69-57d7-af83-ab5be074e219'::uuid, 'sq', 'Të pyesh sa vjeç është personi'),
  ('530dde4b-0f69-57d7-af83-ab5be074e219'::uuid, 'en', 'To ask how old the person is'),
  ('530dde4b-0f69-57d7-af83-ab5be074e219'::uuid, 'mk', 'Да прашаш на колку години е човекот'),
  ('81a01edb-2a0f-5f4e-a6b2-1127a2d94956'::uuid, 'sq', 'Të pyesh sa llojë avatari ka'),
  ('81a01edb-2a0f-5f4e-a6b2-1127a2d94956'::uuid, 'en', 'To ask what kind of avatar they have'),
  ('81a01edb-2a0f-5f4e-a6b2-1127a2d94956'::uuid, 'mk', 'Да прашаш каков вид аватар има'),
  ('978f3715-5325-5891-8c4a-e649145a6d53'::uuid, 'sq', 'Të pyesh sa kohë ka llogari'),
  ('978f3715-5325-5891-8c4a-e649145a6d53'::uuid, 'en', 'To ask how long they have had the account'),
  ('978f3715-5325-5891-8c4a-e649145a6d53'::uuid, 'mk', 'Да прашаш од кога има сметка'),
  ('cc865399-c4a7-5b2e-8642-4afc094ad710'::uuid, 'sq', 'Të pyesh sa pika ka në lojë'),
  ('cc865399-c4a7-5b2e-8642-4afc094ad710'::uuid, 'en', 'To ask how many points they have in the game'),
  ('cc865399-c4a7-5b2e-8642-4afc094ad710'::uuid, 'mk', 'Да прашаш колку поени има во играта'),
  ('61581ee1-e2ba-57ec-918f-cdf44536e96b'::uuid, 'sq', 'E saktë'),
  ('61581ee1-e2ba-57ec-918f-cdf44536e96b'::uuid, 'en', 'True'),
  ('61581ee1-e2ba-57ec-918f-cdf44536e96b'::uuid, 'mk', 'Тачно'),
  ('09784ed1-3b8c-536c-8e1e-4ff4602b7bfd'::uuid, 'sq', 'E pasaktë'),
  ('09784ed1-3b8c-536c-8e1e-4ff4602b7bfd'::uuid, 'en', 'False'),
  ('09784ed1-3b8c-536c-8e1e-4ff4602b7bfd'::uuid, 'mk', 'Неточно'),
  ('f831f323-4043-5421-8263-4bd4d0ae5da6'::uuid, 'sq', 'Të pyesë sa vjeç është personi'),
  ('f831f323-4043-5421-8263-4bd4d0ae5da6'::uuid, 'en', 'To ask how old the person is'),
  ('f831f323-4043-5421-8263-4bd4d0ae5da6'::uuid, 'mk', 'Да праша на колку години е човекот'),
  ('8b680060-b426-556f-9729-a9e818253545'::uuid, 'sq', 'Të mos takohet vetëm me të'),
  ('8b680060-b426-556f-9729-a9e818253545'::uuid, 'en', 'Not to meet him alone'),
  ('8b680060-b426-556f-9729-a9e818253545'::uuid, 'mk', 'Да не се среќава сама со него'),
  ('bcc2ea5c-e810-51cf-bb68-9e8169908d92'::uuid, 'sq', 'T''i thonë menjëherë një të rrituri të besuar'),
  ('bcc2ea5c-e810-51cf-bb68-9e8169908d92'::uuid, 'en', 'To tell a trusted adult at once'),
  ('bcc2ea5c-e810-51cf-bb68-9e8169908d92'::uuid, 'mk', 'Веднаш да му каже на доверлив возрасен'),
  ('8778011f-2ad7-5184-820c-dc339a9225fd'::uuid, 'sq', 'Të kërkojë nga prindi ta heqë pajisjen për gjithmonë'),
  ('8778011f-2ad7-5184-820c-dc339a9225fd'::uuid, 'en', 'To ask the parent to remove the device forever'),
  ('8778011f-2ad7-5184-820c-dc339a9225fd'::uuid, 'mk', 'Да го побара од родителот да ја отстрани уредот засекогаш'),
  ('a4d87d83-c90f-53d8-aa7e-8aff9c6d80b5'::uuid, 'sq', 'Fëmija mund t''i hapë kurdoherë'),
  ('a4d87d83-c90f-53d8-aa7e-8aff9c6d80b5'::uuid, 'en', 'The child may open them any time'),
  ('a4d87d83-c90f-53d8-aa7e-8aff9c6d80b5'::uuid, 'mk', 'Детето може да ги отвора во секое време'),
  ('af1f6221-b263-5d11-ad13-db30205f02fc'::uuid, 'sq', 'Prindërit i ndajnë me fëmijën nëse ai kërkon'),
  ('af1f6221-b263-5d11-ad13-db30205f02fc'::uuid, 'en', 'The parents share them with the child if he asks'),
  ('af1f6221-b263-5d11-ad13-db30205f02fc'::uuid, 'mk', 'Родителите ги споделуваат со детето ако тој побара'),
  ('f8b950ca-7e37-5438-aa05-ae030fc87622'::uuid, 'sq', 'Mbeten private dhe fëmija nuk kërkon fjalëkalimin'),
  ('f8b950ca-7e37-5438-aa05-ae030fc87622'::uuid, 'en', 'They stay private and the child does not ask for the password'),
  ('f8b950ca-7e37-5438-aa05-ae030fc87622'::uuid, 'mk', 'Остануваат приватни и детето не бара лозинка'),
  ('c214071e-6e90-5669-a5d6-71046dd78c77'::uuid, 'sq', 'Fëmija i hap vetëm për lojërat'),
  ('c214071e-6e90-5669-a5d6-71046dd78c77'::uuid, 'en', 'The child opens them only for games'),
  ('c214071e-6e90-5669-a5d6-71046dd78c77'::uuid, 'mk', 'Детето ги отвора само за игрите'),
  ('d138fdf8-92d9-5595-b02b-bbcd7b83fa19'::uuid, 'sq', 'Të dërgojë foton, sepse do të ketë më shumë miq'),
  ('d138fdf8-92d9-5595-b02b-bbcd7b83fa19'::uuid, 'en', 'To send the photo, so she will have more friends'),
  ('d138fdf8-92d9-5595-b02b-bbcd7b83fa19'::uuid, 'mk', 'Да ја испрати фотографијата, за да има повеќе пријатели'),
  ('7f933e28-e249-5fe8-bdfe-653feb4866aa'::uuid, 'sq', 'Të thonë ''jo, nuk dua të dërgoj foto'', të mos dërgojë dhe t''i thonë menjëherë prindit'),
  ('7f933e28-e249-5fe8-bdfe-653feb4866aa'::uuid, 'en', 'To say ''no, I do not want to send a photo'', not to send it and to tell a parent at once'),
  ('7f933e28-e249-5fe8-bdfe-653feb4866aa'::uuid, 'mk', 'Да каже „не, не сакам да испраќам фотографија“, да не ја испрати и веднаш да му каже на родителот'),
  ('9431c20c-b17a-5b6a-97a4-3524a4376a41'::uuid, 'sq', 'Të kërkojë ndjesë nga prindi që ta dërgojë'),
  ('9431c20c-b17a-5b6a-97a4-3524a4376a41'::uuid, 'en', 'To beg the parent to send it'),
  ('9431c20c-b17a-5b6a-97a4-3524a4376a41'::uuid, 'mk', 'Да го моли родителот да ја испрати'),
  ('aea97ea0-7deb-582b-91f2-4ff168a51ef1'::uuid, 'sq', 'Të ruajë foton, në rast se i duhet më vonë'),
  ('aea97ea0-7deb-582b-91f2-4ff168a51ef1'::uuid, 'en', 'To keep the photo, in case she needs it later'),
  ('aea97ea0-7deb-582b-91f2-4ff168a51ef1'::uuid, 'mk', 'Да ја чува фотографијата, во случај да ја треба подоцна'),
  ('ef3fbfc6-70af-5452-9aee-2cadff0dc740'::uuid, 'sq', 'Jam në rregull, sepse e bëra vetë'),
  ('ef3fbfc6-70af-5452-9aee-2cadff0dc740'::uuid, 'en', 'I am fine, because I did it myself'),
  ('ef3fbfc6-70af-5452-9aee-2cadff0dc740'::uuid, 'mk', 'Сè е добро, бидејќи го направив сама'),
  ('2550b5bc-4601-5755-a996-bba5dcefdd18'::uuid, 'sq', 'Jo, mërzitë'),
  ('2550b5bc-4601-5755-a996-bba5dcefdd18'::uuid, 'en', 'No, I do not like it'),
  ('2550b5bc-4601-5755-a996-bba5dcefdd18'::uuid, 'mk', 'Не, не ми се допаѓа'),
  ('f7a9e773-4735-5b2f-82d8-6c9b24957cb3'::uuid, 'sq', 'S''e di, po sikur'),
  ('f7a9e773-4735-5b2f-82d8-6c9b24957cb3'::uuid, 'en', 'I do not know, but just in case'),
  ('f7a9e773-4735-5b2f-82d8-6c9b24957cb3'::uuid, 'mk', 'Не знам, ама за секој случај'),
  ('f05d1c97-9169-56fc-8710-b6e063d88636'::uuid, 'sq', 'Nuk dua të them'),
  ('f05d1c97-9169-56fc-8710-b6e063d88636'::uuid, 'en', 'I do not want to say'),
  ('f05d1c97-9169-56fc-8710-b6e063d88636'::uuid, 'mk', 'Не сакам да кажам'),
  ('411d6c82-a497-56a7-96b2-6401172434a2'::uuid, 'sq', 'E saktë'),
  ('411d6c82-a497-56a7-96b2-6401172434a2'::uuid, 'en', 'True'),
  ('411d6c82-a497-56a7-96b2-6401172434a2'::uuid, 'mk', 'Тачно'),
  ('1ea3b1e9-1bd2-53a3-9f67-71a95cfb839e'::uuid, 'sq', 'E pasaktë'),
  ('1ea3b1e9-1bd2-53a3-9f67-71a95cfb839e'::uuid, 'en', 'False'),
  ('1ea3b1e9-1bd2-53a3-9f67-71a95cfb839e'::uuid, 'mk', 'Неточно'),
  ('a013a786-385f-5a67-8e0a-46e57c7e257c'::uuid, 'sq', 'Të përdorë fjalët e veta, si ''jo'' ose ''nuk dua'''),
  ('a013a786-385f-5a67-8e0a-46e57c7e257c'::uuid, 'en', 'To use her own words, like no or I do not want'),
  ('a013a786-385f-5a67-8e0a-46e57c7e257c'::uuid, 'mk', 'Да користи свои зборови, како „не“ или „не сакам“'),
  ('7c919cc9-31ec-5979-b1d2-6f8b149971c4'::uuid, 'sq', 'Të mos dërgojë foto dhe të mos pranojë një rregull të ri'),
  ('7c919cc9-31ec-5979-b1d2-6f8b149971c4'::uuid, 'en', 'Not to send a photo and not to accept a new rule'),
  ('7c919cc9-31ec-5979-b1d2-6f8b149971c4'::uuid, 'mk', 'Да не испраќа фотографија и да не прифаќа ново правило'),
  ('586059e8-a6f5-5b36-a090-8c411fd3e8e0'::uuid, 'sq', 'Të thonë menjëherë një të rrituri të besuar çfarë ndodhi'),
  ('586059e8-a6f5-5b36-a090-8c411fd3e8e0'::uuid, 'en', 'To tell a trusted adult at once what happened'),
  ('586059e8-a6f5-5b36-a090-8c411fd3e8e0'::uuid, 'mk', 'Веднаш да му каже на доверлив возрасен што се случило'),
  ('09a64468-d71a-5e10-9778-d9d716d2c933'::uuid, 'sq', 'Të kërkojë ndjesë, sepse fajin është i fëmijës'),
  ('09a64468-d71a-5e10-9778-d9d716d2c933'::uuid, 'en', 'To apologise, because the fault is the child''s'),
  ('09a64468-d71a-5e10-9778-d9d716d2c933'::uuid, 'mk', 'Да се извини, бидејќи вината е на детето'),
  ('25d23980-cf8f-596e-aced-36f0d217b1f2'::uuid, 'sq', 'Të thotë se çdo gjë është e mirë dhe të kalohet'),
  ('25d23980-cf8f-596e-aced-36f0d217b1f2'::uuid, 'en', 'To say that everything is fine and to leave it'),
  ('25d23980-cf8f-596e-aced-36f0d217b1f2'::uuid, 'mk', 'Да каже дека сè е добро и да помине'),
  ('1d976ec7-ce75-5988-b121-e775ee178abf'::uuid, 'sq', 'Të kërkojë që fëmija ta zgjidhë vetë'),
  ('1d976ec7-ce75-5988-b121-e775ee178abf'::uuid, 'en', 'To ask the child to handle it alone'),
  ('1d976ec7-ce75-5988-b121-e775ee178abf'::uuid, 'mk', 'Да го побара детето само да го реши'),
  ('0ef8d1b5-fba1-5e9c-8efa-b758eafb00b5'::uuid, 'sq', 'Të dëgjojë, të falënderojë për thënien dhe të ndihmojë të raportohet'),
  ('0ef8d1b5-fba1-5e9c-8efa-b758eafb00b5'::uuid, 'en', 'To listen, to thank the child for telling and to help report it'),
  ('0ef8d1b5-fba1-5e9c-8efa-b758eafb00b5'::uuid, 'mk', 'Да слушне, да му заблагодари што кажал и да помогне да се пријави'),
  ('feaefe5d-713e-5d2d-89e4-f6d5fd1a5056'::uuid, 'sq', 'Të heqë internetin për një muaj të tërë'),
  ('feaefe5d-713e-5d2d-89e4-f6d5fd1a5056'::uuid, 'en', 'To take away the internet for a whole month'),
  ('feaefe5d-713e-5d2d-89e4-f6d5fd1a5056'::uuid, 'mk', 'Да му ја одземе интернетот за цел месец'),
  ('d2bd63b5-f08b-5e7c-bec3-0fbe10a68b68'::uuid, 'sq', 'Të thotë emrin e plotë, sepse personi ka një foto të bukur'),
  ('d2bd63b5-f08b-5e7c-bec3-0fbe10a68b68'::uuid, 'en', 'To give the full name, because the person has a nice photo'),
  ('d2bd63b5-f08b-5e7c-bec3-0fbe10a68b68'::uuid, 'mk', 'Да го даде целосното име, бидејќи човекот има убава фотографија'),
  ('caa2584d-a03a-58e4-9612-193e53e9eec6'::uuid, 'sq', 'Të mos përgjigjet, të mos japë asnjë informacion dhe ta tregojë mesazhin një të rrituri të besuar'),
  ('caa2584d-a03a-58e4-9612-193e53e9eec6'::uuid, 'en', 'To not answer, to give no information at all and to show the message to a trusted adult'),
  ('caa2584d-a03a-58e4-9612-193e53e9eec6'::uuid, 'mk', 'Да не одговара, да не даде никаква информација и да ја покаже пораката на доверлив возрасен'),
  ('ef1c2954-c495-5598-902b-3aa79114114c'::uuid, 'sq', 'Të japë vetëm emrin e shkollës, por jo më shumë'),
  ('ef1c2954-c495-5598-902b-3aa79114114c'::uuid, 'en', 'To give only the school name, but nothing more'),
  ('ef1c2954-c495-5598-902b-3aa79114114c'::uuid, 'mk', 'Да даде само името на училиштето, но ништо друго'),
  ('4d4b90c0-7dc6-5f4c-b6b8-ff416cb04122'::uuid, 'sq', 'Të takohet me të në një vend publik, me shokun përbri'),
  ('4d4b90c0-7dc6-5f4c-b6b8-ff416cb04122'::uuid, 'en', 'To meet them in a public place, with a friend nearby'),
  ('4d4b90c0-7dc6-5f4c-b6b8-ff416cb04122'::uuid, 'mk', 'Да се сретне со него на јавно место, со пријател покрај себе'),
  ('dd5ea17f-86bc-5fab-9fec-cfcc5f64363b'::uuid, 'sq', 'Të japë emrin e plotë'),
  ('dd5ea17f-86bc-5fab-9fec-cfcc5f64363b'::uuid, 'en', 'To give the full name'),
  ('dd5ea17f-86bc-5fab-9fec-cfcc5f64363b'::uuid, 'mk', 'Да го даде целосното име'),
  ('dde00eb5-4062-5904-98f9-4cf6892bf3cf'::uuid, 'sq', 'Të japë emrin e një shoku'),
  ('dde00eb5-4062-5904-98f9-4cf6892bf3cf'::uuid, 'en', 'To give the name of a friend'),
  ('dde00eb5-4062-5904-98f9-4cf6892bf3cf'::uuid, 'mk', 'Да го даде името на еден пријател'),
  ('99c11aac-468d-54c7-9ade-acb7228bc2a4'::uuid, 'sq', 'Të mos përgjigjet fare'),
  ('99c11aac-468d-54c7-9ade-acb7228bc2a4'::uuid, 'en', 'To not answer at all'),
  ('99c11aac-468d-54c7-9ade-acb7228bc2a4'::uuid, 'mk', 'Да не одговара воопшто'),
  ('c153d0e1-ea2a-54ad-8307-46da237f76ac'::uuid, 'sq', 'Të thonë se nuk njeh askënd'),
  ('c153d0e1-ea2a-54ad-8307-46da237f76ac'::uuid, 'en', 'To say that she knows nobody'),
  ('c153d0e1-ea2a-54ad-8307-46da237f76ac'::uuid, 'mk', 'Да вели дека не знае никој'),
  ('3b9f93f4-7f4f-5ea4-b585-f30dc912853b'::uuid, 'sq', 'E saktë'),
  ('3b9f93f4-7f4f-5ea4-b585-f30dc912853b'::uuid, 'en', 'True'),
  ('3b9f93f4-7f4f-5ea4-b585-f30dc912853b'::uuid, 'mk', 'Тачно'),
  ('38d16682-ca19-5019-b2fa-c9f221fe91fc'::uuid, 'sq', 'E pasaktë'),
  ('38d16682-ca19-5019-b2fa-c9f221fe91fc'::uuid, 'en', 'False'),
  ('38d16682-ca19-5019-b2fa-c9f221fe91fc'::uuid, 'mk', 'Неточно'),
  ('1d23a8a6-9b83-5e60-9ca3-7581793f1d84'::uuid, 'sq', 'Emrin e plotë'),
  ('1d23a8a6-9b83-5e60-9ca3-7581793f1d84'::uuid, 'en', 'The full name'),
  ('1d23a8a6-9b83-5e60-9ca3-7581793f1d84'::uuid, 'mk', 'Целосното име'),
  ('18021ada-b77a-56e0-8904-810e36987803'::uuid, 'sq', 'Adresën e shtëpisë'),
  ('18021ada-b77a-56e0-8904-810e36987803'::uuid, 'en', 'The home address'),
  ('18021ada-b77a-56e0-8904-810e36987803'::uuid, 'mk', 'Адресата на куќата'),
  ('b9c57d0c-8226-5383-a6ff-8fdc693840a6'::uuid, 'sq', 'Video ose audio nga vetja'),
  ('b9c57d0c-8226-5383-a6ff-8fdc693840a6'::uuid, 'en', 'A video or a voice message from herself'),
  ('b9c57d0c-8226-5383-a6ff-8fdc693840a6'::uuid, 'mk', 'Видео или аудио порака од самата себе'),
  ('1814015f-1465-5e16-b952-d20aea4c733b'::uuid, 'sq', 'Përgjigjen jo, faleminderit'),
  ('1814015f-1465-5e16-b952-d20aea4c733b'::uuid, 'en', 'The answer: no, thank you'),
  ('1814015f-1465-5e16-b952-d20aea4c733b'::uuid, 'mk', 'Одговорот: не, благодарам'),
  ('69e2518b-fd87-55c9-9b19-1e54a0503589'::uuid, 'sq', 'Të akuzojë fëmijën përse ka përgjigjur'),
  ('69e2518b-fd87-55c9-9b19-1e54a0503589'::uuid, 'en', 'To blame the child for having answered'),
  ('69e2518b-fd87-55c9-9b19-1e54a0503589'::uuid, 'mk', 'Да го обвини детето зошто одговорило'),
  ('c5976cea-c7be-53ab-86b0-51ddd6aa4336'::uuid, 'sq', 'Të thotë se kjo është e panjohur dhe ta bllokojë llogarinë'),
  ('c5976cea-c7be-53ab-86b0-51ddd6aa4336'::uuid, 'en', 'To say that this is unknown and to block the account'),
  ('c5976cea-c7be-53ab-86b0-51ddd6aa4336'::uuid, 'mk', 'Да вели дека ова е непознато и да ја блокира сметката'),
  ('9bf9b0cc-45eb-52ce-9890-e36d3f1af2d3'::uuid, 'sq', 'Të kërkojë nga fëmija emrin e plotë për kontroll'),
  ('9bf9b0cc-45eb-52ce-9890-e36d3f1af2d3'::uuid, 'en', 'To ask the child for her full name to check'),
  ('9bf9b0cc-45eb-52ce-9890-e36d3f1af2d3'::uuid, 'mk', 'Да го побара од детето целосното име за проверка'),
  ('5e5466fd-9386-52e6-bebf-9928b7db3344'::uuid, 'sq', 'Të thotë fëmijës ta fshijë mesazhin dhe të mos i thonë askujt'),
  ('5e5466fd-9386-52e6-bebf-9928b7db3344'::uuid, 'en', 'To tell the child to delete the message and tell nobody'),
  ('5e5466fd-9386-52e6-bebf-9928b7db3344'::uuid, 'mk', 'Да му каже на детето да ја избрише пораката и на никого да не кажува'),
  ('512d2410-5dc4-5811-a578-b3511074cf8d'::uuid, 'sq', 'T''i thotë ku banon, sepse është shoqe e klasës'),
  ('512d2410-5dc4-5811-a578-b3511074cf8d'::uuid, 'en', 'To tell where she lives, because it is a classmate'),
  ('512d2410-5dc4-5811-a578-b3511074cf8d'::uuid, 'mk', 'Да му каже каде живее, бидејќи е другарка од часот'),
  ('58a70059-752e-57b0-bc4c-758b06d28aac'::uuid, 'sq', 'Të mos thotë ku banon, të heqë foton ose ta bëjë përsëri dhe ta tregojë prindit'),
  ('58a70059-752e-57b0-bc4c-758b06d28aac'::uuid, 'en', 'To not say where she lives, to remove the photo or make a new one, and to show it to a parent'),
  ('58a70059-752e-57b0-bc4c-758b06d28aac'::uuid, 'mk', 'Да не вели каде живее, да ја отстрани фотографијата или да направи нова и да ја покаже на родителот'),
  ('f368675d-6b1a-5419-8c58-e692fa81d332'::uuid, 'sq', 'Të thotë vetëm qytetin'),
  ('f368675d-6b1a-5419-8c58-e692fa81d332'::uuid, 'en', 'To say only the city'),
  ('f368675d-6b1a-5419-8c58-e692fa81d332'::uuid, 'mk', 'Да каже само градот'),
  ('620d7a03-71e0-55cc-83a6-3d7580375d8b'::uuid, 'sq', 'Të kërkojë në internet ku është shtëpia'),
  ('620d7a03-71e0-55cc-83a6-3d7580375d8b'::uuid, 'en', 'To search online where the house is'),
  ('620d7a03-71e0-55cc-83a6-3d7580375d8b'::uuid, 'mk', 'Да пребара на интернет каде е куќата'),
  ('3d871e4e-79f6-5fb5-8543-02ff7141ded4'::uuid, 'sq', 'Në çdo faqe ku e kërkon'),
  ('3d871e4e-79f6-5fb5-8543-02ff7141ded4'::uuid, 'en', 'On every page that asks for it'),
  ('3d871e4e-79f6-5fb5-8543-02ff7141ded4'::uuid, 'mk', 'На секоја страница што го бара'),
  ('5e93b060-fd8c-50f8-9448-2dd61554ac8f'::uuid, 'sq', 'Vetëm aty ku emri është i nevojshëm, si te personazhi i lojës'),
  ('5e93b060-fd8c-50f8-9448-2dd61554ac8f'::uuid, 'en', 'Only where the name is needed, like for a game character'),
  ('5e93b060-fd8c-50f8-9448-2dd61554ac8f'::uuid, 'mk', 'Само таму каде што името е потребно, како за ликот во играта'),
  ('07233f33-2402-5789-a1b1-361405775072'::uuid, 'sq', 'Në mesazhet që i dërgon shoqeve'),
  ('07233f33-2402-5789-a1b1-361405775072'::uuid, 'en', 'In the messages she sends to friends'),
  ('07233f33-2402-5789-a1b1-361405775072'::uuid, 'mk', 'Во пораките што ги испраќа на пријателите'),
  ('2331752d-dd2b-57d9-a77c-aad8732199f2'::uuid, 'sq', 'Në çdo profil që hap në internet'),
  ('2331752d-dd2b-57d9-a77c-aad8732199f2'::uuid, 'en', 'On every profile she opens online'),
  ('2331752d-dd2b-57d9-a77c-aad8732199f2'::uuid, 'mk', 'На секој профил што го отвора онлајн'),
  ('e1597071-398f-5d30-b07a-9ae18407d364'::uuid, 'sq', 'E saktë'),
  ('e1597071-398f-5d30-b07a-9ae18407d364'::uuid, 'en', 'True'),
  ('e1597071-398f-5d30-b07a-9ae18407d364'::uuid, 'mk', 'Тачно'),
  ('e9be7542-2350-582e-9c8e-e734b391213c'::uuid, 'sq', 'E pasaktë'),
  ('e9be7542-2350-582e-9c8e-e734b391213c'::uuid, 'en', 'False'),
  ('e9be7542-2350-582e-9c8e-e734b391213c'::uuid, 'mk', 'Неточно'),
  ('a8cade65-47ce-5864-9de7-28ff87e5174a'::uuid, 'sq', 'Emri i plotë'),
  ('a8cade65-47ce-5864-9de7-28ff87e5174a'::uuid, 'en', 'The full name'),
  ('a8cade65-47ce-5864-9de7-28ff87e5174a'::uuid, 'mk', 'Целосното име'),
  ('f6303f33-6ae2-5f79-8332-b1b724608ceb'::uuid, 'sq', 'Adresa e shtëpisë'),
  ('f6303f33-6ae2-5f79-8332-b1b724608ceb'::uuid, 'en', 'The home address'),
  ('f6303f33-6ae2-5f79-8332-b1b724608ceb'::uuid, 'mk', 'Адресата на куќата'),
  ('97a5a057-56c2-5488-8d96-acbee0fe7e8d'::uuid, 'sq', 'Shkolla ku shkon'),
  ('97a5a057-56c2-5488-8d96-acbee0fe7e8d'::uuid, 'en', 'The school she goes to'),
  ('97a5a057-56c2-5488-8d96-acbee0fe7e8d'::uuid, 'mk', 'Училиштето во кое оди'),
  ('30e7c19a-9dc1-5a31-b582-648fbff56b48'::uuid, 'sq', 'Zëri i autobusit në sfond të fotos'),
  ('30e7c19a-9dc1-5a31-b582-648fbff56b48'::uuid, 'en', 'The sound of a bus in the background of a photo'),
  ('30e7c19a-9dc1-5a31-b582-648fbff56b48'::uuid, 'mk', 'Звукот на автобусот во позадината на фотографијата'),
  ('f5b434f6-de9d-57ee-b6b9-7e3bc54c9da5'::uuid, 'sq', 'Të shkruhet emri, sepse faqja e kërkon'),
  ('f5b434f6-de9d-57ee-b6b9-7e3bc54c9da5'::uuid, 'en', 'To write the name, because the page asks for it'),
  ('f5b434f6-de9d-57ee-b6b9-7e3bc54c9da5'::uuid, 'mk', 'Да се запише името, бидејќи страницата го бара'),
  ('159a479d-3776-5e3c-a06f-dce257a0f0df'::uuid, 'sq', 'Të mos plotësohet, sepse fëmija nuk ka nevojë për të'),
  ('159a479d-3776-5e3c-a06f-dce257a0f0df'::uuid, 'en', 'To leave it empty, because the child does not need it'),
  ('159a479d-3776-5e3c-a06f-dce257a0f0df'::uuid, 'mk', 'Да се остави празно, бидејќи детето не го има потреба'),
  ('683e7133-6cfe-5ecc-a051-491ebd1e4f8d'::uuid, 'sq', 'Të shkruhet vetëm fillimi i emrit'),
  ('683e7133-6cfe-5ecc-a051-491ebd1e4f8d'::uuid, 'en', 'To write only the first part of the name'),
  ('683e7133-6cfe-5ecc-a051-491ebd1e4f8d'::uuid, 'mk', 'Да се запише само почетокот на името'),
  ('0646509f-a16f-552c-b7e5-b98570e84d11'::uuid, 'sq', 'Të pyetet prindi më vonë'),
  ('0646509f-a16f-552c-b7e5-b98570e84d11'::uuid, 'en', 'To ask the parent later'),
  ('0646509f-a16f-552c-b7e5-b98570e84d11'::uuid, 'mk', 'Да се праша родителот подоцна'),
  ('b8734426-fd59-5c1d-b359-f1da6fa2cdfe'::uuid, 'sq', 'Të fshihet nga prindi, sepse është e turpshme'),
  ('b8734426-fd59-5c1d-b359-f1da6fa2cdfe'::uuid, 'en', 'To hide it from the parent, because it is shameful'),
  ('b8734426-fd59-5c1d-b359-f1da6fa2cdfe'::uuid, 'mk', 'Да се скрие од родителот, бидејќи е срамно'),
  ('6a8ba7cf-baa6-5437-af24-48a10b878c35'::uuid, 'sq', 'T''i thuhet menjëherë prindit, të ndryshohet fjalëkalimi dhe të kontrollohen llogaritë e tjera'),
  ('6a8ba7cf-baa6-5437-af24-48a10b878c35'::uuid, 'en', 'To tell the parent at once, to change the password and to check the other accounts'),
  ('6a8ba7cf-baa6-5437-af24-48a10b878c35'::uuid, 'mk', 'Веднаш да му се каже на родителот, да се смени лозинката и да се проверат другите сметки'),
  ('e9668a3d-ffd3-5659-9688-58c5eb513f54'::uuid, 'sq', 'Të mos thuhet askush, sepse fjalëkalimi del vetë'),
  ('e9668a3d-ffd3-5659-9688-58c5eb513f54'::uuid, 'en', 'To tell nobody, because the password leaks by itself'),
  ('e9668a3d-ffd3-5659-9688-58c5eb513f54'::uuid, 'mk', 'Да не му се каже на никому, бидејќи лозинката сама излегува'),
  ('24bc15c9-0c1e-5149-9b02-bbd7c4d05de1'::uuid, 'sq', 'Të provohet të hyhet edhe një herë për të parë nëse funksionon'),
  ('24bc15c9-0c1e-5149-9b02-bbd7c4d05de1'::uuid, 'en', 'To try to enter once more to see if it works'),
  ('24bc15c9-0c1e-5149-9b02-bbd7c4d05de1'::uuid, 'mk', 'Да се обиде да се влезе уште еднаш за да види дали работи'),
  ('416230fb-964e-54ee-8961-86c100125b20'::uuid, 'sq', 'Sepse kështu fjalëkalimi del më shpejt nga kujtesa'),
  ('416230fb-964e-54ee-8961-86c100125b20'::uuid, 'en', 'Because this way the password leaves the memory faster'),
  ('416230fb-964e-54ee-8961-86c100125b20'::uuid, 'mk', 'Бидејќи тако лозинката порано се заборавува'),
  ('3005fbef-d99a-581c-85b8-d73bbb478841'::uuid, 'sq', 'Sepse nëse një fjalëkalim del, ai hap vetëm një llogari'),
  ('3005fbef-d99a-581c-85b8-d73bbb478841'::uuid, 'en', 'Because if one password leaks, it opens only one account'),
  ('3005fbef-d99a-581c-85b8-d73bbb478841'::uuid, 'mk', 'Бидејќи ако една лозинка излезе, таа отвора само една сметка'),
  ('c7a12891-abdc-559a-b59f-7026f42a337f'::uuid, 'sq', 'Sepse çdo llogari kërkon emër të ndryshëm'),
  ('c7a12891-abdc-559a-b59f-7026f42a337f'::uuid, 'en', 'Because every account asks for a different name'),
  ('c7a12891-abdc-559a-b59f-7026f42a337f'::uuid, 'mk', 'Бидејќи секоја сметка бара друго име'),
  ('f10501b3-88ee-52c9-a94b-00b8b4c4e0ef'::uuid, 'sq', 'Sepse fjalëkalimet e ndryshme dukan më bukur'),
  ('f10501b3-88ee-52c9-a94b-00b8b4c4e0ef'::uuid, 'en', 'Because different passwords look nicer'),
  ('f10501b3-88ee-52c9-a94b-00b8b4c4e0ef'::uuid, 'mk', 'Бидејќи различните лозинки изгледаат поубаво'),
  ('39a8618b-a16f-5dbe-8735-8b0f5d319b9f'::uuid, 'sq', 'E saktë'),
  ('39a8618b-a16f-5dbe-8735-8b0f5d319b9f'::uuid, 'en', 'True'),
  ('39a8618b-a16f-5dbe-8735-8b0f5d319b9f'::uuid, 'mk', 'Тачно'),
  ('e5c823fe-573f-5957-aa9d-46d88f073e6b'::uuid, 'sq', 'E pasaktë'),
  ('e5c823fe-573f-5957-aa9d-46d88f073e6b'::uuid, 'en', 'False'),
  ('e5c823fe-573f-5957-aa9d-46d88f073e6b'::uuid, 'mk', 'Неточно'),
  ('f2364679-151d-525c-bf9d-b3f04fec0c48'::uuid, 'sq', 'Gabime në shkronja'),
  ('f2364679-151d-525c-bf9d-b3f04fec0c48'::uuid, 'en', 'Spelling mistakes'),
  ('f2364679-151d-525c-bf9d-b3f04fec0c48'::uuid, 'mk', 'Грешки во буквите'),
  ('98f11890-15ab-5b1d-b5d5-df52d67de3a9'::uuid, 'sq', 'Fjalë që nuk thonë asgjë'),
  ('98f11890-15ab-5b1d-b5d5-df52d67de3a9'::uuid, 'en', 'Words that mean nothing'),
  ('98f11890-15ab-5b1d-b5d5-df52d67de3a9'::uuid, 'mk', 'Зборови што не значат ништо'),
  ('6336553d-76b4-5e1b-a83d-39963a267b2d'::uuid, 'sq', 'Adresë që nuk është ajo që pritej'),
  ('6336553d-76b4-5e1b-a83d-39963a267b2d'::uuid, 'en', 'An address that is not the expected one'),
  ('6336553d-76b4-5e1b-a83d-39963a267b2d'::uuid, 'mk', 'Адреса што не е онаа што се очекуваше'),
  ('cd0da81e-057b-5ac0-8d98-149e0da8c736'::uuid, 'sq', 'Një ngjyrë që prindit i pëlqen'),
  ('cd0da81e-057b-5ac0-8d98-149e0da8c736'::uuid, 'en', 'A colour the parent likes'),
  ('cd0da81e-057b-5ac0-8d98-149e0da8c736'::uuid, 'mk', 'Боја што му се допаѓа на родителот'),
  ('50ca54c6-553c-5994-a220-8c10beaa6b13'::uuid, 'sq', 'Një fjalë e vetme'),
  ('50ca54c6-553c-5994-a220-8c10beaa6b13'::uuid, 'en', 'One single word'),
  ('50ca54c6-553c-5994-a220-8c10beaa6b13'::uuid, 'mk', 'Еден збор'),
  ('e700d629-fcbf-5fe2-ae1c-124281519954'::uuid, 'sq', 'Katër fjalë të pashkakushme'),
  ('e700d629-fcbf-5fe2-ae1c-124281519954'::uuid, 'en', 'Four random words'),
  ('e700d629-fcbf-5fe2-ae1c-124281519954'::uuid, 'mk', 'Четири случајни зборови'),
  ('ee64368c-0d6a-5853-81cf-0bdad107f448'::uuid, 'sq', 'Emri i shkollës dhe viti'),
  ('ee64368c-0d6a-5853-81cf-0bdad107f448'::uuid, 'en', 'The school name and the year'),
  ('ee64368c-0d6a-5853-81cf-0bdad107f448'::uuid, 'mk', 'Името на училиштето и годината'),
  ('109b4684-c124-581a-a4f2-3f9111f402b1'::uuid, 'sq', 'Sa më shumë shkronja, aq më sigurt'),
  ('109b4684-c124-581a-a4f2-3f9111f402b1'::uuid, 'en', 'The more letters, the safer'),
  ('109b4684-c124-581a-a4f2-3f9111f402b1'::uuid, 'mk', 'Колку повеќе букви, толку посигурно'),
  ('5e2dc1da-9780-5936-89cb-b03831c34daf'::uuid, 'sq', 'Të fshihet edhe më tepër dhe të mos thotë asgjë'),
  ('5e2dc1da-9780-5936-89cb-b03831c34daf'::uuid, 'en', 'To hide even more and to say nothing at all'),
  ('5e2dc1da-9780-5936-89cb-b03831c34daf'::uuid, 'mk', 'Да се скрие уште повеќе и да не кажува ништо'),
  ('432b035f-f618-551e-9910-5c515a284a52'::uuid, 'sq', 'T''i thotë prindit çfarë bën në internet dhe të dalë bashkë me të në një rregull të ri'),
  ('432b035f-f618-551e-9910-5c515a284a52'::uuid, 'en', 'To tell the parent what he does online and to agree a new rule together'),
  ('432b035f-f618-551e-9910-5c515a284a52'::uuid, 'mk', 'Да му каже на родителот што прави онлајн и заедно да договорат ново правило'),
  ('6b7554c2-f57a-5396-9a17-90310647f41a'::uuid, 'sq', 'Të thotë se telefoni është i shkollës'),
  ('6b7554c2-f57a-5396-9a17-90310647f41a'::uuid, 'en', 'To say that the phone belongs to the school'),
  ('6b7554c2-f57a-5396-9a17-90310647f41a'::uuid, 'mk', 'Да каже дека телефонот е на училиштето'),
  ('77f82ad5-5519-56fa-9378-f658859d3da3'::uuid, 'sq', 'Të kërkojë nga shoku ta mbajë telefonin'),
  ('77f82ad5-5519-56fa-9378-f658859d3da3'::uuid, 'en', 'To ask the friend to keep the phone for him'),
  ('77f82ad5-5519-56fa-9378-f658859d3da3'::uuid, 'mk', 'Да го бара од пријателот да го чува телефонот'),
  ('4bba6ba0-343f-594a-b4e6-c86d427d4d44'::uuid, 'sq', 'Kjo më mërzit'),
  ('4bba6ba0-343f-594a-b4e6-c86d427d4d44'::uuid, 'en', 'This makes me upset'),
  ('4bba6ba0-343f-594a-b4e6-c86d427d4d44'::uuid, 'mk', 'Ова ми се меси'),
  ('37eef0c1-64c6-5c06-ab51-3f5479a74989'::uuid, 'sq', 'Nuk dua të them'),
  ('37eef0c1-64c6-5c06-ab51-3f5479a74989'::uuid, 'en', 'I do not want to say'),
  ('37eef0c1-64c6-5c06-ab51-3f5479a74989'::uuid, 'mk', 'Не сакам да кажам'),
  ('556772b2-5165-5a84-b0f6-6dab752dbf49'::uuid, 'sq', 'Po, bëj vetë'),
  ('556772b2-5165-5a84-b0f6-6dab752dbf49'::uuid, 'en', 'Yes, do it yourself'),
  ('556772b2-5165-5a84-b0f6-6dab752dbf49'::uuid, 'mk', 'Да, направи сам'),
  ('f50fde2a-8d03-5f1f-903c-2ec8f3d1e274'::uuid, 'sq', 'Diçka nuk ndodhi'),
  ('f50fde2a-8d03-5f1f-903c-2ec8f3d1e274'::uuid, 'en', 'Nothing happened'),
  ('f50fde2a-8d03-5f1f-903c-2ec8f3d1e274'::uuid, 'mk', 'Ништо не се случи'),
  ('f8653a3c-c343-5794-93a7-8aac4c72d23c'::uuid, 'sq', 'E saktë'),
  ('f8653a3c-c343-5794-93a7-8aac4c72d23c'::uuid, 'en', 'True'),
  ('f8653a3c-c343-5794-93a7-8aac4c72d23c'::uuid, 'mk', 'Тачно'),
  ('98d4e1e5-19a1-5cd0-8c2e-9ea72426e7e0'::uuid, 'sq', 'E pasaktë'),
  ('98d4e1e5-19a1-5cd0-8c2e-9ea72426e7e0'::uuid, 'en', 'False'),
  ('98d4e1e5-19a1-5cd0-8c2e-9ea72426e7e0'::uuid, 'mk', 'Неточно'),
  ('d197d66a-1d69-5794-ab97-40698e7ef75f'::uuid, 'sq', 'Kjo më mërzit'),
  ('d197d66a-1d69-5794-ab97-40698e7ef75f'::uuid, 'en', 'This makes me upset'),
  ('d197d66a-1d69-5794-ab97-40698e7ef75f'::uuid, 'mk', 'Ова ми се меси'),
  ('29105054-d1cc-532f-aa91-f4354202a7db'::uuid, 'sq', 'Jo, s''e dua'),
  ('29105054-d1cc-532f-aa91-f4354202a7db'::uuid, 'en', 'No, I do not want to'),
  ('29105054-d1cc-532f-aa91-f4354202a7db'::uuid, 'mk', 'Не, не сакам'),
  ('2b68309b-9324-5729-bab0-9077e261c4ce'::uuid, 'sq', 'Mërzitë ta bëj vetëm'),
  ('2b68309b-9324-5729-bab0-9077e261c4ce'::uuid, 'en', 'I do not like it, I want to do it myself'),
  ('2b68309b-9324-5729-bab0-9077e261c4ce'::uuid, 'mk', 'Не ми се допаѓа, сакам да го направам сама'),
  ('133edd03-fd01-5ae7-a08f-dfd749a8ba5d'::uuid, 'sq', 'Askush nuk ka të drejtë të më thotë çfarë të bëj'),
  ('133edd03-fd01-5ae7-a08f-dfd749a8ba5d'::uuid, 'en', 'Nobody has the right to tell me what to do'),
  ('133edd03-fd01-5ae7-a08f-dfd749a8ba5d'::uuid, 'mk', 'Никој нема право да ми каже што да правам'),
  ('23f70f86-94fb-5014-a14b-b1e3d85e55f8'::uuid, 'sq', 'Ndryshohet bashkë me prindin, me fjalë të qarta'),
  ('23f70f86-94fb-5014-a14b-b1e3d85e55f8'::uuid, 'en', 'It is changed together with the parent, with clear words'),
  ('23f70f86-94fb-5014-a14b-b1e3d85e55f8'::uuid, 'mk', 'Се менува заедно со родителот, со јасни зборови'),
  ('e83ba584-1cd3-552a-8d7c-66df24e7607c'::uuid, 'sq', 'Prindi e ndryshon vetëm, pa i thënë fëmijës'),
  ('e83ba584-1cd3-552a-8d7c-66df24e7607c'::uuid, 'en', 'The parent changes it alone, without telling the child'),
  ('e83ba584-1cd3-552a-8d7c-66df24e7607c'::uuid, 'mk', 'Родителот го менува сам, без да му каже на детето'),
  ('670741e1-3bc3-56bc-b116-af15bb7e737d'::uuid, 'sq', 'Fëmija e ndryshon vetëm'),
  ('670741e1-3bc3-56bc-b116-af15bb7e737d'::uuid, 'en', 'The child changes it alone'),
  ('670741e1-3bc3-56bc-b116-af15bb7e737d'::uuid, 'mk', 'Детето го менува само'),
  ('56baddad-8fc3-5aae-bee8-5c748200b659'::uuid, 'sq', 'Rregullat nuk ndryshohen kurrë'),
  ('56baddad-8fc3-5aae-bee8-5c748200b659'::uuid, 'en', 'Rules never change'),
  ('56baddad-8fc3-5aae-bee8-5c748200b659'::uuid, 'mk', 'Правилата никогаш не се менуваат'),
  ('371dd0bf-739e-5c62-9b75-3c9a9fd45d49'::uuid, 'sq', 'Të mos i thotë mësuesit dhe ta fshijë mesazhin vetë'),
  ('371dd0bf-739e-5c62-9b75-3c9a9fd45d49'::uuid, 'en', 'To not tell the teacher and to delete the message alone'),
  ('371dd0bf-739e-5c62-9b75-3c9a9fd45d49'::uuid, 'mk', 'Да не му каже на наставникот и сам да ја избрише пораката'),
  ('8353b120-0a66-54bd-894e-51cfb4fba67b'::uuid, 'sq', 'Të lërë mesazhin siç është, të mos hapë lidhjen dhe të thotë menjëherë prindit'),
  ('8353b120-0a66-54bd-894e-51cfb4fba67b'::uuid, 'en', 'To leave the message as it is, to not open the link and to tell the parent at once'),
  ('8353b120-0a66-54bd-894e-51cfb4fba67b'::uuid, 'mk', 'Да ја остави пораката како што е, да не го отвори линкот и веднаш да му каже на родителот'),
  ('6df863ef-d4a1-5a1a-bd99-90c833dc0611'::uuid, 'sq', 'Të hapë lidhjen vetëm për të parë çfarë është'),
  ('6df863ef-d4a1-5a1a-bd99-90c833dc0611'::uuid, 'en', 'To open the link just to see what it is'),
  ('6df863ef-d4a1-5a1a-bd99-90c833dc0611'::uuid, 'mk', 'Да го отвори линкот само за да види што е'),
  ('f61a6f74-9711-5312-b9c6-85050bdc118f'::uuid, 'sq', 'Të kërkojë nga shokët ta hapin ata'),
  ('f61a6f74-9711-5312-b9c6-85050bdc118f'::uuid, 'en', 'To ask the classmates to open it'),
  ('f61a6f74-9711-5312-b9c6-85050bdc118f'::uuid, 'mk', 'Да побара од соучениците да го отворат тие'),
  ('03934606-b778-524c-9e6a-04a372ee904a'::uuid, 'sq', 'Çdo nxënës i klasës'),
  ('03934606-b778-524c-9e6a-04a372ee904a'::uuid, 'en', 'Every student in the class'),
  ('03934606-b778-524c-9e6a-04a372ee904a'::uuid, 'mk', 'Секој ученик во одделението'),
  ('163da444-1ca8-5fad-a062-257838ccdd81'::uuid, 'sq', 'Mësuesi'),
  ('163da444-1ca8-5fad-a062-257838ccdd81'::uuid, 'en', 'The teacher'),
  ('163da444-1ca8-5fad-a062-257838ccdd81'::uuid, 'mk', 'Наставникот'),
  ('ba14f78c-414b-50c1-9603-33149993303a'::uuid, 'sq', 'Vetëm administratori i shkollës'),
  ('ba14f78c-414b-50c1-9603-33149993303a'::uuid, 'en', 'Only the school administrator'),
  ('ba14f78c-414b-50c1-9603-33149993303a'::uuid, 'mk', 'Само администраторот на училиштето'),
  ('ec7ce899-ba86-5746-93db-f8f3f93f99ba'::uuid, 'sq', 'Vetëm fëmija, nga mendja'),
  ('ec7ce899-ba86-5746-93db-f8f3f93f99ba'::uuid, 'en', 'Only the child, from memory'),
  ('ec7ce899-ba86-5746-93db-f8f3f93f99ba'::uuid, 'mk', 'Само детето, од паметта'),
  ('6e6ab8ed-c921-5e94-994e-15bf7290152b'::uuid, 'sq', 'E saktë'),
  ('6e6ab8ed-c921-5e94-994e-15bf7290152b'::uuid, 'en', 'True'),
  ('6e6ab8ed-c921-5e94-994e-15bf7290152b'::uuid, 'mk', 'Тачно'),
  ('46aa30b7-d997-5362-a1b5-76b60443bb3b'::uuid, 'sq', 'E pasaktë'),
  ('46aa30b7-d997-5362-a1b5-76b60443bb3b'::uuid, 'en', 'False'),
  ('46aa30b7-d997-5362-a1b5-76b60443bb3b'::uuid, 'mk', 'Неточно'),
  ('489a6bdc-239d-57e4-9824-f43ed8c5827e'::uuid, 'sq', 'Të mos hapë lidhjen'),
  ('489a6bdc-239d-57e4-9824-f43ed8c5827e'::uuid, 'en', 'To not open the link'),
  ('489a6bdc-239d-57e4-9824-f43ed8c5827e'::uuid, 'mk', 'Да не го отвори линкот'),
  ('1ea24e33-114c-51fc-8c9a-28cb6216d4cd'::uuid, 'sq', 'Të thotë menjëherë mësuesit'),
  ('1ea24e33-114c-51fc-8c9a-28cb6216d4cd'::uuid, 'en', 'To tell the teacher at once'),
  ('1ea24e33-114c-51fc-8c9a-28cb6216d4cd'::uuid, 'mk', 'Веднаш да му каже на наставникот'),
  ('d4c4c6dd-37f8-57c8-be61-1dea6536cd91'::uuid, 'sq', 'Të mos i përgjigjet mesazhit'),
  ('d4c4c6dd-37f8-57c8-be61-1dea6536cd91'::uuid, 'en', 'To not answer the message'),
  ('d4c4c6dd-37f8-57c8-be61-1dea6536cd91'::uuid, 'mk', 'Да не одговара на пораката'),
  ('85825d2e-2f7a-5894-b234-989647ba035d'::uuid, 'sq', 'Të përgjigjet me emrin e plotë'),
  ('85825d2e-2f7a-5894-b234-989647ba035d'::uuid, 'en', 'To answer with the full name'),
  ('85825d2e-2f7a-5894-b234-989647ba035d'::uuid, 'mk', 'Да одговори со целосното име'),
  ('719d11e8-bbd2-597d-b925-69ebd80589ca'::uuid, 'sq', 'Prindit të nxënësit'),
  ('719d11e8-bbd2-597d-b925-69ebd80589ca'::uuid, 'en', 'The parent of the student'),
  ('719d11e8-bbd2-597d-b925-69ebd80589ca'::uuid, 'mk', 'Родителот на ученикот'),
  ('7d2205d6-36e2-5922-926f-d3d69d72a1dc'::uuid, 'sq', 'Askujt, sepse është punë e shkollës'),
  ('7d2205d6-36e2-5922-926f-d3d69d72a1dc'::uuid, 'en', 'Nobody, because it is the business of the school'),
  ('7d2205d6-36e2-5922-926f-d3d69d72a1dc'::uuid, 'mk', 'На никому, бидејќи тоа е работа на училиштето'),
  ('582a32ca-760d-5224-9a9d-65975df86ca9'::uuid, 'sq', 'Vetëm policisë'),
  ('582a32ca-760d-5224-9a9d-65975df86ca9'::uuid, 'en', 'Only to the police'),
  ('582a32ca-760d-5224-9a9d-65975df86ca9'::uuid, 'mk', 'Само на полицијата'),
  ('237a721d-aa50-5f9d-be1d-40081be46fee'::uuid, 'sq', 'Në grupin e klasës'),
  ('237a721d-aa50-5f9d-be1d-40081be46fee'::uuid, 'en', 'To the whole class group'),
  ('237a721d-aa50-5f9d-be1d-40081be46fee'::uuid, 'mk', 'На целото одделение'),
  ('796760fd-85e1-5513-8077-eae8edb5d948'::uuid, 'sq', 'Të paguajë një herë vetëm me paratë e shkollës'),
  ('796760fd-85e1-5513-8077-eae8edb5d948'::uuid, 'en', 'To pay once with the school money'),
  ('796760fd-85e1-5513-8077-eae8edb5d948'::uuid, 'mk', 'Да плати еднаш со парите од училиштето'),
  ('c23364cb-5feb-5399-af5b-0cfe37a651e9'::uuid, 'sq', 'Të paguajë vetëm një euro'),
  ('c23364cb-5feb-5399-af5b-0cfe37a651e9'::uuid, 'en', 'To pay only one euro'),
  ('c23364cb-5feb-5399-af5b-0cfe37a651e9'::uuid, 'mk', 'Да плати само еден евра'),
  ('ca1da77f-2ba7-511b-a4de-c3cd8449a238'::uuid, 'sq', 'Të mos paguajë, të mbyllë mesazhin dhe të thotë prindit ose mësuesit'),
  ('ca1da77f-2ba7-511b-a4de-c3cd8449a238'::uuid, 'en', 'To not pay, to close the message and to tell a parent or the teacher'),
  ('ca1da77f-2ba7-511b-a4de-c3cd8449a238'::uuid, 'mk', 'Да не плати, да ја затвори пораката и да му каже на родител или на наставник'),
  ('5e45a6b8-2caf-5f90-91ae-3398b7f168e1'::uuid, 'sq', 'Të kërkojë nga shoku ta paguajë për të'),
  ('5e45a6b8-2caf-5f90-91ae-3398b7f168e1'::uuid, 'en', 'To ask the friend to pay for her'),
  ('5e45a6b8-2caf-5f90-91ae-3398b7f168e1'::uuid, 'mk', 'Да побара од пријателот да плати за неа'),
  ('44504905-ba40-5b13-8982-78fbdd016d30'::uuid, 'sq', 'Bën blerje me para të vërteta'),
  ('44504905-ba40-5b13-8982-78fbdd016d30'::uuid, 'en', 'It makes purchases with real money'),
  ('44504905-ba40-5b13-8982-78fbdd016d30'::uuid, 'mk', 'Прави купувања со вистински пари'),
  ('54cbb034-23ca-52f4-a6ba-a109fe44c541'::uuid, 'sq', 'Nuk blen gjë në botën reale'),
  ('54cbb034-23ca-52f4-a6ba-a109fe44c541'::uuid, 'en', 'It buys nothing in the real world'),
  ('54cbb034-23ca-52f4-a6ba-a109fe44c541'::uuid, 'mk', 'Не купува ништо во реалниот свет'),
  ('60e87e06-aaf8-520c-9a50-f4180b42e0c1'::uuid, 'sq', 'Jep një dhuratë që vjen në shtëpi'),
  ('60e87e06-aaf8-520c-9a50-f4180b42e0c1'::uuid, 'en', 'It gives a gift that arrives at home'),
  ('60e87e06-aaf8-520c-9a50-f4180b42e0c1'::uuid, 'mk', 'Дава подарок што доаѓа дома'),
  ('7d050238-6c15-52aa-831b-743dcc629337'::uuid, 'sq', 'E bën fëmijën më të pasur'),
  ('7d050238-6c15-52aa-831b-743dcc629337'::uuid, 'en', 'It makes the child richer'),
  ('7d050238-6c15-52aa-831b-743dcc629337'::uuid, 'mk', 'Го прави детето побогато'),
  ('c52d5c24-0dae-52a6-acf5-80b6b6071653'::uuid, 'sq', 'E saktë'),
  ('c52d5c24-0dae-52a6-acf5-80b6b6071653'::uuid, 'en', 'True'),
  ('c52d5c24-0dae-52a6-acf5-80b6b6071653'::uuid, 'mk', 'Тачно'),
  ('3fef4685-779a-5c35-a051-3deb567afb0b'::uuid, 'sq', 'E pasaktë'),
  ('3fef4685-779a-5c35-a051-3deb567afb0b'::uuid, 'en', 'False'),
  ('3fef4685-779a-5c35-a051-3deb567afb0b'::uuid, 'mk', 'Неточно'),
  ('23ea97e1-3eb2-513b-9fce-155a9012383a'::uuid, 'sq', 'Kush e ka bërë lojën'),
  ('23ea97e1-3eb2-513b-9fce-155a9012383a'::uuid, 'en', 'Who made the game'),
  ('23ea97e1-3eb2-513b-9fce-155a9012383a'::uuid, 'mk', 'Кој ја направил играта'),
  ('3c1df8c2-d4a8-55f2-94a0-97972f64aaa9'::uuid, 'sq', 'Sa vjeç duhet të jesh për të luaj'),
  ('3c1df8c2-d4a8-55f2-94a0-97972f64aaa9'::uuid, 'en', 'How old you must be to play'),
  ('3c1df8c2-d4a8-55f2-94a0-97972f64aaa9'::uuid, 'mk', 'На која возраст се игра'),
  ('56631de2-4f47-5890-abdf-5a5005819c9c'::uuid, 'sq', 'Nëse duhet të paguash para të vërteta'),
  ('56631de2-4f47-5890-abdf-5a5005819c9c'::uuid, 'en', 'Whether real money is needed'),
  ('56631de2-4f47-5890-abdf-5a5005819c9c'::uuid, 'mk', 'Дали се потребни вистински пари'),
  ('3dbbb72d-a28b-5e81-8841-bf7e3e27af26'::uuid, 'sq', 'Sa miq ka në listën e kontakteve'),
  ('3dbbb72d-a28b-5e81-8841-bf7e3e27af26'::uuid, 'en', 'How many friends are in the contact list'),
  ('3dbbb72d-a28b-5e81-8841-bf7e3e27af26'::uuid, 'mk', 'Колку пријатели има во списокот'),
  ('27373d5a-3d6f-587c-a17d-e7d2092e47aa'::uuid, 'sq', 'Po, po pres vetëm një minutë'),
  ('27373d5a-3d6f-587c-a17d-e7d2092e47aa'::uuid, 'en', 'Yes, I only wait one minute'),
  ('27373d5a-3d6f-587c-a17d-e7d2092e47aa'::uuid, 'mk', 'Да, чекам само една минута'),
  ('1309bd80-927f-526d-b18a-8195ba0c0f16'::uuid, 'sq', 'Jam gati, dërgoje lidhjen'),
  ('1309bd80-927f-526d-b18a-8195ba0c0f16'::uuid, 'en', 'I am ready, send the link'),
  ('1309bd80-927f-526d-b18a-8195ba0c0f16'::uuid, 'mk', 'Спремен сум, испрати го линкот'),
  ('dab2cab9-2304-5832-b65b-37b207118704'::uuid, 'sq', 'Sot nuk mundem, luajmë nesër'),
  ('dab2cab9-2304-5832-b65b-37b207118704'::uuid, 'en', 'Not today, we play tomorrow'),
  ('dab2cab9-2304-5832-b65b-37b207118704'::uuid, 'mk', 'Денес не можам, играме утре'),
  ('a40f0d31-5561-54a3-9a30-1aec9609e54a'::uuid, 'sq', 'S''e dua, po luajmë edhe një orë'),
  ('a40f0d31-5561-54a3-9a30-1aec9609e54a'::uuid, 'en', 'I do not want to, but we play one more hour'),
  ('a40f0d31-5561-54a3-9a30-1aec9609e54a'::uuid, 'mk', 'Не сакам, но играме уште еден саат')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ------------------------------------------------------------ exam_questions
insert into public.exam_questions (id, course_id, type, sort_order, points)
select v.id, c.id, v.type, v.sort_order, v.points
from (values
  ('e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, 'single', 1, 10),
  ('ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, 'multi', 2, 10),
  ('d8730393-ba55-5337-a635-e30c52b758c5'::uuid, 'scenario', 3, 10),
  ('d53cd055-5a7c-589d-aed3-2217f4096832'::uuid, 'true_false', 4, 10),
  ('b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, 'single', 5, 10),
  ('fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, 'single', 6, 10),
  ('b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, 'multi', 7, 10),
  ('b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, 'scenario', 8, 10),
  ('2046dc2d-28f4-53ef-8eb2-f2de1faee840'::uuid, 'true_false', 9, 10),
  ('6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, 'single', 10, 10),
  ('754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, 'single', 11, 10),
  ('b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, 'multi', 12, 10),
  ('62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, 'scenario', 13, 10),
  ('d4159e42-2763-5aea-8afc-08a106cc65a2'::uuid, 'true_false', 14, 10),
  ('74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, 'single', 15, 10),
  ('d3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, 'single', 16, 10),
  ('5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, 'multi', 17, 10),
  ('4256b6a4-995f-5446-916b-8a50986311be'::uuid, 'scenario', 18, 10),
  ('dd9a295d-f4d7-5c19-871a-8bb739c7dd5b'::uuid, 'true_false', 19, 10),
  ('04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, 'single', 20, 10)
) as v(id, type, sort_order, points)
cross join (select id from public.courses where slug = 'siguria-kibernetike-femijet-6-10') c
on conflict (id) do update
  set type       = excluded.type,
      sort_order = excluded.sort_order,
      points     = excluded.points;

-- ------------------------------------------------ exam_question_translations
insert into public.exam_question_translations (question_id, lang, prompt, scenario_md, explanation)
select v.question_id, v.lang, v.prompt, v.scenario_md, v.explanation
from (values
  ('e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, 'sq', 'Sipas këtij moduli, fjalëkalimi është para së gjithash:', null, 'Fjalëkalimi është çelësi personal. Ku gjendet: fjalëkalimi është çelësi yt.'),
  ('e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, 'en', 'According to this module, a password is above all:', null, 'The password is a personal key. Find this: the password is your key.'),
  ('e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, 'mk', 'Според овој модул, лозинката е пред сè:', null, 'Лозинката е личен клуч. Каде се наоѓа: делот за лозинката како клуч.'),
  ('ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, 'sq', 'Cili janë tre gjërat që ndodhin me një foto të ndarë online?', null, 'Tri gjërat që ndodhin me foton. Ku gjendet: çfarë ndodh me një foto që ndahet.'),
  ('ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, 'en', 'Which three things happen to a photo shared online?', null, 'The three things that happen to the photo. Find this: what happens to a shared photo.'),
  ('ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, 'mk', 'Кои три работи се случуваат со фотографија што се споделува онлајн?', null, 'Трите работи што се случуваат со фотографијата. Каде се наоѓа: делот за споделената фотографија.'),
  ('d8730393-ba55-5337-a635-e30c52b758c5'::uuid, 'sq', 'Fëmija 9 vjeç bën një llogari të re në një lojë dhe vendos një fjalëkalim që e harron menjëherë. Çfarë duhet bërë?', 'Fëmija ka fjalëkalimin e llogarisë së lojës, por jo të email-it. Prindi e di që email-i është më i rëndësishëm.', 'Ndihmë nga i rritur dhe ndërrim i fjalëkalimit. Ku gjendet: kur e harron fjalëkalimin.'),
  ('d8730393-ba55-5337-a635-e30c52b758c5'::uuid, 'en', 'The 9-year-old makes a new account in a game and sets a password she forgets at once. What should be done?', 'The child has the password of the game account, but not of the email. The parent knows that the email is more important.', 'Help from an adult and a password reset. Find this: when you forget the password.'),
  ('d8730393-ba55-5337-a635-e30c52b758c5'::uuid, 'mk', 'Детето на 9 години создава нова сметка во игра и поставува лозинка што ја заборава веднаш. Што треба да се прави?', 'Детето го има лозинката за игровата сметка, но не и за е-поштата. Родителот знае дека е-поштата е поважна.', 'Помош од возрасен и промена на лозинката. Каде се наоѓа: делот кога се ја заборава лозинката.'),
  ('d53cd055-5a7c-589d-aed3-2217f4096832'::uuid, 'sq', 'Një postim publik mund të shihet edhe nga njerëz që fëmija nuk i njeh.', null, 'Postimi publik shihet nga kushdo. Ku gjendet: kush mund ta shohë.'),
  ('d53cd055-5a7c-589d-aed3-2217f4096832'::uuid, 'en', 'A public post can be seen even by people the child does not know.', null, 'A public post is seen by anyone. Find this: who can see it.'),
  ('d53cd055-5a7c-589d-aed3-2217f4096832'::uuid, 'mk', 'Јавна објава може да ја видат и луѓе што детето не ги зна.', null, 'Јавната објава ја гледаат сите. Каде се наоѓа: делот кој може да ја види.'),
  ('b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, 'sq', 'Cili është rregulli më i thjeshtë për një fëmijë që takon njerëz në internet?', null, 'Rregulli i vetëm për të panjohurit. Ku gjendet: kur një i rritur bën kontakt.'),
  ('b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, 'en', 'What is the simplest rule for a child who meets people online?', null, 'One rule for strangers. Find this: when an adult makes contact.'),
  ('b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, 'mk', 'Кој е наједноставниот правило за дете што се среќава со луѓе на интернет?', null, 'Едно правило за непознатите. Каде се наоѓа: делот кога возрасен се вклучува.'),
  ('fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, 'sq', 'Cili është hapi i parë për të vendosur rregullat e ekranit në familje?', null, 'Rregulli shkruhet bashkë me fëmijën. Ku gjendet: gjumi dhe rregullat e zgjedhura bashkë.'),
  ('fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, 'en', 'What is the first step to set the screen rules in a family?', null, 'The rule is written together with the child. Find this: the sleep and rules chosen together part.'),
  ('fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, 'mk', 'Koј е првиот чекор за поставување на правилата за екранот во семејството?', null, 'Правилото се запишува заедно со детето. Каде се наоѓа: делот за сон и заедно избраните правила.'),
  ('b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, 'sq', 'Çfarë duhet të bëjë fëmija para se të takojë një ''miku'' online?', null, 'Mosha, takimi vetëm dhe prindi. Ku gjendet: rregulli i moshës para takimit.'),
  ('b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, 'en', 'What should the child do before meeting an online ''friend''?', null, 'Age, no meeting alone and the parent. Find this: the age rule before meeting part.'),
  ('b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, 'mk', 'Што треба да стори детето пред да се сретне со „пријател“ онлајн?', null, 'Возраста, без средба сами и родителот. Каде се наоѓа: делот за правилото за возраста пред средбата.'),
  ('b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, 'sq', 'Dikush në lojë i thotë fëmijës se, nëse nuk dërgon një foto, e përjashton nga lojë. Çfarë duhet bërë?', 'Fëmija 9 vjeç ndodhet në një lojë online. Një përfolës i ri kërkon një foto dhe kërcënon se do ta largojë nga lojë.', 'Jo, pa foto, dhe prindi menjëherë. Ku gjendet: kur dikush kërkon foto.'),
  ('b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, 'en', 'Someone in the game tells the child that if she does not send a photo, she will be banned from the game. What should be done?', 'The 9-year-old is inside an online game. A new player asks for a photo and threatens to ban her from the game.', 'No, no photo, and a parent at once. Find this: when someone asks for a photo part.'),
  ('b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, 'mk', 'Некој во играта и вели на детето дека ако не испрати фотографија, ќе биде изгана од играта. Што треба да се прави?', 'Детето на 9 години е во онлајн игра. Нов играч бара фотографија и се заканува дека ќе ја изгани од играта.', 'Не, без фотографија, и веднаш родителот. Каде се наоѓа: делот кога некој бара фотографија.'),
  ('2046dc2d-28f4-53ef-8eb2-f2de1faee840'::uuid, 'sq', 'Fëmija ka faj nëse një i rritur e kërkon për një foto online.', null, 'Fajin e ka i rrituri që e kërkoi. Ku gjendet: çfarë nuk është faj i fëmijës.'),
  ('2046dc2d-28f4-53ef-8eb2-f2de1faee840'::uuid, 'en', 'The child is at fault if a grown-up asks her for a photo online.', null, 'The fault is the grown-up who asked. Find this: what is not the child''s fault part.'),
  ('2046dc2d-28f4-53ef-8eb2-f2de1faee840'::uuid, 'mk', 'Детето е виновно ако возрасен ја побара фотографија онлајн.', null, 'Вината е на возрасниот што го побара. Каде се наоѓа: делот за тоа што не е вина на детето.'),
  ('6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, 'sq', 'Fëmija i thonë prindit se diçka ndodhi online dhe nuk i pëlqeu. Çfarë duhet bërë prindi?', null, 'Dëgjojmë, falënderojmë, ndihmojmë. Ku gjendet: si t''i thuash një të rrituri.'),
  ('6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, 'en', 'The child tells the parent that something happened online and she did not like it. What should the parent do?', null, 'We listen, we thank, we help. Find this: how to tell a trusted adult part.'),
  ('6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, 'mk', 'Детето му кажува на родителот дека нешто се случило онлајн и не му се допаднало. Што треба да прави родителот?', null, 'Слушаме, благодариме, помагаме. Каде се наоѓа: делот како да му кажеш на доверлив возрасен.'),
  ('754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, 'sq', 'Cili është rregulli më i thjeshtë për një llogari të panjohur në internet?', null, 'Rregulli i vetëm vlen për çdo llogari. Ku gjendet: një llogari me foto të huaj.'),
  ('754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, 'en', 'What is the simplest rule for an unknown account online?', null, 'One rule for every account. Find this: the account with a foreign photo.'),
  ('754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, 'mk', 'Кој е наједноставниот правило за непозната сметка онлајн?', null, 'Едно правило важи за секоја сметка. Каде се наоѓа: сметката со туѓа фотографија.'),
  ('b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, 'sq', 'Cilat nga këto nuk duhet t''i japë fëmija askujt?', null, 'Këto tre nuk ndahen me askënd. Ku gjendet: çfarë nuk bën një fëmijë dhe një fjalëkalim për çdo llogari.'),
  ('b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, 'en', 'Which of these must the child not give to anyone?', null, 'These three are not shared with anyone. Find this: what a child does not do and one password for every account.'),
  ('b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, 'mk', 'Кои од овае не смее да му ги даде детето на никој?', null, 'Овие три не се споделуваат со никој. Каде се наоѓа: делот што не прави детето и една лозинка за секоја сметка.'),
  ('62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, 'sq', 'Fëmija ka vendosur të njëjtin fjalëkalim për lojën, për email-in dhe për një faqe ku hyr. Prindin e njofton se dikush i ka thënë fjalëkalimin. Çfarë duhet bërë?', 'Fëmija ka përdorur të njëjtin fjalëkalim në tri vende të ndryshme. Dikush në internet e ka thënë fjalëkalimin e saj dhe prindi e merr vesh.', 'Çdo llogari merr fjalëkalim të ndryshëm. Ku gjendet: një fjalëkalim për çdo llogari.'),
  ('62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, 'en', 'The child used the same password for the game, for the email and for a page where she logs in. The parent is told that someone has said the password. What should be done?', 'The child used the same password in three different places. Someone online has said her password and the parent finds out.', 'Every account gets a different password. Find this: one password for every account.'),
  ('62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, 'mk', 'Детето ја користеше истата лозинка за играта, за имејлот и за страница на која се најавува. Родителот го известува дека некој го изговорил зборот. Што треба да се прави?', 'Детето ја користеше истата лозинка на три различни места. Некој онлајн го изговорил нејзиниот збор и родителот дознава.', 'Секоја сметка добива своја лозинка. Каде се наоѓа: делот за една лозинка за секоја сметка.'),
  ('d4159e42-2763-5aea-8afc-08a106cc65a2'::uuid, 'sq', 'Emri i plotë i fëmijës duhet përdorur kudo ku faqja e kërkon, edhe nëse nuk i duhet.', null, 'Emri i plotë duhet vetëm aty ku është i nevojshëm. Ku gjendet: ku duhet t''i përdorim emrin e plotë.'),
  ('d4159e42-2763-5aea-8afc-08a106cc65a2'::uuid, 'en', 'The child''s full name must be used wherever a page asks for it, even if it is not needed.', null, 'The full name is needed only where it is asked for. Find this: where to use the full name.'),
  ('d4159e42-2763-5aea-8afc-08a106cc65a2'::uuid, 'mk', 'Целосното име на детето треба да се користи секаде каде што го бара страницата, дури и ако не е потребно.', null, 'Целосното име е потребно само таму каде што се бара. Каде се наоѓа: делот каде да го користиме целосното име.'),
  ('74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, 'sq', 'Çfarë duhet të bëjë fëmija kur diçka e bën të ndihet pasigurt?', null, 'Në krizë fëmija thërret një të rritur të besuar. Ku gjendet: ku ndihet në krizë.'),
  ('74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, 'en', 'What should the child do when something makes her feel unsafe?', null, 'In a crisis the child calls a trusted adult. Find this: the part about feeling in danger.'),
  ('74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, 'mk', 'Што треба да прави детето кога нешто ја насочува небезбедно?', null, 'Во криза детето повикува доверлив возрасен. Каде се наоѓа: делот кога се чувствува небезбедно.'),
  ('d3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, 'sq', 'Pse fëmija i tregon prindit çfarë bën në internet?', null, 'Besimi ka rëndësi në të dyja anët. Ku gjendet: t''i tregosh prindit çfarë bën.'),
  ('d3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, 'en', 'Why does the child show the parent what he does online?', null, 'Trust matters on both sides. Find this: showing your parent what you do.'),
  ('d3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, 'mk', 'Зошто детето му покажува на родителот што прави онлајн?', null, 'Довербата е важна на двете страни. Каде се наоѓа: му покажуваш на родителот што правиш.'),
  ('5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, 'sq', 'Cilat nga këto janë veprime të sigurta kur diçka në internet nuk duket e mirë?', null, 'Këto tri janë veprime të sigurta. Ku gjendet: mesazhi që vjen në shkollë dhe kur lojë ndalohet për siguri.'),
  ('5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, 'en', 'Which of these are safe steps when something online does not look right?', null, 'These three are safe steps. Find this: the message that arrives at school and when the game stops for safety.'),
  ('5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, 'mk', 'Кои од овае се безбедни постапки кога нешто онлајн не изгледа добро?', null, 'Овие три се безбедни постапки. Каде се наоѓа: пораката што пристигнува во училиште и кога играта се запостува заради безбедност.'),
  ('4256b6a4-995f-5446-916b-8a50986311be'::uuid, 'sq', 'Në tabletin e klasës vjen një mesazh nga një llogari e panjohur që ofron një dhuratë falas, por kërkon që fëmija të hyjë me emrin e shkollës. Çfarë duhet bërë?', 'Mesazhi vjen gjatë orës së mësimit. Nxënësi e sheh mesazhin në ekran dhe e tregon mësuesit. Mësuesi nuk e njeh këtë llogari.', 'Mësuesi e shikon çështjen me nxënësin dhe i thotë prindit. Ku gjendet: mesazhi që vjen në shkollë.'),
  ('4256b6a4-995f-5446-916b-8a50986311be'::uuid, 'en', 'On the class tablet a message arrives from an unknown account that offers a free gift, but asks the child to log in with the school name. What should be done?', 'The message arrives during the lesson. The student sees it on the screen and shows the teacher. The teacher does not know this account.', 'The teacher looks at the case with the student and tells the parent. Find this: the message that arrives at school.'),
  ('4256b6a4-995f-5446-916b-8a50986311be'::uuid, 'mk', 'На таблетот во одделението пристигнува порака од непозната сметка што нуди бесплатен подарок, но бара од детето да се најави со името на училиштето. Што треба да се прави?', 'Пораката пристигнува за време на часот. Ученикот ја гледа пораката на екранот и му ја покажува на наставникот. Наставникот не ја зна таа сметка.', 'Наставникот го разгледува случајот со ученикот и му кажува на родителот. Каде се наоѓа: пораката што пристигнува во училиште.'),
  ('dd9a295d-f4d7-5c19-871a-8bb739c7dd5b'::uuid, 'sq', 'Brenda një loje online, një monedhë mund të bëjë blerje me para të vërteta.', null, 'Gjërat që ndodhin brenda lojës nuk janë të vërteta. Ku gjendet: çfarë zgjedh dhe çfarë nuk ndodh.'),
  ('dd9a295d-f4d7-5c19-871a-8bb739c7dd5b'::uuid, 'en', 'Inside an online game, a coin can make purchases with real money.', null, 'Things that happen inside the game are not real. Find this: what to pick and what does not happen.'),
  ('dd9a295d-f4d7-5c19-871a-8bb739c7dd5b'::uuid, 'mk', 'Во една онлајн игра, една монета може да направи купувања со вистински пари.', null, 'Работите што се случуваат во играта не се вистински. Каде се наоѓа: што се избира и што не се случува.'),
  ('04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, 'sq', 'Kur rregulli i prindit duhet ndryshuar, çfarë bëhet?', null, 'Ndryshimi bëhet së bashku, me fjalë të qarta. Ku gjendet: kur rregulli duhet ndryshuar.'),
  ('04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, 'en', 'When the rule of the parent has to change, what is done?', null, 'The change is made together, with clear words. Find this: when a rule has to change.'),
  ('04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, 'mk', 'Кога правилото на родителот треба да се промени, што се прави?', null, 'Промената се прави заедно, со јасни зборови. Каде се наоѓа: кога треба да се промени правилото.')
) as v(question_id, lang, prompt, scenario_md, explanation)
on conflict (question_id, lang) do update
  set prompt      = excluded.prompt,
      scenario_md = excluded.scenario_md,
      explanation = excluded.explanation;

-- ------------------------------------------------------------ exam_options
insert into public.exam_options (id, question_id, is_correct, sort_order)
select v.id, v.question_id, v.is_correct, v.sort_order
from (values
  ('39202f46-bc9c-50f5-9d96-636bf73e1df4'::uuid, 'e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, false, 1),
  ('462b1792-7438-5ab5-b543-9eedecf18304'::uuid, 'e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, true, 2),
  ('f109fea9-2609-5ecb-91c1-9c2809a9d2c8'::uuid, 'e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, false, 3),
  ('c695233e-68a4-5f78-84c3-470902953526'::uuid, 'e88da592-935e-5d2d-b57f-f5608b0ca17b'::uuid, false, 4),
  ('e54e11f1-c1d1-5e3c-8f46-b3a36b02de84'::uuid, 'ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, true, 1),
  ('ae22b770-bb0a-5c0e-a012-1b39ada19ddf'::uuid, 'ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, true, 2),
  ('e00ca4e2-6438-5e02-bada-412e5cb68423'::uuid, 'ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, true, 3),
  ('fb6b1db5-855f-57d9-8672-c2d80f28a48e'::uuid, 'ffc2feb9-fa15-5a5d-8c34-99e559842011'::uuid, false, 4),
  ('9c775355-a898-594c-8964-ddaac5f99035'::uuid, 'd8730393-ba55-5337-a635-e30c52b758c5'::uuid, false, 1),
  ('b7d4f5a0-9b48-5a63-ad4c-6ec769ea88e9'::uuid, 'd8730393-ba55-5337-a635-e30c52b758c5'::uuid, true, 2),
  ('d3d3e0d2-3807-581b-831a-91241ddb1bce'::uuid, 'd8730393-ba55-5337-a635-e30c52b758c5'::uuid, false, 3),
  ('67ca72a6-5b4e-5bfc-8941-235e2cfa53e0'::uuid, 'd8730393-ba55-5337-a635-e30c52b758c5'::uuid, false, 4),
  ('e8240bec-9ec6-58ca-bb99-b791ed896294'::uuid, 'd53cd055-5a7c-589d-aed3-2217f4096832'::uuid, true, 1),
  ('d661987d-47ba-5bc3-a101-b4ef6c9ec3e1'::uuid, 'd53cd055-5a7c-589d-aed3-2217f4096832'::uuid, false, 2),
  ('cd90c180-02f7-5b16-b013-667df6ac581a'::uuid, 'b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, true, 1),
  ('5aeb9a2f-3d19-5dc6-b557-9a63d80ffcbb'::uuid, 'b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, false, 2),
  ('c8d6e6d3-5eca-5378-a876-6276f8f45f9e'::uuid, 'b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, false, 3),
  ('db9338d0-94aa-5462-af58-b54502719b75'::uuid, 'b37d969e-8a48-5f8e-ae53-d34f0615c7e3'::uuid, false, 4),
  ('954896c9-ecff-526d-bee3-61475ca0061e'::uuid, 'fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, false, 1),
  ('0bd4043c-47bb-5b60-b7e7-f94a491ae4da'::uuid, 'fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, true, 2),
  ('936b7d2d-6527-55b5-a59b-eb18505bec03'::uuid, 'fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, false, 3),
  ('555095a7-faff-5fd6-b201-ef316021f8d8'::uuid, 'fce19853-bb8b-536f-9afd-04c6c8a6accf'::uuid, false, 4),
  ('35e880b1-1549-5ece-a6df-73091df3d294'::uuid, 'b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, true, 1),
  ('01bfb421-047b-52dc-92f7-ed5a43fd0f8f'::uuid, 'b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, true, 2),
  ('79a7d5ee-0e96-551a-b012-79c38eea78fa'::uuid, 'b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, true, 3),
  ('6b051bf0-ff35-550e-9b45-6735552a974e'::uuid, 'b6405003-b55d-54b8-9589-b5e095c6f60e'::uuid, false, 4),
  ('161dc9a3-4cdf-554b-8fad-448cb675bba0'::uuid, 'b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, false, 1),
  ('9326a857-269e-5950-ab43-f8ad36b07434'::uuid, 'b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, true, 2),
  ('66429261-d225-5aff-ba39-32880ff11492'::uuid, 'b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, false, 3),
  ('2052966b-f937-5d1d-a4bb-70e32dae1760'::uuid, 'b7a09933-f224-5ff0-a2f7-840d405ce6d7'::uuid, false, 4),
  ('558db9b5-aabd-58fe-a782-3173f6a70d2f'::uuid, '2046dc2d-28f4-53ef-8eb2-f2de1faee840'::uuid, false, 1),
  ('5cd12349-550d-5e01-ba80-07f350d3e347'::uuid, '2046dc2d-28f4-53ef-8eb2-f2de1faee840'::uuid, true, 2),
  ('1ad86807-e2ec-5102-86cf-e50ec8e037bc'::uuid, '6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, false, 1),
  ('6b72cce8-1378-51ec-830a-114fc167413e'::uuid, '6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, false, 2),
  ('2b939849-995f-51c8-b203-158f1b63cc3b'::uuid, '6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, true, 3),
  ('ea975690-d7ae-5b7f-8f54-8399b16ad3ae'::uuid, '6ffafbdd-298a-5ced-8326-93d7215a2ab5'::uuid, false, 4),
  ('c4d4c84c-c37c-5de2-8e60-2c3d1ced6387'::uuid, '754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, true, 1),
  ('b0869c0d-b377-5465-90d7-af044ecfd13e'::uuid, '754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, false, 2),
  ('2cd389a0-dbb8-5dd1-8ca2-9841235cf631'::uuid, '754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, false, 3),
  ('a69c126b-bd37-5595-a071-7a6633fbcb86'::uuid, '754ee1e8-cc8f-5952-82f8-ff6005ca8006'::uuid, false, 4),
  ('2d7d8987-2f4e-532b-9ddf-f725ea688365'::uuid, 'b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, true, 1),
  ('994876a6-135b-563f-9850-926959ee720c'::uuid, 'b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, true, 2),
  ('2806e48e-dcc1-5a34-854d-77ec78b2c8e6'::uuid, 'b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, true, 3),
  ('23b2dd88-ea14-526d-8ae8-4fbe7977f70d'::uuid, 'b48d393e-d959-5a45-b483-29aa37ad88f1'::uuid, false, 4),
  ('8ff75c03-aae9-5749-b2fb-e5708b920752'::uuid, '62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, false, 1),
  ('db90cc87-5c04-55d9-ae8f-56454032d301'::uuid, '62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, true, 2),
  ('00437033-cc5f-5ada-b080-d53aa71b0c82'::uuid, '62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, false, 3),
  ('17048e18-40e4-5fbd-911f-483f79620c2a'::uuid, '62340ce5-995a-5cd7-90bc-ea575819db9a'::uuid, false, 4),
  ('5de82ba7-e08a-5401-917f-fba936816c31'::uuid, 'd4159e42-2763-5aea-8afc-08a106cc65a2'::uuid, false, 1),
  ('938f215d-5d6d-583e-8a0f-7961d8bac833'::uuid, 'd4159e42-2763-5aea-8afc-08a106cc65a2'::uuid, true, 2),
  ('8c5feb6e-7902-5a90-84c7-148839d91442'::uuid, '74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, false, 1),
  ('e7a0670b-2c2d-5fd4-a235-99f8a8c8ab28'::uuid, '74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, true, 2),
  ('30e831d4-20b6-55ef-9433-af5081804db2'::uuid, '74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, false, 3),
  ('bd70bb15-d8b8-5cc1-988b-d1608426a47a'::uuid, '74c5bd32-2834-5f63-a5f8-73e48012a2ce'::uuid, false, 4),
  ('05a86c85-f924-546c-aa79-06be6ba4ca48'::uuid, 'd3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, false, 1),
  ('2f0b361c-d39d-55f9-b7fa-eeeb15343a4e'::uuid, 'd3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, true, 2),
  ('088fd43d-3246-5c21-a067-846ebd676899'::uuid, 'd3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, false, 3),
  ('85a2afe9-a2b1-5a12-a607-556d19638351'::uuid, 'd3409aa9-d4ec-5932-b721-8d5583fe85bc'::uuid, false, 4),
  ('0878f17e-8440-5261-b513-e95eadaaa5bd'::uuid, '5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, true, 1),
  ('e85c2c57-d56f-5707-ab81-f790220e914b'::uuid, '5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, true, 2),
  ('39dcb425-7207-5f45-8e2f-50db83e88ca9'::uuid, '5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, true, 3),
  ('cf5f93b8-00d1-5209-9e74-b58eedc17d00'::uuid, '5e5311af-0ed2-5f36-b249-c3a9975e72b6'::uuid, false, 4),
  ('f4a0c422-1ba1-5e7f-968c-0c18b1e9522e'::uuid, '4256b6a4-995f-5446-916b-8a50986311be'::uuid, false, 1),
  ('06c11099-d2db-51af-a5bf-5d6bc8fffdf7'::uuid, '4256b6a4-995f-5446-916b-8a50986311be'::uuid, false, 2),
  ('1732898d-2680-5aa6-981d-ff76e6fcfe34'::uuid, '4256b6a4-995f-5446-916b-8a50986311be'::uuid, true, 3),
  ('49d4eba7-08f4-5b95-9889-6769b4feaad2'::uuid, '4256b6a4-995f-5446-916b-8a50986311be'::uuid, false, 4),
  ('f9f72e64-3d83-5009-bdc3-7afbf0fb2a35'::uuid, 'dd9a295d-f4d7-5c19-871a-8bb739c7dd5b'::uuid, false, 1),
  ('c975332a-825b-5256-9b2e-6c0c390656b9'::uuid, 'dd9a295d-f4d7-5c19-871a-8bb739c7dd5b'::uuid, true, 2),
  ('24194b50-dd92-56f3-a857-d014530b8ff7'::uuid, '04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, true, 1),
  ('7b189c27-b198-5895-aa07-d104467ca0f7'::uuid, '04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, false, 2),
  ('4aa39d83-66f2-5836-bc5e-5efcd55810ba'::uuid, '04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, false, 3),
  ('1749463b-4e97-584c-ad38-816fea046d6b'::uuid, '04ab93e8-a895-5939-b7e3-d61ca28aedea'::uuid, false, 4)
) as v(id, question_id, is_correct, sort_order)
on conflict (id) do update
  set is_correct  = excluded.is_correct,
      sort_order = excluded.sort_order;

-- -------------------------------------------------- exam_option_translations
insert into public.exam_option_translations (option_id, lang, label)
select v.option_id, v.lang, v.label
from (values
  ('39202f46-bc9c-50f5-9d96-636bf73e1df4'::uuid, 'sq', 'Një fjalë i çuditshëm që fëmija e harron shpejt'),
  ('39202f46-bc9c-50f5-9d96-636bf73e1df4'::uuid, 'en', 'A strange word the child forgets quickly'),
  ('39202f46-bc9c-50f5-9d96-636bf73e1df4'::uuid, 'mk', 'Чуден збор што детето брзо го заборава'),
  ('462b1792-7438-5ab5-b543-9eedecf18304'::uuid, 'sq', 'Një çelës personal që fëmija e mban mend dhe nuk e ndaj me askënd'),
  ('462b1792-7438-5ab5-b543-9eedecf18304'::uuid, 'en', 'A personal key the child remembers and does not share with anyone'),
  ('462b1792-7438-5ab5-b543-9eedecf18304'::uuid, 'mk', 'Личен клуч што детето го запаметува и не го дели со никого'),
  ('f109fea9-2609-5ecb-91c1-9c2809a9d2c8'::uuid, 'sq', 'Një informacion që mund t''i tregohet çdo shoqes'),
  ('f109fea9-2609-5ecb-91c1-9c2809a9d2c8'::uuid, 'en', 'Information that can be shown to every friend'),
  ('f109fea9-2609-5ecb-91c1-9c2809a9d2c8'::uuid, 'mk', 'Информација што може да се покаже на секој пријател'),
  ('c695233e-68a4-5f78-84c3-470902953526'::uuid, 'sq', 'Një gjë që ndryshon çdo ditë për shkak të lojërave'),
  ('c695233e-68a4-5f78-84c3-470902953526'::uuid, 'en', 'Something that changes every day because of games'),
  ('c695233e-68a4-5f78-84c3-470902953526'::uuid, 'mk', 'Нешто што се менува секој ден поради игрите'),
  ('e54e11f1-c1d1-5e3c-8f46-b3a36b02de84'::uuid, 'sq', 'Mbetet te serveri, edhe pasi fshihet nga telefoni'),
  ('e54e11f1-c1d1-5e3c-8f46-b3a36b02de84'::uuid, 'en', 'It stays on the server, even after it is deleted from the phone'),
  ('e54e11f1-c1d1-5e3c-8f46-b3a36b02de84'::uuid, 'mk', 'Останува на серверот, дури и по отстранувањето од телефонот'),
  ('ae22b770-bb0a-5c0e-a012-1b39ada19ddf'::uuid, 'sq', 'Mund të ruhet dhe të shihet nga njerëz që fëmija nuk i njeh'),
  ('ae22b770-bb0a-5c0e-a012-1b39ada19ddf'::uuid, 'en', 'It can be saved and seen by people the child does not know'),
  ('ae22b770-bb0a-5c0e-a012-1b39ada19ddf'::uuid, 'mk', 'Може да се зачува и да ја видат луѓе што детето не ги зна'),
  ('e00ca4e2-6438-5e02-bada-412e5cb68423'::uuid, 'sq', 'Shfaqet te shumë ekrane njëkohësisht pas postimit'),
  ('e00ca4e2-6438-5e02-bada-412e5cb68423'::uuid, 'en', 'It appears on many screens at the same time after posting'),
  ('e00ca4e2-6438-5e02-bada-412e5cb68423'::uuid, 'mk', 'Се појавува на многу екрани истовремено по објавата'),
  ('fb6b1db5-855f-57d9-8672-c2d80f28a48e'::uuid, 'sq', 'Zhduket vetë pas një ore pasi është postuar'),
  ('fb6b1db5-855f-57d9-8672-c2d80f28a48e'::uuid, 'en', 'It disappears on its own an hour after posting'),
  ('fb6b1db5-855f-57d9-8672-c2d80f28a48e'::uuid, 'mk', 'Исчезнува сама по еден час од објавата'),
  ('9c775355-a898-594c-8964-ddaac5f99035'::uuid, 'sq', 'Fëmija të provojë një fjalëkalim pas tjetrit derisa të gjejë atë të duarin'),
  ('9c775355-a898-594c-8964-ddaac5f99035'::uuid, 'en', 'The child tries one password after another until she finds the right one'),
  ('9c775355-a898-594c-8964-ddaac5f99035'::uuid, 'mk', 'Детето да проба една лозинка по друга сè додека не ја најде вистинската'),
  ('b7d4f5a0-9b48-5a63-ad4c-6ec769ea88e9'::uuid, 'sq', 'Fëmija të mos kërkojë ndihmë në internet, por t''i thotë prindit dhe të ndryshojë fjalëkalimin nga kontrolli i llogarisë'),
  ('b7d4f5a0-9b48-5a63-ad4c-6ec769ea88e9'::uuid, 'en', 'The child does not ask for help on the internet, but tells the parent and changes the password from the account settings'),
  ('b7d4f5a0-9b48-5a63-ad4c-6ec769ea88e9'::uuid, 'mk', 'Детето да не бара помош на интернет, туку да му каже на родителот и да ја промени лозинката од поставките на сметката'),
  ('d3d3e0d2-3807-581b-831a-91241ddb1bce'::uuid, 'sq', 'Fëmija të ndajë fjalëkalimin me një shok që e kupton gjithçka'),
  ('d3d3e0d2-3807-581b-831a-91241ddb1bce'::uuid, 'en', 'The child shares the password with a friend who understands everything'),
  ('d3d3e0d2-3807-581b-831a-91241ddb1bce'::uuid, 'mk', 'Детето да ја сподели лозинката со пријател што разбира сè'),
  ('67ca72a6-5b4e-5bfc-8941-235e2cfa53e0'::uuid, 'sq', 'Prindi të ndryshojë gjithçka dhe të mos i thotë asgjë fëmijës'),
  ('67ca72a6-5b4e-5bfc-8941-235e2cfa53e0'::uuid, 'en', 'The parent changes everything and tells the child nothing'),
  ('67ca72a6-5b4e-5bfc-8941-235e2cfa53e0'::uuid, 'mk', 'Родителот да промени сè и да не му каже ништо на детето'),
  ('e8240bec-9ec6-58ca-bb99-b791ed896294'::uuid, 'sq', 'E saktë'),
  ('e8240bec-9ec6-58ca-bb99-b791ed896294'::uuid, 'en', 'True'),
  ('e8240bec-9ec6-58ca-bb99-b791ed896294'::uuid, 'mk', 'Тачно'),
  ('d661987d-47ba-5bc3-a101-b4ef6c9ec3e1'::uuid, 'sq', 'E pasaktë'),
  ('d661987d-47ba-5bc3-a101-b4ef6c9ec3e1'::uuid, 'en', 'False'),
  ('d661987d-47ba-5bc3-a101-b4ef6c9ec3e1'::uuid, 'mk', 'Неточно'),
  ('cd90c180-02f7-5b16-b013-667df6ac581a'::uuid, 'sq', 'Çdokush që nuk e njeh personalisht është i panjohur, edhe me emër të ri ose me pretendim se është i besuar'),
  ('cd90c180-02f7-5b16-b013-667df6ac581a'::uuid, 'en', 'Anyone she does not know in person is a stranger, even with a new name or a claim to be trusted'),
  ('cd90c180-02f7-5b16-b013-667df6ac581a'::uuid, 'mk', 'Секој кого не го зна лично е непознат, дури и со ново име или со тврдење дека е доверлив'),
  ('5aeb9a2f-3d19-5dc6-b557-9a63d80ffcbb'::uuid, 'sq', 'Vetëm njerëzit me foto profili janë të sigurt'),
  ('5aeb9a2f-3d19-5dc6-b557-9a63d80ffcbb'::uuid, 'en', 'Only people with a profile photo are safe'),
  ('5aeb9a2f-3d19-5dc6-b557-9a63d80ffcbb'::uuid, 'mk', 'Само луѓето со фотографија на профилот се безбедни'),
  ('c8d6e6d3-5eca-5378-a876-6276f8f45f9e'::uuid, 'sq', 'Njerëzit që shkruajnë pak janë më të sigurt se ata që shkruajnë shumë'),
  ('c8d6e6d3-5eca-5378-a876-6276f8f45f9e'::uuid, 'en', 'People who write little are safer than those who write a lot'),
  ('c8d6e6d3-5eca-5378-a876-6276f8f45f9e'::uuid, 'mk', 'Луѓето што пишуваат малку се посигурни од оние што пишуваат многу'),
  ('db9338d0-94aa-5462-af58-b54502719b75'::uuid, 'sq', 'Nëse dikush thotë se është mësues, ai është i sigurt'),
  ('db9338d0-94aa-5462-af58-b54502719b75'::uuid, 'en', 'If someone says he is a teacher, he is safe'),
  ('db9338d0-94aa-5462-af58-b54502719b75'::uuid, 'mk', 'Ако некој вели дека е наставник, тој е безбеден'),
  ('954896c9-ecff-526d-bee3-61475ca0061e'::uuid, 'sq', 'Të vendoset rregulli vetëm nga prindi, në fund të javës'),
  ('954896c9-ecff-526d-bee3-61475ca0061e'::uuid, 'en', 'To set the rule only by the parent, at the end of the week'),
  ('954896c9-ecff-526d-bee3-61475ca0061e'::uuid, 'mk', 'Да се постави правилото само од родителот, на крајот од неделата'),
  ('0bd4043c-47bb-5b60-b7e7-f94a491ae4da'::uuid, 'sq', 'Të zgjidhet bashkë me fëmijën dhe të shkruhet në fletore'),
  ('0bd4043c-47bb-5b60-b7e7-f94a491ae4da'::uuid, 'en', 'To choose it together with the child and to write it in the notebook'),
  ('0bd4043c-47bb-5b60-b7e7-f94a491ae4da'::uuid, 'mk', 'Да се избере заедно со детето и да се запише во тетратка'),
  ('936b7d2d-6527-55b5-a59b-eb18505bec03'::uuid, 'sq', 'Të mos përdoret fare ekrani gjatë javës'),
  ('936b7d2d-6527-55b5-a59b-eb18505bec03'::uuid, 'en', 'Not to use the screen at all during the week'),
  ('936b7d2d-6527-55b5-a59b-eb18505bec03'::uuid, 'mk', 'Да не се користи екранот воопшто во текот на неделата'),
  ('555095a7-faff-5fd6-b201-ef316021f8d8'::uuid, 'sq', 'Të pranohet çdo kërkesë e fëmijës për lojë'),
  ('555095a7-faff-5fd6-b201-ef316021f8d8'::uuid, 'en', 'To accept every request from the child for games'),
  ('555095a7-faff-5fd6-b201-ef316021f8d8'::uuid, 'mk', 'Да се прифати секое барање на детето за игра'),
  ('35e880b1-1549-5ece-a6df-73091df3d294'::uuid, 'sq', 'Të pyesë sa vjeç është personi'),
  ('35e880b1-1549-5ece-a6df-73091df3d294'::uuid, 'en', 'To ask how old the person is'),
  ('35e880b1-1549-5ece-a6df-73091df3d294'::uuid, 'mk', 'Да праша на колку години е човекот'),
  ('01bfb421-047b-52dc-92f7-ed5a43fd0f8f'::uuid, 'sq', 'Të mos takohet vetëm me të'),
  ('01bfb421-047b-52dc-92f7-ed5a43fd0f8f'::uuid, 'en', 'Not to meet him alone'),
  ('01bfb421-047b-52dc-92f7-ed5a43fd0f8f'::uuid, 'mk', 'Да не се среќава сама со него'),
  ('79a7d5ee-0e96-551a-b012-79c38eea78fa'::uuid, 'sq', 'T''i thonë prindit për takimin'),
  ('79a7d5ee-0e96-551a-b012-79c38eea78fa'::uuid, 'en', 'To tell a parent about the meeting'),
  ('79a7d5ee-0e96-551a-b012-79c38eea78fa'::uuid, 'mk', 'Да му каже на родителот за средбата'),
  ('6b051bf0-ff35-550e-9b45-6735552a974e'::uuid, 'sq', 'Të kërkojë fjalëkalimin e prindit që të hyjë në llogari'),
  ('6b051bf0-ff35-550e-9b45-6735552a974e'::uuid, 'en', 'To ask for the parent''s password to enter the account'),
  ('6b051bf0-ff35-550e-9b45-6735552a974e'::uuid, 'mk', 'Да го побара лозинката на родителот за да влезе во сметката'),
  ('161dc9a3-4cdf-554b-8fad-448cb675bba0'::uuid, 'sq', 'Të dërgojë foton, që të mos mërzitet në lojë'),
  ('161dc9a3-4cdf-554b-8fad-448cb675bba0'::uuid, 'en', 'To send the photo, so she is not upset in the game'),
  ('161dc9a3-4cdf-554b-8fad-448cb675bba0'::uuid, 'mk', 'Да ја испрати фотографијата, за да не се разочари во играта'),
  ('9326a857-269e-5950-ab43-f8ad36b07434'::uuid, 'sq', 'Të thonë jo, të mos dërgojë foto dhe t''i thonë menjëherë prindit'),
  ('9326a857-269e-5950-ab43-f8ad36b07434'::uuid, 'en', 'To say no, not to send the photo and to tell a parent at once'),
  ('9326a857-269e-5950-ab43-f8ad36b07434'::uuid, 'mk', 'Да каже не, да не ја испрати фотографијата и веднаш да му каже на родителот'),
  ('66429261-d225-5aff-ba39-32880ff11492'::uuid, 'sq', 'Të kërkojë ndjesë nga prindi për ta dërguar'),
  ('66429261-d225-5aff-ba39-32880ff11492'::uuid, 'en', 'To beg the parent to send it'),
  ('66429261-d225-5aff-ba39-32880ff11492'::uuid, 'mk', 'Да го моли родителот да ја испрати'),
  ('2052966b-f937-5d1d-a4bb-70e32dae1760'::uuid, 'sq', 'Të kërkojë që të ndryshojnë rregullin e lojës për këtë rast'),
  ('2052966b-f937-5d1d-a4bb-70e32dae1760'::uuid, 'en', 'To ask for the game rule to be changed for this case'),
  ('2052966b-f937-5d1d-a4bb-70e32dae1760'::uuid, 'mk', 'Да побара промена на правилото на играта за овој случај'),
  ('558db9b5-aabd-58fe-a782-3173f6a70d2f'::uuid, 'sq', 'E saktë'),
  ('558db9b5-aabd-58fe-a782-3173f6a70d2f'::uuid, 'en', 'True'),
  ('558db9b5-aabd-58fe-a782-3173f6a70d2f'::uuid, 'mk', 'Тачно'),
  ('5cd12349-550d-5e01-ba80-07f350d3e347'::uuid, 'sq', 'E pasaktë'),
  ('5cd12349-550d-5e01-ba80-07f350d3e347'::uuid, 'en', 'False'),
  ('5cd12349-550d-5e01-ba80-07f350d3e347'::uuid, 'mk', 'Неточно'),
  ('1ad86807-e2ec-5102-86cf-e50ec8e037bc'::uuid, 'sq', 'Të thotë se çdo gjë është e mirë dhe të kalohet'),
  ('1ad86807-e2ec-5102-86cf-e50ec8e037bc'::uuid, 'en', 'To say that everything is fine and to leave it'),
  ('1ad86807-e2ec-5102-86cf-e50ec8e037bc'::uuid, 'mk', 'Да каже дека сè е добро и да помине'),
  ('6b72cce8-1378-51ec-830a-114fc167413e'::uuid, 'sq', 'Të kërkojë që fëmija ta zgjidhë vetë'),
  ('6b72cce8-1378-51ec-830a-114fc167413e'::uuid, 'en', 'To ask the child to handle it alone'),
  ('6b72cce8-1378-51ec-830a-114fc167413e'::uuid, 'mk', 'Да го побара детето само да го реши'),
  ('2b939849-995f-51c8-b203-158f1b63cc3b'::uuid, 'sq', 'Të dëgjojë, të falënderojë për thënien dhe të ndihmojë të raportohet'),
  ('2b939849-995f-51c8-b203-158f1b63cc3b'::uuid, 'en', 'To listen, to thank the child for telling and to help report it'),
  ('2b939849-995f-51c8-b203-158f1b63cc3b'::uuid, 'mk', 'Да слушне, да му заблагодари што кажал и да помогне да се пријави'),
  ('ea975690-d7ae-5b7f-8f54-8399b16ad3ae'::uuid, 'sq', 'Të heqë internetin për një muaj të tërë'),
  ('ea975690-d7ae-5b7f-8f54-8399b16ad3ae'::uuid, 'en', 'To take away the internet for a whole month'),
  ('ea975690-d7ae-5b7f-8f54-8399b16ad3ae'::uuid, 'mk', 'Да му ја одземе интернетот за цел месец'),
  ('c4d4c84c-c37c-5de2-8e60-2c3d1ced6387'::uuid, 'sq', 'Çdo llogari e panjohur mbetet e panjohur'),
  ('c4d4c84c-c37c-5de2-8e60-2c3d1ced6387'::uuid, 'en', 'Every unknown account stays unknown'),
  ('c4d4c84c-c37c-5de2-8e60-2c3d1ced6387'::uuid, 'mk', 'Секоја непозната сметка останува непозната'),
  ('b0869c0d-b377-5465-90d7-af044ecfd13e'::uuid, 'sq', 'Llogaritë me foto të bukur janë më të sigurta'),
  ('b0869c0d-b377-5465-90d7-af044ecfd13e'::uuid, 'en', 'Accounts with nice photos are safer'),
  ('b0869c0d-b377-5465-90d7-af044ecfd13e'::uuid, 'mk', 'Сметките со убави фотографии се посигурни'),
  ('2cd389a0-dbb8-5dd1-8ca2-9841235cf631'::uuid, 'sq', 'Nëse mesazhi përmend emrin e shkollës, llogaria është e sigurt'),
  ('2cd389a0-dbb8-5dd1-8ca2-9841235cf631'::uuid, 'en', 'If the message mentions the school name, the account is safe'),
  ('2cd389a0-dbb8-5dd1-8ca2-9841235cf631'::uuid, 'mk', 'Ако пораката го споменува името на училиштето, сметката е безбедна'),
  ('a69c126b-bd37-5595-a071-7a6633fbcb86'::uuid, 'sq', 'Llogari të re hapen vetëm nëse kemi një mik të madh'),
  ('a69c126b-bd37-5595-a071-7a6633fbcb86'::uuid, 'en', 'New accounts are opened only if we have an older friend'),
  ('a69c126b-bd37-5595-a071-7a6633fbcb86'::uuid, 'mk', 'Нови сметки се отвораат само ако имаме поголем пријател'),
  ('2d7d8987-2f4e-532b-9ddf-f725ea688365'::uuid, 'sq', 'Emrin e plotë'),
  ('2d7d8987-2f4e-532b-9ddf-f725ea688365'::uuid, 'en', 'The full name'),
  ('2d7d8987-2f4e-532b-9ddf-f725ea688365'::uuid, 'mk', 'Целосното име'),
  ('994876a6-135b-563f-9850-926959ee720c'::uuid, 'sq', 'Adresën e shtëpisë'),
  ('994876a6-135b-563f-9850-926959ee720c'::uuid, 'en', 'The home address'),
  ('994876a6-135b-563f-9850-926959ee720c'::uuid, 'mk', 'Адресата на куќата'),
  ('2806e48e-dcc1-5a34-854d-77ec78b2c8e6'::uuid, 'sq', 'Fjalëkalimin e llogarisë'),
  ('2806e48e-dcc1-5a34-854d-77ec78b2c8e6'::uuid, 'en', 'The account password'),
  ('2806e48e-dcc1-5a34-854d-77ec78b2c8e6'::uuid, 'mk', 'Лозинката на сметката'),
  ('23b2dd88-ea14-526d-8ae8-4fbe7977f70d'::uuid, 'sq', 'Përgjigjen jo, faleminderit'),
  ('23b2dd88-ea14-526d-8ae8-4fbe7977f70d'::uuid, 'en', 'The answer: no, thank you'),
  ('23b2dd88-ea14-526d-8ae8-4fbe7977f70d'::uuid, 'mk', 'Одговорот: не, благодарам'),
  ('8ff75c03-aae9-5749-b2fb-e5708b920752'::uuid, 'sq', 'Të ndryshojë vetëm fjalëkalimin e lojës'),
  ('8ff75c03-aae9-5749-b2fb-e5708b920752'::uuid, 'en', 'To change only the password of the game'),
  ('8ff75c03-aae9-5749-b2fb-e5708b920752'::uuid, 'mk', 'Да се смени само лозинката на играта'),
  ('db90cc87-5c04-55d9-ae8f-56454032d301'::uuid, 'sq', 'Të ndryshohen të gjitha llogaritë me fjalëkalim të ri, sepse fjalëkalimi ishte përdorur kudo'),
  ('db90cc87-5c04-55d9-ae8f-56454032d301'::uuid, 'en', 'To change all the accounts with a new password, because the password was used everywhere'),
  ('db90cc87-5c04-55d9-ae8f-56454032d301'::uuid, 'mk', 'Да се сменат сите сметки со нова лозинка, бидејќи лозинката била користена секаде'),
  ('00437033-cc5f-5ada-b080-d53aa71b0c82'::uuid, 'sq', 'Të mos bëhet asgjë, sepse fjalëkalimi nuk ka rëndësi'),
  ('00437033-cc5f-5ada-b080-d53aa71b0c82'::uuid, 'en', 'To do nothing, because the password does not matter'),
  ('00437033-cc5f-5ada-b080-d53aa71b0c82'::uuid, 'mk', 'Да не се прави ништо, бидејќи лозинката не е важна'),
  ('17048e18-40e4-5fbd-911f-483f79620c2a'::uuid, 'sq', 'Të përdoret i njëjti fjalëkalim për të gjitha, por më i gjatë'),
  ('17048e18-40e4-5fbd-911f-483f79620c2a'::uuid, 'en', 'To use the same password for everything, but longer'),
  ('17048e18-40e4-5fbd-911f-483f79620c2a'::uuid, 'mk', 'Да се користи истата лозинка за сè, но подолга'),
  ('5de82ba7-e08a-5401-917f-fba936816c31'::uuid, 'sq', 'E saktë'),
  ('5de82ba7-e08a-5401-917f-fba936816c31'::uuid, 'en', 'True'),
  ('5de82ba7-e08a-5401-917f-fba936816c31'::uuid, 'mk', 'Тачно'),
  ('938f215d-5d6d-583e-8a0f-7961d8bac833'::uuid, 'sq', 'E pasaktë'),
  ('938f215d-5d6d-583e-8a0f-7961d8bac833'::uuid, 'en', 'False'),
  ('938f215d-5d6d-583e-8a0f-7961d8bac833'::uuid, 'mk', 'Неточно'),
  ('8c5feb6e-7902-5a90-84c7-148839d91442'::uuid, 'sq', 'Të fshihet dhe të mos thotë asgjë askujt'),
  ('8c5feb6e-7902-5a90-84c7-148839d91442'::uuid, 'en', 'To hide and not tell anybody'),
  ('8c5feb6e-7902-5a90-84c7-148839d91442'::uuid, 'mk', 'Да се скрие и на никој да не кажува ништо'),
  ('e7a0670b-2c2d-5fd4-a235-99f8a8c8ab28'::uuid, 'sq', 'Të thërretë një të rritur të besuar'),
  ('e7a0670b-2c2d-5fd4-a235-99f8a8c8ab28'::uuid, 'en', 'To call a trusted adult'),
  ('e7a0670b-2c2d-5fd4-a235-99f8a8c8ab28'::uuid, 'mk', 'Да повика доверлив возрасен'),
  ('30e831d4-20b6-55ef-9433-af5081804db2'::uuid, 'sq', 'Të provojë vetë ta zgjidhë problemin'),
  ('30e831d4-20b6-55ef-9433-af5081804db2'::uuid, 'en', 'To try to solve the problem alone'),
  ('30e831d4-20b6-55ef-9433-af5081804db2'::uuid, 'mk', 'Да се обиде сама да го реши проблемот'),
  ('bd70bb15-d8b8-5cc1-988b-d1608426a47a'::uuid, 'sq', 'Të presë të ketë rastin më vonë'),
  ('bd70bb15-d8b8-5cc1-988b-d1608426a47a'::uuid, 'en', 'To wait for a better moment'),
  ('bd70bb15-d8b8-5cc1-988b-d1608426a47a'::uuid, 'mk', 'Да почека да се појави подобар момент'),
  ('05a86c85-f924-546c-aa79-06be6ba4ca48'::uuid, 'sq', 'Sepse prindi e kontrollon çdo ditë'),
  ('05a86c85-f924-546c-aa79-06be6ba4ca48'::uuid, 'en', 'Because the parent checks every day'),
  ('05a86c85-f924-546c-aa79-06be6ba4ca48'::uuid, 'mk', 'Бидејќи родителот го контролира секој ден'),
  ('2f0b361c-d39d-55f9-b7fa-eeeb15343a4e'::uuid, 'sq', 'Sepse besimi e mban të sigurt'),
  ('2f0b361c-d39d-55f9-b7fa-eeeb15343a4e'::uuid, 'en', 'Because trust keeps him safe'),
  ('2f0b361c-d39d-55f9-b7fa-eeeb15343a4e'::uuid, 'mk', 'Затоа довербата го чува безбеден'),
  ('088fd43d-3246-5c21-a067-846ebd676899'::uuid, 'sq', 'Sepse prindi duhet t''i shohë të gjitha'),
  ('088fd43d-3246-5c21-a067-846ebd676899'::uuid, 'en', 'Because the parent must see everything'),
  ('088fd43d-3246-5c21-a067-846ebd676899'::uuid, 'mk', 'Бидејќи родителот мора да види сè'),
  ('85a2afe9-a2b1-5a12-a607-556d19638351'::uuid, 'sq', 'Sepse fëmija nuk ka punë tjetër'),
  ('85a2afe9-a2b1-5a12-a607-556d19638351'::uuid, 'en', 'Because the child has nothing else to do'),
  ('85a2afe9-a2b1-5a12-a607-556d19638351'::uuid, 'mk', 'Бидејќи детето нема друго работа'),
  ('0878f17e-8440-5261-b513-e95eadaaa5bd'::uuid, 'sq', 'T''i thotë prindit ose mësuesit'),
  ('0878f17e-8440-5261-b513-e95eadaaa5bd'::uuid, 'en', 'To tell a parent or the teacher'),
  ('0878f17e-8440-5261-b513-e95eadaaa5bd'::uuid, 'mk', 'Да му каже на родител или на наставник'),
  ('e85c2c57-d56f-5707-ab81-f790220e914b'::uuid, 'sq', 'Të mos hapë lidhjen që vjen'),
  ('e85c2c57-d56f-5707-ab81-f790220e914b'::uuid, 'en', 'To not open the link that comes'),
  ('e85c2c57-d56f-5707-ab81-f790220e914b'::uuid, 'mk', 'Да не го отвори линкот што доаѓа'),
  ('39dcb425-7207-5f45-8e2f-50db83e88ca9'::uuid, 'sq', 'Të mos paguajë dhuratë me para të vërteta'),
  ('39dcb425-7207-5f45-8e2f-50db83e88ca9'::uuid, 'en', 'To not pay for gifts with real money'),
  ('39dcb425-7207-5f45-8e2f-50db83e88ca9'::uuid, 'mk', 'Да не плати подароци со вистински пари'),
  ('cf5f93b8-00d1-5209-9e74-b58eedc17d00'::uuid, 'sq', 'Të paguajë dhuratën për ta marrë më shpejt'),
  ('cf5f93b8-00d1-5209-9e74-b58eedc17d00'::uuid, 'en', 'To pay for the gift to get it faster'),
  ('cf5f93b8-00d1-5209-9e74-b58eedc17d00'::uuid, 'mk', 'Да плати подарокот за да го добие побрзо'),
  ('f4a0c422-1ba1-5e7f-968c-0c18b1e9522e'::uuid, 'sq', 'Të shkruajë emrin e shkollës për të marrë dhuratën'),
  ('f4a0c422-1ba1-5e7f-968c-0c18b1e9522e'::uuid, 'en', 'To type the school name to get the gift'),
  ('f4a0c422-1ba1-5e7f-968c-0c18b1e9522e'::uuid, 'mk', 'Да го запише името на училиштето за да го добие подарокот'),
  ('06c11099-d2db-51af-a5bf-5d6bc8fffdf7'::uuid, 'sq', 'Të mos thotë mësuesit, sepse është vetëm një dhuratë'),
  ('06c11099-d2db-51af-a5bf-5d6bc8fffdf7'::uuid, 'en', 'To not tell the teacher, because it is only a gift'),
  ('06c11099-d2db-51af-a5bf-5d6bc8fffdf7'::uuid, 'mk', 'Да не му каже на наставникот, бидејќи е само подарок'),
  ('1732898d-2680-5aa6-981d-ff76e6fcfe34'::uuid, 'sq', 'Të mos shkruajë emrin, të mos hapë lidhjen dhe ta tregojë menjëherë prindit'),
  ('1732898d-2680-5aa6-981d-ff76e6fcfe34'::uuid, 'en', 'To not type the name, to not open the link and to show it to the parent at once'),
  ('1732898d-2680-5aa6-981d-ff76e6fcfe34'::uuid, 'mk', 'Да не го запише името, да не го отвори линкот и веднаш да ја покаже на родителот'),
  ('49d4eba7-08f4-5b95-9889-6769b4feaad2'::uuid, 'sq', 'Të kërkojë nga shoku ta provojë lidhjen'),
  ('49d4eba7-08f4-5b95-9889-6769b4feaad2'::uuid, 'en', 'To ask the friend to try the link'),
  ('49d4eba7-08f4-5b95-9889-6769b4feaad2'::uuid, 'mk', 'Да побара од пријателот да го проба линкот'),
  ('f9f72e64-3d83-5009-bdc3-7afbf0fb2a35'::uuid, 'sq', 'E saktë'),
  ('f9f72e64-3d83-5009-bdc3-7afbf0fb2a35'::uuid, 'en', 'True'),
  ('f9f72e64-3d83-5009-bdc3-7afbf0fb2a35'::uuid, 'mk', 'Тачно'),
  ('c975332a-825b-5256-9b2e-6c0c390656b9'::uuid, 'sq', 'E pasaktë'),
  ('c975332a-825b-5256-9b2e-6c0c390656b9'::uuid, 'en', 'False'),
  ('c975332a-825b-5256-9b2e-6c0c390656b9'::uuid, 'mk', 'Неточно'),
  ('24194b50-dd92-56f3-a857-d014530b8ff7'::uuid, 'sq', 'Ndryshohet bashkë me prindin, me fjalë të qarta'),
  ('24194b50-dd92-56f3-a857-d014530b8ff7'::uuid, 'en', 'It is changed together with the parent, with clear words'),
  ('24194b50-dd92-56f3-a857-d014530b8ff7'::uuid, 'mk', 'Се менува заедно со родителот, со јасни зборови'),
  ('7b189c27-b198-5895-aa07-d104467ca0f7'::uuid, 'sq', 'Fëmija e ndryshon vetëm, pa folur'),
  ('7b189c27-b198-5895-aa07-d104467ca0f7'::uuid, 'en', 'The child changes it alone, without talking'),
  ('7b189c27-b198-5895-aa07-d104467ca0f7'::uuid, 'mk', 'Детето го менува само, без да зборува'),
  ('4aa39d83-66f2-5836-bc5e-5efcd55810ba'::uuid, 'sq', 'Prindi e ndryshon nëse e dëshiron'),
  ('4aa39d83-66f2-5836-bc5e-5efcd55810ba'::uuid, 'en', 'The parent changes it if she wants to'),
  ('4aa39d83-66f2-5836-bc5e-5efcd55810ba'::uuid, 'mk', 'Родителот го менува ако сака'),
  ('1749463b-4e97-584c-ad38-816fea046d6b'::uuid, 'sq', 'Rregullat nuk ndryshohen kurrë'),
  ('1749463b-4e97-584c-ad38-816fea046d6b'::uuid, 'en', 'Rules never change'),
  ('1749463b-4e97-584c-ad38-816fea046d6b'::uuid, 'mk', 'Правилата никогаш не се менуваат')
) as v(option_id, lang, label)
on conflict (option_id, lang) do update set label = excluded.label;

-- ---------------------------------------------------------------------
-- Fundi i seed-it. Kursi mbetet is_published = false deri ta shqyrtoje admini.
-- ---------------------------------------------------------------------
