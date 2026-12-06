"""Eksami i kursit — i gjeneruar nga tools/make_course_exam.py.

Përmbledhje e listave EXAM të moduleve (20 pyetje).
Mos e edito me dorë.
"""

EXAM = [{'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Një punonjës merr kërkesë për të ndryshuar të dhënat bankare nga një '
                   'mesazh. Cili është rregulli i saktë?',
             'en': 'An employee receives a request to change bank details through a message. '
                   'What is the correct rule?',
             'mk': 'Вработен добива барање за промена на банкарски податоци преку порака. Кој '
                   'е правилното правило?'},
  'scenario_md': {'sq': 'Mesazhi vjen nga adresa e dukshme e kontrollit të cilës dërgon '
                        'ndryshimet gjatë gjendjes së jashtëme.',
                  'en': 'The message comes from the visible address of the person who sends '
                        'changes while on leave.',
                  'mk': 'Пораката доаѓа од видливиот адрес на контролерот што испраќа промени '
                        'за време на отсутство.'},
  'options': [{'label': {'sq': 'Kërkesa nuk plotësohet nga mesazhi; ndryshimi bëhet nga kanali '
                               'zyrtar i punës',
                         'en': 'The request is not carried out from the message; the change is '
                               'made through the official work channel',
                         'mk': 'Барањето не се исполнува од пораката; промената се прави преку '
                               'официјалниот работен канал'},
               'correct': True},
              {'label': {'sq': 'Ndryshimi bëhet nëse mesazhi përmban logon e punës',
                         'en': 'The change is made if the message carries the work logo',
                         'mk': 'Промената се прави ако пораката го содржи работното лого'},
               'correct': False},
              {'label': {'sq': 'Ndryshimi bëhet nëse kërkesa vjen brenda orarit të punës',
                         'en': 'The change is made if the request arrives during working hours',
                         'mk': 'Промената се прави ако барањето пристигне во работното време'},
               'correct': False},
              {'label': {'sq': 'Ndryshimi bëhet për shuma të vogla, pa nevojë për verifikim',
                         'en': 'The change is made for small amounts, with no need to verify',
                         'mk': 'Промената се прави за мали износи, без потреба за проверка'},
               'correct': False}],
  'explanation': {'sq': 'Ndryshimet zbatohen nga burimi zyrtar. Ku gjendet: në pjesën “Parimi '
                        'i verifikimit në kanal tjetër”.',
                  'en': 'Changes are applied from the official source. Find this: in the '
                        'section “The principle of verification through another channel”.',
                  'mk': 'Промените се применуваат од официјалниот извор. Каде се наоѓа: во '
                        'делот „Принципот на проверка преку друг канал“.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cilat janë shenja që tregojnë se një mesazh është phishing, pavarësisht '
                   'nga ku vjen? Zgjidh të gjitha që vlejnë.',
             'en': 'Which signs show that a message is phishing, no matter where it comes '
                   'from? Select all that apply.',
             'mk': 'Кои знаци покажуваат дека пораката е фишинг, без оглед на тоа од каде '
                   'доаѓа? Изберете ги сите што важат.'},
  'scenario_md': {'sq': 'Mesazhi vjen nga një kanal i panjohur dhe përmban një afat kohor të '
                        'shkurtër.',
                  'en': 'The message comes from an unknown channel and contains a short '
                        'deadline.',
                  'mk': 'Пораката доаѓа од непознат канал и содржи краток рок.'},
  'options': [{'label': {'sq': 'Afat kohor që shtohet për të hequr kohën e kontrollit',
                         'en': 'A deadline added to remove the time for checking',
                         'mk': 'Рок додаден за да го отстрани времето за проверка'},
               'correct': True},
              {'label': {'sq': 'Lidhje që fshih adresën e vërtetë të faqes',
                         'en': 'A link that hides the real address of the page',
                         'mk': 'Линк што ја прикрива вистинската адреса на страницата'},
               'correct': True},
              {'label': {'sq': 'Kërkesë për kod, fjalëkalim ose PIN',
                         'en': 'A request for a code, a password or a PIN',
                         'mk': 'Барање за код, лозинка или ПИН'},
               'correct': True},
              {'label': {'sq': 'Përdorimi i shkronjave të mëdha në subjekt',
                         'en': 'The use of capital letters in the subject',
                         'mk': 'Употребата на големи букви во насловот'},
               'correct': False},
              {'label': {'sq': 'Gjatësia e mesazhit dhe numri i fjalëve',
                         'en': 'The length of the message and the number of words',
                         'mk': 'Должината на пораката и бројот на зборови'},
               'correct': False}],
  'explanation': {'sq': 'Tri shenja të njëjtat në çdo kanal. Ku gjendet: në pjesën “Katër '
                        'shenjat kryesore”.',
                  'en': 'The same three signs in every channel. Find this: in the section “The '
                        'four main signs”.',
                  'mk': 'Истите три знаци во секој канал. Каде се наоѓа: во делот „Четирите '
                        'главни знаци“.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Një nxënës merr mesazh: “Uregull i ri i shkollës: paguaje 5 euro në këtë '
                   'lidhje për të ruajtur vendin në klasë”, me afat deri nesër. Cili është '
                   'veprimi i duhur?',
             'en': 'A student receives a message: “New school rule: pay 5 euros on this link '
                   'to keep your place in the class”, with a deadline of tomorrow. What is the '
                   'correct action?',
             'mk': 'Ученик добива порака: „Ново правило во училиштето: платете 5 евра на овој '
                   'линк за да го задржите местото во одделението“, со рок до утре. Кој е '
                   'вистинскиот постапок?'},
  'scenario_md': {'sq': 'Mesazhi përmban emrin e shkollës dhe logon, dhe duket për një nxënës '
                        'të vetëm.',
                  'en': 'The message contains the school name and the logo, and looks aimed at '
                        'a single student.',
                  'mk': 'Пораката го содржи името и логото на училиштето и изгледа насочена '
                        'кон еден ученик.'},
  'options': [{'label': {'sq': 'Nuk paguhet dhe pyetet mësuesi ose nënxënësi të kontrollojë '
                               'nëse ekziston ky rregull',
                         'en': 'Nothing is paid and the teacher or classmates are asked to '
                               'check whether this rule exists',
                         'mk': 'Не се плаќа и се прашува наставникот или соучениците да '
                               'проверат дали постои такво правило'},
               'correct': True},
              {'label': {'sq': 'Paguhet, sepse shuma është e ulët dhe rreziku i vogël',
                         'en': 'It is paid, because the amount is small and the risk is low',
                         'mk': 'Се плаќа, бидејќи износот е мал и ризикот е мал'},
               'correct': False},
              {'label': {'sq': 'Paguhet gjysma për të provuar nëse faqja është e vërtetë',
                         'en': 'Half is paid to test whether the page is genuine',
                         'mk': 'Се плаќа половината за да се провери дали страницата е '
                               'вистинска'},
               'correct': False},
              {'label': {'sq': 'Dërgohet mesazh më tej te shokët që ta shohin',
                         'en': 'The message is forwarded to friends so they can look at it',
                         'mk': 'Пораката се препраќа на пријателите да ја видат'},
               'correct': False}],
  'explanation': {'sq': 'Rregulli i rremë kontrollohet jashtë mesazhit. Ku gjendet: në pjesën '
                        '“Parimi i verifikimit në kanal tjetër”.',
                  'en': 'The false rule is checked outside the message. Find this: in the '
                        'section “The principle of verification through another channel”.',
                  'mk': 'Лажното правило се проверува надвор од пораката. Каде се наоѓа: во '
                        'делот „Принципот на проверка преку друг канал“.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Nëse një mesazh përmend emrin tuaj dhe informacionet personale, atëherë me '
                   'siguri ka ardhur nga personi që thuhet.',
             'en': 'If a message mentions your name and personal details, it has certainly '
                   'come from the person it names.',
             'mk': 'Ако пораката ги споменува вашето име и личните податоци, тогаш секако '
                   'дошла од лицето што се наведува.'},
  'scenario_md': {'sq': 'Mesazhi përmend shkollën, klasën dhe orarin që mësuesi e ka dhënë '
                        'javën e kaluar.',
                  'en': 'The message mentions the school, the class and the schedule the '
                        'teacher gave last week.',
                  'mk': 'Пораката ги споменува училиштето, одделението и распоредот што '
                        'наставникот го дал минатата недела.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': "Të dhënat personale janë të lehta për t'u gjetur. Ku gjendet: në "
                        'pjesën “Smishing: phishing-i në mesazh”.',
                  'en': 'Personal details are easy to find. Find this: in the section '
                        '“Smishing: phishing in messages”.',
                  'mk': 'Личните податоци се лесно наоѓаат. Каде се наоѓа: во делот „Смишинг: '
                        'фишинг во пораки“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Një punonjës merr telefonat nga numri zyrtar i informacionit teknik dhe '
                   'kërkohet të hapet një faqe për “riparim të sistemit”. Çfarë duhet bërë?',
             'en': 'An employee receives a call from the official technical support number and '
                   'is asked to open a page for a “system repair”. What should be done?',
             'mk': 'Вработен добива повик од официјалниот број на техничката поддршка и од '
                   'него се бара да отвори страница за „поправка на системот“. Што треба да се '
                   'направи?'},
  'scenario_md': {'sq': 'Numri që shfaqet është numri i printuar në udhëzuesin e punonjësve të '
                        'rinj.',
                  'en': 'The number shown is the number printed in the onboarding guide for '
                        'new employees.',
                  'mk': 'Прикажаниот број е бројот испечатен во водичот за новите вработени.'},
  'options': [{'label': {'sq': 'Kërkesa kontrollohet nga ekipi yt ose nga faqja zyrtare e '
                               'punës, jo nga mesazhi',
                         'en': 'The request is checked with your own team or on the official '
                               'work page, not from the message',
                         'mk': 'Барањето се проверува со вашиот тим или на официјалната '
                               'работна страница, а не од пораката'},
               'correct': True},
              {'label': {'sq': 'Faqja hapet sepse numri i telefonit është zyrtar',
                         'en': 'The page is opened because the phone number is official',
                         'mk': 'Страницата се отвори бидејќи телефонскиот број е официјален'},
               'correct': False},
              {'label': {'sq': 'Futet fjalëkalimi për të shpejtuar ndihmën',
                         'en': 'The password is entered to speed up the help',
                         'mk': 'Се внесува лозинката за да се забрза помошта'},
               'correct': False},
              {'label': {'sq': 'Kërkohet që thirrësi të dërgojë me email të njëjtën kërkesë',
                         'en': 'The caller is asked to send the same request by email',
                         'mk': 'Се бара од повиквачот да го испрати истото барање по имејл'},
               'correct': False}],
  'explanation': {'sq': 'Numri zyrtar nuk e zëvendëson kontrollin. Ku gjendet: në pjesën '
                        '“Vishing: phishing-i në telefon”.',
                  'en': 'An official number does not replace verification. Find this: in the '
                        'section “Vishing: phishing over the phone”.',
                  'mk': 'Официјалниот број не ја заменува проверката. Каде се наоѓа: во делот '
                        '„Вишинг: фишинг преку телефон“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Një mesazh kërkon që të ndani kodin që vjen me SMS, me arsyen “për '
                   'konfirmim”. Cili është rregulli i saktë?',
             'en': 'A message asks you to share the code that arrives by SMS, with the reason '
                   '“for confirmation”. What is the correct rule?',
             'mk': 'Порачка бара да го споделите кодот што го добивате по SMS, со причина „за '
                   'потврда“. Која е правилната правило?'},
  'scenario_md': {'sq': 'Mesazhi vjen nga një numër që nuk e njihni, në orën 21:15.',
                  'en': 'The message comes from a number you do not know, at 21:15.',
                  'mk': 'Пораката доаѓа од непознат број, во 21:15.'},
  'options': [{'label': {'sq': 'Kodi nuk ndahet me askënd dhe kërkesa kontrollohet përmes një '
                               'kanali që e zgjedh vetë',
                         'en': 'The code is not shared with anyone, and the request is checked '
                               'through a channel you choose yourself',
                         'mk': 'Кодот не се дели со никој, а барањето се проверува преку канал '
                               'што го избирате сами'},
               'correct': True},
              {'label': {'sq': 'Kodi ndahet nëse mesazhi vjen nga numri i bankës',
                         'en': "The code is shared if the message comes from the bank's number",
                         'mk': 'Кодот се дели ако пораката доаѓа од бројот на банката'},
               'correct': False},
              {'label': {'sq': 'Kodi ndahet nëse kërkesa vjen nga një kolegë i njohur',
                         'en': 'The code is shared if the request comes from a colleague you '
                               'know',
                         'mk': 'Кодот се дели ако барањето доаѓа од познат колега'},
               'correct': False},
              {'label': {'sq': 'Kodi ndahet vetëm nëse mesazhi përmend emrin tuaj të plotë',
                         'en': 'The code is shared only if the message mentions your full name',
                         'mk': 'Кодот се дели само ако пораката го споменува вашето целосно '
                               'име'},
               'correct': False}],
  'explanation': {'sq': 'Asnjë kërkesë nuk e vlen arsyeja për të dhënë kodin. Ku gjendet: në '
                        'pjesën “Verifikimi që i shpërthen mashtrimit”.',
                  'en': 'No request justifies handing over a code. Find this: in the section '
                        '“Verification that breaks the trick”.',
                  'mk': 'Ниту едно барање не го оправдува давањето код. Каде се наоѓа: во '
                        'делот „Проверката што ја раскинува мамичката“.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cili nga këto tregojnë se një mesazh është përpjekje phishing-i? (zgjidh '
                   'të gjitha që vlejnë)',
             'en': 'Which of these indicate that a message is a phishing attempt? (choose all '
                   'that apply)',
             'mk': 'Кои од овие покажуваат дека пораката е обид за фишинг? (изберете ги сите '
                   'што важат)'},
  'scenario_md': {'sq': 'Mesazhi përmban edhe një dhuratë që nuk i përshtatet asnjë situate '
                        'reale pune.',
                  'en': 'The message also includes a gift that does not fit any real work '
                        'situation.',
                  'mk': 'Пораката содржи и подарок што не одговара на никаква реална работна '
                        'ситуација.'},
  'options': [{'label': {'sq': 'Afati kohor është shumë i shkurtër dhe i theksuar',
                         'en': 'The deadline is very short and heavily emphasised',
                         'mk': 'Рокот е многу краток и е наглашен'},
               'correct': True},
              {'label': {'sq': 'Kërkohet një veprim që ju zakonisht nuk do ta kishit bërë',
                         'en': 'An action is demanded that you would normally not take',
                         'mk': 'Се бара дејствие што вообичаено не би го направиле'},
               'correct': True},
              {'label': {'sq': 'Përfitimi i ofruar vjen nga jashtë, si pagesa, kredi ose '
                               'dhuratë',
                         'en': 'The offered gain comes from outside, such as a payment, a '
                               'credit or a gift',
                         'mk': 'Понуđениот добиток доаѓа од надвор, како плаќање, кредит или '
                               'подарок'},
               'correct': True},
              {'label': {'sq': 'Mesazhi fillon me një salutim miqësor dhe ton të ngrohtë',
                         'en': 'The message begins with a friendly greeting and a warm tone',
                         'mk': 'Пораката започнува со пријателски поздрав и топол тон'},
               'correct': False},
              {'label': {'sq': 'Mesazhi është shkruar në një stil të thjeshtë dhe të qartë',
                         'en': 'The message is written in a simple and clear style',
                         'mk': 'Пораката е напишана во едноставен и јасен стил'},
               'correct': False}],
  'explanation': {'sq': 'Ngrohtësia dhe qartësia nuk janë shenja phishing-i. Ku gjendet: në '
                        'pjesën “Emocionet si karburant”.',
                  'en': 'Warmth and clarity are not phishing signs. Find this: in the section '
                        '“Emotions as fuel”.',
                  'mk': 'Топлината и јасноста не се знаци за фишинг. Каде се наоѓа: во делот '
                        '„Емоциите како гориво“.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Një student merr mesazh nga “universiteti” që thotë se shpenzimi i '
                   'semestrit është vonuar dhe regjistrimi do të anulohet sot, me një lidhje '
                   'pagesë. Çfarë duhet të bëjë studenti?',
             'en': 'A student receives a message from “the university” saying the tuition fee '
                   'is overdue and enrolment will be cancelled today, with a payment link. '
                   'What should the student do?',
             'mk': 'Студент добива порака од „универзитетот“ дека семајската такса е задоцната '
                   'и уписувањето ќе биде откажано денес, со врска за плаќање. Што треба да '
                   'направи студентот?'},
  'scenario_md': {'sq': 'Mesazhi përmban emrin e fakultetit dhe numrin e studentit, dhe '
                        'studenti nuk ka marrë asnjë njoftim tjetër përpagesën.',
                  'en': 'The message contains the faculty name and the student number, and the '
                        'student has received no other payment notice.',
                  'mk': 'Пораката го содржи името на факултетот и бројот на студентот, а '
                        'студентот не добил никакво друго известување за плаќањето.'},
  'options': [{'label': {'sq': 'Të hyjë në portalin e universitetit duke shkruar vetë adresën '
                               'dhe të kontrollojë nëse pagesa është vërtetë vonuar',
                         'en': 'To open the university portal by typing the address himself '
                               'and to check whether the fee really is overdue',
                         'mk': 'Да отвори порталата на универзитетот со сама да ја испише '
                               'адресата и да провери дали таксата навистина е задоцната'},
               'correct': True},
              {'label': {'sq': 'Të paguajë menjëherë nëpërmjet lidhjes, sepse regjistrimi '
                               'është në rrezik',
                         'en': 'To pay right away through the link, because enrolment is at '
                               'risk',
                         'mk': 'Одма да плати преку врската, бидејќи уписувањето е во '
                               'опасност'},
               'correct': False},
              {'label': {'sq': 'Të dërgojë mesazhin kolegëve për të parë nëse e kanë marrë '
                               'edhe ata',
                         'en': 'To forward the message to classmates to see whether they got '
                               'it too',
                         'mk': 'Да ја препрати пораката на колегите за да види дали и тие ја '
                               'добиле'},
               'correct': False},
              {'label': {'sq': 'Të dërgojë një foto të kartës së studentit për të dëshmuar '
                               'identitetin',
                         'en': 'To send a photo of the student card to prove their identity',
                         'mk': 'Да испрати фотографија од студентската карта за да го докаже '
                               'идентитетот'},
               'correct': False}],
  'explanation': {'sq': 'Kontrolli bëhet në portalin që hapet vetë. Ku gjendet: në pjesën '
                        '“Rregulli i ri”.',
                  'en': 'Checking happens in the portal you open yourself. Find this: in the '
                        'section “The new rule”.',
                  'mk': 'Проверката се прави во порталата што ја отворате сами. Каде се наоѓа: '
                        'во делот „Новото правило“.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Një mesazh që përdor emrin tuaj dhe detaje personale të sakta është i '
                   'sigurt, sepse vetëm ai që i njeh detajet mund ta dërgojë.',
             'en': 'A message that uses your name and accurate personal details is safe, '
                   'because only someone who knows those details could have sent it.',
             'mk': 'Пораката што го користи вашето име и точни лични податоци е безбедна, '
                   'бидејќи само некој што ги знае тие податоци можел да ја испрати.'},
  'scenario_md': {'sq': 'Mesazhi përmban emrin e shkollës, emrin e mësuesit dhe orën e '
                        'mbledhjes së prindërve.',
                  'en': "The message contains the school name, the teacher's name and the time "
                        "of the parents' meeting.",
                  'mk': 'Пораката ги содржи името на училиштето, името на наставникот и '
                        'времето на состанокот со родителите.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Të dhënat personale janë publike dhe mashtruesit i gjejnë. Ku '
                        'gjendet: në pjesën “Emocionet si karburant”.',
                  'en': 'Personal details are public and deceivers find them. Find this: in '
                        'the section “Emotions as fuel”.',
                  'mk': 'Личните податоци се јавни и измамниците ги наоѓаат. Каде се наоѓа: во '
                        'делот „Емоциите како гориво“.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cili janë hapat e sakta për një punonjës që ka klikuar në një lidhje të '
                   'dyshimt? (zgjidh të gjitha që vlejnë)',
             'en': 'Which are the correct steps for an employee who clicked a suspicious link? '
                   '(choose all that apply)',
             'mk': 'Кои се правилните чекори за вработен кој кликнал на сомнежна врска? '
                   '(изберете ги сите што важат)'},
  'scenario_md': {'sq': 'Punonjësi ka futur emrin dhe fjalëkalimin, por nuk ka hapur ende '
                        'asnjë sesion të ri.',
                  'en': 'The employee typed the name and the password but has not yet opened '
                        'any new session.',
                  'mk': 'Вработниот го внесе корисничкото име и лозинката, но сè уште не '
                        'отворил ниту една нова сесија.'},
  'options': [{'label': {'sq': 'Ndryshon menjëherë fjalëkalimin në sistemin e punës',
                         'en': 'Changes the password in the work system immediately',
                         'mk': 'Веднаш ја менува лозинката во работниот систем'},
               'correct': True},
              {'label': {'sq': 'Kontrollon llogaritë financiare dhe historikun e '
                               'transaksioneve',
                         'en': 'Checks the financial accounts and the transaction history',
                         'mk': 'Ги проверува финансиските сметки и историјата на трансакциите'},
               'correct': True},
              {'label': {'sq': 'Merr kontakt me ekipin e sigurisë ose me menaxhmentin',
                         'en': 'Contacts the security team or the management',
                         'mk': 'Се јавува на тимот за безбедност или на раководството'},
               'correct': True},
              {'label': {'sq': 'Pret që problemi të zhduket vetë pas një ore',
                         'en': 'Waits for the problem to disappear on its own after an hour',
                         'mk': 'Чека проблемот да исчезне сам по еден час'},
               'correct': False},
              {'label': {'sq': 'I kthen mesazhin mashtruesit për të pyetur nëse është i '
                               'vërtetë',
                         'en': 'Replies to the deceiver to ask whether the message is genuine',
                         'mk': 'Одговара на измамникот за да праша дали пораката е вистина'},
               'correct': False}],
  'explanation': {'sq': 'Veprimet e para pas klikimit janë mbrojtja e fjalëkalimit dhe '
                        'kontrolli i llogarive. Ku gjendet: në pjesën “Rregulli i ri”.',
                  'en': 'The first actions after a click are protecting the password and '
                        'checking accounts. Find this: in the section “The new rule”.',
                  'mk': 'Првите чекори по кликот се заштита на лозинката и проверка на '
                        'сметките. Каде се наоѓа: во делот „Новото правило“.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': "Një email thotë se llogaria do të mbyllet 'brenda dy orësh' nëse nuk "
                   'verifikohet. Çfarë tregon kjo?',
             'en': "An email says the account will be closed 'within two hours' unless it is "
                   'verified. What does this indicate?',
             'mk': 'Е-мејлот вели дека сметката ќе се затвори „во рок од два часа“ ако не се '
                   'потврди. Што тоа значи?'},
  'scenario_md': {'sq': "Në fund të mesazhit ka një buton të kuq që thotë 'Ruaj llogarinë "
                        "tani'.",
                  'en': "At the bottom of the message there is a red button reading 'Save my "
                        "account now'.",
                  'mk': 'На дното на пораката има црвено копче со текст „Зачувај ја мојата '
                        'сметка сега“.'},
  'options': [{'label': {'sq': 'Ngjyrat e shkëlqyer dhe shkronja e madhe tregojnë se mesazhi '
                               'është i sigurt',
                         'en': 'The bright colours and capital letters show that the message '
                               'is safe',
                         'mk': 'Живописните бои и големите букви покажуваат дека пораката е '
                               'безбедна'},
               'correct': False},
              {'label': {'sq': 'Afati shumë i shkurtër është shenjë tipike, sepse presioni i '
                               'shpejtë i shtyn njerëzit të veprojnë pa kontroll',
                         'en': 'The very short deadline is a typical sign, because fast '
                               'pressure pushes people to act without checking',
                         'mk': 'Много краткиот рок е типичен знак, бидејќи брзтиот притисок ги '
                               'потурка луѓето да делуваат без проверка'},
               'correct': True},
              {'label': {'sq': 'Mesazhi duhet të ketë shënime ligjore në fund për të qenë i '
                               'vlefshëm',
                         'en': 'The message must carry legal notes at the end to be valid',
                         'mk': 'Пораката мора да има правни забелешки на крајот за да биде '
                               'валидна'},
               'correct': False},
              {'label': {'sq': 'Afati i shkurtër tregon se organizata është e shpejtë dhe e '
                               'organizuar',
                         'en': 'The short deadline shows that the organisation is fast and '
                               'well organised',
                         'mk': 'Краткиот рок покажува дека организацијата е брза и добро '
                               'организирана'},
               'correct': False}],
  'explanation': {'sq': 'Urgjenca e rreme është shenjë e njohur e mashtrimit. Ku gjendet: te '
                        'shembulli praktik me bashkëngjitjen dhe në rregullat e mesazhit të '
                        'dyshimtë.',
                  'en': 'Extreme urgency is a known sign of deception. Find this: in the '
                        'practical example with the attachment and in the rules for a '
                        'suspicious message.',
                  'mk': 'Исклучителната итност е познат знак на измамничество. Каде се наоѓа: '
                        'во примерот со прилогот и во правилата за сомнежна порака.'}},
 {'type': 'multi',
  'points': 10,
  'prompt': {'sq': 'Cili janë shenjat tipike që një email është i rremë?',
             'en': 'Which are typical signs that an email is fake?',
             'mk': 'Кои се типичните знаци дека еден е-мејл е измамнички?'},
  'scenario_md': {'sq': "Adresa lexohet 'fletëpunës@em3il-korporatëv.com' dhe nënshkrimi nuk "
                        'përputhet me tonin e zakonshëm të kolegës.',
                  'en': "The address reads 'payroll@emai1-corporate.com' and the signature "
                        "does not match the colleague's usual tone.",
                  'mk': 'Адресата гласи „плата@емаил-корпоратив.com“ а потписот не одговара на '
                        'вообичаениот тон на колегата.'},
  'options': [{'label': {'sq': "Shkronja 'l' ose '1' të ngjashme brenda adresës dhe domen që "
                               'nuk i ngjan kompanisë',
                         'en': "A similar 'l' or '1' inside the address and a domain that does "
                               'not resemble the company',
                         'mk': 'Сличното „l“ или „1“ во адресата и домен што не личи на '
                               'компанијата'},
               'correct': True},
              {'label': {'sq': 'Nënshkrimi ose struktura që nuk përputhet me emailet e tjera '
                               'të njëjtit njeri',
                         'en': 'A signature or structure that does not match the other emails '
                               'of the same person',
                         'mk': 'Потпис или структура што не одговара на другите е-мејлови на '
                               'истиот човек'},
               'correct': True},
              {'label': {'sq': 'Prania e një lidhjeje ose një skedari bashkëngjitur që nuk '
                               'kërkohen nga puna',
                         'en': 'The presence of a link or an attachment that the work does not '
                               'require',
                         'mk': 'Постоењето на линк или прилог што работата не го бара'},
               'correct': True},
              {'label': {'sq': 'Prania e logos së organizatës në krye të mesazhit',
                         'en': "The presence of the organisation's logo at the top of the "
                               'message',
                         'mk': 'Постоењето на логото на организацијата на почетокот на '
                               'пораката'},
               'correct': False},
              {'label': {'sq': "Përdorimi i fjalëve 'i shpejtë' dhe 'i rëndësishëm' në subjekt",
                         'en': "The use of words like 'urgent' and 'important' in the subject "
                               'line',
                         'mk': 'Употребата на зборовите „брзо“ и „важно“ во насловот'},
               'correct': True}],
  'explanation': {'sq': 'Shenjat vijnë nga struktura e mesazhit, jo nga logoja. Ku gjendet: te '
                        'përmbledhja e mbrojtjes dhe te shembulli i adresës.',
                  'en': 'The signs come from the structure of the message, not from the logo. '
                        'Find this: in the protection summary and in the example of the '
                        'address.',
                  'mk': 'Знаците доаѓаат од структурата на пораката, не од логото. Каде се '
                        'наоѓа: во заклучокот за заштитата и во примерот со адресата.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Dikush ju telefonon dhe thotë se është nga ekipi i IT, duke kërkuar kodin '
                   'që ju vjen me SMS për ndërrimin e fjalëkalimit. Çfarë bëni?',
             'en': 'Someone calls you, claims to be from the IT team, and asks for the code '
                   'that arrived by SMS to change the password. What do you do?',
             'mk': 'Некој ви звони, се претставува како екипот за ИТ и бара кодот што ви '
                   'пристигнал по SMS за промена на лозинката. Што правите?'},
  'scenario_md': {'sq': 'Telefonata vjen nga një numër që nuk është në listën e numrave të '
                        'njohur të ekipit të IT.',
                  'en': 'The call comes from a number that is not on the known list of IT team '
                        'numbers.',
                  'mk': 'Повикот доаѓа од број што не е на листата на познатите броеви на '
                        'тимот за ИТ.'},
  'options': [{'label': {'sq': 'Jepni kodin, sepse kërkesa vjen nga ekipi i IT',
                         'en': 'Give the code, because the request comes from the IT team',
                         'mk': 'Му го давате кодот, бидејќи барањето доаѓа од тимот за ИТ'},
               'correct': False},
              {'label': {'sq': 'Jepni gjysmen e kodit, sepse është mjaftueshëm për të filluar '
                               'ndërrimin',
                         'en': 'Give half of the code, because that is enough to start the '
                               'change',
                         'mk': 'Му давате половина од кодот, бидејќи тоа е доволно за да '
                               'започне промената'},
               'correct': False},
              {'label': {'sq': 'Nuk jepni kodin, ndaloni punëvënien dhe kontrolloni kërkesën '
                               'te ekipi i IT nga numri i njohur',
                         'en': 'Do not give the code, end the call, and check the request with '
                               'the IT team on the known number',
                         'mk': 'Не го давате кодот, го прекинувате разговорот и го проверувате '
                               'барањето кај тимот за ИТ на познатиот број'},
               'correct': True},
              {'label': {'sq': 'Kërkoni që personi të japë emrin e shefit para se të jepni '
                               'kodin',
                         'en': "Ask the caller to give the boss's name before you give the "
                               'code',
                         'mk': 'Барате да ви го каже името на шефот пред да му го дадете '
                               'кодот'},
               'correct': False}],
  'explanation': {'sq': 'Askush që kërkon kodin nuk është IT-ja, edhe nëse thotë kështu. Ku '
                        "gjendet: te rregulli 'mos përgjigj' dhe te procedura e verifikimit me "
                        'numrin e njohur.',
                  'en': 'Someone asking for a code is not IT, even if they say so. Find this: '
                        'in the rule about not replying and in the procedure that uses the '
                        'known number.',
                  'mk': 'Некој што бара код не е ИТ, дури и да се претставува како ИТ. Каде се '
                        'наоѓа: во правилото „не одговарај“ и во постапката со познатиот '
                        'број.'}},
 {'type': 'true_false',
  'points': 10,
  'prompt': {'sq': 'Nëse dikush ka hapur një skedar të bashkëngjitur të panjohur, mjafton ta '
                   'fshish dhe të vazhdosh me punën të tjera.',
             'en': 'If someone has opened an unknown attachment, it is enough to delete it and '
                   'carry on with the other work.',
             'mk': 'Ако некој отворил непознат прилог, доволно е да го избрише и да продолжи '
                   'со другата работа.'},
  'scenario_md': {'sq': "Kolegu ka hapur një skedar me emrin 'Fatura_2026_11.pdf.exe' dhe "
                        'fjalëkalimi i tij tani nuk punon.',
                  'en': "A colleague opened a file named 'Invoice_2026_11.pdf.exe' and their "
                        'password now no longer works.',
                  'mk': 'Колегата отворил фајл со име „Фактура_2026_11.pdf.exe“ а лозинката '
                        'повеќе не му работи.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Pas hapjes së skedarit duhet ndërprerë rrjeti dhe ndërruar '
                        'fjalëkalimi. Ku gjendet: te nëntitë si të veprosh pas klikimit.',
                  'en': 'After opening a file you must disconnect and change the password. '
                        'Find this: in the section on what to do if you already clicked.',
                  'mk': 'По отворање на фајл треба да се прекине мрежата и да се смени '
                        'лозинката. Каде се наоѓа: во делот што следува по клик.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': "Cili është qëllimi kryesor i butonit 'Raporto phishing' në klientin e "
                   'emailit?',
             'en': "What is the main purpose of the 'Report phishing' button in the mail "
                   'client?',
             'mk': 'Која е главната цел на копчето „Пријави фишинг“ во клиентот за пошта?'},
  'scenario_md': {'sq': 'Pas klikimit të butonit mesazhi zhduket nga posta dhe ekipi i '
                        'sigurisë merr njoftim brenda pak minutash.',
                  'en': 'After clicking the button the message disappears from the inbox and '
                        'the security team gets a notification within minutes.',
                  'mk': 'По кликнувањето на копчето пораката исчезнува од поштовата кутија а '
                        'тимот за безбедност добија известување за неколку минути.'},
  'options': [{'label': {'sq': 'Të fshijë mesazhin pa lënë asnjë gjurmë',
                         'en': 'To delete the message without leaving any trace',
                         'mk': 'Да го избрише пораката без да остави трага'},
               'correct': False},
              {'label': {'sq': 'Të dërgojë mesazhin dhe të dhënat teknike te ekipi i sigurisë, '
                               'ta bllokojë dërgesin dhe të përmirësojë filtrat',
                         'en': 'To send the message and its technical data to the security '
                               'team, block the sender and improve the filters',
                         'mk': 'Да го испрати пораката и техничките податоци во тимот за '
                               'безбедност, да го блокира испраќачот и да ги подобри филтрите'},
               'correct': True},
              {'label': {'sq': 'Të krijojë automatikisht një email për të gjitha kolegët',
                         'en': 'To automatically create an email for all colleagues',
                         'mk': 'Да создаде автоматски е-мејл за сите колеги'},
               'correct': False},
              {'label': {'sq': 'Të ndryshojë fjalëkalimin e llogarisë suaj',
                         'en': 'To change the password of your own account',
                         'mk': 'Да ја смени лозинката на вашата сопствена сметка'},
               'correct': False}],
  'explanation': {'sq': "Butoni ushtron tri funksione njëherësh. Ku gjendet: te këshilla 'Si "
                        "raportohet mesazhi'.",
                  'en': 'The button does three jobs at once. Find this: in the advice on how '
                        'to report a message.',
                  'mk': 'Копчето истовремено врши три работи. Каде се наоѓа: во советот за тоа '
                        'како се пријавува порака.'}},
 {'type': 'single',
  'points': 10,
  'prompt': {'sq': 'Cila nga këto është shenja më e fortë se një email i punës është mashtrim?',
             'en': 'Which of these is the strongest sign that a work email is deceptive?',
             'mk': 'Кој од ова е најсилниот знак дека една работна порака е измамничка?'},
  'scenario_md': {'sq': 'Një email i ri erdhi nga një furnitor me kërkesë për ndryshim të të '
                        'dhënave bankare.',
                  'en': 'A new email arrived from a supplier with a request to change bank '
                        'details.',
                  'mk': 'Нов мејл пристигна од добавувач со барање за промена на банковски '
                        'податоци.'},
  'options': [{'label': {'sq': 'Ndryshimi i numrit të llogarisë bankare për pagesat',
                         'en': 'A change of the bank account number for payments',
                         'mk': 'Промена на бројот на банковска сметка за плаќања'},
               'correct': True},
              {'label': {'sq': 'Logot e organizatës në fund të mesazhit',
                         'en': "The organisation's logo at the end of the message",
                         'mk': 'Логото на организацијата на крајот на пораката'},
               'correct': False},
              {'label': {'sq': 'Përgjigja brenda një ore pune',
                         'en': 'A reply within one working hour',
                         'mk': 'Одговор во рок од еден работен час'},
               'correct': False},
              {'label': {'sq': 'Faleminderit për bashkëpunimin e vazhdueshëm',
                         'en': 'A thank-you for the continued cooperation',
                         'mk': 'Благодариност за понатамушната соработка'},
               'correct': False}],
  'explanation': {'sq': 'Ndryshimi i të dhënave bankare kërkon verifikim të dyfishtë. Ku '
                        'gjendet: te “Phishing-i në kontrata dhe furnizime”.',
                  'en': 'A change of bank details requires double verification. Find this: in '
                        '“Phishing in contracts and supplies”.',
                  'mk': 'Промената на банковски податоци бара двојна проверка. Каде се наоѓа: '
                        'во „Фишинг во договори и набавки“.'}},
 {'type': 'multi',
  'points': 15,
  'prompt': {'sq': 'Cilat janë shenja që një mesazh mund të jetë mashtrim në ambientin e '
                   'punës?',
             'en': 'Which signs suggest that a message may be deception in the workplace?',
             'mk': 'Кои знаци укажуваат дека една порака може да биде измамство во работната '
                   'средина?'},
  'scenario_md': {'sq': 'Një mesazh i ri i panjohur që përmban një lidhje dhe një kërkesë për '
                        'veprim urgjent.',
                  'en': 'A new unknown message containing a link and a request for urgent '
                        'action.',
                  'mk': 'Нова непозната порака што содржи врска и барање за итна акција.'},
  'options': [{'label': {'sq': 'Domain që nuk i ngjan domain-it të partnerit',
                         'en': "A domain that does not resemble the partner's domain",
                         'mk': 'Домен што не личи на доменот на партнерот'},
               'correct': True},
              {'label': {'sq': 'Urgjencë artificiale dhe kërkesë për të shmangur kontrollet',
                         'en': 'Artificial urgency and a request to skip the controls',
                         'mk': 'Вешта итност и барање да се избегнат контролите'},
               'correct': True},
              {'label': {'sq': 'Instalim i softverit nga një lidhje e panjohur',
                         'en': 'Installation of software from an unknown link',
                         'mk': 'Инсталирање софтвер од непозната врска'},
               'correct': True},
              {'label': {'sq': 'Mungesa e një arsyeje të qartë për kërkesën',
                         'en': 'The absence of a clear reason for the request',
                         'mk': 'Отсуството на јасен повод за барањето'},
               'correct': True},
              {'label': {'sq': 'Numri i fjalëve të gjata në mesazh',
                         'en': 'The number of long words in the message',
                         'mk': 'Бројот на долги зборови во пораката'},
               'correct': False}],
  'explanation': {'sq': 'Të katër shenjat janë të zakonshme në mesazhet mashtruese. Ku '
                        'gjendet: te “Phishing-i në kontrata dhe furnizime”.',
                  'en': 'All four signs are common in deceptive messages. Find this: in '
                        '“Phishing in contracts and supplies”.',
                  'mk': 'Сите четири знаци се вообичаени во измамничките пораки. Каде се '
                        'наоѓа: во „Фишинг во договори и набавки“.'}},
 {'type': 'scenario',
  'points': 10,
  'prompt': {'sq': 'Çfarë duhet të bëjë punonjësi në këtë situatë?',
             'en': 'What should the employee do in this situation?',
             'mk': 'Што треба да направи вработениот во оваа ситуација?'},
  'scenario_md': {'sq': 'Një kontrollues i llogarisë te furnitori thërret punonjësin gjatë '
                        'pushimit dhe kërkon konfirmim të ndryshimit të numrit të llogarisë, '
                        'duke thënë se menaxheri e ka miratuar tashmë.',
                  'en': 'An accountant at the supplier calls the employee during leave and '
                        'asks for confirmation of the account change, saying the manager has '
                        'already approved it.',
                  'mk': 'Счетоводителот кај добавувачот го телефонира вработениот за време на '
                        'одмор и бара потврда за промената на бројот на сметката, велејќи дека '
                        'менаџерот веќе ја одобрил.'},
  'options': [{'label': {'sq': 'Të mos ndryshojë asgjë dhe të verifikojë kërkesën me kanal të '
                               'dytë pas kthimit në punë',
                         'en': 'To change nothing and verify the request through a second '
                               'channel after returning to work',
                         'mk': 'Да не менува ништо и да ја провери барањето преку втор канал '
                               'по враќањето на работа'},
               'correct': True},
              {'label': {'sq': 'Të ndryshojë numrin meqë menaxheri e ka miratuar sipas '
                               'kontrolluesit',
                         'en': 'To change the number since the manager approved it according '
                               'to the accountant',
                         'mk': 'Да го смени бројот бидејќи менаџерот го одобрил според '
                               'счетоводителот'},
               'correct': False},
              {'label': {'sq': "T'i japë numrin e ri menjëherë që furnizimi të mos vonohet",
                         'en': 'To give the new number immediately so the supply is not '
                               'delayed',
                         'mk': 'Веднаш да го даде новиот број за набавката да не се одложи'},
               'correct': False},
              {'label': {'sq': 'Të kërkojë që kontrolluesi të dërgojë email me nënshkrimin e '
                               'menaxherit',
                         'en': "To ask the accountant to send an email with the manager's "
                               'signature',
                         'mk': 'Да побара од счетоводителот да испрати мејл со потписот на '
                               'менаџерот'},
               'correct': False}],
  'explanation': {'sq': 'Verifikimi nuk pritet nga emaili që e kërkon ndryshimin. Ku gjendet: '
                        'te “Rregulli i dyfishtë”.',
                  'en': 'Verification must not come from the email that requests the change. '
                        'Find this: in “The double-check rule”.',
                  'mk': 'Потврдата не смее да доаѓа од мејлот што го бара промената. Каде се '
                        'наоѓа: во „Правилото на двојна проверка“.'}},
 {'type': 'true_false',
  'points': 5,
  'prompt': {'sq': 'Nëse një email phishing-i nuk ka lidhje të klikueshme, ai nuk mund të '
                   'shkaktojë dëm.',
             'en': 'If a phishing email has no clickable link, it cannot cause harm.',
             'mk': 'Ако фишинг мејлутот нема кликабилна врска, тој не може да наштети.'},
  'scenario_md': {'sq': 'Mesazhi përmban vetëm një shtojcë me emër fajlie dhe një buton që '
                        'imitojnë rinovimin e dokumenteve.',
                  'en': 'The message contains only an attachment with a suggestive file name '
                        'and buttons imitating a document renewal.',
                  'mk': 'Пораката содржи само прилог со suggestive име на фајл и копчиња кои '
                        'имитираат продолжување на документ.'},
  'options': [{'label': {'sq': 'E saktë', 'en': 'True', 'mk': 'Тачно'}, 'correct': False},
              {'label': {'sq': 'E pasaktë', 'en': 'False', 'mk': 'Неточно'}, 'correct': True}],
  'explanation': {'sq': 'Shtojcat dhe butonat janë njësoj të rrezikshëm sa lidhjet. Ku '
                        'gjendet: te “Rruga e parë veprimesh”.',
                  'en': 'Attachments and buttons are just as risky as links. Find this: in '
                        '“The first sequence of steps”.',
                  'mk': 'Прилозите и копчињата се подеднакво опасни како врските. Каде се '
                        'наоѓа: во „Првата низа постапки“.'}},
 {'type': 'multi',
  'points': 15,
  'prompt': {'sq': 'Cilët shpenzime hyjnë në koston e një incidenti të sigurisë?',
             'en': 'Which costs are included in the cost of a security incident?',
             'mk': 'Кои трошоци влегуваат во цената на еден инцидент за безбедност?'},
  'scenario_md': {'sq': 'Menaxhmenti po përgatit një raport vjetor me shpenzimet që shkaktuan '
                        'incidentet e sigurisë.',
                  'en': 'Management is preparing an annual report with the expenses caused by '
                        'security incidents.',
                  'mk': 'Менаџментот подготвува годишен извештај со трошоците предизвикани од '
                        'инцидентите за безбедност.'},
  'options': [{'label': {'sq': 'Orët e punonjësit që nuk mund të punojë',
                         'en': 'The hours of the employee who cannot work',
                         'mk': 'Часовите на вработениот што не може да работи'},
               'correct': True},
              {'label': {'sq': 'Kostoja e specialistit të jashtëm',
                         'en': 'The cost of the external specialist',
                         'mk': 'Трошокот на надворешниот специалист'},
               'correct': True},
              {'label': {'sq': 'Kostoja e zëvendësimit të pajisjeve të prekura',
                         'en': 'The cost of replacing the affected devices',
                         'mk': 'Трошокот за замена на оштетените уреди'},
               'correct': True},
              {'label': {'sq': 'Kostoja e trajnimit vjetor të gjithë stafit',
                         'en': 'The cost of the annual training for the whole staff',
                         'mk': 'Трошокот за годишното обучување на целиот персонал'},
               'correct': False},
              {'label': {'sq': 'Kostoja e licencës vjetore të antivirusit',
                         'en': 'The cost of the annual antivirus licence',
                         'mk': 'Трошокот за годишната лиценца на антивирусот'},
               'correct': False}],
  'explanation': {'sq': 'Kostoja matet nga pasojat e incidentit, jo nga shpenzimet e '
                        'zakonshme. Ku gjendet: te “Si matet kostoja e një incidenti”.',
                  'en': 'The cost is measured by the consequences of the incident, not by '
                        'routine expenses. Find this: in “How the cost of an incident is '
                        'measured”.',
                  'mk': 'Трошотот се мери по последиците од инцидентот, а не по редовните '
                        'трошоци. Каде се наоѓа: во „Како се мери трошотот на еден '
                        'инцидент“.'}}]
