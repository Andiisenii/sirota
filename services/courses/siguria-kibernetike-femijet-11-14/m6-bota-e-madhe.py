"""Moduli m6-bota-e-madhe — Privatësia, identiteti dhe ndihma."""

LESSONS = [
    {
        "slug": "privatesia-ne-internet",
        "index": 1,
        "duration_min": 8,
        "level": "advanced",
        "illustration": "kids/11-14/privatesia-ne-internet.svg",
        "title": {
            "sq": "Çfarë zbulon çdo gjë që bëj",
            "en": "What every action reveals",
            "mk": "Што открива секој чекор",
        },
        "objectives": {
            "sq": [
                "Të shpjegojnë se çfarë regjistron çdo klik, kërkim dhe ndarje vendndodhjeje në telefon.",
                "Të dallojnë çfarë mund të shohë dikush për to, si reklama, kërkime dhe vendndodhje.",
                "Të menaxhojnë lejet e aplikacioneve si vendime të vogla që mund t'i rishikrojnë.",
            ],
            "en": [
                "Explain what every click, search and shared location records on a phone.",
                "Tell what someone could see about you, such as ads, searches and location.",
                "Manage app permissions as small decisions you can review one by one.",
            ],
            "mk": [
                "Да го објаснат што запишува секој клик, пребарување и споделена локација на телефонот.",
                "Да кажат што може да види некој за нив, како реклами, пребарувања и локација.",
                "Да ги управуваат дозволите на апликациите како мали одлуки што може да ги прегледаат една по една.",
            ],
        },
        "body_md": {
            "sq": """## Çdo klik lër gjurmë
Çdo herë kur hap një faqe ose shkruan një mesazh, telefoni yt shënon disa gjëra: çfarë kërkove, kur, nga cilën lidhje hyrë dhe çfarë bëre më pas. Këto shënime mbahen në historikun e shfletuesit. Kukitë janë fragmente teksti që faqet ruajnë për t'u kujtuar. Në telefon ekziston edhe një cikël botësor: gjithçka që shkruan të jete, çdo lidhje që hap, çdo vendndodhje që ndan. Askush nuk pyet leje, prandaj pyetja nuk është a më shikon dikush, por kush do ta shohë.

## Çfarë mund të shohë dikush për ty
Reklama është pjesa më e dukshme. Ato shfaqen aty ku ke parë tema që të interesojnë. Pas një kërkimi për lojëra, fillon të të japë reklama për lojëra dhe këpucë. Nga kërkimet, një sistem kupton çfarë të pëlqen. Me vendndodhjen, aplikacioni i hartës di rrugën nga shtëpia te shkolla, ndaj një udhëtim bëhet i deduktueshëm. Askush nuk ka dashur emrin tënd, por njerëzit bëjnë supozime.

## Privatësia si mjekësi
Kontrolli i privatësisë është si mjekësia: diçka që i duhet shëndetit tënd dhe diçka që mund të hiqet përkohësisht. Aplikacioni që kërkoi vendndodhje ka nevojë për të, por nuk e meriton çdo aplikacion. Çdo lejim që jep, çdo kuki që pranon, çdo ndarje vendndodhjeje është një vendim i vogël. Mund t'i shohësh këto vendime një nga një, t'i heqësh atë që s'të duhet dhe t'i lësh atë që duhet vetëm aty ku nevojitet.

## Pse fshirja e historikut nuk mjafton
Kur mban gisht mbi mos mërgo ose fshin historikun, duket sikur gjërat ikën. Në të vërtetë, disa janë ruajtur tashmë te disa serverë ose janë përdorur për të ndërtuar një model të asaj që të intereson. Fshirja nuk mbulon asgjë, thjesht heq një gjurmë nga shumë. Në një shembull praktik, një nxënëse 13 vjeç kupton se vendndodhja ishte gjithmonë aktive. Ajo kërkoi leje vendndodhjeje vetëm për një udhëtim me autobus, ndërroi cilësinë në përdor gjatë kërkimit dhe të tjerat pushuan t'i kërkonte.""",
            "en": """## Every click leaves a trace
Every time you open a page or write a message, your phone notes a few things: what you searched, when, which link you came from and what you did next. They stay in the browser history. Cookies are small pieces of text sites keep to remember you. A phone also has a world cycle: everything you write, every link you open, every location you share. Nobody asked for permission, so the question is not whether someone is watching, but who will get to see it.

## What someone could see about you
Advertising is the most visible part. Ads appear where you have shown interest. After one search for games, ads about games and trainers follow you. Your searches let a system work out what you like. With location, a maps app knows the route from home to school, so an ordinary trip becomes guessable. Nobody asked your name, but that does not stop people from guessing.

## Privacy as medicine
Privacy control is like medicine: something your body needs, and something you can put aside for a while. The app that asked for location has a reason to have it, but not every app deserves it. Every permission, every cookie and every shared location is a small decision. You can look at those decisions one by one, remove what you do not need and keep only what is truly useful.

## Why deleting the history is not enough
When you tap do not track or clear the history, the traces look like they disappear. In reality, some are stored on other servers or used to build a model of what you like. Clearing hides nothing, it removes one trace among many. In a practical example, a 13-year-old student finds her location was always on. She asked for location access only for one bus trip, switched the setting to use while searching, and other apps stopped asking.""",
            "mk": """## Секој клик остава трага
Секој пат кога отвораш страница или пишуваш порака, телефонот бележи неколку работи: што си барал, кога, од која врска си влегол и што си направил потоа. Тие остануваат во историјата на прелистувачот. Колачиња се мали парчиња текст што сајтовите ги чуваат за да те паметат. Телефонот има и свој светски циклус: сè што пишуваш, секоја врска што ја отвораш, секоја споделена локација. Никој не побара дозвола, па прашањето не е дали ме гледа некој, туку кој ќе го види.

## Што може да види некој за тебе
Рекламите се највидливиот дел. Тие се појавуваат таму каде што си покажал интерес. По едно пребарување за игри, рекламите за игри и патики почнуваат да те следат. Од пребарувањето, системот може да разбере што ти се допаѓа. Со локацијата, апликацијата за карти го зна патот од водата до училиштето, па патувањето станува предвидиво. Никој не го побара името ти, но тоа не ги спречува луѓето да погодат.

## Приватноста како лек
Контролата на приватноста е како лек: нешто што му треба на твоето тело и нешто што може привремено да се стави настрана. Апликацијата што побара локација има вистинска причина за тоа, но не секоја инсталирана апликација го заслужува. Секое дозволување, секој колач и секоја споделена локација е мала одлука. Можеш да ги видиш тие одлуки една по една, да ги отстраниш оние што не ти се потребни и да ги оставиш само каде што се корисни.

## Зошто бришењето на историјата не е доволно
Кога ќе допреш не следи или ќе избришеш историја, изгледа дека трагите исчезнуваат. Во реалност, дел веќе се зачувани кај други сервери или се користеле за модел на тоа што ти се допаѓа. Бришењето не крие ништо, само отстранува еден траг. Во практичен пример, ученичка на 13 години сфати дека локацијата била секогаш вклучена. Та побарала пристап до локацијата само за едно патување со автобус, ја сменила поставката во користи при пребарување и другите апликации престанаа да бараат.""",
        },
        "storyboard": {
            "sq": [
                "Fëmija hap një faqe dhe telefoni shënon kërkimin.",
                "Reklama të ngjajnë temat që fëmija kërkon.",
                "Fëmija kontrollon lejet e vendndodhjes në çdo aplikacion.",
                "Ai mban vetëm atë që i duhet dhe heq gjurmët e tepërta.",
            ],
            "en": [
                "The child opens a page and the phone notes the search.",
                "The ads follow the topics the child looks for.",
                "The child checks the location permissions of every app.",
                "He keeps only what he needs and clears the extra traces.",
            ],
            "mk": [
                "Детето отвора страница и телефонот го бележи пребарувањето.",
                "Рекламите ги следат темите што ги бара детето.",
                "Детето ги проверува дозволите за локација на секоја апликација.",
                "Го држи само тоа што му треба и ги отстранува вишните траги.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Fëmija 13 vjeç vëren se pas kërkimeve për lojëra vazhdojnë t'i shfaqen reklama për lojëra. Çfarë veprimi është më i përshtatshëm?",
                    "en": "A 13-year-old notices that ads about games keep appearing after she searches for games. Which action fits best?",
                    "mk": "Детето на 13 години забелува дека рекламите за игри продолжуваат да се појавуваат по пребарувањето. Која постапка е најсоодветна?",
                },
                "scenario_md": {
                    "sq": "Në tablet fëmija ka instaluar disa aplikacione pa u interesuar për lejimet. Të gjitha kërkojnë vendndodhje, edhe një aplikacion që shërben vetëm për detyra shkollore.",
                    "en": "On the tablet the child installed several apps without reading the permissions. All of them ask for location, even one app used only for school homework.",
                    "mk": "На таблетот детето инсталирало неколку апликации без да ги провери дозволите. Сите бараат локација, дури и една апликација што се користи само за домашното.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të fshijë historikun dhe të presë që reklama të ndalojnë",
                            "en": "To clear the history and expect the ads to stop",
                            "mk": "Да ја избрише историјата и да очекува дека рекламите ќе престанат",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kontrollojë cilat aplikacione kanë leje vendndodhjeje dhe t'i kufizojë vetëm aty ku i duhen",
                            "en": "To check which apps have location permission and limit it to the ones that need it",
                            "mk": "Да провери кои апликации имаат дозвола за локација и да ја ограничи само каде што им треба",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të kërkojë në internet për një program q'i fshih reklama",
                            "en": "To search online for a program that blocks ads",
                            "mk": "Да бара на интернет програма што ги крие рекламите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshojë emrin e llogarisë për të mos u njohur më",
                            "en": "To change the account name so nobody recognises her",
                            "mk": "Да го смени името на сметката за да не ја познаваат повеќе",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Privatësia fillon nga vendimet e vogla para se të klikosh. Ku gjendet: privatësia si mjekësi.",
                    "en": "Privacy starts with small decisions before you click. Find this: privacy as medicine.",
                    "mk": "Приватноста започнува со малите одлуки пред кликот. Каде се наоѓа: делот за приватноста како лек.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë tregon saktësisht fshirja e historikut të shfletuesit?",
                    "en": "What exactly does clearing the browser history show?",
                    "mk": "Што точно покажува бришењето на историјата на прелистувачот?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Se asgjë nuk është ruajtur askund tjetër",
                            "en": "That nothing was stored anywhere else",
                            "mk": "Дека ништо не е зачувано никаде друго",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Se hiqet vetëm një gjurmë, ndërsa të tjerat mund të mbeten në serverë dhe në modelet e reklamave",
                            "en": "That only one trace is removed, while others may stay on servers and in ad models",
                            "mk": "Дека се отстранува само еден траг, а другите може да останат на серверите и во моделите на рекламите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Se llogaria bëhet krejt e re",
                            "en": "That the account becomes completely new",
                            "mk": "Дека сметката станува сосема нова",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Se reklama nuk do të shfaqen më kurrë",
                            "en": "That ads will never appear again",
                            "mk": "Дека рекламите повеќе никогаш нема да се појавуваат",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fshirja heq një gjurmë nga shumë. Ku gjendet: pse fshirja e historikut nuk mjafton.",
                    "en": "Clearing removes one trace among many. Find this: why deleting the history is not enough.",
                    "mk": "Бришењето отстранува еден траг меѓу многу. Каде се наоѓа: делот зошто бришењето на историјата не е доволно.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Fshirja i historikut të shfletuesit e bën llogarinë të padukshme për reklamat.",
                    "en": "Clearing the browser history makes the account invisible to ads.",
                    "mk": "Бришењето на историјата на прелистувачот ја прави сметката невидлива за рекламите.",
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
                    "sq": "Fshirja nuk i ndalon reklama të shfaqen. Ku gjendet: pse fshirja e historikut nuk mjafton.",
                    "en": "Clearing does not stop ads from appearing. Find this: why deleting the history is not enough.",
                    "mk": "Бришењето не ги запира рекламите да се појавуваат. Каде се наоѓа: делот зошто бришењето на историјата не е доволно.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat nga këto janë vendime që merr ti mbi privatësinë tënde?",
                    "en": "Which of these are decisions you make about your own privacy?",
                    "mk": "Кои од овае се одлуки што ги носиш ти за својата приватност?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të shosh cilat aplikacione kanë leje vendndodhjeje",
                            "en": "To check which apps have location permission",
                            "mk": "Да провери кои апликации имаат дозвола за локација",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të pranosh ose të refuzosh kukitë që ofrojnë faqet",
                            "en": "To accept or refuse the cookies that sites offer",
                            "mk": "Да прифатиш или одбиеш колачињата што ги нудат сајтовите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të shosh cilat pajisje janë lidhur me llogarinë tënde",
                            "en": "To check which devices are connected to your account",
                            "mk": "Да провери кои уреди се поврзани со твојата сметка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të krijosh një llogari të re për çdo temë që të intereson",
                            "en": "To create a new account for every topic that interests you",
                            "mk": "Да создаваш нова сметка за секоја тема што те интересува",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Lejet, kukitë dhe pajisjet e lidhura janë vendime. Ku gjendet: privatësia si mjekësi.",
                    "en": "Permissions, cookies and linked devices are decisions. Find this: privacy as medicine.",
                    "mk": "Дозволите, колачињата и поврзаните уреди се одлуки. Каде се наоѓа: делот за приватноста како лек.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Sipas leksionit, pyetja më e dobishme për privatësinë është:",
                    "en": "According to the lesson, the most useful question about privacy is:",
                    "mk": "Според уротот, најкорисното прашање за приватноста е:",
                },
                "options": [
                    {
                        "label": {
                            "sq": "A po më shikon dikush tani?",
                            "en": "Is someone watching me right now?",
                            "mk": "Дали ме гледа некој сега?",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Kush do të shohë çfarë bëj dhe për çfarë e dua?",
                            "en": "Who will get to see what I do and what I like?",
                            "mk": "Кој ќе го види тоа што го правам и тоа што ми се допаѓа?",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "A mund ta fshij çdo gjurmë?",
                            "en": "Can I delete every trace?",
                            "mk": "Дали можам да ги избришам сите траги?",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sa reklama shfaqen në ditë?",
                            "en": "How many ads appear per day?",
                            "mk": "Колку реклами се појавуваат дневно?",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pyetja është kush do ta shohë. Ku gjendet: çdo klik lër gjurmë.",
                    "en": "The question is who will get to see it. Find this: every click leaves a trace.",
                    "mk": "Прашањето е кој ќе го види. Каде се наоѓа: делот секој клик остава трага.",
                },
            },
        ],
    },
    {
        "slug": "dikush-mund-te-imitoje",
        "index": 2,
        "duration_min": 8,
        "level": "advanced",
        "illustration": "kids/11-14/dikush-mund-te-imitoje.svg",
        "title": {
            "sq": "Dikush mund të imitojë",
            "en": "Someone can pretend to be me",
            "mk": "Некој може да се претвори дека е јас",
        },
        "objectives": {
            "sq": [
                "Të shpjegojnë si mund të ndërtohet një imitim i identitetit nga fotot, emri dhe videot.",
                "Të kuptojnë çfarë ndodh kur dikush merr llogarinë tënde dhe si ta ndalesh.",
                "Të përdorin verifikimin në dy hapa dhe një pajisje të besuar për të kontrolluar identitetin.",
            ],
            "en": [
                "Explain how an imitation of an identity can be built from photos, a name and videos.",
                "Understand what happens when someone takes over your account and how to stop it.",
                "Use two-step verification and one trusted device to keep control of your identity.",
            ],
            "mk": [
                "Да го објаснат како може да се изгради имитација на идентитетот од фотографиите, името и видеата.",
                "Да разберат што се случува кога некој ја зема твојата сметка и како да се запре.",
                "Да ја користат двостепената проверка и еден доверлив уред за да го контролираат идентитетот.",
            ],
        },
        "body_md": {
            "sq": """## Imitimi i identitetit
Nëse ke foto, emër ose video që përdoren në një llogari, ato janë materiale me të cilat mund të ndërtohet një kopje. Dikush mund të marrë emrin tënd, të vendosë foton tënde si vizatim dhe të shkruajë në emrin tënd. Kështu del një version i ri dhe i bindshëm i jote, që bën njerëzit të besojnë se po flet me ty. Imitimi rrallë është i plotë, prandaj gabimet e vogla bëjnë punë: emra që nuk përputhen, ngjyra të ndryshme, foto e vjetër.

## Kur dikush merr llogarinë tënde
Nëse dikush ka hyrë në llogarinë tënde, ai ka parë mesazhet, ka shkuar në emrin tënd dhe ka postuar për ty. Disa platforma dërgojnë një njoftim kur hyrja vjen nga një pajisje e re. Ai njoftim është ndihmë: të lejon të gjesh menjëherë çfarë po ndodh. Kush ka qenë ka më pak rëndësi se sa shpejt ta shohësh dhe ta ndalosh.

## Kontrolli i identitetit
Verifikimi në dy hapa është kontrolli më i thjeshtë dhe më i fuqishëm. Përveç fjalëkalimit, hyrja kërkon edhe një kod që vjen nga telefoni ose aplikacioni. Edhe nëse dikush e ka fjalëkalimin, pa kodin e dytë nuk hyn. Së dytë, merr një pajisje të besuar që e di gjithmonë se ti je ti: telefoni yt, ku gjithmonë mund të zbresësh një kod. Kur merr mesazh që pretendon se vjen nga dikush që të njeh, kontrollo përmes një kanali tjetër: numrin që e ke ruajtur, jo atë që vjen në mesazh.

## Shenjat e imitimit të thjeshtë
Shenjat më të zakonshme janë kërkesa për para, kërkesa për të ndryshuar emrin e bankës dhe mënyra e shkruar. Shkruarja tregon shumë: një imitim shkruan gjithnjë me shkronja të mëdha, shton shumë pikë dhe përballon gabimeve që i takojnë vetëm atij. Edhe kur imitimi është i mirë, mesazhi qëndron jashtë pritshëmërisë: nxit të veprim të shpejtë, të ndajë kod, të mos thuaj askujt. Një mik i vërtetë nuk ka nxitje për ta mbajtur sekret.""",
            "en": """## Imitating an identity
If you have a photo, a name or a video used on an account, those are materials someone can use to build a copy. A person can take your name, put your photo as the picture and write under your name. The result is a new and convincing version of you, which makes people believe they are talking to you. An imitation is rarely perfect, so small mistakes do the work: names that do not match, different colours, a photo that looks old.

## When someone takes your account
If someone has got into your account, they have read the messages, written in your name and posted for you. Some platforms send a notification when a login comes from a new device. That notification helps, because it lets you see at once what is happening. Who it was matters less than how fast you see it and stop it.

## Identity control
Two-step verification is the simplest and strongest control. Besides the password, the login asks for a code that arrives on the phone or in an app. Even if someone has the password, without the second code they get no further. Second, keep one trusted device that always knows you are you: your phone, where you can pull up a code. When a message claims to come from someone you know, check through another channel, using the number you already have, not the one in the message.

## Signs of a simple imitation
The most common signs are a request for money, a request to change the bank account name, and the way the writing looks. Writing gives a lot away: an imitation writes everything in capital letters, adds too many dots and makes the mistakes of the real person. Even a good imitation stays outside normal expectations: it pushes for fast action, asks for a code, asks you to tell nobody. A real friend has no rush to keep it secret.""",
            "mk": """## Имитирање на идентитетот
Ако имаш фотографија, име или видео што се користи на профил, тие се материјали со кои може да се изгради копија. Некој може да го земе твоето име, да ја стави твојата фотографија како слика и да пишува во твоето име. Така се добива нова и убедувачка верзија на тебе, така што луѓето веруваат дека зборуваат со тебе. Имитацијата речиси никогаш не е совршена, па малите грешки ја вршат работата: име што не се совпаѓа, други бои, фотографија што изгледа стара.

## Кога некој ја зема твојата сметка
Ако некој влегол во твојата сметка, тој ги прочитал пораките, пишувал во твоето име и објавувал за тебе. Некои платформи испраќаат известување кога најавата доаѓа од нов уред. Тоа известување е помош, бидејќи ти овозможува веднаш да видиш што се случува. Кој е поточно не е толку важно како тоа што ќе го видиш брзо и ќе го запреш.

## Контрола на идентитетот
Двостепената проверка е наједноставната и најсилната контрола. Освен лозинката, најавата бара и код што пристигнува на телефон или во апликација. Дури и ако некој ја има лозинката, без вториот код не може понатаму. Второ, чувај еден доверлив уред кој секогаш зна дека си ти: твојот телефон, каде секогаш може да извлечеш код. Кога добиваш порака што се претставува дека доаѓа од некој кого го познаваш, провери преку друг канал, со бројот што веќе го имаш, а не со оној што доаѓа во пораката.

## Знаци на едноставна имитација
Најчестите знаци се барањето за пари, барањето да се промени името на банковната сметка и начинот на пишување. Пишувањето открива многу: имитацијата пишува со големи букви, додава премногу точки и прави грешки што му припаѓаат само на вистинскиот човек. Дури и добрата имитација останува надвор од нормалното: го брза да се делува, бара код, бара да не се каже на никој. Вистинскиот пријател нема брзина да ја чува тајната.""",
        },
        "storyboard": {
            "sq": [
                "Dikush merr emrin dhe foton e fëmijës dhe krijon një kopje.",
                "Fëmija njeh njoftimin për hyrje nga një pajisje e re.",
                "Ai aktivizon verifikimin në dy hapa.",
                "Kur vjen një kërkesë e çuditshme, ai kontrollon me një numër tjetër.",
            ],
            "en": [
                "Someone takes the child's name and photo and builds a copy.",
                "The child gets a notification about a login from a new device.",
                "He turns on two-step verification.",
                "When a strange request arrives, he checks through another number.",
            ],
            "mk": [
                "Некој го зема името и фотографијата на детето и прави копија.",
                "Детето добива известување за најава од нов уред.",
                "Тој ја вклучува двостепената проверка.",
                "Кога пристига чудно барање, тој проверува преку друг број.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një mesazh pretendon se është nga nëna e fëmijës dhe kërkon ndihmë urgjente me një pagesë, duke kërkuar edhe një kod që fëmija e ka marrë më parë. Çfarë duhet bërë?",
                    "en": "A message claims to be from the child's mother, asks for urgent help with a payment and wants a code the child received earlier. What should be done?",
                    "mk": "Порака се претставува дека е од мајката на детето, бара итна помош за плаќање и бара код што детето го примило порано. Што треба да се прави?",
                },
                "scenario_md": {
                    "sq": "Mesazhi vjen në numrin e fëmijës në emërtimin e nënës. Pagesa duhet bërë me një kod që i dërgohet në telefon.",
                    "en": "The message arrives at the child's number under the mother's name. The payment has to be made with a code sent to the phone.",
                    "mk": "Пораката пристига на бројот на детето од името на мајката. Плаќањето мора да се направи со код што се испраќа на телефонот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'i jepet kodi, sepse nëna e dërgon gjithnjë",
                            "en": "To give the code, because the mother always sends it",
                            "mk": "Да му се даде кодот, бидејќи мајката секогаш го испраќа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kontrollohet me një numër tjetër që fëmija e ka ruajtur, për të verifikuar nëse është vërtet nëna",
                            "en": "To check through another number the child already has, to verify that it really is the mother",
                            "mk": "Да се провери преку друг број што го има зачуван детето, за да се потврди дека навистина е мајката",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të fshihet mesazhi dhe të mos i thuhet askujt",
                            "en": "To hide the message and not tell anybody",
                            "mk": "Да се скрие пораката и да не се каже на никој",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i thuhet fëmijës të mos i besojë më asnjë mesazh të nënës",
                            "en": "To tell the child not to trust any message from her mother any more",
                            "mk": "Да му се каже на детето повеќе да не верува на ниту една порака од мајката",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Verifikimi bëhet përmes një kanali tjetër. Ku gjendet: kontrolli i identitetit.",
                    "en": "Verification goes through another channel. Find this: the identity control part.",
                    "mk": "Проверката оди преку друг канал. Каде се наоѓа: делот за контролата на идентитетот.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është mënyra më e fuqishme për të mbrojtur llogarinë nga marrja nga dikush tjetër?",
                    "en": "What is the strongest way to protect an account from being taken over?",
                    "mk": "Кој е најсилниот начин да се заштити сметката од преземање од некој друг?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Verifikimi në dy hapa",
                            "en": "Two-step verification",
                            "mk": "Двостепената проверка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një fjalëkalim shumë i gjatë me shifra dhe simbole",
                            "en": "A very long password with digits and symbols",
                            "mk": "Многу долг лозинка со цифри и симболи",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndërrimi i emrit të llogarisë çdo muaj",
                            "en": "Changing the account name every month",
                            "mk": "Менување на името на сметката секој месец",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Fshirja e historikut të shfletuesit çdo ditë",
                            "en": "Clearing the browser history every day",
                            "mk": "Бришење на историјата на прелистувачот секој ден",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kodi i dytë pengon hyrjen. Ku gjendet: kontrolli i identitetit.",
                    "en": "The second code blocks the login. Find this: the identity control part.",
                    "mk": "Вториот код ја блокира најавата. Каде се наоѓа: делот за контролата на идентитетот.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Nëse dikush ka fjalëkalimin e llogarisë, ai mund të hyjë edhe pa verifikimin në dy hapa.",
                    "en": "If someone has the account password, they can get in even without two-step verification.",
                    "mk": "Ако некој го има лозинката на сметката, може да влезе дури и без двостепената проверка.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E saktë",
                            "en": "True",
                            "mk": "Тачно",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "E pasaktë",
                            "en": "False",
                            "mk": "Неточно",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pa kodin e dytë, hyrja nuk vazhdon. Ku gjendet: kontrolli i identitetit.",
                    "en": "Without the second code, the login does not continue. Find this: the identity control part.",
                    "mk": "Без вториот код, најавата не продолжува. Каде се наоѓа: делот за контролата на идентитетот.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë shenjat e një imitimi të thjeshtë të identitetit?",
                    "en": "Which are signs of a simple imitation of an identity?",
                    "mk": "Кои се знаци на едноставна имитација на идентитетот?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kërkesë për para ose për ndryshim të emrit të bankës",
                            "en": "A request for money or to change the bank account name",
                            "mk": "Барање за пари или за промена на името на банковната сметка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Shkrim me shkronja të mëdha dhe me shumë pikë të shkruara",
                            "en": "Writing in capital letters with too many dots",
                            "mk": "Пишување со големи букви и со премногу точки",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Nxitje për veprim të shpejtë dhe për të mos thënë askujt",
                            "en": "Pressure to act fast and to tell nobody",
                            "mk": "Притисок да се делува брзо и да не се каже на никој",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Përdorim i emrit tënd me shkronja të zakonshme dhe me gabime të vogla",
                            "en": "Use of your name in ordinary letters and with small mistakes",
                            "mk": "Употреба на твоето име со обични букви и со мали грешки",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Parat, shkruarja dhe nxitja. Ku gjendet: shenjat e imitimit të thjeshtë.",
                    "en": "Money, writing and pressure. Find this: the signs of a simple imitation.",
                    "mk": "Парите, пишувањето и притисокот. Каде се наоѓа: делот за знаците на едноставна имитација.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë do të thotë kur një platformë dërgon njoftim se u futët në llogari nga një pajisje e re?",
                    "en": "What does it mean when a platform sends a notification about a login from a new device?",
                    "mk": "Што значи кога платформата испраќа известување за најава од нов уред?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Se llogaria u mbyll",
                            "en": "That the account was closed",
                            "mk": "Дека сметката е затворена",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Se dikush mund të jeti duke hyrë, dhe ti duhet ta shohësh menjëherë",
                            "en": "That someone may be logging in, and you need to see it at once",
                            "mk": "Дека некој може да се најавува и дека треба веднаш да го видиш тоа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Se pajisja u freskua",
                            "en": "That the device was refreshed",
                            "mk": "Дека уредот е освежен",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Se kukitë u fshinë",
                            "en": "That the cookies were cleared",
                            "mk": "Дека колачињата се избришани",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Njoftimi të lejon ta shohësh çfarë po ndodh. Ku gjendet: kur dikush merr llogarinë tënde.",
                    "en": "The notification lets you see what is happening. Find this: when someone takes your account.",
                    "mk": "Известувањето ти дозволува да видиш што се случува. Каде се наоѓа: делот кога некој ја зема твојата сметка.",
                },
            },
        ],
    },
    {
        "slug": "kujt-ta-flas-pas-ndihme",
        "index": 3,
        "duration_min": 8,
        "level": "advanced",
        "illustration": "kids/11-14/kujt-ta-flas-pas-ndihme.svg",
        "title": {
            "sq": "Kujt t'i flas kur më duhet ndihmë",
            "en": "Who I talk to when I need help",
            "mk": "На кого се обраќам кога ми треба помош",
        },
        "objectives": {
            "sq": [
                "Të njohin rendin e zinxhirit të ndihmës dhe të zgjedhin personin e parë të duhur.",
                "Të përdorin fjalë të thjeshta për të thënë se janë të shqetësuar ose nuk e dinë çfarë të bëjnë.",
                "Të kuptojnë se çfarë ndodh pas raportimit dhe pse kërkimi i ndihmës nuk është tradhti.",
            ],
            "en": [
                "Know the order of the help chain and pick the right first person.",
                "Use simple words to say that you are worried or that you do not know what to do.",
                "Understand what happens after a report and why asking for help is not betrayal.",
            ],
            "mk": [
                "Да го знаат редот на ланецот на помошта и да го изберат вистинскиот прв човек.",
                "Да користат едноставни зборови за да кажат дека се загрижени или дека не знаат што да направат.",
                "Да разберат што се случува по пријавата и зошто барањето помош не е предателство.",
            ],
        },
        "body_md": {
            "sq": """## Kush është njeriu i parë
Zinxhiri i ndihmës ka një rend: prindi ose kujdesi yt, mësuesi ose ndonjë i rritur i besuar, organizata që ka krijuar llogarinë dhe autoriteti për fëmijë në vendin ku jeton. Nëse rreziku është i madh dhe nuk mund të presësh përgjigje, mund të shkosh te një autoritet i rritur që punon me fëmijë. Rendi nuk është hierarki i detyrës, por rregull i thjeshtë: më afër fillon, më shpejt arrin.

## Si thua se të duhet ndihmë
Fjalët e para nuk kanë nevojë të jenë të përshtatshme. Jam i shqetësuar ose nuk e di se çfarë të bëj janë mjaftueshëm. Një i rritur që dëgjon jam i shqetësuar e dëgjon, ndërsa ai që preton të gjitha të thuhen saktë mund të hesht. Prandaj është mirë të kemi një fjalë të thjeshtë të paracaktuar që tregon se diçka nuk shkon, dhe ta përsërisim në çdo rast.

## Çfarë ndodh pas raportimit
Pas raportimit diçka ndodh gjithmonë: prindi ose mësuesi e dëgjon, kontrollon çfarë ndodhi dhe vendos çfarë të ndërmerrë. Askush nuk i heq të drejtat fëmijës për shkak të raportimit. Nuk ka penalizim për të qenë i qetë, sepse fëmija që fshihet ka më shumë gjëra për të fshehur. Prandaj raportimi nuk është ngritje e problemit, por fillim i zgjidhjes së tij.

## Kërkimi i ndihmës nuk është tradhti
Ndonjëherë fëmija mendon se duke thënë e kam bërë një gabim do t'i turpërojë veten ose familjen. Nuk është kështu. Është e vërtetë që ka bërë gabim, por është edhe më e rëndësishme të jetë i sigurt. Kur dikush dëgjon këtë fjalë, e kupton se diçka ka ndodhur dhe se fëmija ka nevojë të ndihmë, jo të akuzë. Kërkimi i ndihmës është shenjë force, jo dështim.""",
            "en": """## Who is the first person
The help chain has an order: a parent or carer, a teacher or a trusted adult, the organisation that created the account, and the child protection authority in the country where you live. If the risk is big and you cannot wait for an answer, you can go to an adult authority that works with children. The order is not a hierarchy of duties, it is a simple rule: the closer person starts first, the faster help arrives.

## How you say you need help
The first words do not have to be perfect. I am worried or I do not know what to do are enough. An adult who hears I am worried listens, while an adult waiting for everything to be said perfectly may stay silent. That is why it is good to have one simple default phrase that signals something is wrong, and to repeat it every time.

## What happens after you report
After a report something always happens: the parent or teacher listens, checks what happened and decides what to do. Nobody takes away the rights of the child because of the report. There is no penalty for being upset, because a child who hides has more to hide. A report is therefore not the start of trouble, it is the start of solving it.

## Asking for help is not betrayal
Sometimes a child thinks that saying I made a mistake will disappoint the family. It does not. It is true that a mistake was made, but it matters even more to be safe. When someone hears this sentence, they understand that something happened and that the child needs help, not an accusation. Asking for help is a sign of strength, not failure.""",
            "mk": """## Кој е првиот човек
Ланецот на помошта има ред: родител или старател, наставник или доверлив возрасен, организацијата што ја создала сметката и орган за заштита на деца во земјата каде што живееш. Ако ризикот е голем и не можеш да чекаш одговор, можеш да одиш кај возрасен орган кој работи со деца. Редот не е хиерархија на должностите, тоа е едноставно правило: поблискиот започнува прв, поскоро пристига помошта.

## Како се кажува дека ти треба помош
Првите зборови не мора да бидат совршени. Се плашам или не знам што да направа се доволни. Возрасен што го слуша се плашам навистина слуша, додека возрасен што чека сè да биде кажано совршено, може да остане тивок. Затоа е добро да имаме една едноставна фраза што означува дека нешто не е во ред, и да ја повторуваме секој пат.

## Што се случува по пријавата
По пријавата секогаш нешто се случува: родителот или наставникот слуша, проверува што се случило и одлучува што да преземе. Никој не ги одзема правата на детето затоа што пријавило. Нема казна за тоа што си загрижен, бидејќи детето што се крие има повеќе работи за криење. Затоа пријавата не е почеток на проблем, туку почеток на неговото решавање.

## Барањето помош не е предателство
Понекогаш детето мисли дека со речењето направив грешка ќе разочара семејството. Тоа не е така. Тоа е точно што направило грешка, но уште поважно е да биде безбедно. Кога некој го слуша ова речение, разбира дека нешто се случило и дека детето му треба помош, а не обвинување. Барањето помош е знак на храброст, а не на неуспех.""",
        },
        "storyboard": {
            "sq": [
                "Fëmija lexon një mesazh që e bën të ndihet pasigurt.",
                "Ai mendon cilat fjalë do t'i thotë prindit.",
                "Ai thërcret prindin dhe thotë se është i shqetësuar.",
                "Së bashku ata zgjidhin problemin pa e turpëruar fëmijën.",
            ],
            "en": [
                "The child reads a message that makes him feel unsafe.",
                "He thinks of the words he will say to his parent.",
                "He calls the parent and says he is worried.",
                "Together they solve the problem without shaming the child.",
            ],
            "mk": [
                "Детето чита порака што го наведува да се почувствува несигурно.",
                "Тој размислува кои зборови ќе му каже на родителот.",
                "Тој го зовува родителот и вели дека се загрижен.",
                "Заедно го решаваат проблемот без да го посрамат детето.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Fëmija 12 vjeç ka lexuar një mesazh që e ka bërë të shqetësohet, por nuk i thotë prindit sepse mendon se do t'i thotë se ka bërë gabim. Çfarë duhet bërë?",
                    "en": "A 12-year-old has read a message that made her worry, but she does not tell her parent because she thinks he will say she made a mistake. What should be done?",
                    "mk": "Детето на 12 години прочитало порака што го загрижило, но не му кажува на родителот затоа што мисли дека ќе му рече дека направило грешка. Што треба да се прави?",
                },
                "scenario_md": {
                    "sq": "Mesazhi ka ardhur në një grup ku dëshmitarët janë nxënës dhe njëri prej tyre ka kërkuar numrin e telefonit të fëmijës.",
                    "en": "The message arrived in a group where the members are classmates, and one of them has asked for the child's phone number.",
                    "mk": "Пораката пристигна во група каде што членовите се ученици и еден од нив го побара телефонскиот број на детето.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'i thuhet se e ka rregull të vet ta raportojë vetë, pa folur me askënd",
                            "en": "To tell her she has a rule to report it herself, without talking to anybody",
                            "mk": "Да ѝ се каже дека има правило сама да ја пријави, без да зборува со никој",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i thuhet se të thërrasë një rritur të besuar dhe të përdorë fjalët jam i shqetësuar",
                            "en": "To tell her to call a trusted adult and use the words I am worried",
                            "mk": "Да ѝ се каже да го зовува доверлив возрасен и да ги користи зборовите се загрижен сум",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "T'u thuhet prindëve të ndryshojnë rregullat e platformës",
                            "en": "To tell the parents to change the rules of the platform",
                            "mk": "Да им се каже на родителите да ги сменат правилата на платформата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i thuhet se raportimi mbyll gjithçka dhe se s'ka pse mërzitet",
                            "en": "To tell her that the report closes everything and there is no reason to worry",
                            "mk": "Да ѝ се каже дека пријавата затвора сè и дека нема зошто да се загрижува",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fjalët e thjeshta dhe një rritur i besuar. Ku gjendet: si thua se të duhet ndihmë.",
                    "en": "Simple words and a trusted adult. Find this: how you say you need help.",
                    "mk": "Едноставни зборови и доверлив возрасен. Каде се наоѓа: делот како се кажува дека ти треба помош.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është zinxhiri i ndihmës sipas leksionit?",
                    "en": "According to the lesson, what is the help chain?",
                    "mk": "Според уротот, кој е ланецот на помошта?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Vetëm prindi ose kujdesi",
                            "en": "Only a parent or carer",
                            "mk": "Само родителот или старателиот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Prindi ose kujdesi, mësuesi ose i rrituri i besuar, organizata që krijoi llogarinë dhe autoriteti për fëmijë",
                            "en": "A parent or carer, a teacher or trusted adult, the organisation that created the account, and the child protection authority",
                            "mk": "Родител или старател, наставник или доверлив возрасен, организацијата што ја создала сметката и орган за заштита на деца",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Vetëm administratori i platformës",
                            "en": "Only the platform administrator",
                            "mk": "Само администраторот на платформата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Shokët e klasës para të gjithëve",
                            "en": "Classmates before everyone else",
                            "mk": "Сокласниците пред сите останати",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Rendi fillon nga më afërti. Ku gjendet: kush është njeriu i parë.",
                    "en": "The order starts with the closest person. Find this: who is the first person.",
                    "mk": "Редот почнува од најблискиот. Каде се наоѓа: делот кој е првиот човек.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Kur një fëmijë raporton një ngjarje, askush nuk i heq të drejtat për shkak të raportimit.",
                    "en": "When a child reports an event, nobody takes away their rights because of the report.",
                    "mk": "Кога детето пријавува настание, никој не му ги одзема правата затоа што пријавило.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E saktë",
                            "en": "True",
                            "mk": "Тачно",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "E pasaktë",
                            "en": "False",
                            "mk": "Неточно",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Raportimi nuk është ngritje e problemit. Ku gjendet: çfarë ndodh pas raportimit.",
                    "en": "A report is not the start of trouble. Find this: what happens after you report.",
                    "mk": "Пријавата не е почеток на проблем. Каде се наоѓа: делот што се случува по пријавата.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cili nga këto është fjalë që një fëmijë mund ta thotë kur kërkohet ndihmë?",
                    "en": "Which of these could a child say when asking for help?",
                    "mk": "Кој од овае може да го каже детето кога бара помош?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Jam i shqetësuar",
                            "en": "I am worried",
                            "mk": "Се загрижен сум",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Nuk e di se çfarë të bëj",
                            "en": "I do not know what to do",
                            "mk": "Не знам што да направам",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kam nevojë të flas me dikë tani",
                            "en": "I need to talk to someone right now",
                            "mk": "Ми треба да зборувам со некој сега",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Këtë aplikacion s'më pëlqen, ta heq",
                            "en": "I do not like this app, remove it",
                            "mk": "Оваа апликација не ми се допаѓа, избриши ја",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fjalët e para nuk duhet të jenë të përshtatshme. Ku gjendet: si thua se të duhet ndihmë.",
                    "en": "The first words do not have to be perfect. Find this: how you say you need help.",
                    "mk": "Првите зборови не мора да бидат совршени. Каде се наоѓа: делот како се кажува дека ти треба помош.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse kërkimi i ndihmës nuk është tradhti?",
                    "en": "Why is asking for help not betrayal?",
                    "mk": "Зошто барањето помош не е предателство?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse fëmija që fshihet ka më shumë gjëra për të fshehur",
                            "en": "Because a child who hides has more to hide",
                            "mk": "Затоа што детето што се крие има повеќе работи за криење",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse fëmija duhet të dukër më i ri kur kërkohet ndihmë",
                            "en": "Because the child should look older when asking for help",
                            "mk": "Затоа што детето треба да изгледа постар кога бара помош",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse prindërit e detyrojnë të kërkojë ndihmë në çdo rast",
                            "en": "Because the parents force the child to ask for help every time",
                            "mk": "Затоа што родителите го принудуваат да бара помош секој пат",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse kërkimi i ndihmës e zgjidh gjithçka vetë",
                            "en": "Because asking for help solves everything on its own",
                            "mk": "Затоа што барањето помош самото си го решава сè",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fëmija që fshihet ka më shumë për të fshehur. Ku gjendet: çfarë ndodh pas raportimit.",
                    "en": "A child who hides has more to hide. Find this: what happens after you report.",
                    "mk": "Детето што се крие има повеќе за криење. Каде се наоѓа: делот што се случува по пријавата.",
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
            "sq": "Sipas këtij moduli, privatësia është në thelb:",
            "en": "According to this module, privacy is essentially:",
            "mk": "Според овој модул, приватноста суштински е:",
        },
        "scenario_md": {
            "sq": "Fëmija 13 vjeç ka disa aplikacione të instaluara dhe nuk e ka parë asnjë leje të vendndodhjes.",
            "en": "A 13-year-old has several apps installed and has not looked at any location permission.",
            "mk": "Детето на 13 години има неколку инсталирани апликации и не ги проверило дозволите за локација.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të mos përdorësh asnjë pajisje online",
                    "en": "To not use any device online",
                    "mk": "Да не се користи ниту еден уред онлајн",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kontrollosh cilat leje dhe çfarë informacioni ndahet, dhe t'i heqësh ato që s'janë të duhshme",
                    "en": "To check which permissions are given and what information is shared, and remove what is not needed",
                    "mk": "Да провери кои дозволи се дадени и какви информации се споделуваат, и да ги отстрани оние што не се потребни",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të fshish çdo gjurmë në fund të çdo dite",
                    "en": "To delete every trace at the end of each day",
                    "mk": "Да се брише секој траг на крајот на секој ден",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të mos kërkosh kurrë më në internet",
                    "en": "To never search online again",
                    "mk": "Да не се бара повеќе никогаш на интернет",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Privatësia është kontroll i vendimeve. Ku gjendet: privatësia si mjekësi.",
            "en": "Privacy is about controlling decisions. Find this: privacy as medicine.",
            "mk": "Приватноста е контрола на одлуките. Каде се наоѓа: делот за приватноста како лек.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cilat nga këto janë mbrojtje kryesore të identitetit dhe privatësisë online?",
            "en": "Which of these are key protections for online identity and privacy?",
            "mk": "Кои од овае се главни заштити на идентитетот и приватноста онлајн?",
        },
        "scenario_md": {
            "sq": "Një nxënëse 14 vjeç po rregullon llogarinë e saj pasi ndryshoi pajisjen.",
            "en": "A 14-year-old student is setting up her account after changing her device.",
            "mk": "Ученичка на 14 години ја наредува сметката откако го сменила уредот.",
        },
        "options": [
            {
                "label": {
                    "sq": "Verifikimi në dy hapa",
                    "en": "Two-step verification",
                    "mk": "Двостепената проверка",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Një pajisje e besuar për të marrë kodet",
                    "en": "One trusted device to receive codes",
                    "mk": "Еден доверлив уред за примање кодови",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Kontrolli i lejeve të vendndodhjes dhe të mikrofonit",
                    "en": "Control of location and microphone permissions",
                    "mk": "Контрола на дозволите за локација и микрофон",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Ndërrimi i emrit të llogarisë çdo javë",
                    "en": "Changing the account name every week",
                    "mk": "Менување на името на сметката секоја недела",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Dy hapa, pajisje e besuar dhe kontroll i lejeve. Ku gjendet: kontrolli i identitetit.",
            "en": "Two steps, a trusted device and permission control. Find this: the identity control part.",
            "mk": "Два чека, доверлив уред и контрола на дозволите. Каде се наоѓа: делот за контролата на идентитетот.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Një mik që fëmija e njeh vetëm online i dërgon mesazh: më jep fjalëkalimin tënd se dua të kontrolloj nëse llogaria jote është e sigurt. Çfarë duhet bërë?",
            "en": "A friend the child only knows online sends a message: give me your password, I want to check that your account is safe. What should be done?",
            "mk": "Пријател што детето го зна само онлајн испраќа порака: дај ми ја лозинката, сакам да проверам дали твојата сметка е безбедна. Што треба да се прави?",
        },
        "scenario_md": {
            "sq": "Mesazhi vjen në një aplikacion ku fëmija ka vetëm një mik online. Ai i kërkon fjalëkalimin dhe kodin që i vjen në telefon.",
            "en": "The message arrives in an app where the child has only one online friend. He asks for the password and for the code that arrives on the phone.",
            "mk": "Пораката пристига во апликација каде што детето има само еден онлајн пријател. Тој бара лозинка и кодот што доаѓа на телефонот.",
        },
        "options": [
            {
                "label": {
                    "sq": "T'i jepet fjalëkalimi, sepse është mik dhe duket e sigurt",
                    "en": "To give the password, because he is a friend and seems trustworthy",
                    "mk": "Да му се даде лозинката, бидејќи е пријател и изгледа доверлив",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të mos jepet asnjë fjalëkalim ose kod, të verifikohet me një kanal tjetër dhe t'i thuhet një rritur i besuar",
                    "en": "To give no password or code, to verify through another channel and to tell a trusted adult",
                    "mk": "Да не се даде никаква лозинка или код, да се провери преку друг канал и да се каже на доверлив возрасен",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të ndryshohet fjalëkalimi dhe t'i dërgohet me mesazh fjalëkalimi i ri",
                    "en": "To change the password and send the new one by message",
                    "mk": "Да се смени лозинката и да му се прати новата по порака",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të fshihet mesazhi për të mos e shqetësuar askënd",
                    "en": "To hide the message so nobody gets worried",
                    "mk": "Да се скрие пораката за да не се загрижи никој",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Asnjë fjalëkalim, verifikim tjetër kanal, një rritur i besuar. Ku gjendet: kontrolli i identitetit.",
            "en": "No password, another channel, a trusted adult. Find this: the identity control part.",
            "mk": "Без лозинка, друг канал, доверлив возрасен. Каде се наоѓа: делот за контролата на идентитетот.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Fjalët e para të një fëmijë që kërkon ndihmë duhet të jenë të plotë dhe të përshtatshme.",
            "en": "The first words of a child asking for help have to be complete and well phrased.",
            "mk": "Првите зборови на детето што бара помош мора да бидат комплетни и добро напишани.",
        },
        "scenario_md": {
            "sq": "Fëmija nuk gjen fjalë të mira për të filluar dhe thotë vetëm se nuk e di se çfarë të bëjë.",
            "en": "The child cannot find the right words to start and says only that she does not know what to do.",
            "mk": "Детето не може да најде вистински зборови за да започне и вели само дека не знае што да направи.",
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
            "sq": "Jam i shqetësuar mjafton për të filluar. Ku gjendet: si thua se të duhet ndihmë.",
            "en": "I am worried is enough to start. Find this: how you say you need help.",
            "mk": "Се загрижен сум е доволно за почеток. Каде се наоѓа: делот како се кажува дека ти треба помош.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Sipas këtij moduli, çfarë duhet bërë pas një raportimi nga një fëmijë?",
            "en": "According to this module, what should happen after a child reports something?",
            "mk": "Според овој модул, што треба да се случи по пријавата на детето?",
        },
        "scenario_md": {
            "sq": "Fëmija ka raportuar te prindi për një mesazh që i kërkonte të ndihmonte në një situatë të vështirë.",
            "en": "The child has reported to the parent about a message that asked for help in a difficult situation.",
            "mk": "Детето пријавило кај родителот за порака што барала помош во тешка ситуација.",
        },
        "options": [
            {
                "label": {
                    "sq": "Asgjë më shumë; raportimi mbyll çështjen",
                    "en": "Nothing more; the report closes the matter",
                    "mk": "Ништо повеќе; пријавата ја затвора прашањето",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kontrollohet çfarë ndodhi dhe të vendoset çfarë të ndërmerret, me të drejtat e fëmijës të ruajtura",
                    "en": "To check what happened and decide what to do, with the child's rights kept",
                    "mk": "Да се провери што се случило и да се одлучи што да се преземе, со правата на детето зачувани",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të pritet vetëm, sepse askush nuk ndryshon asgjë",
                    "en": "To only wait, because nobody changes anything",
                    "mk": "Само да се чека, бидејќи никој не менува ништо",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të ndryshojnë rregullat e llogarisë pa pyetur fëmijën",
                    "en": "To change the rules of the account without asking the child",
                    "mk": "Да се сменат правилата на сметката без да се праша детето",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Diçka ndodh gjithmonë dhe të drejtat mbeten. Ku gjendet: çfarë ndodh pas raportimit.",
            "en": "Something always happens and the rights stay. Find this: what happens after you report.",
            "mk": "Секогаш нешто се случува и правата остануваат. Каде се наоѓа: делот што се случува по пријавата.",
        },
    },
]
