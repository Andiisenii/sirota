"""Të dhënat demo të kurset (përdoren kur Supabase nuk është konfiguruar ende).

Përmbajtja reale do të vijnë nga baza e të dhënave (Markdown) — këto janë vetëm
kryetitujt dhe përshkrimet, që faqja të duket plot gjatë zhvillimit.
"""

DEMO_COURSES = [
    {
        "slug": "cyber-hygiene",
        "audience": "employees",
        "level": "basics",
        "duration_min": 45,
        "modules": 5,
        "lesson_count": 15,
        "is_published": True,
        "title": {
            "sq": "Higjiena kibernetike",
            "en": "Cyber Hygiene",
            "mk": "Сајбер хигиена",
        },
        "summary": {
            "sq": "Bazat e sigurisë për çdo punonjës: fjalëkalimet, phishing-u, pajisjet, WiFi dhe raportimi i incidenteve.",
            "en": "Security basics for every employee: passwords, phishing, devices, Wi‑Fi and incident reporting.",
            "mk": "Основи на безбедноста за секој вработен: лозинки, фишинг, уреди, WiFi и пријава на инциденти.",
        },
        "module_titles": {
            "sq": [
                "Fjalëkalimet dhe MFA",
                "Phishing dhe mashtrimet",
                "Pajisjet, update-t dhe backup",
                "WiFi, puna në distancë dhe rrjetet publike",
                "Mbrojtja e të dhënave dhe raportimi i incidenteve",
            ],
            "en": [
                "Passwords and MFA",
                "Phishing and impersonation",
                "Devices, updates and backups",
                "Wi‑Fi, remote work and public networks",
                "Data protection and incident reporting",
            ],
            "mk": [
                "Лозинки и МФА",
                "Фишинг и лажене",
                "Уреди, ажурирања и резервни копии",
                "WiFi, работа од далечина и јавни мрежи",
                "Заштита на податоците и пријава на инциденти",
            ],
        },
    },
    {
        "slug": "phishing-social-engineering",
        "is_published": False,
        "audience": "employees",
        "level": "intermediate",
        "duration_min": 40,
        "modules": 4,
        "lesson_count": 12,
        "title": {
            "sq": "Phishing dhe social engineering",
            "en": "Phishing and social engineering",
            "mk": "Фишинг и социјална инженерија",
        },
        "summary": {
            "sq": "Si të njohni mesazhet që përdorin urgjencën, autoritetin dhe emocionat — dhe si të mbroheni.",
            "en": "How to spot messages that use urgency, authority and emotion — and how to protect yourself.",
            "mk": "Како да ги препознаете пораките што користат итна Urgентност, авторитет и емоции — и како да се заштитите.",
        },
        "module_titles": {
            "sq": [
                "Si ndërtohet phishing-i",
                "Email-i, SMS-i dhe phishing-i në telefon",
                "Mashtrimi në rrjetet sociale dhe në punë",
                "Si t'i thuash JO një email-i të dyshuar",
            ],
            "en": [
                "How phishing is built",
                "Email, SMS and phone phishing",
                "Impersonation on social media and at work",
                "How to say no to a suspicious email",
            ],
            "mk": [
                "Како се гради фишинг",
                "Е-пошта, SMS и телефонски фишинг",
                "Лажене на социјалните мрежи и на работа",
                "Како да одговорите не на сомнежена порака",
            ],
        },
    },
    {
        "slug": "security-for-managers",
        "is_published": False,
        "audience": "employees",
        "level": "advanced",
        "duration_min": 50,
        "modules": 4,
        "lesson_count": 12,
        "title": {
            "sq": "Siguria për menaxhmentin (NIS2)",
            "en": "Security for managers (NIS2)",
            "mk": "Безбедност за менаџерите (NIS2)",
        },
        "summary": {
            "sq": "Detyrat e menaxhmentit sipas NIS2: raportimi i incidenteve, zinxhiri i furnizimit dhe trajnimi i ekipit.",
            "en": "Manager duties under NIS2: incident reporting, supply chain and team training.",
            "mk": "Задачите на менаџерите според NIS2: пријава на инциденти, сирски ланец и обука на тимот.",
        },
        "module_titles": {
            "sq": [
                "Detyrat e menaxhmentit sipas NIS2",
                "Menaxhimi i incidenteve dhe afatet e raportimit",
                "Siguria e furnizuesve dhe zinxhirit tretor",
                "Trajnimi i ekipit si mbrojtje e organizatës",
            ],
            "en": [
                "Manager duties under NIS2",
                "Incident management and reporting deadlines",
                "Supplier and third-party security",
                "Team training as organisational protection",
            ],
            "mk": [
                "Задачите на менаџерите според NIS2",
                "Управување со инциденти и рокови за пријава",
                "Безбедност на добавувачите и трети страни",
                "Обука на тимот како заштита на организацијата",
            ],
        },
    },
    {
        "slug": "security-for-parents-teachers",
        "is_published": False,
        "audience": "parents",
        "level": "basics",
        "duration_min": 35,
        "modules": 4,
        "lesson_count": 12,
        "title": {
            "sq": "Siguria për prindër dhe mësues",
            "en": "Security for parents and teachers",
            "mk": "Безбедност за родители и наставници",
        },
        "summary": {
            "sq": "Si ta mbroni fëmijën në internet: pajisjet, lojërat online, kontakti me të panjohurit dhe përgatitja për 6–14 vjeç.",
            "en": "How to protect your child online: devices, online games, contact with strangers and preparing 6–14 year olds.",
            "mk": "Како да го заштитите детето онлај: уреди, онлај игри, контакт со непознати и подготвање за 6–14 години.",
        },
        "module_titles": {
            "sq": [
                "Si mendojnë fëmijët në internet",
                "Pajisjet, kontrolli i prindit dhe orari",
                "Lojërat online, chat-i dhe rreziqet",
                "Kur të fluturakojmë fëmijën për ndihmë",
            ],
            "en": [
                "How kids think online",
                "Devices, parental controls and time limits",
                "Online games, chat and the risks",
                "When to talk to your child for help",
            ],
            "mk": [
                "Како децата размислуваат онлај",
                "Уреди, родителска контрола и време",
                "Онлај игри, разговори и ризици",
                "Кога да разговарате со детето за помош",
            ],
        },
    },
]
