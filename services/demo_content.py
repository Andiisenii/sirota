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
- **Fjalë të pashlidhura** — “kafe-mol-bukë-shqerrë-llap” është më e fortë se “P@ssw0rd!”.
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
- **Независни зборови** — „кафе-чаша-леб-прозорец" е посилно од „P@ssw0rd!".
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

Arsya më e zakonshme pse një llogari thyhet nuk është fjalëkalimi i dobët, por **përsëritja e tij**. Nëse e përdorni të njëjtin fjalëkalim në email, intranet dhe bankë, një vjedhje e vetme jep hyrje në të tria. Sulmuesit e dinë këtë dhe testojnë një fjalëkalim të vjedhur në dhjetëra faqe të tjera — kjo quhet “spray” dhe është shumë i zakonshëm.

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

Најчестата причина зошто некоја сметка се пробива не е слабата лозинка, туку **нејзината повторна употреба**. Ако истата лозинка ја користите за е-пошта, интранет и банка, едно крадење дава пристап до сите три. Нападувачите го знаат тоа: земаат украдена лозинка и ја пробуваат на десетки други сервиси. Тоа се вика „наводнување на податоци" и е многу често.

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
                "Të kuptoni çfarë do të thotë “dy faktorë” dhe pse shtresa e dytë ka rëndësi",
                "Të zgjidhni mes kodit me njëherë, aplikacionit të autentikimit dhe çelësit fizik",
                "Të veproni shpejt dhe i sigurt kur ju vidhet kodi ose pajisja e MFA-së",
            ],
            "en": [
                "Understand what “two factors” means and why the second layer matters",
                "Choose between one-time codes, an authenticator app and a physical key",
                "Act quickly and safely when your MFA code or device is stolen",
            ],
            "mk": [
                "Да разберете што значи „два фактора" и зошто е важен вториот слој",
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
                    "sq": "Në telefon ju vjen mesazh nga një numër i panjohur: “Për të siguruar llogarinë tuaj, dërgoni menjëherë kodin që keni marrë nga SMS-i juaj.” Çfarë bëni?",
                    "en": "A message from an unknown number arrives on your phone: “To secure your account, send us immediately the code you received by SMS.” What do you do?",
                    "mk": "На вашиот телефон доаѓа порака од непознат број: „За да ја обезбедите вашата сметка, испратете веднаш кодот што го добивте по СМС." Што правите?",
                },
                "scenario_md": {
                    "sq": "Mesazhi duket i panjoftë dhe përmend një punë që nuk e keni kërkuar ju.",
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
    # === END MODULE 1 ===
]
