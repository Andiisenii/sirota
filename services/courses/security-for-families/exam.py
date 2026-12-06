"""Eksami i kursit — i gjeneruar nga tools/make_course_exam.py.

Përmbledhje e listave EXAM të moduleve (20 pyetje).
Mos e edito me dorë.
"""

EXAM = [{'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, kontrolli prindëror përfshin kryesisht:',
             'en': 'According to this module, parental control mainly includes:',
             'mk': 'Според овој модул, родителската контрола главно вклучува:'},
  'scenario_md': {'sq': 'Familja vendos të krijojë një llogari për fëmijën në tablet dhe të '
                        'caktojë orar përdorimi në pajisje.',
                  'en': 'The family decides to create a child account on the tablet and to set '
                        'a usage time on the device.',
                  'mk': 'Семејството решава да создаде детска сметка на таблетот и да постави '
                        'временско ограничување на уредот.'},
  'options': [{'label': {'sq': 'Filtrim të përmbajtjes së papërshtatshme, kufi orari dhe '
                               'llogari fëmijëre me të drejta të kufizuara',
                         'en': 'Filtering unsuitable content, a time limit and a child account '
                               'with limited rights',
                         'mk': 'Филтрирање на несоодветна содржина, временско ограничување и '
                               'детска сметка со ограничени права'},
               'correct': True},
              {'label': {'sq': 'Lexim të rregullt të çdo mesazhi privat të fëmijës',
                         'en': 'Regular reading of every private message of the child',
                         'mk': 'Редовно читање на секоја приватна порака на детето'},
               'correct': False},
              {'label': {'sq': 'Bllokim të plotë të internetit në shtëpi',
                         'en': 'A complete block of the internet at home',
                         'mk': 'Целосна блокада на интернетот дома'},
               'correct': False},
              {'label': {'sq': 'Ndërrimin e fjalëkalimit të fëmijës çdo muaj',
                         'en': "Changing the child's password every month",
                         'mk': 'Менување на лозинката на детето секој месец'},
               'correct': False}],
  'explanation': {'sq': 'Tre masa praktike, jo spiunim. Ku gjendet: kontrolli prindëror pa '
                        'ndërhyrje.',
                  'en': 'Three practical measures, not spying. Find this: the hands-off '
                        'parental control part.',
                  'mk': 'Три практични мерки, не шпионирање. Каде се наоѓа: делот за '
                        'родителска контрола без мешање.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat janë shenja tipike të një mesazhi mashtrues që imitojnë një lojë?',
             'en': 'Which are typical signs of a deceptive message imitating a game?',
             'mk': 'Кои се типични знаци на маскирана порака што го имитира игра?'},
  'scenario_md': {'sq': 'Një mesazh i ri vjen me një lidhje që fëmija 9 vjeç nuk e njeh dhe me '
                        'një numër të çuditshëm që skadon nesër.',
                  'en': 'A new message arrives with a link the 9-year-old does not recognise '
                        'and with a strange number that expires tomorrow.',
                  'mk': 'Нова порака пристига со линков што деветгодишното дете не го '
                        'препознава и со чуден број што истекува утре.'},
  'options': [{'label': {'sq': 'Premtim i dhuratës ose i monedave pa arsye',
                         'en': 'A promised gift or coins for no reason',
                         'mk': 'Обещание подарок или монети без причина'},
               'correct': True},
              {'label': {'sq': 'Kërkesë për të ndërprerë punën e fëmijës ose për të instaluar '
                               'një skedar',
                         'en': "A request to stop the child's activity or to install a file",
                         'mk': 'Барање детето да престане со активностите или да инсталира '
                               'датотека'},
               'correct': True},
              {'label': {'sq': 'Nxitje që mesazhi të mbahet sekret nga prindërit',
                         'en': 'A push to keep the message secret from the parents',
                         'mk': 'Потурка пораката да се држи тајна од родителите'},
               'correct': True},
              {'label': {'sq': 'Deri te prindërit nga numri i shkollës',
                         'en': 'It comes from the parents via the school number',
                         'mk': 'Доаѓа кај родителите преку бројот на училиштето'},
               'correct': False}],
  'explanation': {'sq': 'Premtim, instalim, sekret. Ku gjendet: mesazhi që imitojnë lojën.',
                  'en': 'Promise, install, secrecy. Find this: the message that imitates a '
                        'game.',
                  'mk': 'Обещание, инсталирање, тајност. Каде се наоѓа: делот за пораката што '
                        'го имитира играта.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Fëmija tregon se një mesazh i panjohur i kërkoi të krijojë një llogari '
                   'falë me emrin e tij dhe të japë numrin e telefonit. Çfarë duhet bërë nga '
                   'prindi?',
             'en': 'The child reports that an unknown message asked her to create a free '
                   'account with her name and to give a phone number. What should the parent '
                   'do?',
             'mk': 'Детето раскажува дека непозната порака го побарала да создаде бесплатна '
                   'сметка со своето име и да даде телефонски број. Што треба да направи '
                   'родителот?'},
  'scenario_md': {'sq': 'Fëmija 9 vjeç e thotë prindit me zë të ulët se nuk ka dashur ta '
                        'shqetësojë, sepse mesazhi i dukej si lojë.',
                  'en': 'The 9-year-old tells the parent in a low voice that she did not want '
                        'to worry him, because the message looked like a game.',
                  'mk': 'Детето на 9 години му кажува на родителот со тих глас дека не сакала '
                        'да го загрижи, бидејќи пораката личела на игра.'},
  'options': [{'label': {'sq': "T'i falënderojë për njoftimin, të mos krijojë llogarinë dhe ta "
                               'bëjë të raportojë mesazhin, duke mësuar rregullin e raportimit',
                         'en': 'To thank her for telling, not to create the account, and to '
                               'teach her the rule of reporting the message',
                         'mk': 'Да ја заблагодари што кажала, да не ја создаде сметката и да '
                               'ја научи правилото за пријавување на пораката'},
               'correct': True},
              {'label': {'sq': "T'i thonë ta shkarkojë aplikacionin që i kërkohet, për të parë "
                               'nëse është e sigurt',
                         'en': 'To tell her to download the app that is being requested, to '
                               'see if it is safe',
                         'mk': 'Да ја кажат да го презема апликацијата што се бара, за да види '
                               'дали е безбедна'},
               'correct': False},
              {'label': {'sq': "T'i thonë ta fshijë mesazhin dhe ta harrojë, për të mos u "
                               'shqetësuar',
                         'en': 'To tell her to delete the message and forget it, so nobody '
                               'worries',
                         'mk': 'Да ја кажат да ја избрише пораката и да ја заборави, за да не '
                               'се загрижат'},
               'correct': False},
              {'label': {'sq': "T'i thonë se prindërit ia lexojnë vetë çdo mesazh nga tani, "
                               'për ta mbrojtur',
                         'en': 'To tell her that from now on the parents will read every '
                               'message themselves, to protect her',
                         'mk': 'Да ја кажат дека од сега родителите ќе читаат секоја порака '
                               'сами, за да ја заштитат'},
               'correct': False}],
  'explanation': {'sq': 'Falënderim, pastaj rregull raportimi. Ku gjendet: shembulli praktik.',
                  'en': 'Thanks first, then the reporting rule. Find this: the practical '
                        'example.',
                  'mk': 'Прво благодарност, потоа правило за пријавување. Каде се наоѓа: '
                        'практичниот пример.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Fëmija që prindërit i kanë thënë të mos kërkojë vetë informacion për '
                   'adresën e shtëpisë po vepron sipas rregullit.',
             'en': 'The child whom the parents told not to look up the home address alone is '
                   'following the rule.',
             'mk': 'Детето на кое родителите му рекле да не бара самостојно информации за '
                   'адресата на куќата постапува според правилото.'},
  'scenario_md': {'sq': 'Fëmija 9 vjeç pyet prindin ku është shtëpia para se të tregojë '
                        'vendndodhjen te një shok në internet.',
                  'en': 'The 9-year-old asks the parent where the house is before showing the '
                        'location to a friend online.',
                  'mk': 'Детето на 9 години го прашува родителот каде е куќата пред да ја '
                        'покаже локацијата на пријател на интернет.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': True},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': False}],
  'explanation': {'sq': 'Pyetja te prindi është sjellja e duhur. Ku gjendet: çfarë nuk '
                        'kërkohet vetëm.',
                  'en': 'Asking the parent is the right move. Find this: what is never looked '
                        'up alone.',
                  'mk': 'Прашањето на родителот е вистинскиот потег. Каде се наоѓа: делот што '
                        'не се бара само.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili është këshilli më i mirë për një fëmijë që merr mesazh nga një '
                   'përfolës i ri që propojnë të luajnë së bashku jashtë platformës?',
             'en': 'What is the best advice for a child who receives a message from a new '
                   'player proposing to play together outside the platform?',
             'mk': 'Кој е најдобриот совет за дете кое добива порака од нов играч кој предлага '
                   'да играат заедно надвор од платформата?'},
  'scenario_md': {'sq': 'Përfolësi i ri dërgon një mesazh ku thotë se ka një lojë private që '
                        'mund ta luajnë vetëm të dy dhe se askush tjetër nuk do ta dijë.',
                  'en': 'The new player sends a message saying there is a private game only '
                        'the two of them can play and nobody else will know.',
                  'mk': 'Новиот играч испраќа порака во која вели дека има приватна игра што '
                        'можат да ја играат само двојката и дека никој друг неќе дознае.'},
  'options': [{'label': {'sq': 'Të pranojë vetëm nëse përfolësi ka dhuratë virtuale për të '
                               'dhënë',
                         'en': 'To accept only if the player offers virtual gifts',
                         'mk': 'Да прими само ако играчот нуди виртуелни подароци'},
               'correct': False},
              {'label': {'sq': 'Të thotë jo dhe ta thonë menjëherë një të rrituri të besuar, '
                               'sepse çdo kontakt i ri është i panjohur',
                         'en': 'To say no and tell a trusted adult at once, because every new '
                               'contact is a stranger',
                         'mk': 'Да каже не и веднаш да го каже на доверлив возрасен, бидејќи '
                               'секој нов контакт е непознат'},
               'correct': True},
              {'label': {'sq': 'Të kërkojë që prindërit të ndryshojnë rregullin e lojës për '
                               'këtë rast',
                         'en': 'To ask the parents to change the game rule for this case',
                         'mk': 'Да побара од родителите да го сменат правилото на играта за '
                               'овој случај'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë numrin e telefonit të përfolësit për ta vazhduar '
                               'bisedën jashtë',
                         'en': "To ask for the player's phone number to continue the chat "
                               'outside',
                         'mk': 'Да побара телефонскиот број на играчот за да ја продолжи '
                               'разговорот надвор'},
               'correct': False}],
  'explanation': {'sq': 'Jo, dhe njoftoni një të rritur. Ku gjendet: lojërat online dhe të '
                        'panjohurit.',
                  'en': 'No, and tell an adult. Find this: online games and strangers.',
                  'mk': 'Не, и извести возрасен. Каде се наоѓа: делот за игрите и '
                        'непознатите.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili nga këto është shenjë paralajmëruese se një llogari familjare po '
                   'përdoret nga më shumë se një person?',
             'en': 'Which of these is a warning sign that a family account is being used by '
                   'more than one person?',
             'mk': 'Кој од овие е знак за предупредување дека семејна сметка ја користи повеќе '
                   'од една личност?'},
  'scenario_md': {'sq': 'Emaili i familjes merr mesazhe për ndërrimin e fjalëkalimit nga një '
                        'pajisje e panjohur, ndërsa askush në shtëpi nuk e ka bërë.',
                  'en': 'The family email receives password change requests from an unknown '
                        'device, while nobody at home made them.',
                  'mk': 'Семејната е-пошта добива барања за промена на лозинката од непознат '
                        'уред, а никој дома не го направил тоа.'},
  'options': [{'label': {'sq': 'Numri i pajisjeve të regjistruara është më i madh se sa '
                               'mendonfamilja',
                         'en': 'The number of registered devices is larger than the family '
                               'thinks',
                         'mk': 'Бројот на регистрирани уреди е поголем од тоа што го мисли '
                               'семејството'},
               'correct': True},
              {'label': {'sq': 'Llogaria është krijuar para më shumë se një viti',
                         'en': 'The account was created more than a year ago',
                         'mk': 'Сметката е создадена пред повеќе од една година'},
               'correct': False},
              {'label': {'sq': 'Familja ka ndërruar rrjet Wi-Fi vitin e kaluar',
                         'en': 'The family changed Wi-Fi network last year',
                         'mk': 'Семејството го сменило мрежата минатата година'},
               'correct': False},
              {'label': {'sq': 'Pajisja ka ekran të vogël dhe buton fizik',
                         'en': 'The device has a small screen and a physical button',
                         'mk': 'Уредот има мал екран и физичко копче'},
               'correct': False}],
  'explanation': {'sq': 'Pajisjet e panjohura në listë tregojnë ndërhyrje. Ku gjendet: te '
                        'pjesa ku gjendet si mbrohet llogaria e përbashkët.',
                  'en': 'Unknown devices on the list signal intrusion. Find this: in the part '
                        'on protecting the shared account.',
                  'mk': 'Непознатите уреди во списокот сигнализираат влегување. Каде се наоѓа: '
                        'во делот како се заштитува заедничката сметка.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat masa janë të përshtatshme për të mbrojtur një tablet që përdoret nga '
                   'e gjithë familja?',
             'en': 'Which measures suit a tablet used by the whole family?',
             'mk': 'Кои мерки се соодветни за заштита на таблет што го користи целото '
                   'семејство?'},
  'options': [{'label': {'sq': 'Profil i veçantë fëmijër me kufi bletjesh dhe kohës',
                         'en': 'Separate child profiles with purchase and time limits',
                         'mk': 'Одделни детски профили со ограничувања за куповини и време'},
               'correct': True},
              {'label': {'sq': 'Filtrim i përmbajtjes sipas moshës në nivelin e pajisjes',
                         'en': 'Age-based content filtering at the device level',
                         'mk': 'Филтрирање на содржината според возраста на ниво на уредот'},
               'correct': True},
              {'label': {'sq': 'Kod i hyrjes në ekranin e ndezur për profilet e prindërve',
                         'en': "A passcode on the lock screen for the parents' profiles",
                         'mk': 'Шифра на заклучениот екран за профилите на родителите'},
               'correct': True},
              {'label': {'sq': 'Lejimi i qytetit për instalimin e çdo aplikacioni nga pjesa e '
                               'shkollës',
                         'en': 'Allowing the city to install any app from the school part',
                         'mk': 'Дозволување на градот да инсталира која било апликација од '
                               'делот на училиштето'},
               'correct': False},
              {'label': {'sq': 'Ndërrimi i fjalëkalimit të familjes një herë në muaj pa '
                               'paralajmërim',
                         'en': 'Changing the family password once a month without warning',
                         'mk': 'Промена на семејната лозинка еднаш месечно без предупредување'},
               'correct': False}],
  'explanation': {'sq': 'Profilet e ndara, filtrimi dhe kodi i ekranit janë masa reale. Ku '
                        'gjendet: te pjesa ku gjenden profilet e fëmijëve dhe kalimi i lehtë '
                        'ndërmjet profileve.',
                  'en': 'Separate profiles, filtering and the lock-screen passcode are the '
                        "real measures. Find this: in the parts on children's profiles and "
                        'easy switching.',
                  'mk': 'Одделните профили, филтрирањето и шифрата на екран се вистинските '
                        'мерки. Каде се наоѓа: во деловите за детските профили и лесното '
                        'префрлање.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Nëna gjen se fëmija 14 vjeç ka vendosur një numër të ri telefoni dhe ka '
                   'dhënë numrin e tij shokut të shkollës. Cili është reagimi i balancuar?',
             'en': 'A mother finds that her 14 year old has set up a new phone number and '
                   'given it to a school friend. What is the balanced response?',
             'mk': 'Мајката откри дека 14-годишното ѓи дете поставило нов телефонски број и му '
                   'го дало на училишен пријател. Кој е избалансиран одговор?'},
  'scenario_md': {'sq': 'Fëmija ka 16 vjeç. Telefoni i tij i ri është bërë me të dhëna të '
                        "rreme që nuk duhet t'i ketë; prindërit nuk e dinë këto të dhëna.",
                  'en': 'The child is 16. His new phone was set up with information he should '
                        'not have; the parents do not know this information.',
                  'mk': 'Детето има 16 години. Новиот телефон е поставен со податоци што не '
                        'треба да ги има; родителите не го знаат тоа.'},
  'options': [{'label': {'sq': 'Prindërit hekurin për të fëmijën, kontrollojnë cilësitë e '
                               'telefonit, ndërtojnë rregulla të reja bashkë dhe mësojnë se '
                               'çdo aplikacion kërkon të dhëna vetëm për arsye të qarta',
                         'en': 'The parents set boundaries for the child, check the phone '
                               'settings, agree new rules together and teach that every app '
                               'requests data only for clear reasons',
                         'mk': 'Родителите поставуваат граници за детето, ги проверуваат '
                               'поставките на телефонот, заедно градат нови правила и го учат '
                               'дека секоја апликација бара податоци само за јасни причини'},
               'correct': True},
              {'label': {'sq': 'Prindërit marrin telefonin dhe e kthejnë vetëm pas një muaji '
                               'pa kontakt',
                         'en': 'The parents take the phone and return it only after a month '
                               'with no contact',
                         'mk': 'Родителите го земаат телефонот и го враќаат само по месец без '
                               'контакт'},
               'correct': False},
              {'label': {'sq': 'Prindërit kontaktojnë shkollën dhe kërkojnë një listë të të '
                               'gjitha shokëve të fëmijës',
                         'en': 'The parents contact the school and ask for a list of all the '
                               "child's friends",
                         'mk': 'Родителите се јавбаат во училиштето и бараат список на сите '
                               'пријатели на детето'},
               'correct': False},
              {'label': {'sq': 'Prindërit lejojnë çdo aplikacion që fëmija kërkon, me kusht që '
                               'ta paguajë me para të xhesë',
                         'en': 'The parents allow every app the child asks for, provided it is '
                               'paid for with pocket money',
                         'mk': 'Родителите дозволуваат секоја апликација што го бара детето, '
                               'под услов да ја плати со џепарча'},
               'correct': False}],
  'explanation': {'sq': 'Kufijet, kontrolli i cilësive dhe mësimi bashkë ruajnë besimin. Ku '
                        'gjendet: te pjesa ku gjendet transparenca është kushti kryesor.',
                  'en': 'Boundaries, checking settings and learning together preserve trust. '
                        'Find this: in the part on transparency being the key condition.',
                  'mk': 'Границите, проверката на поставките и заедничкото учење го зачувуваат '
                        'довербањето. Каде се наоѓа: во делот дека транспарентноста е клучниот '
                        'услов.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Një fjalëkalim i fortë për llogarinë familjare mjafton, sepse anëtarët e '
                   'familjes janë të besuar.',
             'en': 'A strong password for the family account is enough, because family members '
                   'are trusted.',
             'mk': 'Една јака лозинка за семејната сметка е доволна, бидејќи членовите на '
                   'семејството се довербани.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Besimi nuk zëvendëson mbrojtjen teknikë. Ku gjendet: te pjesa ku '
                        'gjendet si mbrohet llogaria e përbashkët.',
                  'en': 'Trust does not replace technical protection. Find this: in the part '
                        'on protecting the shared account.',
                  'mk': 'Довербата не ја заменува за техничката заштита. Каде се наоѓа: во '
                        'делот како се заштитува заедничката сметка.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili vendosje familjarë do të ishte më i sigurt për fjalëkalimin e '
                   'llogarisë së përbashkët?',
             'en': 'Which family arrangement would be the safest for the shared account '
                   'password?',
             'mk': 'Која семејна поставка би била најбезбедна за лозинката на заедничката '
                   'сметка?'},
  'options': [{'label': {'sq': 'Të dy prindërit e njohin fjalëkalimin dhe e mbajnë një kopje '
                               'të shënuar në një vend të sigurt',
                         'en': 'Both parents know the password and keep a written copy in a '
                               'secure place',
                         'mk': 'Двата родители го знаат лозинката и чуваат запишана копија на '
                               'безбедно место'},
               'correct': True},
              {'label': {'sq': 'Fjalëkalimi dihet nga një anëtar i familjes dhe ruhet vetëm te '
                               'ai',
                         'en': 'The password is known by one family member and kept only by '
                               'them',
                         'mk': 'Лозинката ја знае само еден член на семејството и ја чува само '
                               'кај него'},
               'correct': False},
              {'label': {'sq': 'Fjalëkalimi ndahet mes familjes me mesazh dhe mbahet në një '
                               'grup chat',
                         'en': 'The password is shared with the family over a message and kept '
                               'in a chat group',
                         'mk': 'Лозинката се споделува со семејството преку порака и се чува '
                               'во група за разговор'},
               'correct': False},
              {'label': {'sq': 'Fjalëkalimi ndryshohet çdo muaj dhe mbahet mend nga të gjithë',
                         'en': 'The password changes every month and is remembered by everyone',
                         'mk': 'Лозинката се менува секој месец и се памети од сите'},
               'correct': False}],
  'explanation': {'sq': 'Një kopje jashtë telefonit mbetet edhe nëse pajisja humbet. Ku '
                        'gjendet: te pjesa ku gjendet ku duhet ruajtur fjalëkalimi.',
                  'en': 'A copy outside the phone survives if the device is lost. Find this: '
                        'in the part on where the password should be stored.',
                  'mk': 'Копија надвор од телефонот преживува ако уредот се изгуби. Каде се '
                        'наоѓа: во делот каде треба да се чува лозинката.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': "Fëmija juaj 12 vjeç thotë se një shok i kërkoi numrin e telefonit për t'i "
                   'dërguar mesazhe në një aplikacion që nuk e njeh. Cili është hap i parë?',
             'en': 'Your twelve-year-old says a friend asked for their phone number to send '
                   'messages in an app they do not know. What is the first step?',
             'mk': 'Вашето дванаесетгодишно дете вели дека пријател побарал неговиот '
                   'телефонски број за да му испраќа пораки во апликација што не ја знае. Кој '
                   'е првиот чекор?'},
  'scenario_md': {'sq': 'Fëmija nuk është i frikësuar, thjesht i kënaqur nga kontakti i ri. Ju '
                        'duhet të kuptoni çfarë është aplikacioni dhe çfarë u ndodh kontakteve '
                        'të fëmijës.',
                  'en': 'The child is not scared, just glad about the new contact. You need to '
                        "find out what the app is and what happened to the child's contacts.",
                  'mk': 'Дететото не е исплашено, само задоволно од новиот контакт. Треба да '
                        'откриете што е апликацијата и што им се случи на контактите на '
                        'дететото.'},
  'options': [{'label': {'sq': 'Të dëgjojnë fëmijën dhe të kontrollojnë bashkë cilat '
                               'aplikacione ka të instaluar',
                         'en': 'Listen to the child and check together which apps are '
                               'installed',
                         'mk': 'Да го слушате дететото и заедно да проверите кои апликации се '
                               'инсталирани'},
               'correct': True},
              {'label': {'sq': "T'i merrni telefonin menjëherë dhe ta bllokoni atë personin",
                         'en': 'Take the phone immediately and block that person',
                         'mk': 'Веднаш да му го земете телефонот и да го блокирате тој човек'},
               'correct': False},
              {'label': {'sq': 'Të thoni se tani nuk lejohet të japë numër askujt',
                         'en': 'Tell the child that they are not allowed to give their number '
                               'to anyone now',
                         'mk': 'Да му кажете дека сега не смее да му дава број на никој'},
               'correct': False},
              {'label': {'sq': 'Të njoftoni menjëherë shkollën që të paralajmërojë nxënësin',
                         'en': 'Notify the school immediately so they warn the student',
                         'mk': 'Веднаш да ја известите училиштето да го предупреди ученикот'},
               'correct': False}],
  'explanation': {'sq': 'Diagnoza vjen para ndjekjes së shpejtë, me kontroll të aplikacioneve. '
                        'Ku gjendet: te "Kontrolli i prindit te pajisja personale".',
                  'en': 'Diagnosis comes before fast action, with a check of the apps. Find '
                        'this: under "Parental Controls on the Personal Device".',
                  'mk': 'Дијагнозата доаѓа пред брзата реакција, со проверка на апликациите. '
                        'Каде се наоѓа: под „Родителска контрола на личниот уред“.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat janë përgjegjësitë e qarta të familjes në marrëdhënien me shkollën?',
             'en': 'Which are the clear responsibilities of the family in its relationship '
                   'with the school?',
             'mk': 'Кои се јасните одговорности на семејството во односот со училиштето?'},
  'scenario_md': {'sq': 'Në fillim të vitit shkollor familja duhet të dakordësojë me shkollën '
                        'si do të veprojnë në rastet problematike. Disa përgjegjësi janë të '
                        'qarta, disa i takojnë vetëm shkollës.',
                  'en': 'At the start of the school year the family has to agree with the '
                        'school how to act in problematic cases. Some responsibilities are '
                        'clear, others belong to the school alone.',
                  'mk': 'На почетокот на учебната година семејството треба да се договори со '
                        'училиштето како ќе постапуваат во проблематични случаи. Некои '
                        'одговорности се јасни, а други им припаѓаат само на училиштето.'},
  'options': [{'label': {'sq': "T'i mësojë fëmijës rregullat dhe ta dëgjojë atë",
                         'en': 'To teach the child the rules and to listen to them',
                         'mk': 'Да го учи дететото правилата и да го слуша'},
               'correct': True},
              {'label': {'sq': 'Të ruajë shënime për takimet dhe vendimet me mësuesen',
                         'en': 'To keep notes of the meetings and decisions with the teacher',
                         'mk': 'Да чува белешки за состанците и одлуките со наставникот'},
               'correct': True},
              {'label': {'sq': 'Të njoftërë menjëherë rastet problematike në kanalin zyrtar',
                         'en': 'To notify problematic cases immediately through the official '
                               'channel',
                         'mk': 'Да ги известува веднаш проблематичните случаи преку '
                               'официјалниот канал'},
               'correct': True},
              {'label': {'sq': 'Të vendosë vetë rregullat e klasës pa u përballuar me mësuesen',
                         'en': 'To set the class rules on their own without facing the teacher',
                         'mk': 'Да ги постави сам правилата во одделението без да се соочи со '
                               'наставникот'},
               'correct': False}],
  'explanation': {'sq': 'Familia mëson, dëgjon, ruan shënime dhe njofton në kohë. Ku gjendet: '
                        'te "Përgjegjësia e përbashkët".',
                  'en': 'The family teaches, listens, keeps notes and notifies in time. Find '
                        'this: under "Shared Responsibility".',
                  'mk': 'Семејството учи, слуша, чува белешки и навреме известува. Каде се '
                        'наоѓа: под „Заедничка одговорност“.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Si do të vepronit ju në këtë rast?',
             'en': 'How would you act in this case?',
             'mk': 'Како би постапиле во овој случај?'},
  'scenario_md': {'sq': 'Në një grup prindërash qarkulon një mesazh i dërguar nga një nxënës '
                        'jashtë orarit. Ju nuk e keni parë vetë, por ju është thënë për të. '
                        'Nëna e nxënësit ju kërkon të ndërhyni tani.',
                  'en': 'In a group of parents a message sent by a student outside school '
                        'hours is circulating. You have not seen it yourself, but you have '
                        "been told about it. The student's mother asks you to step in now.",
                  'mk': 'Во група на родители се врти порака испратена од ученик надвор од '
                        'работното време. Вие не сте ја виделе, но веќе ви се кажало. Мајката '
                        'на ученикот бара да интервенирате веднаш.'},
  'options': [{'label': {'sq': 'Të përhapeni mesazhin edhe ju në grup për ta bërë të ditur',
                         'en': 'To spread the message further in the group so everyone knows',
                         'mk': 'Да ја ширите пораката и вие во групата за сите да знаат'},
               'correct': False},
              {'label': {'sq': 'Të kontrolloni faktet në kanalin zyrtar dhe të njoftoni vetëm '
                               'nëse ka shqetësim real',
                         'en': 'To check the facts through the official channel and to notify '
                               'only if there is a real concern',
                         'mk': 'Да ги проверите фактите преку официјалниот канал и да '
                               'известите само ако има вистинска загриженост'},
               'correct': True},
              {'label': {'sq': 'Të thoni menjëherë në grup se mesazhi është i rremë',
                         'en': 'To say in the group straight away that the message is false',
                         'mk': 'Веднаш во групата да кажете дека пораката е неточна'},
               'correct': False},
              {'label': {'sq': 'Të hiqeni nga grupi për të shmangur përplasjen',
                         'en': 'To leave the group in order to avoid a clash',
                         'mk': 'Да ја напуштите групата за да избегнете судар'},
               'correct': False}],
  'explanation': {'sq': 'Verifikimi dhe qetësia mbrojnë të gjithë, ndërsa përhapja e shpejtë e '
                        'mesazhit e dëmton. Ku gjendet: te "Kush lajmërohet dhe si".',
                  'en': 'Verification and calm protect everyone, while spreading the message '
                        'quickly harms it. Find this: under "Who to Contact and How".',
                  'mk': 'Проверката и спокојството ги штитат сите, а брзото ширење на пораката '
                        'ја штети. Каде се наоѓа: под „Кому сејавувате и како“.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Nëse një mesazh është fshirë nga grupi i klasës, çështja konsiderohet e '
                   'zgjidhur dhe nuk ka nevojë të mbahet shënim.',
             'en': 'If a message has been deleted from the class group, the matter is '
                   'considered solved and there is no need to keep a note.',
             'mk': 'Ако пораката е избришана од групниот разговор на одделението, прашањето се '
                   'смета за решено и нема потреба да се чува белешка.'},
  'scenario_md': {'sq': 'Mesazhi hiqet nga grupi pas dy orësh, por gjithmonë shfaqet sërishu '
                        'një ditë më vonë. Fëmija juaj ka qenë i shqetësuar gjithë këtë kohë.',
                  'en': 'The message is removed from the group after two hours, but it always '
                        'reappears a day later. Your child has been upset about it all this '
                        'time.',
                  'mk': 'Пораката се отстранува од групата по два часа, но секогаш се појавува '
                        'повторно денот потоа. Вашето детето целото време било загрижено '
                        'поради тоа.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Fshirja e mesazhit nuk e ndalon përsëritjen, prandaj shënimi mbetet i '
                        'nevojshëm. Ku gjendet: te "Shënimi që ruan të dhënat".',
                  'en': 'Deleting the message does not stop the repetition, so the note is '
                        'still needed. Find this: under "The Note That Keeps the Record".',
                  'mk': 'Бришењето на пораката не го спречува повторувањето, па белешката '
                        'останува неопходна. Каде се наоѓа: под „Белешката што го чува '
                        'записот“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili qëndrim është më i qëndrueshëm për një fëmijë 14 vjeç që e përdor '
                   'telefonin vetëm për detyra shkollore?',
             'en': 'Which approach is more sustainable for a fourteen-year-old who uses the '
                   'phone only for school tasks?',
             'mk': 'Кој пристап е поодржлив за четиринаесетгодишно дете што го користи '
                   'телефонот само за училишни задачи?'},
  'scenario_md': {'sq': 'Fëmija ka telefonin gjithnjë të ndezur dhe i përdor vetëm për detyra. '
                        'Ju mendoni ta mbani gjithnjë të fikur, por ai e ka gjetur të '
                        'pakuptueshme.',
                  'en': 'The child keeps the phone always on and uses it only for tasks. You '
                        'think of keeping it switched off at all times, but they find it '
                        'incomprehensible.',
                  'mk': 'Дететото го држи телефонот секогаш вклучен и го користи само за '
                        'задачи. Вие мислите да го држите секогаш исклучен, но тоа му изгледа '
                        'неразбирливо.'},
  'options': [{'label': {'sq': "T'i shpjegoni arsyen e kufirit dhe të lërni një rast të "
                               'kontrolluar përdorimi',
                         'en': 'To explain the reason for the limits and to allow one '
                               'controlled moment of use',
                         'mk': 'Да ја објасните причината за ограничувањето и да дозволите '
                               'еден контролиран момент на користење'},
               'correct': True},
              {'label': {'sq': "T'ia heqni telefonin pa asnjë shpjegim dhe ta mbani gjithnjë "
                               'te ju',
                         'en': 'To take the phone away without any explanation and keep it '
                               'always with you',
                         'mk': 'Да му го земете телефонот без никакво објаснување и секогаш да '
                               'го чувате кај себе'},
               'correct': False},
              {'label': {'sq': 'Të thoni se çdo kontroll është i tepërt për moshën e tij',
                         'en': 'To tell the child that every control is excessive for their '
                               'age',
                         'mk': 'Да му кажете дека секоја контрола е прекумерна за неговата '
                               'возраст'},
               'correct': False},
              {'label': {'sq': 'Të vendosni vetë një rregull të ri pa e diskutuar me të',
                         'en': 'To set a new rule on your own without discussing it with them',
                         'mk': 'Да поставите ново правило сами без да го разговарате со него'},
               'correct': False}],
  'explanation': {'sq': 'Arsyeja dhe një rast i kontrolluar i mbajnë marrëveshjen të '
                        'qëndrueshme. Ku gjendet: te "Si e shpjegon mësuesi pa frikësuese".',
                  'en': 'A reason and one controlled moment keep the agreement standing. Find '
                        'this: under "How the Teacher Explains Without Scaring".',
                  'mk': 'Причината и еден контролиран момент ја одржуваат спогодбата. Каде се '
                        'наоѓа: под „Како наставникот го објаснува без страв“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Çfarë duhet bërë para se të ndryshohet një rregull familjar, që fëmija ta '
                   'pranojë?',
             'en': 'What should happen before a family rule is changed so the child accepts '
                   'it?',
             'mk': 'Што треба да се случи пред да се промени семејно правило за дететото да го '
                   'прифати?'},
  'scenario_md': {'sq': 'Fëmija 15 vjeç ka arritur moshë ku dëshiron të luajë më vonë në '
                        'mbrëmje. Familja ka rregullin që telefoni hiqet në orën 22:00. Ju '
                        'duhet të vendosni një rregull të ri.',
                  'en': 'A fifteen-year-old has reached the age where they want to play later '
                        'in the evening. The family rule is that the phone is removed at 10 '
                        'p.m. You need to set a new rule.',
                  'mk': 'Петнаесетгодишното дете ја достигнало возраста кога сака подоцна да '
                        'игра навечер. Семејното правило е дека телефонот се зема во 22 часот. '
                        'Треба да поставите ново правило.'},
  'options': [{'label': {'sq': 'Të shpjegohet arsyet reale dhe të kërkohet mendimi i fëmijës '
                               'për zgjidhjen',
                         'en': 'Explain the real reasons and ask the child for their view on '
                               'the solution',
                         'mk': 'Да се објаснат вистинските причини и да се побара мислењето на '
                               'детето за решението'},
               'correct': True},
              {'label': {'sq': 'Të shpallet rregulli i ri si surprizë që fëmija ta pranojë me '
                               'humor',
                         'en': 'Announce the new rule as a surprise so the child accepts it in '
                               'good humour',
                         'mk': 'Да се прогласи новото правило како изненадување за да го '
                               'прифати дететото со добро расположение'},
               'correct': False},
              {'label': {'sq': 'Të zgjatohet rregulli i vjetër deri në fund të vitit',
                         'en': 'Keep the old rule in place until the end of the year',
                         'mk': 'Да остане старото правило до крајот на годината'},
               'correct': False}],
  'explanation': {'sq': 'Arsyet reale dhe pjesëmarrja e fëmijës e bëjnë ndryshimin të '
                        'qëndrueshëm. Ku gjendet: te shpjegimi i shpalljes së rregullit të ri.',
                  'en': "Real reasons plus the child's involvement make the change last. Find "
                        'this: in the explanation of announcing a new rule.',
                  'mk': 'Вистинските причини и учеството на детето го прават промената да '
                        'трае. Каде се наоѓа: во објаснението за прогласување ново правило.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat janë tre hapat e nevojshëm pas një incidenti online të raportuar nga '
                   'fëmija?',
             'en': 'Which are the three necessary steps after an online incident reported by '
                   'the child?',
             'mk': 'Кои се трите неопходни чекори по онлајн инцидент пријавен од дететото?'},
  'scenario_md': {'sq': 'Pas një përplasjeje në një grup online ku fëmija u përplas me mesazhe '
                        'të turpshme, ai vjen në shtëpi dhe thotë se nuk ka dashur të jetë me '
                        'shokun.',
                  'en': 'After a clash in an online group where the child was flooded with '
                        'embarrassing messages, they come home and say they did not want to be '
                        'friends with that classmate anymore.',
                  'mk': 'По судир во онлајн група каде дететото беше насочено со срамни '
                        'пораки, тоа доаѓа дома и вели дека повеќе не сакало да биде пријател '
                        'со тој соученик.'},
  'options': [{'label': {'sq': 'Të siguroheni që fëmija ndihet i sigurt dhe i dëgjuar',
                         'en': 'Make sure the child feels safe and heard',
                         'mk': 'Да се погрижите дека дететото се чувствува безбедно и '
                               'заслушено слушано'},
               'correct': True},
              {'label': {'sq': 'Të ndalohet përsëritja e mesazheve përmes bllokimit dhe '
                               'raportimit',
                         'en': 'Stop the messages from repeating by blocking and reporting',
                         'mk': 'Да се спречи понашањето на пораките со блокирање и '
                               'пријавување'},
               'correct': True},
              {'label': {'sq': "Të mësohet një mënyrë e re për t'u përballur me mesazhet e "
                               'këqija',
                         'en': 'Teach a new way to cope with hostile messages',
                         'mk': 'Да се научи нов начин за справување со враждебни пораки'},
               'correct': True},
              {'label': {'sq': 'Të kërkohet ndjesë falje nga fëmija për shkak të përfundimit '
                               'të miqësisë',
                         'en': 'Ask the child to apologise for the friendship ending',
                         'mk': 'Да се побара од дететото извинение заради крајот на '
                               'пријателството'},
               'correct': False}],
  'explanation': {'sq': 'Siguria, ndalimi i përsëritjes dhe mësimi i sjelljes së re janë hapat '
                        'kryesorë. Ku gjendet: te përmbledhja e hapave pas incidentit.',
                  'en': 'Safety, stopping repetition and learning a new response are the core '
                        'steps. Find this: in the summary of the steps after an incident.',
                  'mk': 'Безбедноста, спречувањето на повторувањето и учењето ново однесување '
                        'се клучните чекори. Каде се наоѓа: во сумарот на чекорите по '
                        'инцидентот.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Si do të vazhdoni?',
             'en': 'How do you proceed?',
             'mk': 'Како ќе постапите?'},
  'scenario_md': {'sq': 'Ndërmjet dy prindërve është një ndryshim mendimi: njëri do ta '
                        'ndërprerë krejt lojën online për shkak të një incidenti, tjetri thotë '
                        'se po e dëmton fëmijën.',
                  'en': 'Between the two parents there is a disagreement: one wants to end all '
                        'online gaming because of an incident, the other says this will only '
                        'damage the child.',
                  'mk': 'Меѓу двајцата родители има несогласие: едниот сака целосно да ја '
                        'запре онлајн играта поради инцидентот, другиот вели дека само ќе го '
                        'оштети дететото.'},
  'options': [{'label': {'sq': 'Të vendosni një rregull të përkohshëm të lehtë, të vendosni '
                               'një rikontroll pas një jave dhe të merrni fëmijën në qendër të '
                               'vendimit',
                         'en': 'Set a light temporary rule, schedule a review in a week, and '
                               'involve the child in the decision',
                         'mk': 'Да поставите лесно привремено правило, да закажете преглед за '
                               'една недела и да го вклучите дететото во одлуката'},
               'correct': True},
              {'label': {'sq': 'Të zgjidhet nga prindi që ka më shumë kohë me fëmijën',
                         'en': 'Let the parent who spends more time with the child decide',
                         'mk': 'Нека одлучува родителот што поминува повеќе време со дететото'},
               'correct': False},
              {'label': {'sq': 'Të ndërpritet çdo aktivitet online për një muaj pa diskutim',
                         'en': 'Cut all online activity for a month without discussion',
                         'mk': 'Да се прекине секоја онлајн активност за еден месец без '
                               'дискусија'},
               'correct': False},
              {'label': {'sq': 'Të mos ndërpritet asgjë derisa të dalë provat e fëmijës',
                         'en': "Change nothing until the child's excuses run out",
                         'mk': 'Да не се менува ништо се додека да се исцрпат изговорите на '
                               'дететото'},
               'correct': False}],
  'explanation': {'sq': 'Rregull i përkohshëm, rikontroll i planifikuar dhe pjesëmarrja e '
                        'fëmijës i japin të dyve prindërve një dalje pa e vënë në siklet. Ku '
                        'gjendet: te parimi i rregullave që ndryshojnë.',
                  'en': "A temporary rule, a scheduled review and the child's involvement give "
                        'both parents a way out without a fight. Find this: in the principle '
                        'of rules that change.',
                  'mk': 'Привременото правило, закажаната проверка и учеството на дететото им '
                        'даваат излез на двајцата родители без расправија. Каде се наоѓа: во '
                        'принципот за правилата што се менуваат.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Edhe pas një incidenti në internet, fëmija duhet të vazhdojë të ndajë kohë '
                   'online me miqtë dhe mefamiljen.',
             'en': 'Even after an incident online, the child should continue to share online '
                   'time with friends and family.',
             'mk': 'Дури и по инцидент на интернет, дететото треба да продолжи да дели онлајн '
                   'време со пријателите и семејството.'},
  'scenario_md': {'sq': 'Fëmija kalon një fundjavë pa asnjë kontakt me miqtë online pas një '
                        'episode të turpshme. Pas pak ditësh, ai duket i mërzitur dhe i '
                        'paaktiv.',
                  'en': 'The child goes a weekend without any online contact with friends '
                        'after an embarrassing episode. A few days later they look bored and '
                        'withdrawn.',
                  'mk': 'Дететото поминува еден викенд без никаков онлајн контакт со '
                        'пријателите по еден сраман епизод. По неколку дена изгледа заморно и '
                        'затворено.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': True},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': False}],
  'explanation': {'sq': 'Izolimi pas incidentit i heq fëmijës shokët dhe e thellon problemet. '
                        'Ku gjendet: te shembulli praktik me mesazhin e turpshëm.',
                  'en': "Isolation after an incident removes the child's friends and deepens "
                        'the problem. Find this: in the practical example with the '
                        'embarrassing message.',
                  'mk': 'Изолацијата по инцидентот му го одзема пријателството на дететото и '
                        'ја влошува состојбата. Каде се наоѓа: во практичниот пример со '
                        'срамната порака.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili kërkesë nuk duhet plotësuar nga një rregull i ri familjar që është '
                   'shpallur me ritual të thjeshtë?',
             'en': 'Which requirement should a new family rule announced with a simple ritual '
                   'NOT fail to meet?',
             'mk': 'Кој услов не треба да остане незадоволетен кај ново семејно правило '
                   'прогласено со едноставен ритуал?'},
  'scenario_md': {'sq': 'Nëna dhe fëmija 13 vjeç vendosën një rregull të ri për kontaktet '
                        'online. Rregulli u shkrua në një fletë poshtë orarit dhe ata '
                        'kontrollojnë një herë në javë.',
                  'en': 'A mother and her thirteen-year-old agree on a new rule for online '
                        'contacts. The rule is written on a slip under the schedule and they '
                        'check it once a week.',
                  'mk': 'Мајката и тринаесетгодишното дете договориле ново правило за онлајн '
                        'контактите. Правилото е запишано на листче под распоредот и го '
                        'проверуваат еднаш неделно.'},
  'options': [{'label': {'sq': 'Të jetë shkruar qartë dhe të jetë i njohur nga të dyja palët',
                         'en': 'That it is written clearly and known to both sides',
                         'mk': 'Да биде јасно запишано и познато на двете страни'},
               'correct': False},
              {'label': {'sq': 'Të ketë një moment të qartë fillimi',
                         'en': 'That it has a clear starting moment',
                         'mk': 'Да има јасен момент на почеток'},
               'correct': False},
              {'label': {'sq': 'Të ketë një rikontroll të lehtë periodik',
                         'en': 'That it has an easy periodic review',
                         'mk': 'Да има лесна периодична проверка'},
               'correct': False},
              {'label': {'sq': 'Të jetë vendosur pa pjesëmarrjen e fëmijës fare',
                         'en': "That it was decided without the child's involvement at all",
                         'mk': 'Да е одлучено без никакво учество на дететото'},
               'correct': True}],
  'explanation': {'sq': 'Rregulli duhet të jetë i përbashkët, sepse vetëm atëherë fëmija e '
                        'zbaton. Ku gjendet: te tri elementet e shpalljes së rregullit.',
                  'en': 'The rule must be shared, otherwise the child will not keep it. Find '
                        'this: in the three elements of announcing a rule.',
                  'mk': 'Правилото мора да биде заедничко, инаку дететото нема да го почитува. '
                        'Каде се наоѓа: под трите елементи на прогласувањето на правилото.'}}]
