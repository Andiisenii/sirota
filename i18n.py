"""Sirota — lokalizimi i ndërfaqes në tri gjuhë: shqip (sq), anglisht (en), maqedonisht (mk).

Përdorimi në shabllon:  {{ t('nav_courses') }}
Përdorimi në kod:        t('course_count', n=5)
Interpolimi:             {n}, {name} …
"""
from __future__ import annotations

import re
from datetime import datetime
from typing import Any, Optional

from flask import g, request, session

# (sq, en, mk)
STRINGS: dict[str, tuple[str, str, str]] = {
    # ---------------------------------------------------------------- navi
    "nav_courses": ("Kurset", "Courses", "Курсеви"),
    "nav_how": ("Si funksionon", "How it works", "Како работи"),
    "nav_for_org": ("Për organizatat", "For organisations", "За организации"),
    "nav_verify": ("Verifikimi", "Verify", "Верификација"),
    "nav_login": ("Hyr", "Log in", "Најава"),
    "nav_register": ("Regjistrohu", "Sign up", "Регистрирај се"),
    "nav_my_learning": ("Trajnimet e mia", "My learning", "Моето учење"),
    "nav_logout": ("Dil", "Log out", "Одјава"),
    "nav_admin": ("Paneli", "Panel", "Панел"),
    "nav_org": ("Organizata ime", "My organisation", "Моја организација"),
    "lang_label": ("Gjuha", "Language", "Јазик"),
    "theme_label": ("Tema", "Theme", "Тема"),

    # ---------------------------------------------------------------- hero
    "hero_eyebrow": ("Trajnime falas për sigurinë kibernetike", "Free cyber security training", "Бесплатна обука за сајбер безбедност"),
    "hero_title": ("Mëso të mbrohesh. Certifikohu.", "Learn to protect yourself. Get certified.", "Научи да се заштитуваш. Сертификувај се."),
    "hero_lead": (
        "Kurse të shkurtra, në shqip, maqedonisht dhe anglisht — me leksione konkrete, "
        "kuize me skenarë realë dhe certifikatë që mund ta verifikosh kudo.",
        "Short courses in Albanian, Macedonian and English — practical lessons, "
        "real-life scenario quizzes and a certificate you can verify anywhere.",
        "Кратки курсеви на македонски, албански и англиски — практични лекции, квизови со "
        "реални сценарија и сертификат што може да се провери секаде.",
    ),
    "hero_cta_primary": ("Fillo trajnimin falas", "Start free training", "Почни бесплатна обука"),
    "hero_cta_secondary": ("Shiko kurset", "Browse courses", "Види курсеви"),
    "hero_meta_1": ("Pa kosto · me sponsorizim të organizatës", "Free · sponsored by your organisation", "Безплатно · спонзорирано од организацијата"),
    "hero_meta_2": ("Certifikatë me QR, e verifikueshme", "QR certificate, publicly verifiable", "Сертификат со QR, се проведува јавно"),
    "hero_meta_3": ("Për punonjës, prindër, mësues dhe fëmijë", "For employees, parents, teachers and kids", "За вработени, родители, наставници и деца"),

    # ---------------------------------------------------------------- karakteristikat
    "features_title": ("Pse Sirota", "Why Sirota", "Зошто Сирота"),
    "features_lead": ("Gjashtë arsye pse trajnimi kibernetik duhet të jetë i thjeshtë dhe falas.", "Six reasons cyber awareness training should be simple and free.", "Шест причини за обуката да биде едноставна и бесплатна."),
    "feature_1_title": ("Leksione të shkurtra", "Short lessons", "Кратки лекции"),
    "feature_1_text": ("Një ide për leksion, 3–5 minuta lexim. Pa video, pa prishje me internet të dobët.", "One idea per lesson, 3–5 minutes of reading. No video, works on weak internet.", "Една идеја по лекција, 3–5 минути читање. Без видео, работи и на слаб интернет."),
    "feature_2_title": ("Kuize me skenarë realë", "Real scenario quizzes", "Квизови со реални сценарија"),
    "feature_2_text": ("Pyetje si në jetën reale: «A është ky email i sigurt?» — me shpjegim pas çdo përgjigje.", "Questions like real life: “Is this email safe?” — with an explanation after every answer.", "Прашања како во животот: „Дали овој мејл е безбеден?“ — со објаснување по секој одговор."),
    "feature_3_title": ("Certifikatë e verifikueshme", "Verifiable certificate", "Проверлив сертификат"),
    "feature_3_text": ("PDF me kod QR që çdo ekuip mund ta verifikojë online — dhe revokohet nëse duhet.", "A PDF with a QR code anyone can verify online — and revocable when needed.", "PDF со QR-код кој секој може да провери онлај — и се поништува ако треба."),
    "feature_4_title": ("Tri gjuhë", "Three languages", "Три јазици"),
    "feature_4_text": ("Shqip, maqedonisht dhe anglisht — për punonjës, prindër dhe fëmijë.", "Albanian, Macedonian and English — for employees, parents and kids.", "Албански, македонски и англиски — за вработени, родители и деца."),
    "feature_5_title": ("Për të rritur dhe fëmijë", "For adults and kids", "За возрасни и деца"),
    "feature_5_text": ("Përmbajtje e avancuar për profesionistët, histori dhe ilustra për fëmijët 6–14 vjeç.", "Advanced content for professionals, stories and illustrations for kids 6–14.", "Напредна содржина за професионалци, приказни и слики за деца 6–14 години."),
    "feature_6_title": ("Dëshmi për audit", "Audit evidence", "Доказ за ревизија"),
    "feature_6_text": ("Organizatat marrin raport me progresin e ekipit, si CSV ashtu edhe PDF.", "Organisations get a team progress report, as CSV and as PDF.", "Организациите добиваат извештај за напредокот на тимот, во CSV и PDF."),

    # ---------------------------------------------------------------- si funksionon
    "how_title": ("Si funksionon", "How it works", "Како работи"),
    "how_lead": ("Katër hapa nga zero deri te certifikatë.", "Four steps from zero to a certificate.", "Четири чекори од нула до сертификат."),
    "how_1_title": ("Regjistrohu", "Sign up", "Регистрирај се"),
    "how_1_text": ("Email, emri dhe organizata (nëse ke). Fjalëkalimi i ruajtur i sigurt.", "Email, name and organisation (if you have one). Password stored safely.", "Е-пошта, име и организација (ако имате). Лозинката се чува безбедно."),
    "how_2_title": ("Zgjidh kursin", "Pick a course", "Избери курс"),
    "how_2_text": ("Leksione të ndara në module; vazhdon aty ku e le. Nga telefoni ose kompjuteri.", "Lessons split into modules; continue where you stopped. Phone or computer.", "Лекциите се поделени во модули; продолжуваш каде што застанал. Телефон или компјутер."),
    "how_3_title": ("Mëso dhe testu", "Learn and test", "Учи и тестирај"),
    "how_3_text": ("Çdo modul ka kuiz me skenarë. Nuk ka gjakë — thjesht mëso dhe provo përsëri.", "Every module has a scenario quiz. No penalty — just learn and retry.", "Секој модул има квиз со сценарија. Без казни — само учи и пробај повторно."),
    "how_4_title": ("Merr certifikatën", "Get your certificate", "Земи сертификат"),
    "how_4_text": ("Certifikatë PDF me QR. Verifikohet online nga kushdo, kudo.", "A PDF certificate with a QR. Verified online by anyone, anywhere.", "PDF сертификат со QR. Се проверува онлај од секој, секаде."),

    # ---------------------------------------------------------------- katalogu
    "catalog_title": ("Kurset", "Courses", "Курсеви"),
    "catalog_lead": ("Çdo kurs ka module, leksione dhe kuiz në fund. Gjithmonë falas për përdoruesin.", "Every course has modules, lessons and a final quiz. Always free for the learner.", "Секој курс има модули, лекции и завршен квиз. Секогаш бесплатно за корисникот."),
    "catalog_empty": ("Kurset janë duke u përgatitur. Kthehu sërish te shpejt.",
                      "Courses are being prepared. Come back soon.",
                      "Курсевите се подготвуваат. Врати се наскоро."),
    "course_modules": ("{n} module", "{n} modules", "{n} модули"),
    "course_lessons": ("{n} leksion", "{n} lessons", "{n} лекции"),
    "course_duration": ("{n} minuta", "{n} minutes", "{n} минути"),
    "course_free": ("Falas", "Free", "Бесплатно"),
    "course_start": ("Fillo", "Start", "Почни"),
    "course_continue": ("Vazhdo", "Continue", "Продолжи"),
    "course_audience_workers": ("Për punonjës", "For employees", "За вработени"),
    "course_audience_parents": ("Për prindër", "For parents", "За родители"),
    "course_audience_teachers": ("Për mësues", "For teachers", "За наставници"),
    "course_audience_kids": ("Për fëmijë", "For kids", "За деца"),
    "course_level": ("Nivel", "Level", "Ниво"),
    "level_basics": ("Bazë", "Basics", "Основи"),
    "level_intermediate": ("Mesatar", "Intermediate", "Средно"),
    "level_advanced": ("Avancuar", "Advanced", "Напредно"),
    "course_coming_soon": ("Së shpejt", "Coming soon", "Наскоро"),

    # ---------------------------------------------------------------- hyrje / regjistrim
    "login_title": ("Hyr në Sirotë", "Log in to Sirota", "Најава во Сирота"),
    "login_lead": ("Vazhdo ku e lashë.", "Continue where you left off.", "Продолжи каде што застанал."),
    "register_title": ("Krijo llogari", "Create an account", "Креирај сметка"),
    "register_lead": ("Falas, për të gjithë. Të dhënat mbeten të tua.", "Free, for everyone. Your data stays yours.", "Бесплатно, за сите. Твоите податоци остануваат твои."),
    "field_email": ("Email", "Email", "Е-пошта"),
    "field_password": ("Fjalëkalimi", "Password", "Лозинка"),
    "field_name": ("Emri i plotë", "Full name", "Име и презиме"),
    "field_organization": ("Organizata (opsional)", "Organisation (optional)", "Организација (опционо)"),
    "field_password_hint": ("Të paktën 8 shenja.", "At least 8 characters.", "Најмалку 8 знаци."),
    "btn_login": ("Hyr", "Log in", "Најава"),
    "btn_register": ("Regjistrohu", "Sign up", "Регистрирај се"),
    "auth_no_account": ("Nuk ke llogari?", "No account?", "Немаш сметка?"),
    "auth_have_account": ("Ke llogari?", "Have an account?", "Имаш сметка?"),
    "auth_error_login": ("Email ose fjalëkalimi është i pasaktë.", "Wrong email or password.", "Неточен е-пошта или лозинка."),
    "auth_error_register": ("Regjistrimi dështoi. Kontrollo të dhënat.", "Sign-up failed. Check your details.", "Регистрацијата не успеа. Провери ги податоците."),
    "auth_registered": ("Llogaria u krijua. Mirë se vini në Sirotë!", "Account created. Welcome to Sirota!", "Сметката е создадена. Добредојте во Сирота!"),
    "auth_confirm_email": ("Kontrollo email-in për të konfirmuar llogarinë.", "Check your email to confirm the account.", "Проверете го вашиот е-пошта за потврда на сметката."),
    "auth_email_exists": ("Ky email është i regjistruar tashmë — hyr ose kërko rikuperimin e fjalëkalimit.", "This email is already registered — log in or reset the password.", 'Овој е-пошта веќе е регистрирана — најавете се или ресетирајте ја лозинката.'),
    "auth_service_unavailable": ("Shërbimi i hyrjes nuk është në disponueshëm. Provo përsëri.", "The login service is unavailable. Please try again.", "Услугата за најава не е достапна. Обидете се повторно."),

    # ---------------------------------------------------------------- paneli i përdoruesit
    "app_title": ("Trajnimet e mia", "My learning", "Моето учење"),
    "app_lead": ("Kurse në vazhdim, progresi dhe certifikatat e tua.", "Courses in progress, your progress and certificates.", 'Курсеви во тек, твојот напредок и сертификатите.'),
    "app_no_courses": ("Nuk ke ende asnjë kurs. Zgjidh një nga katalogu.", "No courses yet. Pick one from the catalogue.", 'Немаш уште избран курс.'),
    "app_progress": ("Progresi", "Progress", "Напредок"),
    "app_certificates": ("Certifikatat e mia", "My certificates", "Моите сертификати"),
    "app_continue": ("Vazhdo ku ndalove", "Continue where you left off", "Продолжи каде што застанал"),
    "app_completed": ("Përfunduar", "Completed", "Завршено"),
    "app_no_certificates": ("Nuk ke ende certifikatë. Përfundo një kurs për ta marrë.", " no certificate yet. Finish a course to earn one.", 'Сè уште немаш сертификат. Заврши курс за да добиеш еден.'),

    # ---------------------------------------------------------------- verifikimi
    "verify_title": ("Verifikimi i certifikatës", "Certificate verification", "Верификација на сертификат"),
    "verify_lead": ("Shkruaj kodin e certifikatës ose skano QR-në.", "Enter the certificate code or scan the QR.", "Внеси го кодот на сертификатот или скенирај го QR-кодот."),
    "verify_input": ("Kodi i certifikatës", "Certificate code", "Код на сертификатот"),
    "verify_button": ("Verifiko", "Verify", "Провери"),
    "verify_valid": ("Certifikatë e vlefshme", "Valid certificate", "Важечки сертификат"),
    "verify_revoked": ("Certifikatë e revokuar", "Revoked certificate", "Поништен сертификат"),
    "verify_expired": ("Certifikatë e skaduar", "Expired certificate", "Истечен сертификат"),
    "verify_not_found": ("Nuk u gjet certifikatë me këtë kod.", "No certificate found with this code.", "Не е пронајден сертификат со овој код."),

    # ---------------------------------------------------------------- fundi
    "footer_tagline": ("Siguria kibernetike, e thjeshtë dhe falas për të gjithë.", "Cyber security, simple and free for everyone.", "Сајбер безбедноста, едноставна и бесплатна за сите."),
    "footer_courses": ("Kurset", "Courses", "Курсеви"),
    "footer_about": ("Rreth nesh", "About", "За нас"),
    "footer_legal": ("Ligjore", "Legal", "Правни"),
    "footer_contact": ("Kontakt", "Contact", "Контакт"),
    "footer_rights": ("Të gjitha të drejtat e ruajtura.", "All rights reserved.", "Сите права се задржани."),
    "footer_made": ("Sirota — trajnime për sigurinë kibernetike.", "Sirota — cyber security training.", "Сирота — обуки за сајбер безбедност."),

    # ---------------------------------------------------------------- FAQ
    "faq_1_q": ("A është vërtet falas trajnimi?", "Is the training really free?", "Дали навистина е бесплатна обуката?"),
    "faq_1_a": ("Po. Kurset dhe kuizet janë falas për çdokënd. Organizatat sponsorizojnë certifikatat për ekipin e tyre, ndërsa çdo përdorues trajnohet falas.", "Yes. Courses and quizzes are free for everyone. Organisations sponsor the certificates for their team; every learner trains free of charge.", "Да. Курсевите и квизовите се бесплатни за сите. Организациите го спонзорираат сертификатот за својот тим, а секој корисник се обучува бесплатно."),
    "faq_2_q": ("Sa kohë merr një kurs?", "How long does a course take?", "Колку време трае еден курс?"),
    "faq_2_a": ("Leksionet janë 3–5 minuta. Kursi bazë «Higjiena kibernetike» është rreth 45 minuta gjithsej — mund ta bësh në një pauzë kafe.", "Lessons are 3–5 minutes. The basic “Cyber Hygiene” course is about 45 minutes in total — you can finish it over a coffee break.", "Лекциите траат 3–5 минути. Основниот курс „Сајбер хигиена“ е околу 45 минути вкупно — можете да го завршите за време на кафе."),
    "faq_3_q": ("A duhet të jem i ndjuar me teknologjinë?", "Do I need to be good with technology?", "Дали треба да сум добар со технологијата?"),
    "faq_3_a": ("Jo. Nuk ka instalim, as video, as kod. Hap, lexo, përgjigju pyetjeve — kjo është e gjithë.", "No. No installation, no video, no code. Open, read, answer the questions — that's all.", "Не. Нема инсталација, ниту видео, ниту код. Отворете, прочитајте, одговорете — тоа е сè."),
    "faq_4_q": ("A janë të vërteta certifikatat? Kush i verifikon?", "Are the certificates real? Who verifies them?", "Дали сертификатите се вистински? Кој ги проверува?"),
    "faq_4_a": ("Çdo certifikatë ka një kod QR dhe një faqe publike ku verifikohet emri, data dhe statusi. Nëse nevojitet, organizata sponsorizuese mund ta revokojë.", "Every certificate has a QR code and a public page showing the name, date and status. If needed, the sponsoring organisation can revoke it.", "Секој сертификат има QR-код и јавна страница со име, датум и статус. По потреба, организацијата-спонзор може да го поништи."),
    "faq_5_q": ("Çfarë ndodh me të dhënat e mia?", "What happens to my data?", "Што се случува со моите податоци?"),
    "faq_5_a": ("Merrim vetëm emailin dhe emrin që të duhet për llogarinë dhe certifikatën. Të dhënat mbeten në Shqipëri/BE dhe nuk shiten.", "We only take the email and name needed for your account and certificate. Data stays in the EU/Albania and is never sold.", "Земаме само е-пошта и име потребни за вашата сметка и сертификат. Податоците остануваат во ЕУ и никогаш не се продаваат."),
    "faq_6_q": ("Kur do të ketë kurset për fëmijë?", "When will the courses for kids be available?", "Кога ќе бидат достапни курсевите за деца?"),
    "faq_6_a": ("Po punohet për versionin e fëmijëve 6–14 vjeç: histori të shkurtra, ilustrime dhe kuize pa kundërnotë. Do të jetë gjithmonë falas.", "We are working on the 6–14 version: short stories, illustrations and quizzes with no penalty. It will always be free.", "Работиме на верзијата за деца 6–14 години: кратки приказни, илустрации и квизови без казни. Секогаш ќе биде бесплатно."),

    # ---------------------------------------------------------------- leksioni & kuizi
    "lesson_objectives": ("Çfarë do të mësosh", "What you will learn", "Што ќе научите"),
    "lesson_continue": ("Vazhdo te kuizi", "Continue to the quiz", "Продолжи кон квизот"),
    "lesson_mark_done": ("E kuptova — vazhdo", "Got it — continue", "Разбрана — продолжи"),
    "level_label": ("Niveli", "Level", "Ниво"),
    "lesson_video": ("Video i mësimit", "Lesson video", "Видео урок"),
    "lesson_video_hint": ("Videoja e shkurtër: ideja kryesore e leksionit. Pastaj lexo tekstin dhe përgjigju kuizit.", "Short video: the key idea of the lesson. Then read the text and answer the quiz.", "Кратко видео: главната идеја на урокот. Потоа прочитајте го текстот и одговорете на квизот."),
    "lesson_illustration": ("Ilustrim", "Illustration", "Илустрација"),
    "story_play": ("Luaj", "Play", 'Пусни'),
    "story_pause": ("Ndal", "Pause", "Запри"),
    "lesson_storyboard": ("Historia e leksionit", "The lesson story", "Приказниот урок"),
    "lesson_read_time": ("{n} minuta lexim", "{n} min read", "{n} минути читање"),
    "lesson_next": ("Leksioni tjetër", "Next lesson", 'Следна лекција'),
    "lesson_prev": ("Leksioni i mëparshëm", "Previous lesson", 'Претходна лекција'),
    "lesson_back_course": ("Kthehu te kursi", "Back to the course", "Назад кон курсот"),
    "quiz_title": ("Kuizi i modulit", "Module quiz", "Квиз на модулот"),
    "quiz_subtitle": ("Përgjigjuni me qetësi — mund ta ripërsëritni sa herë të doni.", "Answer at your own pace — you can retry as often as you like.", "Одговорете со свој темпо — можете да го повторите колку што сакате."),
    "quiz_points": ("{n} pika", "{n} points", "{n} поени"),
    "quiz_right": ("Saktë", "Correct", "Точно"),
    "quiz_wrong": ("Jo saktë", "Not correct", "Неточно"),
    "quiz_correct_count": ("{n} / {total} të sakta", "{n} / {total} correct", '{n} / {total} точни одговори'),
    "quiz_question_n": ("Pyetja {n}", "Question {n}", "Прашање {n}"),
    "quiz_select_all": ("Zgjidhni të gjitha opsionet që vlejnë", "Select all the options that apply", "Изберете ги сите точни одговори"),
    "quiz_scenario": ("Skenar", "Scenario", "Сценарио"),
    "quiz_true_false": ("E vërtetë / e gabuar", "True / False", "Точно / Неточно"),
    "quiz_partial": ("Pjesërisht saktë", "Partially correct", "Делумно точно"),
    "quiz_partial_count": ("{hits} nga {total} përgjigje të sakta", "{hits} of {total} correct answers", "{hits} од {total} точни одговори"),
    "quiz_summary": ("{correct} plotësisht të sakta · {partial} pjesërisht të sakta · {total} gjithsej", "{correct} fully correct · {partial} partially correct · {total} in total", '{correct} целосно точни одговори · {partial} делумно точни · {total} вкупно'),
    "quiz_option_right_chosen": ("E saktë — e zgjedhur", "Correct — you selected it", "Точно — го избравте"),
    "quiz_option_right_missed": ("E saktë — nuk e zgjodhe", "Correct — you did not select it", "Точно — не го избравте"),
    "quiz_option_wrong_chosen": ("E gabuar — e zgjodhe", "Wrong — you selected it", "Неточно — го избравте"),
    "quiz_option_not_chosen": ("Nuk u zgjodh", "Not selected", "Не е избрано"),
    "quiz_multi_hint": ("Kjo është pyetje me më shumë përgjigje — shënoji TË GJITHA përgjigjet e sakta.", "This question has several correct answers — tick ALL of them.", "Ова прашање има повеќе точни одговори — означете ги СИТЕ."),
    "quiz_correct_answers": ("Përgjigjet e sakta", "Correct answers", "Точни одговори"),
    "verify_course": ("Kursi", "Course", "Курс"),
    "verify_holder": ("Mbajtësi", "Holder", 'Имател'),
    "verify_sponsor": ("Sponsorizuar nga", "Sponsored by", "Спонзорирано од"),
    "verify_issued": ("Lëshuar më", "Issued on", "Издадено на"),
    "verify_expires": ("Skadon më", "Expires on", "Истекува на"),
    "verify_demo_note": ("Certifikatë demonstrimi — verifikimi i plotë nga databaza fillon kur lidhet Supabase.", "Demo certificate — full database verification starts once Supabase is connected.", "Демо сертификат — целосната проверка од базата започнува кога се поврзува Supabase."),
    "quiz_your_answers": ("Përgjigjet e tua", "Your answers", "Твои одговори"),
    "quiz_submit": ("Dërgo përgjigjet", "Submit answers", "Испрати одговори"),
    "quiz_score": ("Rezultati", "Result", "Резултат"),
    "quiz_passed": ("Saktë! Vazhdo te moduli tjetër.", "Correct! Move on to the next module.", "Точно! Продолжи кон следниот модул."),
    "quiz_failed": ("Nuk ke arritur ende. Provo përsëri — nuk ka gjakë.", "Not yet. Try again — no penalty.", "Сè уште не си успеал. Обиди повторно — без казни."),
    "quiz_correct_answer": ("Përgjigjja e saktë", "Correct answer", "Точен одговор"),
    "quiz_your_answer": ("Përgjigjja jote", "Your answer", "Твој одговор"),
    "quiz_review": ("Shiko shpjegimin", "See the explanation", "Види го објаснувањето"),
    "quiz_retry": ("Provo përsëri", "Try again", "Обиди повторно"),
    "quiz_next_lesson": ("Leksioni tjetër", "Next lesson", "Следен лекција"),
    "course_progress": ("{pct}% e përfunduar", "{pct}% completed", "{pct}% завршено"),
    "course_started": ("Në vazhdim", "In progress", "Во тек"),
    "course_not_started": ("Nuk ke filluar ende", "Not started yet", 'Сè уште не си започнал'),
    "module_progress": ("{done}/{total} leksione", "{done}/{total} lessons", "{done}/{total} лекции"),
    "lesson_done": ("E përfunduar", "Completed", "Завршено"),
    "app_demo_notice": ("Loni demonstrim: progresi ruhet vetëm për këtë sesion. Hyr për ta ruajtur përgjithmonë.", "Demo mode: progress is kept only for this session. Log in to save it permanently.", "Демо режим: напредокот се чува само во оваа сесија. Најави се за да се зачува трајно."),
    "app_no_lesson": ("Leksioni nuk u gjet.", "Lesson not found.", "Лекцијата не е најдена."),
    "app_logout": ("Dil", "Log out", "Излогирај се"),

    # ---------------------------------------------------------------- gjenerale
    "error_404_title": ("Faqeja nuk u gjet", "Page not found", "Страницата не е најдена"),
    "error_404_text": ("Adresa që kërkuat nuk ekziston ose është zhvendosur.", "The address you asked for does not exist or has moved.", "Адресата што ја побара не постои или е преместеена."),
    "error_500_title": ("Diçka shkoi keq", "Something went wrong", "Нешто оде по зло"),
    "error_500_text": ("Gabim i papritur. Provo përsëri — nëse vazhdon, na shkruaj.", "An unexpected error. Try again — if it persists, write to us.", "Неочекувана грешка. Обиди повторно — ако продолжува, пиши ни."),
    "back_home": ("Kthehu në faqe kryesore", "Back to home", "Назад на почетна страница"),
    "skip_content": ("Kalo te përmbajtja", "Skip to content", "Оди на содржината"),
    "menu_open": ("Hap menunë", "Open menu", "Отвори мени"),
    "footer_privacy": ("Politika e privatësisë", "Privacy policy", "Политика за приватност"),
    "footer_terms": ("Kushtet e përdorimit", "Terms of use", "Услови за користење"),

    # ---------------------------------------------------------------- paneli i administratorit
    "admin_title": ("Paneli i përmbajtjes", "Content panel", "Панел за содржина"),
    "admin_lead": ("Shkruaj dhe redakto kurset, leksionet dhe kuizet në tri gjuhë — pa prekur kodin.", "Write and edit courses, lessons and quizzes in three languages — without touching the code.", "Пишувај и уреди курсеви, лекции и квизови на три јазици — без допир до кодот."),
    "admin_db_missing": ("Sistemi i databazës nuk është konfiguruar ende — plotëso SUPABASE_URL/KEY në .env", "The database system is not configured yet — fill in SUPABASE_URL/KEY in .env", "Системот на базата на податоци сè уште не е конфигуриран — пополнете SUPABASE_URL/KEY во .env"),
    "admin_db_service_missing": ("Çelësi i shërbimit mungon — plotëso SUPABASE_SERVICE_KEY në .env", "The service key is missing — fill in SUPABASE_SERVICE_KEY in .env", "Клучот за услугата недостава — пополнете SUPABASE_SERVICE_KEY во .env"),
    "admin_saved": ("U ruajt", "Saved", "Зачувано"),
    "admin_save_failed": ("Nuk u ruajt", "Not saved", "Не е зачувано"),
    "admin_save": ("Ruaj", "Save", "Зачувај"),
    "admin_edit": ("Redakto", "Edit", "Уреди"),
    "admin_courses": ("Kurset", "Courses", "Курсеви"),
    "admin_modules": ("Modulet", "Modules", "Модули"),
    "admin_lessons": ("Leksionet", "Lessons", "Лекции"),
    "admin_questions": ("Pyetjet", "Questions", "Прашања"),
    "admin_translations": ("Përkthimet", "Translations", "Преводи"),
    "admin_published_count": ("{n} të publikuara", "{n} published", "{n} објавени"),
    "admin_missing_translations": ("Gjuhët pa përkthim", "Missing translations", "Недостатни преводи"),
    "admin_all_translated": ("Të gjitha gjuhët janë të plotësuara.", "All languages are complete.", "Сите јазици се пополнети."),
    "admin_see_all": ("Shiko të gjitha", "See all", "Види ги сите"),
    "admin_quick_links": ("Lidhje të shpejta", "Quick links", "Брзи врски"),
    "admin_courses_quick_text": ("Redakto titujt, përshkruar dhe gjuhët e kurseve.", "Edit course titles, descriptions and languages.", "Уреди ги насловите, описите и јазиците на курсевите."),
    "admin_translations_quick_text": ("Shiko çfarë mungon në sq, en dhe mk.", "See what is missing in sq, en and mk.", "Види што недостава во sq, en и mk."),
    "admin_recent_courses": ("Kurset e fundit", "Latest courses", "Најнови курсеви"),
    "admin_col_course": ("Kursi", "Course", "Курс"),
    "admin_col_audience": ("Audienca", "Audience", "Целна група"),
    "admin_col_level": ("Niveli", "Level", "Ниво"),
    "admin_col_langs": ("Gjuhët", "Languages", "Јазици"),
    "admin_col_lessons": ("Leksionet", "Lessons", "Лекции"),
    "admin_col_actions": ("Veprimet", "Actions", 'Действа'),
    "admin_col_lesson": ("Leksioni", "Lesson", "Лекција"),
    "admin_col_module": ("Moduli", "Module", "Модул"),
    "admin_col_status": ("Statusi", "Status", "Статус"),
    "admin_col_type": ("Lloji", "Type", "Тип"),
    "admin_col_content": ("Përmbajtja", "Content", "Содржина"),
    "admin_audience_employees": ("Për punonjës", "For employees", "За вработени"),
    "admin_audience_parents": ("Për prindër", "For parents", "За родители"),
    "admin_audience_teachers": ("Për mësues", "For teachers", "За наставници"),
    "admin_audience_kids_6_10": ("Fëmijë 6–10 vjeç", "Kids 6–10", "Деца 6–10 години"),
    "admin_audience_kids_11_14": ("Fëmijë 11–14 vjeç", "Kids 11–14", "Деца 11–14 години"),
    "admin_level_basics": ("Bazë", "Basics", "Основи"),
    "admin_level_intermediate": ("Mesatar", "Intermediate", "Средно"),
    "admin_level_advanced": ("Avancuar", "Advanced", "Напредно"),
    "admin_courses_title": ("Kurset", "Courses", "Курсеви"),
    "admin_courses_lead": ("Të gjitha kurset, gjuhët e përkthyera dhe statusi i botimit.", "All courses, translated languages and publishing status.", "Сите курсеви, преведените јазици и статусот на објавување."),
    "admin_published": ("Publik", "Published", "Објавено"),
    "admin_unpublished": ("Jo i publikuar", "Not published", "Необјавено"),
    "admin_missing": ("MUNGON", "MISSING", "НЕДОСТАА"),
    "admin_present": ("Në rregull", "OK", "Во ред"),
    "admin_back_panel": ("Kthehu te paneli", "Back to panel", "Назад кон панелот"),
    "admin_back_courses": ("Kthehu te kurset", "Back to courses", "Назад кон курсевите"),
    "admin_back": ("Kthehu", "Back", "Назад"),
    "admin_edit_course": ("Redakto kursin", "Edit course", "Уреди курс"),
    "admin_course_lead": ("Titulli, përshkrimi dhe fushat e kursit në tri gjuhë.", "Title, description and course fields in three languages.", "Насловот, описот и полињата на курсот на три јазици."),
    "admin_course_fields": ("Fushat e kursit", "Course fields", "Полиња на курсот"),
    "admin_field_audience": ("Audienca", "Audience", "Целна група"),
    "admin_field_level": ("Niveli", "Level", "Ниво"),
    "admin_field_sort_order": ("Renditja", "Order", "Редослед"),
    "admin_hint_sort_order": ("Numër më i vogël = më lart në listë.", "Lower number = higher in the list.", "Помал број = погоре на листата."),
    "admin_field_cert_months": ("Vlefshmëria e certifikatës (muaj)", "Certificate validity (months)", "Важење на сертификатот (месеци)"),
    "admin_hint_cert_months": ("0 = pa skadencë.", "0 = no expiry.", "0 = без истекување."),
    "admin_field_published": ("Publikohet në katalog", "Published in the catalogue", "Објавено во каталогот"),
    "admin_hint_published": ("Pa këtë, kursi nuk shfaqet publikisht.", "Without this the course is not shown publicly.", "Без ова, курсот не се прикажува јавно."),
    "admin_field_title": ("Titulli", "Title", "Наслов"),
    "admin_field_summary": ("Përmbledhja", "Summary", 'Скратено описание'),
    "admin_field_description": ("Përshkrimi (Markdown)", "Description (Markdown)", "Опис (Markdown)"),
    "admin_markdown_hint": ("Markdown: **bold**, *italic*, - listë, ## titull.", "Markdown: **bold**, *italic*, - list, ## heading.", "Markdown: **bold**, *italic**, - листа, ## наслов."),
    "admin_course_lessons": ("Leksionet e kursit", "Course lessons", "Лекции на курсот"),
    "admin_status_draft": ("Draft", "Draft", "Нацрт"),
    "admin_status_review": ("Në rishikim", "In review", "Во преглед"),
    "admin_status_published": ("Publik", "Published", "Објавено"),
    "admin_no_courses": ("Nuk ka ende kurse.", "No courses yet.", "Нема уште курсеви."),
    "admin_no_lessons": ("Nuk ka ende leksione në këtë kurs.", "No lessons in this course yet.", "Нема уште лекции во овој курс."),
    "admin_quiz": ("Kuizi", "Quiz", "Квиз"),
    "admin_lesson_title": ("Redakto leksionin", "Edit lesson", "Уреди лекција"),
    "admin_lesson_lead": ("Teksti, objektivat dhe statusi i leksionit në tri gjuhë.", "Lesson text, objectives and status in three languages.", "Текстот, целите и статусот на лекцијата на три јазици."),
    "admin_lesson_fields": ("Fushat e leksionit", "Lesson fields", "Полиња на лекцијата"),
    "admin_field_duration": ("Kohëzgjatja (minuta)", "Duration (minutes)", "Траење (минути)"),
    "admin_field_passing": ("Pragjeti i kalimit (%)", "Passing score (%)", "Боење на оценка (%)"),
    "admin_field_status": ("Statusi i përmbajtjes", "Content status", "Статус на содржината"),
    "admin_field_kids": ("Përmbajtje për fëmijë", "Content for kids", "Содржина за деца"),
    "admin_hint_kids": ("Shënon kuizin për versionin e fëmijëve 6–14 vjeç.", "Marks the quiz for the 6–14 kids version.", "Го означува квизот за верзијата за деца 6–14 години."),
    "admin_field_body": ("Teksti i leksionit (Markdown)", "Lesson text (Markdown)", "Текст на лекцијата (Markdown)"),
    "admin_field_objectives": ("Objektivat (Markdown)", "Objectives (Markdown)", "Цели (Markdown)"),
    "admin_field_sources": ("Burimet", "Sources", "Извори"),
    "admin_hint_sources": ("Një burim për rresht, ose të ndara me presje.", "One source per line, or separated by commas.", "Еден извор по линија, или со запирки."),
    "admin_quiz_title": ("Redakto kuizin", "Edit quiz", "Уреди квиз"),
    "admin_quiz_lead": ("Pyetjet, opsionet dhe përgjigjet e sakta të leksionit.", "Questions, options and correct answers of the lesson.", "Прашањата, одговорите и точните одговори на лекцијата."),
    "admin_quiz_hint": ("Çdo ndryshim bëhet me butona brenda faqes — nuk nevojitet JavaScript.", "Every change is made with buttons on the page — no JavaScript needed.", "Секоја промена се прави со копчиња на страницата — не е потребен JavaScript."),
    "admin_question_n": ("Pyetja {n}", "Question {n}", "Прашање {n}"),
    "admin_remove_question": ("Hiq pyetjen", "Remove question", "Отстрани прашање"),
    "admin_field_type": ("Tipi i pyetjes", "Question type", "Тип на прашање"),
    "admin_field_points": ("Pikat", "Points", "Поени"),
    "admin_field_order": ("Renditja", "Order", "Редослед"),
    "admin_quiz_type_single": ("Një përgjigje e saktë", "Single answer", "Еден точен одговор"),
    "admin_quiz_type_multi": ("Shumë përgjigje të sakta", "Multiple answers", "Повеќе точни одговори"),
    "admin_quiz_type_scenario": ("Skenar", "Scenario", "Сценарио"),
    "admin_quiz_type_true_false": ("E vërtetë / e gabuar", "True / false", "Точно / неточно"),
    "admin_field_prompt": ("Teksti i pyetjes", "Question text", "Текст на прашањето"),
    "admin_field_scenario": ("Skenari (Markdown)", "Scenario (Markdown)", "Сценарио (Markdown)"),
    "admin_field_explanation": ("Shpjegimi pas përgjigjes", "Explanation after the answer", "Објаснување по одговорот"),
    "admin_options": ("Opsionet e përgjigjes", "Answer options", "Одговорите"),
    "admin_option_correct": ("E saktë", "Correct", "Точно"),
    "admin_no_options": ("Nuk ka ende opsione.", "No options yet.", "Нема уште одговори."),
    "admin_remove_option": ("Hiq", "Remove", "Отстрани"),
    "admin_add_option": ("Shto opsion", "Add option", "Додај одговор"),
    "admin_add_question": ("Shto pyetje", "Add question", "Додај прашање"),
    "admin_translations_title": ("Statusi i përkthimeve", "Translation status", "Статус на преводите"),
    "admin_translations_lead": ("Cilat gjuhë mungojnë për çdo kurs dhe leksion.", "Which languages are missing for each course and lesson.", "Кои јазици недоставаат за секој курс и лекција."),
    "admin_filter_lang": ("Filtro sipas gjuhës", "Filter by language", "Филтрирај по јазик"),
    "admin_filter_apply": ("Përdor filtrin", "Apply filter", "Примени го филтерот"),
    "admin_filter_all": ("Të gjitha gjuhët", "All languages", "Сите јазици"),
    "admin_filter_reset": ("Pastro filtrin", "Reset filter", "Исчисти го филтерот"),
    "admin_kind_course": ("Kurs", "Course", "Курс"),
    "admin_kind_lesson": ("Leksion", "Lesson", "Лекција"),
    "admin_no_rows": ("Nuk ka rreshta për këtë filtrim.", "No rows for this filter.", "Нема редови за овој филтер."),
    "admin_no_data": ("Nuk ka ende të dhëna për të shfaqur.", "No data to show yet.", "Нема уште податоци за приказ."),
    "admin_preview": ("Paraparje", "Preview", "Преглед"),

    # ---------------------------------------------------------------- faqet ligjore
    "legal_privacy_title": ("Politika e privatësisë", "Privacy policy", "Политика за приватност"),
    "legal_privacy_lead": ("Si i mbledhim, i përdorim dhe i ruajmë të dhënat e tua.", "How we collect, use and store your data.", "Како ги собираме, користиме и чуваме вашите податоци."),
    "legal_privacy_1_title": ("Çfarë mbledhim", "What we collect", "Што собираме"),
    "legal_privacy_1_text": ("Email-in dhe emrin që vendosni kur regjistroheni, progresin e leksioneve, përgjigjet e kuizeve dhe certifikatat e lëshuara. Nuk mbledhim asgjë që nuk i jepni vetë.", "The email and name you set when you sign up, lesson progress, quiz answers and the certificates we issue. We do not collect anything you do not give us.", "Е-поштата и името што ги задавате при регистрација, напредокот на часовите, одговорите на тестовите и издадените сертификати. Не собираме ништо што не ни го давате."),
    "legal_privacy_2_title": ("Pse i përdorim", "Why we use them", "Зошто ги користиме"),
    "legal_privacy_2_text": ("Për të ruajtur progresin, të vlerësojmë kuizet, të lëshojmë certifikatën dhe - vetëm me lejen tënde - të raportojmë trajnimin te organizata që e sponsorizon.", "To keep your progress, grade the quizzes, issue your certificate and - only with your consent - report the training to the sponsoring organisation.", 'За да го чуваме вашиот напредок, да ги оцениме тестовите, да го издадем сертификатот и — само со вашата согласност — да го известиме обуката кај организацијата што го спонзорира.'),
    "legal_privacy_3_title": ("Ku mbahen", "Where they are stored", "Каде се чуваат"),
    "legal_privacy_3_text": ("Në Supabase (PostgreSQL dhe autentikimi) dhe në Vercel, që shërben faqen. Të dhënat nuk shiten dhe nuk përdoren për reklama.", "In Supabase (PostgreSQL and authentication) and on Vercel, which serves the site. Your data is never sold and never used for advertising.", "Во Supabase (PostgreSQL и автентикацијата) и на Vercel, што го сервира сајтот. Вашите податоци никогаш не се продаваат и не се користат за реклама."),
    "legal_privacy_4_title": ("Sa gjatë i mbajmë", "How long we keep them", "Колку долго ги чуваме"),
    "legal_privacy_4_text": ("Llogaria dhe progresi mbeten derisa t'i fshish vetë ose deri në 24 muaj pas certifikatës. Tërheqja e një certifikate nuk e fshin historikun, por e shënon si të pavlefshme.", "The account and progress stay until you delete them or for 24 months after the certificate. Revoking a certificate does not erase the history - it marks the certificate as invalid.", "Налогот и напредокот остануваат сѐ додека ги избришете или 24 месеци по сертификатот. Повлекувањето на сертификат не ја брише историјата - го означува како неважечки."),
    "legal_privacy_5_title": ("Të drejtat e tua", "Your rights", "Вашите права"),
    "legal_privacy_5_text": ("Mund ta shohësh, ta ndryshosh ose ta fshish llogarinë dhe të kërkosh një kopje të të dhënave të tua. Përmes faqes Kontakt.", "You can view, change or delete your account and request a copy of your data. Use the Contact page.", 'Можете да ги прегледате, промените или избришете вашиот налог и да побарате копија од вашите податоци. Преку страницата „Контакт“.'),
    "legal_terms_title": ("Kushtet e përdorimit", "Terms of use", "Услови за користење"),
    "legal_terms_lead": ("Rregullat e thjeshta për përdorimin e Sirotës.", "The simple rules for using Sirota.", "Едноставните правила за користење на Сирота."),
    "legal_terms_1_title": ("Çfarë ofrojmë", "What we offer", "Што нудиме"),
    "legal_terms_1_text": ("Trajnime falas për individët dhe pako me certifikata për organizatat. Përmbajtja është edukative dhe mund të përditësohet me kohë.", "Free training for individuals and certificate packages for organisations. The content is educational and may change over time.", 'Безплатна обука за поединци и пакети со сертификати за организациите. Содржината е едукативна и може да се менува со тек на времето.'),
    "legal_terms_2_title": ("Llogaria jote", "Your account", "Вашиот налог"),
    "legal_terms_2_text": ("Mund të përdorësh një email dhe një fjalëkalim. Llogaria është personale dhe përgjegjësia për të është jote.", "Use one email address and one password. The account is personal and you are responsible for it.", "Користете една е-пошта и една лозинка. Налогот е личен и одговорноста за него е ваша."),
    "legal_terms_3_title": ("Kontenti është edukativ", "The content is educational", "Содржината е едукативна"),
    "legal_terms_3_text": ("Sirota nuk zëvendëson këshillën profesionale të sigurisë kibernetike. Në rast aksidentesh, kontakto ekipin e sigurisë së organizatës tënde.", "Sirota does not replace professional security advice. After an incident, contact your organisation's security team.", "Сирота не заменува професионален совет за безбедност. По инцидент, контактирајте го тимот за безбедност на вашата организација."),
    "legal_terms_4_title": ("Certifikatat", "Certificates", "Сертификатите"),
    "legal_terms_4_text": ("Çdo certifikatë ka kod unik dhe faqe publike verifikimi. Certifikatat mund të revokohen kur kushtet e kursit nuk plotësohen.", "Every certificate has a unique code and a public verification page. Certificates may be revoked when the course requirements are not met.", "Секој сертификат има единствен код и јавна страница за проверка. Сертификатите можат да бидат повлечени кога условите на курсот не се исполнети."),
    "legal_terms_5_title": ("Ndryshimet", "Changes", "Промени"),
    "legal_terms_5_text": ("Mund t'i ndryshojmë kurset dhe kushtet. Ndryshimet e rëndësishme shpallen në faqe dhe në buletinin e organizatës.", "We may change the courses and these terms. Important changes are announced on the site and in the organisation's newsletter.", "Можеме да ги менуваме курсевите и овие услови. Важните промени се објавуваат на сајтот и во билтенот на организацијата."),
    "legal_contact_title": ("Kontakt", "Contact", "Контакт"),
    "legal_contact_lead": ("Pyetje, gabime në përmbajtje ose kërkesë për partneritet? Na shkruaj.", "Questions, mistakes in the content or a partnership request? Write to us.", "Прашања, грешки во содржината или барање за соработка? Пишете ни."),
    "legal_contact_email_label": ("Email", "Email", "Е-пошта"),
    "legal_contact_email_text": ("Për çdo gjë që lidhet me Sirotën, shkruaj në {email}. Përgjigjem brenda tri ditësh pune.", "For anything about Sirota, write to {email}. We reply within three working days.", "За сè што е поврзано со Сирота, пишете на {email}. Одговараме во рок од три работни дена."),
    "legal_contact_org_label": ("Për organizatat", "For organisations", "За организациите"),
    "legal_contact_org_text": ("Trajnim i stafit, evidence pack për audit dhe licencim për MKD-CIRT e organizata të ngjashme.", "Staff training, audit evidence packs and licensing for MKD-CIRT and similar organisations.", 'Обука на персоналот, пакети докази за ревизија и лиценцирање за МКД-ЦИРТ и слични организации.'),
    "legal_contact_bug_label": ("Gjetët një gabim?", "Found a mistake?", "Пронајдовте грешка?"),
    "legal_contact_bug_text": ("Na e thuaj - e shënojmë dhe e korrigjojmë në versionin e ardhshëm.", "Tell us - we note it and fix it in the next version.", "Кажете ни - го забелуваме и го поправаме во следната верзија."),
    "legal_hub_title": ("Ligjore", "Legal", "Правни"),
    "legal_hub_lead": ("Politika e privatësisë, kushtet e përdorimit dhe kontakti.", "Privacy policy, terms of use and contact.", "Политика за приватност, услови за користење и контакт."),

    # ---------------------------------------------------------------- provimi (exam)
    "exam_title": ("Provimi i certifikimit", "Certification exam", "Испит за сертификација"),
    "exam_lead": ("Testi përfundimtar për certifikatën e këtij kursi.", "The final test for this course certificate.", "Завршниот тест за сертификатот на овој курс."),
    "exam_notice_title": ("Rregullat e provimit — lexo mirë", "Exam rules — read carefully", "Правила на испитот — прочитајте внимателно"),
    "exam_rules_1": ("Nuk lejohet copy-paste gjatë provimit.", "Copy and paste are not allowed during the exam.", "Копирањето и лепењето не се дозволени за време на испитот."),
    "exam_rules_2": ("Nuk lejohet ndërrimi i tabit ose dritares; provi zhvillet vetëm në këtë faqe.", "You may not switch tabs or windows; the exam runs only in this page.", "Не смее да менувате јазичиња или прозорци; испитот се одвива само на оваа страница."),
    "exam_rules_3": ("Ora fillon kur shtypni \"Fillo testin\" dhe nuk ndalet. Koha varet nga niveli i kursit.", "The timer starts when you press \"Start the test\" and does not stop. The limit depends on the course level.", 'Времето започнува кога ќе притиснете „Почни испит“ и не се запира. Времето зависи од нивото на курсот.'),
    "exam_rules_4": ("Pyetjet shfaqen një nga një; mund të kthehesh te pyetjet e mëparshme dhe t\u2019i ndryshosh përgjigjet.", "Questions appear one by one; you can go back to previous questions and change your answers.", "Прашањата се прикажуваат едно по едно; можете да се вратите на претходни прашања и да ги смените одговорите."),
    "exam_rules_5": ("Nëse shkelni ndonjë rregull, provi bëhet i pavlefshëm dhe certifikata nuk lëshohet.", "If you break any rule, the attempt becomes invalid and no certificate is issued.", "Ако прекршите некое правило, испитот станува неважечки и не се издава сертификат."),
    "exam_rules_6": ("Duhet të keti përfunduar të gjitha leksionet e kursit para se të filloni.", "You must finish all course lessons before you start.", "Мора да ги завршите сите часови на курсот пред да започнете."),
    "exam_rules_7": ("Provi i dështuar mund ta përsërisni më vonë.", "A failed attempt can be repeated later.", "Неуспешниот испит може да се повтори подоцна."),
    "exam_start": ("Fillo testin", "Start the test", "Почни испит"),
    "exam_time_limit": ("Koha: {minutes} minuta", "Time limit: {minutes} minutes", "Време: {minutes} минути"),
    "exam_questions_count": ("Pyetje: {count}", "Questions: {count}", "Прашања: {count}"),
    "exam_requirement_done": ("Kursi është përfunduar — mund të filloni.", "Course completed — you can start.", "Курсот е завршен — можете да започнете."),
    "exam_requirement_missing": ("Duhet të përfundosh {done}/{total} leksione para se të filloni.", "You must finish {done}/{total} lessons before you start.", "Мора да завршите {done}/{total} часови пред да започнете."),
    "exam_already_started": ("Ke një provim aktiv — vazhdo aty.", "You have an active attempt — continue there.", "Имате активен испит — продолжете таму."),
    "exam_question_of": ("Pyetja {index} nga {total}", "Question {index} of {total}", "Прашање {index} од {total}"),
    "exam_next": ("Tjetra", "Next", "Следно"),
    "exam_prev": ("Kthehu te pyetja e mëparshme", "Back to previous question", "Назад кон претходното прашање"),
    "exam_submit": ("Dorëzo provin", "Submit the exam", "Предај го испитот"),
    "exam_confirm_title": ("Të gjitha përgjigjet?", "All answered?", "Сите одговори?"),
    "exam_confirm_text": ("Ke përgjigjur {answered} nga {total} pyetje. Pas dorëzimit nuk mund ta ndryshosh.", "You answered {answered} of {total} questions. After submitting you cannot change them.", 'Одговоривте на {answered} од {total} прашања. По предавањето не може да ги менувате.'),
    "exam_confirm_yes": ("Po, dorëzo", "Yes, submit", "Да, предај"),
    "exam_back": ("Kthehu te pyetja e fundit", "Back to the last question", "Назад на последното прашање"),
    "exam_result_title": ("Rezultati i provimit", "Exam result", "Резултат од испитот"),
    "exam_result_passed": ("Provimi u kalua. Certifikata u lëshua automatikisht.", "The exam was passed. The certificate was issued automatically.", "Испитот е положен. Сертификатот е издаден автоматски."),
    "exam_result_failed": ("Provimi dështoi. Mund ta përsërisni kur të jeni gati.", "The exam failed. You can repeat it when ready.", "Испитот не е положен. Можете да го повторите кога ќе бидете подготвени."),
    "exam_result_invalid": ("Provi u bë i pavlefshëm për shkelje të rregullave. Certifikata nuk lëshohet.", "The attempt became invalid because rules were broken. No certificate is issued.", "Испитот стана неважечки поради прекршување на правилата. Не се издава сертификат."),
    "exam_score": ("Pikët: {score}%", "Score: {score}%", "Број на поени: {score}%"),
    "exam_violation_title": ("Shkeljet e regjistruara", "Recorded violations", "Запишани прекршувања"),
    "exam_violation_warning": ("Kujdes: kjo shkelje u regjistrua. Provi vazhdon, por shkeljet e tepërta e bëjnë të pavlefshëm.", "Warning: this violation was recorded. The exam continues, but too many violations invalidate it.", 'Внимание: ова прекршување е запишано. Испитот продолжува, но премногу прекршувања го прават неважечки.'),
    "exam_violation_copy": ("Kopje ose ngjitje (copy-paste)", "Copy or paste", "Копирање или лепење"),
    "exam_violation_tab": ("Ndërrim tabi ose dritares", "Tab or window switch", "Менување јазиче или прозорец"),
    "exam_time_up": ("Koha mbaroi — provi u dorëzua automatikisht.", "Time is up — the exam was submitted automatically.", "Времето истече — испитот беше автоматски предаден."),
    "exam_copy_blocked": ("Kopje/ngjitje është i bllokuar gjatë provimit.", "Copy/paste is blocked during the exam.", "Копирањето/лепењето е блокирано за време на испитот."),
    "exam_no_questions": ("Ky kurs nuk ka ende pyetje për provim.", "This course has no exam questions yet.", "Овој курс сè уште нема прашања за испит."),
    "exam_review_note": ("Shënimi i administratorit", "Admin note", "Белешка од администраторот"),
    "exam_certificate_pending": ("Certifikata nuk u lësua ende — provo përsëri ose kontakto administratorin.", "The certificate has not been issued yet — try again or contact the administrator.", "Сертификатот сè уште не е издаден — обидете се повторно или контактирајте со администраторот."),
    "exam_certificate_issued": ("Certifikata u lëshua", "Certificate issued", "Сертификатот е издаден"),
    "quiz_questions": ("pyetje", "questions", "прашања"),
    "app_module_lessons": ("leksione", "lessons", "лекции"),
    "admin_code": ("Kodi", "Code", "Код"),

    # ---------------------------------------------------------------- paneli admin
    "admin_dashboard": ("Paneli", "Dashboard", "Контролна табла"),
    "admin_users": ("Përdoruesit", "Users", "Корисници"),
    "admin_certificates": ("Certifikatat", "Certificates", "Сертификати"),
    "admin_exams": ("Provimet", "Exams", "Испити"),
    "admin_messages": ("Mesazhet", "Messages", "Пораки"),
    "admin_stats_users": ("Përdorues", "Users", "Корисници"),
    "admin_stats_certs": ("Certifikata aktive", "Active certificates", "Активни сертификати"),
    "admin_stats_exams": ("Provime pa certifikatë", "Exams without certificate", "Испити без сертификат"),
    "admin_stats_messages": ("Mesazhe të reja", "New messages", "Нови пораки"),
    "admin_search": ("Kërko", "Search", "Пребарај"),
    "admin_user": ("Përdorues", "User", "Корисник"),
    "admin_role": ("Roli", "Role", "Улога"),
    "admin_status": ("Statusi", "Status", "Статус"),
    "admin_joined": ("U regjistrua", "Joined", "Се регистрирал"),
    "admin_progress": ("Progresi", "Progress", "Напредок"),
    "admin_active": ("Aktiv", "Active", "Активен"),
    "admin_suspended": ("Pezulluar", "Suspended", "Суспендиран"),
    "admin_suspend": ("Pezullo", "Suspend", "Суспендирај"),
    "admin_activate": ("Aktivizo", "Activate", "Активирај"),
    "admin_make_admin": ("Bëj admin", "Make admin", 'На администратор'),
    "admin_make_learner": ("Bëj trajnues", "Make learner", "На корисник"),
    "admin_revoke": ("Tërhiq", "Revoke", "Повлечи"),
    "admin_restore": ("Rikthe", "Restore", "Врати"),
    "admin_revoke_reason": ("Arsyeja", "Reason", "Причина"),
    "admin_cert_valid": ("I vlefshëm", "Valid", "Важечки"),
    "admin_cert_revoked": ("I tërhequr", "Revoked", "Повлечен"),
    "admin_cert_expired": ("I skaduar", "Expired", "Истечен"),
    "admin_approve": ("Konfirmo dhe lësho", "Confirm and issue", "Потврди и издај"),
    "admin_decline": ("Rëno", "Decline", "Одбиј"),
    "admin_note": ("Shënim", "Note", "Белешка"),
    "admin_attempt": ("Përpjekja", "Attempt", "Обид"),
    "admin_score": ("Pikët", "Score", "Поени"),
    "admin_violations": ("Shkeljet", "Violations", "Прекршувања"),
    "admin_no_violations": ("Pa shkelje", "No violations", "Без прекршувања"),
    "admin_view_answers": ("Shiko përgjigjet", "View answers", "Види одговори"),
    "admin_answers": ("Përgjigjet", "Answers", "Одговори"),
    "admin_correct": ("Saktë", "Correct", "Точно"),
    "admin_wrong": ("Pasaktë", "Wrong", "Неточно"),
    "admin_pending_review": ("Provim pa certifikatë", "Exam without certificate", "Испит без сертификат"),
    "admin_message_from": ("Nga", "From", "Од"),
    "admin_message_body": ("Mesazhi", "Message", "Порака"),
    "admin_reply": ("Përgjigjja", "Reply", "Одговор"),
    "admin_reply_placeholder": ("Shkruaj përgjigjen...", "Write the reply...", "Напиши одговор..."),
    "admin_send_reply": ("Dërgo përgjigjen", "Send reply", "Испрати одговор"),
    "admin_mark_resolved": ("Mbyll mesazhin", "Mark as resolved", "Затвори порака"),
    "admin_mark_spam": ("Shëno si spam", "Mark as spam", "Означи како спам"),
    "admin_category": ("Kategoria", "Category", "Категорија"),
    "admin_date": ("Data", "Date", "Датум"),
    "admin_actions_title": ("Veprimet e fundit", "Recent actions", 'Неодашни дејства'),

    # ---------------------------------------------------------------- organizatat (admin)
    "admin_orgs_title": ("Organizatat", "Organisations", "Организации"),
    "admin_orgs_lead": ("Krijo organizata, jep kodet e bashkësisë dhe lidh anëtarët.", "Create organisations, issue join codes and link members.", "Создавајте организации, издавајте кодови за придружување и поврзувајте членови."),
    "admin_org_new": ("Organizatë e re", "New organisation", "Нова организација"),
    "admin_org_name": ("Emri", "Name", "Име"),
    "admin_org_slug": ("Slug", "Slug", "Slug"),
    "admin_org_slug_hint": ("lër bosh për ta gjeneruar automatikisht", "leave empty to generate automatically", 'Оставете празно за автоматско генерирање'),
    "admin_org_country": ("Vendi", "Country", "Дрјава"),
    "admin_org_seats": ("Seat-et", "Seats", "Места"),
    "admin_org_invoice": ("Email për faturim", "Billing email", "Е-пошта за фактурирање"),
    "admin_org_sponsor": ("Sponsorizuese", "Sponsor", "Спонзор"),
    "admin_org_create": ("Krijo organizatën", "Create organisation", "Создај организација"),
    "admin_org_none": ("Nuk ka ende organizata.", "No organisations yet.", "Нема уште организации."),
    "admin_org_members": ("anëtarë", "members", "членови"),
    "admin_org_codes": ("Kodet e bashkësisë", "Join codes", "Кодови за придружување"),
    "admin_org_code_used": ("Të përdorura", "Used", "Искористени"),
    "admin_org_code_expires": ("Skadon", "Expires", "Истекува"),
    "admin_org_no_codes": ("Nuk ka ende kode.", "No codes yet.", "Нема уште кодови."),
    "admin_org_code_quantity": ("Sa përdorues (seat)", "How many users (seats)", "Колку корисничи (места)"),
    "admin_org_code_new": ("Krijo kod", "Create code", "Создај код"),
    "admin_org_add_member": ("Shto anëtar me email", "Add member by email", "Додај член по е-пошта"),
    "admin_org_created": ("Organizata u krijua.", "The organisation was created.", 'Организацијата е создадена.'),
    "admin_org_code_created": ("Kodi u krijua: {code}", "Code created: {code}", "Кодот е создаден: {code}"),
    "admin_org_member_added": ("{name} u shtua në organizatën.", "{name} was added to the organisation.", '{name} е додаден(а) во организацијата.'),
    "admin_org_user_not_found": ("Nuk u gjet përdorues me atë email.", "No user with that email.", 'Не е пронајден корисник со тоа е-пошта.'),
    "admin_org_error_name_required": ("Emri është i detyrueshëm.", "The name is required.", "Името е задолжително."),
    "admin_org_error_slug_required": ("Slug-u nuk mund të jetë bosh.", "The slug cannot be empty.", "Slug-от не може да биде празен."),
    "admin_org_error_slug_taken": ("Ky slug është në përdorim.", "That slug is already in use.", 'Тој slug веќе се користи.'),
    "admin_org_error_db_missing": ("Baza e të dhënave nuk është e konfiguruar.", "The database is not configured.", 'Базата на податоци не е конфигурирана.'),
    "admin_org_error_insert_failed": ("Nuk u ruajt — provo përsëri.", "Not saved — please try again.", "Не е зачувано — обидете се повторно."),

    # ---------------------------------------------------------------- paneli i organizates
    "org_title": ("Paneli i organizatës", "Organisation panel", "Панел на организацијата"),
    "org_dashboard": ("Përmbledhje", "Overview", "Преглед"),
    "org_team": ("Ekipi", "Team", "Тимот"),
    "org_seats": ("Seat-et", "Seats", "Места"),
    "org_evidence": ("Evidence pack", "Evidence pack", "Докази"),
    "org_evidence_csv": ("Shkarko CSV", "Download CSV", "Преземи CSV"),
    "org_evidence_pdf": ("Shkarko PDF", "Download PDF", "Преземи PDF"),
    "org_members": ("Anëtarë", "Members", "Членови"),
    "org_seats_used": ("Të përdorura: {used}/{total}", "Used: {used}/{total}", "Искористени: {used}/{total}"),
    "org_seats_free": ("Të lira: {free}", "Free: {free}", "Слободни: {free}"),
    "org_no_org_title": ("Organizata nuk është e lidhur", "No organisation linked", "Нема поврзана организација"),
    "org_no_org_text": ("Llogaria jote nuk është e lidhur me një organizatë. Kontakto administratorin.", "Your account is not linked to an organisation. Contact the administrator.", "Вашата сметка не е поврзана со организација. Контактирајте го администраторот."),
    "org_valid_certs": ("Certifikata aktive", "Active certificates", "Активни сертификати"),
    "org_no_certs": ("Pa certifikatë", "No certificate", "Без сертификат"),
    "org_join_codes": ("Kodet e bashkësisë", "Join codes", "Кодови за придружување"),
    "org_join_codes_lead": ("Ndaj këto kode me anëtarët e tuaj — ata bashkohen me një klikim.", "Share these codes with your members — they join with one click.", 'Споделете ги овие кодови со вашите членови — се придружуваат со еден клик.'),
    "org_code_new": ("Krijo kod", "Create code", "Создај код"),
    "org_code_quantity": ("Sa përdorues", "How many users", "Колку корисничи"),
    "org_code_used": ("Të përdorura", "Used", "Искористени"),
    "org_code_expires": ("Skadon", "Expires", "Истекува"),
    "org_cert_target": ("Objektivi: {target} certifikatat", "Target: {target} certificates", 'Цел: {target} сертификати'),
    "org_no_codes": ("Nuk ka ende kode — krijo një për t’u ndër atë.", "No codes yet — create one for your members.", 'Нема уште кодови — создајте еден за вашите членови.'),

    "org_progress": ("Progresi", "Progress", "Напредок"),

    # ---------------------------------------------------------------- bashkimi me organizaten
    "org_join_title": ("Bashkohu me organizatën", "Join an organisation", "Придружи се во организација"),
    "org_join_lead": ("Shkruaj kodin e bashkësisë që jepet nga organizata.", "Enter the join code given by the organisation.", "Внесете го кодот за придружување даден од организацијата."),
    "org_join_code": ("Kodi i bashkësisë", "Join code", "Код за придружување"),
    "org_join_button": ("Bashkohu", "Join", "Придружи се"),
    "org_join_ok": ("U bashkuat me organizatën {name}.", "You joined the organisation {name}.", "Се придружите во организацијата {name}."),
    "org_join_error_code_required": ("Shkruaj kodin.", "Please enter the code.", "Внесете го кодот."),
    "org_join_error_code_invalid": ("Ky kod nuk është i vlefshëm.", "That code is not valid.", "Тој код не е валиден."),
    "org_join_error_code_expired": ("Ky kod ka skaduar.", "That code has expired.", "Тој код е истекота."),
    "org_join_error_code_used_up": ("Ky kod është përdorur plot.", "This code has been fully used.", "Овој код е целосно искористен."),
    "org_join_error_code_already_used": ("E ke përdorur tashmë këtë kod.", "You have already used this code.", "Вење го користевоте овој код."),
    "org_join_error_db_missing": ("Baza e të dhënave nuk është e konfiguruar.", "The database is not configured.", "Базата на податоци не е конфигурирана."),
    "org_join_error_db_error": ("Nuk u arrit të lidhet me organizatën.", "Could not join the organisation.", 'Не можеме да ја провериме организацијата.'),

    # ---------------------------------------------------------------- formulari i kontaktit
    "contact_form_title": ("Na shkruaj", "Write to us", "Пишете ни"),
    "contact_name": ("Emri", "First name", "Име"),
    "contact_surname": ("Mbiemri", "Last name", "Презиме"),
    "contact_email": ("Email", "Email", "Е-пошта"),
    "contact_category": ("Çfarë problemi ke?", "What is the problem?", "Каков е проблемот?"),
    "contact_subject": ("Subjekti", "Subject", "Тема"),
    "contact_message": ("Mesazhi", "Message", "Порака"),
    "contact_send": ("Dërgo mesazhin", "Send message", "Испрати порака"),
    "contact_sent": ("Faleminderit — mesazhi u dërgua. Përgjigjem brenda tri ditësh pune.", "Thank you — the message was sent. We reply within three working days.", "Ви благодариме — пораката е испратена. Одговараме во рок од три работни дена."),
    "contact_cat_sign_in": ("Nuk mund të hyj", "Cannot log in", "Не можам да се најавам"),
    "contact_cat_sign_up": ("Nuk mund të regjistrohem", "Cannot sign up", "Не можам да се регистрирам"),
    "contact_cat_certificate": ("Certifikatë / verifikim", "Certificate / verification", "Сертификат / проверка"),
    "contact_cat_course": ("Kursi ose përmbajtja", "Course or content", "Курс или содржина"),
    "contact_cat_organization": ("Organizata / ekipi", "Organisation / team", "Организација / тим"),
    "contact_cat_billing": ("Pagesa / licenca", "Payment / licence", "Платежба / лиценца"),
    "contact_cat_bug": ("Gabim në faqe", "Bug on the site", "Грешка на сајтот"),
    "contact_cat_other": ("Tjetër", "Other", "Друго"),
    "contact_required": ("Plotëso fushat e detyrueshme.", "Please fill in the required fields.", "Ве молиме пополнете ги задолжителните полиња."),

    # ---------------------------------------------------------------- shifrat e platformes
    "admin_platform_title": ("Platforma", "Platform", "Платформа"),
    "admin_platform_lead": ("Klientë, kurse të përfunduara, certifikatat dhe kodet e bashkësisë.", "Customers, completed courses, certificates and join codes.", "Клиенти, завршени курсеви, сертификати и кодови за придружување."),
    "admin_stat_customers": ("Klientë të regjistruar", "Registered customers", "Регистрирани клиенти"),
    "admin_stat_active_learners": ("Trajnues aktivë", "Active learners", "Активни ученици"),
    "admin_stat_lessons_completed": ("Leksione të përfunduara", "Lessons completed", "Завршени часови"),
    "admin_stat_certs_issued": ("Certifikatat e dhëna", "Certificates issued", "Издадени сертификати"),
    "admin_stat_certs_valid": ("Certifikatat aktive", "Active certificates", "Важечки сертификати"),
    "admin_stat_certs_revoked": ("Certifikatat e tërhequra", "Revoked certificates", "Повлечени сертификати"),
    "admin_stat_exams_passed": ("Provime të kalura", "Exams passed", "Положени испити"),
    "admin_stat_orgs": ("Organizata", "Organisations", "Организации"),
    "admin_stat_join_codes": ("Kodet e bashkësisë", "Join codes", "Кодови за придружување"),
    "admin_stat_codes_used": ("Kode të përdorura", "Codes used", "Искористени кодови"),
    "admin_org_account_new": ("Llogari e re për organizatën", "New account for the organisation", "Нова сметка за организацијата"),
    "admin_org_account_email": ("Email", "Email", "Е-пошта"),
    "admin_org_account_name": ("Emri i plotë", "Full name", "Име и презиме"),
    "admin_org_account_password": ("Fjalëkalimi (bosh = gjenerohet)", "Password (empty = generated)", "Лозинка (празно = се генерира)"),
    "admin_org_account_role": ("Roli", "Role", "Улога"),
    "admin_org_account_create": ("Krijo llogarinë", "Create the account", "Создај сметка"),
    "admin_org_account_created": ("Llogaria u krijua — email: {email} · fjalëkalimi: {password}.", "Account created — email: {email} · password: {password}.", "Сметката е создадена — е-пошта: {email} · лозинка: {password}."),

    # ---------------------------------------------------------------- harruat fjalekalimin
    "auth_forgot_link": ("Harruat fjalëkalimin?", "Forgot your password?", "Ја заборавите лозинката?"),
    "forgot_title": ("Harruat fjalëkalimin", "Forgot your password", "Заборавете лозинката"),
    "forgot_lead": ("Shkruani email-in tuaj dhe administratori do t’ju dërgojë një link për të vendosur fjalëkalimin e ri.", "Enter your email and the administrator will send you a link to set a new password.", 'Внесете го вашето е-пошта и администраторот ќе ви испрати линк за нова лозинка.'),
    "forgot_hint": ("Do t’ju ndihmojmë të kthehesh në llogarinë tuaj — asgjë nuk humbet (progresi, certifikatat, roli).", "We will help you get back into your account — nothing is lost (progress, certificates, role).", 'Ќе ви помогнеме да се вратите на вашата сметка — ништо не губите (напоредок, сертификати, улога).'),
    "forgot_send": ("Dërgo kërkesën", "Send the request", "Испрати баране"),
    "forgot_foot": ("Nëse fjalëkalimi juaj nuk ndryshohet — asgjë nuk preket.", "Your password does not change — nothing is touched.", 'Лозинката не се менува — ништо не се губи.'),
    "forgot_email_invalid": ("Shkruani një email të vlefshëm.", "Please enter a valid email.", "Внесете валиден е-пошта."),
    "forgot_request_sent": ("Nëse email-i është i regjistruar, do të merrni një email nga Supabase me linkun për rivendosjen e fjalëkalimit.", "If the email is registered, you will receive an email from Supabase with a link to reset your password.", "Ако е-поштата е регистрирана, ќе добиете е-мејл од Supabase со линк за ресетирање на лозинката."),

    # ---------------------------------------------------------------- vendos fjalekalimin e ri
    "reset_title": ("Fjalëkalim i ri", "New password", "Нова лозинка"),
    "reset_lead": ("Vendosni fjalëkalimin e ri për llogarinë tuaj.", "Set a new password for your account.", "Поставете нова лозинка за сметката."),
    "reset_for_email": ("Llogaria: {email}", "Account: {email}", "Сметка: {email}"),
    "reset_new_password": ("Fjalëkalimi i ri", "New password", "Нова лозинка"),
    "reset_repeat_password": ("Përsëriteni fjalëkalimin", "Repeat the password", "Повторете лозинката"),
    "reset_save": ("Ruaj fjalëkalimin", "Save the password", "Зачвай лозинката"),
    "reset_link_expired": ("Linku ka skaduar ose është përdorur më parë. Kërkoni një të ri nga faqja e hyrjes.", "The link expired or was already used. Please request a new one from the login page.", "Линкот истече или веќе беше употребен. Побарајте нов од страницата за најава."),
    "reset_link_invalid": ("Linku është i vjetër ose i pavlefshëm. Kërkoni një link të ri.", "The link is expired or invalid. Please request a new one.", 'Линкот е истечен или невалиден. Побарајте нов линк.'),
    "reset_password_mismatch": ("Fjalëkalimet nuk përputhen.", "The passwords do not match.", "Лозинките не се совпадат."),
    "reset_failed": ("Nuk u arrit të ndryshohet fjalëkalimi. Kontaktoni administratorin.", "The password could not be changed. Contact the administrator.", 'Лозинката не може да се зачува. Контактирајте го администраторот.'),
    "reset_done": ("Fjalëkalimi u ndryshua. Tani mund t’hyni me email-in tuaj.", "The password was changed. You can now log in with your email.", 'Лозинката е поставена. Сега можете да се најавите со е-поштата.'),
    "reset_keep_note": ("Asgjë nuk humbet — progresi, certifikatat dhe roli mbeten.", "Nothing is lost — progress, certificates and role stay.", 'Ништо не губите — напоредок, сертификати и улога остануваат како што ги имате.'),

    # ---------------------------------------------------------------- rivendosjet (admin)
    "admin_resets_title": ("Rivendosjet e fjalëkalimit", "Password resets", 'Риведувања на лозинки'),
    "admin_resets_lead": ("Kërkesat nga faqja “Harruat fjalëkalimin” — dërgoni linkun kur doni.", "Requests from the “Forgot password” page — send the link when you want.", 'Барања од страницата „Заборавите лозинката“ — испратете ги рачно.'),
    "admin_resets_no_smtp": ("SMTP nuk është konfiguruar — linku do t’shfaqet këtu që ta kopjoni dhe ta dërgoni manualisht.", "SMTP is not configured — the link will be shown so you can copy and send it manually.", 'SMTP не е конфигуриран — барањето ќе се покаже за копирање и да ќе го испратите рачно.'),
    "admin_resets_all": ("Të gjitha", "All", "Сите"),
    "admin_resets_empty": ("Nuk ka ende kërkesa.", "No requests yet.", "Нема уште бараки."),
    "admin_reset_status_pending": ("Në pritje", "Pending", "На чекање"),
    "admin_reset_status_sent": ("Dërgur", "Sent", 'Испратено'),
    "admin_reset_status_done": ("Përfunduar", "Completed", "Завршено"),
    "admin_reset_status_cancelled": ("Anulluar", "Cancelled", "Отказано"),
    "admin_reset_registered": ("I regjistruar", "Registered", "Регистриран"),
    "admin_reset_not_registered": ("Nuk është i regjistruar", "Not registered", "Не е регистриран"),
    "admin_reset_send_link": ("Dërgo përsëri", "Resend", "Испрати повторно"),
    "admin_reset_cancel": ("Anullo", "Cancel", "Откази"),
    "admin_reset_sent_at": ("Dërgur më", "Sent at", 'Испратено на'),
    "admin_reset_link_ready": ("Linku gati — kopjo dhe dërgoje email-in: {link}", "Link ready — copy it and send the email: {link}", 'Линкот е готов — копирајте го и испратете го по е-пошта: {link}'),
    "admin_reset_cancelled": ("Kërkesa u anullua.", "The request was cancelled.", 'Барањето е отказано.'),
    "admin_reset_error_not_found": ("Kërkesa nuk u gjet.", "Request not found.", 'Барањето не е најдено.'),
    "admin_reset_error_not_registered": ("Ky email nuk është i regjistruar.", "That email is not registered.", 'Тој е-пошта не е регистриран.'),
    "admin_reset_error_db_missing": ("Baza e të dhënave nuk është e konfiguruar.", "The database is not configured.", "Базата на податоци не е конфигурирана."),
    "admin_reset_error_update_failed": ("Nuk u ruajt kërkesa.", "The request was not saved.", 'Барањето не е зачувано.'),
    "quiz_points_line": ("Pikët: {earned} nga {total}", "Points: {earned} of {total}", "Поени: {earned} од {total}"),

    "quiz_multi_notice_title": ("Kujdes: më shumë se një përgjigje e saktë", "Careful: more than one correct answer", 'Внимание: повеќе од еден точен одговор'),
    "quiz_multi_notice_text": ("Kjo pyetje ka {count} përgjigje të sakta. Shënoni TË GJITHA — njëra e munguar e bën pyetjen të paplotë.", "This question has {count} correct answers. Tick ALL of them — one missing makes the question incomplete.", 'Ова прашање има {count} точни одговори. Означете ги СИТЕ — еден недостаток го прави прашањето непотполно.'),
    "quiz_multi_missed": ("Kjo pyetje kishte {count} përgjigje të sakta — shënoni të gjitha për të qenit përgjigje e plotë.", "This question had {count} correct answers — tick them all for a complete answer.", 'Ова прашање имаше {count} точни одговори — означете ги СИТЕ за да биде целосно точно.'),
    "admin_resets_supabase_note": ("Email-i i rivendosjes dërgohet AUTOMATIKISHT nga Supabase kur përdoruesi shkruan email-in te faqja /forgot-password — ju nuk ndërhyni. Emaili dërgohet vetëm te anëtarët e projektit dhe me limite të rrepta, prandaj nëse nuk arrin, shtypni Dërgo përsëri dhe jepini linkin manualisht. Email-i juaj nuk përdoret kurrë.", "The reset email is sent AUTOMATICALLY by Supabase when the user submits their email on the /forgot-password page — you do not intervene. Emails only go to project members and with strict rate limits, so if it does not arrive press Resend and pass the link manually. Your own email is never used.", 'Е-мејлот за ресетирање се испраќа АВТОМАТСКИ од Supabase кога корисникот го внесува е-поштата на страницата /forgot-password — вие не интервенирате. Е-мејлите се испраќаат само до членовите на проектот и со строги ограничувања, па ако не пристигне, притиснете „Испрати повторно“ и дајте го линкот рачно. Вашиот е-пошта никогаш не се користи.'),
    "admin_reset_email_sent": ("Email-i u dërgua nga Supabase. Nëse nuk arrin te klienti, dërgoji manualisht këtë link: {link}", "The email was sent by Supabase. If it does not reach the customer, send this link manually: {link}", 'Е-мејлот е испратен од Supabase. Ако не го достигне клиентот, испратете го рачно овој линк: {link}'),

    # ---------------------------------------------------------------- siguria
    "csrf_error": (
        "Sesioni nuk u njoh — mund të ketë skaduar. Provo përsëri.",
        "The session was not recognised — it may have expired. Please try again.",
        "Сесијата не беше препознаена — можеби е истекла. Обидете се повторно.",
    ),
    # --- shtuar nga patch 2026-12-07 (audit + certifikatat + provi) ---
    "admin_audit": ('Regjistri i veprimeve', 'Audit trail', 'Регистар на дејствата'),
    "admin_audit_lead": ('Çdo veprim i administratorit regjistrohet me zinxhir hash - i verifikueshem dhe i padryshueshem.', 'Every administrator action is recorded in a hash chain - verifiable and tamper-evident.', 'Секое дејствие на администраторот се запишува во хеш-верига — проверива и отпорна на промени.'),
    "admin_audit_chain_ok": ('Zinxhiri i hash-eve OK', 'Hash chain OK', 'Веригата на хеш-ови е во ред'),
    "admin_audit_chain_broken": ('Zinxhiri i hash-eve është i prishur', 'Hash chain is broken', 'Веригата на хеш-ови е оштетедена'),
    "admin_audit_events": ('ngjarje të kontrolluara', 'events checked', 'настани проверени'),
    "admin_audit_events_total": ('ngjarje gjithsej', 'events in total', 'вкупно настани'),
    "admin_audit_all_actions": ('Të gjitha veprimet', 'All actions', 'Сите дејства'),
    "admin_audit_action": ('Veprimi', 'Action', 'Дејство'),
    "admin_audit_entity": ('Objekti', 'Entity', 'Објект'),
    "admin_audit_details": ('Detajet', 'Details', 'Детали'),
    "cert_type_completion": ('Certifikatë përfundimi kursi', 'Course completion certificate', 'Сертификат за завршен курс'),
    "cert_type_distinction": ('Certifikatë me dallim', 'Certificate with distinction', 'Сертификат со пофекност'),
    "cert_hours": ('Kohë trajnimi', 'Training hours', 'Часови на обука'),
    "cert_serial": ('Nr. seriale', 'Serial no.', 'Сериски број'),
    "cert_legal_note": ('Certifikata dëshmon përfundimin e kursit dhe nuk zëvendëson trajnimin e detyrueshëm profesional.', 'This certificate confirms course completion and does not replace mandatory professional training.', 'Сертификатот го потврдува завршувањето на курсот и не го заменува задолжителното професионално обучение.'),

    "cert_type": ('Lloji i certifikatës', 'Certificate type', 'Тип на сертификат'),
    "offline_banner": ('Offline — po shfaqet versioni i ruajtur (leksionet e hapura më parë).', 'Offline — showing the saved version (lessons you opened before).', 'Офлај — се прикажува зачуваната верзија (претходно отворени часови).'),
}

