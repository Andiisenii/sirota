"""Eksami i kursit — i gjeneruar nga tools/make_course_exam.py.

Përmbledhje e listave EXAM të moduleve (20 pyetje).
Mos e edito me dorë.
"""

EXAM = [{'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, cila është shenja më e qartë e mesazhit që mashtron?',
             'en': 'According to this module, what is the clearest sign of a deceptive '
                   'message?',
             'mk': 'Според овој модул, кој е најјасниот знак за порака што мами?'},
  'options': [{'label': {'sq': 'Kërkesa urgjente që duhet përfunduar para se të skadojë një '
                               'ofertë',
                         'en': 'An urgent request that must be finished before an offer '
                               'expires',
                         'mk': 'Итна бара што мора да заврши пред да истече една понуда'},
               'correct': True},
              {'label': {'sq': 'Mesazhi që vjen nga numri i shkollës',
                         'en': 'The message that comes from the school number',
                         'mk': 'Пораката што доаѓа од бројот на училиштето'},
               'correct': False},
              {'label': {'sq': 'Mesazhi i gjatë me shumë detaje',
                         'en': 'A long message with many details',
                         'mk': 'Долга порака со многу детали'},
               'correct': False},
              {'label': {'sq': 'Mesazhi që përmend emrin e një miku',
                         'en': 'The message that mentions the name of a friend',
                         'mk': 'Пораката што го споменува името на пријател'},
               'correct': False}],
  'explanation': {'sq': 'Urgjenca dhe lidhja e panjohur janë shenja. Ku gjendet: mesazhet që '
                        'mashtrojnë, shenjat që duhen njohur.',
                  'en': 'Urgency and an unknown link are signs. Find this: messages that '
                        'pretend, the signs you should recognise.',
                  'mk': 'Итноста и непознатиот линк се знаци. Каде се наоѓа: пораки што се '
                        'претвораат, знаците што треба да се препознаат.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Çfarë duhet bërë kur një mesazh të bën të ndiheshmë me nder të lartë?',
             'en': 'What should you do when a message makes you feel highly honoured?',
             'mk': 'Што треба да се прави кога пораката те прави да се почувствуваш многу '
                   'почесено?'},
  'options': [{'label': {'sq': 'Të mos ia japësh numrin ose ndonjë informacion tjetër',
                         'en': 'To not give the number or any other information',
                         'mk': 'Да не му дадеш број или каква било друга информација'},
               'correct': True},
              {'label': {'sq': 'Të kontrollosh kush është pas logos ose emrit',
                         'en': 'To check who is behind the logo or the name',
                         'mk': 'Да провериш кој е зад логото или името'},
               'correct': True},
              {'label': {'sq': 'Të mos klikosh lidhjen me nxitje',
                         'en': 'To not click the link that pushes you',
                         'mk': 'Да не кликнеш линкот што те натоварува'},
               'correct': True},
              {'label': {'sq': 'Të përgjigjesh me të njëjtin ton',
                         'en': 'To reply in the same tone',
                         'mk': 'Да одговориш со истиот тон'},
               'correct': False}],
  'explanation': {'sq': 'Pa dhënie, me kontroll dhe pa klikim. Ku gjendet: mesazhet që '
                        'mashtrojnë, kur ndihesh i nderuar.',
                  'en': 'No giving, with checking and no clicking. Find this: messages that '
                        'pretend, when you feel flattered.',
                  'mk': 'Без давање, со проверка и без клик. Каде се наоѓа: пораки што се '
                        'претвораат, кога се почувствуваш почесено.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': "Sara merr mesazh që i thotë se do t'i japë një çmim nëse i dërgon një "
                   'numër telefoni. Ajo ka frikë dhe nuk e di çfarë të bëjë. Çfarë duhet bërë?',
             'en': 'Sara receives a message offering her a discount if she sends a phone '
                   'number. She is afraid and does not know what to do. What should be done?',
             'mk': 'Сара добива порака што ѝ нуди попуст ако испрати број на телефон. Таа се '
                   'плаши и не зна што да прави. Што треба да се прави?'},
  'scenario_md': {'sq': 'Mesazhi thotë se oferta vlen vetëm sot dhe kërkon numrin e telefonit '
                        'të prindit.',
                  'en': 'The message says the offer is valid only today and asks for the '
                        "parent's phone number.",
                  'mk': 'Пораката вели дека понудата важи само денес и го бара телефонскиот '
                        'број на родителот.'},
  'options': [{'label': {'sq': 'Të dërgojë numrin e prindit, sepse oferta do të zhduket',
                         'en': "To send the parent's number, because the offer will disappear",
                         'mk': 'Да го испрати бројот на родителот, бидејќи понудата ќе '
                               'исчезне'},
               'correct': False},
              {'label': {'sq': 'Të mos përgjigjë, të ruajë bërjen dhe ta tregojë prindit ose '
                               'mësuesit',
                         'en': 'To not reply, to keep the record and to show it to a parent or '
                               'the teacher',
                         'mk': 'Да не одговори, да ја зачува пораката и да ја покаже на '
                               'родителот или на наставникот'},
               'correct': True},
              {'label': {'sq': 'Të bllokojë numrin dhe të mos i thotë askujt',
                         'en': 'To block the number and not tell anyone',
                         'mk': 'Да го блокира бројот и да не му каже на никој'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë ndihmë nga një mik para se të vendosë',
                         'en': 'To ask a friend for help before deciding',
                         'mk': 'Да побара помош од пријател пред да одлучи'},
               'correct': False}],
  'explanation': {'sq': 'Frika nuk të bën të vogël. Ku gjendet: kur ndihem i frikësuar, çfarë '
                        'bën konkretisht.',
                  'en': 'Fear does not make you small. Find this: when a message scares me, '
                        'what to do concretely.',
                  'mk': 'Страхот не те прави мал. Каде се наоѓа: кога ме плаши порака, што '
                        'треба конкретно да се прави.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Bllokimi i mesazhit është masa e vetme e nevojshme për të qenë i sigurt.',
             'en': 'Blocking the message is the only measure needed in order to stay safe.',
             'mk': 'Блокирањето на пораката е единствената мерка што е потребна за '
                   'безбедност.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Bllokimi nuk e mbyll problemin. Ku gjendet: kur ndihem i frikësuar, '
                        'bllokimi nuk është zgjidhja e vetme.',
                  'en': 'Blocking does not close the problem. Find this: when a message scares '
                        'me, blocking is not the only solution.',
                  'mk': 'Блокирањето не го затвора проблемот. Каде се наоѓа: кога ме плаши '
                        'порака, блокирањето не е единственото решение.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Pse ndihmon kur raporton një mesazh mashtrues?',
             'en': 'Why does it help when you report a deceptive message?',
             'mk': 'Зошто помага пријавувањето на измамничка порака?'},
  'options': [{'label': {'sq': 'Sepse mesazhi zhvillohet dhe nuk kthehet më',
                         'en': 'Because the message disappears and does not come back',
                         'mk': 'Бидејќи пораката исчезнува и повеќе не се враќа'},
               'correct': False},
              {'label': {'sq': 'Sepse i ndalon të njëjtit mashtrim të arrijë te nxënës të '
                               'tjerë',
                         'en': 'Because it stops the same trick from reaching other students',
                         'mk': 'Бидејќи го спречува истиот трик да стигне до другите ученици'},
               'correct': True},
              {'label': {'sq': 'Sepse administratori i platformës e falon nxënësin',
                         'en': 'Because the platform administrator forgives the student',
                         'mk': 'Бидејќи администраторот на платформата го простува ученикот'},
               'correct': False},
              {'label': {'sq': 'Sepse prindët ia shpërblenjnë nxënësit',
                         'en': 'Because the parents reward the student',
                         'mk': 'Бидејќи родителите го наградуваат ученикот'},
               'correct': False}],
  'explanation': {'sq': 'Raportimi e ndalon vargun e teknikave. Ku gjendet: si ta raportoj '
                        'mesazhin, pse ndihmon edhe të tjerët.',
                  'en': 'Reporting stops the chain of tricks. Find this: how I report the '
                        'message, why it helps other people too.',
                  'mk': 'Пријавувањето го запира ланецот на трикови. Каде се наоѓа: како да го '
                        'пријавам пораката, зошто помага и на другите.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, çfarë e bën Wi-Fi-ja publike më të ndryshme nga ajo e '
                   'shtëpisë?',
             'en': 'According to this module, what makes public Wi-Fi different from home '
                   'Wi-Fi?',
             'mk': 'Според овој модул, што го прави јавниот Wi-Fi различен од домашниот?'},
  'scenario_md': {'sq': 'Familja ndërron mes një telefoni të vjetër dhe një telefoni të ri. '
                        'Gjithçka duhet të shkojë në të njëjtin llogari.',
                  'en': 'The family switches between an old phone and a new phone. Everything '
                        'has to go to the same account.',
                  'mk': 'Семејството се менува ме стариот и новиот телефон. Сè треба да оди во '
                        'истата сметка.'},
  'options': [{'label': {'sq': 'Në rrjetin publik mund të keti pajisje të tjera që mund të '
                               'shohin çfarë po dërgon',
                         'en': 'On a public network there may be other devices that could see '
                               'what you send',
                         'mk': 'На јавна мрежа може да има други уреди што можат да го видат '
                               'тоа што го испраќаш'},
               'correct': True},
              {'label': {'sq': 'Rrjeti publik është më i ngadaltë se ai i shtëpisë',
                         'en': 'The public network is slower than the home one',
                         'mk': 'Јавната мрежа е потивка од домашната'},
               'correct': False},
              {'label': {'sq': 'Rrjeti publik nuk kërkon asnjë fjalëkalim, ndaj është krejt i '
                               'hapur',
                         'en': 'The public network needs no password at all, so it is '
                               'completely open',
                         'mk': 'Јавната мрежа не бара никаква лозинка, па е целосно отворена'},
               'correct': False},
              {'label': {'sq': 'Në rrjetin publik telefoni merr më shumë bateri',
                         'en': 'On a public network the phone gets more battery',
                         'mk': 'На јавна мрежа телефонот добива повеќе батерија'},
               'correct': False}],
  'explanation': {'sq': 'Në rrjetin publik ka pajisje të panjohura. Ku gjendet: të gjithë janë '
                        'në të njëjtin rrjet.',
                  'en': 'A public network holds unknown devices. Find this: everyone is on the '
                        'same network.',
                  'mk': 'Во јавната мрежа има непознати уреди. Каде се наоѓа: делот за истата '
                        'мрежа.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat masa mbrojnë të dhënat kur përdorni një rrjet publik?',
             'en': 'Which measures protect your data when you use a public network?',
             'mk': 'Кои мерки ги заштитуваат податоците кога користите јавна мрежа?'},
  'scenario_md': {'sq': 'Një 12-vjeçar ka një takim në qendër tregtare me shokun dhe duhet të '
                        'lidhet me internet gjatë takimit.',
                  'en': 'A 12-year-old has a meeting in a shopping centre with a friend and '
                        'needs to connect to the internet during it.',
                  'mk': 'Едно 12-годишно дете има состанок во трговски центар со пријателот и '
                        'треба да се поврзе на интернет за време на состанокот.'},
  'options': [{'label': {'sq': 'Të mos hyjë në bankë ose email në rrjetin publik',
                         'en': 'To not sign in to the bank or email on the public network',
                         'mk': 'Да не се најавува во банката или на е-поштата на јавната '
                               'мрежа'},
               'correct': True},
              {'label': {'sq': 'Të përdorë VPN-in si tunel i sigurt kur duhet të dërgohet '
                               'diçka',
                         'en': 'To use the VPN as a secure tunnel when something has to be '
                               'sent',
                         'mk': 'Да го користи VPN-от како безбеден тунел кога треба да се '
                               'испрати нешто'},
               'correct': True},
              {'label': {'sq': 'Të kontrollojë lejet e aplikacioneve dhe të mos japë '
                               'vendndodhje pa nevojë',
                         'en': 'To check app permissions and not give location without a '
                               'reason',
                         'mk': 'Да ги провери дозволите на апликациите и да не дава локација '
                               'без причина'},
               'correct': True},
              {'label': {'sq': 'Të japë fjalëkalimin e Wi-Fi-të një ndajtësi që ta ndihmojë',
                         'en': 'To give the Wi-Fi password to a stranger to help him',
                         'mk': 'Да ја даде лозинката на Wi-Fi на непознат за да му помогне'},
               'correct': False}],
  'explanation': {'sq': 'Pa fjalëkalim, me tunel të sigurt dhe me kontroll të lejeve. Ku '
                        'gjendet: tuneli i sigurt.',
                  'en': 'No password, with a secure tunnel and by checking permissions. Find '
                        'this: the secure tunnel section.',
                  'mk': 'Без лозинка, со безбеден тунел и со проверка на дозволите. Каде се '
                        'наоѓа: делот за безбедниот тунел.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Sara blen një telefon të përdorur për lojëra. Në ekranin e parë shfaqen '
                   'foto të një personi tjetër dhe një llogari e hapur. Çfarë duhet bërë?',
             'en': 'Sara buys a second-hand phone for games. On the first screen there are '
                   'photos of another person and an account already open. What should be done?',
             'mk': 'Сара купува употребен телефон за игри. На првиот екран се појавуваат '
                   'фотографии на друг човек и сметка што е отворена. Што треба да се прави?'},
  'scenario_md': {'sq': 'Telefoni ka ardhur nga një person që Sara nuk e njeh. Ajo duhet ta '
                        'luajë një lojë për shkollën nesër.',
                  'en': 'The phone came from a person Sara does not know. She needs it to play '
                        'a game for school tomorrow.',
                  'mk': 'Телефонот доаѓа од човек што Сара не го зна. Тае му треба за игра за '
                        'училиштето утре.'},
  'options': [{'label': {'sq': 'Të fshijë fotot dhe të vazhdojë lojërat, sepse nuk janë të '
                               'sajat',
                         'en': 'To delete the photos and go on with the games, because they '
                               'are not hers',
                         'mk': 'Да ги избрише фотографиите и да продолжи со игрите, бидејќи не '
                               'се негови'},
               'correct': False},
              {'label': {'sq': "Të ndalojë, t'i tregojë prindit dhe të kërkojë kontroll të "
                               'plotë të pajisjes para se ta përdorë',
                         'en': 'To stop, show the parent and ask for a full check of the '
                               'device before using it',
                         'mk': 'Да застане, да му ја покаже на родителот и да побара целосна '
                               'проверка на уредот пред да го користи'},
               'correct': True},
              {'label': {'sq': 'Të krijojë llogari të re dhe të harrojë llogarinë e hapur',
                         'en': 'To create a new account and forget about the open one',
                         'mk': 'Да создаде нова сметка и да ја заборави отворената'},
               'correct': False},
              {'label': {'sq': "T'i japë telefonin shokut që ta provojë një orë",
                         'en': 'To lend the phone to a friend to try for an hour',
                         'mk': 'Да му го даде телефонот на пријателот да го пробе еден час'},
               'correct': False}],
  'explanation': {'sq': 'Telefoni i përdorur duhet kontrolluar para përdorimit. Ku gjendet: '
                        'telefoni i përdorur ka historik të huaj.',
                  'en': 'A second-hand phone must be checked before use. Find this: the '
                        'second-hand phone section.',
                  'mk': 'Употребениот телефон мора да се провери пред употреба. Каде се наоѓа: '
                        'делот за употребениот телефон.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Një kopje e rezervë e ruajtur vetëm në telefon është e mjaftueshme, sepse '
                   'telefoni nuk prishet kurrë.',
             'en': 'A backup kept only on the phone is enough, because the phone never breaks.',
             'mk': 'Резервна копија што се чува само на телефонот е доволна, бидејќи телефонот '
                   'никогаш не се крши.'},
  'scenario_md': {'sq': 'Familia ka vendosur gjithçka brenda një dosjeje të vetme në telefon '
                        'dhe mendon se ka mbuluar çdo gjë.',
                  'en': 'The family has put everything in one single folder on the phone and '
                        'thinks it has covered everything.',
                  'mk': 'Семејството ги ставило сè во една единствена папка на телефонот и '
                        'мисли дека покрило сè.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Kopja duhet të jetë jashtë telefonit. Ku gjendet: ku duhet të jetë.',
                  'en': 'The copy has to be outside the phone. Find this: where it should be.',
                  'mk': 'Копијата мора да биде надвор од телефонот. Каде се наоѓа: делот каде '
                        'треба да биде.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Pse është e rëndësishme të dalësh vetë me kodin e ekranit?',
             'en': 'Why is it important to unlock the phone with your own screen code?',
             'mk': 'Зошто е важно да се отклучуваш со својот код за екран?'},
  'scenario_md': {'sq': 'Telefoni i fëmijës qëndron në një tavolinë të kafesë dhe askush prej '
                        'familjes nuk është pranë.',
                  'en': "The child's phone is lying on a cafe table and nobody from the family "
                        'is nearby.',
                  'mk': 'Телефонот на детето лежи на маса во кафене и никој од семејството не '
                        'е блиску.'},
  'options': [{'label': {'sq': 'Sepse kodi e bën telefonin më të ngadaltë',
                         'en': 'Because the code makes the phone slower',
                         'mk': 'Бидејќи кодот го прави телефонот потивок'},
               'correct': False},
              {'label': {'sq': 'Sepse pa të askush nuk mund të hapë mesazhet, fotot dhe '
                               'llogaritë e tua',
                         'en': 'Because without it nobody can open your messages, photos and '
                               'accounts',
                         'mk': 'Бидејќи без него никој не може да ги отвори твоите пораки, '
                               'фотографии и сметки'},
               'correct': True},
              {'label': {'sq': 'Sepse kodi fshin vetë të dhënat e vjetra',
                         'en': 'Because the code deletes the old data by itself',
                         'mk': 'Бидејќи кодот сам ги брише старите податоци'},
               'correct': False},
              {'label': {'sq': 'Sepse kodi ndryshon automatikisht fjalëkalimin e rrjetit',
                         'en': 'Because the code changes the network password automatically',
                         'mk': 'Бидејќи кодот автоматски ја менува лозинката на мрежата'},
               'correct': False}],
  'explanation': {'sq': 'Kodi i ekranit mbron mesazhet, fotot dhe llogaritë. Ku gjendet: kodi '
                        'i ekranit është çelësi yt.',
                  'en': 'The screen code protects messages, photos and accounts. Find this: '
                        'the screen code is your key.',
                  'mk': 'Кодот за екран ги штити пораките, фотографиите и сметките. Каде се '
                        'наоѓа: делот за кодот за екран.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, privatësia është në thelb:',
             'en': 'According to this module, privacy is essentially:',
             'mk': 'Според овој модул, приватноста суштински е:'},
  'scenario_md': {'sq': 'Fëmija 13 vjeç ka disa aplikacione të instaluara dhe nuk e ka parë '
                        'asnjë leje të vendndodhjes.',
                  'en': 'A 13-year-old has several apps installed and has not looked at any '
                        'location permission.',
                  'mk': 'Детето на 13 години има неколку инсталирани апликации и не ги '
                        'проверило дозволите за локација.'},
  'options': [{'label': {'sq': 'Të mos përdorësh asnjë pajisje online',
                         'en': 'To not use any device online',
                         'mk': 'Да не се користи ниту еден уред онлајн'},
               'correct': False},
              {'label': {'sq': 'Të kontrollosh cilat leje dhe çfarë informacioni ndahet, dhe '
                               "t'i heqësh ato që s'janë të duhshme",
                         'en': 'To check which permissions are given and what information is '
                               'shared, and remove what is not needed',
                         'mk': 'Да провери кои дозволи се дадени и какви информации се '
                               'споделуваат, и да ги отстрани оние што не се потребни'},
               'correct': True},
              {'label': {'sq': 'Të fshish çdo gjurmë në fund të çdo dite',
                         'en': 'To delete every trace at the end of each day',
                         'mk': 'Да се брише секој траг на крајот на секој ден'},
               'correct': False},
              {'label': {'sq': 'Të mos kërkosh kurrë më në internet',
                         'en': 'To never search online again',
                         'mk': 'Да не се бара повеќе никогаш на интернет'},
               'correct': False}],
  'explanation': {'sq': 'Privatësia është kontroll i vendimeve. Ku gjendet: privatësia si '
                        'mjekësi.',
                  'en': 'Privacy is about controlling decisions. Find this: privacy as '
                        'medicine.',
                  'mk': 'Приватноста е контрола на одлуките. Каде се наоѓа: делот за '
                        'приватноста како лек.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat nga këto janë mbrojtje kryesore të identitetit dhe privatësisë '
                   'online?',
             'en': 'Which of these are key protections for online identity and privacy?',
             'mk': 'Кои од овае се главни заштити на идентитетот и приватноста онлајн?'},
  'scenario_md': {'sq': 'Një nxënëse 14 vjeç po rregullon llogarinë e saj pasi ndryshoi '
                        'pajisjen.',
                  'en': 'A 14-year-old student is setting up her account after changing her '
                        'device.',
                  'mk': 'Ученичка на 14 години ја наредува сметката откако го сменила уредот.'},
  'options': [{'label': {'sq': 'Verifikimi në dy hapa',
                         'en': 'Two-step verification',
                         'mk': 'Двостепената проверка'},
               'correct': True},
              {'label': {'sq': 'Një pajisje e besuar për të marrë kodet',
                         'en': 'One trusted device to receive codes',
                         'mk': 'Еден доверлив уред за примање кодови'},
               'correct': True},
              {'label': {'sq': 'Kontrolli i lejeve të vendndodhjes dhe të mikrofonit',
                         'en': 'Control of location and microphone permissions',
                         'mk': 'Контрола на дозволите за локација и микрофон'},
               'correct': True},
              {'label': {'sq': 'Ndërrimi i emrit të llogarisë çdo javë',
                         'en': 'Changing the account name every week',
                         'mk': 'Менување на името на сметката секоја недела'},
               'correct': False}],
  'explanation': {'sq': 'Dy hapa, pajisje e besuar dhe kontroll i lejeve. Ku gjendet: '
                        'kontrolli i identitetit.',
                  'en': 'Two steps, a trusted device and permission control. Find this: the '
                        'identity control part.',
                  'mk': 'Два чека, доверлив уред и контрола на дозволите. Каде се наоѓа: делот '
                        'за контролата на идентитетот.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Një mik që fëmija e njeh vetëm online i dërgon mesazh: më jep fjalëkalimin '
                   'tënd se dua të kontrolloj nëse llogaria jote është e sigurt. Çfarë duhet '
                   'bërë?',
             'en': 'A friend the child only knows online sends a message: give me your '
                   'password, I want to check that your account is safe. What should be done?',
             'mk': 'Пријател што детето го зна само онлајн испраќа порака: дај ми ја '
                   'лозинката, сакам да проверам дали твојата сметка е безбедна. Што треба да '
                   'се прави?'},
  'scenario_md': {'sq': 'Mesazhi vjen në një aplikacion ku fëmija ka vetëm një mik online. Ai '
                        'i kërkon fjalëkalimin dhe kodin që i vjen në telefon.',
                  'en': 'The message arrives in an app where the child has only one online '
                        'friend. He asks for the password and for the code that arrives on the '
                        'phone.',
                  'mk': 'Пораката пристига во апликација каде што детето има само еден онлајн '
                        'пријател. Тој бара лозинка и кодот што доаѓа на телефонот.'},
  'options': [{'label': {'sq': "T'i jepet fjalëkalimi, sepse është mik dhe duket e sigurt",
                         'en': 'To give the password, because he is a friend and seems '
                               'trustworthy',
                         'mk': 'Да му се даде лозинката, бидејќи е пријател и изгледа '
                               'доверлив'},
               'correct': False},
              {'label': {'sq': 'Të mos jepet asnjë fjalëkalim ose kod, të verifikohet me një '
                               "kanal tjetër dhe t'i thuhet një rritur i besuar",
                         'en': 'To give no password or code, to verify through another channel '
                               'and to tell a trusted adult',
                         'mk': 'Да не се даде никаква лозинка или код, да се провери преку '
                               'друг канал и да се каже на доверлив возрасен'},
               'correct': True},
              {'label': {'sq': "Të ndryshohet fjalëkalimi dhe t'i dërgohet me mesazh "
                               'fjalëkalimi i ri',
                         'en': 'To change the password and send the new one by message',
                         'mk': 'Да се смени лозинката и да му се прати новата по порака'},
               'correct': False},
              {'label': {'sq': 'Të fshihet mesazhi për të mos e shqetësuar askënd',
                         'en': 'To hide the message so nobody gets worried',
                         'mk': 'Да се скрие пораката за да не се загрижи никој'},
               'correct': False}],
  'explanation': {'sq': 'Asnjë fjalëkalim, verifikim tjetër kanal, një rritur i besuar. Ku '
                        'gjendet: kontrolli i identitetit.',
                  'en': 'No password, another channel, a trusted adult. Find this: the '
                        'identity control part.',
                  'mk': 'Без лозинка, друг канал, доверлив возрасен. Каде се наоѓа: делот за '
                        'контролата на идентитетот.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Fjalët e para të një fëmijë që kërkon ndihmë duhet të jenë të plotë dhe të '
                   'përshtatshme.',
             'en': 'The first words of a child asking for help have to be complete and well '
                   'phrased.',
             'mk': 'Првите зборови на детето што бара помош мора да бидат комплетни и добро '
                   'напишани.'},
  'scenario_md': {'sq': 'Fëmija nuk gjen fjalë të mira për të filluar dhe thotë vetëm se nuk e '
                        'di se çfarë të bëjë.',
                  'en': 'The child cannot find the right words to start and says only that she '
                        'does not know what to do.',
                  'mk': 'Детето не може да најде вистински зборови за да започне и вели само '
                        'дека не знае што да направи.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Jam i shqetësuar mjafton për të filluar. Ku gjendet: si thua se të '
                        'duhet ndihmë.',
                  'en': 'I am worried is enough to start. Find this: how you say you need '
                        'help.',
                  'mk': 'Се загрижен сум е доволно за почеток. Каде се наоѓа: делот како се '
                        'кажува дека ти треба помош.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, çfarë duhet bërë pas një raportimi nga një fëmijë?',
             'en': 'According to this module, what should happen after a child reports '
                   'something?',
             'mk': 'Според овој модул, што треба да се случи по пријавата на детето?'},
  'scenario_md': {'sq': 'Fëmija ka raportuar te prindi për një mesazh që i kërkonte të '
                        'ndihmonte në një situatë të vështirë.',
                  'en': 'The child has reported to the parent about a message that asked for '
                        'help in a difficult situation.',
                  'mk': 'Детето пријавило кај родителот за порака што барала помош во тешка '
                        'ситуација.'},
  'options': [{'label': {'sq': 'Asgjë më shumë; raportimi mbyll çështjen',
                         'en': 'Nothing more; the report closes the matter',
                         'mk': 'Ништо повеќе; пријавата ја затвора прашањето'},
               'correct': False},
              {'label': {'sq': 'Të kontrollohet çfarë ndodhi dhe të vendoset çfarë të '
                               'ndërmerret, me të drejtat e fëmijës të ruajtura',
                         'en': "To check what happened and decide what to do, with the child's "
                               'rights kept',
                         'mk': 'Да се провери што се случило и да се одлучи што да се преземе, '
                               'со правата на детето зачувани'},
               'correct': True},
              {'label': {'sq': 'Të pritet vetëm, sepse askush nuk ndryshon asgjë',
                         'en': 'To only wait, because nobody changes anything',
                         'mk': 'Само да се чека, бидејќи никој не менува ништо'},
               'correct': False},
              {'label': {'sq': 'Të ndryshojnë rregullat e llogarisë pa pyetur fëmijën',
                         'en': 'To change the rules of the account without asking the child',
                         'mk': 'Да се сменат правилата на сметката без да се праша детето'},
               'correct': False}],
  'explanation': {'sq': 'Diçka ndodh gjithmonë dhe të drejtat mbeten. Ku gjendet: çfarë ndodh '
                        'pas raportimit.',
                  'en': 'Something always happens and the rights stay. Find this: what happens '
                        'after you report.',
                  'mk': 'Секогаш нешто се случува и правата остануваат. Каде се наоѓа: делот '
                        'што се случува по пријавата.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, çfarë do të thotë se një llogari është private?',
             'en': 'According to this module, what does it mean when an account is private?',
             'mk': 'Според овој модул, што значи кога сметката е приватна?'},
  'options': [{'label': {'sq': 'Se disa gjëra, si emri i profilit dhe reagimet, mbeten të '
                               'dukshme',
                         'en': 'That some things, such as the profile name and reactions, stay '
                               'visible',
                         'mk': 'Дека некои работи, како името на профилот и реакциите, '
                               'остануваат видливи'},
               'correct': True},
              {'label': {'sq': 'Se asnjë njeri nuk mund ta shohë profilin',
                         'en': 'That nobody can see the profile',
                         'mk': 'Дека никој не може да го види профилот'},
               'correct': False},
              {'label': {'sq': 'Se postet fshihen vetë pas një muaji',
                         'en': 'That posts disappear on their own after a month',
                         'mk': 'Дека објавите исчезнуваат сами по месец'},
               'correct': False},
              {'label': {'sq': 'Se vetëm administratorët e platformës mund ta shohin',
                         'en': 'That only the platform administrators can see it',
                         'mk': 'Дека само администраторите на платформата можат да го видат'},
               'correct': False}],
  'explanation': {'sq': 'Privata nuk mbulon emrin, kontaktet dhe reagimet. Ku gjendet: '
                        'privatja nuk bën gjithçka të padukshme.',
                  'en': 'Private does not cover the name, the contacts and the reactions. Find '
                        'this: a private account is not invisible.',
                  'mk': 'Приватноста не го покрива името, контактите и реакциите. Каде се '
                        'наоѓа: делот приватноста не прави сè невидливо.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat nga këto janë pjesë e reputacionit tënd dixhital?',
             'en': 'Which of these are part of your digital reputation?',
             'mk': 'Кои од овае се дел од твојата дигитална репутација?'},
  'options': [{'label': {'sq': 'Fotot dhe biografia në profil',
                         'en': 'The photos and the bio in the profile',
                         'mk': 'Фотографиите и биографијата во профилот'},
               'correct': True},
              {'label': {'sq': 'Postet e vjetra që mbeten të dukshme',
                         'en': 'The old posts that stay visible',
                         'mk': 'Старите објави што остануваат видливи'},
               'correct': True},
              {'label': {'sq': 'Përgjigjja që jep në një grup',
                         'en': 'The answer you give in a group',
                         'mk': 'Одговорот што го даваш во една група'},
               'correct': True},
              {'label': {'sq': 'Numri i gjirove të llogarisë',
                         'en': 'The number of account pins',
                         'mk': 'Бројот на забодени објави на сметката'},
               'correct': False}],
  'explanation': {'sq': 'Fotot, biografia, postet e vjetra dhe përgjigjjet në grupe formojnë '
                        'reputacionin. Ku gjendet: çfarë mendojnë të tjerët kur të shohin.',
                  'en': 'Photos, the bio, old posts and answers in groups shape a reputation. '
                        'Find this: what other people think when they see you.',
                  'mk': 'Фотографиите, биографијата, старите објави и одговорите во групи ја '
                        'градат репутацијата. Каде се наоѓа: делот што мислат другите кога те '
                        'гледаат.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Një nxënëse 14 vjeç zbulon se një fotografi e ekranit me një post të saj '
                   'është dërguar në një grup tjetër. Posti kishte ironi që në klasë dukej si '
                   'shaka. Çfarë veprimi është më i përshtatshëm?',
             'en': 'A 14-year-old student discovers that a screenshot of one of her posts has '
                   'been sent to another group. The post used irony that looked like a joke in '
                   'class. Which action fits best?',
             'mk': 'Ученичка на 14 години открива дека фотографија од екран со една нејзина '
                   'објава е испратена во друга група. Објавата имаше иронија што во клас '
                   'изгледаше како шега. Која постапка е најсоодветна?'},
  'scenario_md': {'sq': 'Fotografia e ekranit u dërgua në një grup që përfshin nxënës të rinj '
                        'dhe një përfaqësues të shkollës. Posti kishte qenë i publik në '
                        'rrjetin e shkollës.',
                  'en': 'The screenshot was sent to a group that includes younger students and '
                        'a school representative. The post had been public on the school '
                        'network.',
                  'mk': 'Фотографијата од екран беше испратена во група во која се вклучени '
                        'помлади ученици и претставник од училиштето. Објавата била јавна на '
                        'мрежата на училиштето.'},
  'options': [{'label': {'sq': 'Të njohë me prindin ose mësuesin, të kërkojë ndihmë dhe të '
                               'kërkojë heqjen e përmbajtjes',
                         'en': 'To talk to a parent or teacher, ask for help, and request the '
                               'removal of the content',
                         'mk': 'Да зборува со родител или наставник, да побара помош и да '
                               'побара отстранување на содржината'},
               'correct': True},
              {'label': {'sq': 'Të shkruajë një post tjetër për të shpjeguar vetveten',
                         'en': 'To write another post explaining herself',
                         'mk': 'Да напише друга објава за да се објасни'},
               'correct': False},
              {'label': {'sq': 'Të fshijë foton nga telefoni i saj dhe të mos merrë më '
                               'parasysh',
                         'en': 'To delete the photo from her own phone and not think about it '
                               'any more',
                         'mk': 'Да ја избрише фотографијата од својот телефон и да не мисли '
                               'повеќе за неа'},
               'correct': False},
              {'label': {'sq': "Të kërkojë që të gjithë anëtarët e grupit të shkruajnë se s'e "
                               'kanë parë',
                         'en': 'To ask all the members of the group to write that they have '
                               'not seen it',
                         'mk': 'Да побара сите членови на групата да напишат дека не го '
                               'виделе'},
               'correct': False}],
  'explanation': {'sq': 'Sinqeriteti dhe përgjegjësia e fjalës kërkojnë ndihmë dhe veprim. Ku '
                        'gjendet: identiteti i qëndrueshëm.',
                  'en': 'Honesty and the responsibility of the word call for help and action. '
                        'Find this: a steady identity.',
                  'mk': 'Искреноста и одговорноста на зборот бараат помош и дејствување. Каде '
                        'се наоѓа: делот трајниот идентитет.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Moderimi i platformës heq postet që shkelojnë rregullat, por nuk e zgjidh '
                   'çdo problem dhe nuk vepron menjëherë.',
             'en': 'Platform moderation removes posts that break the rules, but it does not '
                   'solve every problem and does not act at once.',
             'mk': 'Модерирањето на платформата ги отстранува објавите што ги прекршуваат '
                   'правилата, но не решава секој проблем и не дејствува веднаш.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': True},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': False}],
  'explanation': {'sq': 'Kontrolli i administratorëve është i kufizuar. Ku gjendet: posti i '
                        'shpejtë dhe moderimi i platformës.',
                  'en': 'The check by administrators has limits. Find this: the quick post and '
                        'platform moderation.',
                  'mk': 'Контролата на администраторите е ограничена. Каде се наоѓа: делот '
                        'брзата објава и модерирањето на платформата.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, çfarë do të thotë të ndërtosh një identitet të '
                   'qëndrueshëm?',
             'en': 'According to this module, what does it mean to build a steady identity?',
             'mk': 'Според овој модул, што значи да изградиш траен идентитет?'},
  'options': [{'label': {'sq': "Të shkruash vetëm gjëra që do t'i thuash me zë",
                         'en': 'To write only things you would say out loud',
                         'mk': 'Да пишуваш само работи што би ги рекол наглас'},
               'correct': True},
              {'label': {'sq': 'Të mos postosh kurrë më',
                         'en': 'To never post any more',
                         'mk': 'Да не објавуваш никогаш повеќе'},
               'correct': False},
              {'label': {'sq': 'Të shkruash gjithmonë gjëra të mira për imaz',
                         'en': 'To always write nice things for the sake of the image',
                         'mk': 'Да пишуваш секогаш убати работи заради имиџот'},
               'correct': False},
              {'label': {'sq': 'Të fshijë çdo post të vjetër nga profili',
                         'en': 'To delete every old post from the profile',
                         'mk': 'Да ги избришеш сите стари објави од профилот'},
               'correct': False}],
  'explanation': {'sq': 'Qëndrueshmëria vjen nga përputhja e shkruarjes me zë. Ku gjendet: '
                        'identiteti i qëndrueshëm.',
                  'en': 'Steadiness comes from matching what you write with what you would '
                        'say. Find this: a steady identity.',
                  'mk': 'Трајноста доаѓа од совпаѓањето на пишувањето со зборот. Каде се '
                        'наоѓа: делот трајниот идентитет.'}}]
