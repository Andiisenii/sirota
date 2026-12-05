"""Moduli m1-mesazhet — Njohja e mesazheve të rrezikut."""

LESSONS = [
    {
        "slug": "email-phishing-shenjat",
        "index": 1,
        "duration_min": 6,
        "title": {
            "sq": "Shenjat e emailit phishing",
            "en": "Signs of a phishing email",
            "mk": "Знаци на фишинг имејлот",
        },
        "objectives": {
            "sq": [
                "Të identifikojë shenjat kryesore të një email-i phishing: domen i ngjashëm, urgjencë e rremë dhe kërkesë për të dhëna.",
                "Të shpjegojë pse lidhja që fshih pasqyren e dërguesit është më e rrezikshme se sa teksti i mesazhit.",
                "Të zbatojë një kontroll të shpejtë me katër pyetje para se të hapë një lidhje ose të përgjigjet.",
            ],
            "en": [
                "To identify the main signs of a phishing email: a lookalike domain, false urgency and a request for data.",
                "To explain why a link that hides the real destination is more dangerous than the message text.",
                "To apply a quick four-question check before opening a link or replying.",
            ],
            "mk": [
                "Да ги препознаваат главните знаци на фишинг имејлот: сличен домен, лажна итност и барање за податоци.",
                "Да го објаснат зошто линкот што го прикрива вистинската одредиште е опасниот од текстот на пораката.",
                "Да применат брза проверка со четири прашања пред да отворат линк или да одговорат.",
            ],
        },
        "body_md": {
            "sq": "## Mesazhi imiton, jo falsifikon\n\nNjë email phishing nuk ka nevojë të duket i huaj. Ai imiton rutinën e punës: përdor emrin e institucionit, vendos logon dhe përdor tonin që e dëgjon çdo ditë. Fjala “sipas politikës sonë” e bën mesazhin të duket i zakonshëm. Mashtrimi nuk fshihet te shkrimi, por te shënjat që i detyrojnë të veprosh.\n\n## Katër shenjat kryesore\n\n**Domeni që imiton.** Shkruani emrin e dërguesit, jo vetëm emrin që shfaqet para fjalës “nga”. “paga@kormorimi-albanie.com” nuk është posta e kësaj kompanie, edhe nëse logotika përshtatet.\n\n**Urgjenca e fabrikuar.** “Brenda 24 orëve”, “sot deri në orën 16:00”, “shtyhet vetëm sot” janë afate që nuk ekzistojnë në asnjë procedurë reale. Afati i rremë heq kohën e verifikimit.\n\n**Kërkesa për të dhëna ose para.** “Përditëso të dhënat”, “konfirmo pagën” ose “shkarko bonden” tregojnë një objektiv: informacionin që i lejon mashtruesit të hyjë në llogari ose të zërë para. Banka reale nuk kërkon fjalëkalimin me email.\n\n**Lidhja që fshih pasqyren.** Teksti i lidhjes dhe destinacioni i saj mund të jenë dy gjëra të ndryshme. Shkronja e parë e adresës tregon kush është vërtet pronari i faqes.\n\n## Shembull praktik\n\nNjë mësues merr email nga “prindi i nxënësit”: “Jam në spital, mësoni menjëherë detyrat e fëmijës.” Mesazhi përmban numrin e saktë të shkollës dhe një lidhje “Shkarko orarin”, ku adresa e vërtetë është një faqe e rastësishme që kërkon emrin e prindit dhe një kod që i dërgohet në telefon. Dyshimi vjen vetëm nga fakti që kërkesa për njerëz në spital duhet të bëhet nga telefon.\n\n## Katër pyetje para se të veprosh\n\nPara se të hapësh një lidhje ose të përgjigjesh, kërko përgjigje në katër pyetje: Kush e dërgoi mesazhin sipas domenit? A është kërkesa normale për këtë rol? Pse të jetë tani dhe jo nesër? A e konfirmon ndonjë kontakt tjetër këtë kërkesë? Nëse mungon një përgjigje, nuk veprohet, por kontrollet.",
            "en": "## The message imitates, it does not fake\n\nA phishing email need not look foreign. It imitates the routine of work: it uses the institution's name, places the logo and uses the tone you hear every day. The phrase “according to our policy” makes a message look normal. The deception is not hidden in the writing, but in the signs that push you to act.\n\n## The four main signs\n\n**The imitating domain.** Read the sender's domain, not just the name before the word “from”. “pay@kormorimi-albanie.com” is not this company's mailbox, even if the logo matches.\n\n**Manufactured urgency.** “Within 24 hours”, “today until 16:00”, “today only” are deadlines that exist in no real procedure. The false deadline removes the time for verification.\n\n**A request for data or money.** “Update your details”, “confirm the payment” or “download the voucher” point to one goal: information that lets the attacker enter an account or take money. A real bank never asks for your password by email.\n\n**The link that hides the mirror.** The link text and its destination can be two different things. The first part of the address shows who really owns the page.\n\n## A practical example\n\nA teacher receives an email from “a student's parent”: “I am in hospital, please send me my child's homework right away.” The message carries the correct school number and a “Download the schedule” link whose real address is a random page asking for the parent's name and a code sent to the phone. The doubt comes only from the fact that a hospital request should come by phone.\n\n## Four questions before you act\n\nBefore you open a link or reply, find answers to four questions: Who sent the message according to the domain? Is the request normal for this role? Why now and not tomorrow? Does another contact confirm this request? If one answer is missing, you do not act, you check.",
            "mk": "## Пораката имитира, не измамува\n\nФишинг имејлот не мора да изгледа стран. Тој го имитира рутината на работата: ја користи името на институцијата, го става логото и користи тон што го слушате секој ден. Изразот „според нашата политика“ е доволен пораката да изгледа нормална. Измамничкиот дел не се крие во начинот на пишување, туку во знаците што велат дека треба да се делува.\n\n## Четирите главни знаци\n\n**Доменот што имитира.** Прочитајте го доменот на испратениот, а не само името што се појавува пред зборот „од“. „plata@kormorimi-albanie.com“ не е пошта на оваа компанија, дури и ако логото се совпаѓа.\n\n**Вештаниот брзотеж.** „Во рок од 24 часа“, „денес до 16:00“, „само денес“ се рокови што не постојат во ниту еден вистински постапка. Лажниот рок го зема времето за проверка.\n\n**Барање за податоци или пари.** „Ажурирајте ги податоците“, „потврдете го плаќањето“ или „преземете го ваучерот“ укажуваат на една цел: податоците што му овозможуваат на напаѓачот да влезе во сметка или да земе пари. Вистинска банка никогаш не бара лозинка преку имејл.\n\n**Линкот што го прикрива огледалото.** Текстот на линкот и неговата одредиште можат да бидат две различни работи. Првиот дел од адресата покажува кој навистина го има сајтот.\n\n## Практичен пример\n\nНаставник добива имејл од „родител на ученикот“: „Сем во болница, ве молам испратете ги веднаш домашните задачи на детето.“ Пораката го содржи точниот број на училиштето и линк „Преземи го распоредот“, чија вистинска адреса е случајна страница што го бара името на родителот и код добиен на телефон. Сомнежот се јавува само од фактот дека барањето за луѓе во болница треба да доаѓа по телефон.\n\n## Четири прашања пред да се делува\n\nПред да отворите линк или да одговорите, побарајте одговор на четири прашања: Кој го испратил пораката според доменот? Дали барањето е нормално за оваа улога? Зошто сега, а не утре? Дали друг контакт го потврдува барањето? Ако недостига еден одговор, не се делува, се проверува.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Nga çfarë elementi duhet të niset kontrolli i një email-i që pretendon se vjen nga kompania juaj?",
                    "en": "Which element should you check first in an email that claims to come from your company?",
                    "mk": "Од кој елемент треба да започне проверката на имејл што тврди дека постои од вашата компанија?",
                },
                "scenario_md": {
                    "sq": "Emaili ka logon e kompanisë dhe emrin e një kolegu që njihni mirë.",
                    "en": "The email carries the company logo and the name of a colleague you know well.",
                    "mk": "Имејлот го содржи логото на компанијата и името на колега кого добро го знаете.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Domeni i vërtetë pas simbolit @, i lexuar nga e majta në të djathtë",
                            "en": "The real domain after the @ symbol, read from left to right",
                            "mk": "Вистинскиот домен по знакот @, прочитан одлево надесно",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Logoja që shfaqet në krye të mesazhit",
                            "en": "The logo shown at the top of the message",
                            "mk": "Логото што се прикажува на врвот на пораката",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Emri i dërguesit që shkruhet para simbolit @",
                            "en": "The sender's name written before the @ symbol",
                            "mk": "Името на испратениот што се пишува пред знакот @",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ngjyra dhe fonti i tekstit të mesazhit",
                            "en": "The colour and font of the message text",
                            "mk": "Бојата и фонтот на текстот на пораката",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Domeni tregon vërtetësinë e dërguesit. Ku gjendet: në pjesën “Katër shenjat kryesore”.",
                    "en": "The domain reveals the true sender. Find this: in the section “The four main signs”.",
                    "mk": "Доменот го открива вистинскиот испратени. Каде се наоѓа: во делот „Четирите главни знаци“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat nga këto janë shenja tipike të një email-i phishing? Zgjidh të gjitha që vlejnë.",
                    "en": "Which of these are typical signs of a phishing email? Select all that apply.",
                    "mk": "Кои од овае се типични знаци на фишинг имејл? Изберете ги сите што важат.",
                },
                "scenario_md": {
                    "sq": "Mesazhi përmban një afat kohor, një kërkesë për të dhëna dhe një lidhje me tekst tërthiq.",
                    "en": "The message contains a deadline, a request for data and a link with awkward text.",
                    "mk": "Пораката содржи рок, барање за податоци и линк со незгоден текст.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Domeni që i ngjan emrit të institucionit, por nuk është i saktë",
                            "en": "A domain that resembles the institution's name but is not it",
                            "mk": "Домен што личи на името на институцијата, но не е тоа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Afat i shkurtër që kërkon veprim brenda pak orësh",
                            "en": "A short deadline that demands action within a few hours",
                            "mk": "Краток рок што бара дејство во неколку часа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kërkesë për fjalëkalim, PIN ose kod që vjen me mesazh",
                            "en": "A request for a password, a PIN or a code sent by message",
                            "mk": "Барање за лозинка, PIN или код добиен по порака",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lidhje ku teksti i shfaqur nuk përputhet me adresën reale",
                            "en": "A link where the visible text does not match the real address",
                            "mk": "Линк каде прикажаниот текст не се совпаѓа со вистинската адреса",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Logoja e saktë e institucionit në krye të mesazhit",
                            "en": "The exact logo of the institution at the top of the message",
                            "mk": "Точното лого на институцијата на врвот на пораката",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Përmbledhje e shkurtër e buletinit të brendshëm",
                            "en": "A short summary of the internal newsletter",
                            "mk": "Краток извод од внатрешниот билтен",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Shenjat vijnë nga struktura, jo nga pamja. Ku gjendet: në pjesën “Katër shenjat kryesore”.",
                    "en": "The signs come from the structure, not the look. Find this: in the section “The four main signs”.",
                    "mk": "Знаците доаѓаат од структурата, не од изгледот. Каде се наоѓа: во делот „Четирите главни знаци“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një mësues merr email nga “prindi i nxënësit”: “Jam në spital, mësoni menjëherë detyrat e fëmijës.” Mesazhi ka një lidhje “Shkarko orarin”. Cili është veprimi i duhur?",
                    "en": "A teacher receives an email from “a student's parent”: “I am in hospital, please send me my child's homework right away.” The message carries a “Download the schedule” link. What is the correct action?",
                    "mk": "Наставник добива имејл од „родител на ученикот“: „Сем во болница, ве молам испратете ги веднаш домашните задачи.“ Пораката содржи линк „Преземи го распоредот“. Кој е вистинскиот постапок?",
                },
                "scenario_md": {
                    "sq": "Emaili përmban numrin e saktë të shkollës dhe emrin e saktë të nxënësit.",
                    "en": "The email contains the correct school number and the correct student name.",
                    "mk": "Имејлот го содржи точниот број на училиштето и точниот ученик.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Kontaktohet shkolla ose familja përmes një numri që ekziston tashmë, jo përmes lidhjes",
                            "en": "Contact the school or the family through a number you already have, not through the link",
                            "mk": "Се контактира училиштето или семејството преку број што веќе го имате, а не преку линкот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Klikohet lidhja për të parë çfarë kërkon",
                            "en": "The link is clicked to see what it asks for",
                            "mk": "Линкот се кликнува за да се види што бара",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Përgjigjet me të njëjtën urgjencë, duke ofruar ndihmë",
                            "en": "It is answered with the same urgency, offering help",
                            "mk": "Се одговара со истата итност, со понуда на помош",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Pyetja i përcillet një kolegu për mendim",
                            "en": "The question is forwarded to a colleague for an opinion",
                            "mk": "Прашањето се препраќува на колега за мислење",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Verifikimi kalon nga kanali që kemi ne. Ku gjendet: në pjesën “Shembull praktik”.",
                    "en": "Verification runs through the channel we have. Find this: in the section “A practical example”.",
                    "mk": "Проверката оди преку каналот што го имаме. Каде се наоѓа: во делот „Практичен пример“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Një email me logon të saktë dhe emër të saktë të kompanisë është gjithmonë i sigurt.",
                    "en": "An email with the correct logo and the correct company name is always safe.",
                    "mk": "Имејл со точно лого и точно име на компанијата секогаш е безбеден.",
                },
                "scenario_md": {
                    "sq": "Logotika dhe emri i kompanisë janë të sakta në rreshtin e parë.",
                    "en": "The logo and the company name in the header are accurate.",
                    "mk": "Логото и името на компанијата во заглавјето се точни.",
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
                    "sq": "Pamja e rremë e beson në logon dhe emrin. Ku gjendet: në pjesën “Mesazhi imiton, jo falsifikon”.",
                    "en": "The fake appearance relies on the logo and the name. Find this: in the section “The message imitates, it does not fake”.",
                    "mk": "Измамничкиот изглед се потпира врз логото и името. Каде се наоѓа: во делот „Пораката имитира, не измамува“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është mënyra më e sigurt për të parë ku çon një lidhje brenda një email-i?",
                    "en": "What is the safest way to see where a link inside an email actually leads?",
                    "mk": "Кој е најбезбедниот начин да се види каде води линкот во имејлот?",
                },
                "scenario_md": {
                    "sq": "Teksti i lidhjes thotë “Shkarko orarin”, por adresa nuk është e shfaqur.",
                    "en": "The link text says “Download the schedule”, but the address is not visible.",
                    "mk": "Текстот на линкот вели „Преземи го распоредот“, но адресата не е видлива.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Adresa kopjohet dhe shkruhet vetë në shiritin e adresës së browserit",
                            "en": "The address is copied and typed by hand into the browser's address bar",
                            "mk": "Адресата се копира и рачно се вне во лентата за адреси во прелистувачот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Klikohet lidhja dhe kontrollohet nëse faqja ka ikona të njohura",
                            "en": "The link is clicked and the page is checked for familiar icons",
                            "mk": "Линкот се кликнува и страницата се проверува за познати икони",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndiqet lidhja sepse dërguesi është i njohur",
                            "en": "The link is followed because the sender is known",
                            "mk": "Линкот се следи затоа што испратениот е познат",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Pyetet një koleg që ta hapë dhe të raportojë",
                            "en": "A colleague is asked to open it and report back",
                            "mk": "Се бара колега да го отвори и да извести",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Vetë adresa e plotë tregon pronarin e faqes. Ku gjendet: në pjesën “Katër shenjat kryesore”.",
                    "en": "Only the full address reveals the owner of the page. Find this: in the section “The four main signs”.",
                    "mk": "Само целата адреса го открива сопственикот на страницата. Каде се наоѓа: во делот „Четирите главни знаци“.",
                },
            },
        ],
    },
    {
        "slug": "domeni-dhe-lidhja",
        "index": 2,
        "duration_min": 6,
        "title": {
            "sq": "Verifikimi i domenit dhe i lidhjes",
            "en": "Verifying the domain and the link",
            "mk": "Проверка на доменот и на линкот",
        },
        "objectives": {
            "sq": [
                "Të lexojë adresën e plotë të një email-i dhe të dallojë emrin e shfaqur nga domeni i vërtetë.",
                "Të kontrollojë një lidhje pa e klikuar, duke parë adresën e vërtetë të faqes.",
                "Të verifikojë çdo kërkesë përmes një kanali që e zgjedh vetë, jo përmes mesazhit.",
            ],
            "en": [
                "To read the full address of an email and to tell the display name apart from the real domain.",
                "To check a link without clicking it, by looking at the real address of the page.",
                "To verify every request through a channel you choose yourself, not through the message.",
            ],
            "mk": [
                "Да го прочитаат целиот адрес на имејлот и да го разликуваат прикажаното име од вистинскиот домен.",
                "Да проверат линк без да го кликнат, со гледање на вистинската адреса на страницата.",
                "Да го проверат секое барање преку канал што го избираат сами, а не преку пораката.",
            ],
        },
        "body_md": {
            "sq": "## Fushat e adresës së fshehur\n\nNjë email ka më shumë se një adresë të dukshme: emrin e dërguesit, adresën e përgjigjes, lidhjet brenda mesazhit dhe emrin që nënshkruan mesazhin. Mashtruesit i mbajnë të gjitha këto, sepse njerëzit shikojnë vetëm atë që duket. Shembull, emri i shfaqur mund të jetë “Sektori i Burimeve Njerëzore”, ndërsa adresa reale të lexohet “burime@hr-portal-login.net”. Kjo nuk është gabim teknik, është sjellje e qëllimshme.\n\n## Si kontrollohet domeni i dërguesit\n\nKontrolli fillon duke lexuar adresën nga e majta në të djathtë, pjesën pas “@” deri te slash-i i parë. Kjo është domeni i vërtetë. Pastaj pyesni tri gjëra: a përputhet me domenin që e prisni për atë institucion? A fillon me https? A është adresa e përgjigjes e njëjtë me dërguesin? Nëse diçka nuk përputhet, emaili raportohet, jo përgjigjur.\n\n## Si kontrollohet një lidhje\n\nAskaj nga mesazhet nuk hapet vetëm sepse teksti i tij duket i sigurt. Zgjidhni lidhjen pa e klikuar dhe vendosni adresën në shiritin e adresës. Shfaqet adresa e plotë. Nëse fillon me http, jo https, ose përmban një domen që nuk i ngjan asnjë që përmend mesazhi, atëherë nuk hapet.\n\n## Shembull praktik\n\nNjë mësues merr email me subjektin “Ndryshim i orarit”, nga adresa “sekretaria@shkolla-shqiponie.info”, me një lidhje “Shkarko orarin e ri”. Fjala “shqiponie” është vetëm tekst brenda emrit të domenit, jo vetë domeni. Mësuesi nuk klikon, por hap kontaktet e shkollës që i ka tashmë në telefon dhe pyet sekretaren. Përgjigja: shkolla nuk ka ndryshim orari.\n\n## Parimi i verifikimit në kanal tjetër\n\nRregulli më i vlefshëm është i thjeshtë: një kërkesë verifikohet gjithmonë përmes një kanali që e zgjedhni ju, jo përmes kanali që vjen me mesazhin. Nëse mesazhi kërkon të hapni një lidhje për të verifikuar identitetin, ai po ju thotë të hapni derën për vjedhjen.",
            "en": "## The hidden fields of the address\n\nAn email carries more than one visible address: the sender's name, the reply-to address, the links inside the message and the signature. Attackers keep all of them, because people look only at what is visible. The display name may read “Human Resources Department”, while the real address reads “hr@hr-portal-login.net”. This is not a technical mistake; it is deliberate.\n\n## How to check the sender's domain\n\nStart by reading the address from left to right, the part after “@” up to the first slash. That is the real domain. Then ask three things: does it match the domain you expect for that institution? Does it start with https? Is the reply-to address the same as the sender? If anything does not match, the email gets reported, not answered.\n\n## How to check a link\n\nNo link is opened only because its text looks safe. Select the link without clicking it and place the address in the browser's address bar. The full address appears. If it starts with http instead of https, or contains a domain that resembles nothing in the message, then it is not opened.\n\n## A practical example\n\nA teacher receives an email titled “Schedule change”, from “secretary@school-shqiponie.info”, with a “Download the new schedule” link. The word “shqiponie” is only text inside the domain name, not the domain itself. The teacher does not click; instead they open the school contacts already on their phone and ask the secretary. The answer: the school has no schedule change.\n\n## The principle of verification through another channel\n\nThe most valuable rule is simple: a request is always verified through a channel you choose yourself, never through the channel that came with the message. If a message asks you to open a link to verify your identity, it is telling you to open the door for the thief.",
            "mk": "## Скриените полиња на адресата\n\nЕден имејл носи повеќе од една видлива адреса: името на испратениот, адресата за одговор, линковите во пораката и потписот. Напаѓачите ги одржуваат сите, затоа што луѓето гледаат само тоа што се видливо. Прикажаното име може да гласи „Оддел за човечки ресурси“, додека вистинската адреса е „hr@hr-portal-login.net“. Тоа не е техничка грешка, тоа е намерно.\n\n## Како да се провери доменот на испратениот\n\nПочнете со читање на адресата одлево надесно, делот по „@“ до првата коса црта. Тоа е вистинскиот домен. Потоа прашајте три работи: дали се совпаѓа со доменот што го очекувате за таа институција? Дали започнува со https? Дали адресата за одговор е иста како испратениот? Ако нешто не се совпаѓа, имејлот се пријавува, не се одговара.\n\n## Како да се провери линк\n\nНиту еден линк не се отвора само затоа што неговиот текст изгледа безбеден. Изберете го линкот без кликнување и ставете ја адресата во лентата за адреси. Се појавува целата адреса. Ако започнува со http наместо https, или содржи домен што не личи на ништо од пораката, тогаш не се отвора.\n\n## Практичен пример\n\nНаставник добива имејл со наслов „Промена на распоредот“, од „sekretaria@shkola-shqiponie.info“, со линк „Преземи го новиот распоред“. Зборот „shqiponie“ е само текст во името на доменот, а не самиот домен. Наставникот не кликнува, туку ги отвора контактите на училиштето што ги има веќе на својот телефон и го прашува секретарот. Одговорот: во училиштето нема промена на распоредот.\n\n## Принципот на проверка преку друг канал\n\nНајвредното правило е едноставно: барањето секогаш се проверува преку канал што го избирате сами, никогаш преку каналот што дошол со пораката. Ако пораката бара да отворите линк за да ја проверите идентитетот, таа ви вели да ја отворите вратата на крадецот.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Ku shkruhet domeni i vërtetë i dërguesit në një adresë email-i?",
                    "en": "Where in an email address is the real sender domain written?",
                    "mk": "Каде во адресата на имејлот се запишува вистинскиот домен на испратениот?",
                },
                "scenario_md": {
                    "sq": "Emri i shfaqur i dërguesit është “Drejtoria e Përgjithshme”, por adresa nuk është ajo që pritej.",
                    "en": "The display name of the sender is “General Directorate”, but the address is not the expected one.",
                    "mk": "Прикажаното име на испратениот е „Генерална управа“, но адресата не е очекуваната.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Pas simbolit @, deri te slash-i i parë ose fundi i adresës",
                            "en": "After the @ symbol, up to the first slash or the end of the address",
                            "mk": "По знакот @, до првата коса црта или до крајот на адресата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në rreshtin e subjektit të mesazhit",
                            "en": "In the subject line of the message",
                            "mk": "Во редот со насловот на пораката",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në emrin e shfaqur të dërguesit",
                            "en": "In the display name of the sender",
                            "mk": "Во прикажаното име на испратениот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në fund të paragrafit të parë të mesazhit",
                            "en": "At the end of the first paragraph of the message",
                            "mk": "На крајот на првиот пасус од пораката",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Domeni është pjesa pas @. Ku gjendet: në pjesën “Si kontrollohet domeni i dërguesit”.",
                    "en": "The domain is the part after the @. Find this: in the section “How to check the sender's domain”.",
                    "mk": "Доменот е делот по @. Каде се наоѓа: во делот „Како да се провери доменот на испратениот“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet kontrolluar te një adresë email-i para se të përgjigjeni? Zgjidh të gjitha që vlejnë.",
                    "en": "What should you check in an email address before you reply? Select all that apply.",
                    "mk": "Што треба да проверите во адресата на имејлот пред да одговорите? Изберете ги сите што важат.",
                },
                "scenario_md": {
                    "sq": "Adresa përmban një domen të panjohur dhe fjalë që duken si emër qyteti.",
                    "en": "The address contains an unfamiliar domain and a word that looks like a city name.",
                    "mk": "Адресата содржи непознат домен и збор што личи на име на град.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Domeni pas @ përputhet me domenin e njohur të institucionit",
                            "en": "The domain after the @ matches the known domain of the institution",
                            "mk": "Доменот по @ се совпаѓа со познатиот домен на институцијата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Adresa fillon me https dhe jo me http",
                            "en": "The address starts with https and not with http",
                            "mk": "Адресата започнува со https, а не со http",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Adresa ku përgjigjeti nuk është e njëjtë me dërguesin",
                            "en": "The reply-to address is not the same as the sender",
                            "mk": "Адресата за одговор не е иста со испратениот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ngjyra e tekstit të mesazhit është e njëjtë me atë të shkollës",
                            "en": "The colour of the message text is the same as the school's",
                            "mk": "Бојата на текстот на пораката е иста со оној на училиштето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Mesazhi përmend emra të punonjësve të njohur të institucionit",
                            "en": "The message mentions names of employees you know from the institution",
                            "mk": "Пораката ги споменува имињата на вработени што ги знаете во институцијата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kontrollet rreth adresës janë teknike, jo shkruese. Ku gjendet: në pjesën “Si kontrollohet domeni i dërguesit”.",
                    "en": "The checks around the address are technical, not wording. Find this: in the section “How to check the sender's domain”.",
                    "mk": "Проверките околу адресата се технички, не зборувачки. Каде се наоѓа: во делот „Како да се провери доменот на испратениот“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një mësues merr email me subjektin “Ndryshim i orarit” nga “sekretaria@shkolla-shqiponie.info”, me një lidhje “Shkarko orarin e ri”. Ku duhet kontrolluar më së pari nëse emaili është i vërtetë?",
                    "en": "A teacher receives an email titled “Schedule change” from “secretary@school-shqiponie.info” with a “Download the new schedule” link. Where should the teacher check first whether the email is genuine?",
                    "mk": "Наставник добива имејл со наслов „Промена на распоредот“ од „sekretaria@shkola-shqiponie.info“ со линк „Преземи го новиот распоред“. Каде прво треба да провери дали имејлот е вистински?",
                },
                "scenario_md": {
                    "sq": "Mesazhi është i qartë, i shkurtër dhe shumë i ngjashëm me mesazhet e vërteta të shkollës.",
                    "en": "The message is clear, short and very similar to the school's genuine messages.",
                    "mk": "Пораката е јасна, кратка и многу слична со вистинските пораки на училиштето.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Në kontaktet e shkollës që i ka tashmë, duke thirrur sekretaren",
                            "en": "In the school contacts already on the phone, by calling the secretary",
                            "mk": "Во контактите на училиштето што ги има веќе, со повик на секретарот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në lidhjen brenda emailit, duke e hapur për të parë logon",
                            "en": "In the link inside the email, by opening it to look at the logo",
                            "mk": "Во линкот во имејлот, со отворање за да се види логото",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në emrin e skedarit të bashkëngjitur me orarin",
                            "en": "In the name of the attached schedule file",
                            "mk": "Во името на прикачениот документ со распоредот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në numrin e telefonit që shfaqet në fund të mesazhit",
                            "en": "In the phone number shown at the end of the message",
                            "mk": "Во телефонскиот број што се прикажува на крајот на пораката",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kontrolli bëhet jashtë mesazhit. Ku gjendet: në pjesën “Shembull praktik”.",
                    "en": "The check happens outside the message. Find this: in the section “A practical example”.",
                    "mk": "Проверката се врши надвор од пораката. Каде се наоѓа: во делот „Практичен пример“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Nëse mesazhi kërkon të hapni një lidhje për të verifikuar identitetin tuaj, kjo është mënyra më e sigurt për të verifikuar.",
                    "en": "If a message asks you to open a link to verify your identity, that is the safest way to verify.",
                    "mk": "Ако пораката бара да отворите линк за да го проверите идентитетот, тоа е најбезбедниот начин на проверка.",
                },
                "scenario_md": {
                    "sq": "Mesazhi thotë se faqja e lidhjes është faqja zyrtare e institucionit.",
                    "en": "The message states that the linked page is the official page of the institution.",
                    "mk": "Пораката вели дека страницата на линкот е официјалната страница на институцијата.",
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
                    "sq": "Verifikimi bëhet jashtë mesazhit. Ku gjendet: në pjesën “Parimi i verifikimit në kanal tjetër”.",
                    "en": "Verification happens outside the message. Find this: in the section “The principle of verification through another channel”.",
                    "mk": "Проверката се врши надвор од пораката. Каде се наоѓа: во делот „Принципот на проверка преку друг канал“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Një lidhje çon te një faqe me një domen që nuk i ngjan emrit të institucionit. Çfarë duhet bërë?",
                    "en": "A link leads to a page whose domain does not resemble the institution's name. What should you do?",
                    "mk": "Линк води до страница со домен што не личи на името на институцијата. Што треба да направите?",
                },
                "scenario_md": {
                    "sq": "Faqe pretendon se është faqja e portalit të punonjësve të kompanisë.",
                    "en": "The page claims to be the employee portal page of the company.",
                    "mk": "Страницата се претставува како страница на порталот за вработени во компанијата.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të mos hapet dhe adresa të kontrollohet nga libri i institucionit ose aplikacioni zyrtar",
                            "en": "Not to open it and to check the address from the institution's booklet or the official app",
                            "mk": "Да не се отвори и адресата да се провери од брошурата на институцијата или од официјалната апликација",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të hapet sepse përmbajtja duket e saktë dhe e njohur",
                            "en": "To open it because the content looks correct and familiar",
                            "mk": "Да се отвори бидејќи содржината изгледа точна и позната",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të hapet në një dritar tjetër për të provuar nëse funksionon",
                            "en": "To open it in another window to test whether it works",
                            "mk": "Да се отвори во друг прозорец за да се провери дали работи",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të pyeset dikush në rrjetet sociale nëse faqja është e vërtetë",
                            "en": "To ask someone on social networks whether the page is genuine",
                            "mk": "Да се праша некој на социјалните мрежи дали страницата е вистинска",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Adresa e faqes kontrollohet nga burimi yt. Ku gjendet: në pjesën “Si kontrollohet një lidhje”.",
                    "en": "The page address is checked against your own source. Find this: in the section “How to check a link”.",
                    "mk": "Адресата на страницата се проверува од вашиот извор. Каде се наоѓа: во делот „Како да се провери линк“.",
                },
            },
        ],
    },
    {
        "slug": "vishing-dhe-smishing",
        "index": 3,
        "duration_min": 6,
        "title": {
            "sq": "Telefoni dhe mesazhet: vishing dhe smishing",
            "en": "Phone and messages: vishing and smishing",
            "mk": "Телефон и пораки: вишинг и смишинг",
        },
        "objectives": {
            "sq": [
                "Të dallojë skriptin tipik të vishing-ut: autoritet, urgjencë dhe kërkesë për të dhëna.",
                "Të njohë format tipike të smishing-ut në SMS dhe në mesazhe të menjëhershme.",
                "Të zbatoni rregullin që asnjë kërkesë për para ose kod nuk plotësohet brenda mesazhit.",
            ],
            "en": [
                "To spot the typical vishing script: authority, urgency and a request for data.",
                "To recognise typical smishing patterns in SMS and in instant messages.",
                "To apply the rule that no request for money or codes is fulfilled inside the message.",
            ],
            "mk": [
                "Да го препознаваат типичниот сценарио на вишингот: авторитет, итност и барање за податоци.",
                "Да ги препознаваат типичните форми на смишингот во SMS и во инстант пораки.",
                "Да го применат правилото дека ниту едно барање за пари или кодови не се исполнува во пораката.",
            ],
        },
        "body_md": {
            "sq": "## Mesazhi ka dalë nga email-i\n\nShumica e phishing-it nuk fillon me email, por me telefon ose mesazh tekstual. Kur dikush ju thërret dhe flet me zë të ëmbël, reagimi është më i shpejtë dhe më i besueshëm se kur lexoni një email. Telefoni jep tingull të autoritetit dhe lejon kundërpytje në kohë reale. Mesazhi i shkurtër duket i pakujdesur, prandaj pak njerëz e kontrollojnë.\n\n## Vishing: phishing-i në telefon\n\nSkripti tipik fillon me identifikimin e institucionit: përpunues i bankës, ndihmës teknik i kompanisë, policë. Pastaj vjen problemi që kërkon ndërhyrje menjëherë: llogaria u bllokua, karta u aktivizua, pajisja është e infektuar. Në fund, kërkesa për të dhëna: numrin e kartës, PIN-in, kodin që vjen me SMS, ose transferim para për “licencën”. Tri elemente e shoqërojnë: autoritet, urgjencë, sekret.\n\n## Smishing: phishing-i në mesazh\n\nMesazhi i shkurtër ka format të ndryshëm, por të njëjtin qëllim. Në shkollë: “Prind i nxënësit, fëmija juaj ka mbetur në klasë, konfirmoni këtu”. Në bankë: “Karta u bllokua, verifikoni brenda 2 orëve”. Shenjat janë të njëjtat: afat i shkurtër, lidhje që fshih pasqyren, kërkesë për të dhëna dhe ton urgjent. Mesazhet shkruhen me emrin tuaj, sepse adresa juaj është informacioni që krijon besim.\n\n## Shembull praktik\n\nNjë prind merr mesazh në WhatsApp nga numri i shkollës: “Sot nuk mbahet mësimi, konfirmoni këtu”, me lidhje që kërkon numrin e kartës dhe një kod bankor. Prindi nuk e njeh formën e mesazhit të vërtetë dhe nuk ka kontakt tjetër. Rregulli: hapni numrin e shkollës nga telefoni juaj dhe thirrni.\n\n## Si mbrohemi në telefon dhe mesazh\n\nKur vjen një kërkesë për të dhëna, nuk ndërtohet punë brenda mesazhit. Nuk thuhet asgjë për numrin e kartës, PIN-in ose kodin. Thirrni numrin që e keni ju ose kontrolloni në aplikacionin zyrtar. Edhe nëse thirrja vjen nga numri që i njihni, numri mund të jetë i maskuar ose i falsuar. Nëse kërkohen para të menjëhershme, ndalet dhe verifikohet.",
            "en": "## The message has left the email\n\nMost phishing starts with a phone call or a text message. When someone calls you in a friendly voice, you react faster and more trusting than when you read an email. The phone adds a tone of authority and allows real-time questions. A short mobile message looks careless, so few people check it.\n\n## Vishing: phishing over the phone\n\nThe typical script names the institution: a bank processor, a company support technician. Then comes a problem demanding immediate action: the account was blocked, the card deactivated, the device infected. At the end comes a request for data: the card number, the PIN, the code sent by SMS, or a money transfer for a “licence”. Three elements accompany it: authority, urgency, secrecy.\n\n## Smishing: phishing in messages\n\nA short message has another format but the same purpose. At school: “Parent of a student, your child stayed after class, confirm here”. At the bank: “Your card was blocked, verify within 2 hours”. The signs repeat: a short deadline, a link that hides the mirror, a request for data and an urgent tone. Messages carry your name, because that detail creates trust.\n\n## A practical example\n\nA parent receives a WhatsApp message from the school number: “No class today, confirm here”, with a link asking for the card number and a banking code. The parent knows neither the real format of school messages nor another contact. The rule is simple: call the school number from your own phone.\n\n## How we protect ourselves on the phone and in messages\n\nWhen a request for data arrives, no business is done inside the message. Nothing is said about the card number, the PIN or the code. Call the number you have yourself or check the official app. Even a number you know may be masked or spoofed. If money is demanded immediately, you stop and verify, always.",
            "mk": "## Пораката го напуштила имејлот\n\nПовеќето фишинг не започнува со имејл, туку со телефонски повик или кратка порака. Кога некој ви се јавува и зборува со пријатен глас, вашата реакција е побрза и поверлива отколку кога читате имејл. Телефонот додава тон на авторитет и овозможува прашања во реално време. Кратката мобилна порака изгледа невнимателна, па малку луѓе ја проверуваат.\n\n## Вишинг: фишинг преку телефон\n\nТипичниот сценарио започнува со наведување на институцијата: обработувач во банка, техничка поддршка во компанијата, полиција. Потоа следува проблемот што бара итна интервенција: сметката е блокирана, картата е деактивирана, уредот е заразен. На крајот доаѓа барањето за податоци: бројот на картата, ПИН-кодот, кодот што доаѓа по SMS или пренос пари за „лиценца“. Три елементи го придружуваат: авторитет, итност, тајност.\n\n## Смишинг: фишинг во пораки\n\nКратката порака има поинаков формат, но иста цел. Во училиште: „Родител на ученикот, вашето дете заостанува, потврдете тука“. Во банка: „Картата е блокирана, проверете во рок од 2 часа“. Знаците се исти: краток рок, линк што го прикрива огледалото, барање за податоци и итна интонација. Пораките се пишуваат со вашето име, бидејќи вашата адреса е деталот што создава доверба.\n\n## Практичен пример\n\nРодител добива порака на WhatsApp од бројот на училиштето: „Денес нема час, потврдете тука“, со линк што го бара бројот на картата и банкарски код. Родителот не ја знае вистинската форма на пораките од училиштето и нема друг контакт. Едноставното правило: отворете го бројот на училиштето од вашиот телефон и се јавете.\n\n## Како се заштитуваме преку телефон и во пораки\n\nКога пристига барање за податоци, не се врши никаква работа внатре во пораката. Не се кажува ништо за бројот на картата, ПИН-кодот или кодот. Јавтете на бројот што го имате сами или проверете во официјалната апликација. Дури и ако повикот доаѓа од број што го знаете, бројот може да е прикриен или имитиран. Ако се бараат пари веднаш, се застанува и секогаш се проверува.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse phishing-i në telefon është veçanërisht i rrezikshëm për një punonjës?",
                    "en": "Why is phishing over the phone especially dangerous for an employee?",
                    "mk": "Зошто фишингот преку телефон е особено опасен за вработен човек?",
                },
                "scenario_md": {
                    "sq": "Telefonata vjen nga një numër i panjohur, në orën 9:15, dhe zëri është i qetë dhe i sigurt.",
                    "en": "The call comes from an unknown number at 9:15, and the voice is calm and confident.",
                    "mk": "Повикот доаѓа од непознат број во 9:15, а гласот е тивок и сигурен.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Zëri krijon besim dhe nuk lë kohë për të kontrolluar adresën ose domenin",
                            "en": "The voice builds trust and leaves no time to check the address or the domain",
                            "mk": "Гласот создава доверба и не остава време за проверка на адресата или доменот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Telefoni nuk mund të ruajë historikë të mesazheve",
                            "en": "A phone cannot keep a message history",
                            "mk": "Телефонот не може да чува историја на пораките",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Telefonat nuk mund të lidhen me numra ndërkombëtarë",
                            "en": "Phones cannot call international numbers",
                            "mk": "Телефоните не можат да се поврзуваат со меѓународни броеви",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Njerëzit flasin gjithmonë më ngadalë në telefon",
                            "en": "People always speak more slowly on the phone",
                            "mk": "Луѓето секогаш зборуваат поспоно на телефон",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Telefoni i mbin hoqësinë e kontrollit të shkruar. Ku gjendet: në pjesën “Mesazhi ka dalë nga email-i”.",
                    "en": "The phone removes the written check. Find this: in the section “The message has left the email”.",
                    "mk": "Телефонот го отстранува писмениот контрола. Каде се наоѓа: во делот „Пораката го напуштила имејлот“.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë pjesë të skriptit tipik të vishing-ut? Zgjidh të gjitha që vlejnë.",
                    "en": "Which parts belong to the typical vishing script? Select all that apply.",
                    "mk": "Кои делови се вклучуваат во типичниот сценарио на вишингот? Изберете ги сите што важат.",
                },
                "scenario_md": {
                    "sq": "Thirrësi thotë se punon për bankën dhe se llogaria është bllokuar deri në mbrëmje.",
                    "en": "The caller says they work for a bank and that the account will stay blocked until the evening.",
                    "mk": "Повиквачот вели дека работи за банка и дека сметката ќе остане блокирана до вечерта.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Identifikimi si punonjës i një institucioni të njohur",
                            "en": "Identifying as a worker of a well-known institution",
                            "mk": "Претставување како вработен во добро позната институција",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Urgjenca që kërkon veprim të menjëhershëm",
                            "en": "Urgency that demands immediate action",
                            "mk": "Итност што бара итно дејство",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kërkesa për kod, PIN ose transferim të parave",
                            "en": "A request for a code, a PIN or a money transfer",
                            "mk": "Барање за код, ПИН или пренос на пари",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Numri i telefonit që shfaqet është numri zyrtar i institucionit",
                            "en": "The phone number shown is the official number of the institution",
                            "mk": "Прикажаниот телефонски број е официјалниот број на институцијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Mesazhi nuk përmban asnjë kërkesë për para",
                            "en": "The message contains no request for money",
                            "mk": "Пораката не содржи никакво барање за пари",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Skripti ndërtohet nga tri pjesë të njohura. Ku gjendet: në pjesën “Vishing: phishing-i në telefon”.",
                    "en": "The script is built from three known parts. Find this: in the section “Vishing: phishing over the phone”.",
                    "mk": "Сценариото се гради од три познати делови. Каде се наоѓа: во делот „Вишинг: фишинг преку телефон“.",
                },
            },
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një prind merr mesazh në WhatsApp nga numri i shkollës: “Sot nuk mbahet mësimi, konfirmoni këtu”, me lidhje që kërkon numrin e kartës dhe një kod bankor. Cili veprim është i saktë?",
                    "en": "A parent receives a WhatsApp message from the school number: “No class today, confirm here”, with a link that asks for the card number and a banking code. What is the right action?",
                    "mk": "Родител добива порака на WhatsApp од бројот на училиштето: „Денес нема час, потврдете тука“, со линк што го бара бројот на картата и банкарски код. Кој постапок е вистинскиот?",
                },
                "scenario_md": {
                    "sq": "Mesazhi përmban emrin e fëmijës dhe orarin e zakonshëm të njoftimeve.",
                    "en": "The message contains the child's name and the usual time for school notices.",
                    "mk": "Пораката го содржи името на детето и вообичаеното време за известувања на училиштето.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Thirret numri i shkollës nga telefoni personal dhe pyet drejtpërdrejt nëse ka njoftim",
                            "en": "The school number is called from the personal phone and the notice is asked about directly",
                            "mk": "Се јавува на бројот на училиштето од личниот телефон и се прашува директно дали има известување",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Klikohet lidhja për të parë çfarë kërkon",
                            "en": "The link is clicked to see what it asks for",
                            "mk": "Линкот се кликнува за да се види што бара",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Përgjigjet me emrin e fëmijës për të konfirmuar marrjen",
                            "en": "It is answered with the child's name to confirm receipt",
                            "mk": "Се одговара со името на детето за да се потврди примањето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Dërgohet pyetja te shokët e klasës që të kontrollojnë",
                            "en": "The question is sent to classroom friends to check",
                            "mk": "Прашањето се испраќа на соучениците за да проверат",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Numri që e keni ju zëvendëson numrin që vjen. Ku gjendet: në pjesën “Shembull praktik”.",
                    "en": "The number you have replaces the one that arrived. Find this: in the section “A practical example”.",
                    "mk": "Бројот што го имате го заменува оној што дошол. Каде се наоѓа: во делот „Практичен пример“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Numri i telefonit që shfaqet në mesazh të një banke është provë se banka ju ka kontaktuar.",
                    "en": "The phone number shown in a bank message proves that the bank contacted you.",
                    "mk": "Телефонскиот број што се прикажува во банкарска порака е доказ дека банката ве контактирала.",
                },
                "scenario_md": {
                    "sq": "Mesazhi përmend llogarinë tuaj dhe kërkon konfirmim brenda dy orëve.",
                    "en": "The message mentions your account and asks for confirmation within two hours.",
                    "mk": "Пораката ја споменува вашата сметка и бара потврда во рок од два часа.",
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
                    "sq": "Numri mund të maskohet ose të falsifikohet. Ku gjendet: në pjesën “Si mbrohemi në telefon dhe mesazh”.",
                    "en": "A number can be masked or spoofed. Find this: in the section “How we protect ourselves on the phone and in messages”.",
                    "mk": "Бројот може да биде прикриен или имитиран. Каде се наоѓа: во делот „Како се заштитуваме преку телефон и во пораки“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Nëpunësi ju thërret dhe kërkon kodin që sapo erdhi me SMS për të verifikuar “profilin” e punës. Çfarë bëni?",
                    "en": "A colleague calls and asks for the code that just arrived by SMS to verify a “work profile”. What do you do?",
                    "mk": "Колега ви се јавува и бара кодот што токму дошол по SMS за да го провери „работниот профил“. Што правите?",
                },
                "scenario_md": {
                    "sq": "Thirrësi nuk jep emër mbiemër dhe thotë se është nga një ekip tjetër.",
                    "en": "The caller gives no name and says they are from another team.",
                    "mk": "Повиквачот не дава име и претставува дека е од друг тим.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Nuk jepet kodi dhe thirrni numrin e punës që e keni ju",
                            "en": "The code is not given and you call the work number you have yourself",
                            "mk": "Кодот не се дава и се јавувате на работниот број што го имате сами",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Jepet kodi, sepse kodi tregon se mesazhi ishte i vërtetë",
                            "en": "The code is given, because the code shows the message was genuine",
                            "mk": "Кодот се дава, бидејќи кодот покажува дека пораката била вистинска",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Jepet vetëm gjysma e parë e kodit për të provuar",
                            "en": "Only the first half of the code is given to test it",
                            "mk": "Се дава само првата половина од кодот за да се испроба",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Pyetet kush është në pamje para se të jepet kodi",
                            "en": "You ask who is on the line before giving the code",
                            "mk": "Се прашува кој е на линија пред да се даде кодот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Askush nuk ka të drejtë kodi. Ku gjendet: në pjesën “Si mbrohemi në telefon dhe mesazh”.",
                    "en": "Nobody has a right to the code. Find this: in the section “How we protect ourselves on the phone and in messages”.",
                    "mk": "Никој нема право на кодот. Каде се наоѓа: во делот „Како се заштитуваме преку телефон и во пораки“.",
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
            "sq": "Një punonjës merr kërkesë për të ndryshuar të dhënat bankare nga një mesazh. Cili është rregulli i saktë?",
            "en": "An employee receives a request to change bank details through a message. What is the correct rule?",
            "mk": "Вработен добива барање за промена на банкарски податоци преку порака. Кој е правилното правило?",
        },
        "scenario_md": {
            "sq": "Mesazhi vjen nga adresa e dukshme e kontrollit të cilës dërgon ndryshimet gjatë gjendjes së jashtëme.",
            "en": "The message comes from the visible address of the person who sends changes while on leave.",
            "mk": "Пораката доаѓа од видливиот адрес на контролерот што испраќа промени за време на отсутство.",
        },
        "options": [
            {
                "label": {
                    "sq": "Kërkesa nuk plotësohet nga mesazhi; ndryshimi bëhet nga kanali zyrtar i punës",
                    "en": "The request is not carried out from the message; the change is made through the official work channel",
                    "mk": "Барањето не се исполнува од пораката; промената се прави преку официјалниот работен канал",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Ndryshimi bëhet nëse mesazhi përmban logon e punës",
                    "en": "The change is made if the message carries the work logo",
                    "mk": "Промената се прави ако пораката го содржи работното лого",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Ndryshimi bëhet nëse kërkesa vjen brenda orarit të punës",
                    "en": "The change is made if the request arrives during working hours",
                    "mk": "Промената се прави ако барањето пристигне во работното време",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Ndryshimi bëhet për shuma të vogla, pa nevojë për verifikim",
                    "en": "The change is made for small amounts, with no need to verify",
                    "mk": "Промената се прави за мали износи, без потреба за проверка",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Ndryshimet zbatohen nga burimi zyrtar. Ku gjendet: në pjesën “Parimi i verifikimit në kanal tjetër”.",
            "en": "Changes are applied from the official source. Find this: in the section “The principle of verification through another channel”.",
            "mk": "Промените се применуваат од официјалниот извор. Каде се наоѓа: во делот „Принципот на проверка преку друг канал“.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cilat janë shenja që tregojnë se një mesazh është phishing, pavarësisht nga ku vjen? Zgjidh të gjitha që vlejnë.",
            "en": "Which signs show that a message is phishing, no matter where it comes from? Select all that apply.",
            "mk": "Кои знаци покажуваат дека пораката е фишинг, без оглед на тоа од каде доаѓа? Изберете ги сите што важат.",
        },
        "scenario_md": {
            "sq": "Mesazhi vjen nga një kanal i panjohur dhe përmban një afat kohor të shkurtër.",
            "en": "The message comes from an unknown channel and contains a short deadline.",
            "mk": "Пораката доаѓа од непознат канал и содржи краток рок.",
        },
        "options": [
            {
                "label": {
                    "sq": "Afat kohor që shtohet për të hequr kohën e kontrollit",
                    "en": "A deadline added to remove the time for checking",
                    "mk": "Рок додаден за да го отстрани времето за проверка",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Lidhje që fshih adresën e vërtetë të faqes",
                    "en": "A link that hides the real address of the page",
                    "mk": "Линк што ја прикрива вистинската адреса на страницата",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Kërkesë për kod, fjalëkalim ose PIN",
                    "en": "A request for a code, a password or a PIN",
                    "mk": "Барање за код, лозинка или ПИН",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Përdorimi i shkronjave të mëdha në subjekt",
                    "en": "The use of capital letters in the subject",
                    "mk": "Употребата на големи букви во насловот",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Gjatësia e mesazhit dhe numri i fjalëve",
                    "en": "The length of the message and the number of words",
                    "mk": "Должината на пораката и бројот на зборови",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Tri shenja të njëjtat në çdo kanal. Ku gjendet: në pjesën “Katër shenjat kryesore”.",
            "en": "The same three signs in every channel. Find this: in the section “The four main signs”.",
            "mk": "Истите три знаци во секој канал. Каде се наоѓа: во делот „Четирите главни знаци“.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Një nxënës merr mesazh: “Uregull i ri i shkollës: paguaje 5 euro në këtë lidhje për të ruajtur vendin në klasë”, me afat deri nesër. Cili është veprimi i duhur?",
            "en": "A student receives a message: “New school rule: pay 5 euros on this link to keep your place in the class”, with a deadline of tomorrow. What is the correct action?",
            "mk": "Ученик добива порака: „Ново правило во училиштето: платете 5 евра на овој линк за да го задржите местото во одделението“, со рок до утре. Кој е вистинскиот постапок?",
        },
        "scenario_md": {
            "sq": "Mesazhi përmban emrin e shkollës dhe logon, dhe duket për një nxënës të vetëm.",
            "en": "The message contains the school name and the logo, and looks aimed at a single student.",
            "mk": "Пораката го содржи името и логото на училиштето и изгледа насочена кон еден ученик.",
        },
        "options": [
            {
                "label": {
                    "sq": "Nuk paguhet dhe pyetet mësuesi ose nënxënësi të kontrollojë nëse ekziston ky rregull",
                    "en": "Nothing is paid and the teacher or classmates are asked to check whether this rule exists",
                    "mk": "Не се плаќа и се прашува наставникот или соучениците да проверат дали постои такво правило",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Paguhet, sepse shuma është e ulët dhe rreziku i vogël",
                    "en": "It is paid, because the amount is small and the risk is low",
                    "mk": "Се плаќа, бидејќи износот е мал и ризикот е мал",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Paguhet gjysma për të provuar nëse faqja është e vërtetë",
                    "en": "Half is paid to test whether the page is genuine",
                    "mk": "Се плаќа половината за да се провери дали страницата е вистинска",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Dërgohet mesazh më tej te shokët që ta shohin",
                    "en": "The message is forwarded to friends so they can look at it",
                    "mk": "Пораката се препраќа на пријателите да ја видат",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Rregulli i rremë kontrollohet jashtë mesazhit. Ku gjendet: në pjesën “Parimi i verifikimit në kanal tjetër”.",
            "en": "The false rule is checked outside the message. Find this: in the section “The principle of verification through another channel”.",
            "mk": "Лажното правило се проверува надвор од пораката. Каде се наоѓа: во делот „Принципот на проверка преку друг канал“.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Nëse një mesazh përmend emrin tuaj dhe informacionet personale, atëherë me siguri ka ardhur nga personi që thuhet.",
            "en": "If a message mentions your name and personal details, it has certainly come from the person it names.",
            "mk": "Ако пораката ги споменува вашето име и личните податоци, тогаш секако дошла од лицето што се наведува.",
        },
        "scenario_md": {
            "sq": "Mesazhi përmend shkollën, klasën dhe orarin që mësuesi e ka dhënë javën e kaluar.",
            "en": "The message mentions the school, the class and the schedule the teacher gave last week.",
            "mk": "Пораката ги споменува училиштето, одделението и распоредот што наставникот го дал минатата недела.",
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
            "sq": "Të dhënat personale janë të lehta për t'u gjetur. Ku gjendet: në pjesën “Smishing: phishing-i në mesazh”.",
            "en": "Personal details are easy to find. Find this: in the section “Smishing: phishing in messages”.",
            "mk": "Личните податоци се лесно наоѓаат. Каде се наоѓа: во делот „Смишинг: фишинг во пораки“.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Një punonjës merr telefonat nga numri zyrtar i informacionit teknik dhe kërkohet të hapet një faqe për “riparim të sistemit”. Çfarë duhet bërë?",
            "en": "An employee receives a call from the official technical support number and is asked to open a page for a “system repair”. What should be done?",
            "mk": "Вработен добива повик од официјалниот број на техничката поддршка и од него се бара да отвори страница за „поправка на системот“. Што треба да се направи?",
        },
        "scenario_md": {
            "sq": "Numri që shfaqet është numri i printuar në udhëzuesin e punonjësve të rinj.",
            "en": "The number shown is the number printed in the onboarding guide for new employees.",
            "mk": "Прикажаниот број е бројот испечатен во водичот за новите вработени.",
        },
        "options": [
            {
                "label": {
                    "sq": "Kërkesa kontrollohet nga ekipi yt ose nga faqja zyrtare e punës, jo nga mesazhi",
                    "en": "The request is checked with your own team or on the official work page, not from the message",
                    "mk": "Барањето се проверува со вашиот тим или на официјалната работна страница, а не од пораката",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Faqja hapet sepse numri i telefonit është zyrtar",
                    "en": "The page is opened because the phone number is official",
                    "mk": "Страницата се отвори бидејќи телефонскиот број е официјален",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Futet fjalëkalimi për të shpejtuar ndihmën",
                    "en": "The password is entered to speed up the help",
                    "mk": "Се внесува лозинката за да се забрза помошта",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Kërkohet që thirrësi të dërgojë me email të njëjtën kërkesë",
                    "en": "The caller is asked to send the same request by email",
                    "mk": "Се бара од повиквачот да го испрати истото барање по имејл",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Numri zyrtar nuk e zëvendëson kontrollin. Ku gjendet: në pjesën “Vishing: phishing-i në telefon”.",
            "en": "An official number does not replace verification. Find this: in the section “Vishing: phishing over the phone”.",
            "mk": "Официјалниот број не ја заменува проверката. Каде се наоѓа: во делот „Вишинг: фишинг преку телефон“.",
        },
    },
]
