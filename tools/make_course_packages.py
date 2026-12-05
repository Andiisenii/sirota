"""Krijon paketat e kursteve te reja: __init__.py + course.py (metadata ne 3 gjuhe)."""
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota\services\courses")

COURSES = {
    "phishing-social-engineering": {
        "audience": "employees",
        "level": "beginner",
        "duration_min": 150,
        "cert_valid_months": 12,
        "sort_order": 20,
        "titles": {
            "sq": "Phishing-i dhe mashtrimi",
            "en": "Phishing and social engineering",
            "mk": "Фишинг и социјална инжењерија",
        },
        "summaries": {
            "sq": "Si të njohesh mesazhet mashtruese dhe si të mos bie në grackë — me skenarë realë nga puna dhe jeta e përditshme.",
            "en": "How to spot deceptive messages and avoid traps — with real scenarios from work and everyday life.",
            "mk": "Како да ги препознавате измамничките пораки и да не паѓате во стапица — со вистински сценарија од работата и секојдневниот живот.",
        },
        "descriptions_md": {
            "sq": "Phishing-i është vërtet më i shpeshtë dhe më i rrezikshëm se sa duket: nuk vjen vetëm me email, por edhe me SMS, telefonata, mesazhe në WhatsApp, reklama që ngjajnë përritje ose punësim. Në këtë kurs mëson t'i shohësh shenjat, t'i verifikosh kërkesat, të raportosh mesazhet e dyshimta dhe të mbrohesh kur dikush po të bind me urgjencë. Çdo leksion përfundon me një kuiz me skenarë realë.",
            "en": "Phishing is more common and more dangerous than it looks: it does not only arrive by email, but also through SMS, calls, WhatsApp messages, ads that look like giveaways or job offers. In this course you learn to spot the warning signs, verify requests, report suspicious messages and stay safe when someone pressures you with urgency. Every lesson ends with a scenario-based quiz.",
            "mk": "Фишингот е почест и поопасен отколку што изгледа: не доаѓа само по е-мејл, туку и по СМС, телефон, пораки на WhatsApp, реклами што личат на награди или работа. Во овој курс ќе научите да ги забележувате знаците, да ги проверувате барањата, да пријавувате сомнежни пораки и да се заштитувате кога некој веднаш не притиска. Секој час завршува со тест со сценарија.",
        },
        "modules": [
            {"slug": "m1-mesazhet", "title": {
                "sq": "Njohja e mesazheve të rrezikut",
                "en": "Spotting risky messages",
                "mk": "Препознавање на ризични пораки"}},
            {"slug": "m2-teknikat", "title": {
                "sq": "Teknikat e mashtrimit",
                "en": "Deception techniques",
                "mk": "Техники на измамничество"}},
            {"slug": "m3-mbrojtja", "title": {
                "sq": "Si të mbrohesh",
                "en": "How to protect yourself",
                "mk": "Како да се заштитите"}},
            {"slug": "m4-organizata", "title": {
                "sq": "Phishing-i në organizatë",
                "en": "Phishing at work",
                "mk": "Фишинг на работа"}},
        ],
    },
    "device-network-security": {
        "audience": "employees",
        "level": "beginner",
        "duration_min": 140,
        "cert_valid_months": 12,
        "sort_order": 30,
        "titles": {
            "sq": "Pajisjet dhe rrjetet",
            "en": "Devices and networks",
            "mk": "Уреди и мрежи",
        },
        "summaries": {
            "sq": "Telefoni, laptop-i, Wi-Fi-ja e hotelit dhe disku i jashtëm — si t'i mbani të sigurta dhe çfarë të bëni kur diçka shkon keq.",
            "en": "Phone, laptop, hotel Wi-Fi and external drives — how to keep them safe and what to do when something goes wrong.",
            "mk": "Телефон, лаптоп, хотелски Wi-Fi и надворешен диск — како да ги чувате безбедни и што да правите кога нешто оди по зло.",
        },
        "descriptions_md": {
            "sq": "Shumica e ndërhyrimeve nuk vijnë nga hakerët e famshëm, por nga pajisjet që përdorim çdo ditë: telefon pa përditësim, laptop me disk të pa kriptuar, Wi-Fi publik ku dikush kërkon të ndërtojë një faqe të rreme, ose një skedar i marrë nga një mik që 'nuk është gjë i rëndësishëm'. Ky kurs mëson t'i mbani pajisjet tuaja të pastra, të njohni rreziqet e rrjeteve publike dhe të kemi plan kur pajisja humbet ose infektohet.",
            "en": "Most breaches do not come from famous hackers, but from the devices we use every day: a phone without updates, a laptop with an unencrypted disk, public Wi-Fi where someone builds a fake login page, or a file from a friend that 'isn't important'. This course teaches you to keep your devices clean, recognise the risks of public networks and have a plan when a device is lost or infected.",
            "mk": "Повеќето проби не доаѓаат од познати хакери, туку од уредите што ги користиме секој ден: телефон без ажурирања, лаптоп со нешифриран диск, јавен Wi-Fi каде некој гради лажна страница за најава, или датотека од пријател што 'не е важна'. Овој курс ќе вежбате да ги одржувате уредите чисти, да ги препознавате ризиците на јавните мрежи и да имате план кога уредот ќе се изгуби или зарази.",
        },
        "modules": [
            {"slug": "m1-pajisjet", "title": {
                "sq": "Pajisjet dhe përditësimet",
                "en": "Devices and updates",
                "mk": "Уреди и ажурирања"}},
            {"slug": "m2-rrjetet", "title": {
                "sq": "Rrjetet dhe Wi-Fi",
                "en": "Networks and Wi-Fi",
                "mk": "Мрежи и Wi-Fi"}},
            {"slug": "m3-tedhenat", "title": {
                "sq": "Të dhënat dhe backup-et",
                "en": "Data and backups",
                "mk": "Податоци и резервни копии"}},
            {"slug": "m4-hyrja", "title": {
                "sq": "Hyrja fizike dhe kërcënimet",
                "en": "Physical access and threats",
                "mk": "Физички пристап и закани"}},
        ],
    },
    "security-for-families": {
        "audience": "parents",
        "level": "beginner",
        "duration_min": 120,
        "cert_valid_months": 12,
        "sort_order": 40,
        "titles": {
            "sq": "Siguria në familje dhe shkollë",
            "en": "Security at home and school",
            "mk": "Безбедност дома и во училиште",
        },
        "summaries": {
            "sq": "Si të mbrohesh dhe të mbrohesh fëmijët në internet: çfarë rregullash, si të flasësh me ta dhe çfarë të kërkosh nga shkolla.",
            "en": "How to protect yourself and your children online: what rules to set, how to talk to them and what to ask from the school.",
            "mk": "Како да се заштитите и да ги заштитите децата на интернет: какви правила да поставите, како да разговарате со нив и што да барате од училиштето.",
        },
        "descriptions_md": {
            "sq": "Fëmijët dhe prindërit përdorin internet kudo: në shtëpi, në shkollë, në park. Ky kurs jep rregulla të thjeshta, të qëndrueshme dhe pa frikë — çfarë të lejohet, çfarë të bllokohet, si të filloni bisedën për sigurinë online, si të vendosni kufijë pa u bërë “i keq”, dhe çfarë të bëni nëse fëmija juaj thotë se diçka i ka ndodhur në internet.",
            "en": "Children and parents use the internet everywhere: at home, at school, in the park. This course gives simple, consistent, fear-free rules — what to allow, what to block, how to start the conversation about online safety, how to set boundaries without becoming 'the bad guy', and what to do if your child tells you something happened online.",
            "mk": "Децата и родителите го користат интернетот секаде: дома, во училиште, во парк. Овој курс дава едноставни, постојани правила без страв — што да се дозволи, што да се блокира, како да започнете разговорот за онлајн безбедноста, како да поставувате граници без да станете „лошиот“ и што да правите ако вашето дете ви каже дека му се случило нешто на интернет.",
        },
        "modules": [
            {"slug": "m1-femijet", "title": {
                "sq": "Fëmijët dhe ekrani",
                "en": "Children and screens",
                "mk": "Деца и екрани"}},
            {"slug": "m2-familja", "title": {
                "sq": "Familja dhe pajisjet e përbashkëta",
                "en": "Family and shared devices",
                "mk": "Семејство и заеднички уреди"}},
            {"slug": "m3-shkolla", "title": {
                "sq": "Shkolla dhe mësuesit",
                "en": "School and teachers",
                "mk": "Училиште и наставници"}},
            {"slug": "m4-gjuha", "title": {
                "sq": "Gjuha e sigurisë në shtëpi",
                "en": "The safety conversation at home",
                "mk": "Разговорот за безбедност дома"}},
        ],
    },
}


