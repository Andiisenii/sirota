"""Metadata e kursit (gjeneruar nga tools/make_course_packages.py).

Kursi: Siguria kibernetike për të rinj 11–14 vjeç (segmenti i dytë i fëmijëve).
Niveli: basics → intermediate → advanced (tre module me nivel që rritet).
"""

COURSE = {
    "slug": "siguria-kibernetike-femijet-11-14",
    "audience": "kids_11_14",
    "level": "intermediate",
    "duration_min": 120,
    "cert_valid_months": 12,
    "sort_order": 60,
    "titles": {
        "sq": "Siguria kibernetike për të rinj 11–14 vjeç",
        "en": "Cyber safety for young people aged 11–14",
        "mk": "Кибер безбедност за млади на 11–14 години",
    },
    "summaries": {
        "sq": "Njih mesazhet që mashtrojnë, mbrojt pajisjet dhe privatësinë tënde: çfarë të bësh kur të shqetëson një mesazh, si të dish kush është i vërtetë dhe kujt të drejtoshet kur të duhet ndihmë.",
        "en": "Spot deceptive messages, protect your devices and your privacy: what to do when a message worries you, how to tell who is real and who to turn to when you need help.",
        "mk": "Научете да ги препознавате измамничките пораки, да ги заштитувате уредите и приватноста: што да правите кога пораката ве загнува, како да знате кој е вистински и на кого да се обратите кога ви треба помош.",
    },
    "descriptions_md": {
        "sq": "Ky kurs është për të rinj 11 deri 14 vjeç. Tre module në tre nivele: bazat (mesazhet që vijnë nga të panjohurit), mesatar (pajisjet, rrjetet dhe të dhënat) dhe i avancuar (privatësia, fjalëkalimet e forta dhe të kërkosh ndihmë). Çdo leksion ka ilustrime, një histori të shkurtër dhe një kuiz me skenarë që i ngjajnë jetën reale.\n\nNë fund ka provimi i certifikimit, me certifikatë që mund të verifikohet online.",
        "en": "This course is for young people aged 11 to 14. Three modules at three levels: the basics (messages from strangers), intermediate (devices, networks and data) and advanced (privacy, strong passwords and asking for help). Every lesson has illustrations, a short story and a scenario-based quiz that mirrors real life.\n\nAt the end there is the certification exam, with a certificate that can be verified online.",
        "mk": "Овој курс е наменет за млади на 11–14 години. Три модули на три нивоа: основи (пораки од непознати), средно (уреди, мрежи и податоци) и напредно (приватност, јаки лозинки и барање помош). Секој урок има илустрации, кратка приказна и квиз со сценарија блиски до реалниот живот.\n\nНа крајот е испитот за сертификација, со сертификат што може да се провери онлајн.",
    },
    "modules": [
        {
            "slug": "m4-mesazhet",
            "level": "basics",
            "title": {
                "sq": "Mesazhet që vijnë nga të panjohurit",
                "en": "Messages from strangers",
                "mk": "Пораки од непознати",
            },
        },
        {
            "slug": "m5-pajisjet",
            "level": "intermediate",
            "title": {
                "sq": "Telefoni im, rrjetet dhe të dhënat",
                "en": "My phone, networks and data",
                "mk": "Мој телефон, мрежи и податоци",
            },
        },
        {
            "slug": "m6-bota-e-madhe",
            "level": "advanced",
            "title": {
                "sq": "Privatësia, identiteti dhe ndihma",
                "en": "Privacy, identity and asking for help",
                "mk": "Приватност, идентитет и барање помош",
            },
        },
        {
            "slug": "m7-bota-sociale",
            "level": "advanced",
            "title": {
                "sq": "Rrjetet sociale dhe reputacioni",
                "en": "Social networks and reputation",
                "mk": "Социјалните мрежи и репутацијата",
            },
        },
    ],
}
