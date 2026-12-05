"""Moduli m2-rrjetet — Rrjetet dhe Wi-Fi."""

LESSONS = [
    {
        "slug": "rrjetet-publike",
        "index": 1,
        "duration_min": 6,
        "title": {
            "sq": "Çfarë ndodh kur lidhesh me një rrjet publik",
            "en": "What happens when you join a public network",
            "mk": "Што се случува кога се приклучувате на јавна мрежа",
        },
        "objectives": {
            "sq": [
                "Të shpjegoj pse rrjeti i hotelit, kafejes apo universitetit nuk është rrjeti yt.",
                "Të dalloj çfarë mund ta shohë operatori i rrjetit dhe çfarë mbrojnë vetëm lidhjet e sigurta.",
                "Të zbatoj tre rregulla për të dhënat që përdor në një rrjet të panjohur.",
            ],
            "en": [
                "To explain why the hotel, café or university network is not your network.",
                "To tell apart what the network operator can see and what only secure connections protect.",
                "To apply three rules for the data you handle on an unknown network.",
            ],
            "mk": [
                "Да го објаснам зошто мрежата на хотелот, кафето или универзитетот не е вашата мрежа.",
                "Да разликувам што може да го види операторот на мрежата и што го штијат само сигурните врски.",
                "Да ги применам трите правила за податоците што ги користим на непозната мрежа.",
            ],
        },
        "body_md": {
            "sq": "## Çfarë është një rrjet publik\n\nRrjeti i hotelit, kafejes apo universitetit është një router i përbashkët: të gjitha pajisjet ndërtojnë një rrjet të vetëm për të shpërndarë internetin. Kur lidheni, pajisja merr një adresë të brendshme dhe e kalon trafikun përmes routerit të hotelit. Para se të kaloni në internet shfaqet një faqe ku kërkohen të dhëna ose kushte përdorimi; kjo quhet portali captive. Është e zakonshme dhe e ligjshme, por është edhe vendi ku mësohen zakonet e gabuar: njerëzit lidhen me një emër rrjeti pa e pyetur kush e ka vënë.\n\n## Çfarë mund ta shohë operatori i rrjetit\n\nNë një rrjet pa kriptim, operatori dhe çdokush në të njëjtin rrjet mund ta shohin trafikun nga pajisja juaj: cilat faqe po hapni, sa gjatë qëndroni dhe çfarë kalon pa kriptim. Kjo nuk kërkon haker të aftë, por thjesht logjistikë të zakonshme. Lidhja e sigurë e faqeve mbron përmbajtjen, prandaj fjalëkalimi i punës që vendosni mbi një faqe me https është i mbrojtur. Por ajo nuk mbron gjithçka: emrin e rrjetit që po ndani, orarin tuaj dhe çdo aplikacion që nuk përdor kriptim.\n\n## Kur rreziku bëhet i pranishëm\n\nRreziku më i madh nuk është rrjeti, por gjërat që lidhen pa pyetje. Telefoni ruan rrjetet me emra të njohur dhe u lidhet vetë, edhe në hotel. Një laptop mund të ketë gjithashtu aktive rrjetet e printuesit dhe të bashkëpunesit. Kur dikush krijon një rrjet me të njëjtin emër, pajisja juaj lidhet me të pa asnjë paralajmërim. Edhe dritarja “kërko në rrjet” ose “kontrollo pajisjet e lidhura” mund të fshihet nga vetë pajisja juaj.\n\n## Shembull praktik\n\nNjë punonjës në konferencë në hotel hap laptop-in për të dërguar një prezantim. Telefoni i tij lidhet vetë me rrjetin “Hotel-Guest” me një kod që stafi e shkruan në tabelën e pranimit. Gjithçka duket normale: faqe me kushte përdorimi, kod, pastaj internet. Megjithatë, ai hyn në panelin e punës dhe fut fjalëkalimin. Lidhja e sigurë e faqes e mbron atë, por sesioni i hapur mbetet i dukshëm për çdokush në të njëjtin rrjet dhe askush nuk kontrollon cilësinë e asaj pajisjeje.\n\n## Rregullat për të dhënat në rrjet publik\n\nTri rregulla të thjeshta mbullojnë shumicën e rrezikut. E para: puna, banka dhe dokumentet me të dhëna personale bëhen në një rrjet të besuar ose përmes tunelit të sigurt të punës, jo në Wi-Fi të hotelit. E dyta: nuk pranohet asnjë rrjet me emër të ngjashëm me një që e njohni, edhe nëse fjalëkalimi duket i saktë. E treta: nëse nuk mund ta shmangni rrjetin publik, e shkarkoni punën mbi celularin tuaj dhe ndezni një hotspot vetë, kështu lidhja juaj nuk kalon nëpër rrjetin e huaj.",
            "en": "## What a public network actually is\n\nThe network in a hotel, a café or a university is one shared router: every device joins a single network whose only purpose is to distribute internet access. When you join, your device receives an internal address and sends its traffic through the hotel's router. Before you reach the internet, a page appears asking for details or terms of use; this is called a captive portal. It is normal and legitimate, but it is also the place where bad habits are learned: people connect to a network name without ever asking who set it up.\n\n## What the network operator can see\n\nOn a network without encryption, the operator and anyone else on the same network can see the traffic leaving your device: which pages you open, how long you stay, and whatever content travels unencrypted. This requires no skilled attacker, only ordinary infrastructure. A secure connection protects the content of the pages, so the work password you type into an https page is protected. But it does not protect everything: the name of the network you are on, your working hours, and any application that does not encrypt its traffic.\n\n## When the risk becomes real\n\nThe biggest risk is not the network itself, but the things that connect without asking. A phone remembers networks by name and joins them on its own, even in a hotel. A laptop may keep the printer network and the office network saved. When someone creates a network with the same name, your device joins it without a single warning. Even the “find my network” or “connected devices” panel can be hidden by the very device you are using.\n\n## A practical example\n\nAn employee at a conference in a hotel opens the laptop to send a presentation. His phone joins a network called “Hotel-Guest” by itself, with a code the hotel staff wrote on the reception board. Everything looks normal: a terms page, the code, then internet access. He signs in to the work panel and types his password. The secure connection of the page protects it, but the open session stays visible to anyone on the same network, and nobody checked the quality of that device.\n\n## Rules for data on a public network\n\nThree simple rules cover most of the risk. First: work, banking and documents with personal data are done on a trusted network or through the secure work tunnel, not on hotel Wi-Fi. Second: never accept a network whose name is similar to one you know, even when the password looks right. Third: if you cannot avoid the public network, move the work to your phone and switch on your own hotspot, so your traffic never crosses the foreign network.",
            "mk": "## Што навистина е јавна мрежа\n\nМрежата во хотел, кафе или на универзитет е еден заеднички рутер: сите уреди се вклучуваат во една мрежа со единствена цел да се распредели интернетот. Кога се приклучувате, вашиот уред добива внатрешна адреса и го испраќа сообраќајот преку хотелскиот рутер. Пред да стигнете до интернетот се појавува страница што бара податоци или услови за користење; тоа се вика captive портал. Тоа е нормално и легитимно, но тоа е и местото каде се учат лошите навики: луѓето се поврзуваат со име на мрежа без никогаш да прашат кој ја поставил.\n\n## Што може да го види операторот на мрежата\n\nВо мрежа без шифрирање, операторот и секој друг на истата мрежа можат да го видат сообраќајот што го напушта вашиот уред: кои страници ги отворате, колку долго останувате и што содржина минува без шифрирање. За тоа не е потребен вешт нападувач, само обична инфраструктура. Безбедната врска ги штити содржините на страниците, па работната лозинка што ја внесувате во https страница е заштитена. Но таа не штити сè: името на мрежата на која сте, вашиот работен распоред и секоја апликација што не шифрира сообраќај.\n\n## Кога ризикот станува реален\n\nНајголемиот ризик не е мрежата, туку работите што се поврзуваат без прашање. Телефонот ги памети мрежите по име и се поврзува сам, дури и во хотел. Лаптопот може да ги чува мрежата на принтерот и на канцеларијата запаметени. Кога некој создава мрежа со исто име, вашиот уред се поврзува со неа без ниту едно предупредување. Дури и панелот „пронајди ја мојата мрежа“ може да биде скриен од самиот уред што го користите.\n\n## Практичен пример\n\nВработен на конференција во хотел го отвора лаптопот за да испрати презентација. Телефонот сам се поврзува со мрежата „Hotel-Guest“ со код што персоналот го запишал на таблицата за прием. Сè изгледа нормално: страница со услови, кодот, па потоа интернет. Тој се најавува на работниот панел и ја внесува лозинката. Безбедната врска на страницата ја штити, но отворената сесија останува видлива за секој на истата мрежа и никој не проверува со какв квалитет е тој уред.\n\n## Правила за податоците на јавна мрежа\n\nТри едноставни правила го покриваат поголемиот дел од ризикот. Прво: работата, банката и документите со лични податоци се прават на доверлива мрежа или преку сигурниот работен тунел, а не на хотелскиот Wi-Fi. Второ: никогаш не се прифаќа мрежа со име слично на некоја што ја знаете, дури и ако лозинката изгледа точно. Трето: ако не можете да ја избегнете јавната мрежа, пренесете ја работата на вашиот телефон и вклучете сопствен хотспот, па вашиот сообраќај никогаш не минува низ туѓата мрежа.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë mbron lidhja e sigurë (https) dhe çfarë nuk mbron?",
                    "en": "What does a secure connection (https) protect, and what does it not protect?",
                    "mk": "Што го штити сигурната врска (https), а што не го штити?",
                },
                "scenario_md": {
                    "sq": "Puntuesi hap një faqe pune në rrjetin e hotelit dhe shikon adresën e rrjetit që përdor.",
                    "en": "An employee opens a work page on the hotel network and looks at the network name in use.",
                    "mk": "Вработенот отвора работна страница на хотелската мрежа и го гледа името на мрежата што ја користи.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Mbron vetëm përmbajtjen e faqeve; nuk mbron emrin e rrjetit që po ndani",
                            "en": "It protects the content of the pages; it does not hide the name of the network you are on",
                            "mk": "Го штити содржината на страниците; не го крие името на мрежата на која сте",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Mbron gjithçka, përfshirë emrin e rrjetit dhe orarin tuaj",
                            "en": "It protects everything, including the network name and your working hours",
                            "mk": "Го штити сè, вклучително името на мрежата и вашиот работен распоред",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk mbron asgjë, sepse vetëm VPN-ja mbron të dhënat",
                            "en": "It protects nothing, because only a VPN protects data",
                            "mk": "Не штити ништо, бидејќи само VPN ги штити податоците",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Mbron vetëm të dhënat që dërgohen, jo faqet që hapni",
                            "en": "It protects only the data you send, not the pages you open",
                            "mk": "Го штити само податокот што го испраќате, не страниците што ги отворате",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Siguria e faqes nuk fsheh metadatat e rrjetit. Ku gjendet: në pjesën “Çfarë mund ta shohë operatori i rrjetit”.",
                    "en": "Page security does not hide network metadata. Find this: in the section “What the network operator can see”.",
                    "mk": "Безбедноста на страницата не ги крие метаподатоците на мрежата. Каде се наоѓа: во делот „Што може да го види операторот на мрежата“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat nga këto tregojnë rrezik që lidhja juaj në rrjet publik të mos jetë e sigurt? (zgjidh të gjitha që vlejnë)",
                    "en": "Which of these show a risk that your connection on a public network is not safe? (choose all that apply)",
                    "mk": "Кои од овие покажуваат ризик дека вашата врска на јавна мрежа не е безбедна? (изберете ги сите што важат)",
                },
                "scenario_md": {
                    "sq": "Telefoni lidhet vetë me rrjetin me emër të njohur, ndërsa laptop-i ende ka ruajtur rrjetin e printuesit.",
                    "en": "The phone joins a known network name by itself, while the laptop still keeps the printer network saved.",
                    "mk": "Телефонот сам се поврзува со познато име на мрежа, а лаптопот сè уште го чува мрежата на принтерот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Pajisja lidhet automatikisht me rrjetin me emër të njohur, pa asnjë njoftim",
                            "en": "The device joins a known network name automatically, without any notice",
                            "mk": "Уредот автоматски се поврзува со познато име на мрежа, без никакво известување",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Operatori i rrjetit mund të shohë cilat faqe po hapni dhe sa gjatë qëndroni",
                            "en": "The network operator can see which pages you open and how long you stay",
                            "mk": "Операторот на мрежата може да види кои страници ги отворате и колку долго останувате",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Faqet janë gjithmonë të sigurta sepse janë faqe të njohura të institucioneve",
                            "en": "The pages are always safe because they are well-known institutional pages",
                            "mk": "Страниците се секогаш безбедни бидејќи се познати страници на институциите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Rrjeti i universitetit është automatikisht më i sigurt se ai i hotelit",
                            "en": "The university network is automatically safer than the hotel one",
                            "mk": "Универзитетската мрежа автоматски е посигурна од хотелската",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Lidhja e vetëkudhet dhe pa kriptim janë rreziqet reale. Ku gjendet: në pjesën “Kur rreziku bëhet i pranishëm”.",
                    "en": "Automatic joining and unencrypted traffic are the real risks. Find this: in the section “When the risk becomes real”.",
                    "mk": "Автоматското поврзување и нешифрираниот сообраќај се вистинските ризици. Каде се наоѓа: во делот „Кога ризикот станува реален“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një punonjës në konferencë në hotel duhet të hyjë në panelin e punës. Telefoni i tij lidhet vetë me rrjetin “Hotel-Guest” me një kod që stafi i hotelit ka shkruar në tabelën e pranimit. Çfarë do t’i këshillonit ju?",
                    "en": "An employee at a hotel conference needs to sign in to the work panel. His phone joins the network “Hotel-Guest” on its own, with a code the hotel staff wrote on the reception board. What would you advise?",
                    "mk": "Вработен на конференција во хотел треба да се најави на работниот панел. Неговиот телефон сам се поврзува со мрежата „Hotel-Guest“, со код што персоналот на хотелот го запишал на таблицата за прием. Што би му советувале?",
                },
                "scenario_md": {
                    "sq": "Puntuesi ka vetëm këtë rrjet përpara dhe i duhet të përfundujë parazantimin brenda orës.",
                    "en": "The employee has only this network available and must finish the presentation within the hour.",
                    "mk": "Вработенот има само оваа мрежа на располагање и мора да ја заврши презентацијата во рок од еден час.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të kryejë punën përmes hotspot-it të vet, ose të presë derisa të ketë një rrjet të besuar",
                            "en": "To do the work through his own hotspot, or to wait until a trusted network is available",
                            "mk": "Да ја заврши работата преку сопствениот хотспот, или да почека докато има доверлива мрежа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të hyjë menjëherë, sepse faqja ka simbolin e sigurisë dhe kodi erdhi nga hoteli",
                            "en": "To sign in immediately, because the page shows the padlock and the code came from the hotel",
                            "mk": "Да се најави веднаш, бидејќи страницата има катиница и кодот доаѓаше од хотелот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të krijojë një rrjet me të njëjtin emër që stafi i hotelit ta shohë më mirë",
                            "en": "To create a network with the same name so the hotel staff sees him better",
                            "mk": "Да создаде мрежа со исто име за персоналот на хотелот да го види подобро",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të dërgojë fjalëkalimin e punës me email tek kolegët për ta ruajtur",
                            "en": "To email his work password to colleagues to keep it safe",
                            "mk": "Да ја испрати работната лозинка по е-пошта на колегите за да ја чува",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Tre rregullat themelore zbatohen njësoj në çdo situatë. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.",
                    "en": "The three basic rules apply in every situation. Find this: in the section “Rules for data on a public network”.",
                    "mk": "Трите основни правила важат во секоја ситуација. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Në një rrjet publik është e sigurt të lidhni automatikisht me rrjetin e hotelit, sepse emri i tij është i shkruar në tabelën e pranimit.",
                    "en": "On a public network it is safe to join the hotel network automatically, because its name is written on the reception board.",
                    "mk": "На јавна мрежа е безбедно да се приклучите автоматски на хотелската мрежа, бидејќи името е напишано на таблицата за прием.",
                },
                "scenario_md": {
                    "sq": "Stafi i hotelit shkruan emrin e rrjetit dhe një kod të rastësishëm në një tabelë pranimi.",
                    "en": "The hotel staff writes the network name and a random code on a reception board.",
                    "mk": "Персоналот на хотелот го запишува името на мрежата и случаен код на таблица за прием.",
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
                    "sq": "Emri i rrjetit nuk dëshmon kush e ka ngritur. Ku gjendet: në pjesën “Kur rreziku bëhet i pranishëm”.",
                    "en": "A network name does not prove who set it up. Find this: in the section “When the risk becomes real”.",
                    "mk": "Името на мрежата не докажува кој ја поставил. Каде се наоѓа: во делот „Кога ризикот станува реален“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është rregulli më i sigurt kur duhet të punosh në një rrjet publik?",
                    "en": "What is the safest rule when you have to work on a public network?",
                    "mk": "Која е најбезбедната правило кога треба да работите на јавна мрежа?",
                },
                "scenario_md": {
                    "sq": "Puntuesi ka vetëm një laptop dhe një telefon, dhe nuk ka qasje në asnjë rrjet privat.",
                    "en": "The employee has only a laptop and a phone, and no access to any private network.",
                    "mk": "Вработенот има само лаптоп и телефон и нема пристап до никаква приватна мрежа.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të përdorësh hotspot-in e telefonit ose rrjetin e sigurt të punës, jo Wi-Fi-në e hotelit",
                            "en": "To use your phone hotspot or the trusted work network, not the hotel Wi-Fi",
                            "mk": "Да користите хотспот на телефонот или доверливата работна мрежа, а не хотелскиот Wi-Fi",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të përdorësh Wi-Fi-në e hotelit, por të mos punosh me të dhëna personale",
                            "en": "To use the hotel Wi-Fi, but to avoid working with personal data",
                            "mk": "Да користите хотелскиот Wi-Fi, но да не работите со лични податоци",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkosh kodin e rrjetit nga çdo punonjës që ndodhet atje",
                            "en": "To ask the other employees for the network code",
                            "mk": "Да го побарате мрежниот код од секој вработен што е таму",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të lidhesh me rrjetin që ka emrin më të ngjashëm me atë të shtëpisë",
                            "en": "To join the network whose name is most similar to your home network",
                            "mk": "Да се приклучите на мрежата чие име е најслично со вашата домашна мрежа",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Lidhja e sigurt vjen nga pajisja juaj, jo nga rrjeti i huaj. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.",
                    "en": "The secure connection comes from your own device, not from the foreign network. Find this: in the section “Rules for data on a public network”.",
                    "mk": "Безбедната врска доаѓа од вашиот уред, не од туѓата мрежа. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.",
                },
            },
        ],
    },
    {
        "slug": "rrjeti-reme-dhe-vpn",
        "index": 2,
        "duration_min": 7,
        "title": {
            "sq": "Rrjeti i rremë dhe VPN-ja",
            "en": "The evil twin and the VPN",
            "mk": "Лажниот близнак и VPN",
        },
        "objectives": {
            "sq": [
                "Të përcaktoj se si ndërtohet një rrjet i rremë dhe çfarë e dallon nga rrjeti i vërtetë.",
                "Të shpjegoj çfarë bën VPN-ja dhe çfarë nuk bën.",
                "Të zgjedh rastet kur VPN-ja është e nevojshme dhe kur është vetëm mashtrim.",
            ],
            "en": [
                "To identify how an evil twin network is built and what sets it apart from the real one.",
                "To explain what a VPN does and what it does not do.",
                "To decide when a VPN is genuinely needed and when it is only a sales pitch.",
            ],
            "mk": [
                "Да го утврдам како се гради лажна мрежа и што ја одликува од вистинската.",
                "Да го објаснам што прави VPN и што не прави.",
                "Да одлучам кога VPN навистина е потребен и кога е само продажба.",
            ],
        },
        "body_md": {
            "sq": "## Si ndërtohet rrjeti i rremë\n\nRrjeti i rremë (në anglisht “evil twin”) është një rrjet Wi-Fi që imito një rrjet që ekziston vërtet: të njëjtin emër, ndonjëherë të njëjtin tip ekrani dhe të njëjtën shpejtësi. Ndërtimi nuk kërkon aftësi të veçanta: mjafton një router i vogël dhe një laptop. Sulmuesi e vendos pranë vërtetit dhe pret që pajisjet të lidhen me të. Kur telefoni juaj i njohur emrin e rrjetit, ai e lidhet automatikisht me atë që duket më i forti, pra me rrjetin e rremë. Nga ai moment, trafiku kalon nëpër pajisjen e sulmuesit, i cili mund ta shohë, ta ndryshojë ose ta bllokojë.\n\n## Shenjat paralajmëruese\n\nShenja më e dukshme është paralajmërimi i certifikatës: faqja e bankës ose e postës elektronike thotë se lidhja nuk është e sigurt, sepse rrjeti i rremë nuk ka certifikatën e vërtetë. Shenja të tjera janë më pak të dukshme: emri që dallohet vetëm nga një shkronjë ose një pikë, mungesa e internetit në një rrjet që duhet të funksionojë, dhe faqe që kërkojnë informacion që asnjë portal i vërtetë nuk kërkon, si numrin e kartës bankare. Askush nuk duhet të jetë gjeni për t’i parë: rregulla e vetme e sigurt është të mos hysh në një rrjet që nuk e ke verifikuar.\n\n## Çfarë është VPN-ja\n\nVPN-ja krijon një tunel të kriptuar ndërmjet pajisjes suaj dhe një serveri që i besoni. Trafiku nuk kalon më i hapur nëpër rrjetin publik, por i paketuar dhe i fshehur brenda tunelit, kështu dikush në të njëjtin Wi-Fi nuk e sheh. VPN-ja nuk e bën pajisjen të pastër, nuk e mbron nga phishing-i dhe nuk e zgjidh problemin e një pajisjeje të infektuar.\n\n## Kur ndihmon dhe kur nuk ndihmon\n\nNdihmon kur lidheni me një rrjet publik dhe duhet të punoni, kur organizata juaj kërkon dalje nga rrjeti i brendshëm, dhe kur nuk doni që hoteli të shohë cilat faqe hapni. Nuk ndihmon kundër faqeve të rreme, kundër fjalëkalimeve të vjedhura dhe kundër asaj që dikush ju bind të instaloni diçka. Kujdes edhe te VPN-të falas me reklama: shpesh ato mbledhin dhe shpërndajnë të dhënat e përdoruesve, prandaj përdorni vetëm një ofrues të njohur ose VPN-në e organizatës suaj.\n\n## Shembull praktik\n\nNjë punonjëse takohet me një klient në një kafene. Telefoni i saj lidhet vetë me rrjetin “Cafe-Free”. Faqja e bankës shfaq një paralajmërim certifikate, por ajo ka nxitur nga një mesazh që thotë se rrjeti kërkon verifikim të ri. Nëse hyn, fut fjalëkalimin dhe kodin, të dhënat shkojnë te personi që e ka ngritur rrjetin. Nëse fillon nga telefoni, ndez hotspot-in e vet dhe lidhet me rrjetin e klientit vetëm për faqen që duhet, rreziku bie ndjeshëm.",
            "en": "## How an evil twin is built\n\nAn evil twin is a Wi-Fi network that imitates a network that really exists: the same name, sometimes the same screen and the same speed. Building one requires no special skill: a small router and a laptop are enough. The attacker places it next to the genuine one and waits for devices to join. When your phone recognises the network name, it connects automatically to whichever looks stronger, which is the fake one. From that moment the traffic passes through the attacker’s device, which can watch it, change it or block it.\n\n## The warning signs\n\nThe most visible sign is a certificate warning: the bank page or the webmail says the connection is not secure, because the fake network does not hold the genuine certificate of the site. Other signs are subtler: a name that differs by one letter or a single dot, no internet on a network that should work, and pages that ask for information no real portal would request, such as a bank card number. You do not need to be an expert to notice them: the only safe rule is not to trust a network you have not verified.\n\n## What a VPN is\n\nA VPN creates an encrypted tunnel between your device and a server you trust. Traffic no longer crosses the public network in the open, but it is packaged and hidden inside the tunnel, so someone on the same Wi-Fi cannot read it. A VPN does not clean your device, does not protect you from phishing and does not fix a compromised machine.\n\n## When it helps and when it does not\n\nIt helps when you join a public network and have to work, when your organisation requires you to reach internal systems, and when you do not want the hotel to see which pages you open. It does not help against fake websites, stolen passwords, or against someone convincing you to install something. Be careful with free VPNs full of ads: they often collect and resell user data, so use a known provider or the VPN of your organisation.\n\n## A practical example\n\nAn employee meets a client in a café. Her phone joins the network “Cafe-Free” on its own. The bank page shows a certificate warning, but she has been urged on by a message saying the network requires a new verification. If she signs in and types the password and the code, the data goes to whoever built the network. If she starts from her phone, switches on her own hotspot and uses the client’s network only for the one page she needs, the risk drops sharply.",
            "mk": "## Како се гради лажниот близнак\n\nЛажниот близнак (англиски „evil twin“) е Wi-Fi мрежа што ја имитира мрежа која навистина постои: исто име, понекогаш ист тип на екран и иста брзина. Изградбата не бара посебни вешти: доволно се мал рутер и лаптоп. Нападувачот го поставува до вистинскиот и чека уредите да се приклучат. Кога вашиот телефон го препознава името на мрежата, тој автоматски се приклучува кон оној што изгледа посилна, односно на лажната. Од тој момент сообраќајот минува низ уредот на нападувачот, кој може да го гледа, да го менува или да го блокира.\n\n## Предупредувачките знаци\n\nНајвидливиот знак е предупредувањето за сертификатот: страницата на банката или на електронската пошта вели дека врската не е безбедна, бидејќи лажната мрежа го нема вистинскиот сертификат. Другите знаци се посуптилни: име што се разликува само по една буква или точка, нема интернет на мрежа што треба да работи, и страници што бараат податоци што ниту еден вистински портал не ги бара, како бројот на банковска карта. Не треба да бидете експерт за да ги забележите: единственото безбедно правило е да не му верувате на мрежа што не сте ја провериле.\n\n## Што е VPN\n\nVPN создава шифриран тунел меѓу вашиот уред и сервер на кој му доверувате. Сообраќајот повеќе не минува отворено низ јавната мрежа, туку е спакован и скриен во тунелот, па некој на истата Wi-Fi мрежа не може да го прочита. VPN не го чисти уредот, не заштитува од фишинг и не го решава проблемот со заразен уред.\n\n## Кога помага и кога не помага\n\nПомага кога се приклучувате на јавна мрежа и треба да работите, кога вашата организација бара пристап до внатрешни системи, и кога не сакате хотелот да ги види страниците што ги отворате. Не помага против лажни веб-страници, против украдени лозинки и против некој кој убедува да инсталирате нешто. Внимавајте и со бесплатните VPN со реклами: тие често собираат и продаваат податоци на корисниците, па користe само познат провајдер или VPN-то на вашата организација.\n\n## Практичен пример\n\nВработена има средба со клиент во кафе. Нејзиниот телефон сам се приклучува на мрежата „Cafe-Free“. Страницата на банката покажува предупредување за сертификатот, но таа е поттикната од порака што вели дека мрежата бара нова проверка. Ако се најави и ги внесе лозинката и кодот, податоците остануваат кај оној што ја поставил мрежата. Ако почне од својот телефон, ја вклучи сопствената мрежа и на клиентската мрежа ја отвори само страницата што ја треба, ризикот многу опаѓа.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Telefoni juaj lidhet vetë me një rrjet të quajtur “Cafe-Free”. Cila është shenja më e fortë se mund të jetë rrjet i rremë?",
                    "en": "Your phone joins a network called “Cafe-Free” on its own. Which sign most strongly suggests an evil twin?",
                    "mk": "Вашиот телефон сам се приклучува на мрежа наречена „Cafe-Free“. Кој знак најсилно укажува дека е тоа лажен близнак?",
                },
                "scenario_md": {
                    "sq": "Rrjeti është i hapur, pa fjalëkalim, dhe faqja e bankës shfaq një paralajmërim certifikate.",
                    "en": "The network is open, with no password, and the bank page shows a certificate warning.",
                    "mk": "Мрежата е отворена, без лозинка, а страницата на банката покажува предупредување за сертификат.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Faqja shfaq një paralajmërim për certifikatën e faqes",
                            "en": "The page shows a warning about the site certificate",
                            "mk": "Страницата покажува предупредување за сертификатот на страницата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Emri i rrjetit përmban fjalën “Free”",
                            "en": "The network name contains the word “Free”",
                            "mk": "Името на мрежата го содржи зборот „Free“",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Rrjeti kërkon një kod para se të hapet interneti",
                            "en": "The network asks for a code before the internet opens",
                            "mk": "Мрежата бара код пред да се отвори интернетот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Rrjeti është më i ngadaltë se zakonisht",
                            "en": "The network is slower than usual",
                            "mk": "Мрежата е поспора од обично",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Certifikata e vërtetë nuk mund të kopjohet, prandaj del paralajmërimi. Ku gjendet: në pjesën “Shenjat paralajmëruese”.",
                    "en": "A genuine certificate cannot be copied, so the warning appears. Find this: in the section “The warning signs”.",
                    "mk": "Вистинскиот сертификат не може да се копира, па се јавува предупредувањето. Каде се наоѓа: во делот „Предупредувачките знаци“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cili nga këto janë shenja paralajmëruese për një rrjet të rremë? (zgjidh të gjitha që vlejnë)",
                    "en": "Which of these are warning signs of an evil twin network? (choose all that apply)",
                    "mk": "Кои од овие се предупредувачки знаци за лажна мрежа? (изберете ги сите што важат)",
                },
                "scenario_md": {
                    "sq": "Emri i rrjetit është një karakter më i shkurtër se ai që prisni dhe një faqe kërkon numrin e kartës.",
                    "en": "The network name is one character shorter than expected, and one page asks for a card number.",
                    "mk": "Името на мрежата е за еден знак пократко од очекуваното, а една страница бара број на карта.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Emri i rrjetit është pothuajse i njëjtë me një rrjet që e përdorni rregullisht",
                            "en": "The network name is almost identical to one you use regularly",
                            "mk": "Името на мрежата е речиси идентично со една што ја користите редовно",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Faqet hapen me një paralajmërim për certifikatën",
                            "en": "The pages open with a certificate warning",
                            "mk": "Страниците се отвораат со предупредување за сертификатот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një faqe kërkon informacion që asnjë portal i vërtetë nuk kërkon",
                            "en": "A page asks for information that no real portal would request",
                            "mk": "Една страница бара податоци што ниту еден вистински портал не ги бара",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Interneti nuk funksionon fare në atë rrjet",
                            "en": "The internet does not work at all on that network",
                            "mk": "Интернетот воопшто не работи на таа мрежа",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Interneti i thyer është problem teknik, jo shenjë mashtrimi. Ku gjendet: në pjesën “Shenjat paralajmëruese”.",
                    "en": "Broken internet is a technical fault, not a sign of deception. Find this: in the section “The warning signs”.",
                    "mk": "Испорнатиот интернет е технички дефект, а не знак за измама. Каде се наоѓа: во делот „Предупредувачките знаци“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Në një kafe, dikush ofron një “VPN falas” që duhet instaluar brenda një minute për të hyrë në internetin e falas. Çfarë do t’i këshillonit një punonjësi?",
                    "en": "In a café, someone offers a “free VPN” that must be installed within a minute to reach free internet. What would you advise an employee?",
                    "mk": "Во кафе, некој нуди „бесплатен VPN“ што треба да се инсталира за една минута за да се добие бесплатен интернет. Што би му советувале на вработен?",
                },
                "scenario_md": {
                    "sq": "Oferta vjen nga një punonjës i panjohur që ju kërkon të ndërtoni një kod në telefon.",
                    "en": "The offer comes from an unknown person who asks you to type a code on your phone.",
                    "mk": "Понудата доаѓа од непознато лице што бара да внесете код на телефонот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të mos instalohet asgjë; të përdoret vetëm VPN e njohur ose e organizatës, ose fare pa VPN",
                            "en": "To install nothing, and to use only a known VPN or the company one, or no VPN at all",
                            "mk": "Да не се инсталира ништо, да се користи само познат VPN или оној на организацијата, или воопшто без VPN",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të instalohet menjëherë, sepse një VPN falas është gjithmonë i sigurt",
                            "en": "To install it immediately, because a free VPN is always safe",
                            "mk": "Да се инсталира веднаш, бидејќи бесплатниот VPN секогаш е безбеден",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të instalohet vetëm nëse aplikacioni kërkon leje vetëm për internet",
                            "en": "To install it only if the app asks for internet permission alone",
                            "mk": "Да се инсталира само ако апликацијата бара дозвола единствено за интернет",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të jepet kodi i kërkuar për të kontrolluar se a funksionon VPN-ja",
                            "en": "To give the requested code to check that the VPN works",
                            "mk": "Да се даде бараниот код за да се провери дали VPN работи",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Instalimi i pakontrolluar është rreziku, jo mungesa e VPN-së. Ku gjendet: në pjesën “Kur ndihmon dhe kur nuk ndihmon”.",
                    "en": "The uncontrolled installation is the risk, not the missing VPN. Find this: in the section “When it helps and when it does not”.",
                    "mk": "Ризикот е во неконтролираната инсталација, а не во отсуството на VPN. Каде се наоѓа: во делот „Кога помага и кога не помага“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një VPN ju mbron plotësisht nga phishing-i dhe nga faqet e rreme.",
                    "en": "A VPN protects you fully against phishing and fake websites.",
                    "mk": "VPN целосно ве заштитува од фишинг и од лажни веб-страници.",
                },
                "scenario_md": {
                    "sq": "Mesazhi ju ofron një punë të shpejtë dhe kërkon të hyni në një faqe përmes një lidhjeje të re.",
                    "en": "A message offers you a quick job and asks you to open a page through a new link.",
                    "mk": "Пораката ви нуди брза работа и бара да отворите страница преку нова врска.",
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
                    "sq": "VPN-ja mbron lidhjen, jo besueshmërinë e faqes. Ku gjendet: në pjesën “Çfarë është VPN-ja”.",
                    "en": "A VPN protects the connection, not the trustworthiness of the site. Find this: in the section “What a VPN is”.",
                    "mk": "VPN ја штити врската, а не довербата во страницата. Каде се наоѓа: во делот „Што е VPN“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Kur është e dobishme VPN-ja në punë? (zgjidh të gjitha që vlejnë)",
                    "en": "When is a VPN genuinely useful at work? (choose all that apply)",
                    "mk": "Кога VPN навистина е корисен на работа? (изберете ги сите што важат)",
                },
                "scenario_md": {
                    "sq": "Organizata ka një rregull të shkruar për daljen nga rrjeti i brendshëm kur punon jashtë zyrës.",
                    "en": "The organisation has a written rule about reaching internal systems when working away from the office.",
                    "mk": "Организацијата има писмено правило за пристап до внатрешните системи кога се работи надвор од канцеларијата.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kur duhet të lidheni me një rrjet publik për punë të ndjeshme",
                            "en": "When you must join a public network for sensitive work",
                            "mk": "Кога мора да се приклучите на јавна мрежа за деликатна работа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kur politika e organizatës kërkon dalje nga rrjeti i brendshëm",
                            "en": "When the organisation policy requires reaching internal systems",
                            "mk": "Кога политиката на организацијата бара пристап до внатрешните системи",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kur nuk doni që hoteli të shohë cilat faqe hapni",
                            "en": "When you do not want the hotel to see which pages you open",
                            "mk": "Кога не сакате хотелот да ги види страниците што ги отворате",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kur doni të hapni një faqe që mendoni se është mashtrim",
                            "en": "When you want to open a page you suspect is a fake one",
                            "mk": "Кога сакате да отворите страница за која мислите дека е лажна",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "VPN-ja ndryshon rrugën e trafikut, jo kështu edhe besueshmërinë e faqes. Ku gjendet: në pjesën “Kur ndihmon dhe kur nuk ndihmon”.",
                    "en": "A VPN changes the route of the traffic, not the trustworthiness of the page. Find this: in the section “When it helps and when it does not”.",
                    "mk": "VPN го менува патот на сообраќајот, а не и довербата во страницата. Каде се наоѓа: во делот „Кога помага и кога не помага“.",
                },
            },
        ],
    },
    {
        "slug": "routeri-hotspoti-dhe-puna",
        "index": 3,
        "duration_min": 7,
        "title": {
            "sq": "Routeri i shtëpisë, hotspot-i dhe puna në distancë",
            "en": "The home router, the hotspot and remote work",
            "mk": "Домашниот рутер, хотспотот и работата од далечина",
        },
        "objectives": {
            "sq": [
                "Të siguroj routerin e shtëpisë me fjalëkalim të fortë, kriptim të fortë dhe përditësime të rregullta.",
                "Të përdor hotspot-in personal si mjet të sigurt dhe me kufi.",
                "Të ndajë rrjetin e punës nga rrjeti personal për të mbrojtur të dhënat e kompanisë.",
            ],
            "en": [
                "To secure the home router with a strong password, strong encryption and regular updates.",
                "To use a personal hotspot as a safe and limited tool.",
                "To separate the work network from the personal one in order to protect company data.",
            ],
            "mk": [
                "Да го обезбедам домашниот рутер со силна лозинка, силно шифрирање и редовни ажурирања.",
                "Да го користам личниот хотспот како безбедно и ограничено средство.",
                "Да ги одвојам работната мрежа од личната за да ги заштитам податоците на компанијата.",
            ],
        },
        "body_md": {
            "sq": "## Routeri i shtëpisë\n\nRouteri është porta e shtëpisë suaj drejt internetit dhe, njëkohësisht, i gjithë rrjetit familjar. Me një konfigurim të gabuar ai bëhet pikërisht ajo që duhet një sulmues: hapje për botën e jashtë. Tri veprime e bëjnë të sigurt. E para, ndryshoni fjalëkalimin e paracaktuar të administratorit, që zakonisht është gjithmonë i njëjtë për të gjitha modelet. E dyta, zgjidhni një fjalëkalim Wi-Fi të fortë dhe përdorni kriptimin më të ri që routeri mbështet. E treta, përditësoni firmware-në: versionet e vjetra kanë dobësi të njohura që prodhuesi i ka rregulluar, dhe routerët e vjetër janë jashtë mbështetjes së prodhuesit.\n\n## Hotspot-i personal\n\nHotspot-i i telefonit është më i sigurt se Wi-Fi-ja e hotelit, sepse lidhja kalon drejtpërdrejt nga telefoni juaj dhe jo nëpër një rrjet të huaj. Por nuk është magjike: telefonit i duhet një fjalëkalim i fortë, duhet fikur kur nuk përdoret, dhe duhet ruajtur vetëm pajisjet që i besoni. Mos e ndani lidhjen me hotspote me miqtë ose me persona që nuk njihni, sepse çdo pajisje e lidhur shikon rrjetin dhe mund të shohë punën që bëni.\n\n## Ndarja e punës nga jeta personale\n\nKur punon nga shtëpia, rrjeti juaj është pjesë e asaj që ju identifikon para organizatës. Ndajini: përdorni rrjetin e punës për pajisjet e punës dhe rrjetin e vizitorëve për telefonin personal, ose vendosni një router të veçantë për punën. Mos e lidhni rrjetin personal me rrjetin e punës me një kabllo ose me ndarje të lidhjeve, sepse kjo i lejon një pajisje të infektuar të arrijë deri te skedarët e kompanisë. Edhe mbi rrjetin tuaj personal, rregullat e organizatës për të dhënat mbeten në fuqi.\n\n## Shembull praktik\n\nNjë punonjëse punon nga shtëpia me një router që i ka dhënë shërbimi teknik i kompanisë. Routeri ka fjalëkalimin e paracaktuar të administratorit, Wi-Fi në WPA2 dhe firmware të vitit të kaluar. Një fqinjë e viziton dhe i kërkohet të lidhet me internet. Për të ndihmuar, punonjësja jep fjalëkalimin e Wi-Fi-së dhe shtron një kabllo nga routeri te laptopi i fqinjës për të shkarkuar një skedar të madh. Të gjitha këto janë hapa që krijojnë një rrugë të hapur drejt rrjetit të punës.\n\n## Përmbledhje\n\nRouteri i shtëpisë mbrohet me fjalëkalim, kriptim dhe përditësime. Hotspot-i personal është alternativë e sigurt ndaj rrjetit publik, por vetëm me rregulla. Rrjeti i punës dhe ai personal mbeten të ndara, sepse një pajisje e huazuar nuk duhet të arrijë te asgjë që i takon kompanisë.",
            "en": "## The home router\n\nThe router is the door of your home to the internet and, at the same time, to the whole family network. With the wrong settings it becomes exactly what an attacker wants: an opening to the outside world. Three actions make it safe. First, change the default administrator password, which is usually the same for every model. Second, choose a strong Wi-Fi password and use the newest encryption the router supports. Third, update the firmware: old versions have known weaknesses that the manufacturer has fixed, and older routers are no longer supported by the maker.\n\n## The personal hotspot\n\nA phone hotspot is safer than hotel Wi-Fi, because the connection goes directly from your phone instead of through a foreign network. But it is not magic: the phone needs a strong password, it should be switched off when it is not in use, and only devices you trust should be allowed to join. Do not share the hotspot with friends or with people you do not know, because every connected device can see the network and may see the work you are doing.\n\n## Separating work from personal life\n\nWhen you work from home, your network is part of what identifies you to the organisation. Keep them apart: use the work network for work devices and the guest network for your personal phone, or put a separate router in place for work. Do not bridge the personal network to the work network with a cable or with connection sharing, because that lets an infected device reach the company files. Even on your personal network, the organisation’s rules for data still apply.\n\n## A practical example\n\nAn employee works from home with a router provided by the company’s technical service. The router still has the default administrator password, Wi-Fi on WPA2 and firmware from last year. A relative visits and asks to connect to the internet. To help, the employee gives out the Wi-Fi password and plugs a cable from the router to the relative’s laptop to download a large file. Every one of those steps opens a path towards the work network.\n\n## Summary\n\nThe home router is protected with a password, encryption and updates. The personal hotspot is a safe alternative to a public network, but only with rules. The work network and the personal one stay separate, because a borrowed device must never reach anything that belongs to the company.",
            "mk": "## Домашниот рутер\n\nРутерот е вратата на вашиот дом кон интернетот и, во исто време, кон целата семејна мрежа. Со погрешни поставки тој станува токму тоа што му треба на нападувачот: отвор на надвор. Три постапки го прават безбеден. Прво, сменете ја стандардната лозинка на администраторот, која обично е иста за сите модели. Второ, изберете силна Wi-Fi лозинка и користите го најновото шифрирање што го поддржува рутерот. Трето, ажурирајте го фирмверот: старите верзии имаат познати слабости што произведувачот ги поправил, а постарите рутери повеќе не се поддржани.\n\n## Личниот хотспот\n\nХотспотот на телефонот е посигурен од хотелскиот Wi-Fi, бидејќи врската оди директно од вашиот телефон, а не преку туѓа мрежа. Но тоа не е магија: телефонот му треба силна лозинка, треба да се гаси кога не се користи, и само уредите на кои им верувате треба да имаат дозвола да се приклучат. Не го делите хотспотот со пријатели или со непознати, бидејќи секој поврзан уред ја гледа мрежата и може да ја види работата што ја правите.\n\n## Одвојување на работата од личниот живот\n\nКога работите од дома, вашата мрежа е дел од тоа што ве идентификува пред организацијата. Одвојте ги: користете ја работната мрежа за работните уреди и мрежата за гости за личниот телефон, или поставете одделен рутер за работата. Не ја поврзувайте личната мрежа со работната со кабел или со делење на врската, бидејќи тако заразен уред може да стигне до компаниските податоци. Дури и на вашата лична мрежа, правилата на организацијата за податоците остануваат важечки.\n\n## Практичен пример\n\nВработена работи од дома со рутер што го дала техничката служба на компанијата. Рутерот сè уште ја има стандардната лозинка на администраторот, Wi-Fi на WPA2 и фирмвер од минатата година. Роднина ја посетува и бара да се приклучи на интернет. За да помогне, вработената ја дава Wi-Fi лозинката и вклучува кабел од рутерот во лаптопот на роднината за да преземе голема датотека. Секој од тие чекори отвора пат кон работната мрежа.\n\n## Во кратко\n\nДомашниот рутер се заштитува со лозинка, шифрирање и ажурирања. Личниот хотспот е безбедна алтернатива на јавната мрежа, но само со правила. Работната и личната мрежа остануваат одвоени, бидејќи позајмен уред никогаш не смее да стигне до ништо што му припаѓа на компанијата.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është hapi i parë kur instaloni routerin e shtëpisë?",
                    "en": "What is the first step when you set up a home router?",
                    "mk": "Кој е првиот чекор кога го поставувате домашниот рутер?",
                },
                "scenario_md": {
                    "sq": "Routeri sapo është nxjerrë nga kutija dhe ende nuk është konfiguruar fare.",
                    "en": "The router has just been taken out of the box and is not configured at all.",
                    "mk": "Рутерот штото излезе од кутијата сè уште воопшто не е конфигуриран.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të ndryshoni fjalëkalimin e paracaktuar të administratorit dhe të zgjidhni fjalëkalim të fortë për Wi-Fi",
                            "en": "To change the default administrator password and to choose a strong Wi-Fi password",
                            "mk": "Да ја смените стандардната лозинка на администраторот и да изберете силна Wi-Fi лозинка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshoni vetëm emrin e rrjetit që të mos zbulohet se është shtëpia juaj",
                            "en": "To change only the network name so nobody finds out it is your home",
                            "mk": "Да го смените само името на мрежата за да не се открие дека е вашиот дом",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mbani fjalëkalimin e paracaktuar për që ta mbani mend lehtë",
                            "en": "To keep the default password so that you can remember it easily",
                            "mk": "Да ја задржите стандардната лозинка за да ја паметите лесно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të vendosni një fjalëkalim sa më i shkurtër për të hyrë më shpejt",
                            "en": "To set a password as short as possible so you connect faster",
                            "mk": "Да поставите најможно кратка лозинка за да се поврзувате побрзо",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fjalëkalimi i paracaktuar është i njohur nga të gjithë. Ku gjendet: në pjesën “Routeri i shtëpisë”.",
                    "en": "The default password is known to everyone. Find this: in the section “The home router”.",
                    "mk": "Стандардната лозинка ја знае сите. Каде се наоѓа: во делот „Домашниот рутер“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat nga këto janë praktika të sakta për të mbajtur të sigurt routerin e shtëpisë? (zgjidh të gjitha që vlejnë)",
                    "en": "Which of these are correct practices for keeping the home router secure? (choose all that apply)",
                    "mk": "Кои од овие се точни практики за одржување на безбедноста на домашниот рутер? (изберете ги сите што важат)",
                },
                "scenario_md": {
                    "sq": "Routeri është tre vjet i vjetër dhe punon mirë, ndërsa interneti nuk prishet dot.",
                    "en": "The router is three years old and works fine, and the internet has not broken.",
                    "mk": "Рутерот е три години стар и работи добро, а интернетот не се расипува.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të përditësohet firmware-i i routerit",
                            "en": "To update the router firmware",
                            "mk": "Да се ажурира фирмверот на рутерот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të përdoret kriptimi më i ri që routeri mbështet",
                            "en": "To use the newest encryption the router supports",
                            "mk": "Да се користи најновото шифрирање што го поддржува рутерот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshohet fjalëkalimi i paracaktuar i administratorit",
                            "en": "To change the default administrator password",
                            "mk": "Да ја смените стандардната лозинка на администраторот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të aktivizohet WPS për të lidhur më shpejt pa fjalëkalim",
                            "en": "To enable WPS so you can connect faster without a password",
                            "mk": "Да се вклучи WPS за да се поврзувате побрзо без лозинка",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "WPS e lejon lidhje pa fjalëkalim, prandaj është rrezik. Ku gjendet: në pjesën “Routeri i shtëpisë”.",
                    "en": "WPS allows connecting without a password, which is a risk. Find this: in the section “The home router”.",
                    "mk": "WPS дозволува поврзување без лозинка, што е ризик. Каде се наоѓа: во делот „Домашниот рутер“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Në një udhëtim pune, punonjësi ndez hotspot-in e telefonit për të lidhur laptopin dhe për të shkarkuar një skedar të punës. Çfarë duhet të kujdeset?",
                    "en": "On a work trip, an employee switches on the phone hotspot to connect a laptop and download a work file. What should they watch out for?",
                    "mk": "На деловно патување, вработенот го вклучува хотспотот на телефонот за да поврзе лаптоп и да преземе работна датотека. На што треба да внимава?",
                },
                "scenario_md": {
                    "sq": "Në hapësirë ka edhe një kolegë dhe një fëmijë që kërkojnë gjithashtu internet.",
                    "en": "In the space there are also a colleague and a child who both want internet access.",
                    "mk": "Во просторијата се наоѓаат и колега и дете што и двете бараат пристап до интернет.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të lidhë vetëm pajisjet e besuara, të përdorë fjalëkalim të fortë dhe ta fikë hotspot-in pas përdorimit",
                            "en": "To allow only trusted devices, to use a strong password, and to switch the hotspot off after use",
                            "mk": "Да дозволи само доверливи уреди, да користи силна лозинка и да го гаси хотспотот по употребата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndajë hotspot-in me të gjithë në hapësirë që të mos duhet të shpjegojë",
                            "en": "To share the hotspot with everyone in the space so he does not have to explain",
                            "mk": "Да го сподели хотспотот со сите во просторијата за да не мора да објаснува",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ruajë hotspot-in aktiv gjatë gjithë ditës për rastet e papritura",
                            "en": "To keep the hotspot active all day in case of emergencies",
                            "mk": "Да го држи хотспотот активен цел ден за неочекувани случаи",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të vendosë fjalëkalim që përmban emrin e qytetit për ta mbajtur mend",
                            "en": "To set a password containing the city name so he can remember it",
                            "mk": "Да постави лозинка што го содржи името на градот за да ја памети",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Hotspot-i mbron vetëm kur rregullat zbatohen. Ku gjendet: në pjesën “Hotspot-i personal”.",
                    "en": "A hotspot protects you only when the rules are followed. Find this: in the section “The personal hotspot”.",
                    "mk": "Хотспотот заштитува само кога правилата се почитуваат. Каде се наоѓа: во делот „Личниот хотспот“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një hotspot personal është i sigurt vetëm nëse fjalëkalimi i tij është i fortë dhe vetëm pajisjet e besuara mund të lidhen me të.",
                    "en": "A personal hotspot is safe only if its password is strong and only trusted devices can join it.",
                    "mk": "Личниот хотспот е безбеден само ако лозинката е силна и само доверливи уреди можат да се приклучат на него.",
                },
                "scenario_md": {
                    "sq": "Hotspot-i mbetet i ndezur gjithë mbrëmjeni në tavolinë e punës së hotelit.",
                    "en": "The hotspot stays switched on all evening on the hotel desk.",
                    "mk": "Хотспотот останува включен цела вечер на рецепцијата на хотелот.",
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
                    "sq": "Hotspot-i pa fjalëkalim është i hapur për çdokënd. Ku gjendet: në pjesën “Hotspot-i personal”.",
                    "en": "A hotspot without a password is open to anyone. Find this: in the section “The personal hotspot”.",
                    "mk": "Хотспот без лозинка е отворен за секогој. Каде се наоѓа: во делот „Личниот хотспот“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cila është mënyra më e mirë për të mbrojtur të dhënat e punës kur punon nga shtëpia?",
                    "en": "What is the best way to protect work data when you work from home?",
                    "mk": "Кој е најдобриот начин да ги заштитите работните податоци кога работите од дома?",
                },
                "scenario_md": {
                    "sq": "Në shtëpi ka një telefon personal, një tablet fëmijër dhe një laptop pune.",
                    "en": "At home there is a personal phone, a children’s tablet and a work laptop.",
                    "mk": "Дома има личен телефон, детски таблет и работен лаптоп.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të përdoret rrjeti i vizitorëve për pajisjet personale dhe një rrjet i veçantë për punën, pa i lidhur njëra me tjetrën",
                            "en": "To use the guest network for personal devices and a separate network for work, without bridging them",
                            "mk": "Да ја користите мрежата за гости за личните уреди и одделна мрежа за работата, без да се поврзуваат",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të lidhet telefoni personal me rrjetin e punës që të shkarkohet më shpejt",
                            "en": "To connect the personal phone to the work network so downloads are faster",
                            "mk": "Да се поврже личниот телефон со работната мрежа за побрзо преземање",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të përdoret një rrjet i vetëm për të gjitha pajisjet për shkak të thjeshtësisë",
                            "en": "To use a single network for all devices for the sake of simplicity",
                            "mk": "Да се користи една мрежа за сите уреди поради едноставноста",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndërpritet puna çdo herë kur ndryshon rrjeti",
                            "en": "To pause the work every time the network changes",
                            "mk": "Да се запира работата секој пат кога се менува мрежата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ndarja e rrjeteve e ndalon rrugën nga pajisja e huazuar te puna. Ku gjendet: në pjesën “Ndarja e punës nga jeta personale”.",
                    "en": "Separating the networks blocks the path from a borrowed device to the work. Find this: in the section “Separating work from personal life”.",
                    "mk": "Одвојувањето на мрежите го блокира патот од позајмениот уред до работата. Каде се наоѓа: во делот „Одвојување на работата од личниот живот“.",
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
            "sq": "Cili nga këto është rregulli më i sigurt kur duhet të punosh në rrjetin publik të universitetit?",
            "en": "Which of these is the safest rule when you have to work on a public university network?",
            "mk": "Која е најбезбедната правило кога треба да работите на јавната мрежа на универзитетот?",
        },
        "scenario_md": {
            "sq": "Biblioteka ofron një rrjet pa fjalëkalim dhe punonjësit janë në mesin e një shumicës së nxënësve.",
            "en": "The library offers a network without a password, and employees are in the middle of a crowd of students.",
            "mk": "Библиотеката нуди мрежа без лозинка, а вработените се наоѓаат меѓу голем број студенти.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të shkarkoni punën në telefon dhe të përdorni hotspot-in e tij",
                    "en": "To move the work to your phone and use its hotspot",
                    "mk": "Да ја пренесете работата на телефонот и да го користите неговиот хотспот",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të përdorni rrjetin e universitetit me një fjalëkalim të fortë, sepse fjalëkalimi e mbron çdo mashtrim",
                    "en": "To use the university network with a strong password, because the password blocks every deception",
                    "mk": "Да ја користите мрежата на универзитетот со силна лозинка, бидејќи лозинката ја блокира секоја измама",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të përdorni rrjetin e universitetit vetëm për lexim, sepse leximi nuk ka rrezik",
                    "en": "To use the university network for reading only, because reading carries no risk",
                    "mk": "Да ја користите мрежата на универзитетот само за читање, бидејќи читањето носи нема ризик",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kërkoni nga biblioteka një kod që ndryshohet çdo orë",
                    "en": "To ask the library for a code that changes every hour",
                    "mk": "Да побарате од библиотеката код што се менува секој час",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Rrjeti publik nuk bëhet i sigurt me fjalëkalim. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.",
            "en": "A public network does not become safe because of a password. Find this: in the section “Rules for data on a public network”.",
            "mk": "Јавната мрежа не станува безбедна со лозинка. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cili nga këto masa zvogëlojnë rrezikun kur punoni në një rrjet të panjohur? (zgjidh të gjitha që vlejnë)",
            "en": "Which of these measures reduce the risk when you work on an unknown network? (choose all that apply)",
            "mk": "Кои од овие мерки ја намалуваат ризикот кога работите на непозната мрежа? (изберете ги сите што важат)",
        },
        "scenario_md": {
            "sq": "Gjatë një udhëtimi pune, pajisja duhet të lidhet me një rrjet që nuk është ai i kompanisë.",
            "en": "During a work trip, the device has to connect to a network that is not the company one.",
            "mk": "За време на деловно патување, уредот мора да се поврзе со мрежа што не е компаниската.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të lidheni vetëm pasi ta verifikoni emrin dhe pronarin e rrjetit",
                    "en": "To connect only after verifying the name and the owner of the network",
                    "mk": "Да се приклучите само по проверка на името и сопственикот на мрежата",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të përdorni një VPN të besuar nga organizata juaj",
                    "en": "To use a trusted VPN from your organisation",
                    "mk": "Да користите доверлив VPN од вашата организација",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të shmangni hyrjen në llogaritë sensitive gjatë qëndrimit në rrjet publik",
                    "en": "To avoid signing in to sensitive accounts while on the public network",
                    "mk": "Да избегнувате најава на чувствителни сметки додека сте на јавната мрежа",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të aktivizoni lidhjen automatike me çdo rrjet me emër të njohur",
                    "en": "To enable automatic connection to every known network name",
                    "mk": "Да ја вклучите автоматската врска со секоја позната мрежа",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Lidhja automatike e shmangur, ndërsa VPN-ja e besuar e shton. Ku gjendet: në pjesën “Kur ndihmon dhe kur nuk ndihmon”.",
            "en": "Automatic joining removed, while a trusted VPN adds protection. Find this: in the section “When it helps and when it does not”.",
            "mk": "Автоматското поврзување е отстрането, а доверливиот VPN додава заштита. Каде се наоѓа: во делот „Кога помага и кога не помага“.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Një punonjëse në konferencë duhet të shkarkojë një skedar konfidencial nga paneli i punës. Rrjeti i hotelit kërkon që të regjistroheni me email-in tuaj përpara se të shfaqet interneti. Çfarë do t’i këshillonit ju?",
            "en": "An employee at a conference must download a confidential file from the work panel. The hotel network asks you to sign in with your email before the internet appears. What would you advise?",
            "mk": "Вработена на конференција мора да преземе доверлива датотека од работниот панел. Хотелската мрежа бара да се најавите со вашата е-пошта пред да се појави интернетот. Што би ѝ советувале?",
        },
        "scenario_md": {
            "sq": "Prezantimi fillon pas një gjyshe dhe punonjësja ka vetëm një telefon dhe një laptop.",
            "en": "The presentation starts in half an hour and the employee has only a phone and a laptop.",
            "mk": "Презентацијата започнува за половина час, а вработената има само телефон и лаптоп.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të ndezë hotspot-in e telefonit dhe ta shkarkojë skedarin nga paneli i punës atje",
                    "en": "To switch on the phone hotspot and download the file from the work panel there",
                    "mk": "Да го вклучи хотспотот на телефонот и да ја преземе датотеката од работниот панел таму",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të regjistrohet me email-in e punës që të kalojë më shpejt",
                    "en": "To sign in with her work email to get through faster",
                    "mk": "Да се најави со работната е-пошта за да помине побрзо",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të lidhet me rrjetin që ka emrin e hotelit, sepse skedari nuk është i rëndësishëm",
                    "en": "To join the network with the hotel’s name, because the file is not important",
                    "mk": "Да се приклучи на мрежата со името на хотелот, бидејќи датотеката не е важна",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kërkojë nga një kolegë që ka qenë atje më parë kodin e rrjetit",
                    "en": "To ask a colleague who has been there before for the network code",
                    "mk": "Да побара од колега што порано бил таму мрежниот код",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Të dhënat konfidenciale nuk kalojnë në rrjet të panjohur. Ku gjendet: në pjesën “Rregullat për të dhënat në rrjet publik”.",
            "en": "Confidential data should not travel over an unknown network. Find this: in the section “Rules for data on a public network”.",
            "mk": "Доверливите податоци не треба да патуваат низ непозната мрежа. Каде се наоѓа: во делот „Правила за податоците на јавна мрежа“.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Një VPN e fsheh adresën tuaj të IP nga rrjeti publik dhe e kripton lidhjen me serverin e VPN-së.",
            "en": "A VPN hides your IP address from the public network and encrypts the connection to the VPN server.",
            "mk": "VPN ја крие вашата IP адреса од јавната мрежа и го шифрира поврзокот со серверот на VPN.",
        },
        "scenario_md": {
            "sq": "Në një rrjet publik pa kriptim, një VPN e vendos mes pajisjes dhe serverit të vet.",
            "en": "On an unencrypted public network, a VPN places itself between the device and its server.",
            "mk": "На нешифрана јавна мрежа, VPN се поставува меѓу уредот и серверот.",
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
            "sq": "Tuneli i kriptuar fshihet nga rrjeti lokal. Ku gjendet: në pjesën “Çfarë është VPN-ja”.",
            "en": "The encrypted tunnel is hidden from the local network. Find this: in the section “What a VPN is”.",
            "mk": "Шифрираниот тунел е скриен од локалната мрежа. Каде се наоѓа: во делот „Што е VPN“.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Pse duhet përditësuar firmware-i i routerit të shtëpisë?",
            "en": "Why should the firmware of the home router be updated?",
            "mk": "Зошто треба да се ажурира фирмверот на домашниот рутер?",
        },
        "scenario_md": {
            "sq": "Routeri punon normalisht dhe interneti nuk ka pasur probleme që në fillim.",
            "en": "The router works normally and the internet has not had problems so far.",
            "mk": "Рутерот работи нормално и интернетот до сега немал проблеми.",
        },
        "options": [
            {
                "label": {
                    "sq": "Sepse përditësimet mbyllin dobësitë e siguritet të zbuluara në versionet e vjetra",
                    "en": "Because updates close the security weaknesses found in old versions",
                    "mk": "Затоа што ажурирањата ги затвораат слабостите во безбедноста откриени во старите верзии",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Sepse përditësimet e bëjnë gjithmonë Wi-Fi-në më të shpejtë",
                    "en": "Because updates always make the Wi-Fi faster",
                    "mk": "Затоа што ажурирањата секогаш го забрзуваат Wi-Fi",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Sepse firmware-i nuk nevojitet fare për routerët modernë",
                    "en": "Because firmware is not needed at all for modern routers",
                    "mk": "Затоа што фирмверот воопшто не е потребен за модерните рутери",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Sepse përditësimet heqin nevojën e fjalëkalimit",
                    "en": "Because updates remove the need for a password",
                    "mk": "Затоа што ажурирањата ја отстрануваат потребата од лозинка",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Versionet e vjetra kanë dobësi të njohura dhe të rregulluara. Ku gjendet: në pjesën “Routeri i shtëpisë”.",
            "en": "Old versions carry known weaknesses that have been fixed. Find this: in the section “The home router”.",
            "mk": "Старите версии носат познати слабости што се поправени. Каде се наоѓа: во делот „Домашниот рутер“.",
        },
    },
]
