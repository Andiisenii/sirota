"""Moduli m4-hyrja — Hyrja fizike dhe kërcënimet."""

LESSONS = [
    {
        "slug": "hyrja-fizike-pajisjet",
        "index": 1,
        "duration_min": 6,
        "title": {
            "sq": "Hyrja fizike në pajisje dhe pajisjet e humbura",
            "en": "Physical access to devices and lost devices",
            "mk": "Физички пристап до уреди и изгубени уреди",
        },
        "objectives": {
            "sq": [
                "Të shpjegojë pse një pajisje e humbur është një rrezik i tillë pavetëm i të dhënave.",
                "Të identifikojë hapat e menjëhershëm pas humbjes së laptop-it ose telefonit.",
                "Të dallojë phishing-in që imitoon mesazhin “e gjetëm pajisjen tënde”.",
            ],
            "en": [
                "Explain why a lost device is a severe data security risk.",
                "Identify the immediate steps after a laptop or phone is lost.",
                "Recognize phishing messages that imitate an “I found your device” notice.",
            ],
            "mk": [
                "Да објасни зошто изгубениот уред е сериозна безбедносна закана за податоците.",
                "Да ги идентификува непосредните чекори по изгубено лаптоп или телефон.",
                "Да го препознае phishing пораката што го имитира пораката „Пронајдов вашиот уред“.",
            ],
        },
        "body_md": {
            "sq": "## Pse hyrja fizike ka rëndësi\n\nSiguria e rrjetit nuk e ndërton punë pa kontrollin e pajisjeve që ruajnë të dhënat. Nëse dikush merr fizikisht një laptop, mund ta ndërrojë diskun, të kopjojë të dhënat dhe të fshikë heshtjen me një phishing të rremë që i ngjan mesazhit “e gjetëm pajisjen tënde”. Mesazhi kërkon të logohesh në një faqe që ndodhet realisht, ndërsa formulari i fjalëkalimit dhe sesioni i tyre vijnë te sulmuesi. Kjo quhet phishing i akreditimit dhe është shumë më i rrezikshëm se sa duket.\n\n## Shembull praktik\n\nNjë punonjës la qon laptop-in në autobus. Dyshe menjëherë në rrjetin e ndërmarrjes, por nuk e nderron se si një incident kritik. Në vend të kërkimit të laptop-it, bëjnë tri gjëra të menjëhershme: një mesazh te ekipi IT ku thonë se pajisja u zhduke; ndërprerje e sesionit të autentikimit nga telefoni që ishte i lidhur; dhe revizion i log-ve për të parë cilët akte u hapën pas orarit. Vetëm pas kësaj hapet një sesion të ri nga telefoni për të ndërprerë sesionet aktive.\n\n## Çfarë bëhet menjëherë\n\nHapi i parë është identifikimi i pajisjes dhe çaktivizimi i saj nga distanca, jo kërkimi fizik i saj. Pastaj ndërpriten sesionet, ndërrohet fjalëkalimi, dhe bëhet një kontroll i hollë për të parë nëse u morën të dhëna. Nëse pajisja ishte e enkriptuar me disk të plotë, ndërprerja e sesioneve mbetet masa më e rëndësishme, sepse fjalëkalimi i ri i pamundëson hapjen e sesioneve të vjetra.\n\n## Mesazhi mashtrues\n\nÇdo mesazh që kërkon të identifikohesh për të “gjetur” një pajisje duhet trajtuar si phishing. Kërko hapjen manuale e faqes nga faqja kryesore e organizatës, verifiko domain-in, dhe mos përdor asnjë lidhje që vjen në mesazh.",
            "en": "## Why physical access matters\n\nNetwork security is worthless without control over the devices that store the data. If someone physically takes a laptop, they can swap the disk, copy the data, and cover their tracks with a fake phishing message that looks like “I found your device”. The message asks you to sign in to a page that really exists, while the password form and your session go to the attacker. This is credential phishing, and it is far more dangerous than it looks.\n\n## Practical example\n\nAn employee leaves the laptop on a bus. It is reported on the corporate network the next day, but not treated as a critical incident. Instead of hunting for the laptop, three things are done immediately: a message to the IT team stating that the device is missing; the sign-in session is terminated from the phone that was linked; and a brief log review to see which assets were opened after working hours. Only after that a new session is opened from the phone to cut off active sessions.\n\n## What to do immediately\n\nThe first step is identifying the device and disabling it remotely, not physically searching for it. Then sessions are terminated, the password is changed, and a short check is done to see whether data was taken. If the device was encrypted with full-disk encryption, terminating sessions remains the most important measure, because the new password makes the old sessions impossible to open.\n\n## The fake message\n\nAny message asking you to sign in to “recover” a device must be treated as phishing. Open the site manually from the organisation homepage, verify the domain, and never use a link that arrived in a message.",
            "mk": "## Зошто е важен физичкиот пристап\n\nБезбедноста на мрежата е безвредна без контрола над уредите што ги чуваат податоците. Ако некој физички го зема лаптопот, може да ја замени дискот, да ги копира податоците и да ги прикрие со фалшива phishing порака која изгледа како „Пронајдов вашиот уред“. Пораката бара да се најавите на страница што навистина постои, додека формуларот за лозинка и вашата сесија одат кај нападувачот. Ова се вика credential phishing и е далеку опаснично отколку што изгледа.\n\n## Практичен пример\n\nЕден вработен го остава лаптопот во автобус. Тој следниот ден се пријавува на корпоративната мрежа, но не се третира како критичен инцидент. Наместо барањето на лаптопот, веднаш се прават три работи: порака до ИТ тимот дека уредот исчезнал; сесијата за најава се прекинува од телефонот што бил поврзан; и се прави краток преглед на логовите за да се види кои ресурси се отворени по работното време. Дури потоа се отвора нова сесија од телефонот за да се прекинат активните сесии.\n\n## Што да се прави веднаш\n\nПрвиот чекор е да се идентификува уредот и да се оневозможи distancno, а не физичкото барање на уредот. Потоа се прекинуваат сесиите, се менува лозинката и се прави кратка проверка дали податоците се земени. Ако уредот бил со целосно шифрирање на дискот, прекинувањето на сесиите останува најважната мерка, бидејќи новата лозинка ја прави невозможна отворањето на старите сесии.\n\n## Лажната порака\n\nСекоја порака што бара да се најавите за да „ја најдете“ уредот треба да се третира како phishing. Отворете ја страницата рачно од почетната страница на организацијата, проверете го доменот и никогаш не користите линк кој дошол во пораката.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është hapi i parë i saktë kur një laptop personal i punës është raportuar i humbur?",
                    "en": "What is the correct first step when an employee laptop is reported lost?",
                    "mk": "Кој е првиот точен чекор кога лаптоп на вработен е пријавен како изгубен?",
                },
                "scenario_md": {
                    "sq": "Një punonjës vëren se nuk e gjen laptop-in që e kishte lënë në zyrë. E sheh mesazhin “Ne e gjetëm pajisjen tuaj, identifikohuni për ta rimarrur”.",
                    "en": "An employee realises the laptop left at the office is missing. They also see a message: “We found your device, sign in to retrieve it”.",
                    "mk": "Еден вработен забележува дека го нема лаптопот оставен во канцеларијата. Го гледа и пораката „Го најдовме вашиот уред, најавете се за да го преземете“.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Identifiko pajisjen dhe çaktivizoje nga distanca, pastaj ndërprit sesionet",
                            "en": "Identify the device and disable it remotely, then terminate sessions",
                            "mk": "Идентификувај го уредот и оневозможи го оддалечено, потоа прекини ги сесиите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kliko lidhjen e mesazhit dhe identifikohu për të kontrolluar nëse është e vërtetë",
                            "en": "Click the link in the message and sign in to check if it is real",
                            "mk": "Кликни го линкот од пораката и најави се за да провериш дали е вистински",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Prite deri në fund të ditës nëse dikush e kthen laptop-in",
                            "en": "Wait until the end of the day in case someone returns the laptop",
                            "mk": "Почекај до крајот на денот во случај некој да го врати лаптопот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndërro vetëm fjalëkalimin dhe vazhdo punën normalisht",
                            "en": "Only change the password and continue working normally",
                            "mk": "Смени ја само лозинката и продолжи нормално со работа",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Çaktivizimi nga distanca vjen i pari. Ku gjendet: te 'Çfarë bëhet menjëherë'.",
                    "en": "Remote disabling comes first. Find this: in 'What to do immediately'.",
                    "mk": "Оневозможувањето оддалечено доаѓа прво. Каде се наоѓа: во „Што да се прави веднаш“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cilit informacione mund t'i përdorë sulmuesi nga një mesazh phishing që imitoon gjetjen e pajisjes?",
                    "en": "Which information can an attacker use from a phishing message imitating a found device?",
                    "mk": "Кој информации може да ги користи нападувачот од phishing порака што го имитира пронајдувањето уред?",
                },
                "scenario_md": {
                    "sq": "Mesazhi kërkon emrin e punonjësit, ID-në e punës dhe të dhëna kartele; faqja që hapet ngjan krejt e vërtetë.",
                    "en": "The message asks for the employee name, work ID and card details; the opened page looks completely genuine.",
                    "mk": "Пораката бара име на вработениот, работна бројка и податоци од картичката; отворената страница изгледа целосно автентична.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Emrin dhe adresën e postës, që mund të përdoren për mesazhe të personalizuara",
                            "en": "The name and email address, which can be used for personalised messages",
                            "mk": "Името и е-поштата, кои можат да се користат за персонализирани пораки",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të dhënat e kartelës bankare të hyrjes në rrjetin e brendshëm",
                            "en": "The bank card details for the corporate network login",
                            "mk": "Податоците од банковската картичка за најава во внатрешната мрежа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Emrin e punonjësit dhe ID-në e punës për të maskuar identitetin e vërtetë",
                            "en": "The employee name and work ID to disguise the real identity",
                            "mk": "Името на вработениот и работната бројка за да се прикрие вистинскиот идентитет",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Asnjë informacion të dobishëm për sulmuesin",
                            "en": "No useful information for the attacker",
                            "mk": "Никаква корисна информација за нападувачот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Të dhënat mbledhura shërbejnë për maskim. Ku gjendet: te 'Mesazhi mashtrues'.",
                    "en": "The collected details support impersonation. Find this: in 'The fake message'.",
                    "mk": "Собраните податоци служат за прикривање. Каде се наоѓа: во „Лажната порака“.",
                },
            },
            {
                "type": "scenario",
                "points": 15,
                "prompt": {
                    "sq": "Nëse laptop-i nuk është i enkriptuar dhe mund të hyjë dikush në të, cili është rreziku më i madh?",
                    "en": "If the laptop is not encrypted and someone can log in, what is the biggest risk?",
                    "mk": "Ако лаптопот не е шифриран и некој може да се најави, кој е најголемиот ризик?",
                },
                "scenario_md": {
                    "sq": "Laptop-i ka një disk pa kriptografim të plotë. Është i lidhur me rrjetin e ndërmarrjes dhe punonjësi ka sesione të hapura për sistemin e kontabilitetit dhe postën elektronike.",
                    "en": "The laptop has a disk without full encryption. It is connected to the corporate network and the employee has open sessions for the accounting system and email.",
                    "mk": "Лаптопот има диск без целосно шифрирање. Тој е поврзан со корпоративната мрежа и вработениот има отворени сесии за сметководствениот систем и е-поштата.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Vetëm humbja e kohës së punës deri në zëvendësimin e pajisjes",
                            "en": "Only lost working time until the device is replaced",
                            "mk": "Само изгубено работно време до замена на уредот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Aksesi i plotë në sesionet e hapura dhe në të dhënat e ruajtura pa mbrojtje",
                            "en": "Full access to the open sessions and to the stored data without protection",
                            "mk": "Целосен пристап до отворените сесии и до зачуваните податоци без заштита",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Rreziku është vetëm nëse rrëfizohet sinjali i Wi-Fi",
                            "en": "The risk exists only if the Wi-Fi signal is weak",
                            "mk": "Ризикот постои само ако сигналот на Wi-Fi е слаб",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Pajisja mbetet e sigurt sepse ka antivirus të instaluar",
                            "en": "The device remains secure because antivirus is installed",
                            "mk": "Уредот останува безбеден бидејќи има инсталиран антивирус",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pa enkriptim, sesionet mbeten të hapura. Ku gjendet: te 'Shembull praktik'.",
                    "en": "Without encryption, the sessions stay open. Find this: in 'Practical example'.",
                    "mk": "Без шифрирање, сесиите остануваат отворени. Каде се наоѓа: во „Практичен пример“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një mesazh që kërkon identifikim për të gjetur një pajisje të humbur duhet gjithmonë të hapet nga lidhja në mesazh.",
                    "en": "A message asking you to sign in to recover a lost device should always be opened through the link in the message.",
                    "mk": "Порака што бара најава за да се најде изгубен уред секогаш треба да се отвори преку линкот во пораката.",
                },
                "scenario_md": {
                    "sq": "IT dërgon një njoftim se një pajisje u gjet në një zyrë tjetër dhe kërkon konfirmim të identitetit.",
                    "en": "IT sends a notice that a device was found in another office and asks for identity confirmation.",
                    "mk": "ИТ испраќа известување дека уредот е пронајден во друга канцеларија и бара потврда на идентитетот.",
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
                    "sq": "Lidhja verifikohet nga faqja kryesore. Ku gjendet: te 'Mesazhi mashtrues'.",
                    "en": "The link is verified from the homepage. Find this: in 'The fake message'.",
                    "mk": "Линкот се проверува од почетната страница. Каде се наоѓа: во „Лажната порака“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet bërë me të dhënat e kartelës që mund të jenë ruajtur në një pajisje të humbur?",
                    "en": "What should be done with card details that may be stored on a lost device?",
                    "mk": "Што треба да се стори со податоците од картичката што можат да се чуваат на изгубен уред?",
                },
                "scenario_md": {
                    "sq": "Punonjësi kishte të dhëna kartele të ruajtura në shfletues për pagesa të ndryshme dhe disa i ka shkruar në një skedar teksti.",
                    "en": "The employee had card details saved in the browser for various sites and had written some in a text file.",
                    "mk": "Вработениот имаше податоци од картичка зачувани во прелистувачот за различни сајтови и некои ги запишал во текстуален документ.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Asgjë, sepse fjalëkalimi i ri e bën të pavështshme përdorimin e tyre",
                            "en": "Nothing, because the new password makes them unusable",
                            "mk": "Ништо, бидејќи новата лозинка ги прави неупотребливи",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Bllokohen kartelat nga banka dhe ndërrohen kredencialet e ndërbytura",
                            "en": "The bank cards are blocked and the exposed credentials are changed",
                            "mk": "Банковските картички се блокираат и изложените податоци за најава се менуваат",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ruhen si më parë derisa pajisja të gjendet për t'i fshirë",
                            "en": "They are kept as is until the device is found and deleted",
                            "mk": "Остануваат како што се до откривањето на уредот и бришењето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndërrohet vetëm fjalëkalimi i postës elektronike",
                            "en": "Only the email password is changed",
                            "mk": "Се менува само лозинката за е-поштата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Të dhënat e kartelës bllokohen menjëherë. Ku gjendet: te 'Çfarë bëhet menjëherë'.",
                    "en": "Card details are blocked immediately. Find this: in 'What to do immediately'.",
                    "mk": "Податоците од картичка се блокираат веднаш. Каде се наоѓа: во „Што да се прави веднаш“.",
                },
            },
        ],
    },
    {
        "slug": "kercenimet-nga-brenda",
        "index": 2,
        "duration_min": 6,
        "title": {
            "sq": "Kërcënimet nga brenda: punonjësit dhe kolonistë",
            "en": "Insider threats: employees and infiltrators",
            "mk": "Закани одвнатре: вработени и инфилтрирани",
        },
        "objectives": {
            "sq": [
                "Të shpjegojë ndryshimin mes kërcënimit të rastësishëm dhe atij të qëllimshëm nga brenda.",
                "Të identifikojë shenjat paralajmëruese që një punonjës po kontakton të dhëna jashtë organizatës.",
                "Të përshkruajë kontrollet e duhura që zvogëlojnë rrezikun pa ciklim të besimit.",
            ],
            "en": [
                "Explain the difference between accidental and intentional insider threats.",
                "Identify warning signs that an employee is moving data outside the organisation.",
                "Describe proportionate controls that reduce risk without eroding trust.",
            ],
            "mk": [
                "Да објасни разликата меѓу случајна и намерна внатрешна закана.",
                "Да ги идентификува знаците дека вработенот пренесува податоци надвор од организацијата.",
                "Да опише соодветни контроли што го намалуваат ризикот без да го поткопуваат довербањето.",
            ],
        },
        "body_md": {
            "sq": "## Dy lloje kërcënimesh nga brenda\n\nKërcënimet nga brenda ndahen në të rastësishme dhe të qëllimshme. Të rastësishmet janë shumë më të shpeshta: një punonjës dërgon skedarë me të dhëna personale te familja, një student kopjon materialin e kursit për të ndihmuar shokun, dikush instalon një program pa dijeni. Të qëllimshmet janë më të rralla por shumë më të rrezikshme: kalonim i qëllimshëm i fjalëkalimeve te konkurrenti, dëmtim i log-ve për të fshehur aktivitetin, ose marrje e kopjeve të listave të klientëve para largimit nga puna.\n\n## Shembull praktik\n\nNjë punonjës në sektorin e burimeve njerëzore shkarkon një spreadsheet me të dhëna kandidatësh dhe e sinkronizon atë automatikisht me llogarinë e tij personale. Askush nuk e shikon, sepse nuk ka asnjë alarm për ngarkime të mëdha jashtë sistemit. Vetëm kur IT kontrollon rrjedhën e të dhënave pas një ankete të brendshme zbulohet se skedari përmbante edhe numra personalë telefoni dhe adresa kërcënimi.\n\n## Shenjat paralajmëruese\n\nShenjat nuk janë prova, por janë arsye për të kërkuar kuptim. Disa dosje shkarkohen jashtë orarit normal; një punonjës shkarkon sasie të çmendur të dokumenteve; ai qaset në dosje që nuk i përputhen detyrës së tij; ose ndryshon papritmas fjalëkalimin e tij. Askush nuk duhet t'i gjykojë vetë, por duhet t'i raportojë me fakte dhe pa akuzë.\n\n## Kontrollet e përshtatshme\n\nRezultat i mirë nuk ështet mbikëqirja e tepërt e çdokut, por kontrolli i qëllimit. Lejohet qasje sipas rolit, me shënime auditimi të qëndrueshme, udhëzime të qarta për të dhënat që mund të shkarkohen, dhe një kanal i sigurt për raportim. Kur një punonjës ka nevojë të punojë me materiale sensitive jashtë zyrës, zgjidhja është që ai të ketë mjet të sigurt, jo që të ndalohet.",
            "en": "## Two kinds of insider threats\n\nInsider threats divide into accidental and intentional. Accidental ones are far more common: an employee sends files containing personal data to family, a student copies course material to help a friend, someone installs a program without knowing. Intentional ones are rarer but much more dangerous: deliberate handover of credentials to a competitor, damaging logs to hide activity, or taking copies of customer lists before leaving the job.\n\n## Practical example\n\nAn employee in human resources downloads a spreadsheet with candidate data and syncs it automatically to a personal account. Nobody notices, because there is no alert for large uploads leaving the system. Only when IT checks the data flow after an internal audit is it discovered that the file also contained personal phone numbers and home addresses.\n\n## Warning signs\n\nSigns are not proof, but they are reasons to seek understanding. Some records are downloaded outside normal hours; an employee downloads an unusual volume of documents; they access files that do not match their duties; or they change their password unexpectedly. Nobody should judge alone, but everyone should report with facts and without accusations.\n\n## Proportionate controls\n\nThe goal is not to over-monitor everything, but to control purpose. Access follows the role, audit logs are kept reliably, there are clear rules on what may be downloaded, and there is a safe channel for reporting. When an employee genuinely needs to work with sensitive material outside the office, the solution is to give them a safe means, not to forbid the work.",
            "mk": "## Два вида внатрешни закани\n\nВнатрешните закани се делат на случајни и намерни. Случајните се многу почести: вработен испраќа датотеки со лични податоци на семејството, студент копира материјал од курсот за да му помогне на друг, некој инсталира програма без да знае. Намерните се поретки, но многу поопасни: намерно предавање на лозинки на конкурент, оштетување на логови за да се прикрие активноста, или земање копии од листите на клиенти пред заминување од работата.\n\n## Практичен пример\n\nВработен во секторот за човечки ресурси презема табела со податоци на кандидати и автоматски ја синхронизира со својата лична сметка. Никој не забележува, бидејќи нема аларм за големи подигнувања надвор од системот. Тек кога ИТ ја проверува сообраќајот на податоци по внатрешна ревизија се открива дека датотеката содржела и лични телефонски броеви и адреси на живеалишта.\n\n## Знаци за предупредување\n\nЗнаците не се доказ, но се причина да се побара разбирање. Некои записи се преземаат надвор од вообичаените часови; вработен резема необично голем број документи; има пристап до датотеки што не одговараат на неговите задачи; или ненадежно го менува својата лозинка. Никој не треба самостојно да суди, но секој треба да пријавува со факти и без обвинувања.\n\n## Соодветни контроли\n\nЦелта не е преголемиот надзор над сè, туку контрола на намерата. Пристапот следува улогата, записите за ревизија се чуваат сигурно, постојат јасни правила за тоа што може да се презема, и постои безбеден канал за пријавување. Кога вработен навистина треба да работи со чувствителни материјали надвор од канцеларијата, решението е да му се обезбеди безбеден начин, а да му се забрани работата.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cila është ndryshimi kryesor mes kërcënimit të rastësishëm dhe atij të qëllimshëm nga brenda?",
                    "en": "What is the main difference between an accidental and an intentional insider threat?",
                    "mk": "Која е главната разлика меѓу случајната и намерната внатрешна закана?",
                },
                "scenario_md": {
                    "sq": "Një punonjës shtypi te “Gmail” një dokument me listën e pagave, duke menduar se është adresa e grupit. Mesazhi shkruhet me emrin e grupit, por merr në një adresë personale jashtë organizatës.",
                    "en": "An employee typed a document with the payroll list into “Gmail”, thinking it was the group address. The message was written to the group name, but went to a personal address outside the organisation.",
                    "mk": "Еден вработен напиша документ со платна листа во „Gmail“, мислејќи дека е адресата на групата. Пораката е напишана со името на групата, но отиде на лична адреса надвор од организацијата.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "I rastësishmi nuk ka pasoja ligjore dhe asnjëherë nuk kërkon veprim",
                            "en": "The accidental one has no legal consequence and never requires action",
                            "mk": "Случајниот нема правна последица и никогаш не бара постапување",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të qëllimshmi përfshin qëllim për të përfituar ose për të dëmtuar",
                            "en": "The intentional one involves intent to benefit or to cause damage",
                            "mk": "Намерниот вклучува намера за добивка или за нанесување штета",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "I rastësishmi është gjithmonë më i rrezikshëm se i qëllimshmi",
                            "en": "The accidental one is always more dangerous than the intentional one",
                            "mk": "Случајниот секогаш е опаснија од намерниот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "I qëllimshmi zbulohet vetëm kur ka dëmtuar të dhëna financiare",
                            "en": "The intentional one is discovered only after financial data is damaged",
                            "mk": "Намерниот се открива само по оштетувањето на финансиски податоци",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Qëllimi e dallon rastësishmen nga qëllimshmi. Ku gjendet: te 'Dy lloje kërcënimesh nga brenda'.",
                    "en": "Intent separates accidental from intentional. Find this: in 'Two kinds of insider threats'.",
                    "mk": "Намерата го разликува случајниот од намерниот. Каде се наоѓа: во „Два вида внатрешни закани“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cili janë shenja paralajmëruese që një punonjës mund të po ngarkojë të dhëna jashtë organizatës?",
                    "en": "Which are warning signs that an employee may be moving data outside the organisation?",
                    "mk": "Кои се знаци за предупредување дека вработенот може да пренесува податоци надвор од организацијата?",
                },
                "scenario_md": {
                    "sq": "Gjatë tre javëve të fundit, një punonjës ka shkarkuar mbi treqind dokumente nga një dosje që nuk i përkon punës së tij.",
                    "en": "During the last three weeks, an employee has downloaded more than three hundred documents from a folder that does not match their work.",
                    "mk": "Во последните три недели, еден вработен презема повеќе од триста документи од папка што не одговара на неговата работа.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Shkarkime të mëdha në një kohë shumë të shkurtër",
                            "en": "Large downloads within a very short time",
                            "mk": "Големи подигнувања во многу кратко време",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Qasje në dosje që nuk përputhen me rolin e punës",
                            "en": "Access to folders that do not match the work role",
                            "mk": "Пристап до папки што не одговараат на улогата на работа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ndryshim i papritmas i fjalëkalimit të punës",
                            "en": "An unexpected change of the work password",
                            "mk": "Ненадежна промена на работната лозинка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Përdorimi i postës elektronike gjatë orarit normal të punës",
                            "en": "Use of email during normal working hours",
                            "mk": "Користење е-пошта во вообичаените работни часови",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Shenjat tregojnë devijim nga përdorimi normal. Ku gjendet: te 'Shenjat paralajmëruese'.",
                    "en": "The signs show a deviation from normal use. Find this: in 'Warning signs'.",
                    "mk": "Знаците покажуваат отстапка од нормалната употреба. Каде се наоѓа: во „Знаци за предупредување“.",
                },
            },
            {
                "type": "scenario",
                "points": 15,
                "prompt": {
                    "sq": "Si duhet vepruar me një raport për shkarkim të çmendur të dokumenteve nga një punonjës?",
                    "en": "How should a report about unusual document downloads by an employee be handled?",
                    "mk": "Како треба да се постапи со известувањето за необично подигнување документи од страна на вработенот?",
                },
                "scenario_md": {
                    "sq": "Një sistemi i sigurimit raporton një shkarkim masiv nga një dosje e klientëve. Punonjësi thotë se po bënte “copa pune për një kolegë”.",
                    "en": "The security system reports a mass download from a client folder. The employee says they were “copying work for a colleague”.",
                    "mk": "Системот за безбедност го пријавува масовното подигнување од папка на клиент. Вработениот вели дека правел „копија за колега“.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Menjëherë ndalohet çdo qasje e tij dhe punëdhënësi njoftohet për shkarkimin",
                            "en": "Block all their access immediately and notify the employer about the download",
                            "mk": "Веднаш се блокира целиот пристап и работодавачот се известува за подигнувањето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Dokumentohen faktet, kontrollohet nëse dosja i përket detyrës, dhe pyetet punonjësi pa akuzë",
                            "en": "Document the facts, check whether the folder matches the job duties, and question the employee without accusation",
                            "mk": "Се документираат фактите, се проверува дали папката соодветствува на задачите и вработениот се прашува без обвинување",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Shkarkimet shihen si zakon dhe nuk raportohen, sepse IT nuk ka kohë",
                            "en": "The downloads are treated as routine and not reported, because IT has no time",
                            "mk": "Подигнувањата се сметат за рутина и не се пријавуваат, бидејќи ИТ нема време",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndërpriten të gjitha licencat e organizatës për një ngjarje të vetëm",
                            "en": "All organisation licences are suspended for a single event",
                            "mk": "Сите лиценци на организацијата се суспендираат за еден единствен настан",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Faktet vjenë para çdo ndërhyrjeje. Ku gjendet: te 'Shenjat paralajmëruese'.",
                    "en": "Facts come before any intervention. Find this: in 'Warning signs'.",
                    "mk": "Фактите доаѓаат пред секоја интервенција. Каде се наоѓа: во „Знаци за предупредување“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Mbikëqirja e vazhdueshme në çdo hap të punës së një punonjësi është e domosdoshme për sigurinë.",
                    "en": "Continuous monitoring of every step of an employee’s work is necessary for security.",
                    "mk": "Постојаното следење на секој чекор на работата на вработениот е неопходно за безбедноста.",
                },
                "scenario_md": {
                    "sq": "Menaxhmenti propozon që çdo punonjës të ketë regjistrim të vazhdueshëm të ekranit dhe çdo klik të regjistrohet për kontroll.",
                    "en": "Management proposes that every employee have continuous screen recording and every click logged for review.",
                    "mk": "Менаџментот предлага секој вработен да има постојано снимање на екранот и секој клик да се запишува за преглед.",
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
                    "sq": "Kontrolli i qëllimit mjafton. Ku gjendet: te 'Kontrollet e përshtatshme'.",
                    "en": "Purpose-based control is enough. Find this: in 'Proportionate controls'.",
                    "mk": "Контролата по намера е доволна. Каде се наоѓа: во „Соодветни контроли“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet të ofrojë organizata për një punonjës që duhet të punojë me material sensitive jashtë zyrës?",
                    "en": "What should the organisation provide for an employee who needs to work with sensitive material outside the office?",
                    "mk": "Што треба да му обезбеди организацијата на вработен кој мора да работи со чувствителен материјал надвор од канцеларијата?",
                },
                "scenario_md": {
                    "sq": "Një specialist i financës duhet të diskutojë një raport me klientin jashtë zyrës dhe nuk ka pajisje të sigurt.",
                    "en": "A finance specialist needs to discuss a report with a client outside the office and has no secure device.",
                    "mk": "Специалист за финансии треба да разговара за извештај со клиент надвор од канцеларијата и нема безбеден уред.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Lejim i përkohshëm për të dërguar materialin me postë elektronike",
                            "en": "A temporary permission to email the material",
                            "mk": "Привремено дозволување за испраќање на материјалот по е-пошта",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Një mjet të sigurt dhe të enkriptuar për punën jashtë zyrës",
                            "en": "A secure, encrypted means for working outside the office",
                            "mk": "Безбеден и шифриран начин за работа надвор од канцеларијата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ndalesa për të diskutuar çdo temë me klientë jashtë zyrës",
                            "en": "A rule that all client topics may not be discussed outside the office",
                            "mk": "Правило дека сите теми со клиенти не можат да се дискутираат надвор од канцеларијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Leje për të përdorur një pajisje personale të siguruar vetë",
                            "en": "Permission to use a personal device secured by themselves",
                            "mk": "Дозвола да се користи личен уред што самиот го обезбедува",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Siguria ofron mjetin e sigurt. Ku gjendet: te 'Kontrollet e përshtatshme'.",
                    "en": "Security provides the secure means. Find this: in 'Proportionate controls'.",
                    "mk": "Безбедноста го обезбедува сигурното средство. Каде се наоѓа: во „Соодветни контроли“.",
                },
            },
        ],
    },
    {
        "slug": "siguria-fizike-dhe-ransomware",
        "index": 3,
        "duration_min": 7,
        "title": {
            "sq": "Siguria fizike, ransomware-i dhe plani i reagimit",
            "en": "Physical security, ransomware and the response plan",
            "mk": "Физичка безбедност, ransomware и план за реагирање",
        },
        "objectives": {
            "sq": [
                "Të zbatohen masa bazë të sigurisë fizike për kabllot, zyrën dhe ekranin.",
                "Të shpjegojë si mbrohen backup-et nga ransomware-i dhe si provohen.",
                "Të renditë hapat e parë pas një incidenti dhe të identifikojë rolin e secilit.",
            ],
            "en": [
                "Apply basic physical security measures for cables, the office and the screen.",
                "Explain how backups are protected from ransomware and how they are tested.",
                "Sequence the first steps after an incident and identify each role.",
            ],
            "mk": [
                "Да се применат основните мерки за физичка безбедност за каблите, канцеларијата и екранот.",
                "Да се објасни како backup-ите се заштитуваат од ransomware и како се тестираат.",
                "Да се подредат првите чекори по инцидент и да се утврди улогата на секој.",
            ],
        },
        "body_md": {
            "sq": "## Siguria fizike fillon në kabllo\n\nKablo të lira të rrjetit janë rrugë më e lehtë për sulm se çdo kuti e sigurt. Kablloja që del jashtë kancelarisë duhet të kalë në kanal ose të fiket pas përdorimit. Sokët duhet të mbahen në vend të dukshëm, ndërsa ekrani të bllokohet kur nuk punohet, veçanërisht në hapësirë publike. Zyra ka dy problema praktikë: flokët mbetën në sallë pas largimit të punonjësit, dhe letra me fjalëkalime apo numra kartele mbetën në kuti. Një kabllo e fshehur në sallën e serverave është i njëjti rrezik me një portë të hapur.\n\n## Shembull praktik\n\nNjë punonjëse la të dhëna konfidenciale në një konferencë jashtë zyrës. Ajo fokohet te projekti dhe lë laptop-in hapur, me ekranin të dukshëm nga pasuesit. Në fund të takimit, ajo merr një foto të ekranit për shënime, por harron të fshijë fjalëkalimin e ruajtur në shiritin e shfletuesit. Fotografia përfundon te grupi i projektit, i cili përfshin edhe një person nga një kompani tjetër.\n\n## Ransomware-i dhe backup-et\n\nRansomware-i është malware që kodifikon skedarët dhe kërkon shpërblim. Mbrojtja kryesore nuk është vetëm antivirusi, por backup-et që sulmi nuk mund t'i shkatërrojë. Rregulli i artë është trikopje: një kopje në vend fizikisht të ndryshëm, një offline ose e izoluar, dhe një e testuar rregullisht. Një backup i vetëm i fshehur brenda të njëjtit disk ose rreti nuk mbrojt, sepse malware-i e arrin. Backup-i që nuk është provuar nuk është backup.\n\n## Hapat e parë pas incidentit\n\nHapi i parë është të ndalesh dhe të stabilizohet, jo të fshihet dëshmi. Shkruaj mesazhin e parë me faktet: çfarë ndodhi, kur, cilat pajisje janë përfshirë. Pastaj ndërpritet sistemi nga rrëti për të ndaluar përhapjen, ruhen provat, dhe njoftohen IT-ja dhe përgjegjësit. Nuk fshihet asnjë skedar dhe nuk ndërrohet pajisje para se ekipi të japë udhëzime. Më pas vijnë rivendosimi i pastër nga imazhi i njohur, rikthimi i backup-eve dhe ndërrimi i kredencialeve.",
            "en": "## Physical security starts with the cable\n\nLoose network cables are an easier route for an attacker than any locked cabinet. A cable running outside the office should pass through a channel or be stowed after use. Sockets must stay visible, and the screen must be locked when work pauses, especially in public areas. Two practical office problems are keys left after an employee leaves, and letters with passwords or card numbers left in a drawer. A cable hidden in a server room is as risky as an open door.\n\n## Practical example\n\nAn employee takes confidential data to an event outside the office. She focuses on the project and leaves the laptop open, its screen visible from behind. At the end of the meeting she takes a photo of the screen for notes, but forgets to delete the saved password in the browser toolbar. The photo ends up in the project group, which also includes a person from another company.\n\n## Ransomware and backups\n\nRansomware is malware that encrypts files and demands payment. The main defence is not antivirus alone, but backups the attack cannot destroy. The golden rule is three copies: one in a physically different place, one offline or isolated, and one tested regularly. A single backup hidden on the same disk or network protects nothing, because the malware reaches it. A backup that has not been tested is not a backup.\n\n## First steps after an incident\n\nThe first step is to stop and stabilise, not to hide evidence. Write the first message with facts: what happened, when, which devices are involved. Then disconnect the system from the network to stop the spread, preserve the evidence, and notify IT and those responsible. Do not delete any file and do not replace any device before the team gives instructions. Only then come a clean reinstallation from a known-good image, restoring backups and rotating credentials.",
            "mk": "## Физичката безбедност започнува со кабелот\n\nСлободните мрежни кабли се подобен пат за нападувачот од кој било заклучен метален шкаф. Кабелот што излегува надвор од канцеларијата треба да помине низ канал или да се прибере по употреба. Сокетите мора да остана на видно место, а екранот да се заклучува кога работата запира, особено на јавни места. Два практични проблема во канцеларијата се клучевите оставени во просторијата откако вработениот си заминал, и писмата со лозинки или броеви на картички оставени во фиока. Кабел скриен во серверска соба е исто толку опасен како отворена врата.\n\n## Практичен пример\n\nВработената зема доверливи податоци на настан надвор од канцеларијата. Та е фокусирана на проектот и го остава лаптопот отворен, а екранот видлив одзади. На крајот на состанокот прави фотографија од екранот за своите белешки, но заборава да ја избрише зачуваната лозинка во лентата на прелистувачот. Фотографијата завршува во групата на проектот, во која влегува и лице од друга компанија.\n\n## Ransomware и backup-и\n\nRansomware е злонамерен софтвер што ги шифрира датотеките и бара откуп. Главната одбрана не е само антивирусното, туку backup-ите што нападот не може да ги уништи. Златното правило е три копии: една чувана на физички различно место, една офлајн или изолирана, и една редовно тестирана. Еден backup скриен на истиот диск или во истата мрежа не заштитува, бидејќи истиот малвер го достигнува. Backup што не е тестиран не е backup.\n\n## Први чекори по инцидентот\n\nПрвиот чекор е да се застане и стабилизира, а не да се сокрие доказот. Напишете ја првата порака со фактите: што се случи, кога, кои уреди се вклучени. Потоа системот се откачува од мрежата за да се запри ширењето, се зачувуваат доказите и се известуваат ИТ и одговорните лица. Не бришете ниту една датотека и не менувајте уред пред тимот да даде упатства. Потоа следуваат чистата инсталација од познат исправен слика, враќањето на backup-ите и промената на податоците за најава.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është rregulli i artë për backup-et kundër ransomware-it?",
                    "en": "What is the golden rule for backups against ransomware?",
                    "mk": "Кој е златното правило за backup-ите против ransomware?",
                },
                "scenario_md": {
                    "sq": "Një organizatë ka një server backup-u i vetëm, i lidhur me të njëjtin rrjet punës dhe i kryer njëherë në muaj pa asnjë provë të rikuperimit.",
                    "en": "An organisation has a single backup server, connected to the same work network, with a monthly job and no restore test.",
                    "mk": "Една организација има само еден backup сервер, поврзан со истата работна мрежа и месечно извршување без никаков тест за враќање.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Një backup i vetëm në të njëjtin disk është i mjaftueshëm",
                            "en": "One backup on the same disk is enough",
                            "mk": "Еден backup на истиот диск е доволен",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Tri kopje: një në vend tjetër, një e izoluar offline dhe një e testuar rregullisht",
                            "en": "Three copies: one elsewhere, one offline and isolated, and one tested regularly",
                            "mk": "Три копии: една на друго место, една офлајн и изолирана, и една редовно тестирана",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Mjafton backup-i ditor, sepse ransomware-i nuk prek backup-et",
                            "en": "A daily backup is enough, because ransomware does not touch backups",
                            "mk": "Доволен е дневниот backup, бидејќи ransomware не ги допира backup-ите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Backup-et duhet të jenë të fshehura për të penguar vjedhjen nga brenda",
                            "en": "Backups should be hidden to prevent insider theft",
                            "mk": "Backup-ите треба да се скриваат за да се спречи крадежот одвнатре",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Tri kopje, tri vende të ndryshme. Ku gjendet: te 'Ransomware-i dhe backup-et'.",
                    "en": "Three copies, three different places. Find this: in 'Ransomware and backups'.",
                    "mk": "Три копии, три различни места. Каде се наоѓа: во „Ransomware и backup-и“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cila masa fizike ndihmojnë në zyrë për të ulur rrezikun e qasjes së paautorizuar?",
                    "en": "Which physical measures help in the office to reduce the risk of unauthorised access?",
                    "mk": "Кои физички мерки помагаат во канцеларијата за да ја намалат ризикот од неовластен пристап?",
                },
                "scenario_md": {
                    "sq": "Në një zyrë të përbashkët, kabllot e rrjetit shtrihen nëpër tavolinë, ndërsa letrat me kredenciale janë në kutinë e nxënësit.",
                    "en": "In a shared office, network cables run across the tables, while letters with credentials sit in a drawer.",
                    "mk": "Во заедничка канцеларија, мрежните кабли минат низ масите, а писмата со податоци за најава лежат во фиока.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kalimi i kabllove përmes kanaleve ose ruajtja e tyre pas përdorimit",
                            "en": "Routing cables through channels or stowing them after use",
                            "mk": "Спроведување на каблите низ канали или чување по употреба",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Loket dhe dokumentet me kredenciale të mbahen në vend të sigurt",
                            "en": "Keys and documents with credentials kept in a secure place",
                            "mk": "Клучевите и документите со податоци за најава се чуваат на безбедно место",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ekrani mbyllet ose bllokohet kur puna ndalet në hapësirë publike",
                            "en": "The screen is locked or closed when work stops in public spaces",
                            "mk": "Екранот се заклучува или се гаси кога работата запира на јавни места",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Mbajtja e të gjitha pajisjeve të punës në një tavolinë të vetme",
                            "en": "Keeping all work devices on one single table",
                            "mk": "Држење на сите работни уреди на една единствена маса",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kabllot dhe ekrani janë pika e parë. Ku gjendet: te 'Siguria fizike fillon në kabllo'.",
                    "en": "Cables and the screen come first. Find this: in 'Physical security starts with the cable'.",
                    "mk": "Каблите и екранот се на прво место. Каде се наоѓа: во „Физичката безбедност започнува со кабелот“.",
                },
            },
            {
                "type": "scenario",
                "points": 15,
                "prompt": {
                    "sq": "Çfarë duhet bërë i pari pas zbulimit se një server është infektuar nga ransomware-i?",
                    "en": "What must be done first after discovering that a server is infected with ransomware?",
                    "mk": "Што треба да се стори прво по откривањето дека серверот е заразен со ransomware?",
                },
                "scenario_md": {
                    "sq": "Mëngjesi një punonjëse gjen një njoftim se disa skedarë janë kodifikuar dhe kërkohet pagesë. Ajo njofton ekipin dhe pyet çfarë të bëjë.",
                    "en": "In the morning an employee finds a notice that several files are encrypted and a payment is demanded. She notifies the team and asks what to do.",
                    "mk": "Наутро една вработена наоѓа известување дека неколку датотеки се шифрирани и се бара платa. Та известува екипот и праша што да прави.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të shkaktohet menjëherë ndërprerja e rrjetit për të ndaluar përhapjen",
                            "en": "Immediately disconnect the network to stop the spread",
                            "mk": "Веднаш да се прекине мрежата за да се запри ширењето",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të fshihet njoftimi që punonjësit të mos u bëjnë ankth",
                            "en": "Hide the notice so employees are not alarmed",
                            "mk": "Да се прикрие известувањето за да не се исплашат вработените",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të pagukshë shpërblimin për të zgjidhur sa më shpejt",
                            "en": "Pay the ransom to resolve it as quickly as possible",
                            "mk": "Да се плати откупот за да се реши што е можно поскоро",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të fshihen të gjitha skedarët e kodifikuar dhe të nisë ri",
                            "en": "Delete all encrypted files and start over",
                            "mk": "Да се избришат сите шифрирани датотеки и да се почне со ново",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ndërprerja e rrjetit ndërpret përhapjen. Ku gjendet: te 'Hapat e parë pas incidentit'.",
                    "en": "Disconnecting the network stops the spread. Find this: in 'First steps after an incident'.",
                    "mk": "Прекинувањето на мрежата го запри ширењето. Каде се наоѓа: во „Први чекори по инцидентот“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një backup që nuk është provuar të rikuperimit nuk konsiderohet backup i vlefshëm.",
                    "en": "A backup that has never been restore-tested is not considered a valid backup.",
                    "mk": "Backup што никогаш не е тестиран за враќање не се смета за валиден backup.",
                },
                "scenario_md": {
                    "sq": "Ekipi ka backup-et të konfiguruar dhe të planifikuara, por nuk ka kryer asnjë provë rikuperimi që nga viti i kaluar.",
                    "en": "The team has backups configured and scheduled, but has run no restore test since last year.",
                    "mk": "Екипот има backup-и поставени и закажани, но не е извршил ниту еден тест за враќање од минатата година.",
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
                    "sq": "Vetëm prova e rikuperimit e vërteton. Ku gjendet: te 'Ransomware-i dhe backup-et'.",
                    "en": "Only the restore test proves it. Find this: in 'Ransomware and backups'.",
                    "mk": "Само тестот за враќање го докажува. Каде се наоѓа: во „Ransomware и backup-и“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Gjatë një incidenti, çfarë nuk duhet bërë me pajisjet dhe skedarët e dyshuar?",
                    "en": "During an incident, what should not be done with the suspect devices and files?",
                    "mk": "За време на инцидент, што не треба да се прави со сомнежните уреди и датотеки?",
                },
                "scenario_md": {
                    "sq": "Një punonjës dëshiron të fshijë disa skedarë të dyshuar dhe të rivendosë laptop-in vetë para se të arrijë ekipi i IT.",
                    "en": "An employee wants to delete some suspect files and reinstall the laptop himself before the IT team arrives.",
                    "mk": "Еден вработен сака да избрише неколку сомнежни датотеки и сам да го преинсталира лаптопот пред да пристигне ИТ тимот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të fshihet çdo skedar i dyshuar",
                            "en": "Delete every suspect file",
                            "mk": "Да се избрише секоја сомнежна датотека",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndërrohet pajisja ose të fshihet ndonjë provë para udhëzimeve të ekipit",
                            "en": "Replace the device or destroy any evidence before the team’s instructions",
                            "mk": "Да се замени уредот или да се уништи доказ пред упатствата на тимот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të rregullohet pajisja menjëherë nëse nuk ka shumë punë",
                            "en": "Fix the device immediately if there is no urgent work",
                            "mk": "Да се поправи уредот веднаш ако нема итна работа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të pritet gjithmonë deri në ardhjen e ekipit të IT",
                            "en": "Always wait for the IT team to arrive",
                            "mk": "Секогаш да се чека пристигањето на ИТ тимот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Provet duhet ruajtur për analizë. Ku gjendet: te 'Hapat e parë pas incidentit'.",
                    "en": "Evidence must be preserved for analysis. Find this: in 'First steps after an incident'.",
                    "mk": "Доказите треба да се зачуваат за анализа. Каде се наоѓа: во „Први чекори по инцидентот“.",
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
            "sq": "Cila masë mbron më shumë pas një incidenti që ka përfshirë një pajisje personale?",
            "en": "Which measure protects most after an incident involving a personal device?",
            "mk": "Која мерка најмногу штити по инцидент кој вклучува личен уред?",
        },
        "scenario_md": {
            "sq": "Pajisja personale u përdor për qasje në sistemin e punës me një aplikacion që ruajte fjalëkalimin automatikisht.",
            "en": "The personal device was used to access the work system with an app that stored the password automatically.",
            "mk": "Личниот уред се користел за пристап до работниот систем со апликација што автоматски го чуваше лозинката.",
        },
        "options": [
            {
                "label": {
                    "sq": "Ndërprerja e sesioneve dhe ndërrimi i fjalëkalimeve të ndërbytura",
                    "en": "Terminating sessions and rotating the exposed credentials",
                    "mk": "Прекинување на сесиите и промена на изложените податоци за најава",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Shpresimi se fjalëkalimi i personalit nuk u përdor në të njëjtën kohë",
                    "en": "Hoping the personal password is not reused elsewhere",
                    "mk": "Надевајќи дека личната лозинка не се користи на друго место",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Pastrimi i memories së shfletuesit nga pajisja personale",
                    "en": "Clearing the browser cache on the personal device",
                    "mk": "Чистење на кешот на прелистувачот на личниот уред",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Ndryshimi i gjuhës së ndërfaqes së pajisjes",
                    "en": "Changing the device interface language",
                    "mk": "Промена на јазикот на интерфејсот на уредот",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Sesionet dhe kredencialet ndërrohen. Ku gjendet: te 'Çfarë bëhet menjëherë'.",
            "en": "Sessions and credentials are rotated. Find this: in 'What to do immediately'.",
            "mk": "Сессиите и податоците за најава се менуваат. Каде се наоѓа: во „Што да се прави веднаш“.",
        },
    },
    {
        "type": "multi",
        "points": 15,
        "prompt": {
            "sq": "Çfarë duhet përfshirë mesazhi i parë i raportit të incidentit?",
            "en": "What should the first incident report message include?",
            "mk": "Што треба да содржи првата порака за известување за инцидентот?",
        },
        "scenario_md": {
            "sq": "Një punonjës raporton se ka parë një mesazh të çuditshëm që kërkonte të ndërtohesh një punëtor i zyrës.",
            "en": "An employee reports seeing a strange message asking to set up an office worker.",
            "mk": "Еден вработен известува дека видел чуден порака што барало да се постави канцелариски работник.",
        },
        "options": [
            {
                "label": {
                    "sq": "Çfarë ndodhi dhe kur",
                    "en": "What happened and when",
                    "mk": "Што се случи и кога",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Cilat pajisje dhe sisteme janë përfshirë",
                    "en": "Which devices and systems are involved",
                    "mk": "Кои уреди и системи се вклучени",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Hapat e ndjekur ndërsa u vëzhguan faktet",
                    "en": "The steps already taken while the facts were observed",
                    "mk": "Чекорите што веќе се презентираа додека се забележуваа фактите",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Gjykime mbi krimin e mundshëm dhe fajësinë e mundshme",
                    "en": "Judgements about the likely crime and likely culprit",
                    "mk": "Проценки за веројатното прекршение и веројатниот виновник",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Faktet, pajisjet dhe hapat e ndjekur. Ku gjendet: te 'Hapat e parë pas incidentit'.",
            "en": "The facts, devices and steps taken. Find this: in 'First steps after an incident'.",
            "mk": "Фактите, уредите и презентите чекори. Каде се наоѓа: во „Први чекори по инцидентот“.",
        },
    },
    {
        "type": "scenario",
        "points": 15,
        "prompt": {
            "sq": "Si duhet të trajtohet një punonjës që ka shkarkuar një skedar konfidencial jashtë organizatës?",
            "en": "How should an employee who has downloaded a confidential file outside the organisation be treated?",
            "mk": "Како треба да се постапи со вработениот што презел доверлив документ надвор од организацијата?",
        },
        "scenario_md": {
            "sq": "Skedari përmban listën e pagave të punonjësve dhe u dërgua te një adresë personale, por nuk u dërgua askund tjetër dhe nuk u hap nga askush.",
            "en": "The file contains the payroll list and was sent to one personal address, but was not forwarded further and was not opened by anyone.",
            "mk": "Датотеката содржи листа на плати на вработените и е испратена на една лична адреса, но не е препратена понатаму и не е отворена од никој.",
        },
        "options": [
            {
                "label": {
                    "sq": "Me kënaqësi, sepse nuk ka pasur pasoja reale",
                    "en": "With relief, because no real consequence occurred",
                    "mk": "Со задоволство, бидејќи немало вистински последици",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Si incident sigurie që kërkon hetim, edhe nëse nuk u dëmtua asgjë",
                    "en": "As a security incident requiring investigation, even if nothing was harmed",
                    "mk": "Како безбедносен инцидент што бара истрага, дури и ако ништо не е оштетено",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Si një gabim të zakonshëm pa nevojë për asnjë veprim",
                    "en": "As an ordinary mistake requiring no action",
                    "mk": "Како обична грешка без потреба за какво било дејство",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Si problem i vetëm i performancës së punonjësit",
                    "en": "As a performance issue only",
                    "mk": "Само како праша на извршувањето на работата",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Përhapja e mundshme justifikon hetimin. Ku gjendet: te 'Shenjat paralajmëruese'.",
            "en": "Possible exposure justifies the investigation. Find this: in 'Warning signs'.",
            "mk": "Можното ширење го оправдува истрагата. Каде се наоѓа: во „Знаци за предупредување“.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Një ekip që mbulon një ndërmarrje duhet të ketë një plan të shkruar për reagim ndaj incidentit me rolet e përcaktuara.",
            "en": "A team covering an organisation must have a written incident response plan with defined roles.",
            "mk": "Екип што го покрива една организација мора да има писмен план за реагирање при инцидент со дефинирани улоги.",
        },
        "scenario_md": {
            "sq": "Ndërmarrja ka një listë kontakti dhe disa udhëzime të shkurtra për rastet më të zakonshme, por asgjë për situatat komplekse.",
            "en": "The organisation has a contact list and brief notes for the most common cases, but nothing for complex situations.",
            "mk": "Организацијата има контакт листа и кратки белешки за најчестите случаи, но ништо за сложените ситуации.",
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
            "sq": "Pa rol të caktuar reagimi vonohet. Ku gjendet: te 'Hapat e parë pas incidentit'.",
            "en": "Without roles the response is delayed. Find this: in 'First steps after an incident'.",
            "mk": "Без улоги реагирањето се одложува. Каде се наоѓа: во „Први чекори по инцидентот“.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Pse është e rëndësishme të krijohen role të qarta brenda ekipit të sigurisë?",
            "en": "Why is it important to create clear roles within the security team?",
            "mk": "Зошто е важно да се создадат јасни улоги во тимот за безбедност?",
        },
        "scenario_md": {
            "sq": "Gjatë një incidenti, tre njerëz thanë se do ta ndjekin rastin dhe askush nuk e mori përgjegjësinë për veprimet e para.",
            "en": "During an incident, three people said they would handle the case and nobody took ownership of the first actions.",
            "mk": "За време на инцидент, три лица рекле дека ќе го следат случајот и никој не ја презел одговорноста за првите чекори.",
        },
        "options": [
            {
                "label": {
                    "sq": "Sepse kështu shmanget përsëritja e punës dhe humbja e kohës",
                    "en": "Because it avoids duplicated work and lost time",
                    "mk": "Затоа што се избегнуваат двојната работа и изгубеното време",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Sepse ndajtja e roleve zvogëlon numrin e përgjigjeve të nevojshme",
                    "en": "Because splitting roles reduces the number of answers needed",
                    "mk": "Затоа што делењето на улогите го намалува бројот на потребни одговори",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Sepse pa role askush nuk ka të drejtë të përdorë rrjetin",
                    "en": "Because without roles nobody has the right to use the network",
                    "mk": "Затоа што без улоги никој нема право да ја користи мрежата",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Sepse rolet e qarta janë të detyrueshme vetëm për ekipin e IT-së",
                    "en": "Because clear roles are mandatory only for the IT team",
                    "mk": "Затоа што јасните улоги се задолжителни само за ИТ тимот",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Qartësia e rolit shkurton kohën. Ku gjendet: te 'Hapat e parë pas incidentit'.",
            "en": "Role clarity shortens the time. Find this: in 'First steps after an incident'.",
            "mk": "Јасноста на улогата го скратува времето. Каде се наоѓа: во „Први чекори по инцидентот“.",
        },
    },
]
