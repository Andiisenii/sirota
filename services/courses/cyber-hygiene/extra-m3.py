"""Pyetje shtesë — moduli 3: Pajisjet dhe backup-et."""

EXTRA = {
    "pajisjet-e-punes": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Pse përditësimet e sigurisë konsiderohen mbrojtjen më të qëndrueshme?",
                "en": "Why are security updates considered the most durable protection?",
                "mk": "Зошто ажурирањата за безбедност се сметаат за најтрајната заштита?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Sepse mbyllin vrimat e njohura që sulmuesit i përdorin përsëri",
                        "en": "Because they close known weaknesses that attackers reuse",
                        "mk": "Бидејќи ги затвораат познатите слабости што нападувачите ги користат повторно",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Sepse e bëjnë pajisjen të punojë më shpejt",
                        "en": "Because they make the device run faster",
                        "mk": "Бидејќи го прават уредот да работи побрзо",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Sepse zëvendësojnë nevojën për disk të enkriptuar",
                        "en": "Because they replace the need for an encrypted disk",
                        "mk": "Бидејќи ја заменуваат потребата од шифриран диск",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Sepse heqin nevojën për bllokim të ekranit",
                        "en": "Because they remove the need for a screen lock",
                        "mk": "Бидејќи ја отстрануваат потребата од заклучување на екранот",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Mbyllin vrimat e njohura. Ku gjendet: në 'Përditësimet janë mbrojtja më e qëndrueshme'.",
                "en": "They close known weaknesses. Find this: 'Updates are the most durable protection'.",
                "mk": "Ги затвораат познатите слабости. Каде се наоѓа: во 'Ажурирањата се најтрајната заштита'.",
            },
        },
        {
            "type": "multi",
            "points": 10,
            "prompt": {
                "sq": "Kur punoni me një pajisje personale, cilat masa duhen zbatuar? Zgjidhni të gjitha opsionet që vlejnë.",
                "en": "When you work with a personal device, which measures must be applied? Select all options that apply.",
                "mk": "Кога работите со личен уред, кои мерки треба да се применат? Изберете ги сите точни одговори.",
            },
            "options": [
                {
                    "label": {
                        "sq": "Të zbatoni të njëjtat masa: kod, bllokim ekrani dhe përditësime të menjëhershme",
                        "en": "Apply the same measures: a code, a screen lock and prompt updates",
                        "mk": "Да ги примените истите мерки: код, заклучување на екранот и брз ажурирања",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Të kontrolloni çfarë leje kërkojnë aplikacionet për të dhënat e punës",
                        "en": "Check what permissions apps request for work data",
                        "mk": "Да проверите какви дозволи бараат апликациите за работните податоци",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Të mos ruani dokumente të punës në pajisje pa enkriptim",
                        "en": "Not to keep work documents on an unencrypted device",
                        "mk": "Да не чувате работни документи на уред без шифрирање",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Të ruani gjithçka në telefon që t'i gjini shpejt kur ju duhet",
                        "en": "Keep everything on the phone so you find it quickly when you need it",
                        "mk": "Да чувате сè на телефонот за лесно да го најдете кога ви треба",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Të njëjtat masa si në punë. Ku gjendet: në 'Kur përdorni pajisje personale'.",
                "en": "The same measures as at work. Find this: 'When you use a personal device'.",
                "mk": "Истите мерки како на работа. Каде се наоѓа: во 'Кога користите личен уред'.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Çfarë duhet të bëni i pari nëse keni humbur një pajisje?",
                "en": "What should you do first if you lose a device?",
                "mk": "Што треба да направите прво ако ја изгубите еден уред?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Të njoftoni menjëherë ekipin e sigurisë",
                        "en": "Tell the security team immediately",
                        "mk": "Веднаш да го известите тимот за безбедност",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Të prisni deri të neshtrën nëse pajisja nuk kthehet",
                        "en": "Wait until tomorrow in case the device turns up",
                        "mk": "Да почекате до утре ако уредот не се најде",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Të ndryshoni fjalëkalimet vetëm nëse dikush e ka parë pajisjen",
                        "en": "Change the passwords only if somebody has seen the device",
                        "mk": "Да ги смените лозинките само ако некој го видел уредот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Të kërkoni pajisjen vetë mbi rrjet pa njoftuar askënd",
                        "en": "Look for the device on the network yourself without telling anyone",
                        "mk": "Да го барате уредот сами по мрежа без да известите некој",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Njoftim i menjëhershëm. Ku gjendet: në fund të 'Kur përdorni pajisje personale'.",
                "en": "Immediate reporting. Find this: at the end of 'When you use a personal device'.",
                "mk": "Немедно пријавување. Каде се наоѓа: на крајот од 'Кога користите личен уред'.",
            },
        },
    ],
    "perparimete-dhe-instalimet": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Nga ku duhet të instaloni një program që ju duhet për punë?",
                "en": "Where should you install a program you need for work?",
                "mk": "Од каде треба да инсталирате програма што ви е потребна за работа?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Nga faqja zyrtare e zhvilluesit ose nga dyqani i aplikacioneve",
                        "en": "From the developer's official page or from the app store",
                        "mk": "Од официјалната страница на програмерот или од продавницата на апликации",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Nga një lidhje e dërguar në një grup mesazhi",
                        "en": "From a link sent in a group chat",
                        "mk": "Од линк испратен во група за пораки",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Nga arkivi që vjen me email",
                        "en": "From the archive that arrives by email",
                        "mk": "Од архивата што пристигнува по е-пошта",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Nga faqja e parë që del në kërkim",
                        "en": "From the first page that shows up in the search results",
                        "mk": "Од првата страница што се појавува во пребарувањето",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Vetëm burimi zyrtar. Ku gjendet: në 'Rregullet para se të instaloni'.",
                "en": "Official source only. Find this: 'Rules before you install'.",
                "mk": "Само официјалниот извор. Каде се наоѓа: во 'Правила пред инсталација'.",
            },
        },
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Nëse nuk mund ta shpjegoni pse një program kërkon një leje të caktuar, ai nuk është programi që ju duhet.",
                "en": "If you cannot explain why a program needs a particular permission, it is not the program you need.",
                "mk": "Ако не можете да објасните зошто некоја програма бара одредено дозвола, тогаш тоа не е програмата што ви е потребна.",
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
                "sq": "E vërtetë, është rregulli i artë. Ku gjendet: në 'Rregulli i artë'.",
                "en": "True, it is the golden rule. Find this: 'The golden rule'.",
                "mk": "Точно, тоа е златното правило. Каде се наоѓа: во 'Златно правило'.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Çfarë duhet të bëni nëse gjeni një skedar në pajisje që nuk e njihni?",
                "en": "What should you do if you find a file on the device that you do not recognise?",
                "mk": "Што треба да направите ако најдете датотека на уредот што не ја препознавате?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Të njoftoni ekipin e sigurisë dhe të ndiqni udhëzimet e ekipit të IT",
                        "en": "Tell the security team and follow the instructions from your IT team",
                        "mk": "Да го известите тимот за безбедност и да ги следите упатствата на вашиот ИТ тим",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Të e fshini menjëherë nga desktopi",
                        "en": "Delete it from the desktop right away",
                        "mk": "Да ја избришете веднаш од десктопот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Të e hapni për të parë çfarë përmban",
                        "en": "Open it to see what it contains",
                        "mk": "Да ја отворите за да видите што содржи",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Të e kopjoni në një disk tjetër dhe ta ruani atje",
                        "en": "Copy it to another disk and keep it there",
                        "mk": "Да ја копирате на друг диск и да ја чувате таму",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Ndiqni udhëzimet e IT. Ku gjendet: në 'Vetëkontrolli në dy minuta'.",
                "en": "Follow the IT instructions. Find this: 'A two-minute self-check'.",
                "mk": "Следете ги упатствата на ИТ. Каде се наоѓа: во 'Самопроверка за две минути'.",
            },
        },
    ],
    "backup-et": [
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Të gjitha kopjet e backup-it duhet të ruhen në të njëjtin vend që t'i gjini shpejt.",
                "en": "All backup copies should be kept in the same place so that you find them quickly.",
                "mk": "Сите копии од резервната копија треба да се чуваат на исто место за да ги најдете брзо.",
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
                "sq": "Kopjet duhet të ndahen. Ku gjendet: në 'Rregulli 3-2-1 për punë'.",
                "en": "The copies must be separated. Find this: 'The 3-2-1 rule at work'.",
                "mk": "Копиите треба да се раздвојат. Каде се наоѓа: во 'Правилото 3-2-1 во работата'.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Ku duhet të ruhen kopjet e fjalëkalimeve të backup-eve?",
                "en": "Where should password copies for backups be stored?",
                "mk": "Каде треба да се чуваат копиите од лозинките на резервните копии?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Jashtë emailit dhe jashtë rrjeteve të ndërruara",
                        "en": "Outside email and outside shared networks",
                        "mk": "Надвор од е-поштата и надвор од заедничките мрежи",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Në email-in e punës, që t'i gjini gjithmonë",
                        "en": "In work email, so that you always have them",
                        "mk": "Во работната е-пошта, за да ги имате секогаш",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Në të njëjtën dosje ku mbahen kopjet e dokumenteve",
                        "en": "In the same folder where the document copies are kept",
                        "mk": "Во истата папка каде што се чуваат копиите на документите",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Në llogarinë e përbashkët të punës, si të gjitha të tjerat",
                        "en": "In the shared work account, like all the other ones",
                        "mk": "Во заедничката работна сметка, како и сите други",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Jashtë emailit dhe rrjeteve. Ku gjendet: në 'Cili backup është i vërtetë'.",
                "en": "Outside email and shared networks. Find this: 'Which backup is real'.",
                "mk": "Надвор од е-поштата и мрежите. Каде се наоѓа: во 'Која резервна копија е вистинска'.",
            },
        },
    ],
}
