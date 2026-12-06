"""Eksami i kursit — i gjeneruar nga tools/make_course_exam.py.

Përmbledhje e listave EXAM të moduleve (20 pyetje).
Mos e edito me dorë.
"""

EXAM = [{'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Një koleg dëgjon se ka gjetur një aplikacion falas për “pastrimin” e '
                   'telefonit dhe do ta ndajë me grupin. Çfarë duhet të bëjë punonjësi?',
             'en': 'A colleague says he found a free app to “clean” the phone and offers to '
                   'share it with the group. What should the employee do?',
             'mk': 'Еден колега вели дека нашал бесплатна апликација за „чистење” на телефонот '
                   'и сака да ја сподели со групата. Што треба да направи вработениот?'},
  'scenario_md': {'sq': 'Kolegu është i njohur dhe ka qenë përgjegjës për pajisjet e ekipit, '
                        'prandaj besimi ndaj tij është i lartë.',
                  'en': 'The colleague is well known and has been responsible for the team’s '
                        'devices, so the trust towards him is high.',
                  'mk': 'Колегата е добро познат и бил одговорен за уредите на тимот, па '
                        'довербата кон него е висока.'},
  'options': [{'label': {'sq': 'Ta shkarkojë dhe ta provojë, sepse kolegu është i besuar',
                         'en': 'To download it and try it, because the colleague is trusted',
                         'mk': 'Да ја преземе и проба, бидејќи колегата е доверлив'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë burimin zyrtar dhe ta instalojë vetëm nga dyqani i '
                               'sistemit operativ ose faqja e prodhuesit',
                         'en': 'To ask for the official source and install it only from the '
                               'operating system store or the maker’s page',
                         'mk': 'Да побара официјален извор и да ја инсталира само од '
                               'продавницата на оперативниот систем или од страницата на '
                               'производителот'},
               'correct': True},
              {'label': {'sq': 'Të mos e prekë fare, sepse telefonit nuk i nevojiten pastrues',
                         'en': 'Not to touch it at all, because a phone does not need a '
                               'cleaner',
                         'mk': 'Да не го допираат воопшто, бидејќи телефонот не му треба '
                               'чистилка'},
               'correct': False}],
  'explanation': {'sq': 'Besimi te kolegu nuk zëvendëson kontrollin e burimit. Ku gjendet: te '
                        "'Vetëm nga burime të besueshme'.",
                  'en': 'Trust in a colleague does not replace checking the source. Find this: '
                        "in 'Only from trusted sources'.",
                  'mk': 'Довербата во колегата не ја замена за проверката на изворот. Каде се '
                        'наоѓа: во делот „Само од доверливи извори”.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cili janë shenjat që një pajisje ka mbetur pa përditësuar? Zgjidhni të '
                   'gjitha opsionet që vlejnë.',
             'en': 'Which signs show that a device has not been updated? Select all options '
                   'that apply.',
             'mk': 'Кои се знаци дека еден уред не е ажуриран? Изберете ги сите точни '
                   'одговори.'},
  'scenario_md': {'sq': 'Në listën e kontrollit të muajit nuk ka asnjë shënim për përditësime, '
                        'edhe pse pajisjet kanë qenë në përdorim çdo ditë.',
                  'en': 'The monthly checklist has no note about updates, even though the '
                        'devices have been used every day.',
                  'mk': 'На месечниот контролен список нема ниту една забелешка за ажурирања, '
                        'иако уредите се користеле секој ден.'},
  'options': [{'label': {'sq': 'Njoftimi i përditësimit qëndron në ekran për javë të tërë',
                         'en': 'The update notice stays on the screen for whole weeks',
                         'mk': 'Известувањето за ажурирање останува на екранот со цели недели'},
               'correct': True},
              {'label': {'sq': 'Pajisja është ende versioni i parë i lëshimit të fabrikës',
                         'en': 'The device is still the very first release from the factory',
                         'mk': 'Уредот сè уште е првото фабричко издание'},
               'correct': True},
              {'label': {'sq': 'Pajisja ngarkohet vetëm me kabllo dhe jo pa kabllo',
                         'en': 'The device only charges with a cable and never wirelessly',
                         'mk': 'Уредот се полни само со кабел и никогаш безжично'},
               'correct': False},
              {'label': {'sq': 'Ekrani i pajisjes është i vogël',
                         'en': 'The screen of the device is small',
                         'mk': 'Екранот на уредот е мал'},
               'correct': False}],
  'explanation': {'sq': 'Versioni i vjetër dhe njoftimi i harruar janë shenjat. Ku gjendet: te '
                        'shembulli praktik i leksionit të parë.',
                  'en': 'The old version and the ignored notice are the signs. Find this: in '
                        'the practical example of the first lesson.',
                  'mk': 'Старата верзија и заборавеното известување се знаците. Каде се наоѓа: '
                        'во примерот од практиката во првиот лекс.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Një laptop pune i rinovuar vjen nga servisi ku u ndërrua disku. Në ekran '
                   'kërkohet një fjalëkalim që pronari nuk e njeh. Çfarë duhet bërë?',
             'en': 'A refurbished work laptop comes back from the service where its disk was '
                   'replaced. The screen asks for a password the owner does not know. What '
                   'should be done?',
             'mk': 'Реновиран работен лаптоп се враќа од сервисот каде што е заменен дискот. '
                   'На екранот се бара лозинка што сопственикот не ја знае. Што треба да се '
                   'направи?'},
  'scenario_md': {'sq': 'Zëvendësi i servisit thotë se mund ta zhbërthejë diskun me pak punë, '
                        'por kërkon një pagesë shtesë. Pronari ka ruajtur vetëm fjalëkalimin e '
                        'llogarisë, jo çelësin e kriptimit.',
                  'en': 'The service representative says the disk can be unlocked with a '
                        'little work, but asks for extra money. The owner has saved only the '
                        'account password, not the encryption key.',
                  'mk': 'Претставникот на сервисот вели дека дискот може да се отклучи со '
                        'малку работа, но бара дополнителни пари. Сопственикот го зачувал само '
                        'лозинката за сметката, не и клучот за шифрирање.'},
  'options': [{'label': {'sq': 'Të pranojë zgjidhjen e servisit dhe të marrë laptopin',
                         'en': 'To accept the service’s solution and take the laptop',
                         'mk': 'Да ја прифати решението на сервисот и да го земе лаптопот'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë çelësin nga pronari i mëparshëm ose nga kopja e '
                               'ruajtur e organizatës, dhe ta rrumbullakojë diskun nëse nuk '
                               'gjendet',
                         'en': 'To ask for the key from the previous owner or from the '
                               'organisation’s backup, and to wipe the disk if it cannot be '
                               'found',
                         'mk': 'Да го побара клучот од претходниот сопственик или од '
                               'резервната копија на организацијата, а ако не се најде, да го '
                               'избрише дискот'},
               'correct': True},
              {'label': {'sq': 'Të provojë disa fjalëkalime të zakonshme në fushën e '
                               'fjalëkalimit',
                         'en': 'To try a few common passwords in the password field',
                         'mk': 'Да проби неколку вообичаени лозинки во полето за лозинка'},
               'correct': False}],
  'explanation': {'sq': 'Çelësi i kriptimit nuk zbërthehet me përpjekje ose para. Ku gjendet: '
                        "te 'Kriptimi: diskut që nuk lexohet'.",
                  'en': 'An encryption key is not unlocked by effort or money. Find this: in '
                        "'Encryption: a disk nobody can read'.",
                  'mk': 'Клучот за шифрирање не се отвора со напор или со пари. Каде се наоѓа: '
                        'во делот „Шифрирање: диск што никој не може да го прочита”.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Nëse pajisja është e kriptuar dhe ka një bllokim të fortë, askush nuk mund '
                   'të lexojë mesazhet edhe nëse e heq pajisjen.',
             'en': 'If the device is encrypted and has a strong lock, nobody can read the '
                   'messages even if they take the device away.',
             'mk': 'Ако уредот е шифриран и има силно заклучување, никој не може да ги прочита '
                   'пораките дури и ако го однесе уредот.'},
  'scenario_md': {'sq': 'Telefoni është gjetur jashtë dhe pronari nuk e ka parë askënd tjetër '
                        'ta hapë atë para se të arrijë te ndihma e policisë.',
                  'en': 'The phone was found outside and the owner has not seen anyone else '
                        'open it before the police arrived.',
                  'mk': 'Телефонот е пронајден надвор и сопственикот не видел никој друг да го '
                        'отвори пред да пристигне полицијата.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': True},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': False}],
  'explanation': {'sq': 'Kriptimi mbulon edhe mesazhet, jo vetëm fotot. Ku gjendet: te '
                        "shembulli i fjalëkalimit në 'Kriptimi: diskut që nuk lexohet'.",
                  'en': 'Encryption covers the messages too, not only the photos. Find this: '
                        "in the password example in 'Encryption: a disk nobody can read'.",
                  'mk': 'Шифрирањето ги покрива и пораките, не само фотографиите. Каде се '
                        'наоѓа: во примерот со лозинката во „Шифрирање: диск што никој не може '
                        'да го прочита”.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Si mund ta mbani baterinë e telefonit në gjendje më të mirë? Zgjidhni të '
                   'gjitha opsionet që vlejnë.',
             'en': 'How can you keep the phone battery in better shape? Select all options '
                   'that apply.',
             'mk': 'Како да ја одржувате батеријата на телефонот во подобра состојба? Изберете '
                   'ги сите точни одговори.'},
  'scenario_md': {'sq': 'Telefoni gjithnjë ka qenë i lidhur në karikues gjatë natës dhe i lënë '
                        'në sallën e takimeve ku është nxehtë.',
                  'en': 'The phone has always been plugged in overnight and left in the '
                        'meeting room where it gets hot.',
                  'mk': 'Телефонот секогаш бил приключен преку ноќ и остануван во салата за '
                        'состаноци каде што е топло.'},
  'options': [{'label': {'sq': 'Mos e lërni të lidhur në 100% gjithë natën',
                         'en': 'Do not leave it charging at 100% all night',
                         'mk': 'Не го оставајте приключен на 100% цела ноќ'},
               'correct': True},
              {'label': {'sq': 'Mbajeni pajisjen larg nxehtësisë dhe diellit',
                         'en': 'Keep the device away from heat and direct sunlight',
                         'mk': 'Чувајте го уредот подалеку од топлина и сонце'},
               'correct': True},
              {'label': {'sq': 'Mbajeni gjithnjë në banja që të ftohet',
                         'en': 'Always keep it in the fridge to cool it down',
                         'mk': 'Секогаш чувајте го во фрижидер за да се олади'},
               'correct': False},
              {'label': {'sq': 'Lërini baterinë të shkarkuar plotësisht çdo javë',
                         'en': 'Let the battery drain completely once a week',
                         'mk': 'Нека батеријата да се разреди целосно секоја недела'},
               'correct': False}],
  'explanation': {'sq': 'Ngarkimi i vazhdueshëm dhe nxehtësia janë problemet kryesore. Ku '
                        "gjendet: te pika 4 e listës 'Kur nuk jeni pranë pajisjes'.",
                  'en': 'Constant charging and heat are the two real problems. Find this: in '
                        "point 4 of the list 'When you are away from the device'.",
                  'mk': 'Постојаното полнење и топлината се вистинските проблеми. Каде се '
                        'наоѓа: во точка 4 од листата „Кога сте надвор од уредот”.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili nga këto është rregulli më i sigurt kur duhet të punosh në rrjetin '
                   'publik të universitetit?',
             'en': 'Which of these is the safest rule when you have to work on a public '
                   'university network?',
             'mk': 'Која е најбезбедната правило кога треба да работите на јавната мрежа на '
                   'универзитетот?'},
  'scenario_md': {'sq': 'Biblioteka ofron një rrjet pa fjalëkalim dhe punonjësit janë në mesin '
                        'e një shumicës së nxënësve.',
                  'en': 'The library offers a network without a password, and employees are in '
                        'the middle of a crowd of students.',
                  'mk': 'Библиотеката нуди мрежа без лозинка, а вработените се наоѓаат меѓу '
                        'голем број студенти.'},
  'options': [{'label': {'sq': 'Të shkarkoni punën në telefon dhe të përdorni hotspot-in e tij',
                         'en': 'To move the work to your phone and use its hotspot',
                         'mk': 'Да ја пренесете работата на телефонот и да го користите '
                               'неговиот хотспот'},
               'correct': True},
              {'label': {'sq': 'Të përdorni rrjetin e universitetit me një fjalëkalim të '
                               'fortë, sepse fjalëkalimi e mbron çdo mashtrim',
                         'en': 'To use the university network with a strong password, because '
                               'the password blocks every deception',
                         'mk': 'Да ја користите мрежата на универзитетот со силна лозинка, '
                               'бидејќи лозинката ја блокира секоја измама'},
               'correct': False},
              {'label': {'sq': 'Të përdorni rrjetin e universitetit vetëm për lexim, sepse '
                               'leximi nuk ka rrezik',
                         'en': 'To use the university network for reading only, because '
                               'reading carries no risk',
                         'mk': 'Да ја користите мрежата на универзитетот само за читање, '
                               'бидејќи читањето носи нема ризик'},
               'correct': False},
              {'label': {'sq': 'Të kërkoni nga biblioteka një kod që ndryshohet çdo orë',
                         'en': 'To ask the library for a code that changes every hour',
                         'mk': 'Да побарате од библиотеката код што се менува секој час'},
               'correct': False}],
  'explanation': {'sq': 'Rrjeti publik nuk bëhet i sigurt me fjalëkalim. Ku gjendet: në pjesën '
                        '“Rregullat për të dhënat në rrjet publik”.',
                  'en': 'A public network does not become safe because of a password. Find '
                        'this: in the section “Rules for data on a public network”.',
                  'mk': 'Јавната мрежа не станува безбедна со лозинка. Каде се наоѓа: во делот '
                        '„Правила за податоците на јавна мрежа“.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cili nga këto masa zvogëlojnë rrezikun kur punoni në një rrjet të '
                   'panjohur? (zgjidh të gjitha që vlejnë)',
             'en': 'Which of these measures reduce the risk when you work on an unknown '
                   'network? (choose all that apply)',
             'mk': 'Кои од овие мерки ја намалуваат ризикот кога работите на непозната мрежа? '
                   '(изберете ги сите што важат)'},
  'scenario_md': {'sq': 'Gjatë një udhëtimi pune, pajisja duhet të lidhet me një rrjet që nuk '
                        'është ai i kompanisë.',
                  'en': 'During a work trip, the device has to connect to a network that is '
                        'not the company one.',
                  'mk': 'За време на деловно патување, уредот мора да се поврзе со мрежа што '
                        'не е компаниската.'},
  'options': [{'label': {'sq': 'Të lidheni vetëm pasi ta verifikoni emrin dhe pronarin e '
                               'rrjetit',
                         'en': 'To connect only after verifying the name and the owner of the '
                               'network',
                         'mk': 'Да се приклучите само по проверка на името и сопственикот на '
                               'мрежата'},
               'correct': True},
              {'label': {'sq': 'Të përdorni një VPN të besuar nga organizata juaj',
                         'en': 'To use a trusted VPN from your organisation',
                         'mk': 'Да користите доверлив VPN од вашата организација'},
               'correct': True},
              {'label': {'sq': 'Të shmangni hyrjen në llogaritë sensitive gjatë qëndrimit në '
                               'rrjet publik',
                         'en': 'To avoid signing in to sensitive accounts while on the public '
                               'network',
                         'mk': 'Да избегнувате најава на чувствителни сметки додека сте на '
                               'јавната мрежа'},
               'correct': True},
              {'label': {'sq': 'Të aktivizoni lidhjen automatike me çdo rrjet me emër të '
                               'njohur',
                         'en': 'To enable automatic connection to every known network name',
                         'mk': 'Да ја вклучите автоматската врска со секоја позната мрежа'},
               'correct': False}],
  'explanation': {'sq': 'Lidhja automatike e shmangur, ndërsa VPN-ja e besuar e shton. Ku '
                        'gjendet: në pjesën “Kur ndihmon dhe kur nuk ndihmon”.',
                  'en': 'Automatic joining removed, while a trusted VPN adds protection. Find '
                        'this: in the section “When it helps and when it does not”.',
                  'mk': 'Автоматското поврзување е отстрането, а доверливиот VPN додава '
                        'заштита. Каде се наоѓа: во делот „Кога помага и кога не помага“.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Një punonjëse në konferencë duhet të shkarkojë një skedar konfidencial nga '
                   'paneli i punës. Rrjeti i hotelit kërkon që të regjistroheni me email-in '
                   'tuaj përpara se të shfaqet interneti. Çfarë do t’i këshillonit ju?',
             'en': 'An employee at a conference must download a confidential file from the '
                   'work panel. The hotel network asks you to sign in with your email before '
                   'the internet appears. What would you advise?',
             'mk': 'Вработена на конференција мора да преземе доверлива датотека од работниот '
                   'панел. Хотелската мрежа бара да се најавите со вашата е-пошта пред да се '
                   'појави интернетот. Што би ѝ советувале?'},
  'scenario_md': {'sq': 'Prezantimi fillon pas një gjyshe dhe punonjësja ka vetëm një telefon '
                        'dhe një laptop.',
                  'en': 'The presentation starts in half an hour and the employee has only a '
                        'phone and a laptop.',
                  'mk': 'Презентацијата започнува за половина час, а вработената има само '
                        'телефон и лаптоп.'},
  'options': [{'label': {'sq': 'Të ndezë hotspot-in e telefonit dhe ta shkarkojë skedarin nga '
                               'paneli i punës atje',
                         'en': 'To switch on the phone hotspot and download the file from the '
                               'work panel there',
                         'mk': 'Да го вклучи хотспотот на телефонот и да ја преземе датотеката '
                               'од работниот панел таму'},
               'correct': True},
              {'label': {'sq': 'Të regjistrohet me email-in e punës që të kalojë më shpejt',
                         'en': 'To sign in with her work email to get through faster',
                         'mk': 'Да се најави со работната е-пошта за да помине побрзо'},
               'correct': False},
              {'label': {'sq': 'Të lidhet me rrjetin që ka emrin e hotelit, sepse skedari nuk '
                               'është i rëndësishëm',
                         'en': 'To join the network with the hotel’s name, because the file is '
                               'not important',
                         'mk': 'Да се приклучи на мрежата со името на хотелот, бидејќи '
                               'датотеката не е важна'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë nga një kolegë që ka qenë atje më parë kodin e '
                               'rrjetit',
                         'en': 'To ask a colleague who has been there before for the network '
                               'code',
                         'mk': 'Да побара од колега што порано бил таму мрежниот код'},
               'correct': False}],
  'explanation': {'sq': 'Të dhënat konfidenciale nuk kalojnë në rrjet të panjohur. Ku gjendet: '
                        'në pjesën “Rregullat për të dhënat në rrjet publik”.',
                  'en': 'Confidential data should not travel over an unknown network. Find '
                        'this: in the section “Rules for data on a public network”.',
                  'mk': 'Доверливите податоци не треба да патуваат низ непозната мрежа. Каде '
                        'се наоѓа: во делот „Правила за податоците на јавна мрежа“.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Një VPN e fsheh adresën tuaj të IP nga rrjeti publik dhe e kripton lidhjen '
                   'me serverin e VPN-së.',
             'en': 'A VPN hides your IP address from the public network and encrypts the '
                   'connection to the VPN server.',
             'mk': 'VPN ја крие вашата IP адреса од јавната мрежа и го шифрира поврзокот со '
                   'серверот на VPN.'},
  'scenario_md': {'sq': 'Në një rrjet publik pa kriptim, një VPN e vendos mes pajisjes dhe '
                        'serverit të vet.',
                  'en': 'On an unencrypted public network, a VPN places itself between the '
                        'device and its server.',
                  'mk': 'На нешифрана јавна мрежа, VPN се поставува меѓу уредот и серверот.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': True},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': False}],
  'explanation': {'sq': 'Tuneli i kriptuar fshihet nga rrjeti lokal. Ku gjendet: në pjesën '
                        '“Çfarë është VPN-ja”.',
                  'en': 'The encrypted tunnel is hidden from the local network. Find this: in '
                        'the section “What a VPN is”.',
                  'mk': 'Шифрираниот тунел е скриен од локалната мрежа. Каде се наоѓа: во '
                        'делот „Што е VPN“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Pse duhet përditësuar firmware-i i routerit të shtëpisë?',
             'en': 'Why should the firmware of the home router be updated?',
             'mk': 'Зошто треба да се ажурира фирмверот на домашниот рутер?'},
  'scenario_md': {'sq': 'Routeri punon normalisht dhe interneti nuk ka pasur probleme që në '
                        'fillim.',
                  'en': 'The router works normally and the internet has not had problems so '
                        'far.',
                  'mk': 'Рутерот работи нормално и интернетот до сега немал проблеми.'},
  'options': [{'label': {'sq': 'Sepse përditësimet mbyllin dobësitë e siguritet të zbuluara në '
                               'versionet e vjetra',
                         'en': 'Because updates close the security weaknesses found in old '
                               'versions',
                         'mk': 'Затоа што ажурирањата ги затвораат слабостите во безбедноста '
                               'откриени во старите верзии'},
               'correct': True},
              {'label': {'sq': 'Sepse përditësimet e bëjnë gjithmonë Wi-Fi-në më të shpejtë',
                         'en': 'Because updates always make the Wi-Fi faster',
                         'mk': 'Затоа што ажурирањата секогаш го забрзуваат Wi-Fi'},
               'correct': False},
              {'label': {'sq': 'Sepse firmware-i nuk nevojitet fare për routerët modernë',
                         'en': 'Because firmware is not needed at all for modern routers',
                         'mk': 'Затоа што фирмверот воопшто не е потребен за модерните рутери'},
               'correct': False},
              {'label': {'sq': 'Sepse përditësimet heqin nevojën e fjalëkalimit',
                         'en': 'Because updates remove the need for a password',
                         'mk': 'Затоа што ажурирањата ја отстрануваат потребата од лозинка'},
               'correct': False}],
  'explanation': {'sq': 'Versionet e vjetra kanë dobësi të njohura dhe të rregulluara. Ku '
                        'gjendet: në pjesën “Routeri i shtëpisë”.',
                  'en': 'Old versions carry known weaknesses that have been fixed. Find this: '
                        'in the section “The home router”.',
                  'mk': 'Старите версии носат познати слабости што се поправени. Каде се '
                        'наоѓа: во делот „Домашниот рутер“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Një punonjës duhet të ruajë një skedar me të dhëna të ndjeshme për një '
                   'projekt. Cila praktikë është më e përshtatshme?',
             'en': 'An employee needs to keep a file with sensitive data for a project. Which '
                   'practice is most appropriate?',
             'mk': 'Еден вработен треба да чува датотека со чувствителни податоци за еден '
                   'проект. Која практика е најсоодветна?'},
  'scenario_md': {'sq': 'Projekti zgjat gjatë javës dhe skedari duhet të editohet nga dy '
                        'anëtarë të ekipit.',
                  'en': 'The project stretches over a week and the file must be edited by two '
                        'team members.',
                  'mk': 'Проектот трае со недели и датотеката мора да се уредува од два члена '
                        'на тимот.'},
  'options': [{'label': {'sq': 'Të ruajtë në serverin e organizatës me qasje të kufizuar dhe '
                               'kriptim të aktivizuar',
                         'en': "To store it on the organisation's server with restricted "
                               'access and encryption enabled',
                         'mk': 'Да се чува на серверот на организацијата со ограничен пристап '
                               'и вклучено шифрирање'},
               'correct': True},
              {'label': {'sq': "Të ruajtë në emailin personal për t'i qasur nga kudo",
                         'en': 'To store it in personal email so it can be reached from '
                               'anywhere',
                         'mk': 'Да се чува во личната пошта за да има пристап од секаде'},
               'correct': False},
              {'label': {'sq': 'Të ruajtë në një stilol blu pa fjalëkalim, që të mos harrohet',
                         'en': 'To keep it on an unencrypted USB stick so it is not forgotten',
                         'mk': 'Да се чува на флеш меморија без шифрирање, за да не се '
                               'заборави'},
               'correct': False},
              {'label': {'sq': "T'i dërgohet të gjithëve anëtarëve të ekipit me mesazh",
                         'en': 'To send it to all team members by message',
                         'mk': 'Да им се испрати на сите членови на тимот по порака'},
               'correct': False}],
  'explanation': {'sq': 'Serveri i organizatës me qasje të kufizuar dhe kriptim ofron kontroll '
                        "të vazhdueshëm. Ku gjendet: leksionet 'Backup kundër sinkronizimit' "
                        "dhe 'Kriptimi i skedarëve'.",
                  'en': "The organisation's server with restricted access and encryption gives "
                        "continuous control. Find this: the 'Backup Versus Synchronisation' "
                        "and 'File Encryption' lessons.",
                  'mk': 'Серверот на организацијата со ограничен пристап и шифрирање дава '
                        'постојана контрола. Каде се наоѓа: уроките „Бекап наспроти '
                        'синхронизација“ и „Шифрирање на датотеките“.'}},
 {'type': 'multi',
  'points': 15,
  'prompt': {'sq': 'Cili elementë i planit të rimkërimit duhet të përcaktohen për backup-et?',
             'en': 'Which elements of the recovery plan must be defined for backups?',
             'mk': 'Кои елементи на планот за враќање треба да се дефинираат за бекапите?'},
  'scenario_md': {'sq': 'Një ekip po shkruan planin e rimkërimit për sistemin e dokumenteve '
                        'para se të ndërrojë platformën.',
                  'en': 'A team is writing the recovery plan for the document system before '
                        'switching platforms.',
                  'mk': 'Еден тим го пишува планот за враќање за системот на документи пред да '
                        'ја смени платформата.'},
  'options': [{'label': {'sq': 'Objektivi i kohës së rimkërimit (RTO)',
                         'en': 'The recovery time objective (RTO)',
                         'mk': 'Целта за време на враќање (RTO)'},
               'correct': True},
              {'label': {'sq': 'Objektivi i pikës së rimkërimit (RPO)',
                         'en': 'The recovery point objective (RPO)',
                         'mk': 'Целта за точка на враќање (RPO)'},
               'correct': True},
              {'label': {'sq': 'Një pronar i caktuar i backup-eve',
                         'en': 'A named owner for the backups',
                         'mk': 'Назначен сопственик на бекапите'},
               'correct': True},
              {'label': {'sq': 'Emrat e shtesave të dizajnit të rrjetit',
                         'en': 'The names of the network design consultants',
                         'mk': 'Имињата на консултантите за дизајн на мрежата'},
               'correct': False},
              {'label': {'sq': 'Lista e furnizuesve të pajisjeve të rrjetit',
                         'en': 'The list of network equipment suppliers',
                         'mk': 'Списокот на добавувачи на мрежна опрема'},
               'correct': False}],
  'explanation': {'sq': 'RTO, RPO dhe pronari i backup-eve janë elementet kryesore të planit. '
                        "Ku gjendet: leksioni 'Planifikimi i rikuperimit'.",
                  'en': 'RTO, RPO and a named backup owner are the core elements of the plan. '
                        "Find this: the 'Recovery Planning' lesson.",
                  'mk': 'RTO, RPO и назначениот сопственик на бекапите се главните елементи. '
                        'Каде се наоѓа: урокот „Планирање на враќање“.'}},
 {'type': 'scenario',
  'points': 15,
  'prompt': {'sq': 'Cila veprimi mbrojtës duhet ndërmarrë së pari në këtë situatë?',
             'en': 'Which protective action should be taken first in this situation?',
             'mk': 'Која заштитна постапка треба прво да се преземе во оваа ситуација?'},
  'scenario_md': {'sq': 'Të nesërmen, pak para se të nisë, punonjësi zbulon se një stilol blu '
                        'me listën e të dhënave të klientëve mungon nga tavolina e tij. Dosja '
                        'ishte plotësisht e fshehur në fund të tabelës.',
                  'en': 'Tomorrow morning, shortly before setting off, the employee notices '
                        'that a USB stick with the customer data list is missing from the '
                        'desk. The folder was fully visible at the bottom of the table.',
                  'mk': 'Утре наутро, нешто пред заминувањето, вработениот забележува дека '
                        'флеш меморија со списокот на податоци за клиенти ја нема на бирото. '
                        'Папката била целосно видлива на дното на масата.'},
  'options': [{'label': {'sq': 'Të raportojë menjëherë humbjen dhe të fshihë pajisjen nëse '
                               'gjendet, për ta kriptuar ose fshirë',
                         'en': 'Report the loss immediately and wipe the device if found, to '
                               'encrypt or erase it',
                         'mk': 'Да ја пријави загубата веднаш и да го избрише уредот ако се '
                               'најде, со шифрирање или чистење'},
               'correct': True},
              {'label': {'sq': 'Të presë disa ditë për të parë nëse dikush e kthen',
                         'en': 'Wait a few days to see whether someone returns it',
                         'mk': 'Да почека неколку дена да види дали некој го враќа'},
               'correct': False},
              {'label': {'sq': 'Të ndërrojë fjalëkalimin e llogarisë dhe të vazhdojë '
                               'normalisht',
                         'en': 'Change the account password and carry on as normal',
                         'mk': 'Да ја смени лозинката на сметката и да продолжи нормално'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë ndjesë në dyqanin e kartelave falas',
                         'en': "Look for the stick in the shop's free card display",
                         'mk': 'Да го бара уредот во излогот со бесплатни карти во '
                               'продавницата'},
               'correct': False}],
  'explanation': {'sq': 'Humbja e një pajisjeje me të dhëna kërkon raportim të menjëhershëm '
                        "dhe fshirje ose kriptim të saj. Ku gjendet: leksioni 'Rreziqet e "
                        "pajisjeve të jashtme'.",
                  'en': 'Losing a device with data requires immediate reporting and wiping or '
                        "encrypting it. Find this: the 'The Risks of External Devices' lesson.",
                  'mk': 'Загубата на уред со податоци бара итна пријава и бришење или '
                        'шифрирање. Каде се наоѓа: урокот „Ризиците од надворешни уреди“.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Është e vërtetë se një backup i ruajtur vetëm në të njëjtin vend me '
                   'origjinalin mbron nga një aksident i përbashkët.',
             'en': 'It is true that a backup kept in the same location as the original '
                   'protects against a shared accident.',
             'mk': 'Точно е дека бекап чуван на истото место со оригиналот се заштитува од '
                   'заедничка несреќа.'},
  'scenario_md': {'sq': 'Një ndërtesë reagon ndaj tymit dhe uji i fytij arrin deri te kati i '
                        'serverit.',
                  'en': 'A fire alarm triggers and the sprinkler water reaches the server '
                        'rack.',
                  'mk': 'Пожарната аларма се активира и водата од системот за гаснње стигнува '
                        'до серверскиот шкаф.'},
  'options': [{'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True},
              {'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False}],
  'explanation': {'sq': 'Prandaj rregulli 3-2-1 kërkon një kopije jashtë vendit. Ku gjendet: '
                        "leksioni 'Rregulli 3-2-1'.",
                  'en': 'That is why the 3-2-1 rule requires one copy offsite. Find this: the '
                        "'The 3-2-1 Rule' lesson.",
                  'mk': 'Затоа правилото 3-2-1 бара една копија надвор од просториите. Каде се '
                        'наоѓа: урокот „Правилото 3-2-1“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Një organizatë dëshiron të klasifikojë informacionin e saj. Cili shkallë '
                   'duhet të marrë informacioni që përmban të dhëna identitete të punonjësve?',
             'en': 'An organisation wants to classify its information. Which level should '
                   'information containing employee identity data receive?',
             'mk': 'Една организација сака да ја класифицира информацијата. На кое ниво треба '
                   'да биде информацијата што содржи податоци за идентификација на '
                   'вработените?'},
  'scenario_md': {'sq': 'Një tabelë përmban emrat, adresat dhe numrat e identifikimit të të '
                        'punësuarve.',
                  'en': 'A spreadsheet contains the names, addresses and identity numbers of '
                        'all employees.',
                  'mk': 'Една табела ги содржи имињата, адресите и идентификационите броеви на '
                        'сите вработени.'},
  'options': [{'label': {'sq': 'Të klasifikuar, me qasje të kufizuar dhe detyrime shtesë '
                               'mbrojtjeje',
                         'en': 'Classified, with restricted access and additional protection '
                               'duties',
                         'mk': 'Класифицирана, со ограничен пристап и дополнителни обврски за '
                               'заштита'},
               'correct': True},
              {'label': {'sq': 'Publike, sepse është informacion i punonjësve të brendshëm',
                         'en': 'Public, because it is internal employee information',
                         'mk': 'Јавна, бидејќи е тоа внатрешна информација за вработените'},
               'correct': False},
              {'label': {'sq': 'E pakualifikuar, sepse nuk është informacion për klientë',
                         'en': 'Unclassified, because it is not client information',
                         'mk': 'Некатегоризирана, бидејќи не е информација за клиенти'},
               'correct': False},
              {'label': {'sq': 'Të fshihet krejtësisht, sepse nuk duhet për asnjë punë',
                         'en': 'To be removed entirely, because it is needed for no work',
                         'mk': 'Да се отстрани целосно, бидејќи не е потребна за никаква '
                               'работа'},
               'correct': False}],
  'explanation': {'sq': 'Të dhënat e identitetit të punonjësve janë sensitive dhe kërkojnë '
                        "klasifikim dhe qasje të kufizuar. Ku gjendet: leksioni 'Çfarë është e "
                        "dhëna sensitive'.",
                  'en': 'Employee identity data is sensitive and requires classification and '
                        "restricted access. Find this: the 'What Sensitive Data Means' lesson.",
                  'mk': 'Податоците за идентификација на вработените се чувствителни и бараат '
                        'класификација и ограничен пристап. Каде се наоѓа: урокот „Што е '
                        'чувствителен податок“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cila masë mbron më shumë pas një incidenti që ka përfshirë një pajisje '
                   'personale?',
             'en': 'Which measure protects most after an incident involving a personal device?',
             'mk': 'Која мерка најмногу штити по инцидент кој вклучува личен уред?'},
  'scenario_md': {'sq': 'Pajisja personale u përdor për qasje në sistemin e punës me një '
                        'aplikacion që ruajte fjalëkalimin automatikisht.',
                  'en': 'The personal device was used to access the work system with an app '
                        'that stored the password automatically.',
                  'mk': 'Личниот уред се користел за пристап до работниот систем со апликација '
                        'што автоматски го чуваше лозинката.'},
  'options': [{'label': {'sq': 'Ndërprerja e sesioneve dhe ndërrimi i fjalëkalimeve të '
                               'ndërbytura',
                         'en': 'Terminating sessions and rotating the exposed credentials',
                         'mk': 'Прекинување на сесиите и промена на изложените податоци за '
                               'најава'},
               'correct': True},
              {'label': {'sq': 'Shpresimi se fjalëkalimi i personalit nuk u përdor në të '
                               'njëjtën kohë',
                         'en': 'Hoping the personal password is not reused elsewhere',
                         'mk': 'Надевајќи дека личната лозинка не се користи на друго место'},
               'correct': False},
              {'label': {'sq': 'Pastrimi i memories së shfletuesit nga pajisja personale',
                         'en': 'Clearing the browser cache on the personal device',
                         'mk': 'Чистење на кешот на прелистувачот на личниот уред'},
               'correct': False},
              {'label': {'sq': 'Ndryshimi i gjuhës së ndërfaqes së pajisjes',
                         'en': 'Changing the device interface language',
                         'mk': 'Промена на јазикот на интерфејсот на уредот'},
               'correct': False}],
  'explanation': {'sq': "Sesionet dhe kredencialet ndërrohen. Ku gjendet: te 'Çfarë bëhet "
                        "menjëherë'.",
                  'en': "Sessions and credentials are rotated. Find this: in 'What to do "
                        "immediately'.",
                  'mk': 'Сессиите и податоците за најава се менуваат. Каде се наоѓа: во „Што '
                        'да се прави веднаш“.'}},
 {'type': 'multi',
  'points': 15,
  'prompt': {'sq': 'Çfarë duhet përfshirë mesazhi i parë i raportit të incidentit?',
             'en': 'What should the first incident report message include?',
             'mk': 'Што треба да содржи првата порака за известување за инцидентот?'},
  'scenario_md': {'sq': 'Një punonjës raporton se ka parë një mesazh të çuditshëm që kërkonte '
                        'të ndërtohesh një punëtor i zyrës.',
                  'en': 'An employee reports seeing a strange message asking to set up an '
                        'office worker.',
                  'mk': 'Еден вработен известува дека видел чуден порака што барало да се '
                        'постави канцелариски работник.'},
  'options': [{'label': {'sq': 'Çfarë ndodhi dhe kur',
                         'en': 'What happened and when',
                         'mk': 'Што се случи и кога'},
               'correct': True},
              {'label': {'sq': 'Cilat pajisje dhe sisteme janë përfshirë',
                         'en': 'Which devices and systems are involved',
                         'mk': 'Кои уреди и системи се вклучени'},
               'correct': True},
              {'label': {'sq': 'Hapat e ndjekur ndërsa u vëzhguan faktet',
                         'en': 'The steps already taken while the facts were observed',
                         'mk': 'Чекорите што веќе се презентираа додека се забележуваа '
                               'фактите'},
               'correct': True},
              {'label': {'sq': 'Gjykime mbi krimin e mundshëm dhe fajësinë e mundshme',
                         'en': 'Judgements about the likely crime and likely culprit',
                         'mk': 'Проценки за веројатното прекршение и веројатниот виновник'},
               'correct': False}],
  'explanation': {'sq': "Faktet, pajisjet dhe hapat e ndjekur. Ku gjendet: te 'Hapat e parë "
                        "pas incidentit'.",
                  'en': "The facts, devices and steps taken. Find this: in 'First steps after "
                        "an incident'.",
                  'mk': 'Фактите, уредите и презентите чекори. Каде се наоѓа: во „Први чекори '
                        'по инцидентот“.'}},
 {'type': 'scenario',
  'points': 15,
  'prompt': {'sq': 'Si duhet të trajtohet një punonjës që ka shkarkuar një skedar konfidencial '
                   'jashtë organizatës?',
             'en': 'How should an employee who has downloaded a confidential file outside the '
                   'organisation be treated?',
             'mk': 'Како треба да се постапи со вработениот што презел доверлив документ '
                   'надвор од организацијата?'},
  'scenario_md': {'sq': 'Skedari përmban listën e pagave të punonjësve dhe u dërgua te një '
                        'adresë personale, por nuk u dërgua askund tjetër dhe nuk u hap nga '
                        'askush.',
                  'en': 'The file contains the payroll list and was sent to one personal '
                        'address, but was not forwarded further and was not opened by anyone.',
                  'mk': 'Датотеката содржи листа на плати на вработените и е испратена на една '
                        'лична адреса, но не е препратена понатаму и не е отворена од никој.'},
  'options': [{'label': {'sq': 'Me kënaqësi, sepse nuk ka pasur pasoja reale',
                         'en': 'With relief, because no real consequence occurred',
                         'mk': 'Со задоволство, бидејќи немало вистински последици'},
               'correct': False},
              {'label': {'sq': 'Si incident sigurie që kërkon hetim, edhe nëse nuk u dëmtua '
                               'asgjë',
                         'en': 'As a security incident requiring investigation, even if '
                               'nothing was harmed',
                         'mk': 'Како безбедносен инцидент што бара истрага, дури и ако ништо '
                               'не е оштетено'},
               'correct': True},
              {'label': {'sq': 'Si një gabim të zakonshëm pa nevojë për asnjë veprim',
                         'en': 'As an ordinary mistake requiring no action',
                         'mk': 'Како обична грешка без потреба за какво било дејство'},
               'correct': False},
              {'label': {'sq': 'Si problem i vetëm i performancës së punonjësit',
                         'en': 'As a performance issue only',
                         'mk': 'Само како праша на извршувањето на работата'},
               'correct': False}],
  'explanation': {'sq': "Përhapja e mundshme justifikon hetimin. Ku gjendet: te 'Shenjat "
                        "paralajmëruese'.",
                  'en': "Possible exposure justifies the investigation. Find this: in 'Warning "
                        "signs'.",
                  'mk': 'Можното ширење го оправдува истрагата. Каде се наоѓа: во „Знаци за '
                        'предупредување“.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Një ekip që mbulon një ndërmarrje duhet të ketë një plan të shkruar për '
                   'reagim ndaj incidentit me rolet e përcaktuara.',
             'en': 'A team covering an organisation must have a written incident response plan '
                   'with defined roles.',
             'mk': 'Екип што го покрива една организација мора да има писмен план за реагирање '
                   'при инцидент со дефинирани улоги.'},
  'scenario_md': {'sq': 'Ndërmarrja ka një listë kontakti dhe disa udhëzime të shkurtra për '
                        'rastet më të zakonshme, por asgjë për situatat komplekse.',
                  'en': 'The organisation has a contact list and brief notes for the most '
                        'common cases, but nothing for complex situations.',
                  'mk': 'Организацијата има контакт листа и кратки белешки за најчестите '
                        'случаи, но ништо за сложените ситуации.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': True},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': False}],
  'explanation': {'sq': "Pa rol të caktuar reagimi vonohet. Ku gjendet: te 'Hapat e parë pas "
                        "incidentit'.",
                  'en': "Without roles the response is delayed. Find this: in 'First steps "
                        "after an incident'.",
                  'mk': 'Без улоги реагирањето се одложува. Каде се наоѓа: во „Први чекори по '
                        'инцидентот“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Pse është e rëndësishme të krijohen role të qarta brenda ekipit të '
                   'sigurisë?',
             'en': 'Why is it important to create clear roles within the security team?',
             'mk': 'Зошто е важно да се создадат јасни улоги во тимот за безбедност?'},
  'scenario_md': {'sq': 'Gjatë një incidenti, tre njerëz thanë se do ta ndjekin rastin dhe '
                        'askush nuk e mori përgjegjësinë për veprimet e para.',
                  'en': 'During an incident, three people said they would handle the case and '
                        'nobody took ownership of the first actions.',
                  'mk': 'За време на инцидент, три лица рекле дека ќе го следат случајот и '
                        'никој не ја презел одговорноста за првите чекори.'},
  'options': [{'label': {'sq': 'Sepse kështu shmanget përsëritja e punës dhe humbja e kohës',
                         'en': 'Because it avoids duplicated work and lost time',
                         'mk': 'Затоа што се избегнуваат двојната работа и изгубеното време'},
               'correct': True},
              {'label': {'sq': 'Sepse ndajtja e roleve zvogëlon numrin e përgjigjeve të '
                               'nevojshme',
                         'en': 'Because splitting roles reduces the number of answers needed',
                         'mk': 'Затоа што делењето на улогите го намалува бројот на потребни '
                               'одговори'},
               'correct': False},
              {'label': {'sq': 'Sepse pa role askush nuk ka të drejtë të përdorë rrjetin',
                         'en': 'Because without roles nobody has the right to use the network',
                         'mk': 'Затоа што без улоги никој нема право да ја користи мрежата'},
               'correct': False},
              {'label': {'sq': 'Sepse rolet e qarta janë të detyrueshme vetëm për ekipin e '
                               'IT-së',
                         'en': 'Because clear roles are mandatory only for the IT team',
                         'mk': 'Затоа што јасните улоги се задолжителни само за ИТ тимот'},
               'correct': False}],
  'explanation': {'sq': "Qartësia e rolit shkurton kohën. Ku gjendet: te 'Hapat e parë pas "
                        "incidentit'.",
                  'en': "Role clarity shortens the time. Find this: in 'First steps after an "
                        "incident'.",
                  'mk': 'Јасноста на улогата го скратува времето. Каде се наоѓа: во „Први '
                        'чекори по инцидентот“.'}}]
