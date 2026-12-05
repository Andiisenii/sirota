"""Moduli m4-organizata — Phishing-i në organizatë."""

LESSONS = [
    {
        "slug": "klikimi-dhe-nderprerja",
        "index": 1,
        "duration_min": 7,
        "title": {
            "sq": "Kur klikon: ndërprerja e faqes në orën e parë",
            "en": "After you click: stopping the incident in the first hour",
            "mk": "Откако кликнавте: запирање на инцидентот во првиот час",
        },
        "objectives": {
            "sq": [
                "Të ndaloni menjëherë vazhdimin e shkarkimit të të dhënave pas klikimit në një lidhje mashtruese.",
                "Të ruani provat (emailin, skedarin, pamjen e faqes) në vend që t'i fshini.",
                "Të njoftoni kanalin e raportimit të incidenteve brenda afatit të brendshëm.",
            ],
            "en": [
                "Stop any further download of data immediately after clicking a deceptive link.",
                "Preserve the evidence (the email, the file, the page view) instead of deleting it.",
                "Notify the incident reporting channel within the internal deadline.",
            ],
            "mk": [
                "Да го запрете понатамушното преземање податоци веднаш по кликот на измамничка врска.",
                "Да ги зачувате доказите (мејлуот, документот, приказот на страницата) наместо да ги избришете.",
                "Да го известите каналот за пријавување инциденти во договорениот внатрешен рок.",
            ],
        },
        "body_md": {
            "sq": (
                "## Kur klikon: çfarë bën brenda orës së parë\n\n"
                "Kur një punonjës klikon një lidhje të ndërtuar nga mashtruesi, paniku është e "
                "kuptueshme, por instinkti i parë — “mbyll faqen dhe harroje” — është pikërisht ajo që "
                "e bën dëmin më të madh. Në organizatë, çdo klik është nisje e mundshme incidenti dhe "
                "çdo minutë pa veprim rrit shansin për humbje të dhënash.\n\n"
                "## Rrjedha e parë veprimesh\n\n"
                "Hapi i parë është ndarja e menjëhershme. Nëse keni hapur skedar ose faqe, shkëputeni "
                "lidhjen e internetit ose fikni rrëfaktorin e punës. Kjo nuk është panik: mbyllja e lidhjes "
                "e ndalon shkarkimin e vazhdueshëm të skedarit dhe kontaktin me serverin e mashtruesit. Mos e "
                "fshini emailin dhe mos e mbyllni antivirusin; të dyja janë prova.\n\n"
                "Hapi i dytë është njoftimi. Telefononi menjëherë kanalin e raportimit të incidenteve ose "
                "ndihmën teknike, edhe nëse nuk jeni i sigurt nëse keni dhënë fjalëkalimin. Raporti i "
                "hershëm nuk është akuzë; është informacion që lejon ekipin të bëjë punë të vërtetë.\n\n"
                "## Çfarë ndodh pas raportimit\n\n"
                "Ekipi i sigurisë do të ndërtojë një listë të llogarive dhe pajisjeve që mund të jenë "
                "prekur, do të kërkojë ndërrim të fjalëkalimeve nga një pajisje e pastër dhe do të kontrollojë "
                "postin për mesazhe të dërguara nga llogaria juaj. Nëse keni vendosur fjalëkalim, kërkoni "
                "ndërrim të menjëhershëm dhe aktivizoni autentikim me dy faktorë.\n\n"
                "## Si raportohet\n\n"
                "Raportoni gjithmonë në mënyrë faktike: çfarë klikuat, kur, çfarë shfaqet pas klikimit "
                "dhe a vendosët fjalëkalim. Mos e fshini mesazhin para se ekipi ta shohë; ai mund të "
                "përmbajë domene që duhen bllokuar për të gjithë.\n\n"
                "## Përgjegjësia e punonjësit\n\n"
                "Askush nuk akuzohet për raportim të shpejtë, edhe nëse ka klikuar. Organizata ka rregull "
                "për këtë: të gjitha kontrollet janë ndërtuar për të ndaluar sulmin, jo për të ndjekur "
                "njerëzit. Sa më shpejt raportoni, aq më shumë mundësi ka ekipi të kufizojë dëmin."
            ),
            "en": (
                "## After you click: what to do in the first hour\n\n"
                "When an employee clicks a link built by a deceiver, panic is understandable, but the "
                "first instinct — “close the tab and forget it” — is exactly what turns a small problem "
                "into a large one. Inside an organisation every click is the possible start of an "
                "incident, and every minute without action increases the chance of data loss.\n\n"
                "## The first sequence of steps\n\n"
                "The first step is immediate disconnection. If you opened a file or a page, cut the "
                "internet connection or switch off the work router. This is not panic: closing the "
                "connection stops any further download and blocks contact with the deceiver’s server. "
                "Do not delete the email and do not disable the antivirus; both are evidence.\n\n"
                "The second step is notification. Call the incident reporting channel or the help desk "
                "right away, even if you are not sure whether you entered a password. An early report is "
                "not an accusation; it is information that lets the team do real work.\n\n"
                "## What happens after the report\n\n"
                "The security team will build a list of accounts and devices that may be affected, ask "
                "you to change passwords from a clean device, and check your mailbox for messages sent "
                "from your account. If you did enter a password, request an immediate change and turn "
                "on two-factor authentication.\n\n"
                "## How to report\n\n"
                "Always report factually: what you clicked, when, what appeared after the click, and "
                "whether you entered a password. Never delete the message before the team has seen it; "
                "it may contain domains that must be blocked for everyone.\n\n"
                "## The responsibility of the employee\n\n"
                "Nobody is punished for a fast report, even if they did click. The organisation has a "
                "rule for this: all controls are built to stop the attack, not to hunt people down. The "
                "faster you report, the more room the team has to limit the damage."
            ),
            "mk": (
                "## Откако кликнавте: што да направите во првиот час\n\n"
                "Кога вработен кликне на линк направен од измамник, паниката е разбирлива, но првиот "
                "инстинкт — „затвори ја заборот и не размислувај“ — е токму тоа што малата проблема ја "
                "претвора во голема. Во организацијата секој клик е можен почеток на инцидент, а секоја "
                "минута без постапка ја зголемува шансата за загуба на податоци.\n\n"
                "## Првата низа постапки\n\n"
                "Првиот чекор е моменталното прекинување на врската. Ако отвориле документ или "
                "страница, исклучете ја интернет конекцијата или изгаснете го работниот рутер. Тоа не е "
                "паника: прекинувањето на врската го спречува понатамушното преземање на документот и "
                "го блокира контактот со серверот на измамникот. Не го бришете мејлуот и не ја "
                "исклучувајте антивирусната програма; и двете се докази.\n\n"
                "Вториот чекор е известувањето. Јавте се веднаш на каналот за пријавување инциденти или "
                "на службата за поддршка, дури и ако не сте сигурни дали сте внеле лозинка. Раното "
                "пријавување не е обвинение; тоа се информации што му овозволуваат на тимот да стори "
                "вистинска работа.\n\n"
                "## Што се случува по пријавувањето\n\n"
                "Тимот за безбедност ќе состави список на сметки и уреди кои можеби се загрозени, ќе "
                "побара промена на лозинките од чист уред и ќе ги провери вашите пораки за испратени "
                "од вашата сметка. Ако сте внеле лозинка, побарајте итна промена и вклучете "
                "двофакторска автентификација.\n\n"
                "## Како се известува\n\n"
                "Секогаш известувајте фактолошки: што сте кликнале, кога, што се појави по кликот и дали "
                "сте внеле лозинка. Никогаш не бришете пораката пред тимот да ја види; таа може да "
                "содржи домени што треба да се блокираат за сите.\n\n"
                "## Одговорноста на вработениот\n\n"
                "Никој не се казнува за брзо известување, дури и ако навистина кликнал. Организацијата "
                "има правило за ова: сите контроли се направени за да ја спречат нападата, а не да "
                "прогонуваат луѓе. Колку поскоро известувате, толку повеќе простор има тимот да ја "
                "ограничи штетата."
            ),
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet bërë i pari pasi keni klikuar një lidhje të dyshimtë?",
                    "en": "What should be done first after you click a suspicious link?",
                    "mk": "Што треба да се направи прво по кликнување на сомнеживата врска?",
                },
                "scenario_md": {
                    "sq": "Neni një punonjës në zyrë. Hapni një skedar që merrni nga një mesazh dhe faqja ngarkohet për shumë sekonda.",
                    "en": "You are an employee in the office. You open a file received in a message and the page keeps loading for many seconds.",
                    "mk": "Вработен сте во канцеларијата. Отворате документ добиен во порака и страницата се вчитува долго.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të shkëputet lidhja e internetit ose të fiket rrëfaktori i punës",
                            "en": "Disconnect from the internet or switch off the work router",
                            "mk": "Да се прекине интернет конекцијата или да се изгасне работниот рутер",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të mbyllet faqja dhe të vazhdohet puna, sepse skedari nuk ka shkaktuar dëm",
                            "en": "Close the page and carry on working, since the file caused no harm",
                            "mk": "Да се затвори страницата и да се продолжи со работата, бидејќи документот не наштетил",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshohet fjalëkalimi më vonë, pas mbledhjes javore",
                            "en": "Change the password later, after the weekly meeting",
                            "mk": "Да се промени лозинката подоцна, по неделниот состанок",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të fshihet emaili që kolegët të mos shqetësohen",
                            "en": "Delete the email so that colleagues do not worry",
                            "mk": "Да се избрише мејлуот за да не се возмурат колегите",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ndarja e menjëhershme e ndalon vazhdimin e shkarkimit. Ku gjendet: te ndarja “Rruga e parë veprimesh”.",
                    "en": "Immediate disconnection stops any further download. Find this: in the section “The first sequence of steps”.",
                    "mk": "Моменталното прекинување го спречува понатамушното преземање. Каде се наоѓа: во делот „Првата низа постапки“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cilat veprime janë të sakta pas një klikimi në lidhje mashtruese?",
                    "en": "Which actions are correct after clicking a deceptive link?",
                    "mk": "Кои постапки се точни по кликнување на измамничка врска?",
                },
                "scenario_md": {
                    "sq": "Një orë pas klikimit punonjësi ende nuk ka raportuar asgjë.",
                    "en": "An hour after the click, the employee still has not reported anything.",
                    "mk": "Еден час по кликот, вработениот сè уште не пријавил ништо.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Njoftoni kanalin e raportimit sa më shpejt",
                            "en": "Notify the reporting channel as soon as possible",
                            "mk": "Да го известите каналот за пријавување што е можно поскоро",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ruani emailin dhe skedarin si prova, pa i fshirë",
                            "en": "Keep the email and the file as evidence and do not delete them",
                            "mk": "Да ги зачувате мејлуот и документот како докази и да не ги бришете",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kontrolloni postin për mesazhe të dërguara nga llogaria juaj",
                            "en": "Check your mailbox for messages sent from your own account",
                            "mk": "Да ги проверите своите пораки за испратени од вашата сметка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Dërgoni një njoftim te të gjithë kolegët se keni klikuar",
                            "en": "Send a notice to all colleagues that you clicked",
                            "mk": "Да испратите известување до сите колеги дека сте кликнале",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Pretni deri nesër për të parë nëse del ndonjë problem",
                            "en": "Wait until tomorrow to see whether any problem appears",
                            "mk": "Да почекате до утре да видите дали ќе се појави проблем",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Të tria veprimet ruajnë mundësinë e ndërhyrjes në kohë. Ku gjendet: te “Rruga e parë veprimesh” dhe “Çfarë ndodh pas raportimit”.",
                    "en": "These three actions preserve the option of a timely intervention. Find this: in “The first sequence of steps” and “What happens after the report”.",
                    "mk": "Трите постапки го зачувуваат можноста за итна интервенција. Каде се наоѓа: во „Првата низа постапки“ и „Што се случува по пријавувањето“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet të bëjë punonjësja në këtë situatë?",
                    "en": "What should the employee do in this situation?",
                    "mk": "Што треба да направи вработената во оваа ситуација?",
                },
                "scenario_md": {
                    "sq": "Një punonjëse hap një skedar që i erdhi me email nga një koleg dhe hyri në një faqe që kërkonte të ridërtohej për verifikim te faqja e bankës. Ajo nuk dëshiron ta thotë këtë kolegu, sepse i ka dhënë shumë punë vitin e fundit.",
                    "en": "An employee opens a file that arrived by email from a colleague and lands on a page that redirects to a bank page for verification. She does not want to tell that colleague, because he gave her a lot of work last year.",
                    "mk": "Вработена отвора документ добиен преку мејл од колега и стигнува на страница што го пренасочува на банковска страница за верификација. Таа не сака да му каже на тој колега, бидејќи минатата година му даде многу работа.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të njoftojë menjëherë kanalin e raportimit dhe të ndiqë rrjedhën e parë veprimesh",
                            "en": "Notify the reporting channel immediately and follow the first sequence of steps",
                            "mk": "Веднаш да го извести каналот за пријавување и да ја следи првата низа постапки",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të pretë deri të nesër për të parë nëse llogaria ka ndryshuar",
                            "en": "Wait until tomorrow to see whether the account has changed",
                            "mk": "Да почека до утре да види дали сметката се променила",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të shkruajë përsëri kolegut për të kërkuar sqarim",
                            "en": "Reply to the colleague asking for clarification",
                            "mk": "Да му одговори на колегата барајќи појаснување",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të fshijë emailin dhe të mos u thotë askujt",
                            "en": "Delete the email and tell nobody",
                            "mk": "Да го избрише мејлуот и да не каже на никого",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Nuk ka rëndësi kush është mashtruesi, ka rëndësi sa shpejt ndalohet shkarkimi. Ku gjendet: te “Rruga e parë veprimesh”.",
                    "en": "Who the deceiver is does not matter, stopping the download fast does. Find this: in “The first sequence of steps”.",
                    "mk": "Не е важно кој е измамникот, важно е брзо да се запре преземањето. Каде се наоѓа: во „Првата низа постапки“.",
                },
            },
            {
                "type": "true_false",
                "points": 5,
                "prompt": {
                    "sq": "Raporti i parë i incidentit pritet të jetë i plotë dhe i verifikuar plotësisht nga vetë punonjësi.",
                    "en": "The first incident report is expected to be complete and fully verified by the employee.",
                    "mk": "Првиот извештај за инцидентот се очекува да биде целосен и целосно проверен од самиот вработен.",
                },
                "scenario_md": {
                    "sq": "Punonjësi ka gjashtë minuta për të shkruar mesazhin e parë të raportimit.",
                    "en": "The employee has six minutes to write the first report message.",
                    "mk": "Вработениот има шест минути да го напише првото известување.",
                },
                "options": [
                    {
                        "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                        "correct": False,
                    },
                    {
                        "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Mjafton një mesazh i shkurtër me tri fakte për të nisur punën. Ku gjendet: te “Si raportohet”.",
                    "en": "A short message with three facts is enough to start the work. Find this: in “How to report”.",
                    "mk": "Доста е кратка порака со три факти за да започне работата. Каде се наоѓа: во „Како се известува“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Çfarë informacioni duhet të përfshihet në raportin e parë të incidentit?",
                    "en": "What information should the first incident report contain?",
                    "mk": "Кои информации треба да ги содржи првиот извештај за инцидентот?",
                },
                "scenario_md": {
                    "sq": "Ekipi i sigurisë merr një mesazh nga një punonjës dhe duhet të vendosë çfarë të bëjë më tej.",
                    "en": "The security team receives a message from an employee and must decide what to do next.",
                    "mk": "Тимот за безбедност добива порака од вработен и мора да одлучи што да прави понатаму.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Çfarë lidhje u klikua dhe në çfarë ore",
                            "en": "Which link was clicked and at what time",
                            "mk": "Која врска е кликната и во кое време",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "A u vendos fjalëkalimi dhe a u shfaq ndonjë dritarje kërkese",
                            "en": "Whether a password was entered and whether a prompt appeared",
                            "mk": "Дали е внесена лозинка и дали се појавил прозорец со барање",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Çfarë vepruat menjëherë pas klikimit",
                            "en": "What you did immediately after the click",
                            "mk": "Што сте направиле веднаш по кликот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kush mendoni ju se është mashtruesi",
                            "en": "Who you think the deceiver is",
                            "mk": "Кој мислите дека е измамникот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Cilin koleg duhet të ndëshktoni",
                            "en": "Which colleague should be punished",
                            "mk": "Кој колега треба да се казни",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Raporti i mirë është i shkurtër dhe faktor, jo i gjatë dhe i hamenduar. Ku gjendet: te “Si raportohet”.",
                    "en": "A good report is short and factual, not long and speculative. Find this: in “How to report”.",
                    "mk": "Добар извештај е краток и фактолошки, а не долг и со гадање. Каде се наоѓа: во „Како се известува“.",
                },
            },
        ],
    },
    {
        "slug": "raportimi-dhe-fakturat",
        "index": 2,
        "duration_min": 7,
        "title": {
            "sq": "Raportimi i incidentit dhe phishing-i në faktura",
            "en": "Reporting incidents and phishing in invoices",
            "mk": "Пријавување инциденти и фишинг во фактурите",
        },
        "objectives": {
            "sq": [
                "Të përdorni kanalin e duhur të raportimit dhe të respektoni afatin e brendshëm.",
                "Të njihni shenjat e mashtrimit në kërkesat për furnizime dhe në faktura.",
                "Të zbatoni rregullin e dyfishtë para se të pranoni çdo ndryshim financiar.",
            ],
            "en": [
                "Use the correct reporting channel and respect the internal deadline.",
                "Recognise the warning signs of deception in supplier requests and invoices.",
                "Apply the double-check rule before accepting any financial change.",
            ],
            "mk": [
                "Да го користите точниот канал за пријавување и да го почитувате внатрешниот рок.",
                "Да ги препознавате знаците на измамство во барањата на добавувачите и во фактурите.",
                "Да го применувате правилото на двојна проверка пред да прифатите финансиска промена.",
            ],
        },
        "body_md": {
            "sq": (
                "## Pse kanali i raportimit ka rëndësi\n\n"
                "Organizata mat kohën nga momenti i klikimit deri te momenti i raportimit. Sa më e "
                "shkurtër kjo kohë, aq më e vogël zona e prekur dhe aq më pak kosto. Prandaj çdo punonjës "
                "ka një kanal të vet të raportimit: një adresë email-i të dedikuar, një telefon 24/orë, "
                "ose një buton raportimi brenda sistemit të postës. Kanali nuk ndryshon midis njerëzve dhe "
                "nuk varet nga ajo nëse raportimi i mëparshëm u pranua me kënaqësi.\n\n"
                "Afati i brendshëm është i shkurtër, zakonisht një orë pune nga momenti kur punonjësi "
                "vëren diçka. Nuk keni nevojë të zbuloni kush është mashtruesi dhe nuk priteti të shkruani "
                "raport të plotë. Një mesazh i shkurtër me tri informacione — çfarë ndodhi, kur dhe "
                "çfarë vepruat — mjafton për të nisur punën.\n\n"
                "## Kur nuk ka dyshim, por ka pasuri\n\n"
                "Raportimi nuk është vetëm për phishing. Organizata do të dëgjonte me kënaqësi edhe një "
                "punonjës që thotë se mori një telefonicë nga dikush që kërkoi të ndryshojë numrin e "
                "llogarisë bankare. Edhe këto janë incidente të sigurisë, jo vetëm kur dhëna ka dalë jashtë "
                "organizatës.\n\n"
                "## Phishing-i në kontrata dhe furnizime\n\n"
                "Mashtrimi merr formën e kërkesës së rremë. Një menaxher furnizimi merr mesazh se "
                "lëshimi i një kontrate të re duhet miratuar, dhe i kërkohet të ndryshojë numrin e "
                "llogarisë për pagesat. Shpesh mesazhi vjen nga adresa e një kolegu, me emrin e tij të "
                "saktë, por me lidhje që nuk çon te serveri i vërtetë.\n\n"
                "Shenjat janë gjithnjë të njëjta: ndryshim i numrit të llogarisë bankare, afat shumë i "
                "shkurtër, kërkesë për “miratim urgjent”, dhe një email që nuk i përshtatet me tonin e "
                "zakonshëm të paletit. Nuk ka arsye që një furnitor të ndryshojë të dhënat e pagesës "
                "me email.\n\n"
                "## Rregulli i dyfishtë\n\n"
                "Kur ndryshon të dhëna financiare, zbatohet rregulli i dyfishtë: verifikimi bëhet me një "
                "kanal të dytë, jo me përgjigje në të njëjtin mesazh. Telefononi furnitorin me numrin nga "
                "kontrata ekzistuese, kërkoni konfirmim me nënshkrimin e menaxherit të financës ose "
                "shkoni te mesazhet e brendshme. Asnjë ndryshim i tillë nuk pranohet vetëm sepse "
                "dokumenti duket i rregullt."
            ),
            "en": (
                "## Why the reporting channel matters\n\n"
                "The organisation measures the time from the click to the report. The shorter that "
                "time, the smaller the affected area and the lower the cost. That is why every employee "
                "has a single reporting channel: a dedicated email address, a 24/7 phone number, or a "
                "report button inside the mail system. The channel does not change from person to "
                "person and does not depend on whether your previous report was welcome.\n\n"
                "The internal deadline is short, usually one working hour from the moment an employee "
                "notices something. You do not need to work out who the deceiver is and you are not "
                "expected to write a full report. A short message with three pieces of information — "
                "what happened, when and what you did — is enough to start the work.\n\n"
                "## When there is no doubt but there is money\n\n"
                "Reporting is not only about phishing. The organisation would also be glad to hear from "
                "an employee who says a caller asked to change the bank account number. These are "
                "security incidents too, not only when data has left the organisation.\n\n"
                "## Phishing in contracts and supplies\n\n"
                "Deception takes the shape of a legitimate request. A procurement manager receives a "
                "message saying a new contract needs approval, and is asked to change the account "
                "number for payments. Often the message comes from the address of a colleague, with "
                "their exact name, but with a link that does not lead to the real server.\n\n"
                "The signs are always the same: a change of bank account, a very short deadline, a "
                "request for “urgent approval”, and an email that does not match the usual tone of the "
                "partner. There is no reason for a supplier to change payment details by email.\n\n"
                "## The double-check rule\n\n"
                "When financial data changes, the double-check rule applies: verification happens "
                "through a second channel, not by replying to the same message. Call the supplier "
                "using the number from the existing contract, request confirmation signed by the "
                "finance manager, or walk over to the internal messenger. No such change is accepted "
                "just because the document looks tidy."
            ),
            "mk": (
                "## Зошто е важен каналот за пријавување\n\n"
                "Организацијата го мери времето од кликот до пријавата. Колку што е пократко тоа "
                "време, толку е помала засегнатата површина и толку е пониска цената. Затоа секој "
                "вработен има еден канал за пријавување: посебна адреса за е-пошта, телефон 24/7 или "
                "копче за пријавување во поштованиот систем. Каналот не се менува од човек во човек и "
                "не зависи од тоа дали претходното пријавување било добро прифатено.\n\n"
                "Внатрешниот рок е краток, обично еден работен час од моментот кога вработениот ја "
                "забележува нешто. Не треба да откривате кој е измамникот и не се очекува да пишувате "
                "целосен извештај. Кратка порака со три информации — што се случи, кога и што направивте "
                "— е доволна за да започне работата.\n\n"
                "## Кога нема сомнеж, но има пари\n\n"
                "Пријавувањето не е само за фишинг. Организацијата би била задоволна и од вработен "
                "кој кажува дека некој се јавил и побарал промена на бројот на банковска сметка. И тоа се "
                "инциденти за безбедноста, а не само кога податоците го напуштиле организацијата.\n\n"
                "## Фишинг во договори и набавки\n\n"
                "Измамството го зема обликот на легитимно барање. Менаџерот за набавки добива порака "
                "дека нов договор бара одобрување и се бара да го смени бројот на сметката за "
                "плаќања. Често пораката доаѓа од адресата на колега, со неговото точно име, но со "
                "врска што не води до вистинскиот сервер.\n\n"
                "Знаците се секогаш исти: промена на банковска сметка, многу краток рок, барање за "
                "„итна согласност“ и порака што не одговара на вообичаениот тон на партнерот. Нема "
                "никаква причина добавувачот да ги менува податоците за плаќање преку порака.\n\n"
                "## Правилото на двојна проверка\n\n"
                "Кога се менуваат финансиски податоци, се применува правилото на двојна проверка: "
                "потврдата се врши преку втор канал, а не со одговор во истата порака. Јавте се на "
                "добавувачот со бројот од постоечкиот договор, побарајте потврда со потписот на "
                "финансискиот менаџер или одејте лично во внатрешниот месингер. Ниту една таква "
                "промена не се прифаќа само затоа што документот изгледа уредно."
            ),
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë do të thotë rregulli i dyfishtë kur ndryshon të dhëna financiare?",
                    "en": "What does the double-check rule mean when financial data changes?",
                    "mk": "Што значи правилото на двојна проверка кога се менуваат финансиски податоци?",
                },
                "scenario_md": {
                    "sq": "Një furnitor dërgon email me numrin e ri të llogarisë dhe kërkon konfirmim brenda një ore.",
                    "en": "A supplier sends an email with a new account number and asks for confirmation within one hour.",
                    "mk": "Добавувачот испраќа мејл со новиот број на сметката и бара потврда во рок од еден час.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Verifikimi bëhet me një kanal të dytë, jo me përgjigje në të njëjtin mesazh",
                            "en": "Verification happens through a second channel, not by replying to the same message",
                            "mk": "Потврдата се врши преку втор канал, а не со одговор во истата порака",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Deri sa të arrijë përgjigja nga furnitori nuk nevojitet asnjë veprim tjetër",
                            "en": "No further action is needed until the supplier replies",
                            "mk": "Не е потребно никакво друго дејствие сè додека добавувачот не одговори",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Mjafton një konfirmim i shkurtër me email nga një koleg",
                            "en": "A short confirmation by email from a colleague is enough",
                            "mk": "Доста е кратка потврда по мејл од колега",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Verifikimi kërkohet vetëm kur shuma kalon një pragë të caktuar",
                            "en": "Verification is only required when the amount passes a certain threshold",
                            "mk": "Потврдата е потребна само кога износот ја надминува одредената граница",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kanali i dytë e prish kontrollin e mashtruesit mbi mesazhin. Ku gjendet: te “Rregulli i dyfishtë”.",
                    "en": "A second channel breaks the deceiver’s control of the message. Find this: in “The double-check rule”.",
                    "mk": "Вториот канал ја руши контролата на измамникот над пораката. Каде се наоѓа: во „Правилото на двојна проверка“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cilat janë shenja tipike të phishing-it në kërkesat për furnizime?",
                    "en": "What are typical signs of phishing in supplier requests?",
                    "mk": "Кои се типични знаци на фишинг во барањата на добавувачите?",
                },
                "scenario_md": {
                    "sq": "Një email i ri erdhi nga një furnitor me kërkesë për ndryshim të të dhënave bankare.",
                    "en": "A new email arrived from a supplier with a request to change bank details.",
                    "mk": "Нов мејл пристигна од добавувач со барање за промена на банковски податоци.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Ndryshim i numrit të llogarisë bankare",
                            "en": "A change of the bank account number",
                            "mk": "Промена на бројот на банковска сметка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Afat shumë i shkurtër për të dhënë miratimin",
                            "en": "A very short deadline to give the approval",
                            "mk": "Многу краток рок за давање согласност",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Email që nuk i ngjan tonit të zakonshëm të paletit",
                            "en": "An email that does not match the usual tone of the partner",
                            "mk": "Порака што не одговара на вообичаениот тон на партнерот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lidhje që dërgon te faqe që nuk është domain-i i zyrtar",
                            "en": "A link that leads to a page outside the official domain",
                            "mk": "Врска што води до страница надвор од официјалниот домен",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Faturë me të njëjtat të dhëna bankare si faktura e mëparshme",
                            "en": "An invoice with the same bank details as the previous invoice",
                            "mk": "Фактура со истите банковски податоци како претходната фактура",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Të katër shenjat janë tipike për kërkesat mashtruese. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.",
                    "en": "All four signs are typical of deceptive requests. Find this: in “Phishing in contracts and supplies”.",
                    "mk": "Сите четири знаци се типични за измамнички барања. Каде се наоѓа: во „Фишинг во договори и набавки“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet të bëjë menaxheri i furnizimeve para se të ndryshojë numrin e llogarisë?",
                    "en": "What should the procurement manager do before changing the account number?",
                    "mk": "Што треба да направи менаџерот за набавки пред да го смени бројот на сметката?",
                },
                "scenario_md": {
                    "sq": "Menaxheri i furnizimeve merr një email nga “furnitori i njohur” me kërkesë për të ndryshuar numrin e llogarisë bankare para nënshkrimit të kontratës. Afati është katër orë.",
                    "en": "The procurement manager receives an email from the “known supplier” asking to change the bank account number before the contract is signed. The deadline is four hours.",
                    "mk": "Менаџерот за набавки добива мејл од „познатиот добавувач“ со барање да се смени бројот на банковска сметка пред потпишувањето на договорот. Рокот е четири часа.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të telefonojë furnitorin me numrin nga kontrata ekzistuese dhe të kërkojë konfirmim të shkruar",
                            "en": "Call the supplier on the number from the existing contract and ask for written confirmation",
                            "mk": "Да се јави на добавувачот со бројот од постоечкиот договор и да побара писмена потврда",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të pranojë ndryshimin sepse dokumenti duket i rregullt dhe afati është i shkurtër",
                            "en": "Accept the change because the document looks tidy and the deadline is short",
                            "mk": "Да ја прифати промената бидејќи документот изгледа уредно и рокот е краток",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkojë nga një koleg që ta verifikojë me mesazh",
                            "en": "Ask a colleague to verify it by message",
                            "mk": "Да побара од колега да ја провери со порака",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshojë vetëm llogarinë bankare dhe të ruajë të vjetrën si rezervë",
                            "en": "Change only the bank account and keep the old one as a backup",
                            "mk": "Да ја смени само банковската сметка и да ја задржи старата како резолва",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Verifikimi duhet të nisë nga marrëdhënia ekzistuese, jo nga emaili. Ku gjendet: te “Rregulli i dyfishtë”.",
                    "en": "Verification must start from the existing relationship, not from the email. Find this: in “The double-check rule”.",
                    "mk": "Потврдата мора да започне од постоечкиот однос, а не од мејлот. Каде се наоѓа: во „Правилото на двојна проверка“.",
                },
            },
            {
                "type": "true_false",
                "points": 5,
                "prompt": {
                    "sq": "Ndryshimi i numrit të llogarisë bankare të një furnitori mund të pranohet me email nëse mesazhi vjen nga adresa e saktë e tij.",
                    "en": "A change of the supplier's bank account number can be accepted by email if the message comes from its correct address.",
                    "mk": "Промената на бројот на банковска сметка на добавувачот може да се прифати по мејл ако пораката доаѓа од неговата точна адреса.",
                },
                "scenario_md": {
                    "sq": "Adresa e shkruar në mesazh përputhet me atë të kontratës, por doma inje për lidhjen.",
                    "en": "The address written in the message matches the one in the contract, but the link points elsewhere.",
                    "mk": "Адресата напишана во пораката се совпаѓа со оваа во договорот, но врската води на друго место.",
                },
                "options": [
                    {
                        "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                        "correct": False,
                    },
                    {
                        "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Adresa e saktë nuk e justifikon ndryshimin e llogarisë. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.",
                    "en": "A correct address does not justify a change of account. Find this: in “Phishing in contracts and supplies”.",
                    "mk": "Точната адреса не го оправдува менувањето на сметката. Каде се наоѓа: во „Фишинг во договори и набавки“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Çfarë duhet të përmbajë një raport i shkurtër i incidentit?",
                    "en": "What should a short incident report contain?",
                    "mk": "Што треба да содржи краток извештај за инцидентот?",
                },
                "scenario_md": {
                    "sq": "Punonjësi sapo ka zbuluar një mesazh mashtrues dhe ka vetëm pak kohë para se të shkruajë.",
                    "en": "An employee has just discovered a deceptive message and has only a short time to write.",
                    "mk": "Вработенот штотуку открил измамничка порака и има само кратко време да напише.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Çfarë ndodhi",
                            "en": "What happened",
                            "mk": "Што се случи",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kur ndodhi",
                            "en": "When it happened",
                            "mk": "Кога се случи",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Çfarë vepruat",
                            "en": "What you did",
                            "mk": "Што сте направиле",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një vlerësim i plotë i fajtorit",
                            "en": "A full assessment of the culprit",
                            "mk": "Целосна проценка на виновникот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Një propozim mëseje ndëshkimi për kolegët",
                            "en": "A proposed punishment for the colleagues",
                            "mk": "Предлог за казнување на колегите",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Tre fakte të shkurtra mjafton për të nisur ndërhyrjen. Ku gjendet: te “Pse kanali i raportimit ka rëndësi”.",
                    "en": "Three short facts are enough to start the intervention. Find this: in “Why the reporting channel matters”.",
                    "mk": "Три кратки факти се доволни за да започне интервенцијата. Каде се наоѓа: во „Зошто е важен каналот за пријавување“.",
                },
            },
        ],
    },
    {
        "slug": "stafi-politikat-kostoja",
        "index": 3,
        "duration_min": 7,
        "title": {
            "sq": "Stafi, politikat e sigurisë dhe kostoja e një incidenti",
            "en": "Staff, security policies and the cost of an incident",
            "mk": "Персоналот, политиките за безбедност и трошоците на инцидентот",
        },
        "objectives": {
            "sq": [
                "Të kuptoni rolin e trajnimit të stafit si shtresa e parë e mbrojtjes.",
                "Të shpjegoni çfarë duhet të përmbajë një politikë e sigurisë e qartë dhe e përdorshme.",
                "Të kuptoni si llogaritet kostoja e një incidenti dhe si përdoret për vendime.",
            ],
            "en": [
                "Understand the role of staff training as the first layer of protection.",
                "Explain what a clear and usable security policy must contain.",
                "Understand how the cost of an incident is calculated and used for decisions.",
            ],
            "mk": [
                "Да го разберете улогата на обуката на персоналот како прв слој на заштита.",
                "Да го објасните што мора да содржи јасна и употреблива политика за безбедност.",
                "Да го разберете како се пресметува трошотот на инцидентот и како се користи за одлуки.",
            ],
        },
        "body_md": {
            "sq": (
                "## Trajnimi si mbrojtje, jo si detyrë\n\n"
                "Trajnimi i sigurisë kibernetike është e vetmja mbrojtje që punon njëzet e katër orë në "
                "ditë. Filtrimi i postës ndalon shumicën e mesazheve, por nuk e ndalon mesazhin që vjen "
                "nga drejtori i përdorëshmi, i dërguar nga një koleg që nderohet. Njeriu në vijën e parë "
                "është pika ku shumica e sulmeve thahen.\n\n"
                "Trajnimi efektiv nuk është një prezantim i gjatë. Është stërvitje e shkurtër dhe e "
                "përsëritur: një mesazh i rremë praktik për një punonjës çdo tremujor, një simulim "
                "phishing-i me reagim nga ekipi, dhe një sesion ku secili punonjës ngre rastin e tij.\n\n"
                "## Politika e sigurisë si mjet i thjeshtë\n\n"
                "Njerëzit nuk i ndjekin politika që nuk kuptojnë. Një politikë e mirë është një faqe e "
                "printueshme: kush raporton phishing, në çfarë kanali, brenda çfarë afati, çfarë bëhet "
                "me fjalëkalimin që ka dhënë dhe kush merr vendime për ndërrimin e tij. Gjithçka që nuk "
                "është e shkruar në politikë ose zbuloheet nga një incident, ose nuk ekziston fare.\n\n"
                "Politika mbulon edhe furnizuesit dhe kontratat: kush mund të ndryshojë të dhënat e "
                "pagesës, çfarë aprovimi kërkohet dhe çfarë kontrolli aplikohet ndaj një furnitori që nuk "
                "kalon në kontroll.\n\n"
                "## Si matet kostoja e një incidenti\n\n"
                "Organizata nuk e shikon incidentin vetëm si humbje të parave. Matet kohën gjatë së "
                "cilës një punonjës nuk mund të punojë, orët e specialistit të jashtëm, zëvendësimin e "
                "pajisjeve të prekura, humbjen e besimit të klientëve dhe, në fund, kohën e stafit për "
                "të rigjeneruar raportet dhe të verifikuar çdo pagesë pas ndërhyrjes. Ky shuma e "
                "llogaritur i jep menaxhmentit një numër të thjeshtë: sa kushtoi dhe sa mund të "
                "kushtojë nëse nuk ndërpritet.\n\n"
                "## Vendimi që merr menaxhmenti\n\n"
                "Numri nuk përdoret për të ndëshkuar askënd. Përdoret për të vendosur ku të "
                "investohet: trajnim shtesë për një ekip, filtrim më i mirë i postës ose ndryshim i "
                "një procedure. Kur kostoja e një phishing-i të suksesshëm është e njohur, investimi "
                "në mbrojtje bëhet vendim ekonomik, jo moral."
            ),
            "en": (
                "## Training as protection, not as paperwork\n\n"
                "Cyber security training is the only control that works twenty-four hours a day. Mail "
                "filtering stops most messages, but it does not stop the one that comes from your own "
                "manager, sent by a respected colleague. The person on the first line is where most "
                "attacks end.\n\n"
                "Effective training is not a long presentation. It is short, repeated practice: one "
                "realistic deceptive message for an employee each quarter, a phishing simulation with "
                "feedback from the team, and a short session where each employee raises their own "
                "case.\n\n"
                "## The security policy as a simple tool\n\n"
                "People do not follow policies they do not understand. A good policy fits on one "
                "printed page: who reports phishing, through which channel, within what deadline, "
                "what happens to a password that was entered, and who decides to reset it. Anything "
                "not written in the policy is either discovered through an incident or does not exist "
                "at all.\n\n"
                "The policy also covers suppliers and contracts: who may change payment data, what "
                "approval is required, and what control applies to a supplier that does not pass the "
                "check.\n\n"
                "## How the cost of an incident is measured\n\n"
                "The organisation does not look at an incident only as lost money. It measures the "
                "time during which an employee cannot work, the hours of the external specialist, the "
                "replacement of affected devices, the loss of customer trust and, at the end, the "
                "staff time spent regenerating reports and verifying every payment after the "
                "intervention. This measured total gives management one simple number: what it cost "
                "and what it could still cost if it is not stopped.\n\n"
                "## The decision management takes\n\n"
                "The number is not used to punish anyone. It is used to decide where to invest: "
                "extra training for a team, better mail filtering, or a change in a procedure. When "
                "the cost of a successful phishing is known, investing in protection becomes an "
                "economic decision, not a moral one."
            ),
            "mk": (
                "## Обучувањето како заштита, а не како документација\n\n"
                "Обуката за кибербезбедност е единствената контрола што работи дваесет и четири часа "
                "во деноноќе. Филтрирањето на пошта ги задржува повеќето пораки, но не ја задржува "
                "пораката што доаѓа од вашиот сопствен менаџер, испратена од почитуван колега. "
                "Човекот на првата линија е местото каде што завршуваат повеќето напади.\n\n"
                "Ефективната обука не е долга презентација. Таа е кратка, повторена вежба: еден реален "
                "измамнички мејлу на вработен секој квартал, една фишинг симулација со повратна "
                "информација од тимот и кратка сесија во која секој вработен го подигнува својот случај.\n\n"
                "## Политиката за безбедност како едноставна алатка\n\n"
                "Луѓето не ги почитуваат политиките што не ги разбираат. Добрата политика сместува во "
                "една отпечатана страница: кој го пријавува фишингот, преку кој канал, во кој рок, "
                "што се случува со лозинката што била внесена и кој одлучува за нејзина промена. Сè што "
                "не е запишано во политиката или се открива преку инцидент, или воопшто не постои.\n\n"
                "Политиката ги опфаќа и добавувачите и договорите: кој смее да ги менува податоците за "
                "плаќање, какво одобрување е потребно и каква контрола се применува врз добавувач што не "
                "ја исполнува проверката.\n\n"
                "## Како се мери трошотот на еден инцидент\n\n"
                "Организацијата не го гледа инцидентот само како изгубени пари. Таа го мери времето "
                "кога вработениот не може да работи, часовите на надворешниот специалист, замената на "
                "оштетените уреди, загубата на довербата на клиентите и, на крај, времето на персоналот за "
                "регенерирање на извештаите и проверка на секое плаќање по интервенцијата. Овој измерен "
                "вкуп дава на менаџментот еден едноставен број: колку чинело и колку сè уште може да "
                "чини ако не се запре.\n\n"
                "## Одлуката што го донесува менаџментот\n\n"
                "Бројот не се користи за казнување на никого. Тој се користи за одлучување каде да се "
                "инвестира: дополнителна обука за тимот, подобро филтрирање на поштата или промена во "
                "процедурата. Кога трошотот на успешен фишинг е познат, инвестирањето во заштита станува "
                "економска, а не морална одлука."
            ),
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse trajnimi i sigurisë konsiderohet mbrojtje kryesore në organizatë?",
                    "en": "Why is security training considered a primary protection in an organisation?",
                    "mk": "Зошто обучувањето за безбедност се смета за главна заштита во организацијата?",
                },
                "scenario_md": {
                    "sq": "Filtrimi i postës bllokon mesazhet mashtruese të njohura, por një mesazh i ri kalon çdo javë.",
                    "en": "Mail filtering blocks known deceptive messages, but a new one gets through every week.",
                    "mk": "Филтрирањето на пошта ги блокира познатите измамнички пораки, но нова се пробива секоја недела.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse mbulon çdo orë të ditës, ndërsa filtrimi nuk e ndalon mesazhin nga kolegu i besuar",
                            "en": "Because it works every hour of the day, while filtering does not stop the message from a trusted colleague",
                            "mk": "Бидејќи работи секој час од деноноќе, а филтрирањето не ја забарува пораката од доверлив колега",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse zëvendëson plotësisht filtrimin e postës dhe antivirusin",
                            "en": "Because it fully replaces mail filtering and antivirus software",
                            "mk": "Бидејќи целосно го заменува филтрирањето на пошта и антивирусната програма",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse kërkon vetëm një orë në vit për çdo punonjës",
                            "en": "Because it requires only one hour per year for each employee",
                            "mk": "Бидејќи бара само еден час годишно за секој вработен",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse është kusht i licencës së softverit të organizatës",
                            "en": "Because it is a condition of the organisation's software licence",
                            "mk": "Бидејќи е услов на лиценцата на софтверот во организацијата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Rruga e parë nuk mund të zbulohet nga asnjë filtr. Ku gjendet: te “Trajnimi si mbrojtje, jo si detyrë”.",
                    "en": "The first line cannot be uncovered by any filter. Find this: in “Training as protection, not as paperwork”.",
                    "mk": "Првата линија не може да ја открие ниту еден филтер. Каде се наоѓа: во „Обучувањето како заштита, а не како документација“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Çfarë duhet të përmbajë një politikë e mirë e sigurisë?",
                    "en": "What should a good security policy contain?",
                    "mk": "Што треба да содржи добра политика за безбедност?",
                },
                "scenario_md": {
                    "sq": "Stafi nuk e ka parë politikën që prezantohet në një faqe të gjatë me ligjërime.",
                    "en": "Staff have never seen the policy, presented as a long page of legal wording.",
                    "mk": "Персоналот никогаш не ја видел политиката, претставена како долга страница со правни формули.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kush raporton dhe në çfarë kanali",
                            "en": "Who reports and through which channel",
                            "mk": "Кој пријавува и преку кој канал",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Brenda çfarë afati duhet bërë raporti",
                            "en": "Within what deadline the report must be made",
                            "mk": "Во кој рок мора да се направи пријавата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Çfarë ndodh me fjalëkalimin që është dhënë",
                            "en": "What happens to the password that was entered",
                            "mk": "Што се случува со лозинката што била внесена",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lista e plotë e punonjësve që kanë bërë gabime më parë",
                            "en": "The full list of employees who made mistakes in the past",
                            "mk": "Целосната листа на вработени што направиле грешки во минатото",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Modeli i fjalëkalimeve të përdorura nga stafi",
                            "en": "The pattern of passwords used by the staff",
                            "mk": "Шаблонот на лозинките што ги користат вработените",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Politika e qartë u përgjigjet pyetjesve që i ka çdo punonjës. Ku gjendet: te “Politika e sigurisë si mjet i thjeshtë”.",
                    "en": "A clear policy answers the questions every employee has. Find this: in “The security policy as a simple tool”.",
                    "mk": "Јасната политика им одговара на прашањата на секој вработен. Каде се наоѓа: во „Политиката за безбедност како едноставна алатка“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë vendimi është i përshtatshëm për menaxhmentin?",
                    "en": "Which decision is appropriate for management?",
                    "mk": "Која одлука е соодветна за менаџментот?",
                },
                "scenario_md": {
                    "sq": "Menaxheri merr një raport me shumën e llogaritur të një phishing-i të suksesshëm: tetë orë pune të bllokuara, dhjetë orë të specialistit të jashtëm dhe verifikim i dyzet pagesave. Pyet veten ku duhet investuar.",
                    "en": "A manager receives a report with the calculated cost of a successful phishing: eight blocked working hours, ten hours of the external specialist and the verification of forty payments. They ask where to invest.",
                    "mk": "Менаџерот добива извештај со пресметаниот трошок на успешен фишинг: осум блокирани работни часа, десет часа на надворешниот специалист и проверка на четириесет плаќања. Го прашува прашањето каде да инвестира.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të investohet në filtrim më të mirë të postës ose trajnim shtesë për ekipin, bazuar në shumën e llogaritur",
                            "en": "To invest in better mail filtering or extra training for the team, based on the calculated amount",
                            "mk": "Да се инвестира во подобро филтрирање на поштата или во дополнителна обука за тимот, врз основа на пресметаниот износ",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndërpriten menjëherë të gjithë punonjësit që kanë qenë pjesë e zinxhirit",
                            "en": "To immediately suspend all employees who were part of the chain",
                            "mk": "Веднаш да се суспендираат сите вработени што биле дел од ланецот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos ndërpritet asgjë, sepse incidenti u mbyll vetë",
                            "en": "Not to interrupt anything, because the incident closed itself",
                            "mk": "Да не се прекине ништо, бидејќи инцидентот сам се затвори",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndahen shpenzimet te njësia që ka pësuar dëmin",
                            "en": "To split the costs onto the unit that suffered the damage",
                            "mk": "Да се поделат трошоците на единицата што го претрпела штетата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Numri i matur orienton investimin te pika më e ndjeshme. Ku gjendet: te “Vendimi që merr menaxhmenti”.",
                    "en": "The measured number points the investment at the weakest spot. Find this: in “The decision management takes”.",
                    "mk": "Измерениот број ја насочува инвестицијата кон најслабото место. Каде се наоѓа: во „Одлуката што го донесува менаџментот“.",
                },
            },
            {
                "type": "true_false",
                "points": 5,
                "prompt": {
                    "sq": "Matja e kostos së një incidenti shërben për të vendosur ku të investohet mbrojtja, jo për të ndëshkuar stafin.",
                    "en": "Measuring the cost of an incident serves to decide where to invest in protection, not to punish the staff.",
                    "mk": "Мерењето на трошотот на инцидентот служи за одлучување каде да се инвестира во заштита, а не за казнување на персоналот.",
                },
                "scenario_md": {
                    "sq": "Menaxhmenti diskuton buxhetin vjetor të sigurisë pas një incidenti.",
                    "en": "Management discusses the annual security budget after an incident.",
                    "mk": "Менаџментот го разговара годишниот буџет за безбедност по инцидентот.",
                },
                "options": [
                    {
                        "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                        "correct": True,
                    },
                    {
                        "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Shuma e matur shërben për investime, jo për ndëshkime. Ku gjendet: te “Vendimi që merr menaxhmenti”.",
                    "en": "The measured amount is used for investments, not for blame. Find this: in “The decision management takes”.",
                    "mk": "Измерениот износ се користи за инвестиции, не за вина. Каде се наоѓа: во „Одлуката што го донесува менаџментот“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cilët janë elementet e një trajnimi efektiv të sigurisë?",
                    "en": "What are the elements of effective security training?",
                    "mk": "Кои се елементите на ефективното обучување за безбедност?",
                },
                "scenario_md": {
                    "sq": "Menaxheri planifikon ciklin e radhës të trajnimit të sigurisë për ekipin.",
                    "en": "A manager is planning the next round of security training for the team.",
                    "mk": "Менаџерот го планира следниот круг обучување за безбедност за тимот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Një mesazh i rremë praktik për punonjësit çdo tremujor",
                            "en": "A realistic deceptive message for employees every quarter",
                            "mk": "Една реална измамничка порака за вработените секој квартал",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Simulim phishing-i me reagim nga ekipi",
                            "en": "A phishing simulation with feedback from the team",
                            "mk": "Фишинг симулација со повратна информација од тимот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sesion ku punonjësit nisin rastet e tyre",
                            "en": "A session where employees raise their own cases",
                            "mk": "Сесија на која вработените ги подигнуваат своите случаеви",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një prezantim i gjatë një herë në vit para pranimit të sistemit",
                            "en": "One long presentation per year before the system rollout",
                            "mk": "Една долга презентација годишно пред вклучувањето на системот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Test me shkrim të fjalëkalimeve të përdorura nga stafi",
                            "en": "A written test of the passwords used by the staff",
                            "mk": "Тест со пишување на лозинките што ги користат вработените",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Trajnimi efektiv është praktikë e shkurtër dhe e përsëritur. Ku gjendet: te “Trajnimi si mbrojtje, jo si detyrë”.",
                    "en": "Effective training is short, repeated practice. Find this: in “Training as protection, not as paperwork”.",
                    "mk": "Ефективното обучување е кратка, повторена вежба. Каде се наоѓа: во „Обучувањето како заштита, а не како документација“.",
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
            "sq": "Cila nga këto është shenja më e fortë se një email i punës është mashtrim?",
            "en": "Which of these is the strongest sign that a work email is deceptive?",
            "mk": "Кој од ова е најсилниот знак дека една работна порака е измамничка?",
        },
        "scenario_md": {
            "sq": "Një email i ri erdhi nga një furnitor me kërkesë për ndryshim të të dhënave bankare.",
            "en": "A new email arrived from a supplier with a request to change bank details.",
            "mk": "Нов мејл пристигна од добавувач со барање за промена на банковски податоци.",
        },
        "options": [
            {
                "label": {
                    "sq": "Ndryshimi i numrit të llogarisë bankare për pagesat",
                    "en": "A change of the bank account number for payments",
                    "mk": "Промена на бројот на банковска сметка за плаќања",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Logot e organizatës në fund të mesazhit",
                    "en": "The organisation's logo at the end of the message",
                    "mk": "Логото на организацијата на крајот на пораката",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Përgjigja brenda një ore pune",
                    "en": "A reply within one working hour",
                    "mk": "Одговор во рок од еден работен час",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Faleminderit për bashkëpunimin e vazhdueshëm",
                    "en": "A thank-you for the continued cooperation",
                    "mk": "Благодариност за понатамушната соработка",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Ndryshimi i të dhënave bankare kërkon verifikim të dyfishtë. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.",
            "en": "A change of bank details requires double verification. Find this: in “Phishing in contracts and supplies”.",
            "mk": "Промената на банковски податоци бара двојна проверка. Каде се наоѓа: во „Фишинг во договори и набавки“.",
        },
    },
    {
        "type": "multi",
        "points": 15,
        "prompt": {
            "sq": "Cilat janë shenja që një mesazh mund të jetë mashtrim në ambientin e punës?",
            "en": "Which signs suggest that a message may be deception in the workplace?",
            "mk": "Кои знаци укажуваат дека една порака може да биде измамство во работната средина?",
        },
        "scenario_md": {
            "sq": "Një mesazh i ri i panjohur që përmban një lidhje dhe një kërkesë për veprim urgjent.",
            "en": "A new unknown message containing a link and a request for urgent action.",
            "mk": "Нова непозната порака што содржи врска и барање за итна акција.",
        },
        "options": [
            {
                "label": {
                    "sq": "Domain që nuk i ngjan domain-it të partnerit",
                    "en": "A domain that does not resemble the partner's domain",
                    "mk": "Домен што не личи на доменот на партнерот",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Urgjencë artificiale dhe kërkesë për të shmangur kontrollet",
                    "en": "Artificial urgency and a request to skip the controls",
                    "mk": "Вешта итност и барање да се избегнат контролите",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Instalim i softverit nga një lidhje e panjohur",
                    "en": "Installation of software from an unknown link",
                    "mk": "Инсталирање софтвер од непозната врска",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Mungesa e një arsyeje të qartë për kërkesën",
                    "en": "The absence of a clear reason for the request",
                    "mk": "Отсуството на јасен повод за барањето",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Numri i fjalëve të gjata në mesazh",
                    "en": "The number of long words in the message",
                    "mk": "Бројот на долги зборови во пораката",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Të katër shenjat janë të zakonshme në mesazhet mashtruese. Ku gjendet: te “Phishing-i në kontrata dhe furnizime”.",
            "en": "All four signs are common in deceptive messages. Find this: in “Phishing in contracts and supplies”.",
            "mk": "Сите четири знаци се вообичаени во измамничките пораки. Каде се наоѓа: во „Фишинг во договори и набавки“.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Çfarë duhet të bëjë punonjësi në këtë situatë?",
            "en": "What should the employee do in this situation?",
            "mk": "Што треба да направи вработениот во оваа ситуација?",
        },
        "scenario_md": {
            "sq": "Një kontrollues i llogarisë te furnitori thërret punonjësin gjatë pushimit dhe kërkon konfirmim të ndryshimit të numrit të llogarisë, duke thënë se menaxheri e ka miratuar tashmë.",
            "en": "An accountant at the supplier calls the employee during leave and asks for confirmation of the account change, saying the manager has already approved it.",
            "mk": "Счетоводителот кај добавувачот го телефонира вработениот за време на одмор и бара потврда за промената на бројот на сметката, велејќи дека менаџерот веќе ја одобрил.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të mos ndryshojë asgjë dhe të verifikojë kërkesën me kanal të dytë pas kthimit në punë",
                    "en": "To change nothing and verify the request through a second channel after returning to work",
                    "mk": "Да не менува ништо и да ја провери барањето преку втор канал по враќањето на работа",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të ndryshojë numrin meqë menaxheri e ka miratuar sipas kontrolluesit",
                    "en": "To change the number since the manager approved it according to the accountant",
                    "mk": "Да го смени бројот бидејќи менаџерот го одобрил според счетоводителот",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "T'i japë numrin e ri menjëherë që furnizimi të mos vonohet",
                    "en": "To give the new number immediately so the supply is not delayed",
                    "mk": "Веднаш да го даде новиот број за набавката да не се одложи",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kërkojë që kontrolluesi të dërgojë email me nënshkrimin e menaxherit",
                    "en": "To ask the accountant to send an email with the manager's signature",
                    "mk": "Да побара од счетоводителот да испрати мејл со потписот на менаџерот",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Verifikimi nuk pritet nga emaili që e kërkon ndryshimin. Ku gjendet: te “Rregulli i dyfishtë”.",
            "en": "Verification must not come from the email that requests the change. Find this: in “The double-check rule”.",
            "mk": "Потврдата не смее да доаѓа од мејлот што го бара промената. Каде се наоѓа: во „Правилото на двојна проверка“.",
        },
    },
    {
        "type": "true_false",
        "points": 5,
        "prompt": {
            "sq": "Nëse një email phishing-i nuk ka lidhje të klikueshme, ai nuk mund të shkaktojë dëm.",
            "en": "If a phishing email has no clickable link, it cannot cause harm.",
            "mk": "Ако фишинг мејлутот нема кликабилна врска, тој не може да наштети.",
        },
        "scenario_md": {
            "sq": "Mesazhi përmban vetëm një shtojcë me emër fajlie dhe një buton që imitojnë rinovimin e dokumenteve.",
            "en": "The message contains only an attachment with a suggestive file name and buttons imitating a document renewal.",
            "mk": "Пораката содржи само прилог со suggestive име на фајл и копчиња кои имитираат продолжување на документ.",
        },
        "options": [
            {
                "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                "correct": False,
            },
            {
                "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                "correct": True,
            },
        ],
        "explanation": {
            "sq": "Shtojcat dhe butonat janë njësoj të rrezikshëm sa lidhjet. Ku gjendet: te “Rruga e parë veprimesh”.",
            "en": "Attachments and buttons are just as risky as links. Find this: in “The first sequence of steps”.",
            "mk": "Прилозите и копчињата се подеднакво опасни како врските. Каде се наоѓа: во „Првата низа постапки“.",
        },
    },
    {
        "type": "multi",
        "points": 15,
        "prompt": {
            "sq": "Cilët shpenzime hyjnë në koston e një incidenti të sigurisë?",
            "en": "Which costs are included in the cost of a security incident?",
            "mk": "Кои трошоци влегуваат во цената на еден инцидент за безбедност?",
        },
        "scenario_md": {
            "sq": "Menaxhmenti po përgatit një raport vjetor me shpenzimet që shkaktuan incidentet e sigurisë.",
            "en": "Management is preparing an annual report with the expenses caused by security incidents.",
            "mk": "Менаџментот подготвува годишен извештај со трошоците предизвикани од инцидентите за безбедност.",
        },
        "options": [
            {
                "label": {
                    "sq": "Orët e punonjësit që nuk mund të punojë",
                    "en": "The hours of the employee who cannot work",
                    "mk": "Часовите на вработениот што не може да работи",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Kostoja e specialistit të jashtëm",
                    "en": "The cost of the external specialist",
                    "mk": "Трошокот на надворешниот специалист",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Kostoja e zëvendësimit të pajisjeve të prekura",
                    "en": "The cost of replacing the affected devices",
                    "mk": "Трошокот за замена на оштетените уреди",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Kostoja e trajnimit vjetor të gjithë stafit",
                    "en": "The cost of the annual training for the whole staff",
                    "mk": "Трошокот за годишното обучување на целиот персонал",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Kostoja e licencës vjetore të antivirusit",
                    "en": "The cost of the annual antivirus licence",
                    "mk": "Трошокот за годишната лиценца на антивирусот",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Kostoja matet nga pasojat e incidentit, jo nga shpenzimet e zakonshme. Ku gjendet: te “Si matet kostoja e një incidenti”.",
            "en": "The cost is measured by the consequences of the incident, not by routine expenses. Find this: in “How the cost of an incident is measured”.",
            "mk": "Трошотот се мери по последиците од инцидентот, а не по редовните трошоци. Каде се наоѓа: во „Како се мери трошотот на еден инцидент“.",
        },
    },
]
