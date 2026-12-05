"""Moduli m3-mbrojtja — Si të mbrohesh."""

LESSONS = [
    {
        "slug": "verifikimi-i-kerave",
        "index": 1,
        "duration_min": 6,
        "title": {
            "sq": "Verifikimi i kërkesave në kanale të ndryshme",
            "en": "Verifying requests across different channels",
            "mk": "Проверка на барањата преку различни канали",
        },
        "objectives": {
            "sq": [
                "Të verifikosh një kërkesë me telefon ose faqe zyrtare, jo me mesazhin që ta ka sjellë",
                "Të kontrollosh domenin e një adrese email-i duke e lexuar nga e djathta majtas",
                "Të njohesh procedurën e organizatës për kërkesat sensitive dhe ta zbatosh atë",
            ],
            "en": [
                "Verify a request by phone or official page, not through the message that carried it",
                "Check the domain of an email address by reading it from right to left",
                "Know the organisation's procedure for sensitive requests and apply it",
            ],
            "mk": [
                "Да проверите барање по телефон или преку официјалната страница, а не преку пораката што го донело",
                "Да го проверите доменот на една е-мејл адреса со читање оддесно налево",
                "Да ја знаете постапката на организацијата за чувствителни барања и да ја примените",
            ],
        },
        "body_md": {
            "sq": """## Parimi: një kanal, një kërkesë, dy burime

Askush nuk mund të zbulojë një mashtrim vetëm duke parë emailin. Mesazhi mashtrues është ndërtuar për të duker i besueshëm: emri i një kolegu, logo e kompanisë, ton i urgjent. Prandaj rregulli më i thjeshtë është ky: **çdo kërkesë e rëndësishme verifikohet në një kanal tjetër, jo në atë ku vjen mesazhi**.

Nëse dikush të dërgon email nga adresa `platë-punës@...`, ti nuk e verifikon duke iu përgjigjur në të njëjtën adresë. Kërkon numrin e tij te **lista e kontakteve të njohura** për punën, ose hap faqen zyrtare të organizatës dhe e kontrollon kërkesën atje.

## Si funksionon verifikimi në organizatë

Çdo organizatë që e merr seriozisht sigurinë ka një procedurë të shkruar për kërkesat sensitive. Nëse nuk e ke, kërkojen nga menaxheri i sigurisë ose nga ekipi i IT. Zakonisht procedura përmban këto hapa:

- **Kontrollo domenin.** Shkruaj adresën e plotë në shiritin e adresës dhe lexo domenin nga e djathta majtas. `paga-emproni.com` është domen i huaj; `paga-emproni.com.al` është domeni real. Mos u bashkëzë me shkronjën e parë.
- **Përdor numrin e njohur.** Numri i drejtpërdrejtë i kolegës ose i ekipit që kërkon ndihmë, që e ke ruajtur në telefon ose në kartelë, kurrë numri që shkruhet brenda mesazhit.
- **Kërko konfirmim verbal.** Një kërkesë për para, fjalëkalim, kod verifikimi ose të dhëna personale nuk ec vetëm me tekst.
- **Dokumento vendimin.** Shëno datën, kush e kërkoi dhe si e ke verifikuar kërkesën.

## Shembull praktik

Mësuesja të dërgon mesazh: "Për të ruajtur notat, më dërgo listën e nxënësve me emrat dhe datat e lindjes." Nuk kërkohet fjalëkalim, prandaj duket e padëmshme. Megjithatë ti e kontrollon kërkesën në sistemin e shkollës, ku shfaqet versioni zyrtar. Rezultati: kërkesa ishte e vërtetë, por çdo punonjës ndjek të njëjtën procedurë — dhe nëse nuk dëshiron, thjesht nuk e plotëson pa e verifikuar.

### Përmbledhje

- Verifikimi bëhet **në një kanal tjetër**, jo në mesazhin që e ka sjellë kërkesën.
- Kontrollo domenin **nga e djathta majtas**.
- Përdor numrin e njohur dhe kërko konfirmim verbal.
- Nëse procedura nuk ekziston, kërkojen — mbrojtja nuk është detyrë vetëm e ekipit të IT-së.
""",
            "en": """## The principle: one channel, one request, two sources

Nobody can spot a deception just by reading an email. A deceptive message is built to look trustworthy: a colleague's name, the company logo, an urgent tone. So the simplest rule is this: **every important request is verified through a different channel, not the one it arrived on.**

If someone sends you an email from `payroll-update@...`, you do not verify it by replying to the same address. You look up the person's number from the **known contact list** for work, or check the organisation's official page.

## How verification works inside an organisation

Any organisation that takes security seriously has a written procedure for sensitive requests. If you do not have one, ask the security lead or the IT team. The procedure usually includes these steps:

- **Check the domain.** Type the full address in the address bar and read the domain from right to left. `payroll-update.com` belongs to somebody else; `payroll-update.com.al` is the real one. Do not confuse the first letter.
- **Use the known number.** The direct number of the colleague or of the team asking for help, saved in your phone or on a card, never the number written inside the message.
- **Ask for verbal confirmation.** A request for money, a password, a verification code or personal data never travels by text alone.
- **Document the decision.** Note the date, who asked and how you confirmed it.

## A practical example

A teacher sends you a message: "To keep the grades, send me the list of students with their names and dates of birth." No password is requested, so it looks harmless. Even so, you check the request in the school system, where the official version appears. The result: it was genuine, but every employee follows the same procedure — and if they do not want to, they simply do not fill it in without verifying.

### Summary

- Verification happens **through another channel**, not through the message that carried the request.
- Read the domain **from right to left**.
- Use the known number and ask for verbal confirmation.
- If no procedure exists, ask for one — protecting the organisation is not the IT team's job alone.
""",
            "mk": """## Принципот: еден канал, едно барање, два извори

Никој не може да открие измамничество само гледајќи го е-мејлот. Измамничката порака е направена да изгледа доверлива: име на колега, лого на компанијата, тон на итност. Затоа најпростото правило е ова: **секоја важна барање се проверува преку друг канал, не преку каналот од каде што доаѓа пораката.**

Ако некој ти праќа порака од адреса `плате-вработени@...`, ти не ја проверуваш со одговор на истата адреса. Го бараш неговиот број во **листата на познати контакти** за работа или го отвораш официјалната страница на организацијата и та проверуваш барањето таму.

## Како функционира проверката во организацијата

Секоја организација што го зема сериозно безбедноста има пишана постапка за чувствителните барања. Ако ја немаш, побарај ја од раководителот за безбедност или од тимот за ИТ. Постапката обично ги вклучува следниве чекори:

- **Провери го доменот.** Напиши ја целата адреса во лентата за адреси и прочитај го доменот оддесно налево. `paga-emproni.com` е стран домен; `paga-emproni.com.al` е вистинскиот. Не мешај ја првата буква.
- **Користи го бројот што го знаш.** Директниот број на колегата или на тимот што бара помош, зачуван во телефонот или на картичка, а никогаш бројот запишан во пораката.
- **Барај потврда усно.** Барање за пари, лозинка, код за потврда или лични податоци никогаш не оди само преку текст.
- **Запиши ја одлуката.** Означи го датумот, кој го побарал и како си ја потврдил барањето.

## Пример од практиката

Наставницата ти пишува: „За да ги зачуваш оценките, испрати ми список со учениците, со нивните имиња и датуми на раѓање.“ Не се бара лозинка, па изгледа безобидно. Сепак, ја проверуваш барањето во училишниот систем, каде што се појавува официјалната верзија. Резултатот: барањето навистина било вистино, но секој вработен ја следи истата постапка — ако не сака, едноставно не ја пополнува без проверка.

### Заклучок

- Проверката се врши **преку друг канал**, не преку пораката што го донело барањето.
- Прочитај го доменот **оддесно налево**.
- Користи го бројот што го знаш и барај усна потврда.
- Ако постапката не постои, побарај ја — заштитата не е задача само на тимот за ИТ.
""",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Merrni email nga një kolegë që kërkon t'i dërgoni një skedar me të dhëna personale të punonjësve. Cili është hapi i parë i saktë?",
                    "en": "You receive an email from a colleague asking you to send a file with employees' personal data. What is the correct first step?",
                    "mk": "Добивате е-мејл од колега кој бара да му испратите фајл со лични податоци на вработените. Кој е првиот точен чекор?",
                },
                "scenario_md": {
                    "sq": "Mesazhi vjen nga një kolegë që zakonisht të shkruan në email, me ndarje të ngjyrës dhe logon e kompanisë.",
                    "en": "The message comes from a colleague who normally writes by email, with the company logo and a familiar signature.",
                    "mk": "Пораката доаѓа од колега кој обично пишува по е-мејл, со лого на компанијата и препознатлив потпис.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të hapë skedarin për të parë nëse përmban të dhëna reale",
                            "en": "Open the file to check whether it contains real data",
                            "mk": "Да го отворите фајлот за да проверите дали содржи вистински податоци",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të verifikojë kërkesën në një kanal tjetër, për shembull me numrin e njohur",
                            "en": "Verify the request through another channel, for example the known phone number",
                            "mk": "Да го проверите барањето преку друг канал, на пример преку познатиот телефонски број",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të përgjigjet me 'Po' dhe të kërkojë më shumë kohë",
                            "en": "Reply with 'Yes' and ask for more time",
                            "mk": "Да одговорите со „Да“ и да побарате повеќе време",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të përcjellë emailin te kolegët që të japin opinionin e tyre",
                            "en": "Forward the email to colleagues to get their opinion",
                            "mk": "Да ја препратите пораката на колегите за нивно мислење",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Verifikimi ndodhë jashtë mesazhit. Ku gjendet: te rregulli në fillim, një kanal, një kërkesë, dy burime.",
                    "en": "Verification happens outside the message. Find this: in the opening rule, one channel, one request, two sources.",
                    "mk": "Проверката се врши надвор од пораката. Каде се наоѓа: во правилото на почетокот, еден канал, едно барање, два извори.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cili janë hapat e saktë kur kontrolloni domenin e një adrese email-i?",
                    "en": "Which steps are correct when you check the domain of an email address?",
                    "mk": "Кои чекори се точни кога го проверувате доменот на една е-мејл адреса?",
                },
                "scenario_md": {
                    "sq": "Adresa që ju vjen përfunduon me `paga-emproni.com`, ndërsa faqja zyrtare e organizatës përdor `paga-emproni.com.al`.",
                    "en": "The address you received ends in `payroll-update.com`, while the official page of the organisation uses `payroll-update.com.al`.",
                    "mk": "Адресата што ја добивте завршува со `paga-emproni.com`, а официјалната страница на организацијата користи `paga-emproni.com.al`.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të lexohet domeni nga e djathta majtas",
                            "en": "Read the domain from right to left",
                            "mk": "Да се прочита доменот оддесно налево",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të shkruhet adresa e plotë në shiritin e adresës dhe të inspektohet vetë",
                            "en": "Type the full address in the address bar and inspect it yourself",
                            "mk": "Да се напише целата адреса во лентата за адреси и да се провери лично",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndahet pjesa e dytë e domenit, për shembull '.com' ndaj '.com.al'",
                            "en": "Split the second part of the domain, for example '.com' versus '.com.al'",
                            "mk": "Да се подели вториот дел од доменот, на пример „.com“ наспроти „.com.al“",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të pranohet që shenja 'https' e dëshmon se email-i është i sigurt",
                            "en": "Assume that the 'https' mark proves the email is safe",
                            "mk": "Да се претпостави дека знакот „https“ докажува дека е-мејлот е безбеден",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kontrollohet se i njëjti domen përdoret edhe në faqen zyrtare të organizatës",
                            "en": "Check that the same domain is also used on the organisation's official page",
                            "mk": "Да се провери дека истиот домен се користи и на официјалната страница на организацијата",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Domeni lexohet nga e djathta majtas dhe krahasohet me faqen zyrtare. Ku gjendet: te pika e parë e procedurës, kontrollo domenin.",
                    "en": "The domain is read from right to left and compared with the official page. Find this: in the first step of the procedure, check the domain.",
                    "mk": "Доменот се чита оддесно налево и се споредува со официјалната страница. Каде се наоѓа: во првиот чекор на постапката, провери го доменот.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Mësuesja dërgon mesazh në mesazhet: 'Për të regjistruar nxënësit për konkursin, më dërgo listën e emrave dhe numrat e telefonit brenda një orë, nëse jo, humbni vendin.' Çfarë bën studenti?",
                    "en": "A teacher sends a message: 'To register the students for the competition, send me the list of names and phone numbers within an hour, otherwise you lose the place.' What does the student do?",
                    "mk": "Наставницата праќа порака: „За да ги регистрирате учениците за натпревар, испратете ми список со имиња и телефонски броеви во рок од еден час, инаку го губите местото.“ Што прави ученикот?",
                },
                "scenario_md": {
                    "sq": "Mesazhi vjen nga numri personal i mësueses, jo nga adresa e shkollës, dhe përmbledh një afat kohor.",
                    "en": "The message arrives from the teacher's personal number, not from the school address, and it contains a deadline.",
                    "mk": "Пораката доаѓа од личниот број на наставницата, а не од адресата на училиштето, и содржи краен рок.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Dërgon menjëherë listën që të mos humbë vendin në konkurs",
                            "en": "Sends the list immediately so as not to lose the place in the competition",
                            "mk": "Да го испрати списокот веднаш за да не го изгуби местото на натпреварот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Verifikon në numrin e njohur të shkollës ose në faqen zyrtare, pastaj vendos",
                            "en": "Verifies on the school's known number or official page, then decides",
                            "mk": "Да провери на познатиот број на училиштето или на официјалната страница, па потоа одлучува",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Përgjigjet duke kërkuar një ndarje të dytë të kohës",
                            "en": "Replies asking for an extension of time",
                            "mk": "Да одговори барајќи уште едно продолжение на времето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Bashkëndodhet me kolegë në grupin e klasës për këshillë",
                            "en": "Consults classmates in the class group chat for advice",
                            "mk": "Да се посоветува со соучениците во групата на одделението",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Afati i shkurtër dhe numri personal janë shenja që kërkesa duhet verifikuar. Ku gjendet: te shembulli praktik me mësuesen.",
                    "en": "The short deadline and the personal number are signals that the request must be verified. Find this: in the practical example with the teacher.",
                    "mk": "Краткиот рок и личниот број се сигнали дека барањето мора да се провери. Каде се наоѓа: во примерот од практиката со наставницата.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Asnjë punonjës i vërtetë nuk kërkon nga kolegët fjalëkalimin, kodin e verifikimit ose kodin e njëfazorësit.",
                    "en": "No genuine employee ever asks colleagues for a password, a verification code or a one-time code.",
                    "mk": "Никој вистински вработен никогаш не бара од колегите лозинка, код за потврда или еднократен код.",
                },
                "scenario_md": {
                    "sq": "Mesazhi vjen nga një menaxher që thotë se është jashtë zyrës dhe nuk mund të zbresë në sistem.",
                    "en": "The message comes from a manager who says they are out of the office and cannot log into the system.",
                    "mk": "Пораката доаѓа од раководител кој вели дека е надвор од канцеларијата и не може да се најави во системот.",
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
                    "sq": "Kërkesat për kode vijnë gjithmonë nga mashtruesit. Ku gjendet: te pika e tretë e procedurës, kërko konfirmim verbal.",
                    "en": "Requests for codes always come from deceivers. Find this: in the third step of the procedure, ask for verbal confirmation.",
                    "mk": "Барањата за кодови секогаш доаѓаат од измамничите. Каде се наоѓа: во третиот чекор на постапката, барај потврда усно.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Nëse nuk e ke numrin e njohur të personit që kërkon ndihmë, cilat janë veprimet e sakta?",
                    "en": "If you do not have the known number of the person asking for help, which actions are correct?",
                    "mk": "Ако го немате познатиот број на лицето што бара помош, кои се точните постапки?",
                },
                "scenario_md": {
                    "sq": "Telefoni yt nuk ka asnjë kontakt të ruajtur për ekipin që ka dërguar mesazhin.",
                    "en": "Your phone holds no saved contact for the team that sent the message.",
                    "mk": "Вашиот телефон не содржи зачуван контакт за тимот што ја испратил пораката.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të kërkoshë numrin publik në faqen zyrtare të organizatës dhe ta verifikosh kërkesën atje",
                            "en": "To look for the public number on the organisation's official page and verify the request there",
                            "mk": "Да го побарате јавниот број на официјалната страница и та проверите барањето таму",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të shkruash një email tjetër në të njëjtën adresë duke kërkuar konfirmim",
                            "en": "To write another email to the same address asking for confirmation",
                            "mk": "Да напишете уште еден е-мејл на истата адреса со барање за потврда",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkosh ndihmë nga ekipi i IT ose menaxheri i sigurisë",
                            "en": "To ask the IT team or the security lead for help",
                            "mk": "Да побарате помош од тимот за ИТ или од раководителот за безбедност",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të përdorësh mesazhin e dyshimtë vetëm për të marrë numrin e telefonit",
                            "en": "To use the suspicious message itself just to obtain the phone number",
                            "mk": "Да ја користите сомнежната порака само за да добиете телефонски број",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Burimi i numrit duhet të jetë i pavarur nga mesazhi. Ku gjendet: te shembulli praktik ku kërkesa verifikohet në sistemin zyrtar.",
                    "en": "The source of the number must be independent of the message. Find this: in the practical example where the request is checked in the official system.",
                    "mk": "Изворот на бројот мора да биде независен од пораката. Каде се наоѓа: во примерот каде барањето се проверува во официјалниот систем.",
                },
            },
        ],
    },
    {
        "slug": "mesazhi-dyshimt-raportimi",
        "index": 2,
        "duration_min": 6,
        "title": {
            "sq": "Çfarë të bësh me një mesazh të dyshimtë",
            "en": "What to do with a suspicious message",
            "mk": "Што да правите со сомнежен порака",
        },
        "objectives": {
            "sq": [
                "Të zbatosh tri rregullet bazë: mos kliko, mos përgjigj, raporto",
                "Të raportosh mesazhin me butonin e dedikuar ose me kanalin e rënë dakord",
                "Të veprosh saktë kur ke klikuar tashmë: ndërprerje rrjeti, ndërrim fjalëkalimi, njoftim i ekipit",
            ],
            "en": [
                "Apply the three basic rules: do not click, do not reply, report",
                "Report a message with the dedicated button or the agreed channel",
                "Act correctly after a click: disconnect, change the password, notify the team",
            ],
            "mk": [
                "Да ги примените трите основни правила: не кликнувај, не одговарај, пријави",
                "Да пријавите порака со копчето за пријавување или со договорениот канал",
                "Да постапите правилно по клик: прекин на мрежата, промена на лозинката, известување на тимот",
            ],
        },
        "body_md": {
            "sq": """## Instinkti i parë është i gabuar

Kur një mesazh duket i dyshimtë, instinkti i parë është ta bësh të zhduket: ta fshish emailin, ta injorosh ose të përgjigjësh "po" që të pushojë. pikërisht këtë e prisin mashtruesit. Prandaj rregulli duhet të jetë i shkurtër dhe i kuptueshëm edhe nën presion.

## Tri rregulla për mesazhin e dyshimtë

1. **Mos e kliko.** Mos hap lidhjen, mos hap skedarin e bashkëngjitur, mos skano kod QR. Edhe nëse e kontrollon adresën me mouse, vendi më i sigurt është të mos hapësh asgjë.
2. **Mos përgjigj.** Përgjigjja tregon se adresa është aktive dhe se dikush po e lexon. Edhe "faleminderit, do ta shoh" mjafton për të provuar tjetër herë.
3. **Mos e fshij para se ta raportosh.** Mesazhi është provë. Nëse e fshij fillimisht, ekipi i sigurisë humbet të dhënat e nevojshme për ta bllokuar dërgesën për të gjithë.

## Si raportohet

Shumica e organizatave e shtojnë emailit një buton **Raporto phishing**. Me një klik mesazhi dhe të dhënat teknike dërgohen te ekipi i sigurisë, largohet nga posta jote dhe dërgesi bllokohet për të tjerët. Nëse posta nuk e ka, përcelle mesazhin te adresa e caktuar për sigurinë ose dorëzoje me një kanal tjetër të rënë dakord. Mos e përcjell mesazhin kolegëve: çdo marrës shtesë është edhe një person që mund të klikojë.

## Nëse ke klikuar tashmë

Mos u mërzit dhe mos hesht. Ndërpre lidhjen e pajisjes me rrjetin: fik Wi-Fi ose hiq kablon. Pastaj, nga **një pajisje tjetër**, ndërro fjalëkalimin e llogarisë së prekuar, dil nga të gjitha sesionet e hapura dhe kontakto ekipin e sigurisë. Shëno kohën e klikimit, sepse ekipi ka nevojë për të. Mos e fshij historinë e shfletuesit dhe mos e rivendos pajisjen, sepse kështu shkatërrohen gjurmët që ndihmojnë hetimin.

## Shembull praktik

Një punonjës merr email me bashkëngjitjen `Fatura_2026_11.pdf.exe`. Ai nuk e hap; e raporton. Ekipi i sigurisë konfirmon se i njëjti mesazh i kishte ardhur tashmë dyzet kolegëve, ndërsa dërgesi bllokohet të njëjtën mëngjes. Një minutë vëmendjeje mbrojti dyzet veta nga hapja e të njëjtit skedar.

### Përmbledhje

- Mos kliko, mos përgjigj, raporto në vend që të fshishësh.
- Butoni i raportimit dërzon të dhënat teknike që bëjnë bllokimin të mundshëm.
- Pas klikimit: ndërpre rrjetin, ndërro fjalëkalimin nga një pajisje tjetër, njofto ekipin.
""",
            "en": """## The first instinct is wrong

When a message looks suspicious, the first instinct is to make it disappear: delete it, ignore it, or reply "yes" so it stops. That is what deceivers count on. The rule has to be short enough to follow under pressure.

## Three rules for a suspicious message

1. **Do not click.** Do not open the link, the attachment or the QR code. Even if you check the destination by hovering, the safest move is to open nothing.
2. **Do not reply.** A reply confirms the address is live and somebody is reading. Even "thanks, I will check" is enough for the sender to try again.
3. **Do not delete before reporting.** The message is evidence. If you delete it first, the security team loses the details it needs to block the campaign for everyone.

## How to report

Most organisations add a **Report phishing** button to the mail client. One click forwards the message and its data to the security team, removes it from your inbox and blocks the sender for everyone else. If your mail has no such button, forward it to the designated security address. Never forward it to colleagues: every extra recipient is one more person who might click.

## If you already clicked

Do not panic and do not stay quiet. Disconnect the device: turn off Wi-Fi or unplug the cable. Then, from a **different device**, change the password of the affected account, sign out of all sessions, and contact the security team. Note the time of the click, because the team needs it. Do not clear the browser history and do not reset the device, because that destroys the traces used in the investigation.

## A practical example

An employee receives an email with the attachment `Invoice_2026_11.pdf.exe`. They do not open it; they report it. The team confirms the same message had already reached forty colleagues, and the sender is blocked that morning. One minute of attention protected forty people from opening the same file.

### Summary

- Do not click, do not reply, report instead of deleting.
- The report button sends the technical details that make blocking possible.
- After a click: disconnect, change the password from another device, notify the team.
""",
            "mk": """## Првиот инстинкт е погрешен

Кога пораката изгледа сомнежна, првиот инстинкт е да исчезне: да ја избришеме, да ја занемариме или да одговориме „да“ за да престане. Точно на тоа го бројат измамниците. Затоа правилото мора да е кратко доволно да се следи и под притисок.

## Три правила за сомнежна порака

1. **Не кликнувај.** Не отворај линк, прилог или QR-код. Дури и да ја провериш одредиштето со глушењето на курсорот, најбезбедно е да не отвориш ништо.
2. **Не одговарај.** Одговорот потврдува дека адресата е активна и дека некој го чита. Дури и „благодарам, ќе го проверам“ е доволно за испраќачот да проба повторно.
3. **Не бриши пред да пријавиш.** Пораката е доказ. Ако прво ја избришеш, тимот за безбедност ги губи техничките податоци што му се потребни за да ја блокира кампањата за сите.

## Како се пријавува

Повеќето организации го додаваат копчето **„Пријави фишинг“** во клиентот за пошта. Со еден клик пораката и техничките податоци се испраќаат во тимот за безбедност, се отстрануваат од вашата поштова кутија, а испраќачот се блокира за сите останати. Ако вашата пошта нема такво копче, препратете ја пораката на назначената адреса за безбедност. Не ја препраќајте на колегите: секој нов добитник е уште еден човек што може да кликне.

## Ако веќе сте кликнале

Не паникувајте и не молчете. Прекинете ја врската на уредот со мрежата: исклучете го Wi-Fi или извадете го кабелот. Потоа, од **друг уред**, променете ја лозинката на засегнатата сметка, излезете од сите активни сесии и контактирајте го тимот за безбедност. Запишете го времето на кликот, бидејќи тимот го има потреба. Не бришете ја историјата на прелистувачот и не го ресетирајте уредот, бидејќи со тоа ги уништувате трагите што ја водат истрагата.

## Пример од практиката

Еден вработен добива порака со прилогот `Фактура_2026_11.pdf.exe`. Тој не го отвора; го пријавува. Тимот за безбедност потврдува дека истата порака веќе им била испратена на четириесет колеги, а испраќачот е блокиран тој исто утрин. Една минута внимание заштитила четириесет луѓе од отворање на истиот фајл.

### Заклучок

- Не кликнувајте, не одговарајте, пријавувајте наместо да бришете.
- Копчето за пријавување ги испраќа техничките податоци што овозможуваат блокирање.
- По клик: прекинете ја мрежата, променете ја лозинката од друг уред, известете го тимот.
""",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet bërë me një email të dyshimtë para se të ndërtohet ndonjë veprim tjetër?",
                    "en": "What should you do with a suspicious email before taking any other step?",
                    "mk": "Што треба да направите со сомнежен е-мејл пред да преземете какво било друго чекор?",
                },
                "scenario_md": {
                    "sq": "Emaili ka një bashkëngjitje dhe një buton që shkruan 'Shfaq detajet e llogarisë suaj'.",
                    "en": "The email has an attachment and a button reading 'Show your account details'.",
                    "mk": "Е-мејлот има прилог и копче со текст „Прикажи ги деталите на вашата сметка“.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të fshihet emaili, që të mos shqetësojë askënd",
                            "en": "Delete the email so that nobody is disturbed",
                            "mk": "Да го избришете е-мејлот за да не се загрижува никој",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të raportohet me butonin e dedikuar ose duke e përcjellë te adresa e sigurisë",
                            "en": "Report it with the dedicated button or by forwarding it to the security address",
                            "mk": "Да го пријавите со копчето или со препраќање на адресата за безбедност",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndërrohet menjëherë fjalëkalimi edhe pse nuk është prekur asgjë",
                            "en": "Change the password immediately even though nothing was touched",
                            "mk": "Веднаш да ја смените лозинката иако ништо не е допрено",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të klikohet lidhja për të parë nëse faqja funksionon",
                            "en": "Click the link to see whether the page works",
                            "mk": "Да се кликне линкот за да се види дали страницата работи",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Raportimi ruaj provën dhe ndihmon bllokimin. Ku gjendet: te këshilla e tretë, mos e fshij para se ta raportosh.",
                    "en": "Reporting preserves the evidence and enables the block. Find this: in the third rule, do not delete before reporting.",
                    "mk": "Пријавувањето ја зачувува доказот и овозможува блокирање. Каде се наоѓа: во третото правило, не бриши пред да пријавиш.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cila janë veprimet e sakta kur hasur një mesazh të dyshimtë?",
                    "en": "Which actions are correct when you encounter a suspicious message?",
                    "mk": "Кои се точните постапки кога ќе најдете сомнежна порака?",
                },
                "scenario_md": {
                    "sq": "Mesazhi vjen nga një adresë që nuk i ngjan fare email-eve që merr zakonisht nga kontakti yt.",
                    "en": "The message comes from an address that does not resemble the emails you usually get from this contact.",
                    "mk": "Пораката доаѓа од адреса што не личи на е-мејлите што обично добивате од овој контакт.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Nuk e klikon butonin dhe nuk hap bashkëngjitjen",
                            "en": "Do not click the button and do not open the attachment",
                            "mk": "Да не кликнете на копчето и да не го отворите прилогот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Nuk përgjigjet, sepse përgjigjja tregon se adresa është aktive",
                            "en": "Do not reply, because a reply shows that the address is live",
                            "mk": "Да не одговарате, бидејќи одговорот покажува дека адресата е активна",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "E fshij menjëherë emailin që të mos duket më vonë",
                            "en": "Delete the email immediately so that it does not come back later",
                            "mk": "Веднаш да го избришете е-мејлот за да не се појави подоцна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "E përcjell te kolegët që të shohin nëse duket e qartë",
                            "en": "Forward it to colleagues to see whether it looks obvious",
                            "mk": "Да ја препратите на колегите да видите дали изгледа очигледно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "E raporton te ekipi i sigurisë ose me butonin e dedikuar",
                            "en": "Report it to the security team or with the dedicated button",
                            "mk": "Да го пријавите во тимот за безбедност или со копчето",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Tre rregullat mbulojnë klikimin, përgjigjen dhe fshirjen. Ku gjendet: te tri rregullat për mesazhin e dyshimtë.",
                    "en": "The three rules cover clicking, replying and deleting. Find this: in the three rules for a suspicious message.",
                    "mk": "Трите правила ги покриваат кликнувањето, одговарањето и бришењето. Каде се наоѓа: во трите правила за сомнежна порака.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një punonjës ka klikuar një lidhje dhe emaili i kërkoi të hyjë në llogarinë e tij. Çfarë bën tani?",
                    "en": "An employee clicked a link and the page asked them to sign in to their account. What do they do now?",
                    "mk": "Еден вработен кликнал на линк и страницата го побарала да се најави во својата сметка. Што прави сега?",
                },
                "scenario_md": {
                    "sq": "Faqja që u hap kërkon emailin dhe fjalëkalimin, njësoj si faqja reale e shërbimit.",
                    "en": "The page that opened asks for the email and the password, exactly like the real service page.",
                    "mk": "Страницата што се отвори го побара е-мејлот и лозинката, точно како вистинската страница на сервисот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Pret një ditë të shohet nëse ndodh diçka",
                            "en": "Waits a day to see whether anything happens",
                            "mk": "Чека еден ден да види дали ќе се случи нешто",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Fshij mesazhin dhe vazhdon me punën e tjera",
                            "en": "Deletes the message and carries on with other work",
                            "mk": "Ја брише пораката и продолжува со другата работа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndërpren lidhjen me rrjetin, ndërron fjalëkalimin nga një pajisje tjetër dhe njofton ekipin e sigurisë",
                            "en": "Disconnects from the network, changes the password from another device and notifies the security team",
                            "mk": "Го прекинува врската со мрежата, ја менува лозинката од друг уред и го известува тимот за безбедност",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Klikon përsëri lidhjen për të parë nëse funksionon tani",
                            "en": "Clicks the link again to see whether it works now",
                            "mk": "Повторно го кликнува линкот за да види дали сега работи",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pas klikimit rregulli është ndërprerje, ndërrim dhe njoftim. Ku gjendet: te nëntitë si të veprosh pas klikimit.",
                    "en": "After a click the rule is disconnect, change and notify. Find this: in the section on what to do if you already clicked.",
                    "mk": "По клик правилото е прекин, промена и известување. Каде се наоѓа: во делот што следува по клик.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Raportimi i një mesazhi të dyshimtë është i papërdorshëm, sepse krijon shumë punë për ekipin e sigurisë.",
                    "en": "Reporting a suspicious message is pointless, because it creates extra work for the security team.",
                    "mk": "Пријавувањето на сомнежна порака е бескорисно, бидејќи создава дополнителна работа за тимот за безбедност.",
                },
                "scenario_md": {
                    "sq": "Dy kolegë raportuan dy mesazhe të ngjashme gjatë javës, me nga e njëjtë temë.",
                    "en": "Two colleagues reported two similar messages during the week, both about the same topic.",
                    "mk": "Два колеги во текот на неделата пријавиле две слични пораки, обете за истата тема.",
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
                    "sq": "Çdo raport mbron dikë tjetër dhe mëson filtrin. Ku gjendet: te shembulli praktik me bashkëngjitjen.",
                    "en": "Every report protects someone else and teaches the filter. Find this: in the practical example with the attachment.",
                    "mk": "Секое пријавување заштитува некој друг и го учи филтерот. Каде се наоѓа: во примерот од практиката со прилогот.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse është e rëndësishme të mos i përcjellësh mesazhin e dyshimtë kolegëve?",
                    "en": "Why is it important not to forward a suspicious message to colleagues?",
                    "mk": "Зошто е важно да не ја препраќате сомнежната порака на колегите?",
                },
                "scenario_md": {
                    "sq": "Një koleg i besueshëm te shkruan: 'A nuk ta gjen të çuditshëm këtë email? Po mendoj t'jua dërgoj të gjithëve.'",
                    "en": "A trusted colleague writes: 'Do you find this email odd? I am thinking of forwarding it to everyone.'",
                    "mk": "Доверлив колега пишува: „Не ти дели ми изгледа чудно овој е-мејл? Мислам да им го испратам на сите.“",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse kolegët nuk kanë të drejtë ta hapinë mesazhin",
                            "en": "Because colleagues are not allowed to open the message",
                            "mk": "Бидејќи колегите не смеат да го отворат пораката",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse çdo marrës i ri rrit rrezikun që edhe ai të klikojë dhe të shkaktojë dëmtim",
                            "en": "Because every new recipient increases the chance that someone else clicks and causes harm",
                            "mk": "Бидејќи секој нов добитник ја зголемува шансата и некој друг да кликне и да направи штета",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse sistemi e bllokon automatikisht mesazhin pas përcjelljes",
                            "en": "Because the system blocks the message automatically after forwarding",
                            "mk": "Бидејќи системот автоматски го блокира пораката по препраќањето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse mesazhi nuk mund të dërguet më pas nga ky llog",
                            "en": "Because the message cannot be sent again from that account",
                            "mk": "Бидејќи пораката повеќе не може да се испрати од таа сметка",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Përcellimja shton një rrezik të ri, jo zgjidhje. Ku gjendet: te këshilla 'Mos e përcjell mesazhin kolegëve'.",
                    "en": "Forwarding adds a new risk, it does not solve anything. Find this: in the advice not to forward the message to colleagues.",
                    "mk": "Препраќањето додава нов ризик, а не решава ништо. Каде се наоѓа: во советот да не се препраќа на колегите.",
                },
            },
        ],
    },
    {
        "slug": "filtrat-edukimi-ndihma",
        "index": 3,
        "duration_min": 6,
        "title": {
            "sq": "Filtrat, edukimi i vazhdueshëm dhe ndihma për të tjerët",
            "en": "Filters, continuous education and helping others",
            "mk": "Филтри, континуирана едукација и помош на другите",
        },
        "objectives": {
            "sq": [
                "Të kuptosh se si funksionojnë filtrat dhe pse nuk e zëvendësojnë vigjilencon tuaj",
                "Të pranosh edukimin e vazhdueshëm si pjesë pune, jo si një orë të vetme në vit",
                "Të ndihmosh dikë që ka qenë objektiv i mashtrimit pa e akuzuar dhe pa e turpëruar",
            ],
            "en": [
                "Understand how filters work and why they do not replace your own vigilance",
                "Accept continuous education as part of the job, not as a single hour once a year",
                "Help someone who was targeted by a deception without blaming or embarrassing them",
            ],
            "mk": [
                "Да разберете како работат филтрите и зошто не ја замена за вашата будност",
                "Да го прифатите континуираната едукација како дел од работата, а не како еден час годишно",
                "Да му помогнете на некој што бил мета на измамничество без да го обвинувате или да го срамите",
            ],
        },
        "body_md": {
            "sq": """## Filtrat janë rrjeti i sigurisë, jo muri

Emailet që vijnë në organizatë kalojnë së pari nëpër filtra. Ata kontrollojnë cilat adresa kanë dërguar mesazhin, sa të besueshëm është domeni i dërgesës, nëse lidhjet janë të sigurta, dhe nëse skanohen bashkëngjitjet. Disa lidhje shkruhen përsëri në mënyrë që adresa e vërtetë të shfaqet kur të klikosh, ndaj edhe një klik i gabuar nuk të çon te faqja e rremë.

Por filtri është rrjet, jo mur. Ai kap shumicën, jo të gjitha. Organizatat e vogla, postat personale dhe telefonat kanë më pak mbrojtje, ndërsa edhe në organizatat e mëdha phishing-i vjen nga kanale që nuk filtrohen, si mesazhet dhe rrjetet sociale. Prandaj çdo raport e bën filtrin më të mirë: kur dikush raporton një dërgesë mashtruese, ekipi i sigurisë mund ta bllokojë për të gjithë.

## Edukimi i vazhdueshëm

Një orë në fillim nuk mjafton. Mashtrimet ndryshojnë dhe njerëzit harrojnë. Edukimi i dobishëm është i shkurtër, i rregullt dhe praktik: skenarë nga puna e përditshme, çdo javë ose çdo muaj, video të shkurtra dhe ushtrime ku duhet të vëreni se diçka nuk shkon. Është e dobishme që i njëjti skenar të përsëritet disa herë, sepse njerëzit mësojnë përmendsh.

## Si të ndihmosh dikë pa e akuzuar

Kur dikush thotë se ka klikuar, mos e etiketo: nuk është "viktimë" dhe nuk ka "gabuar". Përgjigju për mesazhin, jo për personin: "Kjo mesazh duket mashtruese", jo "Pse klikove?". Pastaj ndihmoje të bëjë tri gjëra: ta raportojë mesazhin, ta ndërrojë fjalëkalimin nga një pajisje tjetër dhe të kontrollojë sesionet e hapura. Nëse prindët ose studentët tuaj janë pjesë e kësaj, mos e trajto këtë si dështim — shumë prej tyre thjesht nuk kanë mundësi ta dallojnë mesazhin mashtrues nga një mesazh i zakonshëm.

### Përmbledhje

- Filtrat kapin shumicën, por çdo raport i përmirëson.
- Edukimi duhet të jetë i shkurtër, i rregullt dhe praktik.
- Ndihmo me mesazhin dhe me hapat, jo me akuzat.
""",
            "en": """## Filters are a net, not a wall

The email reaching an organisation passes through filters first. They check which addresses the message came from, how trusted the sending domain is, whether the links are rewritten to a safe destination, and whether attachments are scanned. Some links are rewritten so that the real address appears when you click, which means even a mistaken click does not land on a dangerous page.

But a filter is a net, not a wall. It catches most messages, not all. Small organisations, personal mailboxes and phones have less protection, and even in large organisations phishing arrives through channels that are not filtered, such as messaging apps and social networks. This is why every report improves the protection: when someone reports a deceptive campaign, the security team can block it for everyone.

## Continuous education

One session at the beginning is not enough. Deceptions change and people forget. Useful education is short, regular and practical: scenarios from everyday work, weekly or monthly, short video clips and exercises where you have to notice that something is off. It helps to repeat the same scenario several times, because people learn through repetition.

## Helping someone else without accusing them

When someone says they clicked, do not label them: they are not a "victim" and they did not "make a mistake". Respond to the message, not to the person: "This message looked deceptive", not "Why did you click?". Then help with three practical steps: report the message, change the password from a different device, and check the active sessions. If your parents or your students are involved, do not treat it as a failure — many of them simply have no way of telling a bulk message apart from a real one.

### Summary

- Filters catch most messages, but every report makes them better.
- Training should be short, regular and practical.
- Help with the message and the steps, not with blame.
""",
            "mk": """## Филтрите се мрежа за заштита, не ѕид

Е-мејлот што го добива организацијата најпрво минува низ филтри. Тие проверуваат кои адреси се испратени, колку е доверлив доменот на испраќачот, дали линковите се препишани на безбедно одредиште и дали прилозите се скенираат. Некои линкови се препишуваат така што вистинската адреса се чита при клик, па дури и погрешен клик не води до опасна страница.

Но филтерот е мрежа, не ѕид. Тој фаќа повеќето, не сите. Малките организации, личните пошти и телефоните имаат помалку заштита, а и во големите организации фишингот доаѓа преку канали што не се филтрираат, како апликациите за пораки и социјалните мрежи. Затоа секој рапорт ја подобрува заштитата: кога некој ќе го пријави измамничкото испраќање, тимот за безбедност може да го блокира за сите.

## Континуирана едукација

Еден час на почетокот не е доволен. Маските се менуваат, а луѓето забораваат. Корисната едукација е кратка, редовна и практична: сценарија од секојдневната работа, секоја недела или месец, кратки видеа и вежби во кои треба да забележите дека нешто не е во ред. Корисно е истиот сценарио да се повторува повеќе пати, бидејќи луѓето учат со повторување.

## Како да му помогнете на некој друг без да го обвинувате

Кога некој ќе каже дека кликнал, не го означувајте: тој не е „жртва“ и не „направил грешка“. Одговорете за пораката, а не за човекот: „Оваа порака изгледаше измамничка“, а не „Зошто кликнавте?“ Потоа помогнете со три практични чекори: пријавување на пораката, промена на лозинката од друг уред и проверка на активните сесии. Ако во тоа се вклучени вашите родители или ученици, не го третирајте тоа како неуспех — многу од нив навистина немаат можност да разликуваат масовна порака од вистинска.

### Заклучок

- Филтрите фаќаат повеќето, но секој рапорт ги подобрува.
- Едукацијата треба да биде кратка, редовна и практична.
- Помагајте со пораката и со чекорите, не со обвинувањата.
""",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është roli i vërtetë i filtrave të spam-it në organizatë?",
                    "en": "What is the real role of spam filters inside an organisation?",
                    "mk": "Која е вистинската улога на филтрите за спам во организацијата?",
                },
                "scenario_md": {
                    "sq": "Një punonjës pyet pse me pakujdesi nuk i ka parë të gjitha lidhjet në emailet e punës.",
                    "en": "An employee wonders why they rarely have to look at every link in work emails.",
                    "mk": "Еден вработен се прашува зошто речиси никогаш не мора да ги гледа сите линкови во работните е-мејлови.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të bëjnë të pamundur çdo phishing që arrin te përdoruesit",
                            "en": "To make every phishing message that reaches users impossible",
                            "mk": "Да го направат невозможен секој фишинг што го добиваат корисниците",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndërpresin shumicën e mesazheve të dëmshme dhe të ruajnë kohën e përdoruesve, pa e zëvendësuar vigjilencon",
                            "en": "To stop most harmful messages and save users time, without replacing their own vigilance",
                            "mk": "Да ги запират повеќето штетни пораки и да им заштедат време на корисниците, без да ја заменат будноста",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të shënojnë automatikisht çdo email që i dërgohet punonjësit",
                            "en": "To automatically label every email sent to employees",
                            "mk": "Да ги означуваат автоматски сите е-мејлови што им се испраќаат на вработените",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të bllokojnë çdo email që vjen nga jashtë organizatës",
                            "en": "To block every email that comes from outside the organisation",
                            "mk": "Да ги блокираат сите е-мејлови што доаѓаат од надвор од организацијата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Filtri kap shumicën, prandaj nevojiten edhe vigjilenca dhe raportimi. Ku gjendet: te hyrja e parë, filtrat janë rrjeti i sigurisë.",
                    "en": "The filter catches most, so vigilance and reporting are still needed. Find this: in the opening, filters are a net, not a wall.",
                    "mk": "Филтерот фаќа повеќето, па се потребни будноста и пријавувањето. Каде се наоѓа: во почетокот, филтрите се мрежа, не ѕид.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cila janë mënyrat që e mbajnë edukimin e sigurisë të dobishëm në një organizatë?",
                    "en": "Which practices keep security education useful inside an organisation?",
                    "mk": "Кои практики го одржуваат едукацијата за безбедност корисна во организацијата?",
                },
                "scenario_md": {
                    "sq": "Kursi i sigurisë në organizatë u mbajt një herë në vit dhe punonjësit nuk kishin asnjë material tjetër pas tij.",
                    "en": "The organisation's security course was held once a year, and employees received no further material afterwards.",
                    "mk": "Курсот за безбедност во организацијата се одржувал еднаш годишно и вработените не добилеа друг материјал потоа.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të përsëriten shkurt trajnime me skenarë nga puna e përditshme",
                            "en": "To repeat short training sessions built on everyday work scenarios",
                            "mk": "Да се повторуваат кратки обуки со сценарија од секојдневната работа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të përdoren simulime të phishing-it për të matur gatishmërinë, me njoftim për stafin",
                            "en": "To use phishing simulations to measure readiness, with staff informed beforehand",
                            "mk": "Да се користат симулации на фишинг за мерење на подготовоста, со известување на персоналот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të ndërpritet çdo diskutim pas trajnimit të parë",
                            "en": "To stop all discussion after the first training session",
                            "mk": "Да се престане секоја дискусија по првата обука",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të përditësohet materiali kur dalin lloje të reja mashtrimi",
                            "en": "To update the material whenever new kinds of deception appear",
                            "mk": "Да се ажурира материјалот кога се појавуваат нови видови измамничество",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Edukimi funksionon kur është i shkurtër, i rregullt dhe praktik. Ku gjendet: te edukimi i vazhdueshëm.",
                    "en": "Education works when it is short, regular and practical. Find this: in the section on continuous education.",
                    "mk": "Едукацијата функционира кога е кратка, редовна и практична. Каде се наоѓа: во делот за континуирана едукација.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një prind i thotë studentit se ka hapur një mesazh që i kërkonte të paguante 'një lëvere të përgjithshme' për të marrë një bursë. Çfarë duhet bërë studenti?",
                    "en": "A parent tells the student they opened a message asking them to pay a 'small processing fee' to receive a scholarship. What should the student do?",
                    "mk": "Еден родител му кажува на ученикот дека отворил порака во која се бара да плати „мала такса“ за да добие стипендија. Што треба да направи ученикот?",
                },
                "scenario_md": {
                    "sq": "Mesazhi erdhe nga një numër i panjohur dhe përmbante një ndarje page për të paguar me një kartë banke.",
                    "en": "The message came from an unknown number and included a payment page asking for a bank card.",
                    "mk": "Пораката доаѓаше од непознат број и содржеше страница за плаќање со банкарска картичка.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "I thotë prindit se ka bërë gabim dhe ta ndëshmojë",
                            "en": "Tells the parent they made a mistake and apologises",
                            "mk": "Му кажува на родителот дека направил грешка и се извинува",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "I thotë se mesazhi ishte i rremë dhe se prindi duhet të ndryshojë menjëherë çdo gjë",
                            "en": "Says the message was fake and that the parent must change everything right away",
                            "mk": "Ве дека пораката била лажна и дека родителот мора веднаш да смени сè",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Diskutojnë mesazhin, ndihmojnë prindin ta raportojë dhe të kontrollojë llogaritë e prekura pa e akuzuar",
                            "en": "Discusses the message, helps the parent report it and check the affected accounts, without blaming",
                            "mk": "Го разговараат пораката, му помага на родителот да ја пријави и да ги провери засегнатите сметки, без обвинување",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "E përcjell mesazhin në grupin e familjes që të paralajmërojnë të tjerët",
                            "en": "Forwards the message to the family group to warn the others",
                            "mk": "Ја препраќа пораката во групата на семејството за да ги предупреди останатите",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ndihma qëndron te mesazhi dhe te hapat, jo te faji. Ku gjendet: te si të ndihmosh dikë pa e akuzuar.",
                    "en": "The help is about the message and the steps, not about blame. Find this: in the section on helping someone without accusing them.",
                    "mk": "Помошта е за пораката и за чекорите, не за вината. Каде се наоѓа: во делот за помош без обвинување.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një punonjës që raporton një email të dyshimtë duhet të ndjehet i turpëruar për 'zhurmën' që i ka krijuar ekipit të sigurisë.",
                    "en": "An employee who reports a suspicious email should feel embarrassed about the 'noise' they have created for the security team.",
                    "mk": "Вработенот што пријавил сомнежен е-мејл треба да се чувствува непријатно поради „бучавата“ што ја создал за тимот за безбедност.",
                },
                "scenario_md": {
                    "sq": "Gjashtë punonjës raportuan brenda një ore mesazhe të ngjashme me një temë të njëjtë.",
                    "en": "Six employees reported similar messages with the same subject within one hour.",
                    "mk": "Шест вработени пријавиле во текот на еден час слични пораки со истата тема.",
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
                    "sq": "Raportet janë informacion, jo zhurmë. Ku gjendet: te shpjegimi se çdo raport e bën filtrin më të mirë.",
                    "en": "Reports are information, not noise. Find this: in the explanation that every report improves the filter.",
                    "mk": "Рапортите се информации, а не бучава. Каде се наоѓа: во објаснението дека секој рапорт го подобрува филтерот.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Kur të ndihmosh dikë që ka qenë objektiv i mashtrimit, cilat janë veprimet e sakta?",
                    "en": "When you help someone who was targeted by a deception, which actions are correct?",
                    "mk": "Кога му помагате на некој што бил мета на измамничество, кои се точните постапки?",
                },
                "scenario_md": {
                    "sq": "Kolegu ka hyrë në llogarinë e punës nga telefoni i tij pasi hapi një faqe të rremë.",
                    "en": "A colleague signed in to the work account from their phone after opening a fake page.",
                    "mk": "Колегата се најавил во работната сметка од својот телефон откако отворил лажна страница.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Fokusoheni te mesazhi dhe te hapat e sigurta, jo te personi",
                            "en": "Focus on the message and the safe steps, not on the person",
                            "mk": "Да се фокусирате на пораката и на безбедните чекори, не на човекот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kontrolloni sesionet e hapura dhe llogaritë e prekura nga pajisjet e ndikshuara",
                            "en": "Check the active sessions and the affected accounts on the impacted devices",
                            "mk": "Да ги проверите активните сесии и засегнатите сметки на погодените уреди",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ndani menjëherë në grup kush ka 'rënë' në grackë",
                            "en": "Share immediately in a group who has 'fallen' for it",
                            "mk": "Веднаш во групата да споделите кој „пал“ во капканот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndihmoni të ndërtojnë një rrugë të sigurt: raportim, ndërrim fjalëkalimi, kontroll i sesioneve",
                            "en": "Help them build a safe path: report, change the password, check the sessions",
                            "mk": "Да им помогнете да изградат безбеден пат: пријава, промена на лозинката, проверка на сесиите",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Rruga e sigurt është raportim, ndërrim fjalëkalimi dhe kontroll sesionesh. Ku gjendet: te ndihma pa e akuzuar, tri gjërat konkrete.",
                    "en": "The safe path is reporting, changing the password and checking the sessions. Find this: in the section on helping without accusing, the three concrete steps.",
                    "mk": "Безбедниот пат е пријава, промена на лозинката и проверка на сесиите. Каде се наоѓа: во делот за помош без обвинување, трите конкретни чекори.",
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
            "sq": "Një email thotë se llogaria do të mbyllet 'brenda dy orësh' nëse nuk verifikohet. Çfarë tregon kjo?",
            "en": "An email says the account will be closed 'within two hours' unless it is verified. What does this indicate?",
            "mk": "Е-мејлот вели дека сметката ќе се затвори „во рок од два часа“ ако не се потврди. Што тоа значи?",
        },
        "scenario_md": {
            "sq": "Në fund të mesazhit ka një buton të kuq që thotë 'Ruaj llogarinë tani'.",
            "en": "At the bottom of the message there is a red button reading 'Save my account now'.",
            "mk": "На дното на пораката има црвено копче со текст „Зачувај ја мојата сметка сега“.",
        },
        "options": [
            {
                "label": {
                    "sq": "Ngjyrat e shkëlqyer dhe shkronja e madhe tregojnë se mesazhi është i sigurt",
                    "en": "The bright colours and capital letters show that the message is safe",
                    "mk": "Живописните бои и големите букви покажуваат дека пораката е безбедна",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Afati shumë i shkurtër është shenjë tipike, sepse presioni i shpejtë i shtyn njerëzit të veprojnë pa kontroll",
                    "en": "The very short deadline is a typical sign, because fast pressure pushes people to act without checking",
                    "mk": "Много краткиот рок е типичен знак, бидејќи брзтиот притисок ги потурка луѓето да делуваат без проверка",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Mesazhi duhet të ketë shënime ligjore në fund për të qenë i vlefshëm",
                    "en": "The message must carry legal notes at the end to be valid",
                    "mk": "Пораката мора да има правни забелешки на крајот за да биде валидна",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Afati i shkurtër tregon se organizata është e shpejtë dhe e organizuar",
                    "en": "The short deadline shows that the organisation is fast and well organised",
                    "mk": "Краткиот рок покажува дека организацијата е брза и добро организирана",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Urgjenca e rreme është shenjë e njohur e mashtrimit. Ku gjendet: te shembulli praktik me bashkëngjitjen dhe në rregullat e mesazhit të dyshimtë.",
            "en": "Extreme urgency is a known sign of deception. Find this: in the practical example with the attachment and in the rules for a suspicious message.",
            "mk": "Исклучителната итност е познат знак на измамничество. Каде се наоѓа: во примерот со прилогот и во правилата за сомнежна порака.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cili janë shenjat tipike që një email është i rremë?",
            "en": "Which are typical signs that an email is fake?",
            "mk": "Кои се типичните знаци дека еден е-мејл е измамнички?",
        },
        "scenario_md": {
            "sq": "Adresa lexohet 'fletëpunës@em3il-korporatëv.com' dhe nënshkrimi nuk përputhet me tonin e zakonshëm të kolegës.",
            "en": "The address reads 'payroll@emai1-corporate.com' and the signature does not match the colleague's usual tone.",
            "mk": "Адресата гласи „плата@емаил-корпоратив.com“ а потписот не одговара на вообичаениот тон на колегата.",
        },
        "options": [
            {
                "label": {
                    "sq": "Shkronja 'l' ose '1' të ngjashme brenda adresës dhe domen që nuk i ngjan kompanisë",
                    "en": "A similar 'l' or '1' inside the address and a domain that does not resemble the company",
                    "mk": "Сличното „l“ или „1“ во адресата и домен што не личи на компанијата",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Nënshkrimi ose struktura që nuk përputhet me emailet e tjera të njëjtit njeri",
                    "en": "A signature or structure that does not match the other emails of the same person",
                    "mk": "Потпис или структура што не одговара на другите е-мејлови на истиот човек",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Prania e një lidhjeje ose një skedari bashkëngjitur që nuk kërkohen nga puna",
                    "en": "The presence of a link or an attachment that the work does not require",
                    "mk": "Постоењето на линк или прилог што работата не го бара",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Prania e logos së organizatës në krye të mesazhit",
                    "en": "The presence of the organisation's logo at the top of the message",
                    "mk": "Постоењето на логото на организацијата на почетокот на пораката",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Përdorimi i fjalëve 'i shpejtë' dhe 'i rëndësishëm' në subjekt",
                    "en": "The use of words like 'urgent' and 'important' in the subject line",
                    "mk": "Употребата на зборовите „брзо“ и „важно“ во насловот",
                },
                "correct": True,
            },
        ],
        "explanation": {
            "sq": "Shenjat vijnë nga struktura e mesazhit, jo nga logoja. Ku gjendet: te përmbledhja e mbrojtjes dhe te shembulli i adresës.",
            "en": "The signs come from the structure of the message, not from the logo. Find this: in the protection summary and in the example of the address.",
            "mk": "Знаците доаѓаат од структурата на пораката, не од логото. Каде се наоѓа: во заклучокот за заштитата и во примерот со адресата.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Dikush ju telefonon dhe thotë se është nga ekipi i IT, duke kërkuar kodin që ju vjen me SMS për ndërrimin e fjalëkalimit. Çfarë bëni?",
            "en": "Someone calls you, claims to be from the IT team, and asks for the code that arrived by SMS to change the password. What do you do?",
            "mk": "Некој ви звони, се претставува како екипот за ИТ и бара кодот што ви пристигнал по SMS за промена на лозинката. Што правите?",
        },
        "scenario_md": {
            "sq": "Telefonata vjen nga një numër që nuk është në listën e numrave të njohur të ekipit të IT.",
            "en": "The call comes from a number that is not on the known list of IT team numbers.",
            "mk": "Повикот доаѓа од број што не е на листата на познатите броеви на тимот за ИТ.",
        },
        "options": [
            {
                "label": {
                    "sq": "Jepni kodin, sepse kërkesa vjen nga ekipi i IT",
                    "en": "Give the code, because the request comes from the IT team",
                    "mk": "Му го давате кодот, бидејќи барањето доаѓа од тимот за ИТ",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Jepni gjysmen e kodit, sepse është mjaftueshëm për të filluar ndërrimin",
                    "en": "Give half of the code, because that is enough to start the change",
                    "mk": "Му давате половина од кодот, бидејќи тоа е доволно за да започне промената",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Nuk jepni kodin, ndaloni punëvënien dhe kontrolloni kërkesën te ekipi i IT nga numri i njohur",
                    "en": "Do not give the code, end the call, and check the request with the IT team on the known number",
                    "mk": "Не го давате кодот, го прекинувате разговорот и го проверувате барањето кај тимот за ИТ на познатиот број",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Kërkoni që personi të japë emrin e shefit para se të jepni kodin",
                    "en": "Ask the caller to give the boss's name before you give the code",
                    "mk": "Барате да ви го каже името на шефот пред да му го дадете кодот",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Askush që kërkon kodin nuk është IT-ja, edhe nëse thotë kështu. Ku gjendet: te rregulli 'mos përgjigj' dhe te procedura e verifikimit me numrin e njohur.",
            "en": "Someone asking for a code is not IT, even if they say so. Find this: in the rule about not replying and in the procedure that uses the known number.",
            "mk": "Некој што бара код не е ИТ, дури и да се претставува како ИТ. Каде се наоѓа: во правилото „не одговарај“ и во постапката со познатиот број.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Nëse dikush ka hapur një skedar të bashkëngjitur të panjohur, mjafton ta fshish dhe të vazhdosh me punën të tjera.",
            "en": "If someone has opened an unknown attachment, it is enough to delete it and carry on with the other work.",
            "mk": "Ако некој отворил непознат прилог, доволно е да го избрише и да продолжи со другата работа.",
        },
        "scenario_md": {
            "sq": "Kolegu ka hapur një skedar me emrin 'Fatura_2026_11.pdf.exe' dhe fjalëkalimi i tij tani nuk punon.",
            "en": "A colleague opened a file named 'Invoice_2026_11.pdf.exe' and their password now no longer works.",
            "mk": "Колегата отворил фајл со име „Фактура_2026_11.pdf.exe“ а лозинката повеќе не му работи.",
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
            "sq": "Pas hapjes së skedarit duhet ndërprerë rrjeti dhe ndërruar fjalëkalimi. Ku gjendet: te nëntitë si të veprosh pas klikimit.",
            "en": "After opening a file you must disconnect and change the password. Find this: in the section on what to do if you already clicked.",
            "mk": "По отворање на фајл треба да се прекине мрежата и да се смени лозинката. Каде се наоѓа: во делот што следува по клик.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Cili është qëllimi kryesor i butonit 'Raporto phishing' në klientin e emailit?",
            "en": "What is the main purpose of the 'Report phishing' button in the mail client?",
            "mk": "Која е главната цел на копчето „Пријави фишинг“ во клиентот за пошта?",
        },
        "scenario_md": {
            "sq": "Pas klikimit të butonit mesazhi zhduket nga posta dhe ekipi i sigurisë merr njoftim brenda pak minutash.",
            "en": "After clicking the button the message disappears from the inbox and the security team gets a notification within minutes.",
            "mk": "По кликнувањето на копчето пораката исчезнува од поштовата кутија а тимот за безбедност добија известување за неколку минути.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të fshijë mesazhin pa lënë asnjë gjurmë",
                    "en": "To delete the message without leaving any trace",
                    "mk": "Да го избрише пораката без да остави трага",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të dërgojë mesazhin dhe të dhënat teknike te ekipi i sigurisë, ta bllokojë dërgesin dhe të përmirësojë filtrat",
                    "en": "To send the message and its technical data to the security team, block the sender and improve the filters",
                    "mk": "Да го испрати пораката и техничките податоци во тимот за безбедност, да го блокира испраќачот и да ги подобри филтрите",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të krijojë automatikisht një email për të gjitha kolegët",
                    "en": "To automatically create an email for all colleagues",
                    "mk": "Да создаде автоматски е-мејл за сите колеги",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të ndryshojë fjalëkalimin e llogarisë suaj",
                    "en": "To change the password of your own account",
                    "mk": "Да ја смени лозинката на вашата сопствена сметка",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Butoni ushtron tri funksione njëherësh. Ku gjendet: te këshilla 'Si raportohet mesazhi'.",
            "en": "The button does three jobs at once. Find this: in the advice on how to report a message.",
            "mk": "Копчето истовремено врши три работи. Каде се наоѓа: во советот за тоа како се пријавува порака.",
        },
    },
]
