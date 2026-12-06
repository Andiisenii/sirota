"""Moduli m5-pajisjet — Telefoni im, rrjetet dhe të dhënat."""

LESSONS = [
    {
        "slug": "bllokimi-dhe-azhurnimet",
        "index": 1,
        "duration_min": 8,
        "level": "intermediate",
        "illustration": "kids/11-14/bllokimi-dhe-azhurnimet.svg",
        "title": {
            "sq": "Bllokimi, azhurnimet dhe imazhet e mia",
            "en": "Lock, updates and my photos",
            "mk": "Заклучување, ажурирања и моите фотографии",
        },
        "objectives": {
            "sq": [
                "Të dalë vetë nga telefoni me kodin e vetë të ekranit dhe ta mbajë të fshehur.",
                "Të kuptojnë çfarë korrigjojnë azhurnimet dhe pse është e rrezikshme t'i vonojnë.",
                "Të shpjegojnë ku shkojnë fotot pas fshirjes dhe pse një telefon i përdorur mund të ketë të dhëna të huaja.",
            ],
            "en": [
                "Unlock the phone with their own screen code and keep it hidden.",
                "Understand what updates fix and why postponing them is risky.",
                "Explain where photos go after deletion and why a used phone may hold other people's data.",
            ],
            "mk": [
                "Да се отклучува телефонот со својот код за екран и да го чува скриен.",
                "Да разбираат што поправуваат ажурирањата и зошто е опасно да ги одложуваат.",
                "Да го објаснуваат каде одат фотографиите по избривањето и зошто употребен телефон може да содржи туѓи податоци.",
            ],
        },
        "body_md": {
            "sq": """## Kodi i ekranit është çelësi yt
Telefoni i një 12-vjeçari duhet të ketë kod ekrani, ose PIN ose gisht. Kodi është mbrojtësi i parë dhe më i rëndësishmi: pa të, askush nuk mund të hapë mesazhet, fotot dhe llogaritë e tua. Për këtë moshë është e rëndësishme ta shkruash vetë kodin. Nëse e di vetë, askush nuk hyn në telefonin tënd kur nuk je aty. Mos e shkruaj kodin me laps në kuti dhe mos ia thuaj kujtdo që e kërkon. Ndërroje kodin nëse dikush e ka parë.

## Azhurnimet janë riparime të vogla
Një azhurnim i sistemit është si një servis i madh për makinën: ndryshon pak, por zgjidh probleme të vërteta. Shumica e azhurnimeve korrigjojnë gabime që njerëzit keqëzues mund të përdorin për të hyrë në pajisje të tjera. Të tjerat shtojnë veçori të reja. Prindërit shkruajnë një njoftim: telefoni do të rinisë nesër në mbrëmje, pas orarit të shkollës. Kur vonohen javën e tërë, gabimet e vjetra mbeten të hapura për një kohë të gjatë.

## Fshirja nuk është zhdukje
Kur fshin një foto nga telefoni, ajo nuk zhduket menjëherë. Ajo mbetet për pak kohë në hapësirën e fjalëve të përdorura, ku mund të rikthehet. Edhe më pas, fotot e ruajtur online ose të dërguara në mesazhe ekzistojnë në server dhe në telefonin e personit që i mori. Pra fshirja e heq foton nga ekrani, jo nga bota. Ky është arsyeja pse bëjmë kopje të gjithashë para se të fshijmë diçka.

## Telefoni i përdorur ka historik të huaj
Kur një telefon kalon nga një pronar te tjetri, mund të mbeten gjëra brenda: foto, mesazhe, llogari, edhe mbetje të vogla. Prandaj telefoni duhet të fshihet mirë dhe të ketë kod të ri. Për një telefon të përdorur për lojëra, kontrollo gjithmonë historikun dhe llogaritë e mbetura para se të luash.""",
            "en": """## The screen code is your key
The phone of a 12-year-old needs a screen code, or a PIN or a fingerprint. The code is the first and most important guard: without it, nobody can open your messages, photos and accounts. At this age it matters that you type the code yourself. If you know it, nobody gets into your phone when you are not there. Do not write the code on a box with a pencil and do not say it to anyone who asks. Change the code if someone has seen it.

## Updates are small repairs
A system update is like a big service for a car: it changes little, but it fixes real problems. Most updates fix errors that bad people could use to get into other devices. Others add new features. The parents write a note: the phone will restart tomorrow evening, after homework. When updates are postponed for a whole week, the old errors stay open for a long time.

## Deleting is not disappearing
When you delete a photo from the phone, it does not disappear at once. It stays for a while in the used space, where it can be brought back. Even later, photos stored online or sent in messages exist on the server and on the phone of the person who received them. So deleting removes the photo from the screen, not from the world. That is why we keep a backup of everything before we delete anything.

## A second-hand phone carries another history
When a phone passes from one owner to another, things can stay inside: photos, messages, accounts, even small leftovers. So the phone must be wiped well and get a new code. For a second-hand phone used for games, always check the history and the accounts that are left before you play.""",
            "mk": """## Кодот за екран е твојот клуч
Телефонот на 12-годишникот мора да има код за екран, или ПИН или отпечаток од прст. Кодот е првата и најважна заштита: без него, никој не може да ги отвори твоите пораки, фотографии и сметки. За оваа возраст е важно да го пишуваш кодот сами. Ако го знаш, никој не влегува во телефонот кога тебе те нема таму. Не го пиши кодот со молив на кутија и не му го кажувај на секој што го бара. Смени го кодот ако некој го видел.

## Ажурирањата се мали поправки
Ажурирањето на системот е како голем сервис за автомобилот: малку менува, но поправува вистински проблеми. Повеќето ажурирања поправуваат грешки што лошите луѓе можат да ги искористат за да влезат во други уреди. Другите додаваат нови можности. Родителите пишуваат порака: телефонот ќе се рестартира утре навечер, по домашното. Кога ажурирањата се одложуваат цела недела, старите грешки остануваат отворени долго време.

## Бришењето не е исчезнување
Кога бришеш фотографија од телефонот, таа не исчезнува веднаш. Таа останува извесно време во користениот простор, каде може да се врати. Дури и подоцна, фотографиите зачувани онлајн или испратени во пораки постојат на серверот и на телефонот на човекот што ги добил. Значи бришењето ја зема фотографијата од екранот, не од светот. Затоа правиме резервна копија на сè пред да избришеме нешто.

## Употребениот телефон носи туѓа историја
Кога еден телефон преминува од еден сопственик кон друг, внатре можат да останат работи: фотографии, пораки, сметки, дури и мали остатоци. Затоа телефонот треба добро да се избрише и да добие нов код. За употребен телефон за игри, секогаш провери ја историјата и останатите сметки пред да играш.""",
        },
        "storyboard": {
            "sq": [
                "Sara hap telefonin me kodin e vetë dhe nuk ia thotë kodin kujtdo.",
                "Në mbrëmje telefoni kërkon azhurnim dhe ajo e vonon për një javë.",
                "Ajo fshin një foto të vjetër dhe pyet ku ka shkuar.",
                "Në një telefon të përdorur ajo gjen një mesazh që nuk i takon.",
            ],
            "en": [
                "Sara opens the phone with her own code and does not tell it to anyone.",
                "In the evening the phone asks for an update and she postpones it for a week.",
                "She deletes an old photo and asks where it went.",
                "On a second-hand phone she finds a message that is not hers.",
            ],
            "mk": [
                "Сара го отвора телефонот со својот код и не му го кажува на никој.",
                "Навечер телефонот бара ажурирање и та одложува за една недела.",
                "Ја брише стара фотографија и прашува каде отишла.",
                "На употребен телефон наоѓа порака што не е негова.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Sara merr një telefon të përdorur për lojëra. Në galeri gjen foto që nuk janë të sajat dhe një llogari të hapur. Çfarë duhet bërë?",
                    "en": "Sara gets a second-hand phone for games. In the gallery she finds photos that are not hers and an account already logged in. What should be done?",
                    "mk": "Сара добива употребен телефон за игри. Во галеријата наоѓа фотографии што не се негови и сметка на која веќе е вклучена. Што треба да се прави?",
                },
                "scenario_md": {
                    "sq": "Telefoni i përdorur sapo u ndez në dorë të Sarës. Në ekranin e parë shfaqet një listë me emra që ajo nuk i njeh.",
                    "en": "The second-hand phone has just switched on in Sara's hands. On the first screen a list of names she does not know appears.",
                    "mk": "Употребениот телефон токму се вклучи во рацете на Сара. На првиот екран се појавува листа со имиња што тае не ги зна.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'i fshijë menjëherë gjithçka dhe të vazhdojë të luajë lojëra",
                            "en": "To delete everything at once and go on playing games",
                            "mk": "Веднаш да ги избрише сè и да продолжи да игра игри",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të tregojë prindit, të kontrollohen fotot dhe llogaritë, të hiqen llogaritë e huaja dhe të caktohet kod i ri para përdorimit",
                            "en": "To show the parent, have the photos and accounts checked, remove the other people's accounts and set a new code before using it",
                            "mk": "Да му ја покаже на родителот, да се проверат фотографиите и сметките, да се отстранат туѓите сметки и да се постави нов код пред употреба",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të krijojë një llogari të re dhe të mos kujdeset për atë tjetrën",
                            "en": "To create a new account and not worry about the other one",
                            "mk": "Да создаде нова сметка и да не се загрижува за другата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'ia japë telefonin një shoku për ta provuar dhe për të parë nëse punon",
                            "en": "To give the phone to a friend to try and see if it works",
                            "mk": "Да му го даде телефонот на пријателот да го проба и да види дали работи",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Telefoni i përdorur ka të dhëna të huaja brenda. Ku gjendet: telefoni i përdorur ka historik të huaj.",
                    "en": "A second-hand phone holds other people's data inside. Find this: the second-hand phone section.",
                    "mk": "Употребениот телефон содржи туѓи податоци. Каде се наоѓа: делот за употребениот телефон.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë bëjnë kryesisht azhurnimet e sistemit të telefonit?",
                    "en": "What do system updates on a phone mainly do?",
                    "mk": "Што главно прават ажурирањата на системот на телефонот?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Shtojnë vetëm ngjyra të reja në ikonat",
                            "en": "They only add new colours to the icons",
                            "mk": "Само додаваат нови бои на иконите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Korrigjojnë gabime që mund të përdoren për të hyrë në pajisje të tjera",
                            "en": "They fix errors that can be used to get into other devices",
                            "mk": "Поправуваат грешки што можат да се искористат за влегување во други уреди",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Heksin të gjitha fotografitë nga telefoni",
                            "en": "They delete all the photos from the phone",
                            "mk": "Ги бришат сите фотографии од телефонот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndryshojnë automatikisht kodin e ekranit",
                            "en": "They change the screen code automatically",
                            "mk": "Автоматски го менуваат кодот за екран",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Azhurnimet janë riparime që mbrojnë pajisjen. Ku gjendet: azhurnimet janë riparime të vogla.",
                    "en": "Updates are repairs that protect the device. Find this: the small repairs section.",
                    "mk": "Ажурирањата се поправки што го заштитуваат уредот. Каде се наоѓа: делот за малите поправки.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Fshirja e një fotoje nga telefoni e heq menjëherë nga çdo vend ku është ruajtur.",
                    "en": "Deleting a photo from the phone removes it at once from every place where it is stored.",
                    "mk": "Бришењето на фотографија од телефонот веднаш ја отстранува од секое место каде што е зачувана.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E saktë",
                            "en": "True",
                            "mk": "Тачно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "E pasaktë",
                            "en": "False",
                            "mk": "Неточно",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Fshirja e heq foton nga ekrani, jo nga bota. Ku gjendet: fshirja nuk është zhdukje.",
                    "en": "Deleting removes the photo from the screen, not from the world. Find this: deleting is not disappearing.",
                    "mk": "Бришењето ја зема фотографијата од екранот, не од светот. Каде се наоѓа: делот за бришењето.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë i ndihmon të rinj të mbrojë telefonin personal?",
                    "en": "What helps a young person protect their own phone?",
                    "mk": "Што му помага на млад човек да го заштити својот телефон?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të dalë vetë me kodin e vetë të ekranit",
                            "en": "To unlock it with their own screen code",
                            "mk": "Да се отклучува со својот код за екран",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të mos e shkruajë kodin me laps në një kuti",
                            "en": "To not write the code on a box with a pencil",
                            "mk": "Да не го пишува кодот со молив на кутија",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të mos ia thotë kodin kujtdo që e kërkon",
                            "en": "To not say the code to anyone who asks for it",
                            "mk": "Да не му го кажува кодот на секој што го бара",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshojë kodin çdo javë, edhe pa arsye",
                            "en": "To change the code every week, even without a reason",
                            "mk": "Да го менува кодот секоја недела, дури и без причина",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kodi yt, fjalëkalimi dhe heshtja ndaj të tjerëve. Ku gjendet: kodi i ekranit është çelësi yt.",
                    "en": "Your own code, the secret and not telling others. Find this: the screen code is your key.",
                    "mk": "Твојот код, тајната и тоа што не му го кажуваш на другите. Каде се наоѓа: делот за кодот за екран.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse është e rëndësishme që familja të caktojë një mbrëmje të caktuar për azhurnimet?",
                    "en": "Why is it useful for the family to set a fixed evening for updates?",
                    "mk": "Зошто е корисно семејството да одреди еден фиксиран вечер за ажурирањата?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse telefoni duhet të bjerë krejt i ri në çdo mbrëmje",
                            "en": "Because the phone must be completely new every evening",
                            "mk": "Затоа што телефонот мора да биде сосема нов секоја вечер",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse vonuarit i lë gabimet e vjetra të hapura për një kohë të gjatë",
                            "en": "Because postponing leaves the old errors open for a long time",
                            "mk": "Затоа што одложувањето ги остава старите грешки отворени долго време",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse kështu fëmija mëson të shkruajë vetë",
                            "en": "Because that way the child learns to type by herself",
                            "mk": "Затоа што така детето учи да пишува само",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse azhurnimet funksionojnë vetëm një herë në muaj",
                            "en": "Because updates only work once a month",
                            "mk": "Затоа што ажурирањата работат само еднаш месечно",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Azhurnimet e vonuara mbeten të hapura. Ku gjendet: azhurnimet janë riparime të vogla.",
                    "en": "Postponed updates stay open. Find this: the small repairs section.",
                    "mk": "Одложените ажурирања остануваат отворени. Каде се наоѓа: делот за малите поправки.",
                },
            },
        ],
    },
    {
        "slug": "wi-fi-publik-dhe-te-dhenat",
        "index": 2,
        "duration_min": 8,
        "level": "intermediate",
        "illustration": "kids/11-14/wi-fi-publik-dhe-te-dhenat.svg",
        "title": {
            "sq": "Wi-Fi publik dhe të dhënat e mia",
            "en": "Public Wi-Fi and my data",
            "mk": "Јавен Wi-Fi и моите податоци",
        },
        "objectives": {
            "sq": [
                "Të shpjegojnë pse Wi-Fi publik është ndryshe nga rrjeti i shtëpisë dhe të shmangin hyrjen në bankë ose email në të.",
                "Të kuptojnë se çfarë është VPN-i si një tunel i sigurt dhe kur ndihmon.",
                "Të kontrollojnë lejet e aplikacioneve dhe të përdorin hotspot-in e telefonit të vet.",
            ],
            "en": [
                "Explain why public Wi-Fi differs from the home network and avoid signing into the bank or email on it.",
                "Understand what a VPN is as a secure tunnel and when it helps.",
                "Check app permissions and use the phone's own hotspot.",
            ],
            "mk": [
                "Да го објаснуваат зошто јавниот Wi-Fi е различен од домашната мрежа и да ја избегнуваат најавата во банка или е-пошта на него.",
                "Да разбираат што е VPN како сигурен тунел и кога помага.",
                "Да ги проверуваат дозволите на апликациите и да го користат сопствениот hotspot на телефонот.",
            ],
        },
        "body_md": {
            "sq": """## Të gjithë janë në të njëjtin rrjet
Wi-Fi publik është çdo rrjet që nuk është në shtëpi: në kafene, në bibliotekë, në shkollë, në qendra tregtare. Askush mund të lidhet. Ndryshimi është ky: në rrjetin e shtëpisë e di kush është atje, sepse fjalëkalimin e mban sekret. Në rrjet publik mund të ketë dhjetëra telefona e kompjuterë, dhe secili mund të përpiqet të shohë çfarë po dërgon. Prandaj në shtëpi fjalëkalimi është sekret, ndërsa te kafeneja ai është shkruar në mur.

## Çfarë nuk bëhet në Wi-Fi publik
Në rrjet publik nuk hyn në bankën online, nuk hap email-in personal dhe nuk fut kudo fjalëkalimin e llogarisë. Askush nuk duhet të ruajë këto gjëra brenda një rrjeti që nuk e kontrollon. Videoja dhe lojërat janë më pak të rrezikshme, sepse nuk kërkojnë fjalëkalim. Nëse duhet bërë diçka e rëndësishme, përdoret interneti i telefonit ose hotspot-i.

## Tuneli i sigurt
VPN është fjalë për një rrugë të sigurt brenda rrugës publike. Menduo sikur po dërgon një letër në një kuti me kapak dhe siguri, që askush nuk e hap. Nuk është magjike, por është e vërtetë: programi e ndryshon nga jashtë adresën e internetit që shohin të tjerët, prandaj ata nuk shohin dot çfarë dërgon. Nuk e zgjidh çdo problem, ndaj pyet prindin ose mësuesen se kur ndihmon.

## Lejet e telefonit dhe hotspot-i
Çdo aplikacion që hap kërkon leje: kamerë, mikrofon, vendndodhje, foto. Telefoni pyet sepse aplikacioni mund të ndërtojë diçka. Shiko lejet: një lojë nuk ka pse të lexojë kontaktet e tua, dhe një njoftim që kërkon gjithmonë vendndodhjen është i dyshimtë. Telefoni yt mund të bëhet edhe pikë lidhjeje për mikun; kjo quhet hotspot dhe është e sigurt, sepse ti e vendos fjalëkalimin dhe askush tjetër nuk hyn pa leje.""",
            "en": """## Everyone is on the same network
Public Wi-Fi is any network that is not at home: in a cafe, in a library, at school, in a shopping centre. Anyone can connect. The difference is this: on the home network you know who is there, because the password stays secret. On a public network there may be dozens of phones and computers, and each of them may try to see what you are sending. That is why the home password is secret, while in the cafe it is written on the wall.

## What is not done on public Wi-Fi
On a public network you do not sign into the online bank, you do not open personal email and you do not type an account password anywhere. Nobody should keep these things inside a network they do not control. Videos and games are less risky, because they need no password. If something important must be done, the phone's own internet or the hotspot is used.

## The secure tunnel
A VPN is a word for a safe road inside a public road. Think of sending a letter in a box with a lid and a lock, so that nobody can open it. It is not magic, but it is real: the program changes from the outside the internet address that others can see, so they cannot see what you send. It does not fix everything, so ask a parent or the teacher when it helps.

## Phone permissions and the hotspot
Every app you open asks for permissions: camera, microphone, location, photos. The phone asks because the app may want to build something. Check the permissions: a game has no reason to read your contacts, and a notice that always asks for your location is suspicious. Your phone can also become a connection point for a friend; this is called a hotspot and it is safe, because you set the password and nobody else enters without permission.""",
            "mk": """## Сите се на истата мрежа
Јавен Wi-Fi е секоја мрежа што не е дома: во кафене, во библиотека, во училиште, во трговски центри. Секој може да се поврзе. Разликата е оваа: на домашната мрежа знаеш кој е таму, бидејќи лозинката останува тајна. На јавната мрежа може да има десетки телефони и компјутери, и секој од нив може да се обиде да види што испраќаш. Затоа домашната лозинка е тајна, а во кафенето е исписана на ѕидот.

## Што не се прави на јавен Wi-Fi
На јавна мрежа не се влегува во банката онлајн, не се отвора лична е-пошта и не се внесува никаква лозинка за сметка. Никој не треба да ги чува овие работи во мрежа што не ја контролира. Видеата и игрите се помалку опасни, бидејќи не бараат лозинка. Ако треба да се стори нешто важно, се користи интернетот на телефонот или hotspot-от.

## Безбедниот тунел
VPN е збор за безбеден пат во рамките на јавен пат. Замисли дека праќаш писмо во кутија со капак и брава, што никој не може да ја отвори. Тоа не е магија, но е точно: програмата од надвор ја менува интернет адресата што ја гледат другите, па тие не можат да го видат тоа што го испраќаш. Не решава сè, па прашај родител или наставник кога помага.

## Дозволи на телефонот и hotspot
Секоја апликација што ја отвораш бара дозволи: камера, микрофон, локација, фотографии. Телефонот прашува затоа што апликацијата може да сака да изгради нешто. Провери ги дозволите: играта нема причина да ги чита твоите контакти, а известувањето што секогаш бара локација е сомнеживо. Твојот телефон може да стане и точка за врска за пријателот; тоа се вика hotspot и е безбедно, бидејќи ти го поставуваш кодот и никој друг не влегува без дозвола.""",
        },
        "storyboard": {
            "sq": [
                "Sara lidhet te Wi-Fi-ja publike në kafene dhe gjen një emër rrjeti pa fjalëkalim.",
                "Telefoni kërkon leje për vendndodhjen dhe ajo nuk e jep.",
                "Miku i saj pyet pse nuk po futet në email atje dhe ajo përgjigjet.",
                "Në fund ata krijojnë një pikë lidhjeje me hotspot-in e telefonit.",
            ],
            "en": [
                "Sara connects to the public Wi-Fi in the cafe and finds a network name with no password.",
                "The phone asks for location permission and she does not give it.",
                "Her friend asks why she is not signing in to email there and she answers.",
                "At the end they create a connection point with the phone's hotspot.",
            ],
            "mk": [
                "Сара се поврзува на јавниот Wi-Fi во кафенето и наоѓа име на мрежа без лозинка.",
                "Телефонот бара дозвола за локација и тае не ја дава.",
                "Пријателот ја прашува зошто не се најавува на е-поштата таму и тае му одговара.",
                "На крајот тие создаваат точка за врска со hotspot-от на телефонот.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Në kafene telefoni i Sarës lidhet te Wi-Fi-ja publike. Miku i thotë se mund të hyjë në email-in e shkollës atje. Çfarë duhet bërë?",
                    "en": "In the cafe Sara's phone connects to the public Wi-Fi. Her friend says she can sign in to her school email there. What should be done?",
                    "mk": "Во кафене телефонот на Сара се поврзува на јавниот Wi-Fi. Пријателот вели дека таму може да се најави на е-поштата на училиштето. Што треба да се прави?",
                },
                "scenario_md": {
                    "sq": "Sara duhet t'i dërgojë një punë së shkollës përmes email-it. Mreja Wi-Fi në kafene nuk ka fjalëkalim dhe prandaj tingëllon e sigurt.",
                    "en": "Sara needs to send a school assignment by email. The cafe Wi-Fi has no password and therefore sounds safe.",
                    "mk": "Сара треба да испрати домашно за училиштето преку е-пошта. Мрежата Wi-Fi во кафенето нема лозинка и затоа звучи безбедно.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të hyjë në email, sepse fjalëkalimi i saj është i vështirë për t'u gjetur",
                            "en": "To sign in to email, because her password is hard to guess",
                            "mk": "Да се најави на е-поштата, бидејќи нејзината лозинка е тешко да се погоди",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos hyjë në email, bankë ose ndonjë llogari me fjalëkalim në rrjetin publik, dhe të përdorë internetin e telefonit ose hotspot-in",
                            "en": "To not sign in to email, bank or any account with a password on the public network, and to use the phone's internet or the hotspot instead",
                            "mk": "Да не се најавува на е-пошта, банка или која било сметка со лозинка на јавната мрежа, и да користи интернет на телефонот или hotspot-от",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të hyjë vetëm në një llogari lojëre, sepse ajo nuk ka të dhëna të rëndësishme",
                            "en": "To sign in only to a game account, because that has no important data",
                            "mk": "Да се најави само на играчка сметка, бидејќи таа нема важни податоци",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkojë nga kafeneja që të ndryshojnë fjalëkalimin e rrjetit para se të lidhet",
                            "en": "To ask the cafe to change the network password before connecting",
                            "mk": "Да го побара од кафенето да ја сменат лозинката на мрежата пред да се поврзе",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Në rrjet publik nuk futet fjalëkalim. Ku gjendet: çfarë nuk bëhet në Wi-Fi publik.",
                    "en": "No password goes into a public network. Find this: what is not done on public Wi-Fi.",
                    "mk": "Во јавна мрежа не се внесува лозинка. Каде се наоѓа: делот за тоа што не се прави на јавен Wi-Fi.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është ndryshimi kryesor mes Wi-Fi-të publik dhe atij të shtëpisë?",
                    "en": "What is the main difference between public Wi-Fi and home Wi-Fi?",
                    "mk": "Која е главната разлика меѓу јавниот Wi-Fi и домашниот?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Wi-Fi-ja publike është gjithmonë më e shpejtë",
                            "en": "Public Wi-Fi is always faster",
                            "mk": "Јавниот Wi-Fi секогаш е побрз",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në rrjetin publik mund të keti pajisje të tjera që mund të shohin çfarë po dërgon",
                            "en": "On a public network there may be other devices that could see what you send",
                            "mk": "На јавна мрежа може да има други уреди што можат да го видат тоа што го испраќаш",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Wi-Fi-ja publike nuk harxhon fare bateri",
                            "en": "Public Wi-Fi uses no battery at all",
                            "mk": "Јавниот Wi-Fi воопшто не троши батерија",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Rrjeti publik fshihet më shumë nga të tjerët se ai i shtëpisë",
                            "en": "The public network is hidden from others more than the home one",
                            "mk": "Јавната мрежа е поскривена од другите отколку домашната",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Në rrjetin publik ka pajisje të panjohura. Ku gjendet: të gjithë janë në të njëjtin rrjet.",
                    "en": "A public network has unknown devices. Find this: everyone is on the same network.",
                    "mk": "Во јавната мрежа има непознати уреди. Каде се наоѓа: делот за истата мрежа.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Në rrjet publik mund të hyhet në email-in personal, sepse fjalëkalimi është i personalizuar.",
                    "en": "You can sign in to personal email on a public network, because the password is personal.",
                    "mk": "На јавна мрежа може да се најави на лична е-пошта, бидејќи лозинката е лична.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E saktë",
                            "en": "True",
                            "mk": "Тачно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "E pasaktë",
                            "en": "False",
                            "mk": "Неточно",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Në rrjet publik nuk hyhet në email personal. Ku gjendet: çfarë nuk bëhet në Wi-Fi publik.",
                    "en": "You do not sign in to personal email on a public network. Find this: what is not done on public Wi-Fi.",
                    "mk": "На јавна мрежа не се најавува на лична е-пошта. Каде се наоѓа: делот за тоа што не се прави на јавен Wi-Fi.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë mund të bëjë një i ri për të mbrojtur të dhënat në rrjet publik?",
                    "en": "What can a young person do to protect their data on a public network?",
                    "mk": "Што може да направи млад човек за да ги заштити податоците на јавна мрежа?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të mos hyjë në bankë ose email në rrjetin publik",
                            "en": "To not sign in to the bank or email on the public network",
                            "mk": "Да не се најавува во банката или на е-поштата на јавната мрежа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të përdorë hotspot-in e telefonit të vet për mikun",
                            "en": "To use the phone's own hotspot for a friend",
                            "mk": "Да го користи сопствениот hotspot на телефонот за пријателот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të kontrollojë lejet e aplikacioneve dhe të mos japë vendndodhje pa nevojë",
                            "en": "To check app permissions and not give location without a reason",
                            "mk": "Да ги провери дозволите на апликациите и да не дава локација без причина",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndajë fjalëkalimin e Wi-Fi-të me një mik për ta ndihmuar",
                            "en": "To share the Wi-Fi password with a friend to help him",
                            "mk": "Да ја сподели лозинката на Wi-Fi со пријателот за да му помогне",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pa fjalëkalim, me hotspot dhe me kontroll të lejeve. Ku gjendet: lejet e telefonit dhe hotspot-i.",
                    "en": "No password, with hotspot and by checking permissions. Find this: the phone permissions and hotspot section.",
                    "mk": "Без лозинка, со hotspot и со проверка на дозволите. Каде се наоѓа: делот за дозволите и hotspot-от.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë është VPN-i, në fjalë të thjeshta?",
                    "en": "What is a VPN, in simple words?",
                    "mk": "Што е VPN, на едноставен начин?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Një program që e bën internetin shumë të shpejtë",
                            "en": "A program that makes the internet much faster",
                            "mk": "Програма што го прави интернетот многу побрз",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Një tunel i sigurt brenda rrjetit publik që fsheh çfarë po dërgon",
                            "en": "A secure tunnel inside a public network that hides what you send",
                            "mk": "Безбеден тунел во јавната мрежа што го крие тоа што го испраќаш",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një lloj i ri i Wi-Fi-të publik",
                            "en": "A new kind of public Wi-Fi",
                            "mk": "Нов вид јавен Wi-Fi",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Një mbrojtje që e bën telefonin të mos ndërpritet",
                            "en": "A protection that keeps the phone from switching off",
                            "mk": "Заштита што го спречува телефонот да се исклучи",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "VPN-i është një rrugë e sigurt brenda rrugës publike. Ku gjendet: tuneli i sigurt.",
                    "en": "A VPN is a safe road inside a public road. Find this: the secure tunnel section.",
                    "mk": "VPN е безбеден пат во рамките на јавен пат. Каде се наоѓа: делот за безбедниот тунел.",
                },
            },
        ],
    },
    {
        "slug": "krijimi-i-nje-kopje",
        "index": 3,
        "duration_min": 8,
        "level": "intermediate",
        "illustration": "kids/11-14/krijimi-i-nje-kopje.svg",
        "title": {
            "sq": "Bëj një kopje të gjithashë",
            "en": "I keep a backup",
            "mk": "Правам резервна копија",
        },
        "objectives": {
            "sq": [
                "Të shpjegojnë çfarë përmban një kopje e rezervë dhe pse nuk mjafton vetëm telefoni.",
                "Të caktojnë sa herë bëhet kopja dhe ku ruhet ajo.",
                "Të provojnë një herë në muaj që kopja vërtet funksionon.",
            ],
            "en": [
                "Explain what a backup contains and why the phone alone is not enough.",
                "Set how often the backup happens and where it is stored.",
                "Test once a month that the backup really works.",
            ],
            "mk": [
                "Да го објаснуваат што содржи резервната копија и зошто не е доволно само телефонот.",
                "Да постават колку често се прави копијата и каде се чува.",
                "Да ја проверуваат еднаш месечно дека копијата навистина работи.",
            ],
        },
        "body_md": {
            "sq": """## Çfarë është kopja e rezervë
Një kopje e rezervë është thjesht një kopje. Telefoni mban origjinalin, ndërsa kopja ndodhet diku tjetër. Në kopje janë fotot e tua, detyrat e shkollës, mesazhet dhe kontaktet. Nëse telefoni humbet, thyhet apo bëhet reset, nuk nis nga zero. Ndiz një telefon tjetër, riktheje kopjen dhe vazhdo.

## Ku duhet të jetë
Kopja nuk duhet të jetë vetëm në telefon. Nëse telefoni bie në ujë, edhe kopia humbet bashkë me të. Kopja duhet të jetë në një vend tjetër: llogaria cloud e familjes, një disk i vogël që mbahet në shtëpi, ose të dyja. Për 11–14 vjeç, pyet prindin ku do ta bëni dhe shkruaje vendin në një fletore, që të mos harrohet.

## Sa herë dhe si provohet
Për fotot që shtohen çdo ditë, një kopje javore është minimumi i pranueshëm. Detyrat e shkollës duhet ruajtur çdo ditë, kur pajisja është në ngarkim. Kopja bëhet gjithmonë në të njëjtën ditë dhe në të njëjtën kohë, që të mos harrohet. Ajo që ka më shumë rëndësi se sa herë bëhet, është t'i provosh: një herë në muaj hap kopinë dhe kontrollo që fotot e skedarët janë atje. Nëse hapja dështon, provon me një kopje tjetër ose ndryshon vendin e saj. Nëse kopja nuk hapet fare, ajo ekziston vetëm me emër.

## Fshirja nuk është kopje
Kur fshin një mesazh ose një foto për të lëruar hapësirë, po fshin nga telefoni. Kështu nuk ke kopje, ke vetëm pakëz informacion. Nëse më vonë do ta kërkosh atë mesazh, do të duhet të shkosh te njeri tjetër. Prandaj fshirja e rastësisht nuk zëvendëson kopinë: kopja është pikërisht atje ku të duhet të rikthejsh diçka që ke fshirë.""",
            "en": """## What a backup is
A backup is simply a copy. The phone keeps the original, while the copy sits somewhere else. In the copy are your photos, school assignments, messages and contacts. If the phone is lost, broken or reset, you do not start from zero. Switch on another phone, restore the copy and carry on.

## Where it should be
The backup must not be only on the phone. If the phone falls in water, the copy is lost together with it. The copy has to be in another place: the family cloud account, a small disk kept at home, or both. For 11 to 14-year-olds, ask the parent where it will be kept and write the place in a notebook, so it is not forgotten.

## How often and how to test it
For photos that are added every day, a weekly backup is the acceptable minimum. School work should be saved every day. What matters more than how often is testing it: once a month, open the copy and check that the photos and files are there. If the copy does not open, it exists only by name.

## Deleting is not a backup
When you delete a message or a photo to free space, you are deleting from the phone. That way you have no copy, only a little less information. If later you want that message again, you will have to go to someone else. So random deleting does not replace a backup: the copy is exactly where you need it when you want to bring back something you deleted.""",
            "mk": """## Што е резервна копија
Резервната копија е едноставно копија. Телефонот го чува оригиналот, а копија се наоѓа некаде друго. Во копија се твоите фотографии, домашното од училиштето, пораките и контактите. Ако телефонот се изгуби, се скрши или се ресетира, не почнуваш од нула. Вклучуваш друг телефон, ја враќаш копијата и продолжуваш.

## Каде треба да биде
Копијата не треба да биде само на телефонот. Ако телефонот падне во вода, и копијата се губи заедно со него. Копијата треба да биде на друго место: облаката сметка на семејството, мал диск што се чува дома, или и двете. За 11–14 годишници, прашајте го родителот каде ќе се чува и запишете го местото во тетратка, за да не се заборави.

## Колку често и како се проверува
За фотографиите што се додаваат секој ден, неделна копија е прифатливиот минимум. Домашното од училиштето треба да се зачува секој ден, кога уредот е на полнење. Копијата се прави секогаш во ист ден и во исто време, за да не се заборави. Тоа што е поважно од тоа колку често се прави е да се провери: еднаш месечно отворете ја копијата и проверете дека фотографиите и датотеките се таму. Ако отварањето не успева, пробајте со друга копија или сменете го местото. Ако копијата воопшто не се отвора, таа постои само по име.

## Бришењето не е копија
Кога бришете порака или фотографија за да ослободите место, бришете од телефонот. Така не имате копија, имате само малку помалку информации. Ако подоцна сакате таа порака, ќе треба да одите кај некој друг. Затоа бришењето на случај не ја заменува копијата: копијата е токму таму каде што ќе ви треба кога ќе сакате да вратите нешто што сте го избриле.""",
        },
        "storyboard": {
            "sq": [
                "Sara humbet telefonin pas një lojë dhe kthehet me një telefon të ri.",
                "Me pak ndihmë të prindit, ajo rikthen fotot dhe detyrat.",
                "Në fund ajo provon hapjen e kopisë, sepse pa provë nuk dihet.",
                "Pastaj vendos të bëjë një kopje javore me ndihmën e mësueses.",
            ],
            "en": [
                "Sara loses her phone after a game and comes back with a new one.",
                "With a little help from her parent, she restores the photos and the homework.",
                "At the end she checks that the backup opens, because without a test you cannot know.",
                "Then she decides to make a weekly backup with the teacher's help.",
            ],
            "mk": [
                "Сара го губи телефонот по една игра и се враќа со нов телефон.",
                "Со мала помош од родителот, та ги враќа фотографиите и домашното.",
                "На крајот проверува дека копијата се отвора, бидејќи без проверка не се знае.",
                "Потоа решава да прави неделна копија со помош на наставникот.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Telefoni i Sarës thyhet dhe nuk ndizet më. Familja kishte bërë një kopje javore të fotos. Çfarë duhet bërë tani?",
                    "en": "Sara's phone breaks and does not turn on any more. The family had made a weekly backup of the photos. What should be done now?",
                    "mk": "Телефонот на Сара се крши и повеќе не се вклучува. Семејството направило неделна копија на фотографиите. Што треба да се прави сега?",
                },
                "scenario_md": {
                    "sq": "Pas aksidentit, prindi kontrollon kartën e memories dhe gjen një dosje të quajtur foto-prill, me të gjitha fotografitë brenda.",
                    "en": "After the accident, the parent checks the memory card and finds a folder called foto-prill, with all the photos inside.",
                    "mk": "По несреќата, родителот ја проверува мемориската картичка и наоѓа папка наречена foto-prill, со сите фотографии во неа.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të kërkojë nga shokët foto të reja dhe t'i ruajë ato si kopje të re",
                            "en": "To ask friends for new photos and save those as the new backup",
                            "mk": "Да побара нови фотографии од пријателите и да ги зачува како нова копија",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të marrë ose të blejë një telefon tjetër dhe të rikthejë fotot e skedarët nga kopja e ruajtur",
                            "en": "To get or buy another phone and restore the photos and files from the saved copy",
                            "mk": "Да земе или купи друг телефон и да ги врати фотографиите и датотеките од зачуваната копија",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të mos bëjë më asgjë, sepse të dhënat humbën përgjithmonë",
                            "en": "To do nothing more, because the data is lost forever",
                            "mk": "Да не прави ништо повеќе, бидејќи податоците се загубени засекогаш",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të krijojë një llogari të re me emrat e shokëve për t'i rikthyer mesazhet",
                            "en": "To create a new account with the friends' names to bring back the messages",
                            "mk": "Да создаде нова сметка со имињата на пријателите за да ги врати пораките",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kopja e ruajtur e kthen telefonin në punë. Ku gjendet: ku duhet të jetë.",
                    "en": "The saved copy brings the phone back to life. Find this: where it should be.",
                    "mk": "Зачуваната копија го враќа телефонот во работа. Каде се наоѓа: делот каде треба да биде.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Ku duhet të ndodhë një kopje e rezervë që të jetë e vërtetë?",
                    "en": "Where should a backup be kept so that it is a real one?",
                    "mk": "Каде треба да биде резервната копија за да биде вистинска?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Vetëm brenda telefonit, në një dosje të veçantë",
                            "en": "Only inside the phone, in a special folder",
                            "mk": "Само внатре во телефонот, во специјална папка",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në një vend tjetër, si llogaria cloud e familjes ose një disk i vogël në shtëpi",
                            "en": "In another place, such as the family cloud account or a small disk at home",
                            "mk": "На друго место, како облачната сметка на семејството или мал диск дома",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në mesazhet që familja i dërgon njëri-tjetrit",
                            "en": "In the messages the family sends to each other",
                            "mk": "Во пораките што семејството си ги испраќа еден на друг",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në një kanal video me shokët",
                            "en": "In a video channel with friends",
                            "mk": "Во видео канал со пријателите",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kopja duhet të jetë jashtë telefonit. Ku gjendet: ku duhet të jetë.",
                    "en": "The copy must be outside the phone. Find this: where it should be.",
                    "mk": "Копијата мора да биде надвор од телефонот. Каде се наоѓа: делот каде треба да биде.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Fshirja e rastësisht e mesazheve nga telefoni e zëvendëson nevojën për kopje të rezervë.",
                    "en": "Deleting random messages from the phone replaces the need for a backup.",
                    "mk": "Бришењето на случајни пораки од телефонот ја заменува потребата од резервна копија.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E saktë",
                            "en": "True",
                            "mk": "Тачно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "E pasaktë",
                            "en": "False",
                            "mk": "Неточно",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Fshirja e heq informacionin, nuk e ruan. Ku gjendet: fshirja nuk është kopje.",
                    "en": "Deleting removes information, it does not keep it. Find this: deleting is not a backup.",
                    "mk": "Бришењето го отстранува информациите, не го чува. Каде се наоѓа: делот за бришењето.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet të përmbajë një kopje e rezervë e mirë?",
                    "en": "What should a good backup contain?",
                    "mk": "Што треба да содржи добра резервна копија?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Fotot",
                            "en": "The photos",
                            "mk": "Фотографиите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Detyrat e shkollës",
                            "en": "The school assignments",
                            "mk": "Домашното од училиштето",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Mesazhet dhe kontaktet",
                            "en": "The messages and contacts",
                            "mk": "Пораките и контактите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Vetëm fotografitë e fundit të ditës",
                            "en": "Only the photos from the last day",
                            "mk": "Само фотографиите од последниот ден",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Foto, detyra, mesazhe dhe kontakte. Ku gjendet: çfarë është kopja e rezervë.",
                    "en": "Photos, school work, messages and contacts. Find this: the what a backup is section.",
                    "mk": "Фотографии, домашно, пораки и контакти. Каде се наоѓа: делот за што е резервната копија.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Si e kupton se një kopje e rezervë vërtet funksionon?",
                    "en": "How do you know that a backup really works?",
                    "mk": "Како знаеш дека една резервна копија навистина работи?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse ekziston në listën e pajisjeve të telefonit",
                            "en": "Because it shows up in the list of the phone's items",
                            "mk": "Бидејќи се појавува на листата на работите на телефонот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse hapet herë pas here dhe kontrollon se skedarët janë atje",
                            "en": "Because you open it from time to time and check that the files are there",
                            "mk": "Бидејќи ја отвораш одвреме-навреме и проверуваш дека датотеките се таму",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse telefoni tregon një ikonë të vogël të backup-it",
                            "en": "Because the phone shows a small backup icon",
                            "mk": "Бидејќи телефонот прикажува мала иконица за копијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse koha e kopjes është shkruar në ekran",
                            "en": "Because the time of the copy is written on the screen",
                            "mk": "Бидејќи времето на копијата е исписано на екранот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kopja duhet provuar, jo vetëm emëruar. Ku gjendet: sa herë dhe si provohet.",
                    "en": "The copy must be tested, not just named. Find this: the how often and how to test section.",
                    "mk": "Копијата треба да се провери, не само да се нарече. Каде се наоѓа: делот за честоста и проверката.",
                },
            },
        ],
    },
]