# renditja e çelësave sipas gjuhës për kontroll të shpejtë
_BY_LANG: dict[str, dict[str, str]] = {lang: {} for lang in ("sq", "en", "mk")}
for _key, _tuple in STRINGS.items():
    for _i, _lang in enumerate(("sq", "en", "mk")):
        _BY_LANG[_lang][_key] = _tuple[_i]

LANG_NAMES = {"sq": ("Shqip", "Albanian", "Albanian"), "en": ("English", "English", "English"), "mk": ("Македонски", "Macedonian", "Македонски")}
LANG_SHORT = {"sq": "SQ", "en": "EN", "mk": "МК"}

_PARAM_RE = re.compile(r"\{(\w+)\}")


def detect_language() -> str:
    """Gjuha: ?lang=xx -> cookie -> Accept-Language -> default.

    Mësim: parametri ?lang= vjen PARA cookie-së → një link i ndarë (p.sh. nga
    një motor kërkimi) e ruan gjuhën edhe pa cookie. Linket e brendshme e marrin
    gjuhën aktuale (app.py e shton te url_for).
    """
    query = (request.args.get("lang") or "").strip().lower()[:2]
    if query in _BY_LANG:
        return query
    cookie = request.cookies.get("sirota_lang")
    if cookie in _BY_LANG:
        return cookie
    header = request.headers.get("Accept-Language", "")
    for part in header.split(","):
        code = part.split(";")[0].strip().lower()[:2]
        if code in _BY_LANG:
            return code
    return "sq"


