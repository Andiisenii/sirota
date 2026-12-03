"""Sirota — përmbajtja demo e kursit “Higjiena kibernetike” (sq / en / mk).

15 leksione në 5 module × 3 leksione. Çdo leksion ka objektiva, tekst
Markdown (250–400 fjalë) dhe kuiz me të paktën një pyetje skenar.

Ky skedar nuk prek bazën e të dhënave: përdoret si rezervë kur Supabase
nuk është konfiguruar ose kur përmbajtja duhet parë jashtë rrjetit.

Struktura e çdo leksioni:
    slug, module_slug, module_title, module_index, lesson_index,
    duration_min, is_kids, audience, title, objectives, body_md, quiz
"""

from __future__ import annotations

DEMO_LESSONS: list[dict] = [
    # =================================================================
    # MODULI 1 — FJALËKALIMET DHE MFA
    # =================================================================
    {
        "slug": "si-behet-nje-fjalekalim-i-forte",
        "module_slug": "fjalekalimet-mfa",
        "module_title": {
            "sq": "Fjalëkalimet dhe MFA",
            "en": "Passwords and MFA",
            "mk": "Лозинки и МФА",
        },
        "module_index": 1,
        "lesson_index": 1,
        "duration_min": 4,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Si bëhet një fjalëkalim i fortë",
            "en": "What makes a password strong",
            "mk": "Што прави една лозинка да е силна",
        },
        "objectives": {
            "sq": [
                "Të kuptoni pse gjatësia dhe unikaliteti mbrojnë më shumë se shenjat e çuditshme",
                "Të shmangni zakonet që e bëjnë një fjalëkalim të dobët",
                "Të krijoni një fjalëkalim të fortë që ju e mbani mend me lehtësi",
            ],
            "en": [
                "Understand why length and uniqueness protect you more than special characters",
                "Avoid the habits that turn a password into a weak one",
                "Create a strong password you can actually remember",
            ],
            "mk": [
                "Да разберете зошто должината и единствеността заштитуваат повеќе од специјалните знаци",
                "Да ги избегнете навиките што ја прават лозинката слаба",
                "Да создадете силна лозинка што лесно ќе ја запаметите",
            ],
        },
        "body_md": {
            "sq": """## Çfarë është fjalëkalimi i fortë

Fjalëkalimi i fortë nuk është thjesht një varg me shenja të çuditshme. Është fjalëkalim **i gjatë, i paparësueshëm dhe i pashpërdorur askund**. Sa më e gjatë, aq më e vështirë për t'u gjetur me sulm me force brute, dhe sa më e paparësueshme, aq më e pamundur të parashikohet nga dikush që ka parë një listë fjalëkalimesh të vjedhura.

Rregulli më i thjeshtë është ky:

- **Të paktën 12–16 shenja** — sa më gjatë, aq më mirë.
- **Fjalë të pashlidhura** — „kafe-mol-bukë-shqerrë-llap“ është më e fortë se „P@ssw0rd!“.
- **Asnjë informim personal** — mos përdorni datën e lindjes, emrin e familjes ose emrin e kompanisë.
- **Unik për çdo llogari** — një fjalëkalim i vetëm, jo i përsëritur.

## Pse shenjat e çuditshme nuk e bëjnë të fortë

Shenja si `!`, `@` ose `#` e bëjnë fjalëkalimin të duket kompleks, por zakonisht nuk shtojnë shumë siguri. Sulmuesit e dinë se shumica e njerëzve zbresin nga një fjalë dhe shtojnë një shenjë në fund. Nga ana tjetër, katër fjalë të zakonshme të pashlidhura e bëjnë fjalëkalimin shumë më të vështirë për t'u thyer.

Këshilla më e mirë nuk është të shtoni shenja, por ta zgjatni fjalëkalimin:

- Përdorni një **sasi fjalësh të ndryshme** që mund t'i mbani mend.
- Mos e ndryshoni vetëm një shenjë në fjalëkalimin e vjetër kur rreziku rritet.
- Shmangni fjalëkalimet që përmbajnë emrin e qytetit, ekipin sportiv ose vitin.

## Shembull praktik

Imagjinoni një punonjës me fjalëkalimin `Tirana2024!`. Ka vetëm 11 shenja, përmban një qytet dhe një vit — të dyja gjëra që shfaqen në listat e fjalëkalimeve të vjedhura. Nëse mund ta gjeni ju me pak mundësi, mund ta gjejë edhe dikush me të njëjtën listë.

Një alternativë do të ishte `Kafe-Mol-Leheri-Skajf-Yll-Sara` — i njëjtë numër fjalësh, por i pari i lehtë për t'u mbajtur mend dhe shumë më i vështirë për t'u gjetur.

### Përmbledhje

- Fjalëkalimi i fortë është **i gjatë dhe unik**, jo thjesht i çuditshëm.
- Gjatësia ju mbron më shumë se simbolet e çuditshme.
- Përdorni një fjalëkalim të ndryshëm për çdo llogari të rëndësishme.
""",
            "en": """## What makes a password strong

A strong password is not simply a string of special characters. It is **long, unpredictable and used nowhere else**. The longer it is, the harder it is to find through brute force; the more unpredictable it is, the less likely someone is to guess it from a list of leaked passwords.

The simplest rule is this:

- **At least 12–16 characters** — longer is better.
- **Unrelated words** — “coffee-mug-bread-window” is stronger than “P@ssw0rd!”.
- **No personal details** — never use a birth date, a family name or a company name.
- **Unique for every account** — one different password, not a reused one.

## Why special characters are not enough

Characters such as `!`, `@` or `#` make a password look complex, but they rarely add much real security. Attackers know that most people take one word and add a symbol at the end. Four unrelated everyday words are far harder to break.

The best advice is not to add symbols, but to lengthen the password:

- Use a **set of different words** you can actually remember.
- Do not just change one symbol in an old password when the risk grows.
- Avoid passwords that contain a city name, the football team or the year.

## A practical example

Imagine an employee whose password is `Tirana2024!`. It is only 11 characters long and contains a city and a year — both of them common in leaked password lists. If you can guess it with a little effort, someone with the same list can guess it too.

An alternative would be `Coffee-Mug-Bread-Window-Moon` — the same number of words, but easier to remember and far harder to find.

### Summary

- A strong password is **long and unique**, not merely full of symbols.
- Length protects you more than special characters.
- Use a different password for every important account.
""",
            "mk": """## Што прави една лозинка да е силна

Силната лозинка не е само низа од необични знаци. Таа е **долга, непредвидива и никогаш не се користи на друго место**. Колку подолга, толку е потешко да се најде со напал по патент, а колку е понепредвидива, толку е потешко да се открие од некој што гледал список од украдени лозинки.

Најпростото правило е ова:

- **Најмалку 12–16 знаци** — подолго е подобро.
- **Независни зборови** — „кафе-чаша-леб-прозорец” е посилно од „P@ssw0rd!”.
- **Без лични податоци** — никогаш не користите датум на раѓање, име на семејството или име на компанијата.
- **Уникатна за секоја сметка** — една различна лозинка, не истата искористена повторно.

## Зошто не се доволни необичните знаци

Знаците како `!`, `@` или `#` ја прават лозинката да изгледа сложена, но реално малку додаваат безбедност. Нападувачите знаат дека повеќето луѓе земаат еден збор и додаваат знак на крајот. Четири несест чесни зборови се многу потешко се кршат.

Најдобриот совет не е да додавате знаци, туку да ја продолжите лозинката:

- Користете **збир различни зборови** што навистина можете да ги запаметите.
- Не менувајте само еден знак во старата лозинка кога ризикот расте.
- Избегнувајте лозинки што содржат име на градот, на фудбалскиот клуб или годината.

## Пример од практиката

Да замислиме вработен чија лозинка е `Skopje2024!`. Таа има само 11 знаци и содржи град и година — и двете се чести во списоците од украдени лозинки. Ако можете да ја погодите вие со малку напор, со ист список може да ја погоди и некој друг.

Алтернатива би била `Кафе-Чаша-Леб-Прозорец-Месечина` — ист број зборови, но полесно за запаметување и многу потешко за наоѓање.

### О summarised

- Силната лозинка е **долга и уникатна**, не само исполна со знаци.
- Должината веќе заштитува повеќе од специјалните знаци.
- Користете различна лозинка за секоја важна сметка.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një punonjës mbetet pa fjalëkalim gjatë pushimit dhe vendos të vendosë fjalëkalimin e vet të fjetës me vitin e lindjes: `Anje1990!`. Çfarë do t'i këshillonit ju?",
                    "en": "An employee runs out of passwords during leave and sets their birth year as the password: `Anje1990!`. What would you advise?",
                    "mk": "Еден вработен му се завршуваат лозинките за време на одмор и како лозинка го става својата година на раѓање: `Anje1990!`. Што би му советувале?",
                },
                "scenario_md": {
                    "sq": "Lajmi është i thjeshtë: fjalëkalimi duhet të jetë i fortë dhe i sigurt për llogarinë e punës.",
                    "en": "The point is simple: the password for the work account has to be strong and safe.",
                    "mk": "Работата е едноставна: лозинката за работната сметка мора да биде силна и безбедна.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të pranohet, sepse përmban shenja të çuditshme dhe numër",
                            "en": "To accept it, because it contains special characters and a number",
                            "mk": "Да се прифати, бидејќи содржи необични знаци и број",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të këshillohet të përdorë një fjalëkalim mjaft të gjatë, me fjalë të pashlidhura dhe të ndryshëm nga të gjitha të tjerat",
                            "en": "To recommend a much longer password made of unrelated words and different from every other one",
                            "mk": "Да му се препорача многу подолга лозинка со независни зборови и различна од сите други",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të këshillohet të shtojë edhe një shenjë tjetër në fund",
                            "en": "To recommend adding one more symbol at the end",
                            "mk": "Да му се препорача да додаде уште еден знак на крајот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të këshillohet ta ndajë në dy fjalëkalime, një për email dhe një për intranet",
                            "en": "To recommend splitting it into two passwords, one for email and one for the intranet",
                            "mk": "Да му се препорача да ја подели на две лозинки, една за е-пошта и една за интранетот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Shenjat e çuditshme dhe viti i lindjes janë pikërisht ato që provohen fillimisht në listat e fjalëkalimeve të vjedhura. Gjatësia dhe fjalët e pashlidhura i japin sulmuesit shumë më shumë punë.",
                    "en": "Special characters and a birth year are exactly what attackers try first from leaked password lists. Length and unrelated words give them far more work.",
                    "mk": "Необичните знаци и годината на раѓање се токму првото што се пробува од списоците на украдени лозинки. Должината и независните зборови им даваат многу повеќе работа на нападувачот.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë shenjat e një fjalëkalimi të dobët? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What are the signs of a weak password? Select all options that apply.",
                    "mk": "Кои се знаци на слаба лозинка? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Është i shkurtër dhe përdoret në disa llogari",
                            "en": "It is short and reused across several accounts",
                            "mk": "Е кратка и се користи на повеќе сметки",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Është e ndërtuar mbi emrin e qytetit dhe vitin",
                            "en": "It is built around the city name and the year",
                            "mk": "Е заснована на името на градот и годината",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ka gjashtë shenja të çuditshme",
                            "en": "It contains six special characters",
                            "mk": "Содржи шест необични знаци",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ruhet vetëm në kokë dhe nuk është shënuar askund",
                            "en": "It is kept only in your head and written down nowhere",
                            "mk": "Се чува само во главата и не е запишана никаде",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fjalëkalimi i dobët është i shkurtër, i parashikueshëm dhe i përsëritur — me pak punë, ai thyhet shpejt. Vetëm numri i shenjave nuk e rrit sigurinë.",
                    "en": "A weak password is short, predictable and reused — it breaks quickly with little effort. The number of special characters alone does not add security.",
                    "mk": "Слабата лозинка е кратка, предвидилива и повторно употребена — со малку напор се крши брзо. Само бројот на знаци не ја зголемува безбедноста.",
                },
            },
        ],
    },
    {
        "slug": "fjalekalime-unike-dhe-menaxhimi",
        "module_slug": "fjalekalimet-mfa",
        "module_title": {
            "sq": "Fjalëkalimet dhe MFA",
            "en": "Passwords and MFA",
            "mk": "Лозинки и МФА",
        },
        "module_index": 1,
        "lesson_index": 2,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Fjalëkalime unike dhe menaxhimi i tyre",
            "en": "Unique passwords and managing them",
            "mk": "Уникатни лозинки и како да ги управувате",
        },
        "objectives": {
            "sq": [
                "Të kuptoni pse përsëritja e fjalëkalimeve zgjeron dëmin në një llogari të vetme",
                "Të zgjidhni mes menaxherit të fjalëkalimeve dhe fletës ruajtëse me mënyrë të sigurt",
                "Të ndiqni një rutinë për ndërrimin e fjalëkalimeve pa humbur produktivitetin",
            ],
            "en": [
                "Understand why reusing passwords spreads the damage beyond one account",
                "Choose between a password manager and a paper record, safely",
                "Follow a routine for rotating passwords without losing productivity",
            ],
            "mk": [
                "Да разберете зошто повторната употреба на лозинки ја шири штетата надвор од една сметка",
                "Да изберете меѓу менаџер на лозинки и хартија, на безбеден начин",
                "Да следите рутина за менување лозинки без да ја изгубите продуктивноста",
            ],
        },
        "body_md": {
            "sq": """## Pse një fjalëkalim i vetëm nuk mjafton

Arsya më e zakonshme pse një llogari thyhet nuk është fjalëkalimi i dobët, por **përsëritja e tij**. Nëse e përdorni të njëjtin fjalëkalim në email, intranet dhe bankë, një vjedhje e vetme jep hyrje në të tria. Sulmuesit e dinë këtë dhe testojnë një fjalëkalim të vjedhur në dhjetëra faqe të tjera — kjo quhet „spray“ dhe është shumë i zakonshëm.

Rregulli i artë: **një llogari, një fjalëkalim**. Kur ndryshon një fjalëkalim, ndryshohen të gjitha llogaritë që përdorin të njëjtin.

## Dy mënyra për t'i ruajtur të ndryshme

**Menaxheri i fjalëkalimeve** është zgjidhja më e sigurt. Ai gjeneron fjalëkalime të gjata e të padukshme, i ruajt të enkriptuara dhe i mbush vetëm në faqen që ju e hapni. Zgjidhni një menaxher me kod të hapur ose të licencuar nga organizata juaj dhe kujdesuni që master-fjalëkalimi të jetë i fortë, i ruajtur vetëm në kokë.

**Fletët ruajtëse** funksionojnë për pak llogari, por vetëm nëse letra nuk është pranish, nuk është e fotografuar dhe nuk mbahet në kuti të hapur në një vend të dukshëm. Nëse vendosni fletë, shënojeni edhe ku e ruajtni.

## Kur duhet ndërruar një fjalëkalim

Ka raste kur duhet të ndërroni një fjalëkalim që e keni përdorur gjatë:

- Kur ndryshon vendi ku punoni ose pajisja kryesore.
- Kur dikush tjetër ka qenë në kontakt me pajisjen tuaj.
- Kur keni qenë në një rrjet publik dhe keni hynë në llogari pa VPN.
- Kur i raportoni një incident tek ekipi i sigurisë.

Në këto raste nuk ndryshoni vetëm një shenjë. Gjeneroni fjalëkalim krejt të ri, ndërroni edhe kodet rezervë dhe kontrolloni nëse janë hapur sesione të tjera.

### Përmbledhje

- **Një llogari, një fjalëkalim** — përsëritja e zgjeron dëmin.
- Menaxheri i fjalëkalimeve është më i sigurt se letra.
- Ndërroni plotësisht fjalëkalimin kur rreziku ndryshon, jo vetëm një shenjë.
""",
            "en": """## Why one strong password is not enough

The most common reason an account gets broken is not a weak password, but **reusing it**. If you use the same password for email, the intranet and online banking, one theft gives access to all three. Attackers know this: they take a stolen password and try it against dozens of other services. This is called “credential spraying” and it is very common.

The golden rule: **one account, one password**. When you change one password, you change every account that shared it.

## Two ways to keep them apart

**A password manager** is the safest option. It generates long, unguessable passwords, stores them encrypted and fills them in only on the site you opened. Choose one with open code or one licensed by your organisation, and make sure the master password is strong and kept in your head only.

**A paper record** works for a small number of accounts, but only if the sheet is not carried around, not photographed and not left in an open box in plain sight. If you keep a sheet, also note where you store it.

## When a password must change

There are situations where you should change a password you have been using:

- You change workplace, home or your main device.
- Someone else has been in contact with your device.
- You used an account on a public network without a VPN.
- You report an incident to the security team.

In these cases, do not just change one symbol. Generate a completely new password, replace the recovery codes as well, and check whether other sessions are still open.

### Summary

- **One account, one password** — reuse spreads the damage.
- A password manager is safer than paper.
- Replace the whole password when the risk changes, not just one symbol.
""",
            "mk": """## Зошто една силна лозинка не е доволна

Најчестата причина зошто некоја сметка се пробива не е слабата лозинка, туку **нејзината повторна употреба**. Ако истата лозинка ја користите за е-пошта, интранет и банка, едно крадење дава пристап до сите три. Нападувачите го знаат тоа: земаат украдена лозинка и ја пробуваат на десетки други сервиси. Тоа се вика „наводнување на податоци” и е многу често.

Златното правило: **една сметка, една лозинка**. Кога ја менувате една лозинка, ги менувате сите сметки што ја делелеле.

## Два начина да ги држите различни

**Менаџерот на лозинки** е најбезбедното решение. Тој генерира долги, непредвидиви лозинки, ги чува шифрирани и ги внесува само на страницата што вие ја отвориле. Изберете еден со отворен код или еден што го лиценцира вашата организација и внимавајте главната лозинка да е силна и да ја чувате само во главата.

**Хартијата** функционира за малку сметки, но само ако листот не се носи наоколу, не се фотографира и не се остава во отворена кутија на видно место. Ако чувате лист, забележете и каде го чувате.

## Кога треба да се менува лозинката

Постојат ситуации во кои треба да ја менувате лозинката што сте ја користеле:

- Менувате работно место, дом или главно уред.
- Некој друг имал контакт со вашето уред.
- Сте користиле сметка на јавна мрежа без VPN.
- Пријавувате инцидент кај тимот за безбедност.

Во овие случаи не менувајте само еден знак. Генерирајте целосно нова лозинка, заменете ги и резервните кодови и проверете дали се уште се отворени други сесии.

### О summarised

- **Една сметка, една лозинка** — повторната употреба ја шири штетата.
- Менаџерот на лозинки е посигурен од хартијата.
- Кога ризикот се менува, менувајте ја целата лозинка, не само еден знак.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një punonjës përdor të njëjtin fjalëkalim për emailin e punës dhe për një servis të lirë kuregullimesh. Një mesazh i pakërkuar nga ai servis ju paralajmëron se llogaria mund të ketë qenë komprometuar. Çfarë duhet të bëjë?",
                    "en": "An employee uses the same password for work email and for a free scheduling service. An unexpected message from that service warns the account may have been compromised. What should they do?",
                    "mk": "Еден вработен ја користи истата лозинка за работната е-пошта и за еден бесплатен сервис за закажување. Неочекувана порака од тој сервис го предупредува дека сметката можеби е компромитирана. Што треба да направи?",
                },
                "scenario_md": {
                    "sq": "Nëse fjalëkalimi ka qenë komprometuar njëherë, ai mbetet i komprometuar kudo ku përdoret.",
                    "en": "If a password has been compromised once, it stays compromised everywhere it is used.",
                    "mk": "Ако лозинката е компромитирана еднаш, така останува компромитирана секаде каде што се користи.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të ndryshojë vetëm fjalëkalimin e emailit të punës, sepse ai është më i rëndësishëm",
                            "en": "To change only the work email password, because that one matters more",
                            "mk": "Да ја смени само лозинката за работната е-пошта, бидејќи таа е поважна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshojë të dy fjalëkalimet me fjalëkalime krejt të ndryshme dhe të aktivizojë MFA",
                            "en": "To change both passwords to completely different ones and to turn on MFA",
                            "mk": "Да ги смени двете лозинки со целосно различни и да ја вклучи МФА",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të mos bëjë gjë, sepse fjalëkalimi është i fortë dhe i ndryshëm",
                            "en": "To do nothing, because the password is strong and different",
                            "mk": "Да не прави ништо, бидејќи лозинката е силна и различна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kontrollojë vetëm nëse ka marrë ndonjë email të çuditshëm",
                            "en": "To only check whether any suspicious emails have arrived",
                            "mk": "Да провери само дали се пристигнале сомнежни пораки",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ndërrimi i vetëm i emailit nuk e mbyll problemin, sepse fjalëkalimi i vjetër vazhdon të përdoret diku tjetër. Duhen të ndryshohen të dyja llogaritë dhe të shtohet MFA.",
                    "en": "Changing only the email does not close the problem, because the old password is still used somewhere else. Both accounts must change, and MFA should be added.",
                    "mk": "Менувањето само на е-поштата не го решава проблемот, бидејќи старата лозинка се користи на друго место. Треба да се променат двете сметки и да се додаде МФА.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Është e sigurt të ndryshoni vetëm një shenjë në një fjalëkalim të vjetër kur dyshoni se është komprometuar.",
                    "en": "Is it safe to change only one symbol in an old password when you suspect it has been compromised?",
                    "mk": "Дали е безбедно да смените само еден знак во стара лозинка кога се сомнева дека е компромитирана?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Po, ndryshimi i një shenjeje e bën të sigurt",
                            "en": "Yes, changing one symbol makes it safe",
                            "mk": "Да, со промена на еден знак станува безбедна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Jo, duhet të zëvendësohet me një fjalëkalim krejt të ri",
                            "en": "No, it has to be replaced with a completely new password",
                            "mk": "Не, мора да се замени со целосно нова лозинка",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Fjalëkalimet e vjedhura shpesh janë versionet e mëparshme të të njëjtit fjalëkalim. Ndryshimi i një shenjeje nuk i prish asgjë sulmuesit, sepse ai e ka tashmë versionin e vjetër.",
                    "en": "Leaked password lists usually contain earlier versions of the same password. Changing one symbol does nothing to an attacker who already has the old version.",
                    "mk": "Списоците од украдени лозинки обично ги содржат постарите верзии на истата лозинка. Промената на еден знак не му прави ништо на нападувачот што веќе ја има старата верзија.",
                },
            },
        ],
    },
    {
        "slug": "mfa-dy-faktor",
        "module_slug": "fjalekalimet-mfa",
        "module_title": {
            "sq": "Fjalëkalimet dhe MFA",
            "en": "Passwords and MFA",
            "mk": "Лозинки и МФА",
        },
        "module_index": 1,
        "lesson_index": 3,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Autentikimi në dy faktorë (MFA)",
            "en": "Two-factor authentication (MFA)",
            "mk": "Двофакторна авентикација (МФА)",
        },
        "objectives": {
            "sq": [
                "Të kuptoni çfarë do të thotë „dy faktorë“ dhe pse shtresa e dytë ka rëndësi",
                "Të zgjidhni mes kodit me njëherë, aplikacionit të autentikimit dhe çelësit fizik",
                "Të veproni shpejt dhe i sigurt kur ju vidhet kodi ose pajisja e MFA-së",
            ],
            "en": [
                "Understand what “two factors” means and why the second layer matters",
                "Choose between one-time codes, an authenticator app and a physical key",
                "Act quickly and safely when your MFA code or device is stolen",
            ],
            "mk": [
                "Да разберете што значи „два фактора“ и зошто е важен вториот слој",
                "Да изберете меѓу еднократни кодови, апликација за авентикација и физички клуч",
                "Да действувате брзо и безбедно кога ви е украден кодот или уредот за МФА",
            ],
        },
        "body_md": {
            "sq": """## Çfarë është MFA

MFA do të thotë autentikim me dy faktorë: pas fjalëkalimit kërkohet edhe një provë e dytë që ju vjen nga një vend që fjalëkalimi nuk e prek. Faktorët janë zakonisht nga tri lloje:

- **Diçka që e di** — fjalëkalimi.
- **Diçka që e ke** — telefoni ose çelësi fizik.
- **Diçka që je** — gishti, fytyra, zëri.

Me fjalëkalim dhe kod që vjen në telefon, hyni vetëm nëse i keni të dyja. Edhe nëse dikush e ka kapur fjalëkalimin, mbetet pa hyrje.

## Cilën metodë të zgjidhni

**Kodi me njëherë** që vjen me SMS është më i thjeshtë, por rrjeti celular nuk është gjithmonë i sigurt dhe SMS-i mund të përputhet në një pajisje të ndërruar. **Aplikacioni i autentikimit** — një fjalëkalim që ndryshon çdo 30 sekonda — është më i sigurt dhe funksionon edhe pa internet. **Çelësi fizik** i sigurimit është zgjidhja më e fortë, sepse fjalëkalimi nuk transferohet jashtë pajisjes suaj.

Për punë, rregulli i mirë është: aktivizoni MFA kudo ku ofrohet, duke filluar nga emaili, banka dhe sistemi i punës.

## Kur diçka shkon njëra

Nëse keni humbur kontrollin e MFA-së, veproni kujdes:

- **Mos e ndërtoni** — vetëm kërkoni një kod të ri.
- **Mos e ndërtoni për një person tjetër** — asnjë punonjës nuk ju lejon të vendosni MFA-në e tij. Kushdo që ju ofron ndihmë pa udhëzime të sigurta po bën mashtrim.
- **Kontrolloni adresat për backup** — SMS-i ndërhyhet nëse telefoni është ndërruar, prandaj mësoni të ndryshoni numrin për kodin rezervë.
- **Ruhni kodet rezervë jashtë emailit** dhe jashtë pajisjeve që mund t'i hapni.

### Përmbledhje

- MFA shton një shtresë që fjalëkalimi vetëm nuk e jep.
- Aplikacioni i autentikimit është më i sigurt se SMS-i; çelësi fizik është më i forti se të dyja.
- Kodet rezervë duhen ruajtur jashtë emailit dhe jashtë pajisjeve të dukshme.
""",
            "en": """## What MFA is

MFA means multi-factor authentication: after the password, a second proof is required, and it comes from a place the password never reaches. The factors usually come in three kinds:

- **Something you know** — the password.
- **Something you have** — your phone or a physical key.
- **Something you are** — your fingerprint, your face, your voice.

With a password plus a code that arrives on your phone, you get in only if you have both. Even if someone has captured your password, they still cannot get in.

## Choosing a method

**A one-time code by SMS** is the simplest, but mobile networks are not always reliable and SMS messages can be redirected to a swapped phone. **An authenticator app** — a password that changes every 30 seconds — is stronger and works without internet. **A physical security key** is the strongest option, because the password never leaves your device.

For work, the good rule is: turn on MFA wherever it is offered, starting with email, banking and the work system.

## When something goes wrong

If you lose control of your MFA, act carefully:

- **Do not share it** — simply request a new code.
- **Do not share it with anyone else** — no colleague will ever ask you to set up their MFA. Anyone offering help without a safe process is impersonating someone.
- **Review the backup addresses** — SMS stops working if your phone is swapped, so learn how to change the number used for the backup code.
- **Keep recovery codes outside email** and outside devices that anyone can open.

### Summary

- MFA adds a layer that the password alone cannot provide.
- An authenticator app is safer than SMS; a physical key is stronger than both.
- Recovery codes must be stored outside email and out of sight.
""",
            "mk": """## Што е МФА

МФА значи двофакторна авентикација: по лозинката се бара уште еден доказ, и тој доаѓа од место што лозинката никогаш не го допира. Факторите обично се три вида:

- **Нешто што го знаете** — лозинката.
- **Нешто што го имате** — телефонот или физичкиот клуч.
- **Нешто што сте** — прстот, лицето, гласот.

Со лозинка и код што доаѓа на вашиот телефон, влегувате само ако ги имате двата. Дури и ако некој ја украл вашата лозинка, сепак не може да влезе.

## Избор на метод

**Еднократниот код преку SMS** е наједноставен, но мобилните мрежи не се секогаш сигурни, а пораките можат да се пренасочат на заменет телефон. **Апликацијата за авентикација** — лозинка што се менува на секои 30 секунди — е посилна и работи без интернет. **Физичкиот клуч за безбедност** е најсилното решение, бидејќи лозинката никогаш не го напушта вашето уред.

За работа, доброто правило е: вклучете ја МФА секаде каде што се нуди, почнувајќи од е-поштата, банката и работниот систем.

## Кога нешто оди по зло

Ако ја изгубите контролата над МФА, внимателно:

- **Не ја споделувајте** — само побарајте нов код.
- **Не ја споделувајте со друг** — ниту еден колега никогаш нема да побара да ја поставите неговата МФА. Секој што нуди помош без постапка што го чува безбедноста е лажен.
- **Проверете ги резервните адреси** — SMS престанува да работи ако телефонот ви е заменет, па научете како да ја смените бројот за резервниот код.
- **Чувајте ги резервните кодови надвор од е-поштата** и надвор од уреди што секој може да ги отвори.

### О summarised

- МФА додава слој што самата лозинка не може да го даде.
- Апликацијата за авентикација е посигурна од SMS-от; физичкиот клуч е посилен од двете.
- Резервните кодови мора да се чуваат надвор од е-поштата и на место што не се на очиглед.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Në telefon ju vjen mesazh nga një numër i panjohur: „Për të siguruar llogarinë tuaj, dërgoni menjëherë kodin që keni marrë nga SMS-i juaj.“ Çfarë bëni?",
                    "en": "A message from an unknown number arrives on your phone: “To secure your account, send us immediately the code you received by SMS.” What do you do?",
                    "mk": "На вашиот телефон доаѓа порака од непознат број: „За да ја обезбедите вашата сметка, испратете веднаш кодот што го добивте по СМС.“ Што правите?",
                },
                "scenario_md": {
                    "sq": "Mesazhi duket i panjohur dhe përmend një punë që nuk e keni kërkuar ju.",
                    "en": "The message looks unknown and refers to an action you never requested.",
                    "mk": "Пораката изгледа непозната и се однесува на дејствие што никогаш не сте го побарале.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'ia dërgoni kodin, sepse mesazhi kërkon vetëm numrin e kodit",
                            "en": "To send the code, because the message only asks for the number",
                            "mk": "Да го испратите кодот, бидејќи пораката бара само бројот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk e dërgoni kodin dhe hapni vetë faqen zyrtare për të kontrolluar",
                            "en": "Not to send the code, and to open the official site yourself to check",
                            "mk": "Да не го испратите кодот и да ја отворите официјалната страница сами да проверите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "T'ia dërgoni gjysmën e kodit, për ta verifikuar identitetin",
                            "en": "To send half of the code, to verify their identity",
                            "mk": "Да му испратите половина од кодот за да ја проверите идентификацијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të përgjigjeni duke kërkuar që t'ju tregojnë emrin e plotë të llogarisë",
                            "en": "To reply asking them to show the full name on the account",
                            "mk": "Да одговорите барајќи да ви покажат целото име на сметката",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Asnjë kërkesë reale nuk kërkon kodin që ju vjen nga telefoni juaj. Kërka të tilla përpiqen t'ju heqin mbrojtjen e MFA-së, ndaj kontrolloni nga faqja zyrtare dhe njoftoni ekipin.",
                    "en": "No legitimate request asks for a code that arrived on your own phone. Such messages try to strip you of your MFA protection, so check through the official site and tell the security team.",
                    "mk": "Ниту еден вистински барање не го бара кодот што дошол на вашиот телефон. Такви пораки се обидуваат да ве лишат од заштитата на МФА, па проверете преку официјалната страница и известете го тимот за безбедност.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Ku duhen ruajtur kodet rezervë të MFA-së? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Where should MFA recovery codes be stored? Select all options that apply.",
                    "mk": "Каде треба да се чуваат резервните кодови за МФА? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Në një menaxher fjalëkalimesh ose në një kuti të sigurt fizike",
                            "en": "In a password manager or in a safe physical box",
                            "mk": "Во менаџер на лозинки или во физички безбеден кутив",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në një fletë të printuar, të ruajtur në kabinet",
                            "en": "On a printed sheet, kept in a cabinet",
                            "mk": "На испечатен лист, чуван во шкаф",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në email-in tuaj të punës",
                            "en": "In your work email",
                            "mk": "Во вашата работна е-пошта",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në një mesazh të dërguar vetesh",
                            "en": "In a message sent to yourself",
                            "mk": "Во порака испратена сам на себе",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kodet rezervë duhet të jenë aty ku i gjeni pa internet dhe pa i dërguar me email ose mesazh, ku mund t'i lexojnë të tjerët. Nëse humbni çdo gjë njëherësh, mund të bllokoheni jashtë llogarisë.",
                    "en": "Recovery codes must be somewhere you can reach without internet and without sending them by email or message, where others can read them. Losing everything at once can lock you out of the account.",
                    "mk": "Резервните кодови мора да се наоѓаат на место каде што ќе ги достигнете без интернет и без да ги испраќате по е-пошта или порака, каде што можат да ги прочитаат другите. Ако изгубите сè наедно, може да останете надвор од сметката.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Keni aktivizuar MFA-në. Cili është rendi i saktë i veprimit kur një kod MFA ju vjen nga një numër i panjohur?",
                    "en": "You have turned on MFA. What is the correct order of action when an MFA code arrives from an unknown number?",
                    "mk": "Вклучиле сте МФА. Кој е правилниот редослед на дејства кога МФА код пристига од непознат број?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të raportoni numrin dhe mesazhin te ekipi i sigurisë",
                            "en": "Report the number and the message to the security team",
                            "mk": "Да ги пријавите бројот и пораката на тимот за безбедност",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "T'ia ktheni kodin numrit për të provuar nëse është i vërtetë",
                            "en": "Send the code back to the number to see if it is genuine",
                            "mk": "Да му го вратите кодот на бројот за да проверите дали е вистински",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndiqni lidhjen që ka mesazhi për të kontrolluar",
                            "en": "Follow the link in the message to check",
                            "mk": "Да го отворите линкот во пораката за да проверите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndërtoni kodin tuaj që të mos duket se është i vërtetë",
                            "en": "Make up your own code so it does not look real",
                            "mk": "Да си измислите свој код за да не изгледа вистински",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Një kod që vjen nga numër i panjohur është përpjekje për t'ju hequr MFA-në. Njoftoni ekipin e sigurisë dhe asnjëherë mos e ndërtoni kodin.",
                    "en": "A code arriving from an unknown number is an attempt to strip you of MFA. Tell the security team and never share the code.",
                    "mk": "Код што пристига од непознат број е настојба да ве лишите од МФА. Известете го тимот за безбедност и никогаш не го споделувајте кодот.",
                },
            },
        ],
    },
    # =================================================================
    # MODULI 2 — PHISHING DHE MASHT RIMET
    # =================================================================
    {
        "slug": "si-njohet-phishing",
        "module_slug": "phishing-mashtrimet",
        "module_title": {
            "sq": "Phishing dhe mashtrimet",
            "en": "Phishing and impersonation",
            "mk": "Фишинг и лажене",
        },
        "module_index": 2,
        "lesson_index": 1,
        "duration_min": 4,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Si njihet phishing-i",
            "en": "How to recognise phishing",
            "mk": "Како да го препознаете фишингот",
        },
        "objectives": {
            "sq": [
                "Të kuptoni çfarë kërkon vërtet phishing-i nga ju",
                "Të identifikoni pesë shenjat më të zakonshme të mashtrimit",
                "Të kontrolloni një mesazh të dyshuar brenda pesë sekondash"
            ],
            "en": [
                "Understand what phishing really wants from you",
                "Identify the five most common warning signs of an impersonation attempt",
                "Check a suspicious message within five seconds",
            ],
            "mk": [
                "Да разберете што навистина бара од вас фишингот",
                "Да ги идентификувате петте најчести знаци на лажното претставување",
                "Да проверите сомнежна порака во пет секунди",
            ],
        },
        "body_md": {
            "sq": """## Çfarë është phishing-i

Phishing-i është mashtrim me email, mesazh ose telefon: dikush imitojnë një person ose institucion që ju besoni për t'ju marrë fjalëkalimin, për t'ju hapur një skedar të dëmtuar ose për t'ju marrë të dhëna që nuk do t'i dërgoni kurrë. Sulmuesi nuk ka nevojë të hyjë në sistem — i mjafton t'ju bindë t'ia jepni ju vetë.

Edhe pse teknologjia po ndryshon, objektivet janë gjithmonë të njëjtat: **të marrin kontroll ose të marrin para**.

## Shenjat që duhen parë

- **Urgjencë artificiale** — „brenda dy orëve“, „llogaria juaj do të mbyllet nesër“.
- **Kërkesë për veprim të çuditshëm** — një bankë nuk ju kërkon fjalëkalimin me email.
- **Përgjigje generike** — „I dashur klient“ ose „I nderuar z. X“, në vend të emrit tuaj.
- **Domen i ngjashëm** — një shkronjë e ndryshuar mund të fshihet në adresë.
- **Ndryshim i papritur** — gabime teksti, ngjyra të çuditshme ose buton që dërton te faqe të huaja.

Asnjë nga këto nuk e dëshmon phishing-in, por disa së bashku janë shenjë paralajmëruese të mjaftueshme për të ndaluar dhe për të kontrolluar.

## Kontrolli i pestë sekondash

Para se të hapni një lidhje ose një bashkëngjitur:

1. **Shikoni adresën e plotë**, jo vetëm emrin e shfaqur. Mund të jetë `perparim.bnk-albn.com` në vend të `banka-tone.al`.
2. **Kontrolloni kush e dërgoi** — emri i shfaqur nuk është adresa e vërtetë e dërguesit.
3. **Hapeni përmbajtjen nga një vend tjetër** — shkruani adresën ju vetë ose përdorni ikonën e faqes së preferuar.
4. **Dëgjojeni tonin** — nëse nuk është e zakonshme, nuk është phishing.

### Përmbledhje

- Phishing-u imitojnë besim për t'ju marrë kontrollin ose paratë.
- Urgjenca, domeni i ngjashëm dhe përgjigjet generike janë shenjat kryesore.
- Kontrolloni adresën e plotë, dërguesin dhe tonin para se të veproni.
""",
            "en": """## What phishing is

Phishing is impersonation by email, message or phone call: someone pret to be a person or an institution you trust, to take your password, to open a harmful file or to obtain data you would never send. The attacker does not need to break into the system — it is enough to convince you to hand it over yourself.

Technology changes, but the objectives do not: **to take control or to take money**.

## The warning signs

- **Artificial urgency** — “within two hours”, “your account will be closed tomorrow”.
- **A request for an unusual action** — a bank does not ask for your password by email.
- **Generic wording** — “Dear customer” or “Dear Mr X” instead of your name.
- **A look-alike domain** — a single different letter can hide in an address.
- **Unexpected style** — spelling mistakes, odd colours, or a button that leads somewhere else.

None of these proves phishing on its own, but several of them together are a warning worth stopping for.

## The five-second check

Before you open a link or an attachment:

1. **Look at the full address**, not just the display name. It may read `perparim.bnk-albn.com` instead of `banka-tone.al`.
2. **Check who sent it** — the display name is not the real sending address.
3. **Open the content from somewhere else** — type the address yourself or use your bookmark.
4. **Listen to the tone** — if it is not how they normally write, treat it as phishing.

### Summary

- Phishing impersonates trust in order to get control or money.
- Urgency, look-alike domains and generic wording are the main signs.
- Check the full address, the sender and the tone before you act.
""",
            "mk": """## Што е фишинг

Фишингот е лажене преку е-пошта, порака или телефонски повик: некој се претставува како лице или институција на која му верувате, за да ви ја земе лозинката, да ви отвори штетен документ или да добие податоци што никогаш не би ги испратиле. Нападувачот не мора да пробие во системот — доволно е да ве убеди да му ги дадете вие самите.

Технологијата се менува, но целите остануваат исти: **да добие контрола или да добие пари**.

## Знаците на кои треба да се внимава

- **Вешталеност** — „во рок од два часа”, „вашата сметка ќе биде затворена утре”.
- **Барање за необично дејство** — банката никогаш не ја бара вашата лозинка по е-пошта.
- **Општи формулации** — „Почитувани клиенте” или „Почитувани г-дин Х” наместо вашето име.
- **Сличен домен** — една поинаква буква може да се скрие во адресата.
- **Неочекуван стил** — грешки во пишувањето, чудни бои или копче што води некаде друго.

Ниту едно од ова не го докажува фишингот, но неколку заедно се доволна аларма за да застанете и проверите.

## Проверка од пет секунди

Пред да отворите линк или прилог:

1. **Погледнете ја целата адреса**, не само прикажаното име. Може да пишува `perparim.bnk-albn.com` наместо `banka-tone.al`.
2. **Проверете кој го испратил** — прикажаното име не е вистинската адреса на испраќачот.
3. **Отворете ја содржината од друго место** — напишете ја адресата самите или употребете ја вашата омилена страница.
4. **Слушајте го тонот** — ако не звучи како што вообичаено пишува, третирајте го како фишинг.

### О summarised

- Фишингот лажно се претставува како доверба за да добие контрола или пари.
- Итногласността, сличните домени и формулациите што звучат општо се главните знаци.
- Пред да дејствувате, проверете ја целата адреса, испраќачот и тонот.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Merrni email nga „Departamenti i Burimeve Njerëzore“ me domen `hr-albn.net`, që ju kërkon ta konfirmoni llogarinë duke klikuar një buton „Konfirmo të dhënat“. Çfarë do të bënit?",
                    "en": "You receive an email from “Human Resources” on the domain `hr-albn.net` asking you to confirm your account by clicking a “Confirm your details” button. What do you do?",
                    "mk": "Добивате е-пошта од „Човечки ресурси“ на доменот `hr-albn.net` што бара да ја потврдите вашата сметка со клик на копче „Потврди ги податоците“. Што правите?",
                },
                "scenario_md": {
                    "sq": "Emaili duket zyrtar: ka logon dhe nënshkrimin e një personi që njihni.",
                    "en": "The email looks official: it has a logo and the signature of someone you know.",
                    "mk": "Е-поштата изгледа официјална: има лого и потпис на некој што го знаете.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Klikoni butonin për të shpejtojnë, sepse HR-ja ka nevojë të verifikojë punonjësit",
                            "en": "Click the button to save time, because HR needs to verify employees",
                            "mk": "Да го кликнете копчето за да заштедите време, бидејќи ЧР треба да ги провери вработените",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk klikoni; hapni sistemin e HR-së nga faqja juaj e zakonshme dhe kontrolloni nëse ka ndonjë kërkesë reale",
                            "en": "Do not click; open the HR system from your usual page and check whether there is a genuine request",
                            "mk": "Да не кликате; отворете го системот на ЧР од вашата вообичаена страница и проверете дали има вистинско барање",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Përgjigjuni duke kërkuar një kopje të dokumenteve të identifikimit për të verifikuar se është i vërtetë",
                            "en": "Reply asking for a copy of identity documents to verify they are genuine",
                            "mk": "Да одговорите барајќи копија од документите за идентификација за да проверите дека се вистински",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Klikoni butonin, por mos shkruani fjalëkalimin — vetëm për të parë çfarë kërkohet",
                            "en": "Click the button but do not type the password, just to see what is requested",
                            "mk": "Да го кликнете копчето, но да не ја внесете лозинката — само за да видите што се бара",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Një kërkesë verifikimi që vjen me email është klasik phishing. Kontrolli nga faqja juaj e zakonshme e konfirmon ose e hedh rastin pa asnjë rrezik.",
                    "en": "A verification request arriving by email is classic phishing. Checking through your usual page confirms or dismisses it with no risk at all.",
                    "mk": "Барање за верификација доставено по е-пошта е класичен фишинг. Проверката преку вашата вообичаена страница го потврдува или го отфрла без никаков ризик.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cila janë shenjat e mundshme të phishing-it? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Which are possible signs of phishing? Select all options that apply.",
                    "mk": "Кои се можни знаци на фишингот? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Domen i ngjashëm me atë të një institucioni të njohur",
                            "en": "A domain that resembles that of a well-known institution",
                            "mk": "Домен сличен на оној на позната институција",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kërkesë për të verifikuar llogarinë duke klikuar një lidhje në email",
                            "en": "A request to verify the account by clicking a link in an email",
                            "mk": "Барање за верификација на сметката со клик на линк во е-пошта",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Email që vjen nga kolegu juaj me nënshkrimin e tij",
                            "en": "An email from your colleague with their signature",
                            "mk": "Е-пошта од вашиот колега со неговиот потпис",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Njoftim nga aplikacioni i bankës në telefon",
                            "en": "A notification from the banking app on your phone",
                            "mk": "Известување од банковската апликација на телефонот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Domeni i ngjashëm dhe verifikimi me klikim janë dy nga shenjat më të zakonshme. Emaili i kolegut dhe njoftimi i aplikacionit mund të jenë krejt të vërtetë, prandaj kontrolloni gjithmonë adresën dhe lidhjen.",
                    "en": "A look-alike domain and click-to-verify are two of the most common signs. A colleague's email and an app notification may be perfectly genuine, so always check the address and the link.",
                    "mk": "Сличниот домен и верификацијата со клик се два од најчестите знаци. Е-поштата на колегата и известувањето од апликацијата може да се сосема вистински, па секогаш проверете ја адресата и линкот.",
                },
            },
        ],
    },
    {
        "slug": "emailet-sms-et-dhe-telefoni",
        "module_slug": "phishing-mashtrimet",
        "module_title": {
            "sq": "Phishing dhe mashtrimet",
            "en": "Phishing and impersonation",
            "mk": "Фишинг и лажене",
        },
        "module_index": 2,
        "lesson_index": 2,
        "duration_min": 4,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Email-e, SMS-e dhe phishing në telefon",
            "en": "Emails, SMS and phone phishing",
            "mk": "Е-пошта, СМС и телефонски фишинг",
        },
        "objectives": {
            "sq": [
                "Të shihni se shenjat e phishing-it janë të njëjta pavarësisht kanalit",
                "Të identifikoni teknikat tipike të emailit, SMS-it dhe telefonit",
                "Të përdorni kontrollin e tre sekundave para se të veproni"
            ],
            "en": [
                "See that the warning signs stay the same whatever the channel",
                "Identify the typical tricks used over email, SMS and phone",
                "Use the three-second check before you act",
            ],
            "mk": [
                "Да видите дека знаците на фишингот се исти без оглед на каналот",
                "Да ги идентификувате типичните трикови преку е-пошта, СМС и телефон",
                "Да ја користите проверката од три секунди пред да дејствувате",
            ],
        },
        "body_md": {
            "sq": """## Kanali nuk e ndryshon rregullin

Phishing-i vjen nga email-i, nga SMS-i, nga telefonata dhe nga rrjetet sociale. Ndryshon vetëm guxhi; **objektivi mbetet i njëjtë**. Me telefonatë, edhe më të rrezikshëm është se nuk ka një adresë email-i që mund ta kontrolloni — duhet t'i keni vetë emrin e institucionit dhe numrin e rregullt.

## Shenjat tipike sipas kanalit

**Email-i** përdor lidhje që fshihin destinacionin, skedarë bashkëngjitur me zgjerime të çuditshme si `.zip` ose `.html`, dhe ndarje të gabuar të fjalëve për të shmangur filtrat automatikë.

**SMS-i** është i shkurtër dhe i përgjithshëm: „Llogaria juaj u bllokua, konfirmoni këtu“. Numrat që përdoren janë lokalë, ndërsa faqja që hapet duket krejt e vërtetë.

**Telefoni** përdor zë të autoritetit: dikush pretendon të jetë nga IT-ja ose nga banka dhe kërkon kodin, PIN-in ose që të vendosni një „ndihmës sigurie“ në ekran. Nuk ekziston asnjë bankë apo kompani që kërkon PIN-in tuaj.

## Kontrolli i tre sekondave

Kur vjen një kërkesë e beftë, kontrolloni tri gjëra:

- A e di kush po ju shkruan pa që ju ta shihni emrin e tij?
- A është kërkesa e tillë normale për atë person?
- A ju kërkon të zgjidhni diçka që keni bërë vetë — një kod, një kredencial, një instalim?

Nëse përgjigjja është „jo“ te njëri prej tyre, nuk veproni. Kërkoni kontaktin e zyrtër nga faqja zyrtare dhe ju vetë.

### Përmbledhje

- Kanali ndryshon, por objektivi i mashtrimit është i njëjtë.
- Mesazhi që kërkon PIN, kod ose instalim është gjithmonë i dyshuar.
- Kur dyshoni, hyni ju vetë te faqja zyrtare dhe kontrolloni aty.
""",
            "en": """## The channel does not change the rule

Phishing arrives by email, by SMS, by phone call and through social media. Only the wrapper changes; **the objective stays the same**. Over the phone it is riskier still, because there is no email address to check — you have to rely on your memory of the institution's name and its real number.

## Typical tricks by channel

**Email** uses links that hide their destination, attachments with unusual extensions such as `.zip` or `.html`, and deliberate typos to slip past automatic filters.

**SMS** is short and vague: “Your account has been blocked, confirm here”. The numbers are often local, while the page that opens looks completely genuine.

**A phone call** uses the voice of authority: someone claims to be from IT or from the bank and asks for the code, the PIN, or for you to install a “security helper” on screen. No bank or company will ever ask for your PIN.

## The three-second check

When a request arrives suddenly, check three things:

- Do you know who is writing, without relying on the name they display?
- Is this request normal for that person or that organisation?
- Are they asking you to complete something only you would be doing — a code, a credential, an installation?

If the answer is “no” to any of them, do not act. Find the official contact on the official site yourself.

### Summary

- The channel changes, but the purpose of the impersonation does not.
- Any message asking for a PIN, a code or an installation is suspect.
- When in doubt, go to the official site yourself and check there.
""",
            "mk": """## Каналот не ја менува правилото

Фишингот доаѓа по е-пошта, по СМС, преку телефонски повик и преку социјалните мрежи. Менува само обвивката; **целта останува иста**. Преку телефонот е уште поризично, бидејќи нема адреса за е-пошта што можете да ја проверите — мора да се потпрете на вашата меморија за името на институцијата и нејзиниот вистински број.

## Вообичаени трикови според каналот

**Е-поштата** користи линкови што го сокриваат одредиштето, прилози со необични наставки како `.zip` или `.html`, и намерни грешки за да ги избегнат автоматските филтри.

**СМС-от** е краток и нејасен: „Вашата сметка е блокирана, потврдете тука”. Броевите често се локални, а страницата што се отвора изгледа целосно вистинска.

**Телефонскиот повик** ја користи авторитетот на гласот: некој се претставува како ИТ или од банката и бара кодот, ПИН-от или бара да инсталирате „помошник за безбедност” на екранот. Ниту една банка или компанија никогаш не го бара вашиот ПИН.

## Проверка од три секунди

Кога ненадежно се појавува барање, проверете три работи:

- Знаете ли кој пишува, без да се потпрете на прикажаното име?
- Дали ова барање е нормално за тоа лице или таа организација?
- Бараат ли да завршите нешто што само вие би биле го направиле — код, податок за најава, инсталација?

Ако на кој било од нив одговорот е „не”, не дејствувајте. Пронајдете го официјалниот контакт на официјалната страница, сами.

### О summarised

- Каналот се менува, но целта на лажното претставување е иста.
- Секоја порака што бара ПИН, код или инсталација е сомнежна.
- Кога се сомневате, влезете сами на официјалната страница и проверете таму.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Telefonon ju një person që pretendon të jetë nga IT-ja e organizatës suaj dhe thotë se llogaria juaj ka një problem teknik. Kërkoni që t'i jepni kodin që keni marrë nga SMS-i. Çfarë bëni?",
                    "en": "Someone claiming to be from your organisation's IT team calls and says your account has a technical problem. They ask you to read out the code you received by SMS. What do you do?",
                    "mk": "Се јавува некој што се претставува како ИТ од вашата организација и вели дека вашата сметка има технички проблем. Бара од вас да им го дадете кодот што го сте добиле по СМС. Што правите?",
                },
                "scenario_md": {
                    "sq": "Telefonuesi është i qetë dhe i sigurt, dhe ka emrin tuaj në ekran.",
                    "en": "The caller sounds calm and confident, and your name is already on screen.",
                    "mk": "Повикувачот е тивок и самоуверен, а вашето име веќе е на екранот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'ia jepni kodin, sepse nuk është fjalëkalim dhe nuk ka rrezik",
                            "en": "To give the code, because it is not a password and there is no risk",
                            "mk": "Да му го дадете кодот, бидејќи тоа не е лозинка и нема ризик",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk e jepni kodin; thirni IT-në nga numri i brendshëm dhe kontrolloni rastin",
                            "en": "Not to give the code; to call IT on the internal number and check the case",
                            "mk": "Да не му го дадете кодот; да се јавите на ИТ на внатрешниот број и да го проверите случајот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "T'ia jepni gjysmën e kodit, për ta verifikuar identitetin",
                            "en": "To give half of the code, to verify their identity",
                            "mk": "Да му дадете половина од кодот за да ја проверите идентификацијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkoni që t'ju dërgojnë një email zyrtër nga adresa e tyre",
                            "en": "To ask them to send an official email from their address",
                            "mk": "Да ги побарате да ви испратaат официјална е-пошта од нивната адреса",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Kërkesa për kod është gjithmonë mashtrim, pavarësisht kush zë se është. Numri i brendshëm ose faqja zyrtare e organizatës ju mban të sigurt.",
                    "en": "A request for a code is always impersonation, whoever claims to be calling. The internal number or the organisation's official site keeps you safe.",
                    "mk": "Барањето за код се секогаш лажене, без оглед кој се претставува дека звони. Внатрешниот број или официјалната страница на организацијата ви чуваат сигурни.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cili nga këto është shenja më e besueshme se një mesazh është mashtrim?",
                    "en": "Which of these is the most reliable sign that a message is an impersonation attempt?",
                    "mk": "Кој од овие е најсигурен знак дека пораката е маскореда?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Email-i vjen nga një adresë që përmban emrin e kompanisë",
                            "en": "The email comes from an address that contains the company name",
                            "mk": "Е-поштата доаѓа од адреса што го содржи името на компанијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Mesazhi kërkon një kod që keni marrë nga telefoni juaj",
                            "en": "The message asks for a code that arrived on your own phone",
                            "mk": "Пораката бара код што го добивте на вашиот телефон",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Mesazhi përmban logon e kompanisë",
                            "en": "The message contains the company logo",
                            "mk": "Пораката го содржи логото на компанијата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Mesazhi ka shkronja të mëdha në titull",
                            "en": "The message uses capital letters in the subject",
                            "mk": "Пораката користи големи букви во насловот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Asnjë institucion nuk kërkon kodin që ju vjen nga telefoni juaj — as bankë, as IT, as kompania juaj. Emri në adresë, logot dhe shkronjat e mëdha janë të gjitha lehtë për t'u falsifikuar.",
                    "en": "No institution asks for a code that arrived on your own phone — not a bank, not IT, not your employer. A name in an address, a logo and capital letters are all easy to fake.",
                    "mk": "Ниту една институција не го бара кодот што дошол на вашиот телефон — ниту банката, ниту ИТ, ниту вашиот работодавач. Името во адресата, логото и големите букви лесно се фалсификуваат.",
                },
            },
        ],
    },
    {
        "slug": "mashtrimet-dhe-urgjencat",
        "module_slug": "phishing-mashtrimet",
        "module_title": {
            "sq": "Phishing dhe mashtrimet",
            "en": "Phishing and impersonation",
            "mk": "Фишинг и лажене",
        },
        "module_index": 2,
        "lesson_index": 3,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Mashtrimet dhe presioni për të vendosur shpejt",
            "en": "Scams and pressure to decide fast",
            "mk": "Измами и притисокот да се одлучува брзо",
        },
        "objectives": {
            "sq": [
                "Të njihni mekanizmat psikologjikë që përdorin mashtrimet: urgjencë, autoritet, frikë dhe zbutje",
                "Të kuptoni thirrjet me zë të sintetizuar dhe kërkesat e rreme si punë",
                "Të zbatoni një procedurë katër-hapëshe para se të veproni"
            ],
            "en": [
                "Recognise the psychological levers used by scams: urgency, authority, fear and flattery",
                "Understand synthetic voice calls and fake job offers as phishing",
                "Apply a four-step procedure before you act",
            ],
            "mk": [
                "Да ги препознаете психолошките механизми што ги користат измамите: итност, авторитет, страв и ласкање",
                "Да разберете ги синтетичките телефонски повици и лажните понуди за работа како фишинг",
                "Да примените постапка од четири чекори пред да дејствувате",
            ],
        },
        "body_md": {
            "sq": """## Pse funksionojnë mashtrimet

Mashtrimet nuk përdorin vetëm email. Ato përdorin **njerëz**: dikush që ju bind me zë të ngurtë, me afat, me autoritet ose me frikë. Mekanizmat më të zakonshëm janë:

- **Urgjencë** — „kjo ofertë mbaron nesër“, „llogaria do të mbyllet brenda orës“.
- **Autoritet** — „mësuesi juaj“, „taksa“, „sanksionet“.
- **Frika** — „video juaj po qarkulon“, „karta do të bllokohet“.
- **Zbutja** — „kemi një ofertë speciale për ju“, „një mërshije falas për kredencialet tuaja“.

## Teknikat e reja

Disa mashtrime sot janë **thirrje me zë të sintetizuar**: fjalët e një kolegu ose familjari bien pak pa shkuarë nga origjinali. Shkruani një mesazh në kanalin që zakonisht nuk e përdorni me atë person dhe kërkoni konfirmim nga një numër që e keni ruajtur.

Tjetër teknika është **kërkesa e punës**: email me ofertë të mirë pagese dhe detyrë për të ndërtuar diçka ose për të hapur një skedar. Edhe pse puna ekziston, qëllimi është të vendoset softuer i dëmtuar në pajisjen tuaj.

## Vendimi i vetëm që ruan

Kur vjen diçka e pazotë:

1. **Ndaluni.** Mos klikoni, mos paguani, mos jepni kod.
2. **Kontrolloni në një kanal tjetër** — telefoni nga numri i ruajtur ose takimi në person.
3. **Kërkoni kohë.** Ndonjë kërkesë e vërtetë nuk ka pse të humbë një natë gjumi.
4. **Raportoni** në kanalin që organizata juaj ka për raportim (shih modulin 5).

Nëse të thonë „po, por vetëm tani“, saktësisht kjo është arsyeja për të ndarë kohën me kujdes.

### Përmbledhje

- Mashtrimet luajnë me urgjencë, autoritet, frikë dhe zbutje.
- Thirrjet me zë të sintetizuar dhe kërkesat e punës janë forma të reja.
- Ndaluni, kontrolloni në një kanal tjetër, kërkoni kohë dhe raportoni.
""",
            "en": """## Why scams work

Scams do not rely on email alone. They rely on **people**: someone who persuades you with a firm voice, a deadline, an authority or a fear. The most common levers are:

- **Urgency** — “this offer ends tomorrow”, “your account closes within the hour”.
- **Authority** — “your manager”, “the tax office”, “the fine”.
- **Fear** — “your video is circulating”, “your card will be blocked”.
- **Flattery** — “we have a special offer for you”, “a free upgrade for your account”.

## Newer techniques

Some scams today are **synthetic voice calls**: the words of a colleague or a relative come through slightly off. Message the person on a channel you do not normally use and confirm through a number you already had saved.

Another technique is the **fake job offer**: an email with attractive pay and a task to build something or open a file. Even if the job is real, the aim is to install harmful software on your device.

## The one decision that saves you

When something unexpected arrives:

1. **Stop.** Do not click, do not pay, do not give a code.
2. **Check through another channel** — call the saved number, or meet in person.
3. **Ask for time.** A genuine request never needs to cost you a sleepless night.
4. **Report it** through the channel your organisation has for reporting (see module 5).

If they tell you “yes, but only right now”, that is exactly the reason to slow down.

### Summary

- Scams pull on urgency, authority, fear and flattery.
- Synthetic voice calls and fake job offers are the newer shapes.
- Stop, check through another channel, ask for time and report.
""",
            "mk": """## Зошто измамите функционираат

Измамите не се базираат само на е-пошта. Тие се базираат на **луѓе**: некој што ве убедува со цврст глас, со краен рок, со авторитет или со страв. Најчестите механизми се:

- **Итност** — „оваа понуда завршува утре”, „сметката ќе се затвори за еден час”.
- **Авторитет** — „вашиот раководител”, „даночното одделение”, „глобата”.
- **Страв** — „вашето видео се шири”, „картата ќе биде блокирана”.
- **Ласкање** — „имаме специјална понуда за вас”, „бесплатно унапреддување за вашата сметка”.

## Постари техники

Денес некои измами се **телефонски повици со синтетички глас**: зборовите на колега или роднина се слушат малку поинакваат од оригиналот. Напишете порака на канал што вообичаено не го користите со тоа лице и побарајте потврда преку број што веќе го имате зачуван.

Друга техника е **лажна понуда за работа**: е-пошта со атрактивна плата и задача да изградите нешто или да отворите документ. Дури и ако работата постои, целта е да се инсталира штетен софтвер на вашето уред.

## Едното решение што го штити

Кога се појави нешто неочекувано:

1. **Застанете.** Не кликајте, не плаќајте, не давајте код.
2. **Проверете преку друг канал** — телефон од зачуваниот број или средба лице в лице.
3. **Барајте време.** Вистинско барање никогаш не мора да ви ја дену ноќта.
4. **Пријавете го** преку каналот што вашата организација го има за пријавување (видете модул 5).

Ако ви кажат „да, но само сега”, токму тоа е причината да забавите.

### О summarised

- Измамите играат со итност, авторитет, страв и ласкање.
- Повиците со синтетички глас и лажните понуди за работа се постарите облици.
- Застанете, проверете преку друг канал, побарајте време и пријавете.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Në një mesazh në telefon ju thuhet: „Soni, unë jam drejtori, jam jashtë në takim dhe nuk kam mundësi të flas. Më dërgoni menjëherë numrin e kartës që të bëj një pagesë për një punëtor të ri.“ Çfarë do të bënit?",
                    "en": "A phone message says: “Hi, this is the director. I am in a meeting and cannot talk right now. Send me your card number immediately so I can pay a new employee.” What do you do?",
                    "mk": "Во телефонска порака ви се вели: „Здраво, јас сум директорот, сум на состанок и не можам сега да зборувам. Испратете ми веднаш бројот на картата за да платам нов работник.“ Што правите?",
                },
                "scenario_md": {
                    "sq": "Mesazhi vjen nga numri i drejtorit dhe përmend një punëtor të ri që nuk e njihni.",
                    "en": "The message comes from the director's number and mentions a new employee you do not know.",
                    "mk": "Пораката доаѓа од бројот на директорот и споменува нов работник што не го знаете.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'i dërgoni numrin e kartës, sepse kërkesa vjen nga numri i drejtorit",
                            "en": "To send the card number, because the request comes from the director's number",
                            "mk": "Да му го испратите бројот на картата, бидејќи барањето доаѓа од бројот на директорот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk do t'i dërgoni kartën; do të thoni se keni një numër zyrtër për kontrollim dhe do ta thirni aty",
                            "en": "Not to send the card; you will say you have an official number to check and you will call there",
                            "mk": "Да не ја испратите картата; ќе кажете дека имате официјален број за проверка и ќе се јавите таму",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "T'i dërgoni vetëm katër shifrat e fundit",
                            "en": "To send only the last four digits",
                            "mk": "Да му испратите само последните четири цифри",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i dërgoni numrin, por të kërkoni që të mos e përdorë para se të fluturojnë në email",
                            "en": "To send the number, but ask them not to use it until they confirm by email",
                            "mk": "Да му го испратите бројот, но да побарате да не го користат сè додека не потврдат по е-пошта",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Numri i telefonit nuk provon kush është në fund të linjës, veçanërisht kur thirrja thotë se nuk mund të flasë. Duhet një kanal tjetër për verifikim, jo më shumë besim në të njëjtin kanal.",
                    "en": "A phone number does not prove who is on the line, especially when the caller says they cannot talk. Verification needs a different channel, not more trust in the same one.",
                    "mk": "Телефонскиот број не докажува кој е на крајот на линијата, особено кога повикувачот вели дека не може да зборува. Проверката бара друг канал, а не уште повеќе доверба во истиот.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë shenjat që një mesazh përdor manipulim? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Which signs show that a message is using manipulation? Select all options that apply.",
                    "mk": "Кои знаци покажуваат дека пораката користи манипулација? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Afat i shkurtër që kërkon vendim të menjëhershëm",
                            "en": "A very short deadline that demands an immediate decision",
                            "mk": "Многу краен рок што бара неодложна одлука",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kërkesë që ndryshon nga ajo që bëhet zakonisht",
                            "en": "A request that differs from what usually happens",
                            "mk": "Барање што се разликува од вообичаеното",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Përmend emrin tuaj dhe përdor ton shqip",
                            "en": "It mentions your name and uses a friendly tone",
                            "mk": "Го споменува вашето име и користи пријатен тон",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Vjen në orar zyrtë të punës",
                            "en": "It arrives during normal working hours",
                            "mk": "Пристига во редовно работно време",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Afati i shkurtër dhe ndryshimi nga zakoni janë të dy të njëjtit tip manipulimi. Emri juaj dhe orari i punës janë informacione që mashtrimi i merr lehtë.",
                    "en": "A short deadline and a break from the usual pattern are two faces of the same manipulation. Your name and the working hours are details an impersonator can obtain easily.",
                    "mk": "Краткиот рок и отстапувањето од вообичаеното се две страни на истата манипулација. Вашето име и работното време се податоци што маскирачот лесно ги добива.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Një mesazh ju njofton se keni fituar një çmim dhe kërkon një „taksë dërgesje“ para se t'jua dërgesh. Çfarë bëni?",
                    "en": "A message says you have won a prize and asks for a “delivery fee” before sending it. What do you do?",
                    "mk": "Порака ве известува дека сте освоиле награда и бара „такса за доставање“ пред да ви ја испрати. Што правите?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të paguani, sepse çmimi mund të jetë i vërtetë",
                            "en": "To pay, because the prize might be genuine",
                            "mk": "Да платите, бидејќи наградата може да биде вистинска",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos paguani dhe ta raportoni si mashtrim",
                            "en": "Not to pay, and to report it as a scam",
                            "mk": "Да не платите и да го пријавите како измама",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të paguani vetëm gjysmen, për të parë nëse vijon përgjigje",
                            "en": "To pay only half, to see whether a reply comes",
                            "mk": "Да платите само половина, за да видите дали следува одговор",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të pyesni një koleg nëse e ka marrë të njëjtin mesazh",
                            "en": "To ask a colleague whether they received the same message",
                            "mk": "Да прашате колега дали го добил истиот месиџ",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Çdo kërkesë për para për të marrë një çmim është mashtrim. Edhe një „taksë e vogël“ është vetëm hapi i parë: kërkesa vijnë gjithmonë me shumëfish.",
                    "en": "Any request for money in order to receive a prize is a scam. Even a small “fee” is only the first step: the demands always grow.",
                    "mk": "Секое барање за пари за да добиете награда е измама. Дури и мала „такса“ е само првиот чекор: барањата секогаш се зголемуваат.",
                },
            },
        ],
    },
    # =================================================================
    # MODULI 3 — PAJISJET, UPDATE-T DHE BACKUP
    # =================================================================
    # =================================================================
    {
        "slug": "pajisjet-e-punes",
        "module_slug": "pajisjet-backup",
        "module_title": {
            "sq": "Pajisjet, update-t dhe backup",
            "en": "Devices, updates and backups",
            "mk": "Уреди, ажурирања и резервни копии",
        },
        "module_index": 3,
        "lesson_index": 1,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Pajisjet e punës dhe siguria e tyre",
            "en": "Work devices and their security",
            "mk": "Работни уреди и нивната безбедност",
        },
        "objectives": {
            "sq": [
                "Të kuptoni pse pajisja është portë drejt të dhënave të punës",
                "Të aktivizoni tri masat bazë: bllokim ekrani, enkriptim dhe biometri",
                "Të veproni saktë kur përdorni pajisje personale ose kur pajisja humbet"
            ],
            "en": [
                "Understand why the device is a doorway to work data",
                "Turn on the three basics: screen lock, encryption and biometrics",
                "Act correctly when using personal devices or when a device is lost",
            ],
            "mk": [
                "Да разберете зошто уредот е врата кон работните податоци",
                "Да ги вклучите трите основни работи: заклучување на екранот, шифрирање и биометрија",
                "Да постапувате правилно кога користите личен уред или кога уредот се изгубил",
            ],
        },
        "body_md": {
            "sq": """## Pajisja juaj është portë drejt informacionit

Kush ka kontrollin e pajisjes suaj ka zakonisht edhe çfarëdo gjë që ju shkruani aty. Prandaj puna nuk nis me pyetjen „a e kam email-in të sigurt“, por me vetë pajisjen.

Tri masa bazë:

- **Ekran me bllokim** — aktivizoni mbylljen automatike dhe kërkoni kod pas një periudheje qetësie.
- **Disk i enkriptuar** — nëse dikush vidhet laptopi, të dhënat të mos hapen dot.
- **Biometria plus kod** — gishti është më i shpejtë dhe më i sigurt se një fjalëkalim i thjeshtë në ekran.

## Përditësimet janë mbrojtja më e qëndrueshme

**Përditësimet e sigurisë** janë më të rëndësishme se çdo program i ri që instaloni. Shumica e sulmuesve përdorin një vrimë të njohur, për të cilën del njëri patch pas pak muajsh. Pa përditësim, pajisja juaj mbetet e hapur për sulme që tashmë janë zgjidhur.

Përditësimet ndihmojnë edhe kur lidheni me Wi-Fi të huaj: pajisja e vjetër dhe e paazhurnuar ngrinë vetë trafikun e vet, por jo pajisjet e tjera në rrjet.

## Kur përdorni pajisje personale

Nëse punoni me telefonin ose laptopin tuaj, zbatoni të njëjtat rregulla: kod, bllokim ekrani, përditësime të menjëhershme dhe **mos ruajtja e dokumenteve të punës në pajisje pa enkriptim**. Kontrolloni çfarë leje aplikacionet kërkojnë për të dhënat e punës.

Nëse keni humbur një pajisje, njoftoni menjëherë ekipin e sigurisë. Nëse e raportoni brenda orës së parë, shpesh mbulohet nga sigurimi dhe sesionet revokohen para se dikush të hyjë.

### Përmbledhje

- Pajisja e sigurt është baza: ekran i bllokuar, disk i enkriptuar, biometri.
- Përditësimet e sigurisë mbyllin vrimat që sulmuesit i përdorin njëherësh.
- Pajisjet personale kërkojnë të njëjtat masa dhe duhen raportuar shpejt nëse humbin.
""",
            "en": """## Your device is a doorway to information

Whoever controls your device usually controls everything you write on it. That is why security starts with the device itself, not with the question of whether your email is safe.

Three basics:

- **A locked screen** — turn on automatic locking and require a code after a short idle period.
- **An encrypted disk** — if someone steals the laptop, the data does not open.
- **Biometrics plus a code** — a fingerprint is faster and safer than a simple on-screen password.

## Updates are the most durable protection

**Security updates** matter more than any new program you install. Most attackers use a known weakness, for which a patch appears after a few months. Without the update, your device stays open to attacks that have already been fixed.

Updates also help when you connect to an unknown Wi-Fi network: an old, unpatched device protects its own traffic, but not the other devices on the network.

## When you use a personal device

If you work from your own phone or laptop, apply the same rules: a code, a screen lock, prompt updates and **do not keep work documents on an unencrypted device**. Check what permissions apps request for work data.

If you lose a device, tell the security team immediately. Reporting it within the first hour often means insurance covers the loss and sessions are revoked before anyone gets in.

### Summary

- A secure device is the base: locked screen, encrypted disk, biometrics.
- Security updates close the weaknesses attackers reuse.
- Personal devices need the same measures, and losses must be reported quickly.
""",
            "mk": """## Вашиот уред е врата кон информациите

Кој што ја контролира вашиот уред, вообичаено го контролира и сè што запишувате на него. Затоа безбедноста почнува од уредот, а не од прашањето дали вашата е-пошта е безбедна.

Три основни работи:

- **Заклучен екран** — вклучете автоматско заклучување и барајте код по кратко мирување.
- **Шифриран диск** — ако некој го украде лаптопот, податоците да не се отворат.
- **Биометрија и код** — прстот е побрз и посигурен од обична лозинка на екранот.

## Ажурирањата се најтрајната заштита

**Ажурирањата за безбедност** се важни повеќе од која било нова програма што ја инсталирате. Повеќето нападувачи користат позната слабост, за која по неколку месеци се појавува исправка. Без ажурирањето, вашиот уред останува отворен за напади што веќе се решени.

Ажурирањата помагаат и кога се поврзувате со непознат WiFi: стариот и неажуриран уред го штити само сопствениот сообраќај, а не и другите уреди во мрежата.

## Кога користите личен уред

Ако работите од својот телефон или лаптоп, примените ги истите правила: код, заклучување на екранот, брз ажурирања и **чување на работни документи само на уред со шифрирање**. Проверете какви дозволи бараат апликациите за работните податоци.

Ако ја изгубите една справа, веднаш известете го тимот за безбедност. Ако пријавите во првиот час, често осигурувањето го покрива губиткото и сесиите се отказваат пред некој да влезе.

### О summarised

- Безбедниот уред е темелот: заклучен екран, шифриран диск, биометрија.
- Ажурирањата за безбедност ги затвораат слабостите што нападувачите ги користат повторно.
- Личните уреди бараат исти мерки и мора да се пријавуваат брзо при изгубено.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Laptopi juaj i punës është në servis dhe duhet t'ia lërni teknikëve. Në ekran ka një listë me të dhëna të klientëve dhe një email të hapur. Çfarë bëni para se ta lërni?",
                    "en": "Your work laptop is going for repair and you have to leave it with the technicians. There is a list of client data on screen and an open email. What do you do before leaving it?",
                    "mk": "Вашиот работен лаптоп оди на сервис и треба да го оставите кај техничарите. На екранот има список со податоци на клиенти и отворен мејл. Што правите пред да го оставите?",
                },
                "scenario_md": {
                    "sq": "Teknikët do ta kenë pajisjen në dorë për disa orë, ndërsa puna nuk pushon.",
                    "en": "The technicians will hold the device for a few hours, and work does not stop.",
                    "mk": "Техничарите ќе го имаат уредот неколку часа, а работата не запира.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E lini laptopin ashtu, sepse ekrani ka bllokim dhe askush nuk do ta moshtojë",
                            "en": "Leave the laptop as it is, because the screen is locked and nobody will touch it",
                            "mk": "Да го оставите лаптопот како што е, бидејќи екранот е заклучен и никој нема да го допре",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "E mbyllni sesionet, e bllokoni ekranin me kod dhe kërkoni që pajisja të ruhet në vend të sigurt",
                            "en": "Close the sessions, lock the screen with a code, and ask for the device to be kept in a secure place",
                            "mk": "Да ги затворите сесиите, да го заклучите екранот со код и да побарате уредот да се чува на безбедно место",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "E fshini vetëm emailin e hapur",
                            "en": "Delete only the open email",
                            "mk": "Да го избришете само отворениот мејл",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkoni që teknikët ta hapin dhe t'ju tregojnë nëse ka problem",
                            "en": "Ask the technicians to open it and show you whether there is a problem",
                            "mk": "Да побарате техничарите да го отворат и да ви покажат дали има проблем",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Bllokimi i ekranit nuk mbron nga dikush që e ka pajisjen fizikisht. Mbyllja e sesioneve dhe ruajtja e pajisjes në vend të sigurt janë masat që zbresin rrezikun.",
                    "en": "A screen lock does not protect you from someone holding the device. Closing sessions and keeping the device in a secure place are the measures that reduce the risk.",
                    "mk": "Заклучувањето на екранот не штити од некој што го држи уредот физички. Затворањето на сесиите и чувањето на уредот на безбедно место се мерките што го намалуваат ризикот.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Përditësimet automatike të sigurisë janë më të rëndësishme se programet e reja që instaloni.",
                    "en": "Automatic security updates matter more than the new programs you install.",
                    "mk": "Автоматските ажурирања за безбедност се важни повеќе од новите програми што ги инсталирате.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E vërtetë",
                            "en": "True",
                            "mk": "Точно",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Jo — vetëm programet e reja e mbajnë pajisjen të sigurt",
                            "en": "False — only new programs keep the device safe",
                            "mk": "Неточно — само новите програми ја чуваат безбедноста на уредот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Shumica e sulmeve përdorin vrima të vjetra që janë rregulluar me një përditësim. Pa atë përditësim, pajisja mbetet e hapur ndaj sulmeve të njohura.",
                    "en": "Most attacks reuse old weaknesses that have already been patched. Without the update, the device stays open to well-known attacks.",
                    "mk": "Повеќето напади користат стари слабости што веќе се исправени. Без ажурирањето, уредот останува отворен за добро познати напади.",
                },
            },
        ],
    },
    {
        "slug": "perparimete-dhe-instalimet",
        "module_slug": "pajisjet-backup",
        "module_title": {
            "sq": "Pajisjet, update-t dhe backup",
            "en": "Devices, updates and backups",
            "mk": "Уреди, ажурирања и резервни копии",
        },
        "module_index": 3,
        "lesson_index": 2,
        "duration_min": 4,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Aplikacionet, shtojcat dhe instalimet e sigurta",
            "en": "Apps, extensions and safe installs",
            "mk": "Апликации, додадници и безбедни инсталации",
        },
        "objectives": {
            "sq": [
                "Të njihni tri vendet nga vijnë instalimet e padëshirueshme",
                "Të kontrolloni lejet dhe burimin para se të instaloni diçka",
                "Të bëni një vetëkontroll të shkurtër të pajisjes suaj"
            ],
            "en": [
                "Know the three places unwanted installations come from",
                "Check permissions and the source before installing anything",
                "Run a short self-check on your own device",
            ],
            "mk": [
                "Да знаете од кои три места доаѓаат несаканите инсталации",
                "Да ги проверите дозволите и изворот пред инсталација",
                "Да направите кратка самопроверка на вашиот уред",
            ],
        },
        "body_md": {
            "sq": """## Ku vijnë instalimet

Shumica e instalimeve të padëshirueshme vijnë nga tri vende: reklama që shfaqet me „merr tani“, faqe që ju kërkojnë „lejo njoftimet“ pa arsye, dhe arkive që merrni me email. Të gjitha kanë të njëjtin model — **ju klikoni, sistemi instalon vetë**.

## Rregullet para se të instaloni

- **Nga burimi zyrtar** — vetëm nga faqja e zhvilluesit ose dyqani i aplikacioneve.
- **Kontrolloni lejet** — një kalkulator nuk ka pse të lexojë kontaktet tuaja ose të ndiqë pozicionin.
- **Hiqni shtojcat që nuk i përdorni** — çdo shtojëse është kod që punon në llogarinë tuaj.
- **Mos instaloni nga një „kryerje e detyrës“ në telefon** — është një nga rrugët më të zakonshme për programe të dëmtuara.

## Vetëkontrolli në dy minuta

Para se të mbyllni punën, kontrolloni:

- A ka ndryshuar papritur diçka në shiritin e shtojcave të shfletuesit?
- A ka programe të reja që nuk i keni instaluar ju?
- A janë aktivizuar leje që nuk ju duhen?

Nëse diçka nuk përshtatet, hiqeni dhe njoftoni ekipin e sigurisë. Mos fshini vetë një skedar që nuk e njihni, sepse mund të jetë pjesë e sistemit — ndiqni udhëzimet e ekipit të IT.

## Rregulli i artë

Nëse nuk e kuptoni pse një program kërkon një leje të caktuar, ai nuk është programi që ju duhet. Kjo vlen edhe për shtojcat „falas“ që duken se ju kursojnë kohë.

### Përmbledhje

- Instalimet vijnë nga reklama, nga lejet e pakërkuara dhe nga arkivet e email-it.
- Instaloni vetëm nga burimi zyrtar dhe kontrolloni lejet.
- Kontrolloni shtojcat dhe programet herë pas gjashtë muajsh, jo vetëm pas një incidenti.
""",
            "en": """## Where installations come from

Most unwanted installations arrive from three places: an advertisement offering a “free task”, a page asking you to “allow notifications” for no reason, and an archive that arrives by email. They all follow the same pattern — **you click, the system installs on its own**.

## Rules before you install

- **Use the official source** — only the developer's own page or the app store.
- **Check the permissions** — a calculator has no reason to read your contacts or follow your location.
- **Remove extensions you do not use** — every extension is code running in your account.
- **Never install from a “task” on your phone** — it is one of the most common routes for malicious software.

## A two-minute self-check

Before you close the working day, look at:

- Has anything new appeared in the browser's extension bar?
- Are there programs you did not install yourself?
- Are permissions enabled that you do not need?

If something does not add up, remove it and tell the security team. Do not delete a file you do not recognise on your own, because it may be part of the system — follow the instructions from your IT team.

## The golden rule

If you cannot explain why a program needs a particular permission, it is not the program you need. This applies to “free” extensions that seem to train you.

### Summary

- Installations come from advertisements, from unrequested permissions and from emailed archives.
- Install only from the official source and check the permissions.
- Review extensions and programs regularly, not only after an incident.
""",
            "mk": """## Од каде доаѓаат инсталациите

Повеќето несакани инсталации доаѓаат од три места: реклама што нуди „бесплатна задача”, страница што бара да дозволите известувања без причина, и архива што пристигнува по е-пошта. Сите го следат истиот модел — **вие кликате, системот сам инсталира**.

## Правила пред инсталација

- **Од официјалниот извор** — само од страницата на програмерот или од продавницата на апликации.
- **Проверете ги дозволите** — калкулаторот нема никаква причина да ги чита вашите контакти или да ја следи вашата локација.
- **Отстранете ги додадниците што не ги користите** — секој додадник е код што работи во вашата сметка.
- **Никогаш не инсталирајте од „задача” на телефонот** — тоа е еден од најчестите патишта за штетен софтвер.

## Самопроверка за две минути

Пред да завршите со денот, проверете:

- Дали нешто ново се појави на лентата со додадниците во прелистувачот?
- Дали има програми што не сте ги инсталирале самите?
- Дали се активнирани дозволи што не ви се потребни?

Ако нешто не се sqemeron, отстранете го и известете го тимот за безбедност. Не бришете самите датотека што не ја препознавате, бидејќи може да е дел од системот — следете ги упатствата на вашиот ИТ тим.

## Златно правило

Ако не можете да објасните зошто некоја програма бара одредено дозвола, тогаш тоа не е програмата што ви е потребна. Тоа важи и за „бесплатните” додадници што изгледаат како да ве учат.

### О summarised

- Инсталациите доаѓаат од реклами, од небарани дозволи и од архиви пристигнати по е-пошта.
- Инсталирајте само од официјалниот извор и проверете ги дозволите.
- Редовно прегледувајте ги додадниците и програмите, не само по инцидент.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Ndërsa punoni, del një kërkesë që thotë „Lejo ndarjen e ekranit“ nga një faqe që nuk e keni kërkuar ju. Çfarë bëni?",
                    "en": "While you are working, a page you never opened asks you to “allow screen sharing”. What do you do?",
                    "mk": "Додека работите, се појавува страница што никогаш не сте ја отвориле и бара „Дозволи споделување на екранот“. Што правите?",
                },
                "scenario_md": {
                    "sq": "Faqja duket si ndonjë panel i thjeshtë dhe butoni është i vetmi gjë që duhet shtypur.",
                    "en": "The page looks like a simple dashboard and the button seems to be the only thing to press.",
                    "mk": "Страницата изгледа како едноставна контролна таблица, а копчето е единственото што треба да се притисне.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Ta lejojeni, sepse mund të jetë shërbim i punës që i nevojitet ekipit",
                            "en": "Allow it, because it may be a work service the team needs",
                            "mk": "Да дозволите, бидејќи може да биде работна услуга што му треба на тимот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk ta lejojeni, mbyllni faqen dhe kontrolloni nëse ka ndonjë aplikacion të ri në pajisje",
                            "en": "Do not allow it, close the page and check whether a new application appeared on the device",
                            "mk": "Да не дозволите, да ја затворите страницата и да проверите дали се појавила нова апликација на уредот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ta lejojeni vetëm për pesë minuta",
                            "en": "Allow it for five minutes only",
                            "mk": "Да дозволите само пет минути",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ta lejojeni dhe shënojeni nëse më vonë ju pengon në punë",
                            "en": "Allow it and report it later if it gets in the way of your work",
                            "mk": "Да дозволите и да пријавите подоцна ако ви пречи во работата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ndarja e ekranit i lejon dikujt të shohë dhe të kontrollojë pajisjen tuaj. Kërkesa e papritur është gjithmonë e dyshuar dhe mund të konfirmojë se dikush po kontrollon sesionin tuaj.",
                    "en": "Screen sharing lets someone see and control your device. An unexpected request is always suspect and may confirm that somebody is already driving your session.",
                    "mk": "Споделувањето на екранот им дозволува на некој да го гледа и контролира вашиот уред. Ненадежно барање секогаш е сомнежно и може да потврди дека некој веќе го контролира вашиот сеанс.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cili janë burime tipike të instalimeve të padëshirueshme? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Which are typical sources of unwanted installations? Select all options that apply.",
                    "mk": "Кои се типични извори на несакани инсталации? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Reklama që ofron një „kryerje të detyrës falas“",
                            "en": "An advertisement offering a “free task”",
                            "mk": "Реклама што нуди „бесплатна задача“",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Faqe që kërkojnë leje për ndarje ekrani pa arsye",
                            "en": "Pages asking for screen-sharing permissions for no reason",
                            "mk": "Страници што бараат дозвола за споделување на екранот без причина",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Faqja zyrtare e zhvilluesit të një programi që e përdorni",
                            "en": "The official page of a developer whose program you already use",
                            "mk": "Официјалната страница на програмерот на програма што веќе ја користите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Aktualizimi i sigurisë i sistemit",
                            "en": "A security update of the operating system",
                            "mk": "Ажурирањето за безбедност на оперативниот систем",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Reklamat dhe lejet e pakërkuara janë rrugët kryesore. Faqja zyrtare dhe përditësimet e sigurisë janë burime të zakonshme dhe të sigurta.",
                    "en": "Advertisements and unrequested permissions are the main routes. The official page and security updates are ordinary, safe sources.",
                    "mk": "Рекламите и небараните дозволи се главните патишта. Официјалната страница и ажурирањата за безбедност се вообичаени и безбедни извори.",
                },
            },
        ],
    },
    {
        "slug": "backup-et",
        "module_slug": "pajisjet-backup",
        "module_title": {
            "sq": "Pajisjet, update-t dhe backup",
            "en": "Devices, updates and backups",
            "mk": "Уреди, ажурирања и резервни копии",
        },
        "module_index": 3,
        "lesson_index": 3,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Backup-et: çfarë rikthehet dhe si",
            "en": "Backups: what gets restored and how",
            "mk": "Резервни копии: што се враќа и како",
        },
        "objectives": {
            "sq": [
                "Të kuptoni rregullin 3-2-1 dhe pse duhet ndjekur",
                "Të dalloni backup-et reale nga ato që thjesht ekzistojnë",
                "Të provoni rikthimin dhe të mbani fjalëkalimet e backup-eve të ndryshme"
            ],
            "en": [
                "Understand the 3-2-1 rule and why it exists",
                "Tell real backups apart from copies that merely exist",
                "Test a restore and keep backup passwords separate",
            ],
            "mk": [
                "Да разберете го правилото 3-2-1 и зошто постои",
                "Да ги разликувате вистинските резервни копии од копии што само постојат",
                "Да го проверите враќањето и да ги држите разделени лозинките на копиите",
            ],
        },
        "body_md": {
            "sq": """## Backup-i është siguria e fundit

Shumica e aksidenteve nuk janë sulme: janë telefon i lagur, disk i plotë, fjalëkalim i harruar ose një fajëtor që fshij gjithçka. Backup-i është plani B kur plani A dështon — dhe është i vetmi që e kthen një pjesë të dhënash që nuk u ruajtën kurrë.

Rregulli bazë: **tre kopje, dy media, një kopje jashtë vendit**.

- Tre kopje të të dhënave — origjinali plus dy kopje.
- Dy lloje media — për shembull disk në cloud plus disk i jashtëm fizik.
- Një kopje jashtë vendit — nëse zjarri apo vjedhja ndodh në zyrë, s'e shkatërron.

## Rregulli 3-2-1 për punë

Nëse punoni me dokumente që duhen për raporte ose klientë:

- Kopje e parë: dosja e punës në kompjuterin tuaj ose në rrjetin e organizatës.
- Kopja e dytë: disku cloud i organizatës, me sinkronizim të automatik.
- Kopja e tretë: një kopje e rregullt në një vend që nuk lidhet me rrjetin që punoni.

Mos i keni të gjitha kopjet në të njëjtin vend. Nëse hard disku i rrjetit të organizatës dështon, backup-et duhet të mbeten.

## Cili backup është i vërtetë

Një backup që nuk është provuar nuk është backup. Herë pas gjashtë muajsh:

1. Hapni disa dokumente nga kopja e backup-it.
2. Kontrolloni që janë të plotëta dhe të hapshme.
3. Kontrolloni që kanë të drejtat e duhura.

Dhe mbajni një rregull të thjeshtë për fjalëkalimet: **ruani kopjet e fjalëkalimeve jashtë emailit dhe jashtë rrjetit të ndërruar**. Nëse fjalëkalimi i backup-it është i njëjtë me një llogari të ndërruar, sulmuesi e ka të gjithë sistemin.

### Përmbledhje

- Regulli 3-2-1: tre kopje, dy media, një jashtë vendit.
- Të gjitha kopjet në të njëjtin vend janë një rrezik i vetëm.
- Testoni rikthimin herë pas gjashtë muajsh dhe mbani backup-in me fjalëkalim të ndryshëm.
""",
            "en": """## Backups are the last line of defence

Most security incidents are not attacks: they are a dropped phone, a full disk, a forgotten password or an error that deletes everything. A backup is plan B when plan A fails — and it is the only thing that can bring back data that was never saved.

The basic rule: **three copies, two media, one copy off site**.

- Three copies of the data — the original plus two copies.
- Two kinds of media — for example a cloud disk plus an external physical disk.
- One copy off site — if there is a fire or a theft in the office, it does not destroy it.

## The 3-2-1 rule at work

If you work with documents that matter for reports or clients:

- First copy: the work folder on your computer or on the organisation's network.
- Second copy: the organisation's cloud disk, with automatic synchronisation.
- Third copy: a regular copy kept somewhere that is not connected to the network you work on.

Do not keep every copy in the same place. If the organisation's network drive fails, the backups must still be there.

## Which backup is real

A backup that has never been tested is not a backup. Every six months:

1. Open some documents from the backup copy.
2. Check that they are complete and readable.
3. Check that the permissions are correct.

And keep one simple rule for passwords: **store password copies outside email and outside shared networks**. If the backup password is the same as a shared account, the attacker has the whole system.

### Summary

- The 3-2-1 rule: three copies, two media, one off site.
- All copies in one place are a single risk.
- Test the restore every six months and keep the backup under a different password.
""",
            "mk": """## Резервната копија е последната линија на одбрана

Повеќето инциденти не се напади: тоа се изгубен телефон, исполнет диск, заборавена лозинка или грешка што брише сè. Резервната копија е план Б кога план А не успеал — и единственото нешто што може да ги врати податоците што никогаш не биле зачувани.

Основното правило: **три копии, два медиума, една копија надвор од локацијата**.

- Три копии од податоците — оригиналот и уште две копии.
- Два вида медиуми — на пример облак-диск и надворешен физички диск.
- Една копија надвор од локацијата — ако во канцеларијата има пожар или краѓба, таа не се уништува.

## Правилото 3-2-1 во работата

Ако работите со документи што се важни за извештаи или клиенти:

- Прва копија: работната папка на вашиот компјутер или на мрежата на организацијата.
- Втора копија: облак-дискот на организацијата, со автоматска синхронизација.
- Трета копија: редовна копија чуена на место што не е поврзано со мрежата на која работите.

Не ги чувајте сите копии на исто место. Ако мрежниот диск на организацијата откаже, резервните копии мора да останат.

## Која резервна копија е вистинска

Резервна копија што никогаш не е проверена не е резервна копија. На секои шест месеци:

1. Отворете неколку документи од резервната копија.
2. Проверете дали се целосни и читливи.
3. Проверете дали дозволите се точни.

И држете едно едноставно правило за лозинките: **чувајте ги копиите надвор од е-поштата и надвор од заедничките мрежи**. Ако лозинката за резервната копија е иста со некоја заедничка сметка, нападувачот го има целиот систем.

### О summarised

- Правилото 3-2-1: три копии, два медиума, една надвор од локацијата.
- Сите копии на исто место се еден единствен ризик.
- Проверете го враќањето на секои шест месеци и чувајте ја копијата со различна лозинка.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Pajisja juaj u prish një mbrëmje. Të dhënat e punës ishin vetëm në laptop dhe në një disk të jashtëm që keni lënë në të njëjtin kabinet. Çfarë do të bënit tani?",
                    "en": "Your device breaks down one evening. The work data was only on the laptop and on an external disk you left in the same cabinet. What do you do now?",
                    "mk": "Уредот ви се расиши една вечер. Работните податоци биле само на лаптопот и на надворешен диск што го оставивте во истиот шкаф. Што правите сега?",
                },
                "scenario_md": {
                    "sq": "Është e rëndësishme të dihet kush ka punuar me të dhënat para dhe cili ishte versioni i fundit i ruajtur.",
                    "en": "It matters who worked on the data before, and which version was last saved.",
                    "mk": "Важно е кој работел на податоците порано и која верзија била зачувана последен пат.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të prisni ndërrimin e diskut dhe të rimerrni punën më dorë",
                            "en": "Wait for the disk to be replaced and redo the work by hand",
                            "mk": "Да го чекате заменувањето на дискот и да ја повторите работата со рака",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kontrolloni fillimisht backup-in që është jashtë kabinetit dhe të riktheni punën nga ai",
                            "en": "Check the backup kept outside the cabinet first and restore the work from it",
                            "mk": "Да ја проверите прво резервната копија што е надвор од шкафот и да ја вратите работата од неа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të kërkoni një kopje nga një koleg që ka bërë të njëjtën punë",
                            "en": "Ask a colleague who did the same work for a copy",
                            "mk": "Да побарате копија од колега што ја правил истата работа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të raportoni dhe të prisni udhëzime pa bërë asgjë tjetër",
                            "en": "Report it and wait for instructions without doing anything else",
                            "mk": "Да го пријавите и да чекате упатства без да правите ништо друго",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Të gjitha kopjet në të njëjtin vend mbeten të papërdorshme nëse përsëritet e njëjta ngjarje. Kopia jashtë vendit është ajo që e ruan punën në këtë rast.",
                    "en": "Every copy in the same place is useless if the same thing happens again. The off-site copy is what saves the work in this case.",
                    "mk": "Сите копии на исто место се неупотребливи ако се случи истото повторно. Копијата надвор од локацијата е таа што ја зачува работата во овој случај.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Sa herë në vit duhet provuar një backup që të dihet se funksionon?",
                    "en": "How often per year should a backup be tested so that you know it works?",
                    "mk": "Колку пати годишно треба да се провери една резервна копија за да знаете дека работи?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Asnjëherë, mjafton ta keni",
                            "en": "Never — it is enough that it exists",
                            "mk": "Никогаш — доволно е што постои",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të paktën një herë në gjashtë muaj",
                            "en": "At least once every six months",
                            "mk": "Најмалку еднаш на секои шест месеци",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Çdo ditë",
                            "en": "Every day",
                            "mk": "Секој ден",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Vetëm kur ndodh një aksident",
                            "en": "Only after an incident happens",
                            "mk": "Само откако ќе се случи инцидент",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Backup-i që nuk është provuar mund të jetë i zbrazët ose i dëmtuar. Prova periodike e kthen besimin në planin B.",
                    "en": "An untested backup may be empty or corrupted. A regular test restores confidence in plan B.",
                    "mk": "Непроверената резервна копија може да биде празна или оштетена. Редовната проверка го враќа довербата во план Б.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë dobësitë tipike të një sistemi backup-u? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What are typical weaknesses of a backup system? Select all options that apply.",
                    "mk": "Кои се типичните слабости на системот за резервни копии? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të gjitha kopjet janë në të njëjtin disk",
                            "en": "All copies are on the same disk",
                            "mk": "Сите копии се на истиот диск",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Kopja e fundit është shumë e vjetër",
                            "en": "The most recent copy is very old",
                            "mk": "Најновата копија е многу стара",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Skedarët hapen dhe janë të plotë",
                            "en": "The files open and are complete",
                            "mk": "Датотеките се отвораат и се целосни",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Kopja ndodhet në cloud të organizatës",
                            "en": "The copy is stored in the organisation's cloud",
                            "mk": "Копијата се чува во облакот на организацијата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Të gjitha kopjet në një vend dhe një backup i vjetër janë dobësitë më tipike. Fakti që skedarët hapen tregon se backup-i funksionon dhe nuk është problem.",
                    "en": "Every copy in one place and an outdated backup are the most typical weaknesses. The fact that the files open shows the backup works and is not a weakness.",
                    "mk": "Сите копии на исто место и старата резервна копија се најтипичните слабости. Тоа што датотеките се отвораат покажува дека копијата работи и не е слабост.",
                },
            },
        ],
    },
    # =================================================================
    # MODULI 4 — WIFI, PUNA NË DISTANCË DHE RRJETET PUBLIKE
    # =================================================================
    {
        "slug": "wi-fi-i-sigurt",
        "module_slug": "wifi-distanca",
        "module_title": {
            "sq": "WiFi, puna në distancë dhe rrjetet publike",
            "en": "Wi-Fi, remote work and public networks",
            "mk": "WiFi, работа од далечина и јавни мрежи",
        },
        "module_index": 4,
        "lesson_index": 1,
        "duration_min": 4,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Si dallohet një Wi-Fi i sigurt",
            "en": "How to tell a safe Wi-Fi network",
            "mk": "Како да го разликувате безбедниот WiFi",
        },
        "objectives": {
            "sq": [
                "Të dalloni rrjetin e hapur nga ai i kriptuar me fjalëkalim",
                "Të njihni shenjat paralajmëruese të rrjeteve të rrëfikuara",
                "Të zgjidhni sigurt për punë në një rrjet publik"
            ],
            "en": [
                "Tell an open network apart from an encrypted, password-protected one",
                "Recognise the warning signs of impersonated networks",
                "Choose a safe way to work on a public network",
            ],
            "mk": [
                "Да разликувате отворена мрежа од шифрирана со лозинка",
                "Да ги препознавате предупредувачките знаци на лажни мрежи",
                "Да изберете безбеден начин за работа на јавна мрежа",
            ],
        },
        "body_md": {
            "sq": """## Fjalët „e sigurt“ dhe „e hapur“

Emri i rrjetit nuk thotë asgjë. Një rrjet që quhet „Stafi-Office“ ose „Kafe-Klientëve“ mund të jetë i vërtetë, por mund të jetë edhe i vendosur nga dikush që dëshiron të lexojë trafikun tuaj.

Dallojeni dy gjëra:

- **Rrjeti i hapur** nuk kërkon fjalëkalim. Krijon lidhje të drejtpërdrejtë midis pajisjes suaj dhe rrjetit, pa asnjë kontroll.
- **Rrjeti i sigurt** kërkon fjalëkalim dhe, më e rëndësishme, e kripton lidhjen.

## Shenjat paralajmëruese

- Emër rrjeti që imitojnë një rrjet tjetër, me një shkronjë të ndryshuar.
- Rrjetet e hapura me emra që tingëllojnë si hotele apo qendra tregtare.
- Një portal që kërkon „identifikim falas“ ose „pranë falas“ në një rrjet privat.
- Njoftim që rrjeti juaj „kërkon rinovim të kodit“ — rrafëfimi i rrjeteve.

## Çfarë të bëni nëse rrjeti nuk ka fjalëkalim

Nëse duhet të lidheni me rrjet të hapur:

1. **Shmangni punën sensitive** — mos hyni në bankë dhe mos hyni në sisteme të organizatës.
2. **Ndaloni lidhjen e automatisht** në pajisje.
3. **Lidheni me VPN** nëse keni, ose përdorni hotspotin e telefonit.
4. **Dilni sa më shpejt** dhe ndryshoni fjalëkalimet nëse keni hynë në diçka të rëndësishme.

Kur puna kërkon lidhje të dhënash të ndjeshme në një vend të panjohur, **hotspoti i telefonit është zakonisht më i sigurt se Wi-Fi publik** — sepse përdor kriptim të fortë dhe nuk ndahet me askënd.

### Përmbledhje

- Emri i rrjetit nuk provon asgjë; kriptimi dhe kontrolli me fjalëkalim e provojnë.
- Rrjetet e hapura mund t'ju lexojnë trafikun.
- Në rrjet publik përdorni VPN ose hotspot, dhe shmangni punën sensitive.
""",
            "en": """## “Secure” and “open” are different things

The name of the network proves nothing. A network called “Staff-Office” or “Cafe-Guests” may be genuine, or it may have been set up by someone who wants to read your traffic.

Keep two things apart:

- **An open network** asks for no password. It creates a direct link between your device and the network, with no control at all.
- **A secure network** asks for a password and, more importantly, encrypts the connection.

## Warning signs

- A network name that copies another one, with one letter changed.
- Open networks with names that sound like hotels or shopping centres.
- A portal asking for “free login” or “free guest access” on a private network.
- A notice saying your network “requires a code renewal” — that is network impersonation.

## What to do on a network without a password

If you must connect to an open network:

1. **Avoid sensitive work** — no online banking and no internal work systems.
2. **Turn off automatic joining** on your device.
3. **Use a VPN** if you have one, or use your phone's hotspot.
4. **Leave as soon as you can** and change passwords if you logged in to anything important.

When the job needs sensitive data in an unfamiliar place, **your phone's hotspot is usually safer than public Wi-Fi**, because it uses strong encryption and is not shared with anyone.

### Summary

- The network name proves nothing; encryption and password protection do.
- Open networks may be able to read your traffic.
- On public networks use a VPN or a hotspot, and avoid sensitive work.
""",
            "mk": """## „Безбедно” и „отворено” се различни нешта

Името на мрежата не докажува ништо. Мрежа наречена „Служба-Офис” или „Кафе-Гости” може да биде вистинска, а може и да ја поставил некој кој сака да го чита вашиот сообраќај.

Разликувајте две работи:

- **Отворена мрежа** не бара лозинка. Таа создава директна врска меѓу вашиот уред и мрежата, без никаква контрола.
- **Безбедна мрежа** бара лозинка и, што е поважно, го шифрира врскатата.

## Предупредувачки знаци

- Име на мрежа што го копира друго мрежа, со една поинаква буква.
- Отворени мрежи со имиња што звучат како хотели или трговски центри.
- Портал што бара „бесплатно влегување” или „бесплатен пристап за гости” на приватна мрежа.
- Известување дека вашата мрежа „бара продолжување на кодот” — тоа е лажно претставување на мрежи.

## Што да правите на мрежа без лозинка

Ако мора да се поврзете со отворена мрежа:

1. **Избегнувајте деликатна работа** — ниту онлај банка, ниту внатрешни системи на организацијата.
2. **Исклучете автоматското поврзување** на уредот.
3. **Користете VPN** ако го имате, или употребете го хотспотот на телефонот.
4. **Излезете што е можно поскоро** и сменете ги лозинките ако се најавивте на нешто важно.

Кога работата бара чувствителни податоци на непознато место, **хотспотот на вашиот телефон обично е посигурен од јавен WiFi** — бидејќи користи силно шифрирање и не се дели со никого.

### О summarised

- Името на мрежата не докажува ништо; тоа го прават шифрирањето и заштитата со лозинка.
- Отворените мрежи можат да го прочитаат вашиот сообраќај.
- На јавна мрежа користите VPN или хотспот и избегнувајте деликатна работа.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Në një kafene gjeni një rrjet të hapur me emrin „CoffeeFree“. Duhet t'ju përgjigjni një emaili urgjent për klientin dhe një faqe ku mbahen të dhëna të rëndësishme. Çfarë bëni?",
                    "en": "In a café you find an open network called “CoffeeFree”. You need to answer an urgent client email and open a page holding sensitive data. What do you do?",
                    "mk": "Во кафе наоѓате отворена мрежа со име „CoffeeFree“. Треба да одговорите на итна клиентска е-пошта и да отворите страница со чувствителни податоци. Што правите?",
                },
                "scenario_md": {
                    "sq": "Njëri nga klientët pret përgjigje brenda orës, ndërsa të dhënat që hapni janë lista me kontakte.",
                    "en": "A client expects an answer within the hour, and the data you need to open is a contact list.",
                    "mk": "Еден клиент очекува одговор во рок од еден час, а податоците што треба да ги отворите се список со контакти.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Lidheni dhe punoni shpejt, sepse emaili është urgjent",
                            "en": "Connect and work fast, because the email is urgent",
                            "mk": "Да се поврзете и да работите брзо, бидејќи е-поштата е итна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Lidheni vetëm për emailin dhe mbyllni faqen me të dhëna",
                            "en": "Connect only for the email and close the page with the data",
                            "mk": "Да се поврзете само за е-поштата и да ја затворите страницата со податоците",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Përdorni hotspotin e telefonit dhe punoni nga ai",
                            "en": "Use your phone's hotspot and work from there",
                            "mk": "Да го користите хотспотот на телефонот и да работите од него",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lidheni dhe kërkoni nga tekniku i kafenesë për fjalëkalimin e rrjetit",
                            "en": "Connect and ask the café staff for the network password",
                            "mk": "Да се поврзете и да го побарате од кафе персоналот лозинката за мрежата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Në rrjet të hapur lidhja juaj nuk është e kriptuar dhe mund të lexohet. Hotspoti i telefonit dhe VPN-ja krijojnë një tunel të sigurt jashtë rrjetit publik.",
                    "en": "On an open network your connection is not encrypted and can be read. Your phone's hotspot and a VPN create a secure tunnel outside the public network.",
                    "mk": "На отворена мрежа врскатата не е шифрирана и може да се чита. Хотспотото на телефонот и VPN создаваат сигурен тунел надвор од јавната мрежа.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Emri i rrjetit Wi-Fi është dëshmi mjaft e mirë për të ditur se rrjeti është i sigurt.",
                    "en": "The Wi-Fi network name is good enough evidence that the network is safe.",
                    "mk": "Името на WiFi мрежата е доволен доказ дека мрежата е безбедна.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E vërtetë",
                            "en": "True",
                            "mk": "Точно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Jo — emri nuk dëshmon asgjë",
                            "en": "False — the name proves nothing",
                            "mk": "Неточно — името не докажува ништо",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Çdokush mund të emërtojë rrjetin siç do. Ajo që ka rëndësi është nëse rrjeti kërkon fjalëkalim dhe nëse lidhja është e kriptuar.",
                    "en": "Anyone can name a network whatever they like. What matters is whether a password is required and whether the connection is encrypted.",
                    "mk": "Секој може да ја именува мрежата како што сака. Важно е дали се бара лозинка и дали врскатата е шифрирана.",
                },
            },
        ],
    },
    {
        "slug": "puna-ne-distanca-dhe-vpn",
        "module_slug": "wifi-distanca",
        "module_title": {
            "sq": "WiFi, puna në distancë dhe rrjetet publike",
            "en": "Wi-Fi, remote work and public networks",
            "mk": "WiFi, работа од далечина и јавни мрежи",
        },
        "module_index": 4,
        "lesson_index": 2,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Puna në distancë dhe VPN-ja",
            "en": "Remote work and VPN",
            "mk": "Работа од далечина и VPN",
        },
        "objectives": {
            "sq": [
                "Të kuptoni pse jashtë zyrës rreziku ndryshon dhe kush e mban kontrollin",
                "Të zbatoni rregull themelor për pajisje, ekran dhe skedarë",
                "Të shpjegoni çfarë bën VPN-ja dhe çfarë nuk bën"
            ],
            "en": [
                "Understand why the risk changes outside the office and who stays in control",
                "Apply the basic rules for devices, screens and files",
                "Explain what a VPN does and what it does not do",
            ],
            "mk": [
                "Да разберете зошто ризикот се менува надвор од канцеларијата и кој останува контролата",
                "Да ги примените основните правила за уреди, екрани и датотеки",
                "Да објасните што прави VPN-то и што не прави",
            ],
        },
        "body_md": {
            "sq": """## Puna jashtë zyrës ndryshon rreziqet

Në zyrë, rrjeti i organizatës është i njohur dhe i kontrolluar. Në shtëpi apo në kafene, ju lidheni me rrjet që askush nuk e monitoron. Të njëjtat masa mbrojtëse duhen, por i zbatuar më me kujdes.

## Rregullat themelore

- **Vetëm pajisjet e organizatës** për punë sensitive. Nëse përdorni pajisje personale, kërkoni leje nga ekipi i IT-së dhe përdorni një profil të veçantë pune.
- **Ekran i bllokuar çdo herë** kur nuk jeni para pajisjes, edhe për një minutë.
- **Pajisja nuk ndahet në rrjetin publik** pa masa shtesë mbrojtëse.
- **Skedarët nuk mbeten jashtë** — mbyllini skedarët sensitive para se të ndërtoni lidhje nga distanca.

## VPN-ja: çfarë bën dhe çfarë nuk bën

**VPN-ja krijon një tunel të kriptuar** midis pajisjes suaj dhe serverit të organizatës. Trafiku nuk lexohet nga askush në rrjetin publik dhe shpesh lidhja bëhet „si të ishte brenda zyrës“.

Por VPN-ja nuk është magji:

- Nuk e mbron pajisjen tuaj nga programet e dëmtuara.
- Nuk e bën rrjetin publik të sigurt për çdo gjë.
- Nuk zëvendëson përditësimet dhe ekranin e bllokuar.

Për punë që kërkon tajfunsi, përdorni gjithmonë **pajisjen e organizatës, VPN-në dhe diskun e enkriptuar** së bashku.

## Familja dhe rrëfimi i rrjetit

Nëse keni një rrjet privat në shtëpi, ndërroni fjalëkalimin e routerit nga ai që vjen me veten, aktivizoni përditësimet e firmware-it dhe krijoni një rrjet të veçantë për punën, ose përdorni rrjetin e vizitorëve për pajisjet jo-pune.

### Përmbledhje

- Jashtë zyrës, kontrolli i rrjetit bie mbi përgjegjësinë tuaj.
- Përdorni pajisjen e organizatës, ekran të bllokuar dhe VPN.
- VPN-ja mbron lidhjen, jo pajisjen — përditësimet vazhdojnë të rëndësishme.
""",
            "en": """## Working outside the office changes the risks

In the office, the organisation's network is known and controlled. At home or in a café, you connect to a network nobody is watching. The same safeguards apply, but they must be applied with more care.

## The basic rules

- **Organisation devices only** for sensitive work. If you use a personal device, ask the IT team for permission and use a separate work profile.
- **Locked screen whenever you step away**, even for a minute.
- **Do not share the device on a public network** without extra protection.
- **Do not leave files open** — close sensitive documents before you connect remotely.

## VPN: what it does and what it does not do

**A VPN creates an encrypted tunnel** between your device and the organisation's server. Traffic cannot be read by anyone on the public network, and often the connection behaves as if you were in the office.

But a VPN is not magic:

- It does not protect your device from malicious software.
- It does not make a public network safe for everything.
- It does not replace updates and a locked screen.

For work that requires confidentiality, always use the **organisation device, the VPN and an encrypted disk** together.

## Home networks and network impersonation

If you have a private network at home, change the router password from the one that came with it, turn on firmware updates, and create a separate network for work — or put personal devices on the guest network.

### Summary

- Outside the office, responsibility for the network becomes yours.
- Use the organisation's device, a locked screen and the VPN.
- The VPN protects the connection, not the device — updates still matter.
""",
            "mk": """## Работата надвор од канцеларијата го менува ризикот

Во канцеларијата, мрежата на организацијата е позната и контролирана. Дома или во кафе, се поврзувате со мрежа што никој не ја надгледува. Истите мерки важат, но треба да се применуваат со поголема внимателност.

## Основните правила

- **Само уреди на организацијата** за деликатна работа. Ако користите личен уред, побарајте дозвола од ИТ тимот и користете посебен работен профил.
- **Заклучен екран секогаш кога се оддалечувате**, дури и за една минута.
- **Не го споделувајте уредот на јавна мрежа** без дополнителна заштита.
- **Не оставајте отворени датотеки** — затворете ги деликатните документи пред да се поврзете од далечина.

## VPN: што прави и што не прави

**VPN создава шифриран тунел** меѓу вашиот уред и серверот на организацијата. Сообраќајот не може да го прочита никој на јавната мрежа и често врскатата се однесува како да сте во канцеларијата.

Но VPN не е магија:

- Не го заштитува уредот од штетен софтвер.
- Не ја прави јавната мрежа безбедна за сè.
- Не ги заменува ажурирањата и заклучувањето на екранот.

За работа што бара доверливост, секогаш користете ги **уредот на организацијата, VPN-то и шифрираниот диск** заедно.

## Домашни мрежи и лажно претставување на мрежи

Ако имате приватна мрежа дома, сменете ја лозинката на рутерот од онаа што дошла со него, вклучете ажурирања на софтверот и направете одделна мрежа за работа — или ставете ги личните уреди на мрежата за гости.

### О summarised

- Надвор од канцеларијата, одговорноста за мрежата станува ваша.
- Користете уред на организацијата, заклучен екран и VPN.
- VPN го заштитува врскатата, не уредот — ажурирањата сепак се важни.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Duhet të hyni në një sistem të brendshëm të organizatës nga shtëpia. Kompjuteri juaj personal është i vetmi që keni aty dhe nuk keni qenë kurrë i lidhur me VPN-në e organizatës. Çfarë bëni?",
                    "en": "You need to reach an internal system of the organisation from home. Your personal computer is the only one you have there, and you have never connected to the organisation's VPN. What do you do?",
                    "mk": "Треба да пристапите во внатрешен систем на организацијата од дома. Вашиот личен компјутер е единствениот што го имате таму и никогаш не сте се поврзувале со VPN-то на организацијата. Што правите?",
                },
                "scenario_md": {
                    "sq": "Faqja e sistemit kërkon emrin tuaj të përdoruesit dhe fjalëkalimin e punës.",
                    "en": "The system page asks for your username and your work password.",
                    "mk": "Страницата на системот го бара вашето корисничко име и работната лозинка.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të hyni me kredencialet e punës, sepse faqja është e sigurt",
                            "en": "Log in with your work credentials, because the page is secure",
                            "mk": "Да се најавите со работните податоци, бидејќи страницата е безбедна",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk hyni nga pajisja personale; kërkoni nga ekipi IT që t'ju japin akses të sigurt ose pajisje zyrtare",
                            "en": "Do not log in from a personal device; ask the IT team for secure access or an official device",
                            "mk": "Да не се најавувате од личен уред; побарајте од ИТ тимот безбеден пристап или официјален уред",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të hyni me kredencialet e punës, por mbyllni ekranin gjatë gjithë kohës",
                            "en": "Log in with your work credentials, but keep the screen closed the whole time",
                            "mk": "Да се најавите со работните податоци, но цело време да го држите екранот затворен",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të hyni nga telefoni juaj, sepse është pajisja juaj më e sigurt",
                            "en": "Log in from your phone, because it is your most secure device",
                            "mk": "Да се најавите од телефонот, бидејќи тоа е вашиот најбезбеден уред",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Faqja e sigurt dhe pajisja personale janë dy shtresa të ndryshme mbrojtjeje. Aksesi i brendshëm duhet të bëhet nga pajisje e organizatës dhe nëpër VPN.",
                    "en": "A secure page and a personal device are two different layers of protection. Internal access should be done from an organisation device and through the VPN.",
                    "mk": "Безбедната страница и личниот уред се две различни слоеви на заштита. Пристапот до внатрешните системи треба да биде од уред на организацијата и преку VPN.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë efektet e vërteta të VPN-së? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What are the real effects of a VPN? Select all options that apply.",
                    "mk": "Кои се вистинските ефекти на VPN-то? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Krijon një tunel të kriptuar ndaj rrjetit publik",
                            "en": "It creates an encrypted tunnel across the public network",
                            "mk": "Создава шифриран тунел низ јавната мрежа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lejon hyrje të sigurt në sistemet e brendshme pa hapur portat në router",
                            "en": "It allows secure access to internal systems without opening ports on the router",
                            "mk": "Овозможува безбеден пристап до внатрешни системи без отворање на порти на рутерот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Pastron pajisjen tuaj nga programet e dëmtuara",
                            "en": "It cleans your device from malicious software",
                            "mk": "Го чисти вашиот уред од штетен софтвер",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Zëvendëson përditësimet e sigurisë",
                            "en": "It replaces security updates",
                            "mk": "Ги заменува ажурирањата за безбедност",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "VPN-ja mbron lidhjen dhe e bën hyrjen në sisteme të brendshme të sigurt. Ajo nuk pastron pajisjen dhe nuk zëvendëson përditësimet.",
                    "en": "A VPN protects the connection and makes internal access secure. It does not clean the device and it does not replace updates.",
                    "mk": "VPN го заштитува врскатата и го прави пристапот до внатрешните системи безбеден. Тој не го чисти уредот и не ги заменува ажурирањата.",
                },
            },
        ],
    },
    {
        "slug": "rrjetet-publike-dhe-pikat-e-aksesit",
        "module_slug": "wifi-distanca",
        "module_title": {
            "sq": "WiFi, puna në distancë dhe rrjetet publike",
            "en": "Wi-Fi, remote work and public networks",
            "mk": "WiFi, работа од далечина и јавни мрежи",
        },
        "module_index": 4,
        "lesson_index": 3,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Rrjetet publike dhe pikat e aksesit",
            "en": "Public networks and hotspots",
            "mk": "Јавни мрежи и точки на пристап",
        },
        "objectives": {
            "sq": [
                "Të kuptoni se si mund të kapet sulmi në një ambient publik",
                "Të zgjidhni sigurt midis hotspotit të telefonit dhe rrjetit publik",
                "Të kontrolloni Bluetooth-in, kabllot USB dhe ekranin, dhe të bëni kontroll pas përdorimit"
            ],
            "en": [
                "Understand how an attack can be mounted in a public setting",
                "Choose safely between your phone's hotspot and a public network",
                "Check Bluetooth, USB cables and the screen, and run a post-use check",
            ],
            "mk": [
                "Да разберете како може да се изврши напад во јавен простор",
                "Да изберете безбедно меѓу хотспотот на телефонот и јавна мрежа",
                "Да ги проверите Bluetooth, USB каблите и екранот, и да направите проверка по употребата",
            ],
        },
        "body_md": {
            "sq": """## Ku mund të kapet një sulm

Rrjetet publike janë një ambient i hapur: njerëzit që nuk njihni njëri-tjetrin ndodhin në të njëjtin kanal. Një sulmues i mundshëm në kafene mund të:

- **Spy-on trafikun** — lexojë pakonenkriptuar të dhënat që kalojnë.
- **Imitojë rrjetin** — të krijojë një rrjet me emër që i ngjan të njësitit real, me një shkronjë të ndryshuar.
- **Kërkojë kontroll** — të kërkojë që të shkarkoni një „version më të ri“ të një aplikacioni.

## Një telefon i keni gjithmonë

Telefoni juaj është kontrolli më i mirë i llogarisë së organizatës, i emailit dhe i MFA-së. Kur nuk ka rrjet të sigurt:

- Hapni **hotspotin e vet** dhe lidhni kompjuterin me të.
- Përdorni **VPN** para se të hapni çdo gjë që lidhet me punën.
- Shmangni logjikën „hotspot-i i magjistar“ në vende publike — një pajisje mund të ndërtojë një pikë aksesi që shfaqet si një rrjet normal.

## Bluetooth, USB dhe ekrani

- **Bluetooth** — shmangni ndarjen e skedarëve pa nevojë; kërkoni nëse një pajisje e panjohur kërkon lidhje.
- **USB** — përdorni vetëm kabllo të besuara. Një „karikues“ i panjohur mund të mbajë programe që ekzekutohen automatikisht.
- **Ekrani** — në lokale publike, orientoni ekranin nga muri dhe mos lërni pajisjen pa mbikëqyrje.

## Pas përdorimit

Kur ktheheni në zyrë ose në shtëpi:

1. Hiqeni rrjetin publik nga lista e ruajtur.
2. Ndryshoni fjalëkalimin nëse keni hynë në diçka sensitive.
3. Kontrolloni pajisjen për programe të panjohura.

### Përmbledhje

- Rrjetet publike janë hapësira e hapur ku të dhënat mund të lexohen.
- Hotspoti i telefonit dhe VPN-ja janë zgjidhjet më të sigurta.
- Pas përdorimit, hiqeni rrjetin, kontrolloni pajisjen dhe ndryshoni fjalëkalimet nëse duhet.
""",
            "en": """## Where an attack can be mounted

Public networks are an open environment: strangers share the same channel. A plausible attacker in a café might:

- **Spy on traffic** — read data that travels unencrypted.
- **Imitate the network** — set up a network whose name resembles the real one, with one letter changed.
- **Ask for control** — ask you to download a “newer version” of an application.

## Your phone is always there

Your phone is the best carrier for the organisation's account, your email and your MFA. When there is no trusted network:

- Turn on **your own hotspot** and connect the computer to it.
- Use the **VPN** before opening anything work-related.
- Avoid the “magic hotspot” logic in public places — a device can set up an access point that looks like an ordinary network.

## Bluetooth, USB and the screen

- **Bluetooth** — decline file sharing you do not need, and question any unknown device asking to connect.
- **USB** — use trusted cables only. An unknown “charger” may carry software that runs automatically.
- **Screen** — in public places, angle the screen towards the wall and never leave the device unattended.

## After use

When you get back to the office or home:

1. Remove the public network from the saved list.
2. Change the password if you logged in to anything sensitive.
3. Check the device for unknown programs.

### Summary

- Public networks are an open space where data can be read.
- Your phone's hotspot and a VPN are the safer options.
- Afterwards, remove the network, check the device and change passwords if needed.
""",
            "mk": """## Каде може да се изврши напад

Јавните мрежи се отворен простор: непознати се споделуваат ист канал. Содржниот нападувач во кафе може:

- **Да го шпионира сообраќајот** — да чита податоци што минуваат без шифрирање.
- **Да го имитира мрежата** — да постави мрежа со име што личи на вистинската, со една поинаква буква.
- **Да бара контрола** — да ве побара да преземете „постара верзија” на некоја апликација.

## Телефонот секогаш го имате

Вашиот телефон е најдобриот носач на организациската сметка, на е-поштата и на МФА. Кога нема довербена мрежа:

- Вклучете **својот хотспот** и повржете го компјутерот со него.
- Користете **VPN** пред да отворите нешто поврзано со работата.
- Избегнувајте ја логиката „магичен хотспот” на јавни места — уред може да постави пристапна точка што изгледа како обична мрежа.

## Bluetooth, USB и екран

- **Bluetooth** — одбијте споделување датотеки што не ви е потребно и внимавајте на секој непознат уред што бара поврзување.
- **USB** — користете само кабли на кои им верувате. Непознат „полнач” може да носи софтвер што се извршува автоматски.
- **Екран** — на јавни места насочете го екранот кон ѕидот и никогаш не оставајте го уредот без надзор.

## По употребата

Кога се враќате во канцеларија или дома:

1. Отстранете ја јавната мрежа од зачуваната листа.
2. Сменете ја лозинката ако сте се најавиле на нешто чувствително.
3. Проверете го уредот за непознати програми.

### О summarised

- Јавните мрежи се отворен простор каде податоците можат да се читаат.
- Хотспотот на телефонот и VPN се посигурните решенија.
- По употребата, отстранете ја мрежата, проверете го уредот и сменете ги лозинките ако треба.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Në një hotel gjeni një rrjet të hapur me emër që i ngjan pikërisht emrit të hotelit. Hoteli nuk ka fjalëkalim Wi-Fi dhe thotë se e ka hëngetur ngaqë. Çfarë bëni?",
                    "en": "In a hotel you find an open network whose name closely matches the hotel's name. The hotel has no Wi-Fi password and says it is hidden that way. What do you do?",
                    "mk": "Во хотел наоѓате отворена мрежа со име што многу личи на името на хотелот. Хотелот нема WiFi лозинка и вели дека е скриена на тој начин. Што правите?",
                },
                "scenario_md": {
                    "sq": "Puntori i recepsionit thotë se rrjeti është i sigurt sepse nuk ka fjalëkalim, ndaj askush nuk mund të përdorë shumë.",
                    "en": "The receptionist says the network is safe because it has no password, so nobody else can use it much.",
                    "mk": "Рецепционерот вели дека мрежата е безбедна бидејќи нема лозинка, па никој друг не може да ја користи многу.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Lidheni, sepse emri përputhet me hotelin",
                            "en": "Connect, because the name matches the hotel",
                            "mk": "Да се поврзете, бидејќи името се совпаѓа со хотелот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Nuk lidheni; përdorni hotspotin e telefonit ose VPN-në",
                            "en": "Do not connect; use your phone's hotspot or the VPN",
                            "mk": "Да не се поврзете; да го користите хотспотот на телефонот или VPN-то",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Lidheni dhe kontrolloni nëse faqja e hotelit përmend rrjetin",
                            "en": "Connect and check whether the hotel's website mentions the network",
                            "mk": "Да се поврзете и да проверите дали веб-страницата на хотелот го споменува мрежата",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Lidheni, por mos hyni në asnjë faqe me të dhëna personale",
                            "en": "Connect, but do not open any page with personal data",
                            "mk": "Да се поврзете, но да не отворате ниту една страница со лични податоци",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Një rrjet pa fjalëkalim nuk kripton lidhjen. Emri që i ngjan hotelit nuk e vërteton asgjë — hotspoti juaj ose VPN-ja janë zgjidhje të sigurta.",
                    "en": "A network without a password does not encrypt the connection. A name that resembles the hotel proves nothing — your hotspot or the VPN are the safe options.",
                    "mk": "Мрежа без лозинка не го шифрира врскатата. Име што личи на хотелот не докажува ништо — вашиот хотспот или VPN се безбедните решенија.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet bërë pas përdorimit të rrjetit publik? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What should you do after using a public network? Select all options that apply.",
                    "mk": "Што треба да направите по употребата на јавна мрежа? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Hiqeni rrjetin nga lista e rrjeteve të ruajtura",
                            "en": "Remove the network from the saved list",
                            "mk": "Да ја отстраните мрежата од зачуваната листа",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Ndryshoni fjalëkalimin nëse keni hynë në llogari sensitive",
                            "en": "Change the password if you logged in to a sensitive account",
                            "mk": "Да ја смените лозинката ако сте се најавиле на чувствителна сметка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Instaloni një antivirus të ri",
                            "en": "Install a new antivirus",
                            "mk": "Да инсталирате нов антивирус",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Rinisni kompjuterin",
                            "en": "Restart the computer",
                            "mk": "Да го рестартирате компјутерот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Hiqja e rrjetit dhe ndryshimi i fjalëkalimit janë hapat që mbyllin rrezikun. Antivirusi nuk e zgjidh problemin e rrjetit publik dhe rinisja e kompjuterit nuk ndryshon asgjë.",
                    "en": "Removing the network and changing the password are the steps that close the risk. An antivirus does not solve the problem of a public network, and restarting the computer changes nothing.",
                    "mk": "Отстранувањето на мрежата и менувањето на лозинката се чекорите што го затвораат ризикот. Антивирусото не го решава проблемот на јавната мрежа, а рестартирањето на компјутерот не менува ништо.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Hotspoti i telefonit është më i sigurt se një rrjet publik me fjalëkalim.",
                    "en": "Your phone's hotspot is safer than a public network that asks for a password.",
                    "mk": "Хотспотот на вашиот телефон е посигурен од јавна мрежа што бара лозинка.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E vërtetë",
                            "en": "True",
                            "mk": "Точно",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Jo, rrjeti publik është gjithmonë më i sigurt",
                            "en": "False — a public network is always safer",
                            "mk": "Неточно — јавната мрежа се секогаш посигурна",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Hotspoti krijon një rrjet privat me kriptim dhe nuk ndahet me askënd. Shumë rrjete publike kanë fjalëkalim, por shumë prej tyre janë të hapura për çdokënd.",
                    "en": "A hotspot creates a private, encrypted network that is shared with nobody. Many public networks have a password, but many of them are open to anyone who wants one.",
                    "mk": "Хотспотот создава приватна, шифрирана мрежа што не се дели со никого. Многу јавни мрежи имаат лозинка, но многу од нив се отворени за секој што сака.",
                },
            },
        ],
    },
    # =================================================================
    # MODULI 5 — MBROJTJA E TË DHËNAVE DHE RAPORTIMI I INCIDENTEVE
    # =================================================================
    {
        "slug": "te-dhenat-qe-nuk-duhet-te-ndahen",
        "module_slug": "te-dhenat-raportimi",
        "module_title": {
            "sq": "Mbrojtja e të dhënave dhe raportimi i incidenteve",
            "en": "Data protection and incident reporting",
            "mk": "Заштита на податоците и пријава на инциденти",
        },
        "module_index": 5,
        "lesson_index": 1,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Të dhënat që nuk duhet të ndahen",
            "en": "Data you should not share",
            "mk": "Податоци што не треба да се делат",
        },
        "objectives": {
            "sq": [
                "Të kuptoni se kujt i takojnë të dhënat e punës",
                "Të zbatoni tri pyetjet para se të ndani ndonjë informacion",
                "Të njihni kanalet tipike ku rrjedhin të dhënat pa që njerëzit ta kuptojnë"
            ],
            "en": [
                "Understand who work data belongs to",
                "Apply the three questions before sharing any information",
                "Recognise the usual channels where data leaks unnoticed",
            ],
            "mk": [
                "Да разберете на кого му припаѓаат работните податоци",
                "Да ги примените трите прашања пред да споделите какви било информации",
                "Да ги препознаете вообичаените начини на истекување на податоците без да се забележи",
            ],
        },
        "body_md": {
            "sq": """## Të dhënat i takojnë organizatës dhe klientëve

Informacioni që mbani në punë — të dhëna klientësh, kontrata, të dhëna pagash, dokumente — nuk është pronë juaj. Është e dhëna që organizata i beson juve me kundër kushtet që ta mbani të sigurt dhe të mos ndahet me kënd që nuk ka nevojë.

## Tri pyetje para se të ndani

1. A e ka kërkuar kush? Me çfarë bisede?
2. A i duhet kësaj personi ky informacion për detyrën e tij?
3. A ka mënyrë më të sigurt — një faqe, një ndarje me leje të kufizuara ose një telefonatë?

Nëse përgjigjja e dytë është „jo“, nuk ndani.

## Kanalet që prishin rregullin

- **Chat personal** — mesazhet e punës në një aplikacion që nuk i menaxhohet nga organizata nuk janë të sigurta.
- **Fotot e ekranit** — mund të tregojnë emra, numra dhe të dhëna që nuk duhet parë.
- **Dyshet e fletëve** — fletë pune të lëna në tavolinë publike.
- **Hyrja në pajisje të përbashkëta** — hyni në llogaritë tuaja në telefonin e një kolegu ose në një kompjuter të huazuar.

## Të dhëna që kërkojnë kujdes të veçantë

- Të dhëna identifikuese: numri personal, adresa, numri i dokumentit.
- Të dhëna financiare: llogari bankare, karta, të ardhurat.
- Të dhëna shëndetësore dhe dokumente që lidhen me to.
- Fjalëkalimet dhe kodet — **kurrë**, me asnjë arsye, me asnjë person.

Nëse një mesazh kërkon që t'i dërgoni një nga këto, njoftoni menjëherë ekipin e sigurisë, edhe nëse nuk jeni plotësisht i sigurt se çfarë kërkohet.

### Përmbledhje

- Të dhënat e punës i takojnë organizatës dhe klientëve, jo të dhuruar jashtë saj.
- Përdorni tri pyetjet: kush e kërkoi, a i duhet, a ka mënyrë më të sigurt.
- Mesazhet, fotot dhe hyrja në pajisje të tjera janë rrjetet ku rrjedhin të dhënat.
""",
            "en": """## The data belongs to the organisation and to clients

The information you handle at work — client data, contracts, payroll details, documents — is not yours to give away. It is information the organisation trusts you with, on the condition that you keep it safe and do not pass it to anyone who does not need it.

## Three questions before you share

1. Who asked for it, and in what conversation?
2. Does this person need this information for their job?
3. Is there a safer route — a page, a share with limited permissions, or a phone call?

If the answer to the second question is “no”, do not share.

## The channels that break the rule

- **Personal chat** — work messages in an app the organisation does not manage are not safe.
- **Screenshots** — they can expose names, numbers and data that should not be seen.
- **Loose sheets of paper** — documents left on a table in a public place.
- **Using shared devices** — logging into your accounts on a colleague's phone or a borrowed computer.

## Data that needs particular care

- Identifying data: personal number, address, identity document number.
- Financial data: bank accounts, cards, income.
- Health data and documents related to it.
- Passwords and codes — **never**, for no reason, to nobody.

If a message asks you to send any of these, tell the security team immediately, even if you are not entirely sure what is being requested.

### Summary

- Work data belongs to the organisation and the clients, not to you to pass on.
- Use the three questions: who asked, is it needed, is there a safer way.
- Messages, screenshots and logging in on other devices are where data leaks.
""",
            "mk": """## Податоците му припаѓаат на организацијата и на клиентите

Информациите со кои работите — податоци на клиенти, договори, податоци за плати, документи — не се ваши за да ги давате. Тоа се информации со кои организацијата ви се доверува, под услов да ги чувате безбедно и да не ги делите со некој на кого му е потребно.

## Три прашања пред да споделите

1. Кој побарал и во каков разговор?
2. Дали на ова лице му е потребна оваа информација за неговата работа?
3. Дали постои посигурен начин — страница, споделување со ограничени дозволи или телефонски повик?

Ако одговорот на второто прашање е „не”, не делете.

## Начините што ја кршат правилото

- **Личен чат** — работните пораки во апликација што ја не менажира организацијата не се безбедни.
- **Снимки на екранот** — можат да откријат имиња, броеви и податоци што не треба да се гледаат.
- **Испуштени листови хартија** — документи оставени на маса на јавно место.
- **Користење на заеднички уреди** — најава на вашите сметки на телефонот на колега или на зает компјутер.

## Податоци што бараат особена грижа

- Идентификувачки податоци: личен број, адреса, број на лична карта.
- Финансиски податоци: банковски сметки, карти, приходи.
- Здравствени податоци и документи поврзани со нив.
- Лозинки и кодови — **никогаш**, без никаков причини, на никого.

Ако порака бара да испратите нешто од ова, веднаш известете го тимот за безбедност, дури и ако не сте сосема сигурни што се бара.

### О summarised

- Работните податоци му припаѓаат на организацијата и на клиентите, а не се ваши за делење.
- Користете три прашања: кој побарал, дали е потребно, дали постои посигурен начин.
- Пораките, снимките на екранот и најавата на други уреди се каде што истекуваат податоците.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Një koleg i huaj nga një ekip partnerësh ju kërkon me email „për një punë të përbashkët“ listën e klientëve dhe kontaktet e tyre. Ju keni të drejtë të ndani diçka me ekipin e partnerit. Çfarë bëni?",
                    "en": "A colleague from a partner team asks you by email, “for a joint piece of work”, for the client list and their contact details. You are allowed to share something with the partner team. What do you do?",
                    "mk": "Колега од партнерски тим бара по е-пошта, „за заедничка работа“, списокот на клиенти и нивните контакти. Дозволено е да споделите нешто со партнерскиот тим. Што правите?",
                },
                "scenario_md": {
                    "sq": "Kërkesa tingëllon e zakonshme dhe ekipi i partnerit është i njohur për bashkëpunë.",
                    "en": "The request sounds normal and the partner team is a known collaborator.",
                    "mk": "Барањето звучи нормално и партнерскиот тим е познат соработник.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të dërgoni listën, sepse janë kollegë dhe kanë nevojë",
                            "en": "Send the list, because they are colleagues and they need it",
                            "mk": "Да го испратите списокот, бидејќи се колеги и имаат потреба",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të dërgoni vetëm atë pjesë që është e nevojshme për punën dhe përmes kanalit zyrtar të organizatës",
                            "en": "Send only the part that is genuinely needed for the work, through the organisation's official channel",
                            "mk": "Да испратите само делот што навистина е потребен за работата, преку официјалниот канал на организацијата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të dërgoni listën, por të fshini numrat e telefonit",
                            "en": "Send the list but delete the phone numbers",
                            "mk": "Да го испратите списокот, но да ги избришете телефонските броеви",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i thoni kolegut ta kërkojë te menaxheri juaj",
                            "en": "Tell the colleague to ask your manager instead",
                            "mk": "Да му кажете на колегата да побара од вашиот раководител",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "E drejta e qasjes vjen nga pozicioni, jo nga marrëdhënia e mirë. Dëshmia më e mirë është ndarja e minimumit të nevojshëm përmes kanalit zyrtar.",
                    "en": "The right to access comes from the role, not from the friendly relationship. The best evidence is sharing the minimum necessary through the official channel.",
                    "mk": "Правото на пристап доаѓа од улогата, а не од добрите односи. Најдобрата доказ е делењето на најмалото нужно преку официјалниот канал.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cili janë kanalet tipike ku rrjedhin të dhënat pa që njerëzit ta kuptojnë? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "Which are typical channels where data leaks without people noticing? Select all options that apply.",
                    "mk": "Кои се типични начини на истекување на податоците без да се забележи? Изберете ги сите точни одговори.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Fotot e ekranit dhe printimet e dokumenteve",
                            "en": "Screenshots and printed documents",
                            "mk": "Снимки на екранот и испечатени документи",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Mesazhet e punës në një aplikacion chat që nuk i menaxhohet nga organizata",
                            "en": "Work messages in a chat app that the organisation does not manage",
                            "mk": "Работни пораки во апликација за чат што ја не менажира организацијата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Emërtimi i qartë i skedarëve sipas një konventimi të njëjtë",
                            "en": "Clear file naming according to one shared convention",
                            "mk": "Јасни означување на датотеките според заедничка конвенција",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Ndërrimi i fjalëkalimeve pas një aksidenti",
                            "en": "Changing passwords after an incident",
                            "mk": "Менување на лозинките по инцидент",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fotot dhe mesazhet në aplikacione të panjohura janë rrjetet më të zakonshme. Emërtimi i qartë i skedarëve dhe ndërrimi i fjalëkalimeve janë praktika të mira, jo rrjedhje të dhënash.",
                    "en": "Screenshots and messages in unknown apps are the usual networks. Clear file naming and password changes are good practices, not leaks.",
                    "mk": "Снимките на екранот и пораките во непознати апликации се вообичаените патишта. Јасного означување на датотеките и менувањето на лозинките се добри практики, а не истекување.",
                },
            },
        ],
    },
    {
        "slug": "ndarja-e-informacionit-dhe-kriptimi",
        "module_slug": "te-dhenat-raportimi",
        "module_title": {
            "sq": "Mbrojtja e të dhënave dhe raportimi i incidenteve",
            "en": "Data protection and incident reporting",
            "mk": "Заштита на податоците и пријава на инциденти",
        },
        "module_index": 5,
        "lesson_index": 2,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Ndarja e informacionit dhe kriptimi",
            "en": "Sharing information and encryption",
            "mk": "Делење информации и шифрирање",
        },
        "objectives": {
            "sq": [
                "Të kuptoni se si lidhet kush ka qasje me përgjegjësinë për të dhënat",
                "Të zbatoni lejet, grupet dhe një protokol të qartë ndarjeje",
                "Të dalloni çfarë mbron kriptimi i lidhjes, diskut dhe email-it"
            ],
            "en": [
                "Understand how access links to responsibility for the data",
                "Apply permissions, groups and a clear sharing protocol",
                "Tell apart what connection, disk and email encryption protect",
            ],
            "mk": [
                "Да разберете како пристапот е поврзан со одговорноста за податоците",
                "Да ги примените дозволите, групите и јасен протокол за делење",
                "Да разликувате што заштитуваат шифрирањето на врскатата, дискот и е-поштата",
            ],
        },
        "body_md": {
            "sq": """## Kush ka qasje, ka edhe përgjegjësi

Ndarja e informacionit është puna më e rëndësishme pas fjalëkalimit. Nëse dikush ka qasje në një dokument, ai duhet ta ketë arsyen për ta hapur dhe duhet të jetë i loguar kur ta hap.

Tre mjete që i ndihmojnë organizatat:

- **Lejet e qasjes** — çdo grup punonjësh sheh vetëm ato që i duhen. Njoftimet publike nuk duhet lexuar nga të gjithë.
- **Grupet dhe kanalet e veçanta** — diskutimet sensitive bëhen në një kanal me të drejtë qasje, jo në një grup të gjerë.
- **Protokolli i ndarjes** — kur kërkohet ndarje, pyetet: cili dokument, cili vend, cili format — jo një spreadsheet me më shumë të dhëna se sa duhet.

## Kriptimi në fjalë të thjeshta

**Kriptimi i lidhjeve** e bën trafikun të lexueshëm vetëm nga palët e autorizuara. Kur shihni simbolin e bllokimit në shfletues, lidhja është e sigurt.

**Kriptimi i diskut** e bën pajisjen të pavetueshme pa kod. Nëse laptopi juaj vidhet, të dhënat nuk hapen dot.

**Kriptimi i email-it** mbron përmbajtjen në rrugë, por jo në pajisjen e marrësit. Prandaj kriptimi nuk zëvendëson edukimin e marrësit.

## Kush ka gjithmonë qasje

Disa njerëz kanë qasje të plotë për arsye pune — administratorë të sistemit, personeli i IT-së, pronarë të organizatës. Kjo është e nevojshme, por kërkon masa të veçanta:

- Qasja e plotë duhet të jetë e përballem dhe e limituar në kohë.
- Akseset e administratorit duhet të jenë individuale, jo të përbashkëta.
- Veprimet e administratorit duhet të logohen dhe të kontrollohen.

### Përmbledhje

- Qasja duhet të jetë aq sa duhet dhe aq sa mund.
- Përdorni leje, grupe të veçanta dhe një protokol të qartë ndarjeje.
- Kriptimi mbron lidhjen dhe diskun, por jo marrësin e email-it.
- Qasja e plotë kërkon kontroll të veçantë dhe logim.
""",
            "en": """## Access means responsibility

Sharing information is the most important task after the password itself. If someone can open a document, they need a reason to open it, and their access should be logged when they do.

Three tools help organisations here:

- **Permissions** — each team sees only what it needs. Public notices do not need to be read by everyone.
- **Separate groups and channels** — sensitive discussions belong in a channel with limited access, not in a wide group.
- **A sharing protocol** — when a share is requested, ask: which document, which location, which format — not a spreadsheet with more data than necessary.

## Encryption in plain words

**Connection encryption** makes traffic readable only by the authorised parties. When you see the padlock in the browser, the connection is secure.

**Disk encryption** makes a device useless without the code. If your laptop is stolen, the data does not open.

**Email encryption** protects the content on the way, but not on the recipient's device. Encryption therefore does not replace educating the recipient.

## Who always has access

Some people need full access for their job — system administrators, IT staff, the owners of the organisation. That is necessary, but it requires specific measures:

- Full access should be justified and time-limited.
- Administrator accounts should be individual, not shared.
- Administrator actions should be logged and reviewed.

### Summary

- Access should be as much as needed and as little as possible.
- Use permissions, separate groups and a clear sharing protocol.
- Encryption protects the connection and the disk, but not the recipient of an email.
- Full access requires specific control and logging.
""",
            "mk": """## Пристапот значи одговорност

Делењето информации е најважното нешто по лозинката. Ако некој може да отвори документ, мора да има причина зошто го отвора и пристапот треба да биде забележан кога го прави.

Три алатки им помагаат на организациите:

- **Дозволи** — секој тим гледа само тоа што му треба. Јавните соопштенија не треба да ги читаат сите.
- **Одделни групи и канали** — чувствителните разговори се водат во канал со ограничен пристап, а не во широка група.
- **Протокол за делење** — кога се бара делење, прашајте: кој документ, која локација, кој формат — не табела со повеќе податоци отколку што е потребно.

## Шифрирањето на едноставен начин

**Шифрирањето на врските** го прави сообраќајот читлив само за овластените страни. Кога го гледате знакот за заклучување во прелистувачот, врскатата е безбедна.

**Шифрирањето на дискот** го прави уредот бескорисен без кодот. Ако вашиот лаптоп се украде, податоците не се отвораат.

**Шифрирањето на е-поштата** ја заштитува содржината во патот, но не и на уредот на примачот. Затоа шифрирањето не ја заменува едукацијата на примачот.

## Кој секогаш има пристап

Некои луѓе имаат целосен пристап заради работата — системски администратори, ИТ персонал, сопствениците на организацијата. Тоа е неопходно, но бара конкретни мерки:

- Целосниот пристап треба да има оправдание и да биде ограничен со време.
- Администраторските сметки треба да бидат индивидуални, не заеднички.
- Администраторските активности треба да се логираат и да се прегледуваат.

### О summarised

- Пристапот треба да биде колку што е потребно и колку што може.
- Користете дозволи, одделни групи и јасен протокол за делење.
- Шифрирањето ја заштитува врскатата и дискот, но не и примачот на е-поштата.
- Целосниот пристап бара конкретна контрола и логирање.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Deri tani, një grup pune me 40 veta ka qasje në një dokument me të dhëna të ndjeshme të klientëve, sepse „ka qenë gjithmonë kështu“. Ju vini re dhe do ta ndryshonit. Çfarë bëni?",
                    "en": "So far, a working group of 40 people has access to a document with sensitive client data, because “it has always been that way”. You notice and want to change it. What do you do?",
                    "mk": "До сега, работна група од 40 лица има пристап до документ со чувствителни податоци на клиенти, бидејќи „така е секогаш било“. Забележувате и сакате да го промените. Што правите?",
                },
                "scenario_md": {
                    "sq": "Askush nuk ka qenë i lënduar, por askush nuk ka qenë i detyruar ta kontrollojë as qasja.",
                    "en": "Nobody has been harmed, but nobody was ever required to check who can access it either.",
                    "mk": "Никој не е оштетен, но никој никогаш не бил обврзан да провери кој има пристап.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Nuk ndryshon asgjë, sepse dokumenti duhet të jetë i disponueshëm për të gjithë",
                            "en": "Change nothing, because the document has to be available to everyone",
                            "mk": "Да не менувате ништо, бидејќи документот мора да биде достапен за сите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Proponi të krijohen grupe me leje të kufizuara, të paktën për çdo ekip që e ka nevojë",
                            "en": "Propose groups with limited permissions, at least for each team that needs it",
                            "mk": "Да предложите групи со ограничени дозволи, барем за секој тим што навистина има потреба",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sugjeroni që dokumenti të fshihet dhe të ndahet me email kur nevojitet",
                            "en": "Suggest hiding the document and sharing it by email when needed",
                            "mk": "Да предложите документот да се скрие и да се дели по е-пошта кога е потребно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Kërkoni që të gjithë të hapin vetëm një faqe në vend të dokumentit",
                            "en": "Ask everyone to open only a web page instead of the document",
                            "mk": "Да побарате сите да отворат само веб-страница наместо документот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Lejet e kufizuara i mbajnë të dhënat brenda nevojës reale. Ndarja me email ose faqe nuk e zgjidh problemin e qasjes, vetëm e shpërthen.",
                    "en": "Limited permissions keep the data within what is genuinely needed. Sharing by email or through a page does not solve the access problem, it only spreads the data.",
                    "mk": "Ограничените дозволи ги задржуваат податоците во рамките на навистината потребно. Делењето по е-пошта или преку страница не го решава проблемот со пристапот, само го шири.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Nëse email-i është i kriptuar në rrugë, ai është i sigurt edhe te marrësi.",
                    "en": "If an email is encrypted in transit, it is safe at the recipient as well.",
                    "mk": "Ако е-поштата е шифрирана во патот, таа е безбедна и кај примачот.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "E vërtetë",
                            "en": "True",
                            "mk": "Точно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Jo — kriptimi i rrugës nuk e mbron marrësin",
                            "en": "False — encryption in transit does not protect the recipient",
                            "mk": "Неточно — шифрирањето во патот не го штити примачот",
                        },
                        "correct": True,
                    },
                ],
                "explanation": {
                    "sq": "Email-i deshifrohet në pajisjen e marrësit. Këtu ndihmon edukimi i marrësit dhe kujdesi me lidhjet që përmban.",
                    "en": "The email is decrypted on the recipient's device. That is where recipient training and careful link handling matter.",
                    "mk": "Е-поштата се отшифрува на уредот на примачот. Тука се важни едукацијата на примачот и вниманието со линковите што ги содржи.",
                },
            },
        ],
    },
    {
        "slug": "si-raportohet-nje-incident",
        "module_slug": "te-dhenat-raportimi",
        "module_title": {
            "sq": "Mbrojtja e të dhënave dhe raportimi i incidenteve",
            "en": "Data protection and incident reporting",
            "mk": "Заштита на податоците и пријава на инциденти",
        },
        "module_index": 5,
        "lesson_index": 3,
        "duration_min": 5,
        "is_kids": False,
        "audience": "employees",
        "title": {
            "sq": "Si raportohet një incident",
            "en": "How to report an incident",
            "mk": "Како да се пријави инцидент",
        },
        "objectives": {
            "sq": [
                "Të kuptoni pse raportimi i menjëhershëm zvogëlon dëmin",
                "Të ndiqni tri hapat e parë: ndaloni kontaktin, njoftoni, dokumentoni",
                "Të shkruani një raport të qartë pa ndjekje dhe pa ndjesë turpi"
            ],
            "en": [
                "Understand why immediate reporting limits the damage",
                "Follow the first three steps: stop contact, notify, document",
                "Write a clear report without blame and without embarrassment",
            ],
            "mk": [
                "Да разберете зошто итната пријава ја намалува штетата",
                "Да ги следите првите три чекори: застанете, известете, документирајте",
                "Да напишете јасен извештај без вина и без срам",
            ],
        },
        "body_md": {
            "sq": """## Raportimi është veprim i menjëhershëm

Shumica e aksidenteve kibernetike zvogëlohen nga minuta e parë e reagimit, jo nga heroizmi i mëvonshëm. Nëse keni klikuar një lidhje të dyshuar, keni dhënë fjalëkalimin ose keni vënë re diçka të çuditshme, raportoni — nuk prisni të jeni i sigurt se diçka ndodhi.

## Tri hapat e parë

1. **Ndaloni kontaktin** — mbyllni faqen, mos vazhdoni të klikoni, nëse keni vendosur diçka, ndërpreni pajisjen.
2. **Njoftoni menjëherë** — ekipi i sigurisë ose menaxheri juaj, nëpër kanalin e caktuar të organizatës. Përdorni numrin e rezervë nëse emaili nuk funksionon.
3. **Dokumentoni** — çfarë ndodhi, kur, çfarë klikuat dhe çfarë vendosët. Ekranet e gabimit dhe mesazhet janë provë.

## Çfarë të thoni

Nuk keni nevojë të jeni specialist. Raporti duhet të përmbajë:

- **Çfarë ndodhi** — për shembull, „klikova një lidhje në një email dhe vendosa fjalëkalimin“.
- **Kur** — data dhe ora e përafërt.
- **Çfarë bëra** — hapat që ndërrmorrët.
- **Çfarë ndjen** — nëse diçka nuk punon, nëse mungojnë të dhëna.

## Pse nuk ka ndjesë turpi

Organizata e di që mashtrimet funksionojnë sepse janë projektuar të duken reale. Askush nuk pret që ju të jeni perfekte. Raporti i shpejtë mbron punonjësit e tjerë, të dhënat dhe emrin e organizatës — dhe kjo ka më shumë vlerë se çdo justifikim.

Pas ngjarjes përfolet me pas, pa ndjekje. Fjala „ndodhi“ është e pranueshme; heshtja është e kushtueshme.

### Përmbledhje

- Raportoni menjëherë, edhe nëse nuk jeni i sigurt.
- Ndaloni kontaktin, njoftoni ekipin, dokumentoni hapat.
- Raporti duhet të thotë çfarë, kur dhe çfarë bëra — pa ndjekje.
""",
            "en": """## Reporting is an immediate action

Most cyber incidents are limited by the first minutes of the response, not by later heroics. If you clicked a suspicious link, entered your password or noticed something strange, report it — do not wait until you are sure that something actually happened.

## The first three steps

1. **Stop the contact** — close the page, stop clicking, and if you installed something, disconnect the device.
2. **Notify immediately** — the security team or your manager, through the organisation's designated channel. Use the fallback number if email does not work.
3. **Document** — what happened, when, what you clicked and what you installed. Error screens and messages are evidence.

## What to say

You do not need to be a specialist. The report should contain:

- **What happened** — for example, “I clicked a link in an email and entered my password”.
- **When** — the date and approximate time.
- **What you did** — the steps you took.
- **What you notice** — if something does not work, if data is missing.

## Why there is no room for embarrassment

The organisation knows that impersonation works because it is designed to look real. Nobody expects you to be perfect. A fast report protects other employees, the data and the name of the organisation — and that is worth more than any excuse.

Afterwards, the incident is reviewed without blame. The phrase “it happened” is acceptable; silence is expensive.

### Summary

- Report immediately, even when you are not sure.
- Stop the contact, notify the team, document the steps.
- The report should say what, when and what you did — without blame.
""",
            "mk": """## Пријавата е итно дејство

Повеќето сајбер инциденти се ограничуваат со првите минути на реакцијата, а не со подоцнежната херојство. Ако сте кликнале сомнежен линк, внеле лозинка или забележиле нешто чудно — пријавете, не чекајте да сте сигурни дека нешто навистина се случило.

## Првите три чекори

1. **Застанете** — затворете ја страницата, престанете да кликате, а ако сте инсталирале нешто, изгасете го уредот.
2. **Веднаш известете** — тимот за безбедност или вашиот раководител, преку назначениот канал на организацијата. Користете го резервниот број ако е-поштата не работи.
3. **Документирајте** — што се случи, кога, што кликнавте и што инсталиравте. Екраните со грешки и пораките се доказ.

## Што да кажете

Не мора да сте стручно лице. Извештајот треба да содржи:

- **Што се случи** — на пример, „кликнав линк во е-пошта и ја внесов лозинката”.
- **Кога** — датумот и приближното време.
- **Што направивте** — чекорите што ги преземавте.
- **Што забележувате** — ако нешто не работи, ако недостигаат податоци.

## Зошто нема срам

Организацијата зна дека лажното претставување функционира затоа што е направено да изгледа реално. Никој не очекува да бидете совршени. Брзата пријава ги штити останатите вработени, податоците и името на организацијата — а тоа вреди повеќе од секое изговарање.

Потоа инцидентот се прегледува без вина. Фразата „се случи” е прифатлива; тишината е скапа.

### О summarised

- Пријавувајте веднаш, дури и кога не сте сигурни.
- Застанете, известете го тимот, документирајте ги чекорите.
- Извештајот треба да кажува што, кога и што сте направиле — без вина.
""",
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Klikuat një buton në një email që i ngjante punës suaj dhe më pas vendosët fjalëkalimin e llogarisë suaj të punës. Nuk jeni i sigurt nëse emaili ishte mashtrim. Çfarë bëni tani?",
                    "en": "You clicked a button in an email that looked like work mail and then entered your work account password. You are not sure whether the email was an impersonation. What do you do now?",
                    "mk": "Кликнавте копче во е-пошта што изгледаше како работна и потоа ја внесовте лозинката за вашата работна сметка. Не сте сигурни дали е-поштата била лажена. Што правите сега?",
                },
                "scenario_md": {
                    "sq": "Emaili dukej si nga një koleg dhe butoni ishte „Verifiko llogarinë“.",
                    "en": "The email looked like it came from a colleague and the button said “Verify your account”.",
                    "mk": "Е-поштата изгледаше како од колега, а копчето беше „Потврди ја сметката“.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të prisni deri nesër për të parë nëse diçka ndodh",
                            "en": "Wait until tomorrow to see whether anything happens",
                            "mk": "Да почекате до утре за да видите дали нешто ќе се случи",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të ndryshoni fjalëkalimin menjëherë, të njoftoni ekipin e sigurisë dhe të dokumentoni hapat",
                            "en": "Change the password immediately, notify the security team and document the steps",
                            "mk": "Веднаш да ја смените лозинката, да известите го тимот за безбедност и да ги документирате чекорите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të fshini emailin dhe të vazhdoni punën, sepse emaili është i fshehur",
                            "en": "Delete the email and carry on working, because the email is gone",
                            "mk": "Да ја избришете е-поштата и да продолжите со работата, бидејќи е-поштата е избришана",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të pyesni kolegët nëse ata e kanë parë emailin",
                            "en": "Ask colleagues whether they saw the email",
                            "mk": "Да ги прашате колегите дали го виделе мејлот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Ndryshimi i fjalëkalimit dhe njoftimi i menjëhershëm kufizojnë dëmin. Fshirja e emailit nuk e ndryshon atë që ka ndodhur tashmë në llogari.",
                    "en": "Changing the password and notifying the team immediately limit the damage. Deleting the email does not undo what has already happened to the account.",
                    "mk": "Менувањето на лозинката и итната пријава го ограничуваат штетата. Бришењето на е-поштата не го отстранува тоа што веќе се случило во сметката.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet të përmbajë një raport incidenti? Zgjidhni të gjitha opsionet që vlejnë.",
                    "en": "What should an incident report contain? Select all options that apply.",
                    "mk": "Што треба да содржи извештајот за инцидент? Изберете ги сите точни одговори.",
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
                            "sq": "Hapat që ndërrmorrët",
                            "en": "The steps you took",
                            "mk": "Чекорите што ги преземавте",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Gjykimi juaj se kush e bëri",
                            "en": "Your judgement of who did it",
                            "mk": "Вашата проценка кој го сторил тоа",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Arsyet pse nuk do të ishte problem",
                            "en": "Why it would not actually be a problem",
                            "mk": "Зошто всушност не би било проблем",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fakti dhe veprimet janë informacioni që ekipi i sigurisë e ka nevojë. Gjykimi dhe justifikimi nuk ndihmojnë — ata fshihin informacionin që duhet.",
                    "en": "Facts and actions are what the security team needs. Judgement and justification do not help — they hide the information that matters.",
                    "mk": "Фактите и дејствата се тоа што му треба на тимот за безбедност. Проценката и оправданието не помагаат — тие го сокриваат важниот податок.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Sa duhet të prisni për të raportuar një incident pasi të klikoni një lidhje të dyshuar?",
                    "en": "How long should you wait before reporting an incident after clicking a suspicious link?",
                    "mk": "Колку треба да чекате пред да пријавите инцидент по клик на сомнежен линк?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Deri të nesër",
                            "en": "Until tomorrow",
                            "mk": "До утре",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sa më shpejt, menjëherë",
                            "en": "As fast as possible — immediately",
                            "mk": "Што е можно брзо — веднаш",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Pas një ore",
                            "en": "After an hour",
                            "mk": "По еден час",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Kur të provoni vetë nëse ka pasur problem",
                            "en": "Once you have checked yourself whether there was a problem",
                            "mk": "Откако сами ќе проверите дали имало проблем",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Çdo minutë e vonuar e rrit ndikimin e sulmit. Raportimi i menjëhershëm lejon ekipin të ndërtojë rregullin e qasjes dhe të ndihmojë edhe punonjësit e tjerë.",
                    "en": "Every minute of delay increases the impact. An immediate report lets the team block access and helps the other employees too.",
                    "mk": "Секоја минута закаснетост го зголемува влијанието. Итната пријава му овозможува на тимот да го блокира пристапот и да им помогне и на останатите вработени.",
                },
            },
        ],
    },
    # === END MODULE 5 ===
]


# =====================================================================
# Përmbledhje e përmbajtjes demo
#
#   15 leksione · 5 module × 3 leksione · 35 pyetje kuizi
#   Gjuha kryesore: shqip (sq), pastaj maqedonisht (mk) dhe anglisht (en).
#   Çdo leksion: objektiva + body_md Markdown (2–3 tituj, lista, theks,
#   kuti përmbledhëse në fund) + kuiz me të paktën 1 pyetje "scenario".
#
#   Modulet:
#     1. fjalekalimet-mfa     — Fjalëkalimet dhe MFA
#     2. phishing-mashtrimet — Phishing dhe mashtrimet
#     3. pajisjet-backup     — Pajisjet, update-t dhe backup
#     4. wifi-distanca       — WiFi, puna në distancë dhe rrjetet publike
#     5. te-dhenat-raportimi — Mbrojtja e të dhënave dhe raportimi i incidenteve
# =====================================================================