EXAM = [
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Sipas këtij moduli, çfarë e bën Wi-Fi-ja publike më të ndryshme nga ajo e shtëpisë?",
            "en": "According to this module, what makes public Wi-Fi different from home Wi-Fi?",
            "mk": "Според овој модул, што го прави јавниот Wi-Fi различен од домашниот?",
        },
        "scenario_md": {
            "sq": "Familja ndërron mes një telefoni të vjetër dhe një telefoni të ri. Gjithçka duhet të shkojë në të njëjtin llogari.",
            "en": "The family switches between an old phone and a new phone. Everything has to go to the same account.",
            "mk": "Семејството се менува ме стариот и новиот телефон. Сè треба да оди во истата сметка.",
        },
        "options": [
            {
                "label": {
                    "sq": "Në rrjetin publik mund të keti pajisje të tjera që mund të shohin çfarë po dërgon",
                    "en": "On a public network there may be other devices that could see what you send",
                    "mk": "На јавна мрежа може да има други уреди што можат да го видат тоа што го испраќаш",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Rrjeti publik është më i ngadaltë se ai i shtëpisë",
                    "en": "The public network is slower than the home one",
                    "mk": "Јавната мрежа е потивка од домашната",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Rrjeti publik nuk kërkon asnjë fjalëkalim, ndaj është krejt i hapur",
                    "en": "The public network needs no password at all, so it is completely open",
                    "mk": "Јавната мрежа не бара никаква лозинка, па е целосно отворена",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Në rrjetin publik telefoni merr më shumë bateri",
                    "en": "On a public network the phone gets more battery",
                    "mk": "На јавна мрежа телефонот добива повеќе батерија",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Në rrjetin publik ka pajisje të panjohura. Ku gjendet: të gjithë janë në të njëjtin rrjet.",
            "en": "A public network holds unknown devices. Find this: everyone is on the same network.",
            "mk": "Во јавната мрежа има непознати уреди. Каде се наоѓа: делот за истата мрежа.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cilat masa mbrojnë të dhënat kur përdorni një rrjet publik?",
            "en": "Which measures protect your data when you use a public network?",
            "mk": "Кои мерки ги заштитуваат податоците кога користите јавна мрежа?",
        },
        "scenario_md": {
            "sq": "Një 12-vjeçar ka një takim në qendër tregtare me shokun dhe duhet të lidhet me internet gjatë takimit.",
            "en": "A 12-year-old has a meeting in a shopping centre with a friend and needs to connect to the internet during it.",
            "mk": "Едно 12-годишно дете има состанок во трговски центар со пријателот и треба да се поврзе на интернет за време на состанокот.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të mos hyjë në bankë ose email në rrjetin publik",
                    "en": "To not sign in to the bank or email on the public network",
                    "mk": "Да не се најавува во банката или на е-поштата на јавната мрежа",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të përdorë VPN-in si tunel i sigurt kur duhet të dërgohet diçka",
                    "en": "To use the VPN as a secure tunnel when something has to be sent",
                    "mk": "Да го користи VPN-от како безбеден тунел кога треба да се испрати нешто",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të kontrollojë lejet e aplikacioneve dhe të mos japë vendndodhje pa nevojë",
                    "en": "To check app permissions and not give location without a reason",
                    "mk": "Да ги провери дозволите на апликациите и да не дава локација без причина",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të japë fjalëkalimin e Wi-Fi-të një ndajtësi që ta ndihmojë",
                    "en": "To give the Wi-Fi password to a stranger to help him",
                    "mk": "Да ја даде лозинката на Wi-Fi на непознат за да му помогне",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Pa fjalëkalim, me tunel të sigurt dhe me kontroll të lejeve. Ku gjendet: tuneli i sigurt.",
            "en": "No password, with a secure tunnel and by checking permissions. Find this: the secure tunnel section.",
            "mk": "Без лозинка, со безбеден тунел и со проверка на дозволите. Каде се наоѓа: делот за безбедниот тунел.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Sara blen një telefon të përdorur për lojëra. Në ekranin e parë shfaqen foto të një personi tjetër dhe një llogari e hapur. Çfarë duhet bërë?",
            "en": "Sara buys a second-hand phone for games. On the first screen there are photos of another person and an account already open. What should be done?",
            "mk": "Сара купува употребен телефон за игри. На првиот екран се појавуваат фотографии на друг човек и сметка што е отворена. Што треба да се прави?",
        },
        "scenario_md": {
            "sq": "Telefoni ka ardhur nga një person që Sara nuk e njeh. Ajo duhet ta luajë një lojë për shkollën nesër.",
            "en": "The phone came from a person Sara does not know. She needs it to play a game for school tomorrow.",
            "mk": "Телефонот доаѓа од човек што Сара не го зна. Тае му треба за игра за училиштето утре.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të fshijë fotot dhe të vazhdojë lojërat, sepse nuk janë të sajat",
                    "en": "To delete the photos and go on with the games, because they are not hers",
                    "mk": "Да ги избрише фотографиите и да продолжи со игрите, бидејќи не се негови",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të ndalojë, t'i tregojë prindit dhe të kërkojë kontroll të plotë të pajisjes para se ta përdorë",
                    "en": "To stop, show the parent and ask for a full check of the device before using it",
                    "mk": "Да застане, да му ја покаже на родителот и да побара целосна проверка на уредот пред да го користи",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të krijojë llogari të re dhe të harrojë llogarinë e hapur",
                    "en": "To create a new account and forget about the open one",
                    "mk": "Да создаде нова сметка и да ја заборави отворената",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "T'i japë telefonin shokut që ta provojë një orë",
                    "en": "To lend the phone to a friend to try for an hour",
                    "mk": "Да му го даде телефонот на пријателот да го пробе еден час",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Telefoni i përdorur duhet kontrolluar para përdorimit. Ku gjendet: telefoni i përdorur ka historik të huaj.",
            "en": "A second-hand phone must be checked before use. Find this: the second-hand phone section.",
            "mk": "Употребениот телефон мора да се провери пред употреба. Каде се наоѓа: делот за употребениот телефон.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Një kopje e rezervë e ruajtur vetëm në telefon është e mjaftueshme, sepse telefoni nuk prishet kurrë.",
            "en": "A backup kept only on the phone is enough, because the phone never breaks.",
            "mk": "Резервна копија што се чува само на телефонот е доволна, бидејќи телефонот никогаш не се крши.",
        },
        "scenario_md": {
            "sq": "Familia ka vendosur gjithçka brenda një dosjeje të vetme në telefon dhe mendon se ka mbuluar çdo gjë.",
            "en": "The family has put everything in one single folder on the phone and thinks it has covered everything.",
            "mk": "Семејството ги ставило сè во една единствена папка на телефонот и мисли дека покрило сè.",
        },
        "options": [
            {
                "label": {
                    "sq": "E saktë",
                    "en": "True",
                    "mk": "Тачно",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "E pasaktë",
                    "en": "False",
                    "mk": "Неточно",
                },
                "correct": True,
            },
        ],
        "explanation": {
            "sq": "Kopja duhet të jetë jashtë telefonit. Ku gjendet: ku duhet të jetë.",
            "en": "The copy has to be outside the phone. Find this: where it should be.",
            "mk": "Копијата мора да биде надвор од телефонот. Каде се наоѓа: делот каде треба да биде.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Pse është e rëndësishme të dalësh vetë me kodin e ekranit?",
            "en": "Why is it important to unlock the phone with your own screen code?",
            "mk": "Зошто е важно да се отклучуваш со својот код за екран?",
        },
        "scenario_md": {
            "sq": "Telefoni i fëmijës qëndron në një tavolinë të kafesë dhe askush prej familjes nuk është pranë.",
            "en": "The child's phone is lying on a cafe table and nobody from the family is nearby.",
            "mk": "Телефонот на детето лежи на маса во кафене и никој од семејството не е блиску.",
        },
        "options": [
            {
                "label": {
                    "sq": "Sepse kodi e bën telefonin më të ngadaltë",
                    "en": "Because the code makes the phone slower",
                    "mk": "Бидејќи кодот го прави телефонот потивок",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Sepse pa të askush nuk mund të hapë mesazhet, fotot dhe llogaritë e tua",
                    "en": "Because without it nobody can open your messages, photos and accounts",
                    "mk": "Бидејќи без него никој не може да ги отвори твоите пораки, фотографии и сметки",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Sepse kodi fshin vetë të dhënat e vjetra",
                    "en": "Because the code deletes the old data by itself",
                    "mk": "Бидејќи кодот сам ги брише старите податоци",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Sepse kodi ndryshon automatikisht fjalëkalimin e rrjetit",
                    "en": "Because the code changes the network password automatically",
                    "mk": "Бидејќи кодот автоматски ја менува лозинката на мрежата",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Kodi i ekranit mbron mesazhet, fotot dhe llogaritë. Ku gjendet: kodi i ekranit është çelësi yt.",
            "en": "The screen code protects messages, photos and accounts. Find this: the screen code is your key.",
            "mk": "Кодот за екран ги штити пораките, фотографиите и сметките. Каде се наоѓа: делот за кодот за екран.",
        },
    },
]
