"""Moduli m3-tedhenat — Të dhënat dhe backup-et."""

LESSONS = [
    {
        "slug": "te-dhenat-sensitive",
        "index": 1,
        "duration_min": 6,
        "title": {
            "sq": "Çfarë është e dhëna sensitive dhe pse kërkon kujdes",
            "en": "What Is Sensitive Data and Why It Needs Care",
            "mk": "Што е чувствителен податок и зошто бара грижа",
        },
        "objectives": {
            "sq": [
                "Të identifikoshë llojet e të dhënave sensitive dhe ku qëndrojnë brenda një organizate.",
                "Të shpjegoshë pse të dhënat personale dhe të sekretitive kërkojnë kontroll të veçantë.",
                "Të zbatoshë tri të drejtat themelore të qasjes ndaj të dhënave.",
            ],
            "en": [
                "Identify the types of sensitive data and where they live inside an organisation.",
                "Explain why personal and confidential data require special handling.",
                "Apply the three basic rights of access to data.",
            ],
            "mk": [
                "Да ги идентификувате видовите на чувствителни податоци и каде се наоѓаат во една организација.",
                "Да објасните зошто личните и доверливи податоци бараат специјално постапување.",
                "Да ги примените трите основни права на пристап до податоците.",
            ],
        },
        "body_md": {
            "sq": "## Çfarë është e dhëna sensitive\n\nE dhëna sensitive është çdo informacion që, nëse humbet ose ekspozohet, mund të shkaktojë dëm te personi ose te organizata. Kjo përfshin të dhëna personale (emër, adresë, numër personal, datëlindje), të dhëna financiare (numra kartash, llogari bankare), të dhëna shëndetësi, fjalëkalime pune dhe çdo kombinim tyre. Kur lidhen me një person të identifikueshëm, quhen të dhëna personale dhe kanë detyrime të veçanta: nuk ndryshohen, nuk fshihen dhe nuk përdoren për qëllime të tjera pa arsye legjitime e të dokumentuar.\n\n## Ku qëndrojnë këto të dhëna\n\nNë një organizatë të dhënat nuk qëndrojnë vetëm në një vend: i gjejnë te laptopët, telefonat, tabletët, posta elektronike, mesazhet, serverët e skedarëve, sistemet e arkivit dhe pajisjet e jashtme që lidhen me rrjetin. Edhe kopjitë numërojnë: një faqe e printuar, një backup i vjetër pa kriptim. E njëjta e dhëna është aq e rrezikshme sa herë ka kopje.\n\n## Tre të drejtat themelore\n\nKush hyn në sistemet e organizatës merr tre detyrime: të qaset vetëm në atë që i duhet për punën, ta mbajë informacionin në gjendje të sigurt dhe ta mos shpërndajë jashtë organizatës pa autorizim. Nëse një punonjës merr një listë me të dhëna klientësh dhe e dërgon në emailin personal, ka shkaktuar incident sigurie edhe pa qëllim të keq.\n\n## Shembull praktik\n\nNjë punonjës shitjeje ruajt skedarin me të dhëna klientësh në desktop, e kopjoi në një stilol blu me USB për një takim dhe e fshiu nga emaili, jo nga USB-ja. Dy muaj më vonë stilol blu dhe USB-ja i gëjten një punëtorit të lirë, që i la në sallë. Rezultati: të dhëna jashtë çdo kontrolli, pa asnjë shkak teknik.\n\n## Si mbrohet informacioni\n\nMbrojtja nuk vjen nga një masë e vetme: klasifikimi i informacionit, kufizimi i qasjes, kriptimi, mbikëqyrja dhe backup-et e planifikuara punojnë së bashku. Ky leksion vendos bazën — çfarë do të thotë 'sensitive' dhe pse rregullat ekzistojnë.",
            "en": "## What Sensitive Data Means\n\nSensitive data is any information that, if lost or exposed, could harm a person or the organisation. It includes personal data (names, addresses, personal numbers, dates of birth), financial data (card numbers, bank accounts), health data, work passwords and any combination of these. When it relates to an identifiable person it is called personal data and carries special duties: it must not be changed, erased or reused for other purposes without a legitimate and documented reason.\n\n## Where the Data Lives\n\nInside an organisation, data is not kept in one place: staff and students find it on laptops, phones, tablets, in email, in chat messages, on file servers, in document systems and on removable devices connected to the network. Copies count too: a printed sheet, an old unencrypted backup. A piece of data is only as risky as the number of copies that exist.\n\n## Three Basic Rights\n\nEveryone entering the organisation's systems takes on three duties: access only what the job requires, keep information in a safe state, and do not pass data outside without authorisation. An employee who sends a spreadsheet of client records to personal email has created a security incident, even without bad intent.\n\n## Practical Example\n\nA sales employee saved a client data file on the desktop, copied it to a USB stick for a meeting and deleted it from email but not from the stick. Two months later the USB stick and the drive reached a freelance contractor, who left them on a desk. The result: data outside anyone's control, with no technical cause.\n\n## How Information Is Protected\n\nProtection never comes from a single measure: classification, access control, encryption, monitoring and planned backups work together. This lesson sets the foundation — what 'sensitive' means and why the rules exist.",
            "mk": "## Што е чувствителен податок\n\nЧувствителен податок е секоја информација која, ако се изгуби или изложи, може да нанесе штета на лице или на организацијата. Тоа се лични податоци (име, адреса, личен број, датум на раѓање), финансиски податоци (броеви на карти, банковски сметки), здравствени податоци, работни лозинки и секоја нивна комбинација. Кога се однесуваат на препознатливо лице, се викаат лични податоци и носат специјални обврски: не смеат да се менуваат, бришат или употребуваат за други намени без легитимна и документирана причина.\n\n## Каде се наоѓаат податоците\n\nВо една организација податоците не се чуваат на едно место: вработените и студентите ги наоѓаат на лаптопи, телефони, таблети, во електронска пошта, во пораки, на сервери за датотеки, во системи за документи и на преносни уреди поврзани со мрежата. Важат и копиите: испечатен лист, стар нешифриран бекап. Еден податок е толку ризичен колку што има копии од него.\n\n## Три основни права\n\nСекој што внесува во системите на организацијата презема три обврски: пристап само кон тоа што му е потребно за работата, чување на информациите во безбедно состојба и неширење надвор без овластување. Вработен што праќа табела со податоци за клиенти на лична пошта создал е инцидент без оглед на намерата.\n\n## Практичен пример\n\nПродавач го зачуваше датотеката на работниот стол, ја копира на флеш меморија за една средба и ја избриша од поштата, но не и од флешката. По два месеци, флешката и дискот стигнаа кај надворешен извршител, кој ги остави на биро. Резултат: податоци надвор од секој контрол, без никаков технички признак.\n\n## Како се заштитуваат информациите\n\nЗаштитата никогаш не доаѓа од една мерка: класификација, контрола на пристапот, шифрирање, надгледување и планирани бекапи работат заедно. Овој урок го поставува темелот — што значи 'чувствително' и зошто правилата постојат.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cila nga të mëposhtmet është e dhëna sensitive sipas kuptimin e këtij moduli?",
                    "en": "Which of the following is sensitive data according to this module?",
                    "mk": "Според овој модул, кое од следновоето е чувствителен податок?",
                },
                "scenario_md": {
                    "sq": "Një punonjës pranon një listë me numra të kartave bankare të klientëve për një procedurë verifikimi.",
                    "en": "A staff member receives a list of customer bank card numbers for a verification procedure.",
                    "mk": "Еден вработен добива список со броеви на банковски карти на клиенти за постапка за верификација.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Lista me numrat e kartave bankare të klientëve",
                            "en": "The list of customer bank card numbers",
                            "mk": "Списокот со броеви на банковски карти на клиентите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Menuja e kantierit të ndërtimit",
                            "en": "The canteen menu",
                            "mk": "Менито на кантината на градилиштето",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Orari i takimeve të brendshme",
                            "en": "The schedule of internal meetings",
                            "mk": "Распоредот на внатрешните состанци",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Banneri i brendshëm i kompanisë",
                            "en": "The company internal banner",
                            "mk": "Внатрешниот банер на компанијата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Numrat e kartave bankare janë të dhëna financiare, ndërsa pjesa tjetër nuk është sensitive. Ku gjendet: pjesa 'Çfarë është e dhëna sensitive'.",
                    "en": "Bank card numbers are financial data, while the others are not sensitive. Find this: the 'What Sensitive Data Means' section.",
                    "mk": "Броевите на банковски карти се финансиски податоци, а останатите не се чувствителни. Каде се наоѓа: делот „Што е чувствителен податок“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cili janë vendet ku mund të gjenden të dhënat e një organizate?",
                    "en": "Where can an organisation's data be found?",
                    "mk": "Каде можат да се наоѓаат податоците на една организација?",
                },
                "scenario_md": {
                    "sq": "Një auditues po kontrollon ku mund të ketë mbetur informacion i klasifikuar pas një projekti.",
                    "en": "An auditor is checking where classified information might have remained after a project.",
                    "mk": "Еден ревизор проверува каде може да останала класифицирани информации по еден проект.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Në serverat e skedarëve dhe në pajisjet e rrjetit",
                            "en": "On file servers and networked devices",
                            "mk": "На серверите за датотеки и на мрежните уреди",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në mesazhet dhe në postën elektronike",
                            "en": "In chat messages and email",
                            "mk": "Во пораките и во електронската пошта",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në kopjet e ruajtura, si backup-et e vjetra",
                            "en": "In saved copies, such as old backups",
                            "mk": "Во зачуваните копии, како старите бекапи",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Vetëm në serverin qendror të organizatës",
                            "en": "Only on the organisation's central server",
                            "mk": "Само на централниот сервер на организацијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Vetëm në arkivin fizik të dokumenteve",
                            "en": "Only in the physical document archive",
                            "mk": "Само во физичкиот архив на документите",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Të dhënat ekzistojnë në shumë vende dhe në çdo kopje të tyre. Ku gjendet: pjesa 'Ku qëndrojnë këto të dhëna'.",
                    "en": "Data exists in many places, including every copy of it. Find this: the 'Where the Data Lives' section.",
                    "mk": "Податоците постојат на многу места, вклучително во секоја копија. Каде се наоѓа: делот „Каде се наоѓаат податоците“.",
                },
            },
            {
                "type": "scenario",
                "points": 15,
                "prompt": {
                    "sq": "Çfarë duhet të bëjë punonjësi pasi dëgjon se një skedar me të dhëna klientësh i është dërguar gabimisht në emailin personal?",
                    "en": "What should the employee do after learning a file with customer data was mistakenly sent to their personal email?",
                    "mk": "Што треба да направи вработениот откако дознал дека датотека со податоци за клиенти била погрешно испратена на неговата лична пошта?",
                },
                "scenario_md": {
                    "sq": "Një punonjës dërgon me gabim një skedar Excel me të dhëna identifikimi të klientëve në emailin e tij personal, ndërkohë që i pari e ka provuar vetë nëse dosja është mbyllur. Ai nuk i thotë askujt dhe pret që gabimi të mos vihet re.",
                    "en": "An employee mistakenly sends an Excel file with customer identity data to their personal email, after first checking that the folder was closed. They tell nobody and assume the mistake will go unnoticed.",
                    "mk": "Еден вработен погрешно испраќа Excel датотека со податоци за идентификација на клиенти на својата лична пошта, откако претходно проверил дали папката е затворена. Тој не кажува ниту на кого и се надева дека грешката нема да се забележи.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të raportojë menjëherë incidentin, ta fshijë të dhënën dhe të ndjekë procedurën e organizatës",
                            "en": "Report the incident immediately, delete the data and follow the organisation's procedure",
                            "mk": "Веднаш да го пријави инцидентот, да ги избрише податоците и да ја следи процедурата на организацијата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të presë një muaj dhe të shpresojë se askush nuk e ka parë",
                            "en": "Wait a month and hope nobody noticed",
                            "mk": "Да почека еден месец и да се надева дека никој не го забележал",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të krijojë një kopje të dytë për siguri dhe ta mbajë në email",
                            "en": "Create a second copy for safety and keep it in email",
                            "mk": "Да создаде втора копија за сигурност и да ја чува во поштата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshonë vetëm emrin e skedarit dhe ta dërgojë përsëri",
                            "en": "Only rename the file and send it again",
                            "mk": "Да го промени само името на датотеката и да ја испрати повторно",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Dërgimi i gabim i të dhënave është incident sigurie që duhet raportuar menjëherë. Ku gjendet: pjesa 'Tre të drejtat themelore'.",
                    "en": "A mistaken data send is a security incident and must be reported at once. Find this: the 'Three Basic Rights' section.",
                    "mk": "Погрешно испратени податоци се инцидент и мора да се пријави веднаш. Каде се наоѓа: делот „Три основни права“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Është e vërtetë se një e dhëna është vetëm aq e rrezikshme sa numri i kopjeve të saj.",
                    "en": "It is true that a piece of data is only as risky as the number of copies that exist.",
                    "mk": "Точно е дека еден податок е толку ризичен колку бројот на неговите копии.",
                },
                "scenario_md": {
                    "sq": "Një student mendon se fshirja e një skedari nga laptopi e zgjidh plotësisht problemin.",
                    "en": "A student believes that deleting a file from the laptop fully solves the problem.",
                    "mk": "Еден студент мисли дека бришењето на датотеката од лаптопот целосно го решава проблемот.",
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
                    "sq": "Kopjet shtesë rrisin rrezikun, sepse çdo kopje është pikë sulmi tjetër. Ku gjendet: pjesa 'Ku qëndrojnë këto të dhëna'.",
                    "en": "Extra copies increase the risk because each one is another attack point. Find this: the 'Where the Data Lives' section.",
                    "mk": "Додадните копии го зголемуваат ризикот, бидејќи секоја е нова точка на напад. Каде се наоѓа: делот „Каде се наоѓаат податоците“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është kuptimi i saktë i 'të drejtës së qasjes' sipas modulit?",
                    "en": "What is the correct meaning of the 'right of access' in this module?",
                    "mk": "Што е точниот значење на „правото на пристап“ според модулот?",
                },
                "scenario_md": {
                    "sq": "Një punonjës i thërret nga një koleg për një skedar të listës së pagave për një projekt që nuk i përket.",
                    "en": "A colleague asks an employee for the payroll list file for an unrelated project.",
                    "mk": "Еден колега бара од вработен датотеката со листата на плати за неповрзан проект.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Qasje vetëm në të dhënat që nevojiten për punën e tyre",
                            "en": "Access only to the data needed for their own work",
                            "mk": "Пристап само до податоците што им се потребни за нивната работа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Qasje i plotë në çdo sistem të organizatës për lehtësi",
                            "en": "Full access to every system for convenience",
                            "mk": "Целосен пристап до сите системи за практичност",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Qasje vetëm te përmbajtja që është publike",
                            "en": "Access only to content that is public",
                            "mk": "Пристап само до содржината што е јавна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Qasje pasi të kërkohet leje nga menaxhmenti",
                            "en": "Access once management permission is requested",
                            "mk": "Пристап откако ќе се побара дозвола од менаџментот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Parimi i qasjes së bazë në nevojë kufizon qasjen vetëm te ajo që duhet për punën. Ku gjendet: pjesa 'Tre të drejtat themelore'.",
                    "en": "The need-to-know principle limits access to what the job requires. Find this: the 'Three Basic Rights' section.",
                    "mk": "Принципот на потреба од знаење го ограничува пристапот на тоа што го бара работата. Каде се наоѓа: делот „Три основни права“.",
                },
            },
        ],
    },
    {
        "slug": "backupet-321",
        "index": 2,
        "duration_min": 7,
        "title": {
            "sq": "Backup-et: rregulli 3-2-1 dhe planifikimi i rikuperimit",
            "en": "Backups: The 3-2-1 Rule and Recovery Planning",
            "mk": "Бекапи: правилото 3-2-1 и планирањето на враќање",
        },
        "objectives": {
            "sq": [
                "Të aplikoshë rregullin 3-2-1 për backup-et e organizatës.",
                "Të dalloshë backup-et nga sinkronizimi dhe të shpjegoshë rreziqet e sinkronizimit.",
                "Të shpjegoshë pse backup-et nuk janë të dobishme pa një plan rikuperimi të testuar.",
            ],
            "en": [
                "Apply the 3-2-1 rule to the organisation's backups.",
                "Distinguish backups from synchronisation and explain the risks of synchronisation.",
                "Explain why backups are not useful without a tested recovery plan.",
            ],
            "mk": [
                "Да го примените правилото 3-2-1 за бекапите на организацијата.",
                "Да ги разликувате бекапите од синхронизацијата и да ги објасните ризиците на синхронизацијата.",
                "Да објасните зошто бекапите не се корисни без тестиран план за враќање.",
            ],
        },
        "body_md": {
            "sq": "## Çfarë është backup\n\nBackup është një kopje e pavarur e të dhënave, e ruajtur dikur tjetër ku origjinali, që rikthehet kur origjinali humbet ose korrumptoshet. Fjalët kyçe: pavarur dhe e rikthyeshme. Backup-et mbrojnë nga dështimet njerëzore: fshirje aksidentale, pajisje që prishen, virus, ransomware, punonjës që merr me vete të vetmin kopje.\n\n## Rregulli 3-2-1\n\nRregulli kërkon tri gjëra: tre kopje të të dhënave (origjinali plus dy backup-e), në dy media të ndryshme, dhe një kopije jashtë vendit të organizatës (offsite). Tri, sepse një aksident prek të gjitha pajisjet në të njëjtin vend; dy media, sepse defekti i diskut nuk ndalohet me të dytin; offsite, sepse backup-i pranë origjinalit nuk mbron asgjë.\n\n## Backup kundër sinkronizimit\n\nSinkronizimi e bën të njëjtin skedar të duket në disa pajisje. Nëse skedari fshihet ose infektohet, sinkronizimi e shtrin gjithçka njësoj kudo. Prandaj sinkronizimi është i shkëlqyer për punë dhe katastrofë për backup: nuk mbron nga fshirja, e përsërit. Backup-i ruan versionet e vjetra, kështu që kthehesh në një pikë të pastër.\n\n## Shembull praktik\n\nNjë punonjës ruajt të dhëna furnitorësh në dosje të sinkronizuar me cloud-in. Javën tjetër, malware kryqëzues enkriptoi skedarët dhe sinkronizimi e shtriu ndryshimin në çdo pajisje. Pa backup të veçantë në duar të dikujt tjetër, të dhënat ekzistojnë vetëm të enkriptuara. Me një backup të testuar nga një koleg tre muaj më parë, rimkërimi zgjidhet brenda orës.\n\n## Planifikimi i rikuperimit\n\nBackup pa plan rimkërimi është vetëm një grumbë skedarësh të paprovuar. Çdo backup ka nevojë për objektiv të kohës së rimkërimit (RTO), objektiv të pikës së rimkërimit (RPO) dhe një pronar të caktuar. Plani testohet rregullisht: testi zbulon heshtje të vjetra, certifika të skaduara e skedarë që nuk hapen.\n\n## Kontrolli i backup-eve\n\nOrganizata kontrollon backup-et: a përfunduan, sa kohë më parë u krijuan dhe a janë të sigurta ndryshimet. Dështimet e heshtura janë problem i madh: ruajnë zgënjesin se gjithçka është në rregull derisa të nevojiten.",
            "en": "## What a Backup Is\n\nA backup is an independent copy of data, stored elsewhere, that can be restored when the original is lost or corrupted. Key words: independent and restorable. Backups protect against human failure: accidental deletion, broken hardware, viruses, ransomware, and staff who leave with the only copy.\n\n## The 3-2-1 Rule\n\nThe rule asks three things at once: three copies of the data (original plus two backups), on two different media, and one copy offsite. Three, because one incident affects every device in the same room; two media, because a failing disk is not prevented by 'the second one'; offsite, because a backup next to the original protects against nothing.\n\n## Backup Versus Synchronisation\n\nSynchronisation makes the same file appear on several devices. If the file is deleted or infected, synchronisation spreads that state everywhere. So it is excellent for working and terrible as a backup: it does not protect against deletion, it repeats it. A backup keeps older versions, so you can return to a clean point.\n\n## Practical Example\n\nAn employee saved supplier data in a folder synchronised with the cloud. The next week, cross-platform malware encrypted the files and synchronisation spread the change to every device. Without a separate backup held by someone else, the data existed only encrypted. With a restore tested by a colleague three months earlier, recovery took about an hour.\n\n## Recovery Planning\n\nA backup without a recovery plan is a pile of untested files. Each backup needs a recovery time objective (RTO), a recovery point objective (RPO) and an owner. The plan must be tested regularly: a restore test reveals stale credentials, expired certificates and files that no longer open.\n\n## Monitoring Backups\n\nThe organisation checks that backups ran, when they were created and whether the changes are trustworthy. Silent failures are a major problem: they keep the impression that everything is fine until a real restore is needed.",
            "mk": "## Што е бекап\n\nБекап е независна копија на податоците, чувана на друго место од оригиналот, која може да се врати кога оригиналот ќе се изгуби или корумпира. Клучните зборови се независност и можност за враќање. Бекапите се заштитуваат од човешка грешка: случајно бришење, расипан хардвер, вируси, ранзмуер и вработени што си заминуваат со единствената копија.\n\n## Правилото 3-2-1\n\nПравилото бара три работи одеднаш: три копии од податоците (оригиналот плус два бекапа), на два различни медија, и една копија надвор од просториите на организацијата. Три, затоа што еден инцидент ги зафаќа сите уреди во истата просторија; два медија, затоа што дефектот на дискот не се спречува со вториот; надвор, затоа што бекапот до оригиналот не штити од ништо.\n\n## Бекап наспроти синхронизација\n\nСинхронизацијата прави истата датотека да се појавува на повеќе уреди. Ако датотеката се избрише или се зарази, синхронизацијата го шири тоа состојба насекаде. Затоа таа е одлична за работа, а катастрофална како бекап: не штити од бришење, го повторува. Бекапот ги чува старите верзии, па можете да се вратите на чиста точка.\n\n## Практичен пример\n\nЕден вработен зачува податоци за добавувачи во папка синхронизирана со облакот. Следната недела малвер ги шифрира датотеките, а синхронизацијата ја шири промената до секој уред. Без одделен бекап кај некој друг, податоците постојат само шифрирани. Со тестирано враќање извршено од колега пред три месеци, опоравувањето трае околу еден час.\n\n## Планирање на враќање\n\nБекап без план за враќање е купчина непроверени датотеки. Секој бекап треба да има цел за време на враќање (RTO), цел за точка на враќање (RPO) и назначен сопственик. Планот се тестира редовно: тестот открива застарени ингредиенти, истечени сертификати и датотеки што повеќе не се отвораат.\n\n## Надгледување на бекапите\n\nОрганизацијата проверува дали бекапите се извршиле, пред колку време се создадени и дали промените се довербени. Тихте неуспеси се голем проблем: го одржуваат лажниот впечаток дека сè е во ред сè додека не се појави вистинска потреба за враќање.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë thotë rregulli 3-2-1 për backup-et?",
                    "en": "What does the 3-2-1 rule say about backups?",
                    "mk": "Што вели правилото 3-2-1 за бекапите?",
                },
                "scenario_md": {
                    "sq": "Një punonjës po planifikon ku do ta ruajë backup-in e laptopit të punës.",
                    "en": "An employee is planning where to keep the backup of a work laptop.",
                    "mk": "Еден вработен планира каде да го чува бекапот на работниот лаптоп.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Tre kopje, në dy media të ndryshme, me një jashtë vendit të organizatës",
                            "en": "Three copies, on two different media, with one offsite",
                            "mk": "Три копии, на два различни медија, со една надвор од организацијата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Dy kopje, të dyja në të njëjtin disk të rrjetit",
                            "en": "Two copies, both on the same network disk",
                            "mk": "Две копии, двете на истиот мрежен диск",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Një kopje e vetme, por të kriptuar plotësisht",
                            "en": "A single copy, but fully encrypted",
                            "mk": "Една единствена копија, но целосно шифрирана",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Tre kopje, por të gjitha në pajisjen e sigurimit online",
                            "en": "Three copies, but all on the online backup appliance",
                            "mk": "Три копии, но сите на уредот за онлајн резервно копирање",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Rregulli kërkon tre kopje, dy media dhe një kopije offsite. Ku gjendet: pjesa 'Rregulli 3-2-1'.",
                    "en": "The rule requires three copies, two media and one offsite copy. Find this: the 'The 3-2-1 Rule' section.",
                    "mk": "Правилото бара три копии, два медија и една offsite копија. Каде се наоѓа: делот „Правилото 3-2-1“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cili janë shenjat paralajmëruese se një backup nuk është i përdorshëm?",
                    "en": "Which are warning signs that a backup is not usable?",
                    "mk": "Кои се предупредувачките знаци дека еден бекап не е употреблив?",
                },
                "scenario_md": {
                    "sq": "Një menaxher po kontrollon cilësinë e backup-eve të departamentit para se të ndërrojë ofruesin e cloud-it.",
                    "en": "A manager is checking the quality of the department's backups before switching cloud provider.",
                    "mk": "Еден менаџер ја проверува квалитетот на бекапите на одделението пред да го смени облачниот провајдер.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Asnjë test rimkërimi nuk është bërë kurrë",
                            "en": "No restore test has ever been performed",
                            "mk": "Никогаш не е извршен тест за враќање",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Skedarët e backup-ut nuk hapen dot",
                            "en": "The backup files no longer open",
                            "mk": "Датотеките од бекапот повеќе не се отвораат",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Dështimet raportohen vetëm një herë në muaj",
                            "en": "Failures are only reported once a month",
                            "mk": "Неуспесите се пријавуваат само еднаш месечно",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Backup-et ruhen në një server të dedikuar me autentikim",
                            "en": "Backups are stored on a dedicated server with authentication",
                            "mk": "Бекапите се чуваат на посветен сервер со автентификација",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Backup-et mbahen në një rast të mërzitur dhe kontrollohen javërisht",
                            "en": "Backups are kept in a restorable state and checked weekly",
                            "mk": "Бекапите се чуваат во состојба што може да се врати и се проверуваат неделно",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Mungesa e testit, skedarët e pakuptueshëm dhe dështimet e heshtura tregojnë backup të pasueshëm. Ku gjendet: pjesa 'Planifikimi i rikuperimit'.",
                    "en": "No test, unreadable files and silent failures point to an unreliable backup. Find this: the 'Recovery Planning' section.",
                    "mk": "Нема тест, нечитливи датотеки и тивки неуспеси укажуваат на несигурен бекап. Каде се наоѓа: делот „Планирање на враќање“.",
                },
            },
            {
                "type": "scenario",
                "points": 15,
                "prompt": {
                    "sq": "Çfarë ka shkaktuar problemin në këtë skenar dhe cili është zgjidhja e duhur?",
                    "en": "What caused the problem in this scenario and what is the correct fix?",
                    "mk": "Што го предизвикало проблемот во овој сценариј и кое е вистинското решение?",
                },
                "scenario_md": {
                    "sq": "Një punonjës fshira një dosje me dokumente projektimi që ishte gjithashtu sinkronizuar me llogarinë e cloud-it. Marrja e skedarëve nga pajisja e ndërrimit dështoi sepse sinkronizimi e kishte vendosur gjithçka në gjendje të fshirë. Ekziston një backup i javës së kaluar, por askush nuk e ka provuar kurrë të rikthehet.",
                    "en": "An employee deleted a folder of project documents that was synchronised with the cloud account. Recovery from the replacement device failed because synchronisation had already put everything into a deleted state. A backup from last week exists, but nobody has ever tested restoring it.",
                    "mk": "Еден вработен избриша папка со проектни документи што била синхронизирана со облачниот акаунт. Враќањето од замената уред не успеало бидејќи синхронизацијата веќе го ставила сè на бриштето состојба. Постои бекап од минатата недела, но никој никогаш не го тестирал враќањето.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sinkronizimi e përsëriti fshirjen dhe backup-u duhet testuar për rimkërim",
                            "en": "Synchronisation repeated the deletion and the backup must be restore-tested",
                            "mk": "Синхронизацијата го повтори бришењето и бекапот мора да се тестира за враќање",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Skedari nuk është fshirë, por thjesht është jashtë rrjetit",
                            "en": "The file is not deleted, it is just off the network",
                            "mk": "Датотеката не е избришена, туку е надвор од мрежата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Organizata nuk ka nevojë për backup sepse ka cloud",
                            "en": "The organisation does not need backups because it has cloud",
                            "mk": "Организацијата не треба бекапи бидејќи има облак",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Backup-i duhet fshirë për të ruajtur hapësirë",
                            "en": "The backup should be deleted to free up space",
                            "mk": "Бекапот треба да се избрише за да се ослобиди простор",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Sinkronizimi përsërit fshirjen, ndërsa backup-i mund të kthejë versionin e pastër nëse testohet. Ku gjendet: pjesa 'Backup kundër sinkronizimit'.",
                    "en": "Synchronisation repeated the deletion, while a tested backup can restore the clean version. Find this: the 'Backup Versus Synchronisation' section.",
                    "mk": "Синхронизацијата го повтори бришењето, а тестиран бекап може да ја врати чистата верзија. Каде се наоѓа: делот „Бекап наспроти синхронизација“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Është e vërtetë se sinkronizimi automatik i skedarëve mbron të dhënat nga fshirja aksidentale.",
                    "en": "It is true that automatic file synchronisation protects data from accidental deletion.",
                    "mk": "Точно е дека автоматската синхронизација на датотеки ги заштитува податоците од случајно бришење.",
                },
                "scenario_md": {
                    "sq": "Një punonjës mendon se, me sinkronizimin aktiv, nuk ka nevojë për backup të veçantë.",
                    "en": "An employee thinks that with active synchronisation there is no need for a separate backup.",
                    "mk": "Еден вработен мисли дека со активната синхронизација нема потреба од одделен бекап.",
                },
                "options": [
                    {
                        "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                        "correct": True,
                    },
                    {
                        "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Sinkronizimi e përsërit fshirjen në çdo pajisje, prandaj nuk mbron. Ku gjendet: pjesa 'Backup kundër sinkronizimit'.",
                    "en": "Synchronisation repeats the deletion across devices, so it offers no protection. Find this: the 'Backup Versus Synchronisation' section.",
                    "mk": "Синхронизацијата го повторува бришењето на сите уреди, па затоа не штити. Каде се наоѓа: делот „Бекап наспроти синхронизација“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë do të thotë RPO në planifikimin e rikuperimit?",
                    "en": "What does RPO mean in recovery planning?",
                    "mk": "Што значи RPO во планирањето на враќање?",
                },
                "scenario_md": {
                    "sq": "Një organizatë deklaron se mund të pranojë humbje deri një ditë të të dhënave pas një defekti.",
                    "en": "An organisation states it can accept the loss of up to one day of data after a failure.",
                    "mk": "Една организација наведува дека може да прифати загуб до еден ден податоци по дефект.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Pranueshmëria e humbjes maksimale të të dhënave",
                            "en": "The maximum acceptable data loss",
                            "mk": "Максималното прифатливо загубување на податоци",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Koha maksimale e rikuperimit të shërbimit",
                            "en": "The maximum time to restore service",
                            "mk": "Максималното време за враќање на услугата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Numri i pajisjeve që mbështeten nga backup-et",
                            "en": "The number of devices covered by backups",
                            "mk": "Бројот на уреди што се покриени со бекапи",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Tarifa vjetore e pajisjeve së backup-it",
                            "en": "The yearly cost of backup devices",
                            "mk": "Годишната цена на уредите за бекап",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "RPO mat sa të dhëna lejohet të humbin; RTO mat sa shpejt duhet rikthyer. Ku gjendet: pjesa 'Planifikimi i rikuperimit'.",
                    "en": "RPO measures how much data may be lost; RTO measures how fast it must return. Find this: the 'Recovery Planning' section.",
                    "mk": "RPO мери колку податоци смеат да се изгубат; RTO мери колку брзо мора да се вратат. Каде се наоѓа: делот „Планирање на враќање“.",
                },
            },
        ],
    },
    {
        "slug": "pajisjet-e-dhena-jashte",
        "index": 3,
        "duration_min": 6,
        "title": {
            "sq": "Pajisjet e jashtme, fshirja e sigurt dhe kriptimi i skedarëve",
            "en": "External Devices, Secure Deletion and File Encryption",
            "mk": "Надворешни уреди, безбедно бришење и шифрирање на датотеките",
        },
        "objectives": {
            "sq": [
                "Të vlerësoni rreziqet e përdorimit të pajisjeve të jashtme USB në rrjetin e organizatës.",
                "Të zbatoni një metodë fshirjeje të sigurt për të dhënat që nuk duhet të mbeten.",
                "Të shpjegoni pse kriptimi i skedarëve mbron edhe kur pajisja del nga kontrolli i organizatës.",
            ],
            "en": [
                "Assess the risks of using external USB devices on the organisation's network.",
                "Apply a secure deletion method to data that must not remain.",
                "Explain why file encryption still protects data when a device leaves the organisation's control.",
            ],
            "mk": [
                "Да ги оцените ризиците од користење надворешни USB уреди во мрежата на организацијата.",
                "Да примените безбеден метод на бришење на податоците што не смеат да останат.",
                "Да објасните зошто шифрирањето на датотеките штити дури и кога уредот ја напушта организацијата.",
            ],
        },
        "body_md": {
            "sq": "## Rreziqet e pajisjeve të jashtme\n\nPajisjet e jashtme — stilol blu USB, kartela kujtese, hard disk i jashtëm, telefon si disk — janë portë e favorshme për të dhëna jashtë kontrollit të rrjetit. Rreziqet kryesore: humbja fizike e pajisjes, përdorimi në një kompjuter të huaj të infektuar, ruajtja pa kriptim dhe futja e pajisjes së infektuar në rrjet, ku malware përhapet në çdo pajisje.\n\n## Masat e kontrollit\n\nOrganizata cakton rregulla të qarta: cilat pajisje lejohen, si regjistrohen dhe kush përgjegjet, si kufizohet transferimi i skedarëve dhe çfarë ndodh me pajisjet e paregjistruara. Pajisjet kriptohen, kanë antivir të freskët dhe fshihen ose kthehen kur dalin nga organizata. Vendime të rëndësishme: ndalimi i pajisjeve personale të paregjistruara, lejimi vetëm i pajisjeve të siguruara nga organizata dhe ndalimi i telefonisë personale në punë.\n\n## Shembull praktik\n\nNjë student merr një hard disk të jashtëm me materiale trajnimi dhe e fut në rrjetin e bibliotekës pa menduar. Më pas, diskun e merr një punonjës tjetër dhe e fut në një kompjuter me antivir të vjetruar, ku një skript i fshehur ndërhyn me lejen e përdoruesit.\n\n## Fshirja e sigurt\n\nFshirja e zakonshme nuk e eliminon të dhënën, vetëm e heq nga tabela; bitit mbeten në disk. Kur ndërron pajisje ose jepet me qira, përdorni fshirje të sigurt: te pajisjet moderne kriptimi i diskut e bën të dhënën të pakuptueshme pa çelësin, ndërsa pasmetrat e mbi-shkrimit nuk janë gjithnjë të besueshme. Fshirja bëhet gjithmonë para se pajisja të dalë nga kontrolli juaj.\n\n## Kriptimi i skedarëve\n\nKriptimi i skedarëve të rëndësishëm e bën të dhënën të padallë pa çelësin, kudo që të jetë pajisja: në disk të huaj, në email, në foto të printuar. Nëse kriptoni me fjalëkalim të fortë dhe çelësin e mbani jashtë pajisjes, mbrojtja vazhdon edhe pas humbjes së saj. Për të dhëna shumë të rëndësishme, kriptimi duhet i detyrueshëm, me qëndrueshme politika.",
            "en": "## The Risks of External Devices\n\nExternal devices — USB sticks, memory cards, external hard drives, phones used as storage — are an easy path for data to leave the organisation's control. The main risks: losing the device, using it on an infected foreign computer, keeping data without encryption, and plugging an infected device into the network, where malware spreads to every other machine.\n\n## Control Measures\n\nThe organisation sets clear rules: which devices are allowed, how they are registered and who is responsible, how file transfer is limited, and what happens with unregistered devices. Devices should be encrypted, keep anti-malware updated, and be wiped or returned when they leave. Important decisions include banning unregistered personal devices, allowing only organisation-issued devices, and banning personal phones on work computers.\n\n## Practical Example\n\nA student took an external drive with training material and plugged it into the library network without thinking. The drive was later picked up by another employee and used on a computer with out-of-date anti-malware, where a hidden script misused the user's permissions.\n\n## Secure Deletion\n\nOrdinary deletion does not remove data; it only removes the directory entry, and the bits stay on disk. When replacing a device or handing it over, use secure erasure: on modern devices disk encryption is the only reliable method, and overwrite passes are not reliable everywhere. Secure deletion always happens before the device leaves your control.\n\n## File Encryption\n\nEncrypting important files makes data unintelligible without the key, wherever the device is: on a foreign disk, in an email, on a printed photograph. If you encrypt with a strong passphrase and keep the key away from the device, protection continues after the device is lost. For the most important data, encryption should be mandatory, with firm policies.\n\n## Practical Summary\n\nThree rules: registered and encrypted devices, secure deletion before handover, and mandatory encryption for important files.",
            "mk": "## Ризиците од надворешни уреди\n\nНадворешните уреди — флеш меморија, мемориски картички, надворешни хард дискови, телефони користени како складиште — се лесен пат за податоците да излезат од контролата на организацијата. Главните ризици се: загуба на уредот, користење на заразен стран компјутер, чување на податоци без шифрирање и вклучување на заразен уред во мрежата, каде малверот се шири на сите машини.\n\n## Мерки за контрола\n\nОрганизацијата поставува јасни правила: кои уреди се дозволени, како се регистрираат и кој е одговорен, како се ограничува преносот на датотеки и што се случува со нерегистрираните уреди. Уредите треба да бидат шифрирани, да имаат ажуриран антималвер и да се избришат или вратат кога напуштаат организацијата. Важни одлуки се забраната на лични уреди што не се регистрирани, дозволата само на уреди издадени од организацијата и забраната за лични телефони на работните компјутери.\n\n## Практичен пример\n\nСтудент зема надворешен диск со материјали за обуката и без да размислува го вклучува во мрежата на библиотеката. Подоцна дискот го зема друг вработен и го користи на компјутер со застарен антималвер, каде скрипта скриена во папка злоупотребува ги правата на корисникот.\n\n## Безбедно бришење\n\nОбичното бришење не ја отстранува податокот, го отстранува само ставката од директориумот, а битовите остануваат на дискот. При замена или предавање на уред користите безбедно бришење: на модерните уреди единствено сигурниот метод е шифрирањето на дискот, а паметките со презапишување не се сигурни секогаш. Безбедното бришење секогаш мора да се случи пред уредот да ја напушти вашата контрола.\n\n## Шифрирање на датотеките\n\nШифрирањето на важните датотеки ги прави податоците неразбираеми без клучот, каде и да е уредот: на туѓ диск, во порака, на испечатена фотографија. Ако шифрирате со јака лозинка и клучот го чувате подалеку од уредот, заштитата продолжува и по изгубениот уред. За најважните податоци шифрирањето треба да биде задолжително, со цврсти политики.\n\n## Краток преглед\n\nТри правила: регистрирани и шифрирани уреди, безбедно бришење пред предавање и задолжително шифрирање на важните датотеки.",
        },
        "quiz": [
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili është rreziku më i madh kur një pajisje e infektuar futet në rrjetin e organizatës?",
                    "en": "What is the biggest risk when an infected device is plugged into the organisation's network?",
                    "mk": "Кој е најголемиот ризик кога заразен уред се вклучува во мрежата на организацијата?",
                },
                "scenario_md": {
                    "sq": "Një hard disk i jashtëm, i përdorur më parë në një kompjuter të huaj, futet në stacionin e punës të një punonjësi.",
                    "en": "An external hard drive, previously used on a foreign computer, is plugged into an employee's workstation.",
                    "mk": "Надворешен хард диск, кој претходно се користел на стран компјутер, се вклучува во работната станица на еден вработен.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Malware përhapet në pajisjet e tjera të rrjetit",
                            "en": "Malware spreads to the other devices on the network",
                            "mk": "Малверот се шири на другите уреди во мрежата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Bateria e pajisjes harxhohet më shpejt",
                            "en": "The device battery drains faster",
                            "mk": "Батеријата на уредот се троши побрзо",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të dhënat fshihen vetë nga pajisja",
                            "en": "The data deletes itself from the device",
                            "mk": "Податоците сами се бришат од уредот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Rrjeti bëhet më i shpejtë",
                            "en": "The network becomes faster",
                            "mk": "Мрежата станува побрза",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Një pajisje e infektuar e ndot të gjithë rrjetin nga brenda saj. Ku gjendet: pjesa 'Rreziqet e pajisjeve të jashtme'.",
                    "en": "An infected device contaminates the whole network from inside. Find this: the 'The Risks of External Devices' section.",
                    "mk": "Заразениот уред ја загадува целата мрежа одвнатре. Каде се наоѓа: делот „Ризиците од надворешни уреди“.",
                },
            },
            {
                "type": "multi",
                "points": 15,
                "prompt": {
                    "sq": "Cilat masa të kontrollit për pajisjet e jashtme rekomandohen në modul?",
                    "en": "Which control measures for external devices are recommended in the module?",
                    "mk": "Кои мерки за контрола на надворешни уреди се препорачани во модулот?",
                },
                "scenario_md": {
                    "sq": "Një organizatë po shkruan politikën e saj mbi pajisjet e jashtme pas një incidenti me një stilol blu.",
                    "en": "An organisation is drafting its external device policy after an incident involving a USB stick.",
                    "mk": "Една организација ја пишува политиката за надворешни уреди по инцидент со флеш меморија.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Regjistrimi i pajisjeve dhe caktimi i përgjegjësit",
                            "en": "Registering devices and assigning an owner",
                            "mk": "Регистрација на уредите и назначување одговорно лице",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kriptimi i pajisjeve dhe antivir i përditësuar",
                            "en": "Encrypting devices and keeping anti-malware updated",
                            "mk": "Шифрирање на уредите и ажуриран антималвер",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kufizimi i pajisjeve personale dhe ndalimi i lidhjes së telefonisë",
                            "en": "Restricting personal devices and banning phone connection",
                            "mk": "Ограничување на лични уреди и забрана за поврзување на телефонот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lejimi i pakufizuar i të gjitha pajisjeve për punë",
                            "en": "Unrestricted use of all devices for work",
                            "mk": "Неконтролирано користење на сите уреди за работа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Pagesa e pajisjeve në para të gatshme",
                            "en": "Paying for devices in cash",
                            "mk": "Плаќање на уредите во готовина",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Regjistrimi, kriptimi, kufizimi i pajisjeve personale dhe antivirusi janë masa kryesore. Ku gjendet: pjesa 'Masat e kontrollit'.",
                    "en": "Registration, encryption, restricting personal devices and anti-malware are the key measures. Find this: the 'Control Measures' section.",
                    "mk": "Регистрација, шифрирање, ограничување на лични уреди и антималвер се главните мерки. Каде се наоѓа: делот „Мерки за контрола“.",
                },
            },
            {
                "type": "scenario",
                "points": 15,
                "prompt": {
                    "sq": "Çfarë duhet të ndodhë me hard diskun e jashtëm para se të jepet për përdorim tjetër?",
                    "en": "What must happen to the external hard drive before it is handed over for reuse?",
                    "mk": "Што мора да се случи со надворешниот хард диск пред да се предаде за понатамошна употреба?",
                },
                "scenario_md": {
                    "sq": "Një punonjës ka një disk të jashtëm me video trajnimi dhe dokumente të brendshme. Organizata vendos ta zëvendësojë diskun me një të ri. Diskun e mbajt ende punonjësi në shtëpi.",
                    "en": "An employee has an external drive with training videos and internal documents. The organisation decides to replace it with a new one. The employee still keeps the old drive at home.",
                    "mk": "Еден вработен има надворешен диск со видеа за обуката и внатрешни документи. Организацијата решава да го замени со нов. Стариот диск сè уште го чува вработениот дома.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të fshihet me metodë të sigurt dhe të kriptohet nëse mbahet për përdorim privat",
                            "en": "To be securely erased and encrypted if kept for private use",
                            "mk": "Да се избрише безбедно и да се шифрира ако се чува за приватна употреба",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të kthehet i paprekur nëpër zyrinë",
                            "en": "To be returned untouched to the office",
                            "mk": "Да се врати недопрен во канцеларијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të fshihet vetëm nga dosja, meqë kështu është mjaftueshëm",
                            "en": "To be deleted from the folder only, since that is enough",
                            "mk": "Да се избрише само од папката, бидејќи тоа е доволно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i ndërtohet vetë çmimi për ta mbajtur si pajisje personale",
                            "en": "To be repainted personally and kept as a personal device",
                            "mk": "Да се префарба лично и да се чува како личен уред",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fshirja e zakonshme nuk mjafton; duhet fshirje e sigurt, ndërsa kriptimi mbetet kudo. Ku gjendet: pjesa 'Fshirja e sigurt'.",
                    "en": "Normal deletion is not enough; secure erasure is required, with encryption as the second layer. Find this: the 'Secure Deletion' section.",
                    "mk": "Обичното бришење не е доволно; потребно е безбедно бришење, а шифрирањето останува како втора заштита. Каде се наоѓа: делот „Безбедно бришење“.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Është e vërtetë se fshirja e zakonshme e një skedari e bën të dhënën të pakuptueshme në disk.",
                    "en": "It is true that ordinary file deletion makes the data unintelligible on the disk.",
                    "mk": "Точно е дека обичното бришење на датотеката ја прави податокот неразбирлив на дискот.",
                },
                "scenario_md": {
                    "sq": "Një punonjës pret se pas fshirjes së skedarit, askush nuk mund ta rigjejë atë.",
                    "en": "An employee assumes that after the file is deleted, nobody can recover it.",
                    "mk": "Еден вработен претпоставува дека по бришењето на датотеката, никој не може да ја врати.",
                },
                "options": [
                    {
                        "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                        "correct": True,
                    },
                    {
                        "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fshirja heq vetëm vendin në tabelë; bitet mbeten në disk. Ku gjendet: pjesa 'Fshirja e sigurt'.",
                    "en": "Deletion removes only the directory entry; the bits stay on the disk. Find this: the 'Secure Deletion' section.",
                    "mk": "Бришењето го отстранува само ставката; битовите остануваат на дискот. Каде се наоѓа: делот „Безбедно бришење“.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse kriptimi vazhdon të mbrojë të dhënat edhe pasi pajisja është humbur?",
                    "en": "Why does encryption keep protecting data even after the device is lost?",
                    "mk": "Зошто шифрирањето продолжува да штити податоците дури и по изгубениот уред?",
                },
                "scenario_md": {
                    "sq": "Një telefon me fjalëkalim të fortë dhe çelësin e ruajtur në dikë tjetër humbet në një trotuar.",
                    "en": "A phone with a strong passphrase, whose key is stored by someone else, is lost on a pavement.",
                    "mk": "Телефон со јака лозинка, чиј клуч го чува некој друг, се изгуби на тротоарот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepa të dhëna pa çelësin është e pakuptueshme, kudo që të jetë pajisja",
                            "en": "Because data without the key is unintelligible wherever the device is",
                            "mk": "Затоа податокот без клуч е неразбирлив, каде и да се наоѓа уредот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepa pajisja ka pasur kriptim të integruar nga fabrika",
                            "en": "Because the device has factory-embedded encryption",
                            "mk": "Затоа уредот има фабрички вградено шифрирање",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepa të dhënat zhvillohen vetëm në rrjetin e organizatës",
                            "en": "Because the data only develops on the organisation's network",
                            "mk": "Затоа податоците се развиваат само во мрежата на организацијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepa pajisja u fshih nga kompania para se të humbte",
                            "en": "Because the company wiped the device before it was lost",
                            "mk": "Затоа компанијата го избриша уредот пред да се изгуби",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Pa çelësin e kriptimit, të dhëna nuk lexohet kudo. Ku gjendet: pjesa 'Kriptimi i skedarëve'.",
                    "en": "Without the encryption key, the data cannot be read anywhere. Find this: the 'File Encryption' section.",
                    "mk": "Без клучот за шифрирање, податоците не може да се читаат никаде. Каде се наоѓа: делот „Шифрирање на датотеките“.",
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
            "sq": "Një punonjës duhet të ruajë një skedar me të dhëna të ndjeshme për një projekt. Cila praktikë është më e përshtatshme?",
            "en": "An employee needs to keep a file with sensitive data for a project. Which practice is most appropriate?",
            "mk": "Еден вработен треба да чува датотека со чувствителни податоци за еден проект. Која практика е најсоодветна?",
        },
        "scenario_md": {
            "sq": "Projekti zgjat gjatë javës dhe skedari duhet të editohet nga dy anëtarë të ekipit.",
            "en": "The project stretches over a week and the file must be edited by two team members.",
            "mk": "Проектот трае со недели и датотеката мора да се уредува од два члена на тимот.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të ruajtë në serverin e organizatës me qasje të kufizuar dhe kriptim të aktivizuar",
                    "en": "To store it on the organisation's server with restricted access and encryption enabled",
                    "mk": "Да се чува на серверот на организацијата со ограничен пристап и вклучено шифрирање",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të ruajtë në emailin personal për t'i qasur nga kudo",
                    "en": "To store it in personal email so it can be reached from anywhere",
                    "mk": "Да се чува во личната пошта за да има пристап од секаде",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të ruajtë në një stilol blu pa fjalëkalim, që të mos harrohet",
                    "en": "To keep it on an unencrypted USB stick so it is not forgotten",
                    "mk": "Да се чува на флеш меморија без шифрирање, за да не се заборави",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "T'i dërgohet të gjithëve anëtarëve të ekipit me mesazh",
                    "en": "To send it to all team members by message",
                    "mk": "Да им се испрати на сите членови на тимот по порака",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Serveri i organizatës me qasje të kufizuar dhe kriptim ofron kontroll të vazhdueshëm. Ku gjendet: leksionet 'Backup kundër sinkronizimit' dhe 'Kriptimi i skedarëve'.",
            "en": "The organisation's server with restricted access and encryption gives continuous control. Find this: the 'Backup Versus Synchronisation' and 'File Encryption' lessons.",
            "mk": "Серверот на организацијата со ограничен пристап и шифрирање дава постојана контрола. Каде се наоѓа: уроките „Бекап наспроти синхронизација“ и „Шифрирање на датотеките“.",
        },
    },
    {
        "type": "multi",
        "points": 15,
        "prompt": {
            "sq": "Cili elementë i planit të rimkërimit duhet të përcaktohen për backup-et?",
            "en": "Which elements of the recovery plan must be defined for backups?",
            "mk": "Кои елементи на планот за враќање треба да се дефинираат за бекапите?",
        },
        "scenario_md": {
            "sq": "Një ekip po shkruan planin e rimkërimit për sistemin e dokumenteve para se të ndërrojë platformën.",
            "en": "A team is writing the recovery plan for the document system before switching platforms.",
            "mk": "Еден тим го пишува планот за враќање за системот на документи пред да ја смени платформата.",
        },
        "options": [
            {
                "label": {
                    "sq": "Objektivi i kohës së rimkërimit (RTO)",
                    "en": "The recovery time objective (RTO)",
                    "mk": "Целта за време на враќање (RTO)",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Objektivi i pikës së rimkërimit (RPO)",
                    "en": "The recovery point objective (RPO)",
                    "mk": "Целта за точка на враќање (RPO)",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Një pronar i caktuar i backup-eve",
                    "en": "A named owner for the backups",
                    "mk": "Назначен сопственик на бекапите",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Emrat e shtesave të dizajnit të rrjetit",
                    "en": "The names of the network design consultants",
                    "mk": "Имињата на консултантите за дизајн на мрежата",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Lista e furnizuesve të pajisjeve të rrjetit",
                    "en": "The list of network equipment suppliers",
                    "mk": "Списокот на добавувачи на мрежна опрема",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "RTO, RPO dhe pronari i backup-eve janë elementet kryesore të planit. Ku gjendet: leksioni 'Planifikimi i rikuperimit'.",
            "en": "RTO, RPO and a named backup owner are the core elements of the plan. Find this: the 'Recovery Planning' lesson.",
            "mk": "RTO, RPO и назначениот сопственик на бекапите се главните елементи. Каде се наоѓа: урокот „Планирање на враќање“.",
        },
    },
    {
        "type": "scenario",
        "points": 15,
        "prompt": {
            "sq": "Cila veprimi mbrojtës duhet ndërmarrë së pari në këtë situatë?",
            "en": "Which protective action should be taken first in this situation?",
            "mk": "Која заштитна постапка треба прво да се преземе во оваа ситуација?",
        },
        "scenario_md": {
            "sq": "Të nesërmen, pak para se të nisë, punonjësi zbulon se një stilol blu me listën e të dhënave të klientëve mungon nga tavolina e tij. Dosja ishte plotësisht e fshehur në fund të tabelës.",
            "en": "Tomorrow morning, shortly before setting off, the employee notices that a USB stick with the customer data list is missing from the desk. The folder was fully visible at the bottom of the table.",
            "mk": "Утре наутро, нешто пред заминувањето, вработениот забележува дека флеш меморија со списокот на податоци за клиенти ја нема на бирото. Папката била целосно видлива на дното на масата.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të raportojë menjëherë humbjen dhe të fshihë pajisjen nëse gjendet, për ta kriptuar ose fshirë",
                    "en": "Report the loss immediately and wipe the device if found, to encrypt or erase it",
                    "mk": "Да ја пријави загубата веднаш и да го избрише уредот ако се најде, со шифрирање или чистење",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të presë disa ditë për të parë nëse dikush e kthen",
                    "en": "Wait a few days to see whether someone returns it",
                    "mk": "Да почека неколку дена да види дали некој го враќа",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të ndërrojë fjalëkalimin e llogarisë dhe të vazhdojë normalisht",
                    "en": "Change the account password and carry on as normal",
                    "mk": "Да ја смени лозинката на сметката и да продолжи нормално",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të kërkojë ndjesë në dyqanin e kartelave falas",
                    "en": "Look for the stick in the shop's free card display",
                    "mk": "Да го бара уредот во излогот со бесплатни карти во продавницата",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Humbja e një pajisjeje me të dhëna kërkon raportim të menjëhershëm dhe fshirje ose kriptim të saj. Ku gjendet: leksioni 'Rreziqet e pajisjeve të jashtme'.",
            "en": "Losing a device with data requires immediate reporting and wiping or encrypting it. Find this: the 'The Risks of External Devices' lesson.",
            "mk": "Загубата на уред со податоци бара итна пријава и бришење или шифрирање. Каде се наоѓа: урокот „Ризиците од надворешни уреди“.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Është e vërtetë se një backup i ruajtur vetëm në të njëjtin vend me origjinalin mbron nga një aksident i përbashkët.",
            "en": "It is true that a backup kept in the same location as the original protects against a shared accident.",
            "mk": "Точно е дека бекап чуван на истото место со оригиналот се заштитува од заедничка несреќа.",
        },
        "scenario_md": {
            "sq": "Një ndërtesë reagon ndaj tymit dhe uji i fytij arrin deri te kati i serverit.",
            "en": "A fire alarm triggers and the sprinkler water reaches the server rack.",
            "mk": "Пожарната аларма се активира и водата од системот за гаснње стигнува до серверскиот шкаф.",
        },
        "options": [
            {
                "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                "correct": True,
            },
            {
                "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Prandaj rregulli 3-2-1 kërkon një kopije jashtë vendit. Ku gjendet: leksioni 'Rregulli 3-2-1'.",
            "en": "That is why the 3-2-1 rule requires one copy offsite. Find this: the 'The 3-2-1 Rule' lesson.",
            "mk": "Затоа правилото 3-2-1 бара една копија надвор од просториите. Каде се наоѓа: урокот „Правилото 3-2-1“.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Një organizatë dëshiron të klasifikojë informacionin e saj. Cili shkallë duhet të marrë informacioni që përmban të dhëna identitete të punonjësve?",
            "en": "An organisation wants to classify its information. Which level should information containing employee identity data receive?",
            "mk": "Една организација сака да ја класифицира информацијата. На кое ниво треба да биде информацијата што содржи податоци за идентификација на вработените?",
        },
        "scenario_md": {
            "sq": "Një tabelë përmban emrat, adresat dhe numrat e identifikimit të të punësuarve.",
            "en": "A spreadsheet contains the names, addresses and identity numbers of all employees.",
            "mk": "Една табела ги содржи имињата, адресите и идентификационите броеви на сите вработени.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të klasifikuar, me qasje të kufizuar dhe detyrime shtesë mbrojtjeje",
                    "en": "Classified, with restricted access and additional protection duties",
                    "mk": "Класифицирана, со ограничен пристап и дополнителни обврски за заштита",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Publike, sepse është informacion i punonjësve të brendshëm",
                    "en": "Public, because it is internal employee information",
                    "mk": "Јавна, бидејќи е тоа внатрешна информација за вработените",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "E pakualifikuar, sepse nuk është informacion për klientë",
                    "en": "Unclassified, because it is not client information",
                    "mk": "Некатегоризирана, бидејќи не е информација за клиенти",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të fshihet krejtësisht, sepse nuk duhet për asnjë punë",
                    "en": "To be removed entirely, because it is needed for no work",
                    "mk": "Да се отстрани целосно, бидејќи не е потребна за никаква работа",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Të dhënat e identitetit të punonjësve janë sensitive dhe kërkojnë klasifikim dhe qasje të kufizuar. Ku gjendet: leksioni 'Çfarë është e dhëna sensitive'.",
            "en": "Employee identity data is sensitive and requires classification and restricted access. Find this: the 'What Sensitive Data Means' lesson.",
            "mk": "Податоците за идентификација на вработените се чувствителни и бараат класификација и ограничен пристап. Каде се наоѓа: урокот „Што е чувствителен податок“.",
        },
    },
]
