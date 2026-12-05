"""Moduli m3-shkolla — Shkolla dhe mësuesit."""

LESSONS = [
    {
        "slug": "pajisjet-dhe-rrenojia-ne-shkolle",
        "index": 1,
        "duration_min": 7,
        "title": {
            "sq": "Pajisjet dhe rrënojia në shkollë",
            "en": "Devices and Networks at School",
            "mk": "Уредите и мрежите во училиштето",
        },
        "objectives": {
            "sq": [
                "Të dalloni pajisjen personale të fëmijës nga pajisja e shkollës dhe rrënojia publike",
                "Të vendosni kontrollin e prindit në pajisjen që fëmija përdor në shkollë",
                "Të merrni masa të thjeshta kur fëmija lidhet me rrënoji të huaja",
            ],
            "en": [
                "Tell apart the child's personal device from the school device and from public networks",
                "Set parental controls on the device the child uses at school",
                "Take simple steps when the child connects to unknown networks",
            ],
            "mk": [
                "Да ги разликувате личниот уред на дететото од училишниот уред и од јавните мрежи",
                "Да поставите родителска контрола на уредот што го користи дететото во училиштето",
                "Да преземете едноставни мерки кога дететото се поврзува со непознати мрежи",
            ],
        },
        "body_md": {
            "sq": "## Dy lloje pajisjesh, dy lloje rregullash\n\nShkolla ka zakonisht një pajisje të vet që i jep fëmijëve për orë: tablet ose laptop që ruan brenda shkollës dhe punon vetëm në rrënojinë e shkollës. Nga shtëpia fëmija ka pajisjen e vet, atë që kontrolloni ju me kontrollin e prindit. Bëjini dallimin të qartë për fëmijën: pajisja e shtëpisë është e tij, pajisja e shkollës është e shkollës. Kështu nuk prishet besimi mes tij dhe mësuesit.\n\n## Kontrolli i prindit te pajisja personale\n\nNëse fëmija e përdor telefonin e vet në shkollë, kontrolli i prindit duhet të jeton i aktiv: kufi i orës së përdorimit, filtrim i përmbajtjes së papërshtatshme, bllokim i kontakteve të reja jashtë orarit të mësimit dhe ndalim i shkarkimit të aplikacioneve pa leje. Kontrollet nuk janë kundër fëmijës, por mundësi që të mos ju detyrojnë të themi \"jo\" pasdite.\n\n## Rrënojia e shkollës dhe VPN-ja\n\nRrënojia e brendshme e shkollës është zakonisht e filtruar dhe shpesh kalon nëpër një VPN, pra rrënoji virtuale të sigurt, që shifron trafikun. Kjo do të thotë se pajisja e fëmijës mbrohet edhe jashtë shkollës, kur lidhet me rrënojinë publike. Pyetni administratorin e shkollës nëse VPN-ja përfshin edhe pajisjet personale dhe çfarë lloj filtrash përdoret.\n\n## Shembull praktik\n\nFëmija 13 vjeç tregon se në oborr gjet një pikë Wi-Fi me emër \"Free WiFi\" që nuk kërkonte fjalëkalim. Mos e lidhni menjëherë. Kërkoni nga administratori: a është ky rrënojë zyrtar i shkollës? Pastaj aktivizoni filtrin e duhur, kontrolloni historikun dhe mësojeni fëmijën të mos lidhet me rrënoji pa emër të shkollës.\n\n## Përgjegjësia për pajisjen\n\nMësuesi nuk sheh çfarë bën fëmija në telefonin personal, prandaj edhe mbrojtja e rrënojisë së shkollës nuk mbulon atë që ndodh jashtë saj. Kontrolli i prindit mbetet mbrojtja kryesore gjatë orarit të mësimit, kur telefoni është në xhep.",
            "en": "## Two Kinds of Devices, Two Kinds of Rules\n\nThe school usually has one device of its own for class: a tablet or a laptop that stays inside the school and works only on the school network. At home the child has their own device, the one you control with parental controls. Make the difference clear for the child: the home device is theirs, the school device belongs to the school. That way the trust between the child and the teacher is not damaged.\n\n## Parental Controls on the Personal Device\n\nIf the child uses their own phone at school, parental controls should be active: a limit on usage time, filtering of unsuitable content, blocking of new contacts outside lesson hours and a ban on installing apps without permission. Controls are not against the child; they spare you from saying \"no\" every afternoon.\n\n## The School Network and the VPN\n\nThe school's internal network is usually filtered and often runs through a VPN, a virtual private network, which encrypts the traffic. That means the child's device is protected even outside school, when it joins a public network. Ask the school administrator whether the VPN also covers personal devices and what kinds of filters are used.\n\n## A Practical Example\n\nA thirteen-year-old reports that in the schoolyard they found a Wi-Fi spot named \"Free WiFi\" with no password. Do not connect straight away. Ask the administrator: is this the official school network? Then switch on the right filter, check the history and teach the child not to join networks without the school name.\n\n## Whose Responsibility the Device Is\n\nThe teacher cannot see what the child does on a personal phone, so the protection of the school network does not cover what happens outside it. Parental controls remain the main protection during lesson time, when the phone is in the child's pocket.",
            "mk": "## Две врсти уреди, две врсти правила\n\nУчилиштето обично има сопствен уред што им го дава на децата за час: таблет или лаптоп кој се чува во училиштето и работи само на училишната мрежа. Од дома детето го има својот уред, оној кој го контролирате вие со родителската контрола. Направете ја разликата јасна за детето: уредот од дома е негов, уредот од училиштето е на училиштето. Така не се ранува довербата меѓу него и наставникот.\n\n## Родителска контрола на личниот уред\n\nАко детето го користи својот телефон во училиштето, родителската контрола треба да е активна: ограничување на времето на користење, филтрирање на несоодветна содржина, блокирање на нови контакти надвор од часот и забрана за преземање апликации без дозвола. Контролите не се против детето, туку можност да не ви се наметне да кажете „не“ попладне.\n\n## Училишната мрежа и VPN\n\nВнатрешната мрежа на училиштето обично е филтрирана и често мина низ VPN, односно виртуелна приватна мрежа, која го шифрира сообраќанието. Тоа значи дека уредот на детето е заштитен и надвор од училиштето, кога се поврзува со јавна мрежа. Прашајте го администраторот дали VPN-от важи и за личните уреди и какви филтри се користат.\n\n## Практичен пример\n\nТринаесетгодишно дете раскажува дека во дворот најде Wi-Fi со име „Free WiFi“ што не барало лозинка. Не се поврзувајте веднаш. Побарајте од администраторот: дали ова е официјална мрежа на училиштето? Потоа вклучете го соодветниот филтер, проверете ја историјата и научете го дететото да не се поврзува на мрежа без името на училиштето.\n\n## Одговорност за уредот\n\nНаставникот не гледа што прави детето на личниот телефон, затоа и заштитата на училишната мрежа не го покрива тоа што се случува надвор од неа. Родителската контрола останува главна заштита за време на часот, кога телефонот е во џеб.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse është e rëndësishme të dalloni pajisjen personale të fëmijës nga pajisja e shkollës?",
                    "en": "Why is it important to tell apart the child's personal device from the school device?",
                    "mk": "Зошто е важно да се разликува личниот уред на дететото од училишниот уред?",
                },
                "scenario_md": {
                    "sq": "Fëmija 12 vjeç thotë se telefoni i shkollës \"i takon mësueses\" dhe se nuk ka të drejtë ta prekë atë. Ju duhet t'i shpjegoni kufijtë.",
                    "en": "A twelve-year-old says the school phone \"belongs to the teacher\" and that they are not allowed to touch it. You need to explain the limits.",
                    "mk": "Дванаесетгодишно дете вели дека училишниот телефон „му припаѓа на наставничката“ и дека нема право да го допира. Треба да му ги објасните границите.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse pajisja e shkollës është nën përgjegjësinë e shkollës dhe ndryshon nga ajo personale",
                            "en": "Because the school device is the school's responsibility and differs from the personal one",
                            "mk": "Бидејќи училишниот уред е одговорност на училиштето и се разликува од личниот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse pajisja personale duhet të mbahet gjithmonë në shtëpi",
                            "en": "Because the personal device must always stay at home",
                            "mk": "Бидејќи личниот уред секогаш треба да остане дома",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse mësuesit duhet të kontrollojnë çdo mesazh që fëmija dërgon",
                            "en": "Because teachers must check every message the child sends",
                            "mk": "Бидејќи наставниците мора да го проверуваат секоја порака што ја испраќа дететото",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pajisja e shkollës ka pronar dhe rregulla të tjera. Ku gjendet: te \"Dy lloje pajisjesh, dy lloje rregullash\".",
                    "en": "The school device has an owner and different rules. Find this: under \"Two Kinds of Devices, Two Kinds of Rules\".",
                    "mk": "Училишниот уред има сопственик и други правила. Каде се наоѓа: под „Две врсти уреди, две врсти правила“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat masa i takojnë kontrollit të prindit në pajisjen personale të fëmijës në shkollë?",
                    "en": "Which measures belong to parental controls on the child's personal device at school?",
                    "mk": "Кои мерки му припаѓаат на родителската контрола на личниот уред на дететото во училиштето?",
                },
                "scenario_md": {
                    "sq": "Fëmija 13 vjeç ka telefonin e vet në shkollë dhe e përdor gjatë ndërrimeve. Ju duhet të vendosni kontrollet para se të shkruajë rregullin.",
                    "en": "A thirteen-year-old has their own phone at school and uses it during breaks. You need to set the controls before writing the rule.",
                    "mk": "Тринаесетгодишно дете го има својот телефон во училиштето и го користи за време на паузите. Треба да ги поставите контролите пред да го напишете правилото.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kufi i orës së përdorimit",
                            "en": "A limit on usage time",
                            "mk": "Ограничување на времето на користење",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Filtrim i përmbajtjes së papërshtatshme",
                            "en": "Filtering of unsuitable content",
                            "mk": "Филтрирање на несоодветна содржина",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Bllokim i kontakteve të reja jashtë orarit të mësimit",
                            "en": "Blocking new contacts outside lesson hours",
                            "mk": "Блокирање на нови контакти надвор од часот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Marrja e telefoni çdo mëngjes në hyrje të shkollës",
                            "en": "Taking the phone every morning at the school entrance",
                            "mk": "Преземање на телефонот секојно утро на влезот во училиштето",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kufijtë e kohës, filtrimi dhe bllokimi i kontakteve janë kontrolle reale. Ku gjendet: te \"Kontrolli i prindit te pajisja personale\".",
                    "en": "Time limits, filtering and contact blocking are real controls. Find this: under \"Parental Controls on the Personal Device\".",
                    "mk": "Временските ограничувања, филтрирањето и блокирањето контакти се вистински контроли. Каде се наоѓа: под „Родителска контрола на личниот уред“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë do të bëni ju në këtë situatë?",
                    "en": "What would you do in this situation?",
                    "mk": "Што би направиле во оваа ситуација?",
                },
                "scenario_md": {
                    "sq": "Në oborrin e shkollës fëmija juaj gjen një pikë Wi-Fi me emër \"Free WiFi\" që nuk kërkonte fjalëkalim dhe thotë se miku i tij tashmë i ka lidhur telefonin.",
                    "en": "In the schoolyard your child finds a Wi-Fi spot named \"Free WiFi\" that asked for no password and says their friend has already connected their phone.",
                    "mk": "Во дворот на училиштето вашето дете наоѓа Wi-Fi со име „Free WiFi“ што не барало лозинка и вели дека пријателот веќе го поврзал телефонот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'i lëshoni të lidhet, sepse është një rrënojë falas",
                            "en": "Let them connect, because it is a free network",
                            "mk": "Да му дозволите да се поврзе, бидејќи тоа е бесплатна мрежа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos lidhet menjëherë, të pyesë administratorin nëse është rrënojë zyrtare dhe të kontrollohet filtri",
                            "en": "Not to connect straight away, ask the administrator whether it is the official network and check the filter",
                            "mk": "Да не се поврзува веднаш, да го праша администраторот дали е официјална мрежа и да се провери филтерот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të merrni telefonin dhe ta mbani ju deri në fund të ditës",
                            "en": "Take the phone and keep it yourself until the end of the day",
                            "mk": "Да го земете телефонот и да го држите до крајот на дена",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të thoni se Wi-Fi në shkolla është krejt i sigurt",
                            "en": "Tell the child that Wi-Fi in schools is completely safe",
                            "mk": "Да му кажете дека Wi-Fi во училиштето е целосно безбеден",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pyetja e administratorit dhe filtri i duhur janë rruga e sigurisë. Ku gjendet: te \"Shembull praktik\".",
                    "en": "Asking the administrator and switching the filter on is the safe route. Find this: under \"A Practical Example\".",
                    "mk": "Прашањето на администраторот и вклучувањето на филтерот се безбедниот пат. Каде се наоѓа: под „Практичен пример“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "VPN-ja e shkollës mbron edhe pajisjen personale të fëmijës kur ajo lidhet me rrënojinë publike.",
                    "en": "The school VPN also protects the child's personal device when it connects to a public network.",
                    "mk": "VPN-от на училиштето го заштитува и личниот уред на дететото кога се поврзува со јавна мрежа.",
                },
                "scenario_md": {
                    "sq": "Pyetni administratorin nëse pajisjet personale përdorin të njëjtin kanal të sigurt. Përgjigjja është po, sepse VPN-ja ndodhet mes pajisjes dhe rrënojisë publike.",
                    "en": "You ask the administrator whether personal devices use the same secure channel. The answer is yes, because the VPN sits between the device and the public network.",
                    "mk": "Го прашате администраторот дали личните уреди користат ист безбеден канал. Одговорот е да, бидејќи VPN-от е меѓу уредот и јавната мрежа.",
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
                    "sq": "VPN-ja ndodhet mes pajisjes dhe rrënojisë publike. Ku gjendet: te \"Rrënojia e shkollës dhe VPN-ja\".",
                    "en": "The VPN sits between the device and the public network. Find this: under \"The School Network and the VPN\".",
                    "mk": "VPN-от е меѓу уредот и јавната мрежа. Каде се наоѓа: под „Училишната мрежа и VPN“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet të kontrolloni para se të vendosni se si do të lidhet fëmija me rrënojinë e shkollës?",
                    "en": "What should you check before deciding how the child will connect to the school network?",
                    "mk": "Што треба да проверите пред да одлучите како ќе се поврзува дететото со мрежата на училиштето?",
                },
                "scenario_md": {
                    "sq": "Fëmija 14 vjeç ka një tablet personal dhe do të punojë me detyra në shtëpi. Ju duhet të vendosni një rregull të qartë për lidhjen me rrënojinë.",
                    "en": "A fourteen-year-old has a personal tablet and will do homework at home. You need to set a clear rule for connecting to the network.",
                    "mk": "Четиринаесетгодишно дете има личен таблет и ќе прави домашни во домот. Треба да поставите јасно правило за поврзување со мрежата.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Nëse VPN-ja dhe filtrat mbulojnë edhe pajisjet personale, apo duhet përdorur vetëm pajisja e shkollës",
                            "en": "Whether the VPN and filters also cover personal devices, or only the school device should be used",
                            "mk": "Дали VPN-от и филтрите ги покриваат и личните уреди, или треба да се користи само училишниот уред",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sa ngjyra ka ikona e rrënojisë në ekran",
                            "en": "How many colours the network icon has on the screen",
                            "mk": "Колку бои има иконата на мрежата на екранот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "A janë rregullat e familjes të njëjtë me ato të shkollës",
                            "en": "Whether the family rules are identical to the school rules",
                            "mk": "Дали семејните правила се идентични со оние на училиштето",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Duhet njohur kush mbulohet nga mbrojtja e shkollës. Ku gjendet: te \"Rrënojia e shkollës dhe VPN-ja\".",
                    "en": "You must know who is covered by the school protection. Find this: under \"The School Network and the VPN\".",
                    "mk": "Треба да се знае кој е опфатен со заштитата на училиштето. Каде се наоѓа: под „Училишната мрежа и VPN“.",
                },
            },
        ],
    },
    {
        "slug": "mesuesi-dhe-rregullat-e-klases",
        "index": 2,
        "duration_min": 7,
        "title": {
            "sq": "Mësuesi dhe rregullat e klasës",
            "en": "The Teacher and the Class Rules",
            "mk": "Наставникот и правилата во одделението",
        },
        "objectives": {
            "sq": [
                "Të kuptoni pse rregullat e klasës janë të ndryshme nga ato të shtëpisë",
                "Të diskutoni rregullin e telefonit në orë pa e kthyer mësuesin në kontrollues",
                "Të përgatitni pyetje konkrete për takimin me mësuesin",
            ],
            "en": [
                "Understand why class rules differ from the rules at home",
                "Discuss the phone rule in class without turning the teacher into a controller",
                "Prepare concrete questions for the meeting with the teacher",
            ],
            "mk": [
                "Да разберете зошто правилата во одделението се различни од оние дома",
                "Да го разговарате правилото за телефон во час без наставникот да го претворите во контролор",
                "Да подготвите конкретни прашања за состанокот со наставникот",
            ],
        },
        "body_md": {
            "sq": "## Rregullat e klasës dhe rregullat e shtëpisë\n\nNë shtëpi vendosni ju. Në klasë vendos mësuesi, por me rregull që nxënësit e dinë: telefoni në kuti, jo në klasë; ndërrimi i faqes bëhet vetëm me leje; nëse ndodh diçka në internet, nuk u thuhet shokëve për të qëlluar. Kur fëmija vjen me një histori nga klasa, mos e kundërto menjëherë rregullin e shkollës. Pyetni: \"Çfarë tha mësuesja që mund të bëhet me telefonin?\" Kështu mësuesi shihet si i besuar, jo si kundërshtar i prindit.\n\n## Si e shpjegon mësuesi pa frikësuese\n\nMësuesit e mirë nuk përdorin kërcënime si \"do ta heq telefonin përgjithmonë\". Përdorin arsye që fëmija i kupton: \"Telefoni e shpërqendron vëmendjen, prandaj mbahet jashtë gjatë orës.\" Nëse mësuesi e shpjegon kështu, mos e minoni me \"nuk ka të drejtë\", por përkraheni. Fëmija mëson se rregulli vjen nga një arsye, jo nga zëri i të rriturit.\n\n## Pyetjet për takimin me mësuesin\n\nNë takim kërkoni përgjigje konkrete: sa orë në ditë përdoret telefoni në klasë, çfarë bëhet me filtrin e internetit në pajisjet e shkollës, a ka raste kur fëmijët mund ta përdorin telefonin dhe si njoftohen prindët për një rast problematik. Pyetni edhe: \"Me cilin kanal zyrtar mund të lidhem jashtë orarit?\" Kjo pyetje kursen shumë stres të mëvonshëm.\n\n## Shembull praktik\n\nFëmija 11 vjeç vjen i dëshënguruar: \"Mësuesja i tha çdo ditë se telefoni është ndalesh.\" Në vend që të thoni \"të kërkoj leje\", pyetni: \"A e kuptove pse e tha?\" Nëse fëmija thatë \"sepse na pengon të mësojmë\", atëherë rregulli ka arsye dhe fëmija e pranon. Nëse jo, bashkë me mësuesen gjeni një shembull që i përshtatet moshës së tij.",
            "en": "## Class Rules and Home Rules\n\nAt home you decide. In the classroom the teacher decides, but with rules the students know: phone in the bag, not on the desk; page changes only with permission; if something happens online it is not repeated to classmates for laughs. When the child comes home with a story from class, do not contradict the school rule straight away. Ask: \"What did the teacher say about the phone?\" That way the teacher is seen as someone to trust, not as an opponent of the parent.\n\n## How the Teacher Explains Without Scaring\n\nGood teachers do not use threats like \"I will take the phone away for good\". They give reasons the child understands: \"Phones break attention, so they stay out during the lesson.\" If the teacher explains it that way, do not undermine it with \"she has no right\", support it instead. The child learns that a rule comes from a reason, not from an adult's raised voice.\n\n## Questions for the Meeting with the Teacher\n\nAt the meeting ask for concrete answers: how many hours a day phones are used in class, what happens with the internet filter on the school devices, whether there are moments when children may use their phone, and how parents are notified about a problematic case. Ask also: \"Which official channel can I use outside school hours?\" That one question saves a lot of later stress.\n\n## A Practical Example\n\nAn eleven-year-old comes home upset: \"The teacher says every day that phones are forbidden.\" Instead of saying \"I will ask for permission\", ask: \"Did you understand why she said it?\" If the child answers \"because they stop us learning\", the rule has a reason and the child accepts it. If not, find together with the teacher an example that fits the child's age.",
            "mk": "## Правилата во одделението и правилата дома\n\nДома решавате вие. Во одделението решава наставникот, но со правила што учениците ги знаат: телефонот во ранец, не на маса; менувањето на страници само со дозвола; ако се случи нешто на интернет, тоа не се раскажува на соучениците за потсмевање. Кога дететото доаѓа дома со приказно од часот, веднаш не противречете на правилото на училиштето. Прашајте: „Што рече наставничката за телефонот?“ Така наставникот се гледа како доверлив, а не како противник на родителот.\n\n## Како наставникот го објаснува без страв\n\nДобрите наставници не користат закани како „ќе го одземам телефонот засекогаш“. Даваат причини што дететото ги разбира: „Телефоните ја растат вниманието, затоа остануваат надвор за време на часот.“ Ако наставникот го објаснува тоа, не го поткопувајте со „нема право“, напротив, поддржете го. Дететото учи дека правилото доаѓа од причина, а не од повишен глас на возрасниот.\n\n## Прашања за состанокот со наставникот\n\nНа состанокот барајте конкретни одговори: колку часа дневно се користи телефонот во одделението, што се случува со филтерот на интернетот на училишните уреди, дали има случаи кога децата можат да го користат телефонот и како се известуваат родителите за проблематичен случај. Прашајте и: „По кој официјален канал можам да се поврзам надвор од работното време?“ Ова едно прашање штети многу подоцнешен стрес.\n\n## Практичен пример\n\nЕдинаесетгодишно дете доаѓа дома загрижено: „Наставничката секој ден вели дека телефоните се забранети.“ Наместо да кажете „ќе побарам дозвола“, прашајте: „Разбра ли зошто го рече?“ Ако дететото одговори „затоа што нè заглушуваат“, правилото има причина и дететото го прифаќа. Ако не, заедно со наставничката најдете пример што му одговара на возраста.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet bërë kur fëmija vjen i dëshënguruar nga rregulli i telefonit në klasë?",
                    "en": "What should you do when the child comes home upset about the phone rule in class?",
                    "mk": "Што треба да направите кога дететото доаѓа дома загрижено поради правилото за телефон во одделението?",
                },
                "scenario_md": {
                    "sq": "Fëmija 12 vjeç thotë: \"Mësuesja na i mori telefonin sot në orë.\" Në mendje keni se mësuesja s'e ka të drejtë, sepse në klasë mund të përdoret për detyra.",
                    "en": "A twelve-year-old says: \"The teacher took our phones today in class.\" In your head you think the teacher is wrong, because phones can be used for tasks.",
                    "mk": "Дванаесетгодишно дете вели: „Наставничката ни ги зеде телефоните денес на часот.“ Во мислите мислите дека наставничката не е во право, бидејќи во одделението може да се користи за задачи.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të pyesni çfarë tha mësuesja dhe pse, para se të kundërtoni rregullin",
                            "en": "Ask what the teacher said and why, before you contradict the rule",
                            "mk": "Да прашате што речела наставничката и зошто, пред да го противречите правилото",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të shkoni te shkolla të ankoheni menjëherë",
                            "en": "Go to the school to complain straight away",
                            "mk": "Веднаш да одите во училиштето да се пожалите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i thoni se mësuesja ka plotë të drejtë dhe se telefoni duhet ndërprerë",
                            "en": "Tell the child the teacher is right and phones should stop",
                            "mk": "Да му кажете дека наставничката има целосно право и телефонот треба да престане",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të merrni telefonin e fëmijës për një javë",
                            "en": "Take the child's phone away for a week",
                            "mk": "Да му го земете телефонот за една недела",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pyetja e qetë merr kuptimin e rregullit para gjykimit. Ku gjendet: te \"Rregullat e klasës dhe rregullat e shtëpisë\".",
                    "en": "A calm question gets the meaning of the rule before any judgement. Find this: under \"Class Rules and Home Rules\".",
                    "mk": "Спокојно прашање го добива значењето на правилото пред секоја процена. Каде се наоѓа: под „Правилата во одделението и правилата дома“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat pyetje janë konkrete për takimin me mësuesen?",
                    "en": "Which questions are concrete for the meeting with the teacher?",
                    "mk": "Кои прашања се конкретни за состанокот со наставничката?",
                },
                "scenario_md": {
                    "sq": "Ju keni takim me mësuesen e fëmijës 11 vjeç. Doni një ide të qartë se si funksionon telefoni në orë dhe si mund të njoftoheni në rast problematik.",
                    "en": "You have a meeting with the eleven-year-old's teacher. You want a clear picture of how the phone works in class and how you can be notified in a problematic case.",
                    "mk": "Имате состанок со наставничката на единаесетгодишното дете. Сакате јасна слика како функционира телефонот на часот и како можете да бидете известени во проблематичен случај.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sa orë në ditë përdoret telefoni në klasë",
                            "en": "How many hours a day phones are used in class",
                            "mk": "Колку часа дневно се користи телефонот во одделението",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Çfarë bëhet me filtrin e internetit në pajisjet e shkollës",
                            "en": "What happens with the internet filter on the school devices",
                            "mk": "Што се случува со филтерот на интернетот на училишните уреди",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Me cilin kanal zyrtar mund të lidheni jashtë orarit",
                            "en": "Which official channel you can use outside school hours",
                            "mk": "По кој официјален канал можете да се поврзете надвор од работното време",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sa shokë ka fëmija juaj në klasë",
                            "en": "How many friends the child has in class",
                            "mk": "Колку пријатели има вашето дете во одделението",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pyetjet mbi orarin, filtrin dhe kanalin zyrtar ndihmojnë. Ku gjendet: te \"Pyetjet për takimin me mësuesin\".",
                    "en": "Questions about timing, filtering and the official channel help. Find this: under \"Questions for the Meeting with the Teacher\".",
                    "mk": "Прашањата за времето, филтерот и официјалниот канал помагаат. Каде се наоѓа: под „Прашања за состанокот со наставникот“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Si do të reagoni ndaj arsyes që jep mësuesi?",
                    "en": "How do you react to the reason the teacher gives?",
                    "mk": "Како реагирате на причината што ја дава наставничката?",
                },
                "scenario_md": {
                    "sq": "Mësuesja ju shpjegon: \"Telefoni e shpërqendron vëmendjen, prandaj mbahet jashtë gjatë orës.\" Fëmija juaj dëgjon dhe nuk thotë asgjë.",
                    "en": "The teacher explains: \"Phones break attention, so they stay out during the lesson.\" Your child listens and says nothing.",
                    "mk": "Наставничката објаснува: „Телефонот ја растат вниманието, затоа останува надвор за време на часот.“ Вашето дете слуша и не вели ништо.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të përkraheni arsyen dhe të mos e minoni mësuesen me \"nuk ka të drejtë\"",
                            "en": "Support the reason and do not undermine the teacher with \"she has no right\"",
                            "mk": "Да ја поддржите причината и да не ја поткопувате наставничката со „нема право“",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të thoni se edhe ju e mbani telefonin gjatë punës",
                            "en": "Say that you also keep your phone during work",
                            "mk": "Да кажете дека и вие го држите телефонот за време на работа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkoni nga fëmija të mos dalë më në klasë",
                            "en": "Ask the child never to come out of class again",
                            "mk": "Да побарате од дететото повеќе да не излегува од часот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'ia thoni mësueses se rregulli është i padrejtë",
                            "en": "Tell the teacher that the rule is unfair",
                            "mk": "Да ѝ кажете на наставничката дека правилото е нефер",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Arsye e qartë nënkuptohet nga fëmija dhe mbrohet nga prindi. Ku gjendet: te \"Si e shpjegon mësuesi pa frikësuese\".",
                    "en": "A clear reason is understood by the child and supported by the parent. Find this: under \"How the Teacher Explains Without Scaring\".",
                    "mk": "Јасна причина ја разбира дететото и ја поддржува родителот. Каде се наоѓа: под „Како наставникот го објаснува без страв“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Nëse rregulli i shkollës nuk ju përshtatet, prindi duhet ta ndryshojë menjëherë me mësuesen.",
                    "en": "If the school rule does not suit you, the parent must change it with the teacher straight away.",
                    "mk": "Ако правилото на училиштето не ви одговара, родителот мора веднаш да го смени со наставничката.",
                },
                "scenario_md": {
                    "sq": "Mendoni se telefoni gjatë orës pengon mësimin dhe doni ta ndërroni. Por nuk keni kohë të takoheni dhe mësuesja ka qenë e qetë me fëmijën tuaj.",
                    "en": "You think the phone in class slows learning and you want it changed. But you have no time to meet and the teacher has been fair with your child.",
                    "mk": "Мислите дека телефонот за време на часот ја попречува учењето и сакате да го смените. Но немате време за состанок и наставничката била рамнотежна со вашето дете.",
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
                    "sq": "Rregulli i shkollës nuk ndryshohet me një mesazh. Ku gjendet: te \"Rregullat e klasës dhe rregullat e shtëpisë\".",
                    "en": "A school rule does not change with one message. Find this: under \"Class Rules and Home Rules\".",
                    "mk": "Правилото на училиштето не се менува со една порака. Каде се наоѓа: под „Правилата во одделението и правилата дома“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse është e rëndësishme që fëmija ta shohë mësuesin si të besuar dhe jo si kundërshtar të prindit?",
                    "en": "Why is it important that the child sees the teacher as trusted and not as an opponent of the parent?",
                    "mk": "Зошто е важно дететото да го гледа наставникот како доверлив, а не како противник на родителот?",
                },
                "scenario_md": {
                    "sq": "Fëmija 13 vjeç pyet: \"Mësuesja ma ka hequr telefonin, ti dot nuk ma ke hequr.\" Ai po krahason dy të rriturit.",
                    "en": "A thirteen-year-old asks: \"The teacher took my phone away and you never do.\" They are comparing two adults.",
                    "mk": "Тринаесетгодишно дете прашува: „Наставничката ми го зеде телефонот, а ти никогаш.“ Тој ги споредува два возрасни.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse fëmija i dëgjon dy udhëheqës dhe ndjek atë që e bind më pak",
                            "en": "Because the child hears two adults and follows the one they trust less",
                            "mk": "Бидејќи дететото слуша два возрасни и го следи оној на кој помалку му се доверува",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse mësuesi ka më shumë përvojë me fëmijë",
                            "en": "Because the teacher has more experience with children",
                            "mk": "Бидејќи наставникот има повеќе искуство со деца",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse mësuesi ka të drejtë ta heqë telefonin",
                            "en": "Because the teacher has the right to take the phone away",
                            "mk": "Бидејќи наставникот има право да го земе телефонот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Dy burimet e autoritetit duhet të përputhen mes tyre. Ku gjendet: te \"Rregullat e klasës dhe rregullat e shtëpisë\".",
                    "en": "The two sources of authority have to agree with each other. Find this: under \"Class Rules and Home Rules\".",
                    "mk": "Двата извори на авторитет треба да се согласуваат меѓусебно. Каде се наоѓа: под „Правилата во одделението и правилата дома“.",
                },
            },
        ],
    },
    {
        "slug": "komunikimi-dhe-incidentet-ne-shkolle",
        "index": 3,
        "duration_min": 7,
        "title": {
            "sq": "Komunikimi dhe incidentet në shkollë",
            "en": "Communication and Incidents at School",
            "mk": "Комуникација и инциденти во училиштето",
        },
        "objectives": {
            "sq": [
                "Të përdorni kanalin zyrtar për takime me mësuesin dhe të ruani prova",
                "Të veproni brenda orarit të shkollës kur përhapet një mesazh në grupin e klasës",
                "Të ndarë përgjegjësinë e përbashkët midis familjes dhe shkollës",
            ],
            "en": [
                "Use the official channel to talk to the teacher and keep evidence",
                "Act within school hours when a message spreads in the class group",
                "Share the responsibility between the family and the school",
            ],
            "mk": [
                "Да го користите официјалниот канал за разговори со наставникот и да чувате докази",
                "Да дејствувате во работното време кога порака се шири во групниот разговор на одделението",
                "Да ја споделите одговорноста меѓу семејството и училиштето",
            ],
        },
        "body_md": {
            "sq": "## Kush lajmërohet dhe si\n\nÇdo shkollë ka një kanal zyrtar: faqe elektronike, grup për prindërit, numër telefoni të sekretariatit ose takim të rregullt me mësuesen. Për gjëra që kërkojnë veprim, përdorni këtë kanal dhe kërkoni përgjigje të shkruar, që të mbetet shënim. Nuk është e nevojshme të filloni nga grupi i klasës, ku mesazhet shkojnë shumë herë dhe njerëzit reagojnë me emocione.\n\n## Kur lajmëroheni menjëherë\n\nNjoftoni mësuesen ose administratorin menjëherë nëse fëmija ka qenë i frikësuar, nëse mesazhi përmban foto ose emra, nëse dikush kërkon të takohet jashtë, ose nëse ndodhi gjë reale jashtë internetit. Mos prisni takimin e javës tjetër.\n\n## Mesazhi që përhapet në grupin e klasës\n\nNëse një mesazh qytetër ose i turpshëm del në grupin e klasës, vepro brenda orarit të shkollës: njoftoni mësuesen, ruajni një screenshot me emrin e grupit dhe orën, dhe mos e përsëriteni mesazhin për miqtë. Mësuesja e ndalon qëdaljen, prindët mund të kërkojnë heqje nga administratori i platformës.\n\n## Shënimi që ruan të dhënat\n\nMbani një shënim të shkurtër me datë, kohë, çfarë ndodhi, kush ishte i njoftuar dhe çfarë u bë. Ky shënim nuk është për të ngritur çështje, por për të parë modelin: nëse problemet përsëriten, mësuesja dhe administratori kanë material për të vepruar.\n\n## Përgjegjësia e përbashkët\n\nAsnjëra palë nuk e mban vetëm përgjegjësinë. Familia mëson rregullat dhe dëgjon fëmijën; shkolla mban rrënojën e sigurt dhe reagues; të dyja bashkë përcaktojnë kufijtë. Marrëveshja e qartë e shkruar, si \"njoftim për çdo rast problematik brenda ditës\", i mbron të dyja palët.",
            "en": "## Who to Contact and How\n\nEvery school has an official channel: a web page, a parents' group, a phone number at the office or a regular meeting with the teacher. For things that need action, use that channel and ask for a written answer, so a record is kept. There is no need to start in the class group, where messages travel many times over and people react with emotions.\n\n## When to Notify Straight Away\n\nNotify the teacher or the administrator immediately if the child has been frightened, if a message contains photos or names, if someone asks to meet outside school, or if something real happened beyond the internet. Do not wait for next week's meeting.\n\n## A Message Spreading in the Class Group\n\nIf an unkind or embarrassing message appears in the class group, act within school hours: inform the teacher, keep a screenshot with the name of the group and the time, and do not repeat the message to friends. The teacher can stop the spread, and parents can ask the platform administrator to remove the content.\n\n## The Note That Keeps the Record\n\nKeep a short note with the date, the time, what happened, who was informed and what was done. This note is not about building a case; it is about spotting the pattern: if problems repeat, the teacher and the administrator have material to act on.\n\n## Shared Responsibility\n\nNeither side carries the responsibility alone. The family teaches the rules and listens to the child; the school keeps a safe and working network; both set the limits together. A clear written agreement, such as \"notice for every problematic case within the same day\", protects both sides.",
            "mk": "## Кому сејавувате и како\n\nСекој училиште има официјален канал: веб страница, група за родители, телефонски број во канцеларијата или редовен состанок со наставникот. За работи што бараат дејствие, корист го тој канал и барајте писмен одговор, за да остане запис. Нема потреба да почнете од групниот разговор на одделението, каде пораките патуваат многу пати и луѓето реагираат со емоции.\n\n## Кога да се известите веднаш\n\nИзвестете ги наставничката или администраторот веднаш ако дететото било исплашено, ако пораката содржи фотографии или име, ако некој побара средба надвор од училиштето, или ако се случило нешто вистинско надвор од интернетот. Не чекајте состанок во следната недела.\n\n## Порака што се шири во групниот разговор\n\nАко во групниот разговор на одделението се појави непристојна или срамна порака, дејствувајте во работното време: известете ја наставничката, чувајте слика од екран со името на групата и времето, и не ја повторувайте пораката на пријателите. Наставничката може да ја запре ширењето, а родителите можат да побараат отстранување од администраторот на платформата.\n\n## Белешката што го чува записот\n\nВодете кратка белешка со датумот, времето, што се случило, кој беше известен и што беше направено. Таа белешка не е за да се полага обвинение, туку за да се забележи моделот: ако проблемите се повторуваат, наставничката и администраторот имаат материјал за дејствување.\n\n## Заедничка одговорност\n\nНиту една страна не ја носи самата одговорноста. Семејството ги учи правилата и го слуша дететото; училиштето одржува безбедна и исправна мрежа; двете заедно ги одредуваат границите. Јасна писмена спогодба, како „известување за секој проблематичен случај во истиот ден“, ги штити двете страни.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Për çfarë përdorni kanalin zyrtar të shkollës?",
                    "en": "What do you use the school's official channel for?",
                    "mk": "За што го користите официјалниот канал на училиштето?",
                },
                "scenario_md": {
                    "sq": "Mund të shkruani në grupin e prindërit, të telefonnoni sekretariatin ose të takoheni me mësuesen. Doni të zgjidhni atë që lë shënim të qartë.",
                    "en": "You can write in the parents' group, call the office or meet the teacher. You want the option that leaves a clear record.",
                    "mk": "Можете да пишувате во групата на родители, да се јавите во канцеларијата или да се сретнете со наставничката. Сакате опцијата што остава јасен запис.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Për gjëra që kërkojnë veprim, duke kërkuar përgjigje të shkruar që të mbetet shënim",
                            "en": "For things that need action, asking for a written answer so a record is kept",
                            "mk": "За работи што бараат дејствие, со барање на писмен одговор за да остане запис",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Për të shpërndarë lajme që duhen të gjithë pa asnjë kontroll",
                            "en": "To spread news everyone needs without any check",
                            "mk": "За ширење на вести што ги требаат сите без никаква проверка",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Për të diskutuar çështje private me prindë të tjerë",
                            "en": "To discuss private matters with other parents",
                            "mk": "За дискусија на приватни работи со други родители",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Për të marrë detyrat e fëmijës në vend të tij",
                            "en": "To collect the child's homework in their place",
                            "mk": "За преземање на домашното на дететото наместо него",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kanali zyrtar krijon shënim të verifikueshëm. Ku gjendet: te \"Kush lajmërohet dhe si\".",
                    "en": "The official channel creates a verifiable record. Find this: under \"Who to Contact and How\".",
                    "mk": "Официјалниот канал создава проверлив запис. Каде се наоѓа: под „Кому сејавувате и како“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Kur duhet njoftuar menjëherë mësuesen ose administratorin?",
                    "en": "When should the teacher or the administrator be notified straight away?",
                    "mk": "Кога треба веднаш да се известат наставничката или администраторот?",
                },
                "scenario_md": {
                    "sq": "Fëmija juaj ka qenë i qetë gjatë gjithë javës dhe nuk ka dashur të flasë për shkollën. Sot vjen dhe thotë se diçka ka ndodhur.",
                    "en": "Your child has been quiet all week and did not want to talk about school. Today they come home and say something happened.",
                    "mk": "Вашето детето е било тивко целата недела и не сакало да зборува за училиштето. Денес доаѓа дома и вели дека се случило нешто.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Fëmija ka qenë i frikësuar ose i ankëshëm pas ndoshta një mesazhi",
                            "en": "The child has been scared or upset after possibly a message",
                            "mk": "Дететото било исплашено или загрижено поради веројатна порака",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Mesazhi përmban foto, emra ose kërcënime",
                            "en": "The message contains photos, names or threats",
                            "mk": "Пораката содржи фотографии, име или закани",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Dikush kërkon të takohet me fëmijën jashtë shkollës",
                            "en": "Someone asks to meet the child outside school",
                            "mk": "Некој побара средба со дететото надвор од училиштето",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Fëmija nuk bie dakord me shokun për rezultatin e një loje",
                            "en": "The child disagrees with a friend about the result of a game",
                            "mk": "Дететото не се согласува со пријателот за резултатот од една игра",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Rreziqet reale kërkojnë njoftim të menjëhershëm. Ku gjendet: te \"Kur lajmëroheni menjëherë\".",
                    "en": "Real risks need an immediate notification. Find this: under \"When to Notify Straight Away\".",
                    "mk": "Реалните ризици бараат итно известување. Каде се наоѓа: под „Кога да се известите веднаш“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë bëni ju brenda orarit të shkollës?",
                    "en": "What do you do within school hours?",
                    "mk": "Што правите во работното време на училиштето?",
                },
                "scenario_md": {
                    "sq": "Në grupin e klasës është shpërndarë një mesazh qytetër për një nxënës. Fëmija juaj e ka parë dhe nuk e ka përsëritur. Nëna e nxënësit sapo ju ka thirrur në grup.",
                    "en": "An unkind message about a student has been shared in the class group. Your child saw it and did not repeat it. The student's mother has just called you in the group.",
                    "mk": "Во групниот разговор на одделението е ширена непристојна порака за еден ученик. Вашето детето ја видело и не ја повторило. Мајката на ученикот веднаш ве повикала во групата.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'iu përgjigjeni menjëherë në grup se mesazhi është i gabuar",
                            "en": "Reply in the group straight away that the message is wrong",
                            "mk": "Веднаш да ѝ одговорите во групата дека пораката е погрешна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të njoftoni mësuesen, të ruajni provën me orën dhe të mos e përsëritni mesazhin",
                            "en": "Inform the teacher, keep the evidence with the time and do not repeat the message",
                            "mk": "Да ја известите наставничката, да го чувате доказот со времето и да не ја повторувате пораката",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të kërkoni nga të gjitha nënatë ta ndërtojnë një grup tjetër",
                            "en": "Ask all the mothers to build another group",
                            "mk": "Да побарате од сите мајки да изградат друга група",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të prisni deri në mbledhjen e prindërve",
                            "en": "Wait until the parents' meeting",
                            "mk": "Да почекате до собранието на родители",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Veprim i shpejtë brenda orarit dhe provë e ruajtur. Ku gjendet: te \"Mesazhi që përhapet në grupin e klasës\".",
                    "en": "Quick action within school hours and saved evidence. Find this: under \"A Message Spreading in the Class Group\".",
                    "mk": "Брзо дејствување во работното време и зачуван доказ. Каде се наоѓа: под „Порака што се шири во групниот разговор“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një shënim i shkurtër me datën, kohën, çfarë ndodhi dhe kush u njoftua është i dobishëm edhe për të ndjekur modelin e problemeve.",
                    "en": "A short note with the date, time, what happened and who was notified is useful for spotting a pattern of problems.",
                    "mk": "Кратка белешка со датумот, времето, што се случило и кој беше известен е корисна за забележување на моделот на проблемите.",
                },
                "scenario_md": {
                    "sq": "Mbani një fletore ku shënoni çdo rast që ka pasur vend në shkollë. Pas një viti e shihni modelin: gjithmonë e njëjtë orë, e njëjtë klasë, e njëjtë lloj mesazhi.",
                    "en": "You keep a notebook where you note every incident at school. After a year you see the pattern: always the same time, the same class, the same kind of message.",
                    "mk": "Водите тетрашка во која ги бележите сите настани во училиштето. По една година го гледате моделот: секогаш исто време, исто одделение, ист вид порака.",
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
                    "sq": "Shënimi tregon modelin që mund të trajtohet. Ku gjendet: te \"Shënimi që ruan të dhënat\".",
                    "en": "The note reveals the pattern that can be acted on. Find this: under \"The Note That Keeps the Record\".",
                    "mk": "Белешката го открива моделот врз по кој може да се дејствува. Каде се наоѓа: под „Белешката што го чува записот“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Kush mban përgjegjësinë kryesore kur mesazhi përhapet në grupin e klasës?",
                    "en": "Who carries the main responsibility when a message spreads in the class group?",
                    "mk": "Кој носи главната одговорност кога порака се шири во групниот разговор на одделението?",
                },
                "scenario_md": {
                    "sq": "Pas një incidenti, prindi thotë \"përgjegjësia është e shkollës\" dhe mësuesja thotë \"përgjegjësia është e prindit\". Fëmija mbetet pa orientim.",
                    "en": "After an incident the parent says \"the school is responsible\" and the teacher says \"the parent is responsible\". The child is left without guidance.",
                    "mk": "По еден инцидент родителот вели „одговорноста е на училиштето“, а наставничката вели „одговорноста е на родителот“. Дететото останува без ориентација.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të dyja palët, me një marrëveshje të qartë për njoftim dhe veprim",
                            "en": "Both sides, with a clear agreement on notification and action",
                            "mk": "Двете страни, со јасен договор за известување и дејствување",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Vetëm shkolla, sepse ka pajisjet dhe rrënojinë",
                            "en": "Only the school, because it has the devices and the network",
                            "mk": "Само училиштето, бидејќи ги има уредите и мрежата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Vetëm prindi, sepse ka vendosur rregullat e familjes",
                            "en": "Only the parent, because the family rules were set at home",
                            "mk": "Само родителот, бидејќи ги поставил семејните правила",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Vetëm fëmija, sepse mban telefonin",
                            "en": "Only the child, because they hold the phone",
                            "mk": "Само дететото, бидејќи го држи телефонот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Përgjegjësia ndahet mes familjes dhe shkollës. Ku gjendet: te \"Përgjegjësia e përbashkët\".",
                    "en": "Responsibility is shared between the family and the school. Find this: under \"Shared Responsibility\".",
                    "mk": "Одговорноста е споделена меѓу семејството и училиштето. Каде се наоѓа: под „Заедничка одговорност“.",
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
            "sq": "Fëmija juaj 12 vjeç thotë se një shok i kërkoi numrin e telefonit për t'i dërguar mesazhe në një aplikacion që nuk e njeh. Cili është hap i parë?",
            "en": "Your twelve-year-old says a friend asked for their phone number to send messages in an app they do not know. What is the first step?",
            "mk": "Вашето дванаесетгодишно дете вели дека пријател побарал неговиот телефонски број за да му испраќа пораки во апликација што не ја знае. Кој е првиот чекор?",
        },
        "scenario_md": {
            "sq": "Fëmija nuk është i frikësuar, thjesht i kënaqur nga kontakti i ri. Ju duhet të kuptoni çfarë është aplikacioni dhe çfarë u ndodh kontakteve të fëmijës.",
            "en": "The child is not scared, just glad about the new contact. You need to find out what the app is and what happened to the child's contacts.",
            "mk": "Дететото не е исплашено, само задоволно од новиот контакт. Треба да откриете што е апликацијата и што им се случи на контактите на дететото.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të dëgjojnë fëmijën dhe të kontrollojnë bashkë cilat aplikacione ka të instaluar",
                    "en": "Listen to the child and check together which apps are installed",
                    "mk": "Да го слушате дететото и заедно да проверите кои апликации се инсталирани",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "T'i merrni telefonin menjëherë dhe ta bllokoni atë personin",
                    "en": "Take the phone immediately and block that person",
                    "mk": "Веднаш да му го земете телефонот и да го блокирате тој човек",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të thoni se tani nuk lejohet të japë numër askujt",
                    "en": "Tell the child that they are not allowed to give their number to anyone now",
                    "mk": "Да му кажете дека сега не смее да му дава број на никој",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të njoftoni menjëherë shkollën që të paralajmërojë nxënësin",
                    "en": "Notify the school immediately so they warn the student",
                    "mk": "Веднаш да ја известите училиштето да го предупреди ученикот",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Diagnoza vjen para ndjekjes së shpejtë, me kontroll të aplikacioneve. Ku gjendet: te \"Kontrolli i prindit te pajisja personale\".",
            "en": "Diagnosis comes before fast action, with a check of the apps. Find this: under \"Parental Controls on the Personal Device\".",
            "mk": "Дијагнозата доаѓа пред брзата реакција, со проверка на апликациите. Каде се наоѓа: под „Родителска контрола на личниот уред“.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cilat janë përgjegjësitë e qarta të familjes në marrëdhënien me shkollën?",
            "en": "Which are the clear responsibilities of the family in its relationship with the school?",
            "mk": "Кои се јасните одговорности на семејството во односот со училиштето?",
        },
        "scenario_md": {
            "sq": "Në fillim të vitit shkollor familja duhet të dakordësojë me shkollën si do të veprojnë në rastet problematike. Disa përgjegjësi janë të qarta, disa i takojnë vetëm shkollës.",
            "en": "At the start of the school year the family has to agree with the school how to act in problematic cases. Some responsibilities are clear, others belong to the school alone.",
            "mk": "На почетокот на учебната година семејството треба да се договори со училиштето како ќе постапуваат во проблематични случаи. Некои одговорности се јасни, а други им припаѓаат само на училиштето.",
        },
        "options": [
            {
                "label": {
                    "sq": "T'i mësojë fëmijës rregullat dhe ta dëgjojë atë",
                    "en": "To teach the child the rules and to listen to them",
                    "mk": "Да го учи дететото правилата и да го слуша",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të ruajë shënime për takimet dhe vendimet me mësuesen",
                    "en": "To keep notes of the meetings and decisions with the teacher",
                    "mk": "Да чува белешки за состанците и одлуките со наставникот",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të njoftërë menjëherë rastet problematike në kanalin zyrtar",
                    "en": "To notify problematic cases immediately through the official channel",
                    "mk": "Да ги известува веднаш проблематичните случаи преку официјалниот канал",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të vendosë vetë rregullat e klasës pa u përballuar me mësuesen",
                    "en": "To set the class rules on their own without facing the teacher",
                    "mk": "Да ги постави сам правилата во одделението без да се соочи со наставникот",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Familia mëson, dëgjon, ruan shënime dhe njofton në kohë. Ku gjendet: te \"Përgjegjësia e përbashkët\".",
            "en": "The family teaches, listens, keeps notes and notifies in time. Find this: under \"Shared Responsibility\".",
            "mk": "Семејството учи, слуша, чува белешки и навреме известува. Каде се наоѓа: под „Заедничка одговорност“.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Si do të vepronit ju në këtë rast?",
            "en": "How would you act in this case?",
            "mk": "Како би постапиле во овој случај?",
        },
        "scenario_md": {
            "sq": "Në një grup prindërash qarkulon një mesazh i dërguar nga një nxënës jashtë orarit. Ju nuk e keni parë vetë, por ju është thënë për të. Nëna e nxënësit ju kërkon të ndërhyni tani.",
            "en": "In a group of parents a message sent by a student outside school hours is circulating. You have not seen it yourself, but you have been told about it. The student's mother asks you to step in now.",
            "mk": "Во група на родители се врти порака испратена од ученик надвор од работното време. Вие не сте ја виделе, но веќе ви се кажало. Мајката на ученикот бара да интервенирате веднаш.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të përhapeni mesazhin edhe ju në grup për ta bërë të ditur",
                    "en": "To spread the message further in the group so everyone knows",
                    "mk": "Да ја ширите пораката и вие во групата за сите да знаат",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kontrolloni faktet në kanalin zyrtar dhe të njoftoni vetëm nëse ka shqetësim real",
                    "en": "To check the facts through the official channel and to notify only if there is a real concern",
                    "mk": "Да ги проверите фактите преку официјалниот канал и да известите само ако има вистинска загриженост",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të thoni menjëherë në grup se mesazhi është i rremë",
                    "en": "To say in the group straight away that the message is false",
                    "mk": "Веднаш во групата да кажете дека пораката е неточна",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të hiqeni nga grupi për të shmangur përplasjen",
                    "en": "To leave the group in order to avoid a clash",
                    "mk": "Да ја напуштите групата за да избегнете судар",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Verifikimi dhe qetësia mbrojnë të gjithë, ndërsa përhapja e shpejtë e mesazhit e dëmton. Ku gjendet: te \"Kush lajmërohet dhe si\".",
            "en": "Verification and calm protect everyone, while spreading the message quickly harms it. Find this: under \"Who to Contact and How\".",
            "mk": "Проверката и спокојството ги штитат сите, а брзото ширење на пораката ја штети. Каде се наоѓа: под „Кому сејавувате и како“.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Nëse një mesazh është fshirë nga grupi i klasës, çështja konsiderohet e zgjidhur dhe nuk ka nevojë të mbahet shënim.",
            "en": "If a message has been deleted from the class group, the matter is considered solved and there is no need to keep a note.",
            "mk": "Ако пораката е избришана од групниот разговор на одделението, прашањето се смета за решено и нема потреба да се чува белешка.",
        },
        "scenario_md": {
            "sq": "Mesazhi hiqet nga grupi pas dy orësh, por gjithmonë shfaqet sërishu një ditë më vonë. Fëmija juaj ka qenë i shqetësuar gjithë këtë kohë.",
            "en": "The message is removed from the group after two hours, but it always reappears a day later. Your child has been upset about it all this time.",
            "mk": "Пораката се отстранува од групата по два часа, но секогаш се појавува повторно денот потоа. Вашето детето целото време било загрижено поради тоа.",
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
            "sq": "Fshirja e mesazhit nuk e ndalon përsëritjen, prandaj shënimi mbetet i nevojshëm. Ku gjendet: te \"Shënimi që ruan të dhënat\".",
            "en": "Deleting the message does not stop the repetition, so the note is still needed. Find this: under \"The Note That Keeps the Record\".",
            "mk": "Бришењето на пораката не го спречува повторувањето, па белешката останува неопходна. Каде се наоѓа: под „Белешката што го чува записот“.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Cili qëndrim është më i qëndrueshëm për një fëmijë 14 vjeç që e përdor telefonin vetëm për detyra shkollore?",
            "en": "Which approach is more sustainable for a fourteen-year-old who uses the phone only for school tasks?",
            "mk": "Кој пристап е поодржлив за четиринаесетгодишно дете што го користи телефонот само за училишни задачи?",
        },
        "scenario_md": {
            "sq": "Fëmija ka telefonin gjithnjë të ndezur dhe i përdor vetëm për detyra. Ju mendoni ta mbani gjithnjë të fikur, por ai e ka gjetur të pakuptueshme.",
            "en": "The child keeps the phone always on and uses it only for tasks. You think of keeping it switched off at all times, but they find it incomprehensible.",
            "mk": "Дететото го држи телефонот секогаш вклучен и го користи само за задачи. Вие мислите да го држите секогаш исклучен, но тоа му изгледа неразбирливо.",
        },
        "options": [
            {
                "label": {
                    "sq": "T'i shpjegoni arsyen e kufirit dhe të lërni një rast të kontrolluar përdorimi",
                    "en": "To explain the reason for the limits and to allow one controlled moment of use",
                    "mk": "Да ја објасните причината за ограничувањето и да дозволите еден контролиран момент на користење",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "T'ia heqni telefonin pa asnjë shpjegim dhe ta mbani gjithnjë te ju",
                    "en": "To take the phone away without any explanation and keep it always with you",
                    "mk": "Да му го земете телефонот без никакво објаснување и секогаш да го чувате кај себе",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të thoni se çdo kontroll është i tepërt për moshën e tij",
                    "en": "To tell the child that every control is excessive for their age",
                    "mk": "Да му кажете дека секоја контрола е прекумерна за неговата возраст",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të vendosni vetë një rregull të ri pa e diskutuar me të",
                    "en": "To set a new rule on your own without discussing it with them",
                    "mk": "Да поставите ново правило сами без да го разговарате со него",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Arsyeja dhe një rast i kontrolluar i mbajnë marrëveshjen të qëndrueshme. Ku gjendet: te \"Si e shpjegon mësuesi pa frikësuese\".",
            "en": "A reason and one controlled moment keep the agreement standing. Find this: under \"How the Teacher Explains Without Scaring\".",
            "mk": "Причината и еден контролиран момент ја одржуваат спогодбата. Каде се наоѓа: под „Како наставникот го објаснува без страв“.",
        },
    },
]
