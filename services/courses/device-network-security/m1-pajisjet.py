"""Moduli m1-pajisjet — Pajisjet dhe përditësimet."""

LESSONS = [
    {
        "slug": "perditesimet-e-sigurise",
        "index": 1,
        "duration_min": 6,
        "title": {
            "sq": "Pse janë të rëndësishme përditësimet e sigurisë",
            "en": "Why security updates matter",
            "mk": "Зошто се важни безбедносните ажурирања",
        },
        "objectives": {
            "sq": [
                "Të dalloni përditësimin e sigurisë nga përditësimi i funksionit",
                "Të aktivizoni përditësimet automatike dhe t'i kontrolloni rregullisht",
                "Të shmangni instalimin e përditësimeve nga lidhje në mesazhe",
            ],
            "en": [
                "Tell a security update apart from a feature update",
                "Turn on automatic updates and check them regularly",
                "Avoid installing updates from links that arrive by message",
            ],
            "mk": [
                "Да ја разликувате безбедносното ажурирање од ажурирањето со нови можности",
                "Да ги вклучите автоматските ажурирања и редовно да ги проверувате",
                "Да го избегнувате инсталирањето ажурирања од линкови во пораки",
            ],
        },
        "body_md": {
            "sq": """## Përditësimi i sigurisë, jo thjesht një version i ri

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
""",
            "en": """## Security updates, not just a new version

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
""",
            "mk": """## Безбедносно ажурирање, не само нова верзија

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
""",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë është një përditësim i sigurisë?",
                    "en": "What is a security update?",
                    "mk": "Што е безбедносно ажурирање?",
                },
                "scenario_md": {
                    "sq": "Telefoni juaj tregon një njoftim për version të ri. Duhet të zgjidhni nëse do ta shkarkoni.",
                    "en": "Your phone shows a notice for a new version. You must decide whether to download it.",
                    "mk": "Телефонот ви покажува известување за нова верзија. Треба да одлучите дали да ја преземате.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Një version që mbulon një dobësi të njohur dhe e mbyll",
                            "en": "A release that covers a known weakness and closes it",
                            "mk": "Верзија што ја покрива познатата слабост и ја затвора",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një version që shton vetëm funksione të reja si kamera më e mirë",
                            "en": "A release that only adds new features such as a better camera",
                            "mk": "Верзија што додава само нови можности, како подобра камера",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Një version që fshihet automatikisht nga prodhuesi",
                            "en": "A release that is hidden automatically by the manufacturer",
                            "mk": "Верзија што автоматски се крие од производителот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ai mbyll një derë që tashmë dihet nga të gjithë. Ku gjendet: te seksioni 'Përditësimi i sigurisë, jo thjesht një version i ri'.",
                    "en": "It closes a gap that everybody already knows about. Find this: in the section 'Security updates, not just a new version'.",
                    "mk": "Тој го затвора пробел што веќе го знаат сите. Каде се наоѓа: во делот „Безбедносно ажурирање, не само нова верзија”.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cili janë vendet ku duhet kontrolluar për përditësime? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Which places must be checked for updates? Select all options that apply.",
                    "mk": "Кои места треба да се проверуваат за ажурирања? Изберете ги сите точни одговори.",
                },
                "scenario_md": {
                    "sq": "Lista e punëve nuk ka shënuar askënd për përditësimet e muajit të kaluar.",
                    "en": "The work checklist does not mention any updates from last month.",
                    "mk": "Листата на задачите не споменува ниту едно ажурирање од минатиот месец.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sistemi operativ i telefonit dhe i laptopit",
                            "en": "The operating system of the phone and the laptop",
                            "mk": "Оперативниот систем на телефонот и на лаптопот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Shfletuesi dhe programi i email-it",
                            "en": "The browser and the email application",
                            "mk": "Прелистувачот и апликацијата за е-пошта",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Vetëm aplikacionet e bankës",
                            "en": "Only the banking applications",
                            "mk": "Само банкарските апликации",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Routeri dhe firmware-i i tij",
                            "en": "The router and its firmware",
                            "mk": "Рутерот и неговиот фирмвер",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Tre burime kërkojnë kontroll të rregullt; banka nuk është i vetmi. Ku gjendet: te lista 'Nga vijnë përditësimet'.",
                    "en": "Three sources need a regular check, and the bank is not one of them. Find this: in the list 'Where updates come from'.",
                    "mk": "Три извори бараат редовна проверка, а банката не е еден од нив. Каде се наоѓа: во листата „Од каде доаѓаат ажурирањата”.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një punonjëse merr mesazh nga numri i rrjetit të punës: “Përditësimi i sistemit, kliko këtu brenda një ore”. Telefoni i saj është dy versione mbrapa. Çfarë duhet bërë?",
                    "en": "An employee gets a message from the work network number: “System update, click here within an hour”. Her phone is two versions behind. What should she do?",
                    "mk": "Една вработена добива порака од бројот на работната мрежа: „Ажурирање на системот, кликнете тука во рок од еден час”. Нејзиниот телефон е за две верзии назад. Што треба да направи?",
                },
                "scenario_md": {
                    "sq": "Mesazhi duket si njoftim i rregullt nga sektori i IT, me logon e kompanisë në krye dhe detyrën afatfundit brenda.",
                    "en": "The message looks like a regular notice from the IT department, with the company logo on top and a deadline inside.",
                    "mk": "Пораката изгледа како редовно известување од ИТ одделението, со логото на компанијата на врвот и рокот во текстот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të klikojë menjëherë lidhjen para se të skadojë afati",
                            "en": "To click the link right away before the deadline expires",
                            "mk": "Да го кликне линкот веднаш пред да истече рокот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të verifikojë njoftimin nga kanali zyrtar i IT-së dhe të përditësojë pajisjen vetë",
                            "en": "To verify the notice through the official IT channel and update the device herself",
                            "mk": "Да ја провери известувањето преку официјалниот ИТ канал и самата да го ажурира уредот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ta fshijë mesazhin dhe të presë të kontaktohet dikush",
                            "en": "To delete the message and wait for someone to contact her",
                            "mk": "Да ја избрише пораката и да чека некој да ја контактира",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Lidhja e rreme synon të mashtrojë për të marrë kontrollin e pajisjes. Ku gjendet: te pika 4 e listës 'Si ta bëni pa harruar'.",
                    "en": "The fake link aims to trick you into giving up control of the device. Find this: in point 4 of the list 'How to do it without forgetting'.",
                    "mk": "Фалшивиот линк цели да ве намали да го предадете контролата над уредот. Каде се наоѓа: во точка 4 од листата „Како да го направите без да заборавите”.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Përditësimet e sigurisë zbatohen plotësisht edhe pa rindërtim të pajisjes.",
                    "en": "Security updates fully take effect without restarting the device.",
                    "mk": "Безбедносните ажурирања целосно се применуваат без рестартирање на уредот.",
                },
                "scenario_md": {
                    "sq": "Pas instalimit të përditësimit, telefoni vazhdon të funksionojë si më parë.",
                    "en": "After the update is installed, the phone keeps working exactly as before.",
                    "mk": "По инсталирањето на ажурирањето, телефонот продолжува да работи исто како порано.",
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
                    "sq": "Shumica kërkon rindërtim për t'u zbatuar. Ku gjendet: te pika 3 e listës 'Si ta bëni pa harruar'.",
                    "en": "Most of them need a restart before they apply. Find this: in point 3 of the list 'How to do it without forgetting'.",
                    "mk": "Повеќето бараат рестартирање пред да се применат. Каде се наоѓа: во точка 3 од листата „Како да го направите без да заборавите”.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet kontrolluar te routeri juaj? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What should you check on your router? Select all options that apply.",
                    "mk": "Што треба да проверите кај вашиот рутер? Изберете ги сите точни одговори.",
                },
                "scenario_md": {
                    "sq": "Routeri është vendosur në vitrinë e zyrës dhe askush nuk e ka prekur që në vitin e parë.",
                    "en": "The router sits in the office cupboard and nobody has touched it since it was installed.",
                    "mk": "Рутерот стои во шкафот во канцеларијата и никој не го допирал од поставувањето.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Nëse firmware-i i tij është i përditësuar",
                            "en": "Whether its firmware is up to date",
                            "mk": "Дали неговиот фирмвер е ажуриран",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Nëse ka mbetur pa përditësim për muaj të tërë",
                            "en": "Whether it has gone a whole month without an update",
                            "mk": "Дали останал цел месец без ажурирање",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Nëse portat e tij janë të reja",
                            "en": "Whether its ports are new",
                            "mk": "Дали неговите портови се нови",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nëse prodhuesi ka nxjerrë një model të ri",
                            "en": "Whether the manufacturer has released a new model",
                            "mk": "Дали производителот објави нов модел",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Routeri harrohet më shumë se çdo pajisje tjetër. Ku gjendet: te nënntë pika e tretë e listës 'Nga vijnë përditësimet'.",
                    "en": "The router is forgotten more than any other device. Find this: in the third bullet of the list 'Where updates come from'.",
                    "mk": "Рутерот се заборава повеќе од кој било друг уред. Каде се наоѓа: во третата точка од листата „Од каде доаѓаат ажурирањата”.",
                },
            },
        ],
    },
    {
        "slug": "aplikacionet-dhe-burimet-e-besueshme",
        "index": 2,
        "duration_min": 6,
        "title": {
            "sq": "Aplikacionet e pasiudhëshme dhe burimet e besueshme",
            "en": "Unwanted apps and trusted sources",
            "mk": "Несаксани апликации и доверливи извори",
        },
        "objectives": {
            "sq": [
                "Të dalloni aplikacionin e pasiudhëshëm nga ai zyrtar ose i besueshëm",
                "Të kontrolloni lejet që kërkojnë aplikacionet dhe t'i heqni ato që s'ju duhen",
                "Të instaloni aplikacionet vetëm nga dyqani zyrtar ose faqja e prodhuesit",
            ],
            "en": [
                "Tell an unwanted app apart from an official or trusted one",
                "Review the permissions apps request and remove the ones you do not need",
                "Install apps only from the official store or the maker's own page",
            ],
            "mk": [
                "Да разликувате несаксана апликација од официјална или доверлива",
                "Да ги проверите дозволите што ги бараат апликациите и да ги отстраните непотребните",
                "Да инсталирате апликации само од официјалната продавница или од страницата на производителот",
            ],
        },
        "body_md": {
            "sq": """## Çfarë është një aplikacion i pasiudhëshëm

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
""",
            "en": """## What an unwanted app is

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

Apps are installed from two places: the operating system store or the device maker's own page. From nobody else.

- Avoid manual installation from a file sent in a message or downloaded from a page you found by searching.
- Check the developer name. For a bank app or an official service, the name must be exactly right and familiar.
- Look at the ratings and the number of downloads, but do not expect much: a fake app can have thousands of fake downloads.
- Prefer the official version even when a copy is cheaper.

A student installed a free "file unlocker" needed for a game. The page delivered a file that not only added advertising but also deleted the student's messages. The installation from an unknown page was where the problem started.

### Summary

- Remove every app you do not use.
- Review permissions and withdraw the ones that are not needed.
- Install only from the official store or the device maker's page.
""",
            "mk": """## Што е несаксана апликација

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
""",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë e bën një aplikacion të pasiudhëshëm?",
                    "en": "What makes an app unwanted?",
                    "mk": "Што прави една апликација несаксана?",
                },
                "scenario_md": {
                    "sq": "Telefoni juaj ka mbi dyqind aplikacione të instaluara dhe shumica nuk i hapni kurrë.",
                    "en": "Your phone has more than two hundred installed apps and you never open most of them.",
                    "mk": "На вашиот телефон има повеќе од двеста инсталирани апликации и повеќето никогаш не ги отворате.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kush e ka bërë: nuk është prodhuesi i sistemit operativ ose kompania që e ka shitur pajisjen",
                            "en": "Who made it: it is not the maker of the operating system or the company that sold the device",
                            "mk": "Кој го направил: не е производителот на оперативниот систем или компанијата што го продала уредот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Faktë që nuk kushton asnjë para",
                            "en": "The fact that it costs nothing",
                            "mk": "Фактот дека не чини ништо",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Faktë që nuk ekziston më në dyqan",
                            "en": "The fact that it is no longer in the store",
                            "mk": "Фактот дека повеќе не е во продавницата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Vendi i origjinës e bën një aplikacion të besueshëm ose jo. Ku gjendet: te 'Çfarë është një aplikacion i pasiudhëshëm'.",
                    "en": "Who produced it decides whether an app is trustworthy. Find this: in 'What an unwanted app is'.",
                    "mk": "Кто го произвел одлучува дали апликацијата е доверлива. Каде се наоѓа: во делот „Што е несаксана апликација”.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë shenjat që një aplikacion duhet hequr? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What are the signs that an app should be removed? Select all options that apply.",
                    "mk": "Кои се знаци дека една апликација треба да се отстрани? Изберете ги сите точни одговори.",
                },
                "scenario_md": {
                    "sq": "Bateria e telefonit del jashtë para drekës edhe pse nuk ju duket se përdorni shumë.",
                    "en": "Your phone battery runs out before lunch even though you do not feel you use it much.",
                    "mk": "Батеријата на телефонот се троши пред ручекот иако не ви се чини дека го користите многу.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kërkon leje për kontakte, fotografi ose mikrofon pa nevojë",
                            "en": "It asks for contacts, photos or the microphone without any need",
                            "mk": "Бара дозволи за контакти, фотографии или микрофон без потреба",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Vazhdon të punojë në sfond dhe të konsumojë bateri",
                            "en": "It keeps running in the background and eating the battery",
                            "mk": "Продолжува да работи во заднината и да троши батерија",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ka ikona të bukura dhe ngjyra të mira",
                            "en": "It has pretty icons and nice colours",
                            "mk": "Има убави икони и убави бои",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Është në versionin e fundit të disponueshëm",
                            "en": "It is the latest available version",
                            "mk": "Е во најновата достапна верзија",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Lejet e tepërt dhe puna e vazhdueshme në sfond janë shenjat e vërteta. Ku gjendet: te 'Pse të hiqen'.",
                    "en": "Excess permissions and constant background work are the real signs. Find this: in 'Why they should be removed'.",
                    "mk": "Премногу дозволи и постојаната работа во заднината се вистинските знаци. Каде се наоѓа: во делот „Зошто треба да се отстранат”.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një student gjen një faqe që ofron një aplikacion falas për të “zbuluar” skedarët e një lojë. Aplikacioni kërkon qasje në të gjitha fotografitë. Çfarë duhet bërë?",
                    "en": "A student finds a page offering a free app to “unlock” game files. The app asks for access to all photos. What should be done?",
                    "mk": "Еден студент наоѓа страница што нуди бесплатна апликација за „отклучување” на датотеки од игра. Апликацијата бара пристап до сите фотографии. Што треба да се направи?",
                },
                "scenario_md": {
                    "sq": "Faqja duket e rregullt dhe ka shkarkime të shumta. Studenti e ka lojën e instaluar dhe dëshiron ta vazhdojë.",
                    "en": "The page looks ordinary and shows a high number of downloads. The student already has the game and wants to keep playing.",
                    "mk": "Страницата изгледа обична и покажува голем број преземања. Студентот веќе ја има инсталирано играта и сака да продолжи.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Ta instalojë, sepse faqja ka shumë shkarkime dhe duket e besueshme",
                            "en": "To install it, because the page has many downloads and looks trustworthy",
                            "mk": "Да ја инсталира, бидејќи страницата има многу реземања и изгледа доверлива",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ta instalojë nga dyqani i sistemit operativ dhe t'i japë të gjitha lejet që kërkon",
                            "en": "To install it from the operating system store and grant all the permissions it asks for",
                            "mk": "Да ја инсталира од продавницата на оперативниот систем и да ги даде сите барани дозволи",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ta shkarkojë vetëm nga burim zyrtar dhe të mos japë leje për fotografitë që s'i duhen",
                            "en": "To download it only from an official source and not to grant photo permissions that are not needed",
                            "mk": "Да ја преземе само од официјален извор и да не дава дозволи за фотографии што не му се потребни",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Shumë shkarkime nuk janë garanci për siguri. Ku gjendet: te 'Vetëm nga burime të besueshme'.",
                    "en": "A high number of downloads is no guarantee of safety. Find this: in 'Only from trusted sources'.",
                    "mk": "Големиот број реземања не е гаранција за безбедност. Каде се наоѓа: во делот „Само од доверливи извори”.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një aplikacion pa pagesë është gjithmonë i sigurt, sepse nuk ka gjë për të farkuar.",
                    "en": "A free app is always safe, because there is nothing to gain from it.",
                    "mk": "Бесплатната апликација секогаш е безбедна, бидејќи нема што да се добие од неа.",
                },
                "scenario_md": {
                    "sq": "Një aplikacion falas shfaq reklama në çdo ekran dhe kërkon qasje në mikrofon.",
                    "en": "A free app shows adverts on every screen and asks for access to the microphone.",
                    "mk": "Една бесплатна апликација прикажува реклами на секој екран и бара пристап до микрофонот.",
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
                    "sq": "Shumë aplikacione falë ekzistojnë pikërisht për reklama. Ku gjendet: te paragrafi i dytë i 'Çfarë është një aplikacion i pasiudhëshëm'.",
                    "en": "Many free apps exist precisely because of the advertising. Find this: in the second paragraph of 'What an unwanted app is'.",
                    "mk": "Многу бесплатни апликации постојат токму поради рекламите. Каде се наоѓа: во вториот параграф од „Што е несаксана апликација”.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Para se të pranoni një leje, çfarë pyetje duhet t'ju bëni vetes? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Before accepting a permission, which questions should you ask yourself? Select all options that apply.",
                    "mk": "Пред да прифатите дозвола, какви прашања треба да си ги поставите? Изберете ги сите точни одговори.",
                },
                "scenario_md": {
                    "sq": "Një aplikacion kalendarri kërkon qasje në kontakte dhe në pozicion kur nuk i duhet asnjëra.",
                    "en": "A calendar app asks for contacts and location although it needs neither.",
                    "mk": "Една апликација за календар бара контакти и локација иако не ги потребува ниту едното.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "A e ka nevojë aplikacioni për punën që po bëni?",
                            "en": "Does the app need it for the job I am doing?",
                            "mk": "Дали ја има потребата апликацијата за работата што ја правите?",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "A mund ta bëni punën pa këtë leje?",
                            "en": "Can I do the job without this permission?",
                            "mk": "Дали можам да ја завршам работата без оваа дозвола?",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "A ka aplikacioni shumë shkarkime?",
                            "en": "Does the app have many downloads?",
                            "mk": "Дали апликацијата има многу реземања?",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "A e ka bërë kompania që më ka shitur pajisjen?",
                            "en": "Was it made by the company that sold me the device?",
                            "mk": "Дали ја направила компанијата што ми го продала уредот?",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pyetjet e duhura janë dy: nevoja dhe alternativeja. Ku gjendet: te lista me tri pyetje në 'Lejet: më pak është më mirë'.",
                    "en": "The right questions are two: need, and alternative. Find this: in the three-question list in 'Permissions: less is more'.",
                    "mk": "Точните прашања се две: потребата и алтернативата. Каде се наоѓа: во листата со три прашања во „Дозволите: помалку е повеќе”.",
                },
            },
        ],
    },
    {
        "slug": "bllokimi-kriptimi-dhe-baterija",
        "index": 3,
        "duration_min": 7,
        "title": {
            "sq": "Bllokimi, kriptimi dhe mbrojtja e pajisjes",
            "en": "Screen lock, encryption and device protection",
            "mk": "Заклучување, шифрирање и заштита на уредот",
        },
        "objectives": {
            "sq": [
                "Të zgjidhni dhe aktivizoni një bllokim të fortë të ekranit me kod dhe biometri",
                "Të kuptoni çfarë mbulon kriptimi i diskut dhe si siguroheni që është aktiv",
                "Të mbroteni pajisjen dhe baterinë kur nuk jeni pranë saj",
            ],
            "en": [
                "Choose and enable a strong screen lock with a code and biometrics",
                "Understand what disk encryption covers and check that it is really on",
                "Protect the device and its battery when you are away from it",
            ],
            "mk": [
                "Да изберете и вклучите силно заклучување на екранот со код и биометрија",
                "Да разберете што покрива шифрирањето на дискот и да проверите дека е навистина вклучено",
                "Да ја заштитите pajisјата и батеријата кога сте надвор од неа",
            ],
        },
        "body_md": {
            "sq": """## Bllokimi i ekranit: rreshti i parë i mbrojtjes

Bllokimi i ekranit është rreshti i parë i mbrojtjes. Një kod me gjashtë shifra është shumë më i vështirë për t'u thyer se sa katër, ndërsa një kod me katër shifra mund të thyhet për minuta në një pajisje të dedikikuar për thyerjen e tyre. Rregulli praktik: gjashtë shifra ose më shumë, një kombim që nuk lidhet me vitin tuaj të lindjes dhe asnjë kod që mund ta thuash me zë të lartë në telefon.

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

Një prind harroi telefonin në autobus. Falë gjurmëzës së gjetjes, e bllokoi nga distanca dhe fshiu të dhënat para se dikush të mundte t'i hapte. Asnjëra nga këto dy gjëra nuk do të ishte e mundur pa kodin e fortë dhe pa kriptimin e ndezur.

### Përmbledhje

- Gjashtë shifra, bllokim automatik dhe kod edhe kur përdorni biometrinë.
- Sigurohuni që kriptimi i diskut është vërtet i ndezur.
- Mos e shpërfillni sistemin e freskët dhe ruajeni pajisjen kur largoheni.
""",
            "en": """## The screen lock: the first line of defence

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
""",
            "mk": """## Заклучувањето на екранот: првата линија на одбрана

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
""",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Sa shifra duhet të ketë një kod i fortë për bllokimin e ekranit?",
                    "en": "How many digits should a strong screen lock code have?",
                    "mk": "Со колку цифри треба да има силен код за заклучување на екранот?",
                },
                "scenario_md": {
                    "sq": "Kompania ju rekomandon një kod me katër shifra sepse është më i shpejtë për t'u mbajtur mend.",
                    "en": "The company suggests a four-digit code because it is quicker to remember.",
                    "mk": "Компанијата препорачува код со четири цифри бидејќи е полесно за запаметување.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Katër, sepse janë më të lehta për t'u mbajtur mend",
                            "en": "Four, because they are easier to remember",
                            "mk": "Четири, бидејќи се полесно паметијат",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Gjashtë ose më shumë, sepse kodi i shkurtër thyhet shumë më shpejt",
                            "en": "Six or more, because a short code is broken much faster",
                            "mk": "Шест или повеќе, бидејќи краткиот код се крши многу побрзо",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një, por i ndryshuar çdo muaj",
                            "en": "One, but changed every month",
                            "mk": "Еден, но менуван секој месец",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Gjashtë shifra e bëjnë thyerjen shumë më të shtrenjtë. Ku gjendet: te 'Bllokimi i ekranit: rreshti i parë i mbrojtjes'.",
                    "en": "Six digits make breaking the code far more expensive. Find this: in 'The screen lock: the first line of defence'.",
                    "mk": "Шестцифрениот код го прави кршењето многу поскапо. Каде се наоѓа: во делот „Заклучувањето на екранот: првата линија на одбрана”.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë bën kriptimi i diskut? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What does disk encryption do? Select all options that apply.",
                    "mk": "Што прави шифрирањето на дискот? Изберете ги сите точни одговори.",
                },
                "scenario_md": {
                    "sq": "Laptopi i punës ka hyrë në repartin e teknikës ku ekzistojnë disa pajisje pa kontroll.",
                    "en": "The work laptop has entered the technical room where several devices are lying around.",
                    "mk": "Работниот лаптоп е влегол во просторијата со техника каде што лежат неколку уреди без надзор.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E shkruan të dhënat në një formë të padukshme pa çelës",
                            "en": "It writes the data in an unreadable form without a key",
                            "mk": "Ги запишува податоците во нечитлив облик без клуч",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Bën të pamundur leximin e mesazheve pa çelës",
                            "en": "It makes reading messages impossible without the key",
                            "mk": "Го прави невозможно читањето пораки без клуч",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Bën pajisjen të mos ndërtohet pas një dëmtimi",
                            "en": "It makes the device impossible to start after a damage",
                            "mk": "Го прави уредот невозможен за стартување по оштетување",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Fshihet vetëvetiu kur pajisja largohet nga shtëpia",
                            "en": "It switches itself off when the device leaves the house",
                            "mk": "Се гаси сама кога уредот го напушта домот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kriptimi mbulon të dhënat, jo pajisjen. Ku gjendet: te 'Kriptimi: diskut që nuk lexohet'.",
                    "en": "Encryption covers the data, not the device. Find this: in 'Encryption: a disk nobody can read'.",
                    "mk": "Шифрирањето ги покрива податоците, не уредот. Каде се наоѓа: во делот „Шифрирање: диск што никој не може да го прочита”.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një prind gjen telefonin e fëmijës në një tavolinë në kafene. Fëmija nuk e ka kthyer ende. Çfarë veprimi ka më shumë rëndësi tani?",
                    "en": "A parent finds the child's phone on a café table. The child has not returned it yet. What matters most right now?",
                    "mk": "Еден родител го наоѓа телефонот на маса во кафе. Детето сè уште не се вратило. Што е најважно сега?",
                },
                "scenario_md": {
                    "sq": "Telefoni ka ekranin të hapur dhe ende është hyrë në një panel pune. Nëna nuk e ka aktivizuar gjurmëzën e gjetjes.",
                    "en": "The phone screen is open and still logged into a work panel. The mother has not switched on the find-my-device feature.",
                    "mk": "Екранот на телефонот е отворен и сè уште е најавен во работна панел. Мајката не ја вклучила функцијата за наоѓање на уредот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të bllokojë ekranin nga distanca ose të ndryshojë kodin e hyrjes",
                            "en": "To lock the screen remotely or to change the login password",
                            "mk": "Да го заклучи екранот од далечина или да ја смени лозинката за најава",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të presë që fëmija ta kthejë telefonin pa bërë asgjë",
                            "en": "To wait for the child to return the phone without doing anything",
                            "mk": "Да чека детето да го врати телефонот без да прави ништо",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të fshijë të gjitha fotografitë e fëmijës",
                            "en": "To delete all the child's photos",
                            "mk": "Да ги избрише сите фотографии на детето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të shpallë numrin e telefonit në një faqe publike",
                            "en": "To post the phone number on a public page",
                            "mk": "Да го објави телефонскиот број на јавна страница",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Bllokimi i menjëhershëm largon rrezikun më shpejt se çdo veprim tjetër. Ku gjendet: te pika 2 e listës 'Kur nuk jeni pranë pajisjes'.",
                    "en": "An immediate lock removes the risk faster than anything else. Find this: in point 2 of the list 'When you are away from the device'.",
                    "mk": "Итното заклучување го отстранува ризикот побрзо од сè друго. Каде се наоѓа: во точка 2 од листата „Кога сте надвор од уредот”.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Sistemi i freskët (secure boot) lejon pajisjen të nisë vetëm një sistem operativ të nënshkruar nga prodhuesi.",
                    "en": "Secure boot lets the device start only an operating system signed by its maker.",
                    "mk": "Безбеднотното стартување му дозволува на уредот да се стартува само со оперативен систем потпишан од производителот.",
                },
                "scenario_md": {
                    "sq": "Një punonjës dëgjon se dikush ka instaluar një version të ndryshuar të sistemit për të marrë më shumë funksione.",
                    "en": "An employee hears that somebody installed a modified system version to get more features.",
                    "mk": "Еден вработен слушнал дека некој инсталирал изменета верзија на системот за да добие повеќе можности.",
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
                    "sq": "Po, ky është qëllimi i tij: të shkojë vetëm me softuer të nënshkruar. Ku gjendet: te 'Sistemi i freskët'.",
                    "en": "Yes, that is its purpose: to boot only signed software. Find this: in 'Secure boot'.",
                    "mk": "Да, тоа е неговата цел: да се стартува само со потпишан софтвер. Каде се наоѓа: во делот „Безбеднотно стартување”.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat veprime janë të këshilluara kur largoheni nga pajisja? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Which actions are recommended when you are away from the device? Select all options that apply.",
                    "mk": "Кои дејствия се препорачани кога сте надвор од уредот? Изберете ги сите точни одговори.",
                },
                "scenario_md": {
                    "sq": "Ditet e fundit të takimit nuk ka qenë i qetë dhe punonjësit dalin nga zyra pak para orarit.",
                    "en": "The last days of the meeting have been busy and people leave the office shortly before closing time.",
                    "mk": "Последните денови на состанокот беа зафатени и луѓето излегуваат од канцеларијата малку пред крајот на работното време.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Mbyllni ekranin dhe aktivizoni bllokimin automatik",
                            "en": "Lock the screen and enable the automatic lock",
                            "mk": "Заклучете го екранот и вклучете го автоматското заклучување",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Aktivizoni gjurmëzën e gjetjes së pajisjes",
                            "en": "Switch on the device-finding feature",
                            "mk": "Вклучете ја функцијата за наоѓање на уредот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lëreni të lidhur në një kabllo USB të panjohur për të karikuar baterinë",
                            "en": "Leave it plugged into an unknown USB cable to charge the battery",
                            "mk": "Да го оставите приключен во непознат USB кабел за да се полни батеријата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Hiqni gjurmëzën e gjetjes për të kursyer baterinë",
                            "en": "Remove the device-finding feature to save battery",
                            "mk": "Да ја отстраните функцијата за наоѓање за да ја штедите батеријата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Bllokimi dhe gjurma e gjetjes janë këshillat kryesore. Ku gjendet: te lista 'Kur nuk jeni pranë pajisjes'.",
                    "en": "Locking and finding the device are the key recommendations. Find this: in the list 'When you are away from the device'.",
                    "mk": "Заклучувањето и наоѓањето на уредот се главните препораки. Каде се наоѓа: во листата „Кога сте надвор од уредот”.",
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
            "sq": "Një koleg dëgjon se ka gjetur një aplikacion falas për “pastrimin” e telefonit dhe do ta ndajë me grupin. Çfarë duhet të bëjë punonjësi?",
            "en": "A colleague says he found a free app to “clean” the phone and offers to share it with the group. What should the employee do?",
            "mk": "Еден колега вели дека нашал бесплатна апликација за „чистење” на телефонот и сака да ја сподели со групата. Што треба да направи вработениот?",
        },
        "scenario_md": {
            "sq": "Kolegu është i njohur dhe ka qenë përgjegjës për pajisjet e ekipit, prandaj besimi ndaj tij është i lartë.",
            "en": "The colleague is well known and has been responsible for the team’s devices, so the trust towards him is high.",
            "mk": "Колегата е добро познат и бил одговорен за уредите на тимот, па довербата кон него е висока.",
        },
        "options": [
            {
                "label": {
                    "sq": "Ta shkarkojë dhe ta provojë, sepse kolegu është i besuar",
                    "en": "To download it and try it, because the colleague is trusted",
                    "mk": "Да ја преземе и проба, бидејќи колегата е доверлив",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kërkojë burimin zyrtar dhe ta instalojë vetëm nga dyqani i sistemit operativ ose faqja e prodhuesit",
                    "en": "To ask for the official source and install it only from the operating system store or the maker’s page",
                    "mk": "Да побара официјален извор и да ја инсталира само од продавницата на оперативниот систем или од страницата на производителот",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të mos e prekë fare, sepse telefonit nuk i nevojiten pastrues",
                    "en": "Not to touch it at all, because a phone does not need a cleaner",
                    "mk": "Да не го допираат воопшто, бидејќи телефонот не му треба чистилка",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Besimi te kolegu nuk zëvendëson kontrollin e burimit. Ku gjendet: te 'Vetëm nga burime të besueshme'.",
            "en": "Trust in a colleague does not replace checking the source. Find this: in 'Only from trusted sources'.",
            "mk": "Довербата во колегата не ја замена за проверката на изворот. Каде се наоѓа: во делот „Само од доверливи извори”.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cili janë shenjat që një pajisje ka mbetur pa përditësuar? Zgjidhni të gjitha opsionet që vlejnë.",
            "en": "Which signs show that a device has not been updated? Select all options that apply.",
            "mk": "Кои се знаци дека еден уред не е ажуриран? Изберете ги сите точни одговори.",
        },
        "scenario_md": {
            "sq": "Në listën e kontrollit të muajit nuk ka asnjë shënim për përditësime, edhe pse pajisjet kanë qenë në përdorim çdo ditë.",
            "en": "The monthly checklist has no note about updates, even though the devices have been used every day.",
            "mk": "На месечниот контролен список нема ниту една забелешка за ажурирања, иако уредите се користеле секој ден.",
        },
        "options": [
            {
                "label": {
                    "sq": "Njoftimi i përditësimit qëndron në ekran për javë të tërë",
                    "en": "The update notice stays on the screen for whole weeks",
                    "mk": "Известувањето за ажурирање останува на екранот со цели недели",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Pajisja është ende versioni i parë i lëshimit të fabrikës",
                    "en": "The device is still the very first release from the factory",
                    "mk": "Уредот сè уште е првото фабричко издание",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Pajisja ngarkohet vetëm me kabllo dhe jo pa kabllo",
                    "en": "The device only charges with a cable and never wirelessly",
                    "mk": "Уредот се полни само со кабел и никогаш безжично",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Ekrani i pajisjes është i vogël",
                    "en": "The screen of the device is small",
                    "mk": "Екранот на уредот е мал",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Versioni i vjetër dhe njoftimi i harruar janë shenjat. Ku gjendet: te shembulli praktik i leksionit të parë.",
            "en": "The old version and the ignored notice are the signs. Find this: in the practical example of the first lesson.",
            "mk": "Старата верзија и заборавеното известување се знаците. Каде се наоѓа: во примерот од практиката во првиот лекс.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Një laptop pune i rinovuar vjen nga servisi ku u ndërrua disku. Në ekran kërkohet një fjalëkalim që pronari nuk e njeh. Çfarë duhet bërë?",
            "en": "A refurbished work laptop comes back from the service where its disk was replaced. The screen asks for a password the owner does not know. What should be done?",
            "mk": "Реновиран работен лаптоп се враќа од сервисот каде што е заменен дискот. На екранот се бара лозинка што сопственикот не ја знае. Што треба да се направи?",
        },
        "scenario_md": {
            "sq": "Zëvendësi i servisit thotë se mund ta zhbërthejë diskun me pak punë, por kërkon një pagesë shtesë. Pronari ka ruajtur vetëm fjalëkalimin e llogarisë, jo çelësin e kriptimit.",
            "en": "The service representative says the disk can be unlocked with a little work, but asks for extra money. The owner has saved only the account password, not the encryption key.",
            "mk": "Претставникот на сервисот вели дека дискот може да се отклучи со малку работа, но бара дополнителни пари. Сопственикот го зачувал само лозинката за сметката, не и клучот за шифрирање.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të pranojë zgjidhjen e servisit dhe të marrë laptopin",
                    "en": "To accept the service’s solution and take the laptop",
                    "mk": "Да ја прифати решението на сервисот и да го земе лаптопот",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kërkojë çelësin nga pronari i mëparshëm ose nga kopja e ruajtur e organizatës, dhe ta rrumbullakojë diskun nëse nuk gjendet",
                    "en": "To ask for the key from the previous owner or from the organisation’s backup, and to wipe the disk if it cannot be found",
                    "mk": "Да го побара клучот од претходниот сопственик или од резервната копија на организацијата, а ако не се најде, да го избрише дискот",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të provojë disa fjalëkalime të zakonshme në fushën e fjalëkalimit",
                    "en": "To try a few common passwords in the password field",
                    "mk": "Да проби неколку вообичаени лозинки во полето за лозинка",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Çelësi i kriptimit nuk zbërthehet me përpjekje ose para. Ku gjendet: te 'Kriptimi: diskut që nuk lexohet'.",
            "en": "An encryption key is not unlocked by effort or money. Find this: in 'Encryption: a disk nobody can read'.",
            "mk": "Клучот за шифрирање не се отвора со напор или со пари. Каде се наоѓа: во делот „Шифрирање: диск што никој не може да го прочита”.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Nëse pajisja është e kriptuar dhe ka një bllokim të fortë, askush nuk mund të lexojë mesazhet edhe nëse e heq pajisjen.",
            "en": "If the device is encrypted and has a strong lock, nobody can read the messages even if they take the device away.",
            "mk": "Ако уредот е шифриран и има силно заклучување, никој не може да ги прочита пораките дури и ако го однесе уредот.",
        },
        "scenario_md": {
            "sq": "Telefoni është gjetur jashtë dhe pronari nuk e ka parë askënd tjetër ta hapë atë para se të arrijë te ndihma e policisë.",
            "en": "The phone was found outside and the owner has not seen anyone else open it before the police arrived.",
            "mk": "Телефонот е пронајден надвор и сопственикот не видел никој друг да го отвори пред да пристигне полицијата.",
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
            "sq": "Kriptimi mbulon edhe mesazhet, jo vetëm fotot. Ku gjendet: te shembulli i fjalëkalimit në 'Kriptimi: diskut që nuk lexohet'.",
            "en": "Encryption covers the messages too, not only the photos. Find this: in the password example in 'Encryption: a disk nobody can read'.",
            "mk": "Шифрирањето ги покрива и пораките, не само фотографиите. Каде се наоѓа: во примерот со лозинката во „Шифрирање: диск што никој не може да го прочита”.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Si mund ta mbani baterinë e telefonit në gjendje më të mirë? Zgjidhni të gjitha opsionet që vlejnë.",
            "en": "How can you keep the phone battery in better shape? Select all options that apply.",
            "mk": "Како да ја одржувате батеријата на телефонот во подобра состојба? Изберете ги сите точни одговори.",
        },
        "scenario_md": {
            "sq": "Telefoni gjithnjë ka qenë i lidhur në karikues gjatë natës dhe i lënë në sallën e takimeve ku është nxehtë.",
            "en": "The phone has always been plugged in overnight and left in the meeting room where it gets hot.",
            "mk": "Телефонот секогаш бил приключен преку ноќ и остануван во салата за состаноци каде што е топло.",
        },
        "options": [
            {
                "label": {
                    "sq": "Mos e lërni të lidhur në 100% gjithë natën",
                    "en": "Do not leave it charging at 100% all night",
                    "mk": "Не го оставајте приключен на 100% цела ноќ",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Mbajeni pajisjen larg nxehtësisë dhe diellit",
                    "en": "Keep the device away from heat and direct sunlight",
                    "mk": "Чувајте го уредот подалеку од топлина и сонце",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Mbajeni gjithnjë në banja që të ftohet",
                    "en": "Always keep it in the fridge to cool it down",
                    "mk": "Секогаш чувајте го во фрижидер за да се олади",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Lërini baterinë të shkarkuar plotësisht çdo javë",
                    "en": "Let the battery drain completely once a week",
                    "mk": "Нека батеријата да се разреди целосно секоја недела",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Ngarkimi i vazhdueshëm dhe nxehtësia janë problemet kryesore. Ku gjendet: te pika 4 e listës 'Kur nuk jeni pranë pajisjes'.",
            "en": "Constant charging and heat are the two real problems. Find this: in point 4 of the list 'When you are away from the device'.",
            "mk": "Постојаното полнење и топлината се вистинските проблеми. Каде се наоѓа: во точка 4 од листата „Кога сте надвор од уредот”.",
        },
    },
]