def current_lang() -> str:
    return getattr(g, "lang", None) or detect_language()


def set_lang(code: str) -> None:
    if code in _BY_LANG:
        g.lang = code


def t(key: str, lang: Optional[str] = None, **params: Any) -> str:
    """Përkthen çelësin; nëse mungon kthen çelësin (që të duket gabimi në zhvillim)."""
    lang = lang or current_lang()
    table = _BY_LANG.get(lang) or _BY_LANG["sq"]
    text = table.get(key)
    if text is None:
        return key
    if params:
        def repl(match: "re.Match[str]") -> str:
            name = match.group(1)
            return str(params.get(name, match.group(0)))
        text = _PARAM_RE.sub(repl, text)
    return text


def lang_name(code: str, lang: Optional[str] = None) -> str:
    lang = lang or current_lang()
    index = {"sq": 0, "en": 1, "mk": 2}[lang]
    return LANG_NAMES[code][index]


def format_date(value, lang: Optional[str] = None, fmt: str = "%d %m %Y") -> str:
    if not value:
        return ""
    if isinstance(value, str):
        try:
            value = datetime.fromisoformat(value.replace("Z", "+00:00"))
        except ValueError:
            return value
    lang = lang or current_lang()
    if lang == "mk":
        return value.strftime("%d.%m.%Y")
    if lang == "en":
        return value.strftime("%d %B %Y")
    return value.strftime(fmt)


def register_jinja(app) -> None:
    app.jinja_env.globals["t"] = t
    app.jinja_env.globals["current_lang"] = current_lang
    app.jinja_env.globals["lang_name"] = lang_name
    app.jinja_env.globals["LANG_SHORT"] = LANG_SHORT
    app.jinja_env.globals["format_date"] = format_date
    app.jinja_env.globals["SUPPORTED_LANGS"] = ("sq", "en", "mk")
