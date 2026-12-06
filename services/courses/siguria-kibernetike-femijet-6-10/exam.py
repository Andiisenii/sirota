"""Eksami i kursit — i gjeneruar nga tools/make_course_exam.py.

Përmbledhje e listave EXAM të moduleve (20 pyetje).
Mos e edito me dorë.
"""

EXAM = [{'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Sipas këtij moduli, fjalëkalimi është para së gjithash:',
             'en': 'According to this module, a password is above all:',
             'mk': 'Според овој модул, лозинката е пред сè:'},
  'options': [{'label': {'sq': 'Një fjalë i çuditshëm që fëmija e harron shpejt',
                         'en': 'A strange word the child forgets quickly',
                         'mk': 'Чуден збор што детето брзо го заборава'},
               'correct': False},
              {'label': {'sq': 'Një çelës personal që fëmija e mban mend dhe nuk e ndaj me '
                               'askënd',
                         'en': 'A personal key the child remembers and does not share with '
                               'anyone',
                         'mk': 'Личен клуч што детето го запаметува и не го дели со никого'},
               'correct': True},
              {'label': {'sq': "Një informacion që mund t'i tregohet çdo shoqes",
                         'en': 'Information that can be shown to every friend',
                         'mk': 'Информација што може да се покаже на секој пријател'},
               'correct': False},
              {'label': {'sq': 'Një gjë që ndryshon çdo ditë për shkak të lojërave',
                         'en': 'Something that changes every day because of games',
                         'mk': 'Нешто што се менува секој ден поради игрите'},
               'correct': False}],
  'explanation': {'sq': 'Fjalëkalimi është çelësi personal. Ku gjendet: fjalëkalimi është '
                        'çelësi yt.',
                  'en': 'The password is a personal key. Find this: the password is your key.',
                  'mk': 'Лозинката е личен клуч. Каде се наоѓа: делот за лозинката како '
                        'клуч.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cili janë tre gjërat që ndodhin me një foto të ndarë online?',
             'en': 'Which three things happen to a photo shared online?',
             'mk': 'Кои три работи се случуваат со фотографија што се споделува онлајн?'},
  'options': [{'label': {'sq': 'Mbetet te serveri, edhe pasi fshihet nga telefoni',
                         'en': 'It stays on the server, even after it is deleted from the '
                               'phone',
                         'mk': 'Останува на серверот, дури и по отстранувањето од телефонот'},
               'correct': True},
              {'label': {'sq': 'Mund të ruhet dhe të shihet nga njerëz që fëmija nuk i njeh',
                         'en': 'It can be saved and seen by people the child does not know',
                         'mk': 'Може да се зачува и да ја видат луѓе што детето не ги зна'},
               'correct': True},
              {'label': {'sq': 'Shfaqet te shumë ekrane njëkohësisht pas postimit',
                         'en': 'It appears on many screens at the same time after posting',
                         'mk': 'Се појавува на многу екрани истовремено по објавата'},
               'correct': True},
              {'label': {'sq': 'Zhduket vetë pas një ore pasi është postuar',
                         'en': 'It disappears on its own an hour after posting',
                         'mk': 'Исчезнува сама по еден час од објавата'},
               'correct': False}],
  'explanation': {'sq': 'Tri gjërat që ndodhin me foton. Ku gjendet: çfarë ndodh me një foto '
                        'që ndahet.',
                  'en': 'The three things that happen to the photo. Find this: what happens to '
                        'a shared photo.',
                  'mk': 'Трите работи што се случуваат со фотографијата. Каде се наоѓа: делот '
                        'за споделената фотографија.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Fëmija 9 vjeç bën një llogari të re në një lojë dhe vendos një fjalëkalim '
                   'që e harron menjëherë. Çfarë duhet bërë?',
             'en': 'The 9-year-old makes a new account in a game and sets a password she '
                   'forgets at once. What should be done?',
             'mk': 'Детето на 9 години создава нова сметка во игра и поставува лозинка што ја '
                   'заборава веднаш. Што треба да се прави?'},
  'scenario_md': {'sq': 'Fëmija ka fjalëkalimin e llogarisë së lojës, por jo të email-it. '
                        'Prindi e di që email-i është më i rëndësishëm.',
                  'en': 'The child has the password of the game account, but not of the email. '
                        'The parent knows that the email is more important.',
                  'mk': 'Детето го има лозинката за игровата сметка, но не и за е-поштата. '
                        'Родителот знае дека е-поштата е поважна.'},
  'options': [{'label': {'sq': 'Fëmija të provojë një fjalëkalim pas tjetrit derisa të gjejë '
                               'atë të duarin',
                         'en': 'The child tries one password after another until she finds the '
                               'right one',
                         'mk': 'Детето да проба една лозинка по друга сè додека не ја најде '
                               'вистинската'},
               'correct': False},
              {'label': {'sq': "Fëmija të mos kërkojë ndihmë në internet, por t'i thotë "
                               'prindit dhe të ndryshojë fjalëkalimin nga kontrolli i '
                               'llogarisë',
                         'en': 'The child does not ask for help on the internet, but tells the '
                               'parent and changes the password from the account settings',
                         'mk': 'Детето да не бара помош на интернет, туку да му каже на '
                               'родителот и да ја промени лозинката од поставките на сметката'},
               'correct': True},
              {'label': {'sq': 'Fëmija të ndajë fjalëkalimin me një shok që e kupton gjithçka',
                         'en': 'The child shares the password with a friend who understands '
                               'everything',
                         'mk': 'Детето да ја сподели лозинката со пријател што разбира сè'},
               'correct': False},
              {'label': {'sq': 'Prindi të ndryshojë gjithçka dhe të mos i thotë asgjë fëmijës',
                         'en': 'The parent changes everything and tells the child nothing',
                         'mk': 'Родителот да промени сè и да не му каже ништо на детето'},
               'correct': False}],
  'explanation': {'sq': 'Ndihmë nga i rritur dhe ndërrim i fjalëkalimit. Ku gjendet: kur e '
                        'harron fjalëkalimin.',
                  'en': 'Help from an adult and a password reset. Find this: when you forget '
                        'the password.',
                  'mk': 'Помош од возрасен и промена на лозинката. Каде се наоѓа: делот кога '
                        'се ја заборава лозинката.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Një postim publik mund të shihet edhe nga njerëz që fëmija nuk i njeh.',
             'en': 'A public post can be seen even by people the child does not know.',
             'mk': 'Јавна објава може да ја видат и луѓе што детето не ги зна.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': True},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': False}],
  'explanation': {'sq': 'Postimi publik shihet nga kushdo. Ku gjendet: kush mund ta shohë.',
                  'en': 'A public post is seen by anyone. Find this: who can see it.',
                  'mk': 'Јавната објава ја гледаат сите. Каде се наоѓа: делот кој може да ја '
                        'види.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili është rregulli më i thjeshtë për një fëmijë që takon njerëz në '
                   'internet?',
             'en': 'What is the simplest rule for a child who meets people online?',
             'mk': 'Кој е наједноставниот правило за дете што се среќава со луѓе на интернет?'},
  'options': [{'label': {'sq': 'Çdokush që nuk e njeh personalisht është i panjohur, edhe me '
                               'emër të ri ose me pretendim se është i besuar',
                         'en': 'Anyone she does not know in person is a stranger, even with a '
                               'new name or a claim to be trusted',
                         'mk': 'Секој кого не го зна лично е непознат, дури и со ново име или '
                               'со тврдење дека е доверлив'},
               'correct': True},
              {'label': {'sq': 'Vetëm njerëzit me foto profili janë të sigurt',
                         'en': 'Only people with a profile photo are safe',
                         'mk': 'Само луѓето со фотографија на профилот се безбедни'},
               'correct': False},
              {'label': {'sq': 'Njerëzit që shkruajnë pak janë më të sigurt se ata që '
                               'shkruajnë shumë',
                         'en': 'People who write little are safer than those who write a lot',
                         'mk': 'Луѓето што пишуваат малку се посигурни од оние што пишуваат '
                               'многу'},
               'correct': False},
              {'label': {'sq': 'Nëse dikush thotë se është mësues, ai është i sigurt',
                         'en': 'If someone says he is a teacher, he is safe',
                         'mk': 'Ако некој вели дека е наставник, тој е безбеден'},
               'correct': False}],
  'explanation': {'sq': 'Rregulli i vetëm për të panjohurit. Ku gjendet: kur një i rritur bën '
                        'kontakt.',
                  'en': 'One rule for strangers. Find this: when an adult makes contact.',
                  'mk': 'Едно правило за непознатите. Каде се наоѓа: делот кога возрасен се '
                        'вклучува.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili është hapi i parë për të vendosur rregullat e ekranit në familje?',
             'en': 'What is the first step to set the screen rules in a family?',
             'mk': 'Koј е првиот чекор за поставување на правилата за екранот во семејството?'},
  'options': [{'label': {'sq': 'Të vendoset rregulli vetëm nga prindi, në fund të javës',
                         'en': 'To set the rule only by the parent, at the end of the week',
                         'mk': 'Да се постави правилото само од родителот, на крајот од '
                               'неделата'},
               'correct': False},
              {'label': {'sq': 'Të zgjidhet bashkë me fëmijën dhe të shkruhet në fletore',
                         'en': 'To choose it together with the child and to write it in the '
                               'notebook',
                         'mk': 'Да се избере заедно со детето и да се запише во тетратка'},
               'correct': True},
              {'label': {'sq': 'Të mos përdoret fare ekrani gjatë javës',
                         'en': 'Not to use the screen at all during the week',
                         'mk': 'Да не се користи екранот воопшто во текот на неделата'},
               'correct': False},
              {'label': {'sq': 'Të pranohet çdo kërkesë e fëmijës për lojë',
                         'en': 'To accept every request from the child for games',
                         'mk': 'Да се прифати секое барање на детето за игра'},
               'correct': False}],
  'explanation': {'sq': 'Rregulli shkruhet bashkë me fëmijën. Ku gjendet: gjumi dhe rregullat '
                        'e zgjedhura bashkë.',
                  'en': 'The rule is written together with the child. Find this: the sleep and '
                        'rules chosen together part.',
                  'mk': 'Правилото се запишува заедно со детето. Каде се наоѓа: делот за сон и '
                        'заедно избраните правила.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': "Çfarë duhet të bëjë fëmija para se të takojë një 'miku' online?",
             'en': "What should the child do before meeting an online 'friend'?",
             'mk': 'Што треба да стори детето пред да се сретне со „пријател“ онлајн?'},
  'options': [{'label': {'sq': 'Të pyesë sa vjeç është personi',
                         'en': 'To ask how old the person is',
                         'mk': 'Да праша на колку години е човекот'},
               'correct': True},
              {'label': {'sq': 'Të mos takohet vetëm me të',
                         'en': 'Not to meet him alone',
                         'mk': 'Да не се среќава сама со него'},
               'correct': True},
              {'label': {'sq': "T'i thonë prindit për takimin",
                         'en': 'To tell a parent about the meeting',
                         'mk': 'Да му каже на родителот за средбата'},
               'correct': True},
              {'label': {'sq': 'Të kërkojë fjalëkalimin e prindit që të hyjë në llogari',
                         'en': "To ask for the parent's password to enter the account",
                         'mk': 'Да го побара лозинката на родителот за да влезе во сметката'},
               'correct': False}],
  'explanation': {'sq': 'Mosha, takimi vetëm dhe prindi. Ku gjendet: rregulli i moshës para '
                        'takimit.',
                  'en': 'Age, no meeting alone and the parent. Find this: the age rule before '
                        'meeting part.',
                  'mk': 'Возраста, без средба сами и родителот. Каде се наоѓа: делот за '
                        'правилото за возраста пред средбата.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Dikush në lojë i thotë fëmijës se, nëse nuk dërgon një foto, e përjashton '
                   'nga lojë. Çfarë duhet bërë?',
             'en': 'Someone in the game tells the child that if she does not send a photo, she '
                   'will be banned from the game. What should be done?',
             'mk': 'Некој во играта и вели на детето дека ако не испрати фотографија, ќе биде '
                   'изгана од играта. Што треба да се прави?'},
  'scenario_md': {'sq': 'Fëmija 9 vjeç ndodhet në një lojë online. Një përfolës i ri kërkon '
                        'një foto dhe kërcënon se do ta largojë nga lojë.',
                  'en': 'The 9-year-old is inside an online game. A new player asks for a '
                        'photo and threatens to ban her from the game.',
                  'mk': 'Детето на 9 години е во онлајн игра. Нов играч бара фотографија и се '
                        'заканува дека ќе ја изгани од играта.'},
  'options': [{'label': {'sq': 'Të dërgojë foton, që të mos mërzitet në lojë',
                         'en': 'To send the photo, so she is not upset in the game',
                         'mk': 'Да ја испрати фотографијата, за да не се разочари во играта'},
               'correct': False},
              {'label': {'sq': "Të thonë jo, të mos dërgojë foto dhe t'i thonë menjëherë "
                               'prindit',
                         'en': 'To say no, not to send the photo and to tell a parent at once',
                         'mk': 'Да каже не, да не ја испрати фотографијата и веднаш да му каже '
                               'на родителот'},
               'correct': True},
              {'label': {'sq': 'Të kërkojë ndjesë nga prindi për ta dërguar',
                         'en': 'To beg the parent to send it',
                         'mk': 'Да го моли родителот да ја испрати'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë që të ndryshojnë rregullin e lojës për këtë rast',
                         'en': 'To ask for the game rule to be changed for this case',
                         'mk': 'Да побара промена на правилото на играта за овој случај'},
               'correct': False}],
  'explanation': {'sq': 'Jo, pa foto, dhe prindi menjëherë. Ku gjendet: kur dikush kërkon '
                        'foto.',
                  'en': 'No, no photo, and a parent at once. Find this: when someone asks for '
                        'a photo part.',
                  'mk': 'Не, без фотографија, и веднаш родителот. Каде се наоѓа: делот кога '
                        'некој бара фотографија.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Fëmija ka faj nëse një i rritur e kërkon për një foto online.',
             'en': 'The child is at fault if a grown-up asks her for a photo online.',
             'mk': 'Детето е виновно ако возрасен ја побара фотографија онлајн.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Fajin e ka i rrituri që e kërkoi. Ku gjendet: çfarë nuk është faj i '
                        'fëmijës.',
                  'en': 'The fault is the grown-up who asked. Find this: what is not the '
                        "child's fault part.",
                  'mk': 'Вината е на возрасниот што го побара. Каде се наоѓа: делот за тоа што '
                        'не е вина на детето.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Fëmija i thonë prindit se diçka ndodhi online dhe nuk i pëlqeu. Çfarë '
                   'duhet bërë prindi?',
             'en': 'The child tells the parent that something happened online and she did not '
                   'like it. What should the parent do?',
             'mk': 'Детето му кажува на родителот дека нешто се случило онлајн и не му се '
                   'допаднало. Што треба да прави родителот?'},
  'options': [{'label': {'sq': 'Të thotë se çdo gjë është e mirë dhe të kalohet',
                         'en': 'To say that everything is fine and to leave it',
                         'mk': 'Да каже дека сè е добро и да помине'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë që fëmija ta zgjidhë vetë',
                         'en': 'To ask the child to handle it alone',
                         'mk': 'Да го побара детето само да го реши'},
               'correct': False},
              {'label': {'sq': 'Të dëgjojë, të falënderojë për thënien dhe të ndihmojë të '
                               'raportohet',
                         'en': 'To listen, to thank the child for telling and to help report '
                               'it',
                         'mk': 'Да слушне, да му заблагодари што кажал и да помогне да се '
                               'пријави'},
               'correct': True},
              {'label': {'sq': 'Të heqë internetin për një muaj të tërë',
                         'en': 'To take away the internet for a whole month',
                         'mk': 'Да му ја одземе интернетот за цел месец'},
               'correct': False}],
  'explanation': {'sq': "Dëgjojmë, falënderojmë, ndihmojmë. Ku gjendet: si t'i thuash një të "
                        'rrituri.',
                  'en': 'We listen, we thank, we help. Find this: how to tell a trusted adult '
                        'part.',
                  'mk': 'Слушаме, благодариме, помагаме. Каде се наоѓа: делот како да му кажеш '
                        'на доверлив возрасен.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cili është rregulli më i thjeshtë për një llogari të panjohur në internet?',
             'en': 'What is the simplest rule for an unknown account online?',
             'mk': 'Кој е наједноставниот правило за непозната сметка онлајн?'},
  'options': [{'label': {'sq': 'Çdo llogari e panjohur mbetet e panjohur',
                         'en': 'Every unknown account stays unknown',
                         'mk': 'Секоја непозната сметка останува непозната'},
               'correct': True},
              {'label': {'sq': 'Llogaritë me foto të bukur janë më të sigurta',
                         'en': 'Accounts with nice photos are safer',
                         'mk': 'Сметките со убави фотографии се посигурни'},
               'correct': False},
              {'label': {'sq': 'Nëse mesazhi përmend emrin e shkollës, llogaria është e sigurt',
                         'en': 'If the message mentions the school name, the account is safe',
                         'mk': 'Ако пораката го споменува името на училиштето, сметката е '
                               'безбедна'},
               'correct': False},
              {'label': {'sq': 'Llogari të re hapen vetëm nëse kemi një mik të madh',
                         'en': 'New accounts are opened only if we have an older friend',
                         'mk': 'Нови сметки се отвораат само ако имаме поголем пријател'},
               'correct': False}],
  'explanation': {'sq': 'Rregulli i vetëm vlen për çdo llogari. Ku gjendet: një llogari me '
                        'foto të huaj.',
                  'en': 'One rule for every account. Find this: the account with a foreign '
                        'photo.',
                  'mk': 'Едно правило важи за секоја сметка. Каде се наоѓа: сметката со туѓа '
                        'фотографија.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': "Cilat nga këto nuk duhet t'i japë fëmija askujt?",
             'en': 'Which of these must the child not give to anyone?',
             'mk': 'Кои од овае не смее да му ги даде детето на никој?'},
  'options': [{'label': {'sq': 'Emrin e plotë', 'en': 'The full name', 'mk': 'Целосното име'},
               'correct': True},
              {'label': {'sq': 'Adresën e shtëpisë',
                         'en': 'The home address',
                         'mk': 'Адресата на куќата'},
               'correct': True},
              {'label': {'sq': 'Fjalëkalimin e llogarisë',
                         'en': 'The account password',
                         'mk': 'Лозинката на сметката'},
               'correct': True},
              {'label': {'sq': 'Përgjigjen jo, faleminderit',
                         'en': 'The answer: no, thank you',
                         'mk': 'Одговорот: не, благодарам'},
               'correct': False}],
  'explanation': {'sq': 'Këto tre nuk ndahen me askënd. Ku gjendet: çfarë nuk bën një fëmijë '
                        'dhe një fjalëkalim për çdo llogari.',
                  'en': 'These three are not shared with anyone. Find this: what a child does '
                        'not do and one password for every account.',
                  'mk': 'Овие три не се споделуваат со никој. Каде се наоѓа: делот што не '
                        'прави детето и една лозинка за секоја сметка.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Fëmija ka vendosur të njëjtin fjalëkalim për lojën, për email-in dhe për '
                   'një faqe ku hyr. Prindin e njofton se dikush i ka thënë fjalëkalimin. '
                   'Çfarë duhet bërë?',
             'en': 'The child used the same password for the game, for the email and for a '
                   'page where she logs in. The parent is told that someone has said the '
                   'password. What should be done?',
             'mk': 'Детето ја користеше истата лозинка за играта, за имејлот и за страница на '
                   'која се најавува. Родителот го известува дека некој го изговорил зборот. '
                   'Што треба да се прави?'},
  'scenario_md': {'sq': 'Fëmija ka përdorur të njëjtin fjalëkalim në tri vende të ndryshme. '
                        'Dikush në internet e ka thënë fjalëkalimin e saj dhe prindi e merr '
                        'vesh.',
                  'en': 'The child used the same password in three different places. Someone '
                        'online has said her password and the parent finds out.',
                  'mk': 'Детето ја користеше истата лозинка на три различни места. Некој '
                        'онлајн го изговорил нејзиниот збор и родителот дознава.'},
  'options': [{'label': {'sq': 'Të ndryshojë vetëm fjalëkalimin e lojës',
                         'en': 'To change only the password of the game',
                         'mk': 'Да се смени само лозинката на играта'},
               'correct': False},
              {'label': {'sq': 'Të ndryshohen të gjitha llogaritë me fjalëkalim të ri, sepse '
                               'fjalëkalimi ishte përdorur kudo',
                         'en': 'To change all the accounts with a new password, because the '
                               'password was used everywhere',
                         'mk': 'Да се сменат сите сметки со нова лозинка, бидејќи лозинката '
                               'била користена секаде'},
               'correct': True},
              {'label': {'sq': 'Të mos bëhet asgjë, sepse fjalëkalimi nuk ka rëndësi',
                         'en': 'To do nothing, because the password does not matter',
                         'mk': 'Да не се прави ништо, бидејќи лозинката не е важна'},
               'correct': False},
              {'label': {'sq': 'Të përdoret i njëjti fjalëkalim për të gjitha, por më i gjatë',
                         'en': 'To use the same password for everything, but longer',
                         'mk': 'Да се користи истата лозинка за сè, но подолга'},
               'correct': False}],
  'explanation': {'sq': 'Çdo llogari merr fjalëkalim të ndryshëm. Ku gjendet: një fjalëkalim '
                        'për çdo llogari.',
                  'en': 'Every account gets a different password. Find this: one password for '
                        'every account.',
                  'mk': 'Секоја сметка добива своја лозинка. Каде се наоѓа: делот за една '
                        'лозинка за секоја сметка.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Emri i plotë i fëmijës duhet përdorur kudo ku faqja e kërkon, edhe nëse '
                   'nuk i duhet.',
             'en': "The child's full name must be used wherever a page asks for it, even if it "
                   'is not needed.',
             'mk': 'Целосното име на детето треба да се користи секаде каде што го бара '
                   'страницата, дури и ако не е потребно.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Emri i plotë duhet vetëm aty ku është i nevojshëm. Ku gjendet: ku '
                        "duhet t'i përdorim emrin e plotë.",
                  'en': 'The full name is needed only where it is asked for. Find this: where '
                        'to use the full name.',
                  'mk': 'Целосното име е потребно само таму каде што се бара. Каде се наоѓа: '
                        'делот каде да го користиме целосното име.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Çfarë duhet të bëjë fëmija kur diçka e bën të ndihet pasigurt?',
             'en': 'What should the child do when something makes her feel unsafe?',
             'mk': 'Што треба да прави детето кога нешто ја насочува небезбедно?'},
  'options': [{'label': {'sq': 'Të fshihet dhe të mos thotë asgjë askujt',
                         'en': 'To hide and not tell anybody',
                         'mk': 'Да се скрие и на никој да не кажува ништо'},
               'correct': False},
              {'label': {'sq': 'Të thërretë një të rritur të besuar',
                         'en': 'To call a trusted adult',
                         'mk': 'Да повика доверлив возрасен'},
               'correct': True},
              {'label': {'sq': 'Të provojë vetë ta zgjidhë problemin',
                         'en': 'To try to solve the problem alone',
                         'mk': 'Да се обиде сама да го реши проблемот'},
               'correct': False},
              {'label': {'sq': 'Të presë të ketë rastin më vonë',
                         'en': 'To wait for a better moment',
                         'mk': 'Да почека да се појави подобар момент'},
               'correct': False}],
  'explanation': {'sq': 'Në krizë fëmija thërret një të rritur të besuar. Ku gjendet: ku '
                        'ndihet në krizë.',
                  'en': 'In a crisis the child calls a trusted adult. Find this: the part '
                        'about feeling in danger.',
                  'mk': 'Во криза детето повикува доверлив возрасен. Каде се наоѓа: делот кога '
                        'се чувствува небезбедно.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Pse fëmija i tregon prindit çfarë bën në internet?',
             'en': 'Why does the child show the parent what he does online?',
             'mk': 'Зошто детето му покажува на родителот што прави онлајн?'},
  'options': [{'label': {'sq': 'Sepse prindi e kontrollon çdo ditë',
                         'en': 'Because the parent checks every day',
                         'mk': 'Бидејќи родителот го контролира секој ден'},
               'correct': False},
              {'label': {'sq': 'Sepse besimi e mban të sigurt',
                         'en': 'Because trust keeps him safe',
                         'mk': 'Затоа довербата го чува безбеден'},
               'correct': True},
              {'label': {'sq': "Sepse prindi duhet t'i shohë të gjitha",
                         'en': 'Because the parent must see everything',
                         'mk': 'Бидејќи родителот мора да види сè'},
               'correct': False},
              {'label': {'sq': 'Sepse fëmija nuk ka punë tjetër',
                         'en': 'Because the child has nothing else to do',
                         'mk': 'Бидејќи детето нема друго работа'},
               'correct': False}],
  'explanation': {'sq': "Besimi ka rëndësi në të dyja anët. Ku gjendet: t'i tregosh prindit "
                        'çfarë bën.',
                  'en': 'Trust matters on both sides. Find this: showing your parent what you '
                        'do.',
                  'mk': 'Довербата е важна на двете страни. Каде се наоѓа: му покажуваш на '
                        'родителот што правиш.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat nga këto janë veprime të sigurta kur diçka në internet nuk duket e '
                   'mirë?',
             'en': 'Which of these are safe steps when something online does not look right?',
             'mk': 'Кои од овае се безбедни постапки кога нешто онлајн не изгледа добро?'},
  'options': [{'label': {'sq': "T'i thotë prindit ose mësuesit",
                         'en': 'To tell a parent or the teacher',
                         'mk': 'Да му каже на родител или на наставник'},
               'correct': True},
              {'label': {'sq': 'Të mos hapë lidhjen që vjen',
                         'en': 'To not open the link that comes',
                         'mk': 'Да не го отвори линкот што доаѓа'},
               'correct': True},
              {'label': {'sq': 'Të mos paguajë dhuratë me para të vërteta',
                         'en': 'To not pay for gifts with real money',
                         'mk': 'Да не плати подароци со вистински пари'},
               'correct': True},
              {'label': {'sq': 'Të paguajë dhuratën për ta marrë më shpejt',
                         'en': 'To pay for the gift to get it faster',
                         'mk': 'Да плати подарокот за да го добие побрзо'},
               'correct': False}],
  'explanation': {'sq': 'Këto tri janë veprime të sigurta. Ku gjendet: mesazhi që vjen në '
                        'shkollë dhe kur lojë ndalohet për siguri.',
                  'en': 'These three are safe steps. Find this: the message that arrives at '
                        'school and when the game stops for safety.',
                  'mk': 'Овие три се безбедни постапки. Каде се наоѓа: пораката што '
                        'пристигнува во училиште и кога играта се запостува заради '
                        'безбедност.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Në tabletin e klasës vjen një mesazh nga një llogari e panjohur që ofron '
                   'një dhuratë falas, por kërkon që fëmija të hyjë me emrin e shkollës. Çfarë '
                   'duhet bërë?',
             'en': 'On the class tablet a message arrives from an unknown account that offers '
                   'a free gift, but asks the child to log in with the school name. What '
                   'should be done?',
             'mk': 'На таблетот во одделението пристигнува порака од непозната сметка што нуди '
                   'бесплатен подарок, но бара од детето да се најави со името на училиштето. '
                   'Што треба да се прави?'},
  'scenario_md': {'sq': 'Mesazhi vjen gjatë orës së mësimit. Nxënësi e sheh mesazhin në ekran '
                        'dhe e tregon mësuesit. Mësuesi nuk e njeh këtë llogari.',
                  'en': 'The message arrives during the lesson. The student sees it on the '
                        'screen and shows the teacher. The teacher does not know this account.',
                  'mk': 'Пораката пристигнува за време на часот. Ученикот ја гледа пораката на '
                        'екранот и му ја покажува на наставникот. Наставникот не ја зна таа '
                        'сметка.'},
  'options': [{'label': {'sq': 'Të shkruajë emrin e shkollës për të marrë dhuratën',
                         'en': 'To type the school name to get the gift',
                         'mk': 'Да го запише името на училиштето за да го добие подарокот'},
               'correct': False},
              {'label': {'sq': 'Të mos thotë mësuesit, sepse është vetëm një dhuratë',
                         'en': 'To not tell the teacher, because it is only a gift',
                         'mk': 'Да не му каже на наставникот, бидејќи е само подарок'},
               'correct': False},
              {'label': {'sq': 'Të mos shkruajë emrin, të mos hapë lidhjen dhe ta tregojë '
                               'menjëherë prindit',
                         'en': 'To not type the name, to not open the link and to show it to '
                               'the parent at once',
                         'mk': 'Да не го запише името, да не го отвори линкот и веднаш да ја '
                               'покаже на родителот'},
               'correct': True},
              {'label': {'sq': 'Të kërkojë nga shoku ta provojë lidhjen',
                         'en': 'To ask the friend to try the link',
                         'mk': 'Да побара од пријателот да го проба линкот'},
               'correct': False}],
  'explanation': {'sq': 'Mësuesi e shikon çështjen me nxënësin dhe i thotë prindit. Ku '
                        'gjendet: mesazhi që vjen në shkollë.',
                  'en': 'The teacher looks at the case with the student and tells the parent. '
                        'Find this: the message that arrives at school.',
                  'mk': 'Наставникот го разгледува случајот со ученикот и му кажува на '
                        'родителот. Каде се наоѓа: пораката што пристигнува во училиште.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Brenda një loje online, një monedhë mund të bëjë blerje me para të '
                   'vërteta.',
             'en': 'Inside an online game, a coin can make purchases with real money.',
             'mk': 'Во една онлајн игра, една монета може да направи купувања со вистински '
                   'пари.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Gjërat që ndodhin brenda lojës nuk janë të vërteta. Ku gjendet: çfarë '
                        'zgjedh dhe çfarë nuk ndodh.',
                  'en': 'Things that happen inside the game are not real. Find this: what to '
                        'pick and what does not happen.',
                  'mk': 'Работите што се случуваат во играта не се вистински. Каде се наоѓа: '
                        'што се избира и што не се случува.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Kur rregulli i prindit duhet ndryshuar, çfarë bëhet?',
             'en': 'When the rule of the parent has to change, what is done?',
             'mk': 'Кога правилото на родителот треба да се промени, што се прави?'},
  'options': [{'label': {'sq': 'Ndryshohet bashkë me prindin, me fjalë të qarta',
                         'en': 'It is changed together with the parent, with clear words',
                         'mk': 'Се менува заедно со родителот, со јасни зборови'},
               'correct': True},
              {'label': {'sq': 'Fëmija e ndryshon vetëm, pa folur',
                         'en': 'The child changes it alone, without talking',
                         'mk': 'Детето го менува само, без да зборува'},
               'correct': False},
              {'label': {'sq': 'Prindi e ndryshon nëse e dëshiron',
                         'en': 'The parent changes it if she wants to',
                         'mk': 'Родителот го менува ако сака'},
               'correct': False},
              {'label': {'sq': 'Rregullat nuk ndryshohen kurrë',
                         'en': 'Rules never change',
                         'mk': 'Правилата никогаш не се менуваат'},
               'correct': False}],
  'explanation': {'sq': 'Ndryshimi bëhet së bashku, me fjalë të qarta. Ku gjendet: kur '
                        'rregulli duhet ndryshuar.',
                  'en': 'The change is made together, with clear words. Find this: when a rule '
                        'has to change.',
                  'mk': 'Промената се прави заедно, со јасни зборови. Каде се наоѓа: кога '
                        'треба да се промени правилото.'}}]
