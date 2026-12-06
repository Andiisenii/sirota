"""Moduli m3-mbrojtja — Si më mbroj (kinder 6–10 vjeç)."""

LESSONS = [
    {
        "slug": "te-panjohurit-dhe-te-prishurit",
        "index": 1,
        "duration_min": 7,
        "level": "basics",
        "illustration": "kids/6-10/te-panjohurit-dhe-te-prishurit.svg",
        "title": {
            "sq": "Nuk u bëj shok me të panjohurit",
            "en": "I don't befriend strangers",
            "mk": "Не се дружам со непознати",
        },
        "objectives": {
            "sq": [
                "Të mos bëhen shok me llogari të panjohura në internet.",
                "Të kuptojnë çfarë nuk duhet t'u japë një personit të panjohur.",
                "Të thërretin një të rritur të besuar kur ndihen pasigurt.",
            ],
            "en": [
                "To avoid making friends with unknown accounts online.",
                "To understand what must not be given to a stranger.",
                "To call a trusted adult when the child feels unsafe.",
            ],
            "mk": [
                "Да не се дружат со непознати сметки онлајн.",
                "Да разбереат што не смее да им се даде на непознат човек.",
                "Да повикуваат доверлив возрасен кога се чувствуваат небезбедно.",
            ],
        },
        "body_md": {
            "sq": """## Një llogari me foto të huaj
Në një lojë online fëmija 9 vjeç gjen një llogari me foto të panjohur. Mesazhi thotë: pse nuk jemi shoqë? Fëmija nuk e njeh atë person. Rregulli i thjeshtë është ky: çdo llogari e panjohur mbetet e panjohur, sa më shumë që duket e bukur.

## Çfarë nuk bën një fëmijë
Fëmija nuk jep emrin e plotë. Nuk tregon emrat e familjes. Nuk thotë ku banon. Nuk thotë ku shkon në shkollë. Nuk dërgon foto të veta ose të familjes. Nuk pranon video ose audio nga një i panjohur. Nuk takohet vetëm me askënd. Nuk hap lidhje që vjen nga mesazhi. Nëse dikush i thërret në telefon, fëmija nuk përgjigjet. Nëse dikush i shkruan, fëmija nuk përgjigjet. Heshtja është një përgjigje e mirë.

## Çfarë thotë një i rritur i besuar
I rrituri i besuar thotë gjithçka shkurt dhe pa akuzë. Ai thotë: kjo është e panjohur, prandaj nuk vazhdojmë. Ai merr telefonin dhe e bën llogarinë të bllokuar. Ai nuk pyet fëmijën pse nuk ka thënë më shumë. Ai thotë: ti ke bërë mirë që nuk ke dhënë informacion. Fëmija nuk ka faj. Rregulli vlen për të gjithë, jo vetëm për fëmijën. Fëmija mëson emrin e vet vetëm nga prindi ose mësuesi.

## Ku ndihet në krizë
Ndonjëherë fëmija nuk tregon menjëherë. Ai mund të ndihet i turpër ose i frikshëm. Fëmija largohet nga ekrani dhe nuk do të luajë më. Zemra i rrahet shpejt. Fëmija nuk do të thotë asgjë për mesazhin. Nëse fëmija ndihet pasigurt, ai thërret një të rritur të besuar. Ai mund të thërretë edhe prindin. Prindërit e dëgjojnë dhe nuk e ngarkojnë me shumë pyetje.""",
            "en": """## An account with a foreign photo
In an online game the 9-year-old finds an account with a photo of a stranger. The message says: why are we not friends? The child does not know this person. The simple rule is this: every unknown account stays unknown, no matter how nice it looks.

## What a child does not do
The child does not give the full name. The child does not tell family names. The child does not say where they live. The child does not say which school they go to. The child does not send a photo of themselves or of their family. The child does not accept video or audio from a stranger. The child does not meet anyone alone. The child does not open a link that comes in a message. If a stranger calls, the child does not answer. If a stranger writes, the child does not answer. Silence is a good answer.

## What a trusted adult says
A trusted adult says everything short and without blame. They say: this is unknown, so we stop here. They take the phone and block the account. They do not ask the child why she did not say more. They say: you did well by giving no information. The child is not to blame. The rule is for everyone, not only for the child. The child learns her full name only from a parent or a teacher.

## When a child feels in danger
Sometimes the child does not tell at once. She may feel ashamed or scared. The child pulls away from the screen and does not want to play. Her heart beats fast. The child does not want to say anything about the message. If the child feels unsafe, she calls a trusted adult. She can call the parent. The parent listens and does not ask too many questions.""",
            "mk": """## Сметка со туѓа фотографија
Во една онлајн игра детето на 9 години наоѓа сметка со фотографија на непознат човек. Пораката вели: зошто не сме пријатели? Детето не го зна тој човек. Едноставното правило е ова: секоја непозната сметка останува непозната, без оглед колку изгледа убаво.

## Што не прави детето
Детето не го дава своето цело име. Не ги трегон имињата на семејството. Не вели каде живее. Не вели во кое училиште оди. Не праќа фотографија од себе или од семејството. Не прифаќа видео или аудио од непознат човек. Не се среќава сама со никого. Не отвора линк што доаѓа во порака. Ако непознат се јави по телефон, детето не одговара. Ако непознат пишува, детето не одговара. Молчанието е добар одговор.

## Што вели доверливиот возрасен
Доверливиот возрасен вели сè кратко и без обвинување. Тој вели: ова е непознато, затоа не продолжуваме. Тој го зема телефонот и ја блокира сметката. Тој не го прашува детето зошто не рекла повеќе. Тој вели: добро си направила што не дала информации. Детето не е виновно. Правилото важи за сите, не само за детето. Детето го научува своето цело име само од родител или од наставник.

## Кога детето се чувствува небезбедно
Понекогаш детето не веднаш кажува. Тоа може да се чувствува срамно или исплашено. Детето се оддалечува од екранот и не сака да игра. Срцето му бие брзо. Детето не сака да каже ништо за пораката. Ако детето се чувствува небезбедно, тоа повикува доверлив возрасен. Тоа може да го повика и родителот. Родителот слуша и не поставува премногу прашања.""",
        },
        "storyboard": {
            "sq": [
                "Në një lojë online del një llogari me foto të huaj dhe mesazh: pse nuk jemi shoqë?",
                "Fëmija nuk përgjigjet dhe nuk jep emrin e plotë, adresën ose foton.",
                "I rrituri i besuar merr telefonin, e bllokon llogarinë dhe i thotë: ke bërë mirë.",
                "Fëmija mëson se çdo llogari e panjohur mbetet e panjohur dhe se në krizë thërret një të rritur të besuar.",
            ],
            "en": [
                "In an online game an account appears with a foreign photo and a message: why are we not friends?",
                "The child does not answer and gives no full name, address or photo.",
                "The trusted adult takes the phone, blocks the account and says: you did well.",
                "The child learns that every unknown account stays unknown and that in a crisis she calls a trusted adult.",
            ],
            "mk": [
                "Во една онлајн игра се појавува сметка со туѓа фотографија и порака: зошто не сме пријатели?",
                "Детето не одговара и не дава целосно име, адреса или фотографија.",
                "Доверливиот возрасен го зема телефонот, ја блокира сметката и му вели: добро си направила.",
                "Детето учи дека секоја непозната сметка останува непозната и дека во криза повикува доверлив возрасен.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Fëmija 9 vjeç merr mesazh nga një llogari me foto të huaj që thotë: pse nuk jemi shoqë? Mesazhi kërkon edhe emrin e plotë. Çfarë duhet bërë?",
                    "en": "The 9-year-old receives a message from an account with a foreign photo that says: why are we not friends? The message also asks for her full name. What should be done?",
                    "mk": "Детето на 9 години добива порака од сметка со туѓа фотографија што вели: зошто не сме пријатели? Пораката го бара и целосното име. Што треба да се прави?",
                },
                "scenario_md": {
                    "sq": "Në kutinë e mesazheve të lojës shkruan një llogari me foto të fëmijës që rrezon. Mesazhi thotë se edhe ata duan të jenë shokë me të.",
                    "en": "In the game's message box an account writes with a photo of a smiling child. The message says they want to be friends too.",
                    "mk": "Во кутијата за пораки во играта пишува една сметка со фотографија на дете кое се смее. Пораката вели дека и тие сакаат да бидат пријатели.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të thotë emrin e plotë, sepse personi ka një foto të bukur",
                            "en": "To give the full name, because the person has a nice photo",
                            "mk": "Да го даде целосното име, бидејќи човекот има убава фотографија",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos përgjigjet, të mos japë asnjë informacion dhe ta tregojë mesazhin një të rrituri të besuar",
                            "en": "To not answer, to give no information at all and to show the message to a trusted adult",
                            "mk": "Да не одговара, да не даде никаква информација и да ја покаже пораката на доверлив возрасен",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të japë vetëm emrin e shkollës, por jo më shumë",
                            "en": "To give only the school name, but nothing more",
                            "mk": "Да даде само името на училиштето, но ништо друго",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të takohet me të në një vend publik, me shokun përbri",
                            "en": "To meet them in a public place, with a friend nearby",
                            "mk": "Да се сретне со него на јавно место, со пријател покрај себе",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Çdo llogari e panjohur mbetet e panjohur. Ku gjendet: një llogari me foto të huaj.",
                    "en": "Every unknown account stays unknown. Find this: the account with a foreign photo.",
                    "mk": "Секоја непозната сметка останува непозната. Каде се наоѓа: сметката со туѓа фотографија.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Cila nga këto nuk bën fëmija me një person të panjohur?",
                    "en": "Which of these does the child not do with a stranger?",
                    "mk": "Кој од овае не го прави детето со непознат човек?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të japë emrin e plotë",
                            "en": "To give the full name",
                            "mk": "Да го даде целосното име",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të japë emrin e një shoku",
                            "en": "To give the name of a friend",
                            "mk": "Да го даде името на еден пријател",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos përgjigjet fare",
                            "en": "To not answer at all",
                            "mk": "Да не одговара воопшто",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të thonë se nuk njeh askënd",
                            "en": "To say that she knows nobody",
                            "mk": "Да вели дека не знае никој",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fëmija nuk jep emrin e plotë. Ku gjendet: çfarë nuk bën një fëmijë.",
                    "en": "The child does not give the full name. Find this: what a child does not do.",
                    "mk": "Детето не го дава целосното име. Каде се наоѓа: делот што не прави детето.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Fëmija mund të takohet vetëm me një person që i ka dërguar një foto.",
                    "en": "The child may meet alone a person who has sent her a photo.",
                    "mk": "Детето може да се сретне само со човек што му испратил фотографија.",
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
                    "sq": "Fëmija nuk takohet vetëm me askënd. Ku gjendet: çfarë nuk bën një fëmijë.",
                    "en": "The child does not meet anyone alone. Find this: what a child does not do.",
                    "mk": "Детето не се среќава сама со никого. Каде се наоѓа: делот што не прави детето.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat nga këto nuk duhet t'i japë fëmija një personit të panjohur?",
                    "en": "Which of these must the child not give to a stranger?",
                    "mk": "Кои од овае не смее да му ги даде детето на непознат човек?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Emrin e plotë",
                            "en": "The full name",
                            "mk": "Целосното име",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Adresën e shtëpisë",
                            "en": "The home address",
                            "mk": "Адресата на куќата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Video ose audio nga vetja",
                            "en": "A video or a voice message from herself",
                            "mk": "Видео или аудио порака од самата себе",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Përgjigjen jo, faleminderit",
                            "en": "The answer: no, thank you",
                            "mk": "Одговорот: не, благодарам",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Tre nga katër nuk ndahen me të panjohurit. Ku gjendet: çfarë nuk bën një fëmijë.",
                    "en": "Three of the four are not shared with a stranger. Find this: what a child does not do.",
                    "mk": "Три од четирите не се споделуваат со непознатиот. Каде се наоѓа: делот што не прави детето.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë thotë një i rritur i besuar kur vjen një mesazh nga një llogari e panjohur?",
                    "en": "What does a trusted adult say when a message arrives from an unknown account?",
                    "mk": "Што вели доверливиот возрасен кога пристига порака од непозната сметка?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të akuzojë fëmijën përse ka përgjigjur",
                            "en": "To blame the child for having answered",
                            "mk": "Да го обвини детето зошто одговорило",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të thotë se kjo është e panjohur dhe ta bllokojë llogarinë",
                            "en": "To say that this is unknown and to block the account",
                            "mk": "Да вели дека ова е непознато и да ја блокира сметката",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të kërkojë nga fëmija emrin e plotë për kontroll",
                            "en": "To ask the child for her full name to check",
                            "mk": "Да го побара од детето целосното име за проверка",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të thotë fëmijës ta fshijë mesazhin dhe të mos i thonë askujt",
                            "en": "To tell the child to delete the message and tell nobody",
                            "mk": "Да му каже на детето да ја избрише пораката и на никого да не кажува",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "I rrituri i besuar e bllokon llogarinë pa akuzë. Ku gjendet: çfarë thotë një i rritur i besuar.",
                    "en": "The trusted adult blocks the account without blame. Find this: what a trusted adult says.",
                    "mk": "Доверливиот возрасен ја блокира сметката без обвинување. Каде се наоѓа: делот што вели доверливиот возрасен.",
                },
            },
        ],
    },
    {
        "slug": "informacioni-personal",
        "index": 2,
        "duration_min": 7,
        "level": "basics",
        "illustration": "kids/6-10/informacioni-personal.svg",
        "title": {
            "sq": "Çfarë nuk ndahet me askënd",
            "en": "What I don't share with anyone",
            "mk": "Што не споделувам со никој",
        },
        "objectives": {
            "sq": [
                "Të dallojnë informacionin personal nga detajet që tregojnë vendin.",
                "Të kontrollojnë fotot e reja para se t'i dërgojnë dikush.",
                "Të vendosin ku duhet përdorur emri i plotë dhe ku jo.",
            ],
            "en": [
                "To tell personal information apart from details that show the place.",
                "To check new photos before sending them to someone.",
                "To decide where the full name is needed and where it is not.",
            ],
            "mk": [
                "Да го разликуваат личниот податок од деталите што го покажуваат местото.",
                "Да ги проверуваат новите фотографии пред да ги испратаат на некој.",
                "Да решат каде се потребно целосното име и каде не е.",
            ],
        },
        "body_md": {
            "sq": """## Informacioni personal
Informacioni personal është çdo gjë që tregon kush është fëmija. Emri i plotë është pjesë e tij. Emrat e familjes janë pjesë e tij. Adresa e shtëpisë është pjesë e tij. Shkolla ku shkon është pjesë e tij. Mosha është pjesë e tij. Vendbanimi është pjesë e tij. Nëse fëmija jep këto gjëra, ai nuk po fol për veten. Ai po jep informacion që njerëzit ta gjejnë. Në internet askush nuk e njeh fëmijën, prandaj çdo detaj i vogël ndihmon.

## Informacion që të bën të gjesh
Disa gjëra duken të padëmshme, por janë shenjë. Logoja e vogël e shkollës në kënd të faqes. Zëri i autobusit në sfond. Këto gjëra nuk tregojnë emrin, por tregojnë vendin. Për këtë arsye fotot e reja kontrollohen për detaje të tepërt para se t'i dërgojnë.

## Ku duhet t'i përdorim emrin e plotë
Emri i plotë është i nevojshëm vetëm aty ku kërkohet. Në një lojë ku fëmija krijon personazhin e vet, emri është i mirë. Në një lojë ku fitohen medalje, emri shfaqet në tabelë. Nëse fëmija duhet të shkruajë emrin e plotë në një aplikacion, prindi e bën bashkë me të. Në çdo vend tjetër përdor një nick që nuk tregon asgjë për të. Nëse një faqe kërkon emrin e plotë, por nuk i duhet, fëmija e lë bosh.

## Shembull praktik
Fëmija 9 vjeç bën një foto me miqtë para shtëpisë. Në sfond duket tabela e autobusit me numrin e rrugës. Fëmija e dërgon te një shoqe në internet. Shoku e di ku banon, sepse e njeh rrugën. Prindi e vëren këtë dhe i sugjeron fëmijës ta fshijë foton ose ta bëjë përsëri. Mësimi është i qartë: një detaj i vogël mund të tregojë shumë.""",
            "en": """## Personal information
Personal information is everything that says who the child is. The full name is part of it. The family names are part of it. The home address is part of it. The school is part of it. The age is part of it. The neighbourhood is part of it. When the child gives these things, he is not talking about himself. He is giving information so people can find him. On the internet nobody knows the child, so every small detail helps.

## Information that makes you findable
Some things look harmless, but they are signs. The small school logo in the corner of the page. The sound of a bus in the background. These things do not show the name, but they show the place. That is why new photos are checked for extra details before they are sent.

## Where to use the full name
The full name is needed only where it is asked for. In a game where the child creates her character, the name is fine. In a game where medals are won, the name appears on the board. If the child has to write her full name in an app, the parent does it together with her. Everywhere else the child uses a nickname that tells nothing about her. If a page asks for the full name but does not need it, the child leaves it empty.

## Practical example
The 9-year-old makes a photo with friends in front of the house. In the background there is a bus sign with the street number. The child sends it to a friend online. The friend knows where he lives, because he knows the street. The parent notices this and suggests deleting the photo or making a new one. The lesson is clear: one small detail can show a lot.""",
            "mk": """## Лични информации
Личните информации се се што покажува кој е детето. Целосното име е дел од нив. Имињата на семејството се дел од нив. Адресата на куќата е дел од нив. Училиштето е дел од нив. Возраста е дел од нив. Кварлот е дел од нив. Кога детето ги дава овие работи, тоа не зборува за себе. Тоа дава информации за да може да се најде. На интернет никој не го зна детето, затоа секој мал детал помага.

## Информации што те прават лесно пронајлив
Некои работи изгледаат безобидни, но се знаци. Малата ознака на училиштето во аголот на страницата. Звукот на автобусот во позадината. Овие работи не го покажуваат името, но го покажуваат местото. Затоа новите фотографии се проверуваат за детали пред да се испратаат.

## Каде да го користиме целосното име
Целосното име е потребно само таму каде што се бара. Во игра каде детето го создава својот лик, името е сосема во ред. Во игра каде се добиваат медали, името се појавува на таблата. Ако детето треба да го запише целосното име во апликација, родителот го прави тоа заедно со него. На сите други места детето користи надомак што не кажува ништо за него. Ако една страница бара целосно име, но не му е потребно, детето го оставува празно.

## Практичен пример
Детето на 9 години прави фотографија со пријателите пред куќата. Во позадината се гледа знак на автобус со бројот на улицата. Детето ја испраќа на еден пријател онлајн. Пријателот зна каде живее, бидејќи ја зна улицата. Родителот го забежува тоа и му предлага на детето да ја избрише фотографијата или да направи нова. Пораката е јасна: еден мал детал може да покаже многу.""",
        },
        "storyboard": {
            "sq": [
                "Fëmija plotëson një formular dhe shkruan emrin e plotë, qytetin dhe shkollën.",
                "Në sfondin e një fotoje shfaqet tabela e autobusit dhe logoja e shkollës.",
                "Prindi e shikon foton dhe i thotë: ky detaj tregon ku banon.",
                "Fëmija mëson se emri i plotë përdoret vetëm aty ku është i nevojshëm.",
            ],
            "en": [
                "The child fills in a form and writes her full name, city and school.",
                "In the background of a photo there is a bus sign and a school logo.",
                "The parent looks at the photo and says: this detail shows where we live.",
                "The child learns that the full name is used only where it is needed.",
            ],
            "mk": [
                "Детето пополнува формулар и го запишува целосното име, градот и училиштето.",
                "Во позадината на фотографијата се гледаат знак на автобус и ознаката на училиштето.",
                "Родителот ја гледа фотографијата и вели: овој детал покажува каде живееме.",
                "Детето учи дека целосното име се користи само таму каде што е потребно.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Fëmija 9 vjeç ka bërë një foto me miqtë. Në sfond duket tabela e autobusit me numrin e rrugës. Shoqja online i dërgon mesazh: sa më thuaj ku banon? Çfarë duhet bërë?",
                    "en": "The 9-year-old has made a photo with friends. In the background there is a bus sign with the street number. A friend online sends a message: tell me where you live. What should be done?",
                    "mk": "Детето на 9 години направило фотографија со пријателите. Во позадината се гледа знак на автобус со бројот на улицата. Пријателот онлајн испраќа порака: кажи ми каде живееш? Што треба да се прави?",
                },
                "scenario_md": {
                    "sq": "Fotografia është dërguar te një shoqe që fëmija e njeh vetëm nga interneti. Në sfond shfaqet numri i rrugës ku banon.",
                    "en": "The photo was sent to a friend the child only knows online. In the background the street number of her home is visible.",
                    "mk": "Фотографијата е испратена на пријател кого детето го зна само онлајн. Во позадината се видлив бројот на улицата на која живее.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "T'i thotë ku banon, sepse është shoqe e klasës",
                            "en": "To tell where she lives, because it is a classmate",
                            "mk": "Да му каже каде живее, бидејќи е другарка од часот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos thotë ku banon, të heqë foton ose ta bëjë përsëri dhe ta tregojë prindit",
                            "en": "To not say where she lives, to remove the photo or make a new one, and to show it to a parent",
                            "mk": "Да не вели каде живее, да ја отстрани фотографијата или да направи нова и да ја покаже на родителот",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të thotë vetëm qytetin",
                            "en": "To say only the city",
                            "mk": "Да каже само градот",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të kërkojë në internet ku është shtëpia",
                            "en": "To search online where the house is",
                            "mk": "Да пребара на интернет каде е куќата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Një detaj i vogël tregon vendin. Ku gjendet: informacion që të bën të gjesh.",
                    "en": "One small detail shows the place. Find this: the information that makes you findable.",
                    "mk": "Еден мал детал го покажува местото. Каде се наоѓа: информациите што те прават лесно пронајлив.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Ku duhet të përdorë fëmija emrin e plotë?",
                    "en": "Where should the child use her full name?",
                    "mk": "Каде треба да го користи детето своето целосно име?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Në çdo faqe ku e kërkon",
                            "en": "On every page that asks for it",
                            "mk": "На секоја страница што го бара",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Vetëm aty ku emri është i nevojshëm, si te personazhi i lojës",
                            "en": "Only where the name is needed, like for a game character",
                            "mk": "Само таму каде што името е потребно, како за ликот во играта",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Në mesazhet që i dërgon shoqeve",
                            "en": "In the messages she sends to friends",
                            "mk": "Во пораките што ги испраќа на пријателите",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Në çdo profil që hap në internet",
                            "en": "On every profile she opens online",
                            "mk": "На секој профил што го отвора онлајн",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Emri i plotë duhet vetëm aty ku kërkohet. Ku gjendet: ku duhet t'i përdorim emrin e plotë.",
                    "en": "The full name is used only where it is asked for. Find this: where to use the full name.",
                    "mk": "Целосното име се користи само таму каде што се бара. Каде се наоѓа: делот каде да го користиме целосното име.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Detajet si logoja e shkollës ose zëri i autobusit janë të padëmshme dhe nuk tregojnë asgjë.",
                    "en": "Details like the school logo or the sound of a bus are harmless and show nothing.",
                    "mk": "Детали како ознаката на училиштето или звукот на автобусот се безобидни и не покажуваат ништо.",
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
                    "sq": "Disa gjëra duken të padëmshme, por janë shenjë. Ku gjendet: informacion që të bën të gjesh.",
                    "en": "Some things look harmless, but they are signs. Find this: the information that makes you findable.",
                    "mk": "Некои работи изгледаат безобидни, но се знаци. Каде се наоѓа: информациите што те прават лесно пронајлив.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat nga këto janë pjesë e informacionit personal?",
                    "en": "Which of these are part of personal information?",
                    "mk": "Кои од овае се дел од личните информации?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Emri i plotë",
                            "en": "The full name",
                            "mk": "Целосното име",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Adresa e shtëpisë",
                            "en": "The home address",
                            "mk": "Адресата на куќата",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Shkolla ku shkon",
                            "en": "The school she goes to",
                            "mk": "Училиштето во кое оди",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Zëri i autobusit në sfond të fotos",
                            "en": "The sound of a bus in the background of a photo",
                            "mk": "Звукот на автобусот во позадината на фотографијата",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Informacioni personal tregon kush është fëmija. Ku gjendet: informacioni personal.",
                    "en": "Personal information says who the child is. Find this: the personal information part.",
                    "mk": "Личните информации покажуваат кој е детето. Каде се наоѓа: делот за лични информации.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Çfarë duhet bërë me një faqe që kërkon emrin e plotë, por nuk i duhet?",
                    "en": "What should be done with a page that asks for the full name but does not need it?",
                    "mk": "Што треба да се прави со страница што го бара целосното име, но не му е потребно?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të shkruhet emri, sepse faqja e kërkon",
                            "en": "To write the name, because the page asks for it",
                            "mk": "Да се запише името, бидејќи страницата го бара",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të mos plotësohet, sepse fëmija nuk ka nevojë për të",
                            "en": "To leave it empty, because the child does not need it",
                            "mk": "Да се остави празно, бидејќи детето не го има потреба",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të shkruhet vetëm fillimi i emrit",
                            "en": "To write only the first part of the name",
                            "mk": "Да се запише само почетокот на името",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të pyetet prindi më vonë",
                            "en": "To ask the parent later",
                            "mk": "Да се праша родителот подоцна",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fëmija e lë bosh. Ku gjendet: ku duhet t'i përdorim emrin e plotë.",
                    "en": "The child leaves it empty. Find this: where to use the full name.",
                    "mk": "Детето го оставува празно. Каде се наоѓа: делот каде да го користиме целосното име.",
                },
            },
        ],
    },
    {
        "slug": "si-i-mbaj-fjalekalimet",
        "index": 3,
        "duration_min": 7,
        "level": "basics",
        "illustration": "kids/6-10/si-i-mbaj-fjalekalimet.svg",
        "title": {
            "sq": "Si i mbaj fjalëkalimet e mia",
            "en": "How I keep my passwords safe",
            "mk": "Како ги чувам моите лозинки",
        },
        "objectives": {
            "sq": [
                "Të përdorin fjalëkalim të ndryshëm për çdo llogari dhe pajisje.",
                "Të njohin shenjat e një faqeje të rreme para se të shkruajnë fjalëkalimin.",
                "Të veprojnë si duhet kur fjalëkalimi i tyre del jashtë.",
            ],
            "en": [
                "To use a different password for every account and device.",
                "To recognise the signs of a fake page before typing the password.",
                "To act correctly when their password leaks out.",
            ],
            "mk": [
                "Да користат различна лозинка за секоја сметка и уред.",
                "Да ги препознаваат знаците на лажна страница пред да ја внесат лозинката.",
                "Да постапуваат правилно кога нивната лозинка излезе надвор.",
            ],
        },
        "body_md": {
            "sq": """## Një fjalëkalim për çdo llogari
Çdo llogari ka fjalëkalimin e vet. Fjalëkalimi i një llogarie nuk hap llogarinë tjetër. Nëse fëmija përdor të njëjtin fjalëkalim kudo, një vend i fjalëkalimit i jep të gjitha llogaritë. Pra çdo llogari ka fjalëkalim të ndryshëm. Tableti ka fjalëkalimin e vet, telefoni ka të vetin, email-i ka të vetin. Kështu një problem mbetet i vogël.

## Si duhet të jetë fjalëkalimi
Fjalëkalimi duhet të jetë i gjatë dhe i thjeshtë për t'u mbajtur mend. Katër fjalë të pashkakushme janë më të sigurta se një fjalë e vetme. Fëmija nuk e ka shënuar dot. Prindërit e mbajnë fjalëkalimin në një vend të sigurt. Fjalëkalimi nuk është fjalë që fëmija duhet të kujtojë për jetë. Është sekret që ai zgjedh një herë.

## Kur dhe ku shkruhet fjalëkalimi
Fjalëkalimi shkruhet vetëm aty ku kërkohet emri i llogarisë dhe fjalëkalimi. Nëse një faqe thërret hyr, por nuk është llogaria e fëmijës, fjalëkalimi nuk shkruhet atje. Nëse një faqe kërkon fjalëkalimin e një llogarie tjetër, fëmija del menjëherë. Shenjat e faqes së rreme janë të qarta: gabime në shkronja, fjalë që nuk thonë asgjë, ngjyra që duken të huaja dhe një adresë që nuk është ajo që pritej.

## Nëse fjalëkalimi del
Ndonjëherë fjalëkalimi del jashtë. Fëmija e thërret prindin ose një të rritur të besuar. Ai thërret menjëherë: nuk është faj i yt. Fëmija nuk e fshin dhe nuk e ndryshon vetë. Fjalëkalimin e ndryshon me ndihmën e të rriturit, i cili e bën të gjitha llogaritë. Fëmija nuk fshih informacionin. Ai mëson se fjalëkalimi ndryshohet shpejt, por fjalët e mira mbeten.""",
            "en": """## One password for every account
Every account has its own password. The password of one account does not open another account. If the child uses the same password everywhere, one leak gives away all the accounts. So every account gets a different password. The tablet has its own, the phone has its own, the email has its own. That way a problem stays small.

## How a password should be
The password should be long and simple to remember. Four random words are safer than one word. The child does not have to write it down. The parents keep the password in one safe place. The password is not a word the child must remember for life. It is a secret she picks once.

## When and where the password is typed
The password is typed only where the account name and the password are asked for. If a page calls log in but it is not the child's account, the password is not typed there. If a page asks for the password of another account, the child leaves at once. The signs of a fake page are clear: spelling mistakes, words that mean nothing, colours that look strange and an address that is not the expected one.

## If the password leaks
Sometimes a password gets out. The child calls a parent or a trusted adult. They say at once: this is not your fault. The child does not delete it and does not change it alone. The password is changed with the help of the adult, who changes it for all the accounts. The child does not hide the information. The child learns that a password can be changed quickly, but good habits stay.""",
            "mk": """## Една лозинка за секоја сметка
Секоја сметка има своја лозинка. Лозинката на една сметка не ја отвора другата. Ако детето ја користи истата лозинка секаде, едно протекување ги дава сите сметки. Затоа секоја сметка добива своја лозинка. Таблетот има своја, телефонот има своја, имејлот има своја. Така проблемот останува мал.

## Како треба да изгледа лозинката
Лозинката треба да биде долга и лесна за запаметување. Четири случајни зборови се посигурни од еден збор. Детето не мора да ја запишува. Родителите ја чуваат лозинката на едно безбедно место. Лозинката не е збор што детето мора да го памети цел живот. Таа е тајна што го избира еднаш.

## Кога и каде се внесува лозинката
Лозинката се внесува само таму каде се бараат корисничкото име и лозинката. Ако страницата вели најави, но не е сметката на детето, таму не се внесува лозинката. Ако страницата бара лозинка од друга сметка, детето веднаш излегува. Знаците на лажната страница се јасни: грешки во буквите, зборови што не значат ништо, бои што изгледаат чудно и адреса што не е онаа што се очекуваше.

## Ако лозинката излезе
Понекогаш лозинката излезе надвор. Детето го повикува родителот или доверлив возрасен. Тие веднаш велат: ова не е твоја вина. Детето не ја брише и не ја менува само. Лозинката ја менуваат заедно со возрасниот, кој го прави тоа за сите сметки. Детето не го крие информацијата. Детето учи дека лозинката може брзо да се смени, но добрите навики остануваат.""",
        },
        "storyboard": {
            "sq": [
                "Fëmija krijon një fjalëkalim me katër fjalë të pashkakushme për çdo llogari.",
                "Në një faqe të rreme me gabime ai shkruan fjalëkalimin pa menduar.",
                "Ai e thërret prindin dhe ndryshon fjalëkalimin për të gjitha llogaritë.",
                "Fëmija mëson se një fjalëkalim i vetëm hap një llogari dhe se sekreti nuk fshihet.",
            ],
            "en": [
                "The child creates a password with four random words for every account.",
                "On a fake page with spelling mistakes she types the password without thinking.",
                "She calls the parent and changes the password for all the accounts.",
                "The child learns that one leaked password opens only one account and that secrets are not hidden.",
            ],
            "mk": [
                "Детето создава лозинка со четири случајни зборови за секоја сметка.",
                "На лажна страница со грешки во буквите ја внесува лозинката без да размислува.",
                "Го повикува родителот и ја менува лозинката за сите сметки.",
                "Детето учи дека една изложена лозинка отвора само една сметка и дека тајните не се кријат.",
            ],
        },
        "quiz": [
            {
                "type": "scenario",
                "points": 10,
                "prompt": {
                    "sq": "Fëmija 9 vjeç ka hyrë në një faqe që i kërkonte emrin e llogarisë dhe fjalëkalimin. Faqja ka gabime në shkronja dhe adresë që fëmija nuk e njeh. Fëmija ka shkruar fjalëkalimin. Çfarë duhet bërë?",
                    "en": "The 9-year-old entered a page that asked for her account name and password. The page has spelling mistakes and an address she does not know. She has typed the password. What should be done?",
                    "mk": "Детето на 9 години влезе во страница што го барала корисничкото име и лозинката. Страницата има грешки во буквите и адреса што детето не ја зна. Тоа ја внесе лозинката. Што треба да се прави?",
                },
                "scenario_md": {
                    "sq": "Faqja duket si faqja e zakonshme e lojës, por fjalët janë të gabuara dhe adresa nuk është ajo e vërtetë. Fëmija ka plotësuar fjalëkalimin para se të ndjejë diçka.",
                    "en": "The page looks like the usual game page, but the words are wrong and the address is not the real one. The child has typed the password before she notices anything.",
                    "mk": "Страницата изгледа како обичната страница на играта, но зборовите се погрешни и адресата не е вистинската. Детето ја внесе лозинката пред да забележи нешто.",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Të fshihet nga prindi, sepse është e turpshme",
                            "en": "To hide it from the parent, because it is shameful",
                            "mk": "Да се скрие од родителот, бидејќи е срамно",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "T'i thuhet menjëherë prindit, të ndryshohet fjalëkalimi dhe të kontrollohen llogaritë e tjera",
                            "en": "To tell the parent at once, to change the password and to check the other accounts",
                            "mk": "Веднаш да му се каже на родителот, да се смени лозинката и да се проверат другите сметки",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Të mos thuhet askush, sepse fjalëkalimi del vetë",
                            "en": "To tell nobody, because the password leaks by itself",
                            "mk": "Да не му се каже на никому, бидејќи лозинката сама излегува",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Të provohet të hyhet edhe një herë për të parë nëse funksionon",
                            "en": "To try to enter once more to see if it works",
                            "mk": "Да се обиде да се влезе уште еднаш за да види дали работи",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Fjalëkalimi ndryshohet me ndihmën e të rriturit. Ku gjendet: nëse fjalëkalimi del.",
                    "en": "The password is changed with the help of the adult. Find this: the part about a leaked password.",
                    "mk": "Лозинката се менува со помошта на возрасниот. Каде се наоѓа: делот кога лозинката излезе.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Pse fëmija duhet të ketë fjalëkalim të ndryshëm për çdo llogari?",
                    "en": "Why should the child have a different password for every account?",
                    "mk": "Зошто детето треба да има различна лозинка за секоја сметка?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Sepse kështu fjalëkalimi del më shpejt nga kujtesa",
                            "en": "Because this way the password leaves the memory faster",
                            "mk": "Бидејќи тако лозинката порано се заборавува",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse nëse një fjalëkalim del, ai hap vetëm një llogari",
                            "en": "Because if one password leaks, it opens only one account",
                            "mk": "Бидејќи ако една лозинка излезе, таа отвора само една сметка",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Sepse çdo llogari kërkon emër të ndryshëm",
                            "en": "Because every account asks for a different name",
                            "mk": "Бидејќи секоја сметка бара друго име",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sepse fjalëkalimet e ndryshme dukan më bukur",
                            "en": "Because different passwords look nicer",
                            "mk": "Бидејќи различните лозинки изгледаат поубаво",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Një fjalëkalim i vetëm hap një llogari. Ku gjendet: një fjalëkalim për çdo llogari.",
                    "en": "One password opens one account. Find this: one password for every account.",
                    "mk": "Една лозинка отвора една сметка. Каде се наоѓа: делот за една лозинка за секоја сметка.",
                },
            },
            {
                "type": "true_false",
                "points": 10,
                "prompt": {
                    "sq": "Nëse një faqe thërret hyr, fëmija duhet të shkruajë fjalëkalimin aty.",
                    "en": "If a page calls for log in, the child should type the password there.",
                    "mk": "Ако една страница вели најави, детето треба да ја внесе лозинката таму.",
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
                    "sq": "Fjalëkalimi shkruhet vetëm aty ku kërkohet. Ku gjendet: kur dhe ku shkruhet fjalëkalimi.",
                    "en": "The password is typed only where it is asked for. Find this: when and where the password is typed.",
                    "mk": "Лозинката се внесува само таму каде се бара. Каде се наоѓа: делот кога и каде се внесува лозинката.",
                },
            },
            {
                "type": "multi",
                "points": 10,
                "prompt": {
                    "sq": "Cilat janë shenja të një faqeje të rreme?",
                    "en": "Which of these are signs of a fake page?",
                    "mk": "Кои од овае се знаци на лажна страница?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Gabime në shkronja",
                            "en": "Spelling mistakes",
                            "mk": "Грешки во буквите",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Fjalë që nuk thonë asgjë",
                            "en": "Words that mean nothing",
                            "mk": "Зборови што не значат ништо",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Adresë që nuk është ajo që pritej",
                            "en": "An address that is not the expected one",
                            "mk": "Адреса што не е онаа што се очекуваше",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Një ngjyrë që prindit i pëlqen",
                            "en": "A colour the parent likes",
                            "mk": "Боја што му се допаѓа на родителот",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Shenjat e faqes së rreme janë të qarta. Ku gjendet: kur dhe ku shkruhet fjalëkalimi.",
                    "en": "The signs of a fake page are clear. Find this: when and where the password is typed.",
                    "mk": "Знаците на лажната страница се јасни. Каде се наоѓа: делот кога и каде се внесува лозинката.",
                },
            },
            {
                "type": "single",
                "points": 10,
                "prompt": {
                    "sq": "Si duhet të jetë fjalëkalimi që të jetë i sigurt dhe i mbajtur mend?",
                    "en": "How should the password be to be safe and easy to remember?",
                    "mk": "Како треба да биде лозинката за да биде безбедна и лесна за запаметување?",
                },
                "options": [
                    {
                        "label": {
                            "sq": "Një fjalë e vetme",
                            "en": "One single word",
                            "mk": "Еден збор",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Katër fjalë të pashkakushme",
                            "en": "Four random words",
                            "mk": "Четири случајни зборови",
                        },
                        "correct": True,
                    },
                    {
                        "label": {
                            "sq": "Emri i shkollës dhe viti",
                            "en": "The school name and the year",
                            "mk": "Името на училиштето и годината",
                        },
                        "correct": False,
                    },
                    {
                        "label": {
                            "sq": "Sa më shumë shkronja, aq më sigurt",
                            "en": "The more letters, the safer",
                            "mk": "Колку повеќе букви, толку посигурно",
                        },
                        "correct": False,
                    },
                ],
                "explanation": {
                    "sq": "Katër fjalë të pashkakushme janë më të sigurta se një fjalë e vetme. Ku gjendet: si duhet të jetë fjalëkalimi.",
                    "en": "Four random words are safer than one word. Find this: how a password should be.",
                    "mk": "Четири случајни зборови се посигурни од еден збор. Каде се наоѓа: делот како треба да изгледа лозинката.",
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
            "sq": "Cili është rregulli më i thjeshtë për një llogari të panjohur në internet?",
            "en": "What is the simplest rule for an unknown account online?",
            "mk": "Кој е наједноставниот правило за непозната сметка онлајн?",
        },
        "options": [
            {
                "label": {
                    "sq": "Çdo llogari e panjohur mbetet e panjohur",
                    "en": "Every unknown account stays unknown",
                    "mk": "Секоја непозната сметка останува непозната",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Llogaritë me foto të bukur janë më të sigurta",
                    "en": "Accounts with nice photos are safer",
                    "mk": "Сметките со убави фотографии се посигурни",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Nëse mesazhi përmend emrin e shkollës, llogaria është e sigurt",
                    "en": "If the message mentions the school name, the account is safe",
                    "mk": "Ако пораката го споменува името на училиштето, сметката е безбедна",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Llogari të re hapen vetëm nëse kemi një mik të madh",
                    "en": "New accounts are opened only if we have an older friend",
                    "mk": "Нови сметки се отвораат само ако имаме поголем пријател",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Rregulli i vetëm vlen për çdo llogari. Ku gjendet: një llogari me foto të huaj.",
            "en": "One rule for every account. Find this: the account with a foreign photo.",
            "mk": "Едно правило важи за секоја сметка. Каде се наоѓа: сметката со туѓа фотографија.",
        },
    },
    {
        "type": "multi",
        "points": 10,
        "prompt": {
            "sq": "Cilat nga këto nuk duhet t'i japë fëmija askujt?",
            "en": "Which of these must the child not give to anyone?",
            "mk": "Кои од овае не смее да му ги даде детето на никој?",
        },
        "options": [
            {
                "label": {
                    "sq": "Emrin e plotë",
                    "en": "The full name",
                    "mk": "Целосното име",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Adresën e shtëpisë",
                    "en": "The home address",
                    "mk": "Адресата на куќата",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Fjalëkalimin e llogarisë",
                    "en": "The account password",
                    "mk": "Лозинката на сметката",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Përgjigjen jo, faleminderit",
                    "en": "The answer: no, thank you",
                    "mk": "Одговорот: не, благодарам",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Këto tre nuk ndahen me askënd. Ku gjendet: çfarë nuk bën një fëmijë dhe një fjalëkalim për çdo llogari.",
            "en": "These three are not shared with anyone. Find this: what a child does not do and one password for every account.",
            "mk": "Овие три не се споделуваат со никој. Каде се наоѓа: делот што не прави детето и една лозинка за секоја сметка.",
        },
    },
    {
        "type": "scenario",
        "points": 10,
        "prompt": {
            "sq": "Fëmija ka vendosur të njëjtin fjalëkalim për lojën, për email-in dhe për një faqe ku hyr. Prindin e njofton se dikush i ka thënë fjalëkalimin. Çfarë duhet bërë?",
            "en": "The child used the same password for the game, for the email and for a page where she logs in. The parent is told that someone has said the password. What should be done?",
            "mk": "Детето ја користеше истата лозинка за играта, за имејлот и за страница на која се најавува. Родителот го известува дека некој го изговорил зборот. Што треба да се прави?",
        },
        "scenario_md": {
            "sq": "Fëmija ka përdorur të njëjtin fjalëkalim në tri vende të ndryshme. Dikush në internet e ka thënë fjalëkalimin e saj dhe prindi e merr vesh.",
            "en": "The child used the same password in three different places. Someone online has said her password and the parent finds out.",
            "mk": "Детето ја користеше истата лозинка на три различни места. Некој онлајн го изговорил нејзиниот збор и родителот дознава.",
        },
        "options": [
            {
                "label": {
                    "sq": "Të ndryshojë vetëm fjalëkalimin e lojës",
                    "en": "To change only the password of the game",
                    "mk": "Да се смени само лозинката на играта",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të ndryshohen të gjitha llogaritë me fjalëkalim të ri, sepse fjalëkalimi ishte përdorur kudo",
                    "en": "To change all the accounts with a new password, because the password was used everywhere",
                    "mk": "Да се сменат сите сметки со нова лозинка, бидејќи лозинката била користена секаде",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të mos bëhet asgjë, sepse fjalëkalimi nuk ka rëndësi",
                    "en": "To do nothing, because the password does not matter",
                    "mk": "Да не се прави ништо, бидејќи лозинката не е важна",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të përdoret i njëjti fjalëkalim për të gjitha, por më i gjatë",
                    "en": "To use the same password for everything, but longer",
                    "mk": "Да се користи истата лозинка за сè, но подолга",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Çdo llogari merr fjalëkalim të ndryshëm. Ku gjendet: një fjalëkalim për çdo llogari.",
            "en": "Every account gets a different password. Find this: one password for every account.",
            "mk": "Секоја сметка добива своја лозинка. Каде се наоѓа: делот за една лозинка за секоја сметка.",
        },
    },
    {
        "type": "true_false",
        "points": 10,
        "prompt": {
            "sq": "Emri i plotë i fëmijës duhet përdorur kudo ku faqja e kërkon, edhe nëse nuk i duhet.",
            "en": "The child's full name must be used wherever a page asks for it, even if it is not needed.",
            "mk": "Целосното име на детето треба да се користи секаде каде што го бара страницата, дури и ако не е потребно.",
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
            "sq": "Emri i plotë duhet vetëm aty ku është i nevojshëm. Ku gjendet: ku duhet t'i përdorim emrin e plotë.",
            "en": "The full name is needed only where it is asked for. Find this: where to use the full name.",
            "mk": "Целосното име е потребно само таму каде што се бара. Каде се наоѓа: делот каде да го користиме целосното име.",
        },
    },
    {
        "type": "single",
        "points": 10,
        "prompt": {
            "sq": "Çfarë duhet të bëjë fëmija kur diçka e bën të ndihet pasigurt?",
            "en": "What should the child do when something makes her feel unsafe?",
            "mk": "Што треба да прави детето кога нешто ја насочува небезбедно?",
        },
        "options": [
            {
                "label": {
                    "sq": "Të fshihet dhe të mos thotë asgjë askujt",
                    "en": "To hide and not tell anybody",
                    "mk": "Да се скрие и на никој да не кажува ништо",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të thërretë një të rritur të besuar",
                    "en": "To call a trusted adult",
                    "mk": "Да повика доверлив возрасен",
                },
                "correct": True,
            },
            {
                "label": {
                    "sq": "Të provojë vetë ta zgjidhë problemin",
                    "en": "To try to solve the problem alone",
                    "mk": "Да се обиде сама да го реши проблемот",
                },
                "correct": False,
            },
            {
                "label": {
                    "sq": "Të presë të ketë rastin më vonë",
                    "en": "To wait for a better moment",
                    "mk": "Да почека да се појави подобар момент",
                },
                "correct": False,
            },
        ],
        "explanation": {
            "sq": "Në krizë fëmija thërret një të rritur të besuar. Ku gjendet: ku ndihet në krizë.",
            "en": "In a crisis the child calls a trusted adult. Find this: the part about feeling in danger.",
            "mk": "Во криза детето повикува доверлив возрасен. Каде се наоѓа: делот кога се чувствува небезбедно.",
        },
    },
]
