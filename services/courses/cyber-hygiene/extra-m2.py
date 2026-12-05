"""Pyetje shtesë — moduli 2: Phishing dhe mashtrimet."""

EXTRA = {
    "si-njohet-phishing": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, çfarë kërkon vërtet phishing-i nga ju?",
                "en": "According to the lesson, what does phishing really want from you?",
                "mk": "Според урокот, што навистина бара фишингот од вас?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Të marrë kontroll mbi ju ose të marrë para",
                        "en": "To take control of you or to take money",
                        "mk": "Да добие контрола над вас или да добие пари",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Të hyjë në sistemin tuaj pa që ta vini re",
                        "en": "To break into your system without you noticing",
                        "mk": "Да пробие во вашиот систем без да забележите",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Të marrë vetëm kontaktin e udhëheqësve të institucionit",
                        "en": "To obtain only the contact details of the institution's leaders",
                        "mk": "Да добие само контакт-информации на раководителите на институцијата",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Të ndërtojë një faqe interneti për institucionin",
                        "en": "To build a website for the institution",
                        "mk": "Да изгради веб-страница за институцијата",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Objektivi nuk ndryshon me teknologjinë: kontroll ose para. Ku gjendet: në 'Çfarë është phishing-i' dhe në 'Përmbledhje'.",
                "en": "The objective does not change with technology: control or money. Find this: 'What phishing is' and 'Summary'.",
                "mk": "Целта не се менува со технологијата: контрола или пари. Каде се наоѓа: во 'Што е фишинг' и во 'O summarised'.",
            },
        },
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Një mesazh është me siguri phishing kur në të shfaqet vetëm një shenjë paralajmëruese, për shembull vetëm një urgjencë.",
                "en": "A message is certainly phishing when it shows only one warning sign, for example only some urgency.",
                "mk": "Пораката сигурно е фишинг кога во неа се појавува само еден знак за предупредување, на пример само итност.",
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
                "sq": "Një shenjë vetëm nuk e dëshmon phishing-in; disa së bashku janë paralajmërim i mjaftueshëm. Ku gjendet: në fund të 'Shenjat që duhen parë'.",
                "en": "One sign alone does not prove phishing; several together are a warning worth stopping for. Find this: at the end of 'The warning signs'.",
                "mk": "Еден знак не го докажува фишингот; неколку заедно се доволна аларма за да застанете. Каде се наоѓа: на крајот на 'Знаците на кои треба да се внимава'.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas kontrollit të pestë sekondash, cili është hapi më i sigurt kur një mesazh ju duket i dyshuar?",
                "en": "According to the five-second check, what is the safest step when a message looks suspicious?",
                "mk": "Според проверката од пет секунди, кој е најбезбедниот чекор кога пораката ви изгледа сомнежна?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Hapeni përmbajtjen nga një vend tjetër — shkruani adresën ju vetë ose përdorni faqen e preferuar",
                        "en": "Open the content from somewhere else — type the address yourself or use your bookmark",
                        "mk": "Отворете ја содржината од друго место — напишете ја адресата самите или употребете ја вашата омилена страница",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Klikoni lidhjen për të parë nëse faqja duket krejt e zakonshme",
                        "en": "Click the link to see whether the page looks completely normal",
                        "mk": "Да го кликнете линкот за да видите дали страницата изгледа сосема вообичаена",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Ktheni mesazhin dhe kërkoni një kopje të fjalëkalimit për ta verifikuar",
                        "en": "Reply to the message and ask for a copy of the password to verify it",
                        "mk": "Да одговорите на пораката и да побарате копија од лозинката за верификација",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Kontrolloni vetëm nëse mesazhi përmban logon e institucionit",
                        "en": "Simply check whether the message contains the institution's logo",
                        "mk": "Да проверите само дали пораката го содржи логото на институцијата",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Hapi i tretë: hapeni përmbajtjen nga një vend tjetër, jo nga mesazhi. Ku gjendet: në 'Kontrolli i pestë sekondash', pika 3.",
                "en": "Step three: open the content from somewhere else, not from the message. Find this: 'The five-second check', point 3.",
                "mk": "Третиот чекор: отворете ја содржината од друго место, не од пораката. Каде се наоѓа: во 'Проверка од пет секунди', точка 3.",
            },
        },
    ],
    "emailet-sms-et-dhe-telefoni": [
        {
            "type": "multi",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, cilat nga këto janë truke tipike sipas kanalit? Zgjidhni të gjitha opsionet që vlejnë.",
                "en": "According to the lesson, which of these are typical tricks by channel? Select all options that apply.",
                "mk": "Според урокот, кои од овае се типични трикови според каналот? Изберете ги сите точни одговори.",
            },
            "options": [
                {
                    "label": {
                        "sq": "Email — lidhje që fshihin destinacionin dhe bashkëngjitje me zgjerime të çuditshme, si `.zip` ose `.html`",
                        "en": "Email — links that hide their destination and attachments with unusual extensions such as `.zip` or `.html`",
                        "mk": "Е-пошта — линкови што го сокриваат одредиштето и прилози со необични наставки како `.zip` или `.html`",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "SMS — mesazh i shkurtër dhe i përgjithshëm, me numra që janë lokalë",
                        "en": "SMS — a short, vague message, with numbers that are often local",
                        "mk": "СМС — кратка и нејасна порака, со броеви што често се локални",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Telefon — dikush pretendon të jetë nga IT-ja ose banka dhe kërkon që të vendosni një „ndihmës sigurie“ në ekran",
                        "en": "Phone — someone claims to be from IT or the bank and asks you to install a “security helper” on screen",
                        "mk": "Телефон — некој се претставува како ИТ или од банката и бара да инсталирате „помошник за безбедност“ на екранот",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Telefon — thirrja është e sigurt sepse numri që shfaqet është numri i institucionit",
                        "en": "Phone — the call is safe because the number shown is the institution's number",
                        "mk": "Телефон — повикот е безбеден бидејќи прикажаниот број е бројот на институцијата",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Tre kanale, tre guxhe: emaili fsheh destinacionin, SMS-i është i shkurtër, telefoni përdor zë të autoritetit. Ku gjendet: në 'Shenjat tipike sipas kanalit'.",
                "en": "Three channels, three wrappers: email hides the destination, SMS is short, the phone call uses the voice of authority. Find this: 'Typical tricks by channel'.",
                "mk": "Три канали, три обвивки: е-поштата го сокрива одредиштето, СМС-от е краток, повикот ја користи авторитетот на гласот. Каде се наоѓа: во 'Вообичаени трикови според каналот'.",
            },
        },
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Me telefon, phishing-i është më i rrezikshëm sepse nuk ka një adresë email-i që mund ta kontrolloni.",
                "en": "Over the phone, phishing is riskier because there is no email address you can check.",
                "mk": "Преку телефонот, фишингот е поризичен бидејќи нема адреса за е-пошта што можете да ја проверите.",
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
                "sq": "Pa adresë për t'u kontrolluar, duhet t'ju mbahet mend emri i institucionit dhe numri i tij i rregullt. Ku gjendet: në 'Kanali nuk e ndryshon rregullin'.",
                "en": "With no address to check, you rely on your memory of the institution's name and its real number. Find this: 'The channel does not change the rule'.",
                "mk": "Без адреса за проверка, се потпрете на вашата меморија за името на институцијата и нејзиниот вистински број. Каде се наоѓа: во 'Каналот не ја менува правилото'.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Në kontrollin e tre sekondave, çfarë bëni nëse përgjigjja është „jo“ te njëri prej tri pyetjeve?",
                "en": "In the three-second check, what do you do if the answer is “no” to one of the three questions?",
                "mk": "Во проверката од три секунди, што правите ако одговорот е „не“ на едно од трите прашања?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Nuk veproni dhe gjeni kontaktin zyrtar nga faqja zyrtare, vetë",
                        "en": "You do not act, and you find the official contact on the official site yourself",
                        "mk": "Не дејствувате и самите го пронаѓате официјалниот контакт на официјалната страница",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Përgjigjeni me një pyetje për verifikim, për të shpejtuar",
                        "en": "You reply with a verification question, to speed things up",
                        "mk": "Одговарате со прашање за верификација, за да забрзате",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Provoni lidhjen një herë, për të parë nëse faqja hapet",
                        "en": "You try the link once, to see whether the page opens",
                        "mk": "Пробувате го линкот еднаш, за да видите дали страницата се отвора",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Pyetni kërkuesin ta vazhdojë nesër, kur keni më shumë kohë",
                        "en": "You ask the requester to continue tomorrow, when you have more time",
                        "mk": "Барате од барателот да продолжи утре, кога имате повеќе време",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Një „jo“ mjafton për të ndaluar; kontakti zyrtar gjendet nga faqja zyrtare. Ku gjendet: në fund të 'Kontrollit i tre sekondave'.",
                "en": "One “no” is enough to stop; the official contact is found on the official site. Find this: at the end of 'The three-second check'.",
                "mk": "Едно „не“ е доволно за да застанете; официјалниот контакт се наоѓа на официјалната страница. Каде се наоѓа: на крајот на 'Проверката од три секунди'.",
            },
        },
    ],
    "mashtrimet-dhe-urgjencat": [
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Edhe kur puna ekziston vërtet, emaili i ofertës së punës mund të përdoret për të vendosur softuer të dëmtuar në pajisjen tuaj.",
                "en": "Even when the job is genuinely real, the job offer email can be used to install harmful software on your device.",
                "mk": "Дури и кога работата навистина постои, е-поштата со понуда за работа може да се искористи за инсталирање штетен софтвер на вашиот уред.",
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
                "sq": "Qëllimi nuk është të japë punë, por të vendosë softuer të dëmtuar. Ku gjendet: në 'Teknikat e reja', te kërkesa e punës.",
                "en": "The aim is not to give you a job but to install harmful software. Find this: 'Newer techniques', the job offer paragraph.",
                "mk": "Целта не е да ви даде работа, туку да инсталира штетен софтвер. Каде се наоѓа: во 'Постари техники', во делот за понудата за работа.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas procedurës katër-hapëshe të leksionit, cili është hapi i tretë?",
                "en": "According to the lesson's four-step procedure, what is the third step?",
                "mk": "Според постапката од четири чекори во урокот, кој е третиот чекор?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Kërkoni kohë — një kërkesë e vërtetë nuk ka pse t'ju humbë një natë gjumi",
                        "en": "Ask for time — a genuine request never needs to cost you a sleepless night",
                        "mk": "Барајте време — вистинско барање никогаш не мора да ви ја дену ноќта",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Njoftoni menjëherë ekipin e sigurisë me të gjitha detajet",
                        "en": "Notify the security team immediately with all the details",
                        "mk": "Известувате го веднаш тимот за безбедност со сите детали",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Kontrolloni adresën e dërguesit, nëse mesazhi ka ardhur me email",
                        "en": "Check the sender's address, if the message arrived by email",
                        "mk": "Проверувате ја адресата на испраќачот, ако пораката дошла по е-пошта",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Kërkoni ndjesë nga mashtrimi për kohën që ju ka marrë",
                        "en": "Apologise for the impersonation for the time it has taken you",
                        "mk": "Се извинувате за лажното претставување за времето што ве земало",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Rendi është: ndaluni, kontrolloni në një kanal tjetër, kërkoni kohë, raportoni. Ku gjendet: në 'Vendimi i vetëm që ruan', pika 3.",
                "en": "The order is: stop, check through another channel, ask for time, report. Find this: 'The one decision that saves you', point 3.",
                "mk": "Редоследот е: застанете, проверете преку друг канал, побарајте време, пријавете. Каде се наоѓа: во 'Едното решение што го штити', точка 3.",
            },
        },
    ],
}
