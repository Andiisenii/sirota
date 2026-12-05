"""Pyetje shtesë — moduli 4: Wi-Fi, distanca dhe VPN."""

from __future__ import annotations

EXTRA = {
    "wi-fi-i-sigurt": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Cili është ndryshimi i vërtetë mes një rrjeti të hapur dhe një rrjeti të sigurt?",
                "en": "What is the real difference between an open network and a secure network?",
                "mk": "Која е вистинската разлика меѓу отворена и безбедна мрежа?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Rrjeti i sigurt kërkon fjalëkalim dhe e kripton lidhjen",
                        "en": "A secure network asks for a password and encrypts the connection",
                        "mk": "Безбедната мрежа бара лозинка и го шифрира врскатата",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Rrjeti i sigurt thjesht e fsheh emrin e vet në listën e Wi-Fi-ve",
                        "en": "A secure network simply hides its name in the Wi-Fi list",
                        "mk": "Безбедната мрежа само го крие своето име во листата на WiFi",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Rrjeti i hapur është më i sigurt, sepse nuk kërkon fjalëkalim",
                        "en": "An open network is safer, because it asks for no password",
                        "mk": "Отворената мрежа е посигурен, бидејќи не бара лозинка",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Ndryshimi është vetëm te shpejtësia e lidhjes në internet",
                        "en": "The only difference is the speed of the internet connection",
                        "mk": "Разликата е само во брзината на интернет врскатата",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Kriptimi dhe kontrolli me fjalëkalim dëshmojnë. Ku gjendet: nëntitulli Fjalët «e sigurt» dhe «e hapur».",
                "en": "Encryption and password control prove it. Find this: the section on secure and open networks.",
                "mk": "Шифрирањето и контролата со лозинка го докажуваат тоа. Каде се наоѓа: во делот Безбедно и отворено се различни нешта.",
            },
        },
        {
            "type": "multi",
            "points": 10,
            "prompt": {
                "sq": "Cilat janë shenja paralajmëruese se një rrjet mund të jetë i rrafëfikuar? Zgjidhni të gjitha opsionet që vlejnë.",
                "en": "Which are warning signs that a network may be impersonated? Select all options that apply.",
                "mk": "Кои се предупредувачки знаци дека една мрежа може да биде лажно претставена? Изберете ги сите точни одговори.",
            },
            "options": [
                {
                    "label": {
                        "sq": "Emër rrjeti që imitojnë një rrjet tjetër, me një shkronjë të ndryshuar",
                        "en": "A network name that copies another one, with one letter changed",
                        "mk": "Име на мрежа што го копира друго мрежа, со една поинаква буква",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Një portal që kërkon identifikim falas ose pranë falas në një rrjet privat",
                        "en": "A portal asking for free login or free guest access on a private network",
                        "mk": "Портал што бара бесплатно влегување или бесплатен пристап за гости на приватна мрежа",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Njoftim që rrjeti juaj kërkon rinovim të kodit",
                        "en": "A notice saying your network requires a code renewal",
                        "mk": "Известување дека вашата мрежа бара продолжување на кодот",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Rrjeti që kërkon një fjalëkalim të fortë dhe e kripton lidhjen",
                        "en": "A network that asks for a strong password and encrypts the connection",
                        "mk": "Мрежа што бара јака лозинка и го шифрира врскатата",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Tre nga shenjat janë paralajmëruese. Ku gjendet: nëntitulli Shenjat paralajmëruese.",
                "en": "Three of them are warning signs. Find this: the Warning signs section.",
                "mk": "Три од нив се предупредувачки знаци. Каде се наоѓа: во делот Предупредувачки знаци.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Duhet të punoni me të dhëna të ndjeshme në një vend të panjohur. Cila është zgjidhja më e sigurt sipas leksionit?",
                "en": "You need to work with sensitive data in an unfamiliar place. Which is the safest option according to the lesson?",
                "mk": "Треба да работите со чувствителни податоци на непознато место. Која е најбезбедната опција според урокот?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Hotspoti i telefonit, sepse përdor kriptim të fortë dhe nuk ndahet me askënd",
                        "en": "Your phone's hotspot, because it uses strong encryption and is not shared with anyone",
                        "mk": "Хотспотот на телефонот, бидејќи користи силно шифрирање и не се дели со никого",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Hotspoti i telefonit, sepse emri i tij nuk shfaqet në listën e rrjeteve",
                        "en": "Your phone's hotspot, because its name does not appear in the network list",
                        "mk": "Хотспотот на телефонот, бидејќи неговото име не се појавува во листата на мрежи",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Çdo rrjet publik me fjalëkalim, sepse fjalëkalimi e mbron lidhjen",
                        "en": "Any public network with a password, because a password protects the connection",
                        "mk": "Секоја јавна мрежа со лозинка, бидејќи лозинката го заштитува врскатата",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "VPN-ja, sepse e pastron pajisjen nga programet e dëmtuara",
                        "en": "The VPN, because it cleans the device from malicious software",
                        "mk": "VPN-то, бидејќи го чисти уредот од штетен софтвер",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Hotspoti nuk ndahet me askënd. Ku gjendet: nëntitulli Çfarë të bëni nëse rrjeti nuk ka fjalëkalim.",
                "en": "A hotspot is shared with nobody. Find this: the section on what to do on a network without a password.",
                "mk": "Хотспотото не се дели со никого. Каде се наоѓа: во делот Што да правите на мрежа без лозинка.",
            },
        },
    ],
    "puna-ne-distanca-dhe-vpn": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Çfarë bën saktësisht VPN-ja kur punoni nga distanca?",
                "en": "What exactly does a VPN do when you work remotely?",
                "mk": "Што точно прави VPN-то кога работите од далечина?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Krijon një tunel të kriptuar midis pajisjes suaj dhe serverit të organizatës",
                        "en": "It creates an encrypted tunnel between your device and the organisation's server",
                        "mk": "Создава шифриран тунел меѓу вашиот уред и серверот на организацијата",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "E bën rrjetin publik të sigurt për çdo gjë",
                        "en": "It makes a public network safe for everything",
                        "mk": "Ја прави јавната мрежа безбедна за сè",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Mbron pajisjen tuaj nga programet e dëmtuara",
                        "en": "It protects your device from malicious software",
                        "mk": "Го заштитува уредот од штетен софтвер",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Zëvendëson përditësimet dhe ekranin e bllokuar",
                        "en": "It replaces updates and the locked screen",
                        "mk": "Ги заменува ажурирањата и заклучувањето на екранот",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Tuneli i kriptuar mbron lidhjen. Ku gjendet: nëntitulli VPN-ja: çfarë bën dhe çfarë nuk bën.",
                "en": "The encrypted tunnel protects the connection. Find this: the section on what the VPN does and does not do.",
                "mk": "Шифрираниот тунел го заштитува врскатата. Каде се наоѓа: во делот VPN: што прави и што не прави.",
            },
        },
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "VPN-ja e mbron edhe pajisjen tuaj nga programet e dëmtuara.",
                "en": "A VPN also protects your device from malicious software.",
                "mk": "VPN-то го заштитува и вашиот уред од штетен софтвер.",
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
                "sq": "VPN-ja nuk është magji. Ku gjendet: nëntitulli VPN-ja: çfarë bën dhe çfarë nuk bën.",
                "en": "A VPN is not magic. Find this: the section on what the VPN does and does not do.",
                "mk": "VPN не е магија. Каде се наоѓа: во делот VPN: што прави и што не прави.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Cili është rregulli i saktë për rrjetin privat në shtëpi?",
                "en": "Which is the correct rule for the private network at home?",
                "mk": "Кое е правилното правило за приватната мрежа дома?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Ndërtoni fjalëkalimin e routerit, aktivizoni përditësimet e firmware-it dhe krijoni një rrjet të veçantë për punë",
                        "en": "Change the router password, turn on firmware updates and create a separate network for work",
                        "mk": "Сменете ја лозинката на рутерот, вклучете ажурирањата на софтверот и направете одделна мрежа за работа",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Mbani fjalëkalimin që vjen me routerin, sepse ndryshimi e vështirëson gjithçka",
                        "en": "Keep the password that came with the router, because changing it complicates everything",
                        "mk": "Задржете ја лозинката што доаѓа со рутерот, бидејќи менувањето ја отежнува сè",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Krijoni një rrjet të veçantë për punë, pori le përditësimet e firmware-it të çaktivizuara",
                        "en": "Create a separate network for work, but keep firmware updates disabled",
                        "mk": "Направете одделна мрежа за работа, но оставете ги исклучени ажурирањата на софтверот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Vini të gjitha pajisjet në rrjetin e vizitorëve për të shmangur rrezikun",
                        "en": "Put all devices on the guest network to avoid the risk",
                        "mk": "Ставете ги сите уреди на мрежата за гости за да го избегнете ризикот",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Fjalëkalimi, përditësimet dhe rrjeti i punës. Ku gjendet: nëntitulli Familja dhe rrëfimi i rrjetit.",
                "en": "Password, updates and a work network. Find this: the section on home networks and network impersonation.",
                "mk": "Лозинка, ажурирања и мрежа за работа. Каде се наоѓа: во делот Домашни мрежи и лажно претставување на мрежи.",
            },
        },
    ],
    "rrjetet-publike-dhe-pikat-e-aksesit": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Çfarë rreziku ka një kabllo USB ose karikues i panjohur në një vend publik?",
                "en": "What risk does an unknown USB cable or charger carry in a public place?",
                "mk": "Каков ризик носи непознат USB кабел или полнач на јавно место?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Mund të mbajë programe që ekzekutohen automatikisht",
                        "en": "It may carry software that runs automatically",
                        "mk": "Може да носи софтвер што се извршува автоматски",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "E ngadalëson vetëm shpejtësinë e internetit",
                        "en": "It only slows down the internet speed",
                        "mk": "Забавува само ја брзината на интернетот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Bën që telefoni të mos marrë rrufëz",
                        "en": "It stops the phone from taking a shock",
                        "mk": "Го спречува телефонот да добие струен удар",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Lejon që më shumë pajisje të lidhen njëkohësisht",
                        "en": "It lets more devices connect at the same time",
                        "mk": "Овозможува повеќе уреди да се поврзуваат истовремено",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Një karikues i panjohur mund të mbajë programe që ekzekutohen vetë. Ku gjendet: nëntitulli Bluetooth, USB dhe ekrani.",
                "en": "An unknown charger may carry software that runs by itself. Find this: the section on Bluetooth, USB and the screen.",
                "mk": "Непознат полнач може да носи софтвер што се извршува сам. Каде се наоѓа: во делот Bluetooth, USB и екран.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Pse paralajmërohet të shmanget logjika e hotspot-it të magjistar në vende publike?",
                "en": "Why are you warned to avoid the magic hotspot logic in public places?",
                "mk": "Зошто се предупредува да се избегне логиката на магичен хотспот на јавни места?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Sepse një pajisje mund të krijojë një pikë aksesi që shfaqet si një rrjet i zakonshëm",
                        "en": "Because a device can set up an access point that looks like an ordinary network",
                        "mk": "Бидејќи уред може да постави пристапна точка што изгледа како обична мрежа",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Sepse telefoni nuk mund të krijojë rrjet privat kur nuk ka internet",
                        "en": "Because the phone cannot create a private network when it has no internet",
                        "mk": "Бидејќи телефонот не може да создаде приватна мрежа кога нема интернет",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Sepse përdorimi i hotspotit e ngadalëson telefonin",
                        "en": "Because using a hotspot slows the phone down",
                        "mk": "Бидејќи користењето на хотспот го забавува телефонот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Sepse kafenet publike e ndalojnë përdorimin e hotspotit",
                        "en": "Because cafés forbid using a hotspot",
                        "mk": "Бидејќи кафеата го забрануваат користењето на хотспот",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Një pajisje mund të ngjitet si rrjet normal. Ku gjendet: nëntitulli Një telefon i keni gjithmonë.",
                "en": "A device can pose as a normal network. Find this: the section on your phone always being there.",
                "mk": "Уред може да се претстави како обична мрежа. Каде се наоѓа: во делот Телефонот секогаш го имате.",
            },
        },
    ],
}
