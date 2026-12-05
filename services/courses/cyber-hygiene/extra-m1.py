"""Pyetje shtesë — moduli 1: Fjalëkalimet dhe MFA."""

EXTRA = {
    "si-behet-nje-fjalekalim-i-forte": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas rregullit më të thjeshtë në leksion, sa shenja duhet të ketë minimumi një fjalëkalim i fortë?",
                "en": "According to the simplest rule in the lesson, how many characters should a strong password have at minimum?",
                "mk": "Според најпростото правило во лекцијата, колку знаци треба да има најмалку една силна лозинка?",
            },
            "options": [
                {
                    "label": {
                        "sq": "12–16 shenja",
                        "en": "12–16 characters",
                        "mk": "12–16 знаци",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "8 shenja",
                        "en": "8 characters",
                        "mk": "8 знаци",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "6 shenja",
                        "en": "6 characters",
                        "mk": "6 знаци",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "4 shenja",
                        "en": "4 characters",
                        "mk": "4 знаци",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Minimumi 12–16 shenja. Ku gjendet: te rregulli më i thjeshtë.",
                "en": "At least 12–16 characters. Find this: in the simplest rule.",
                "mk": "Најмалку 12–16 знаци. Каде се наоѓа: во најпростото правило.",
            },
        },
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Shtimi i një shenjeje të çuditshme në fund të fjalëkalimit e bën atë shumë më të sigurt.",
                "en": "Adding a special character at the end of a password makes it much more secure.",
                "mk": "Додавањето специјален знак на крајот на лозинката ја прави многу посигурна.",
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
                "sq": "Shenjat e çuditshme shtojnë pak siguri. Ku gjendet: te «Pse shenjat e çuditshme nuk e bëjnë të fortë».",
                "en": "Special characters add little security. Find this: in «Why special characters are not enough».",
                "mk": "Необичните знаци додаваат малку безбедност. Каде се наоѓа: во „Зошто не се доволни необичните знаци“.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas shembullit praktik të leksionit, pse fjalëkalimi `Tirana2024!` është i dobët?",
                "en": "According to the practical example in the lesson, why is the password `Tirana2024!` weak?",
                "mk": "Според практичниот пример во лекцијата, зошто лозинката `Skopje2024!` е слаба?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Ka vetëm 11 shenja dhe përmban një qytet dhe një vit",
                        "en": "It has only 11 characters and contains a city and a year",
                        "mk": "Има само 11 знаци и содржи град и година",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Nuk ka asnjë shenjë të çuditshme",
                        "en": "It contains no special character at all",
                        "mk": "Нема ниту еден необичен знак",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Është shumë i gjatë dhe i pamundshëm për t'u mbajtur mend",
                        "en": "It is far too long to be remembered",
                        "mk": "Премногу е долга за да се запамети",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Nuk e njeh askush, prandaj është e padëgjugueshme",
                        "en": "Nobody knows it, so it is unguessable",
                        "mk": "Никој го не знае, па е недосеглива",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "11 shenja, qytet dhe vit. Ku gjendet: te «Shembull praktik».",
                "en": "11 characters, a city and a year. Find this: in «A practical example».",
                "mk": "11 знаци, град и година. Каде се наоѓа: во „Пример од практиката“.",
            },
        },
    ],
    "fjalekalime-unike-dhe-menaxhimi": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, pse është e rrezikshme të përdorni të njëjtin fjalëkalim për emailin, intranetin dhe bankën?",
                "en": "According to the lesson, why is it risky to use the same password for email, the intranet and online banking?",
                "mk": "Според лекцијата, зошто е ризично да ја користите истата лозинка за е-поштата, интранетот и банката?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Sepse një vjedhje e vetme jep hyrje në të trea",
                        "en": "Because a single theft gives access to all three",
                        "mk": "Затоа што едно крадење дава пристап до сите три",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Sepse rrjeti celular nuk është gjithmonë i sigurt",
                        "en": "Because the mobile network is not always reliable",
                        "mk": "Затоа што мобилната мрежа не се секогаш сигурна",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Sepse fjalëkalimet duhet ndërruar çdo muaj",
                        "en": "Because passwords must be changed every month",
                        "mk": "Затоа што лозинките треба да се менуваат секој месец",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Sepse menaxheri i fjalëkalimeve nuk e mbështet këtë",
                        "en": "Because the password manager does not support this",
                        "mk": "Затоа што менаџерот на лозинки не го поддржува тоа",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Një vjedhje jep hyrje në të trea. Ku gjendet: te «Pse një fjalëkalim i vetëm nuk mjafton».",
                "en": "One theft opens all three. Find this: in «Why one strong password is not enough».",
                "mk": "Едно крадење отвора сè трите. Каде се наоѓа: во „Зошто една силна лозинка не е доволна“.",
            },
        },
        {
            "type": "multi",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, në cilat raste duhet të ndërroni një fjalëkalim që e keni përdorur? Zgjidhni të gjitha opsionet që vlejnë.",
                "en": "According to the lesson, in which situations should you change a password you have been using? Select all options that apply.",
                "mk": "Според лекцијата, во кои ситуации треба да ја менувате лозинката што сте ја користеле? Изберете ги сите точни одговори.",
            },
            "options": [
                {
                    "label": {
                        "sq": "Kur dikush tjetër ka qenë në kontakt me pajisjen tuaj",
                        "en": "Someone else has been in contact with your device",
                        "mk": "Некој друг имал контакт со вашето уред",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Kur keni qenë në një rrjet publik dhe keni hynë në llogari pa VPN",
                        "en": "You used an account on a public network without a VPN",
                        "mk": "Сте користиле сметка на јавна мрежа без VPN",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Kur i raportoni një incident ekipit të sigurisë",
                        "en": "You report an incident to the security team",
                        "mk": "Пријавувате инцидент кај тимот за безбедност",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Kur fjalëkalimi ka qenë i përdorur gjashtë muaj rresht",
                        "en": "The password has been used for six months in a row",
                        "mk": "Лозинката е користена шест месеци по ред",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Ndërrimi vjen kur ndryshon rreziku. Ku gjendet: te «Kur duhet ndërruar një fjalëkalim».",
                "en": "You rotate when the risk changes. Find this: in «When a password must change».",
                "mk": "Менувањето доаѓа кога се менува ризикот. Каде се наоѓа: во „Кога треба да се менува лозинката“.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, cili është këshilla e saktë për menaxherin e fjalëkalimeve?",
                "en": "According to the lesson, what is the correct advice about the password manager?",
                "mk": "Според лекцијата, кој е правилниот совет за менаџерот на лозинки?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Zgjidhni një menaxher me kod të hapur ose të licencuar nga organizata juaj",
                        "en": "Choose a manager with open code or one licensed by your organisation",
                        "mk": "Изберете менаџер со отворен код или лиценциран од вашата организација",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Ruajeni master-fjalëkalimin në emailin tuaj",
                        "en": "Store the master password in your email",
                        "mk": "Чувајте ја главната лозинка во вашата е-пошта",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Ndani master-fjalëkalimin me ekipin tuaj",
                        "en": "Share the master password with your team",
                        "mk": "Спуштете ја главната лозинка со вашиот тим",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Shkruajeni master-fjalëkalimin në një fletë pranë ekranit",
                        "en": "Write the master password on a sheet next to your screen",
                        "mk": "Запишете ја главната лозинка на лист до екранот",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Kod i hapur ose licencë. Ku gjendet: te «Dy mënyra për t'i ruajtur të ndryshme».",
                "en": "Open code or licensed. Find this: in «Two ways to keep them apart».",
                "mk": "Отворен код или лиценца. Каде се наоѓа: во „Два начина да ги држите различни“.",
            },
        },
    ],
    "mfa-dy-faktor": [
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Kodi me njëherë që vjen me SMS është më i sigurt se aplikacioni i autentikimit.",
                "en": "The one-time code that arrives by SMS is more secure than an authenticator app.",
                "mk": "Еднократниот код што доаѓа по СМС е посигурен од апликацијата за авентикација.",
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
                "sq": "Aplikacioni është më i sigurt. Ku gjendet: te «Cilën metodë të zgjidhni».",
                "en": "The app is stronger. Find this: in «Choosing a method».",
                "mk": "Апликацијата е посилна. Каде се наоѓа: во „Избор на метод“.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, çfarë përfaqëson faktori «diçka që e ke» te MFA-ja?",
                "en": "According to the lesson, what does the MFA factor «something you have» refer to?",
                "mk": "Според лекцијата, на што се однесува МФА факторот „нешто што го имате“?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Te telefoni ose çelësi fizik",
                        "en": "Your phone or the physical security key",
                        "mk": "На телефонот или физичкиот клуч",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Te fjalëkalimi",
                        "en": "The password",
                        "mk": "На лозинката",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Te gishti, fytyra ose zëri",
                        "en": "Your fingerprint, face or voice",
                        "mk": "На прстот, лицето или гласот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Te kodi i njëherëshmi i dërguar me email",
                        "en": "The one-time code sent by email",
                        "mk": "На еднократниот код испратен по е-пошта",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Telefoni ose çelësi fizik. Ku gjendet: te «Çfarë është MFA» — tri llojet e faktorëve.",
                "en": "The phone or the physical key. Find this: in «What MFA is» — the three kinds of factors.",
                "mk": "Телефонот или физичкиот клуч. Каде се наоѓа: во „Што е МФА“ — трите видови фактори.",
            },
        },
    ],
}