def main() -> int:
    ROOT.mkdir(parents=True, exist_ok=True)
    (ROOT / "__init__.py").write_text(
        '"""Paketat e kurseve te reja (nje paket per kurs: services/courses/<slug>/)."""\n',
        encoding="utf-8")
    for slug, meta in COURSES.items():
        folder = ROOT / slug
        folder.mkdir(parents=True, exist_ok=True)
        (folder / "__init__.py").write_text(
            f'"""Kursi: {meta["titles"]["sq"]} ({meta["titles"]["en"]})."""\n',
            encoding="utf-8")
        lines = [
            '"""Metadata e kursit (gjeneruar nga tools/make_course_packages.py)."""',
            "",
            "COURSE = {",
        ]
        for key in ("slug", "audience", "level", "duration_min", "cert_valid_months", "sort_order"):
            value = slug if key == "slug" else meta[key]
            lines.append(f'    "{key}": {value!r},')
        for key in ("titles", "summaries", "descriptions_md"):
            lines.append(f'    "{key}": {{')
            for lang, value in meta[key].items():
                lines.append(f'        "{lang}": {value!r},')
            lines.append("    },")
        lines.append('    "modules": [')
        for module in meta["modules"]:
            lines.append("        {")
            lines.append(f'            "slug": {module["slug"]!r},')
            lines.append('            "title": {')
            for lang, value in module["title"].items():
                lines.append(f'                "{lang}": {value!r},')
            lines.append("            },")
            lines.append("        },")
        lines.append("    ],")
        lines.append("}")
        lines.append("")
        (folder / "course.py").write_text("\n".join(lines), encoding="utf-8")
        print(f"krijova {folder}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
