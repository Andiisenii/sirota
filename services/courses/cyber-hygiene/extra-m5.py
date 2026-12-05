"""Pyetje shtesë — moduli 5: Të dhënat dhe raportimi i incidenteve.

Shton 2–3 pyetje shtesë për tre leksionet e modulit 5 të kursit
cyber-hygiene, që çdo leksion të arrijë standardin e platformës (5 pyetje).
Të gjitha pyetjet mbështeten vetëm te teksti i leksionit (body_md).
"""

EXTRA = {
    # ------------------------------------------------------------------
    # 1) Të dhënat që nuk duhet të ndahen
    #    Ka: scenario, multi → shtohet: single, true_false, single
    # ------------------------------------------------------------------
    "te-dhenat-qe-nuk-duhet-te-ndahen": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Një mesazh nga një koleg ju kërkon t'i dërgoni numrin e kartës bankare të një klienti. Çfarë bëni sipas leksionit?",
                "en": "A message from a colleague asks you to send a client's bank card number. What do you do according to the lesson?",
                "mk": "Порака од колега бара да му испратите бројот на банковната карта на клиент. Што правите според лекцијата?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Njoftoni menjëherë ekipin e sigurisë, edhe nëse nuk jeni plotësisht i sigurt se çfarë kërkohet",
                        "en": "Notify the security team immediately, even if you are not entirely sure what is being requested",
                        "mk": "Веднаш известете го тимот за безбедност, дури и ако не сте сосема сигурни што се бара",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "E dërgoni, sepse kërkesa vjen nga një koleg që e njihni",
                        "en": "Send it, because the request comes from a colleague you know",
                        "mk": "Да го испратите, бидејќи барањето е од колега што го знаете",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "E dërgoni vetëm numrin, pa emrin e klientit",
                        "en": "Send only the number, without the client's name",
                        "mk": "Да го испратите само бројот, без името на клиентот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "E ruajeni dhe e dërgoni më vonë, kur klienti jep leje",
                        "en": "Keep it and send it later, when the client gives permission",
                        "mk": "Да го задржите и да го испратите подоцна, кога клиентот ќе даде дозвола",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Të dhëna financiare kërkojnë kujdes të veçantë dhe një mesazh i tillë raportohet menjëherë. Ku gjendet: 'Të dhëna që kërkojnë kujdes të veçantë'.",
                "en": "Financial data needs particular care and such a message is reported immediately. Find this: 'Data that needs particular care'.",
                "mk": "Финансиските податоци бараат особена грижа и ваков вид порака се пријавува веднаш. Каде се наоѓа: „Податоци што бараат особена грижа“.",
            },
        },
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Nëse kolegui juaj e zëvendëson dhe ju duhet të punoni sot, mund t'ia ndani fjalëkalimin e llogarisë suaj të punës.",
                "en": "If your colleague is covering for you and you need to work today, you can share your work account password with them.",
                "mk": "Ако колегата ве заменува и треба да работите денес, можете да му ја дадете вашата работна лозинка.",
            },
            "options": [
                {
                    "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                    "correct": False,
                },
                {
                    "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                    "correct": True,
                },
            ],
            "explanation": {
                "sq": "Fjalëkalimet dhe kodet nuk ndahen kurrë, me asnjë arsye. Ku gjendet: 'Fjalëkalimet dhe kodet — kurrë, me asnjë arsye, me asnjë person'.",
                "en": "Passwords and codes are never shared, for no reason. Find this: 'Passwords and codes — never, for no reason, to nobody'.",
                "mk": "Лозинките и кодовите никогаш не се делат, без никаков причини. Каде се наоѓа: „Лозинки и кодови — никогаш, без никаков причини, на никого“.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Duhet t'i tregoni një kolegu një dokument pune. Cila është mënyra më e sigurt sipas leksionit?",
                "en": "You need to show a colleague a work document. Which is the safest route according to the lesson?",
                "mk": "Треба да му покажете документ на колега. Кој е најбезбедниот начин според лекцијата?",
            },
            "options": [
                {
                    "label": {
                        "sq": "T'ia dërgoni përmes një faqeje ose ndarjeje me leje të kufizuara",
                        "en": "Send it through a page or a share with limited permissions",
                        "mk": "Да му го испратите преку страница или споделување со ограничени дозволи",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "T'ia dërgoni me mesazh të menjëhershëm në chat-in personal",
                        "en": "Send it in a quick message on a personal chat app",
                        "mk": "Да му го испратите со порака во личниот чат",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "T'ia dërgoni si fotografi të ekranit",
                        "en": "Send it as a screenshot",
                        "mk": "Да му го испратите како снимка од екранот",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "T'ia shpjegoji gojë me gojë, sepse kështu nuk mbetet gjurmë",
                        "en": "Explain it verbally, because that leaves no trace",
                        "mk": "Да му го објасните усмено, бидејќи така не останува трага",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Treta pyetje kërkon një rrugë më të sigurt: faqe, ndarje me leje të kufizuara ose telefonatë. Ku gjendet: 'Tri pyetje para se të ndani'.",
                "en": "The third question asks for a safer route: a page, a limited-permission share or a phone call. Find this: 'Three questions before you share'.",
                "mk": "Третото прашање бара посигурен начин: страница, споделување со ограничени дозволи или телефонски повик. Каде се наоѓа: „Три прашања пред да споделите“.",
            },
        },
    ],
    # ------------------------------------------------------------------
    # 2) Ndarja e informacionit dhe kriptimi
    #    Ka: scenario, true_false → shtohet: single, multi, single
    # ------------------------------------------------------------------
    "ndarja-e-informacionit-dhe-kriptimi": [
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, çfarë duhet të pyetë protokolli i ndarjes kur kërkohet ndarje e një dokumenti?",
                "en": "According to the lesson, what should the sharing protocol ask when a document share is requested?",
                "mk": "Според лекцијата, што треба да го праша протоколот за делење кога се бара делење на документ?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Cilin dokument, cilën vendndodhje dhe cilin format kërkohen",
                        "en": "Which document, which location and which format are needed",
                        "mk": "Кој документ, која локација и кој формат се потребни",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Sa më shumë të dhëna, që të mos kërkohet dy herë",
                        "en": "As much data as possible, so it is not asked twice",
                        "mk": "Што повеќе податоци, за да не се бара двапати",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Vetëm emrin e kërkuesit dhe datën e kërkesës",
                        "en": "Only the name of the requester and the date of the request",
                        "mk": "Само име на барателот и датумот на барањето",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Listën e të gjithë anëtarëve të ekipit që kanë qasje në dokument",
                        "en": "The list of all team members who have access to the document",
                        "mk": "Листата на сите членови на тимот што имаат пристап до документот",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Protokolli i ndarjes kërkon të dhëna të caktuara, jo më shumë të dhëna. Ku gjendet: 'Protokolli i ndarjes'.",
                "en": "The sharing protocol asks for specific details, not more data. Find this: 'A sharing protocol'.",
                "mk": "Протоколот за делење бара конкретни податоци, не повеќе податоци. Каде се наоѓа: „Протокол за делење“.",
            },
        },
        {
            "type": "multi",
            "points": 10,
            "prompt": {
                "sq": "Cilit nga këto duhet t'u përmbahen ata që kanë qasje të plotë, si administratorët ose stafi i IT-së? Zgjidhni të gjitha opsionet që vlejnë.",
                "en": "Which of these must those with full access, such as administrators or IT staff, follow? Select all options that apply.",
                "mk": "На кои од овие мора да се придржуваат оние со целосен пристап, како администраторите или ИТ персоналот? Изберете ги сите точни одговори.",
            },
            "options": [
                {
                    "label": {
                        "sq": "Qasja e plotë të jetë e përballem dhe e limituar në kohë",
                        "en": "Full access must be justified and time-limited",
                        "mk": "Целосниот пристап треба да има оправдание и да биде ограничен со време",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Llogaritë e administratorit të jenë individuale, jo të përbashkëta",
                        "en": "Administrator accounts must be individual, not shared",
                        "mk": "Администраторските сметки треба да бидат индивидуални, не заеднички",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Veprimet e administratorit të logohen dhe të kontrollohen",
                        "en": "Administrator actions must be logged and reviewed",
                        "mk": "Администраторските активности треба да се логираат и да се прегледуваат",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Të gjitha llogaritë administrative të përdorin të njëjtin fjalëkalim të fortë",
                        "en": "All administrator accounts should use the same strong password",
                        "mk": "Сите административни сметки да користат иста лозинка",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Qasja e plotë kërkon masa të veçanta: justifikim, llogari individuale dhe logim të veprimeve. Ku gjendet: 'Kush ka gjithmonë qasje'.",
                "en": "Full access requires specific measures: justification, individual accounts and logging of actions. Find this: 'Who always has access'.",
                "mk": "Целосниот пристап бара конкретни мерки: оправдание, индивидуални сметки и логирање на активностите. Каде се наоѓа: „Кој секогаш има пристап“.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, çfarë sigurie jep kriptimi i diskut?",
                "en": "According to the lesson, what protection does disk encryption give?",
                "mk": "Според лекцијата, каква заштита дава шифрирањето на дискот?",
            },
            "options": [
                {
                    "label": {
                        "sq": "E bën pajisjen të pavetueshme pa kodin e saj",
                        "en": "It makes the device useless without its code",
                        "mk": "Го прави уредот бескорисен без кодот",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "E bën pajisjen të hapet vetëm brenda rrjetit të organizatës",
                        "en": "It makes the device open only inside the organisation's network",
                        "mk": "Го прави уредот да се отвора само во мрежата на организацијата",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "I heq mesazhet e mashtrimit nga posta elektronike",
                        "en": "It removes impersonation messages from the email inbox",
                        "mk": "Ги отстранува пораките за лажно претставување од поштата",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "I dërgon një kopje të të dhënave te pronari i organizatës",
                        "en": "It sends a copy of the data to the owner of the organisation",
                        "mk": "Праќа копија од податоците кај сопственикот на организацијата",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Pa kodin, një pajisje e vjedhur nuk hap dot të dhënat. Ku gjendet: 'Kriptimi i diskut'.",
                "en": "Without the code, a stolen device does not open the data. Find this: 'Disk encryption'.",
                "mk": "Без кодот, украден уред не ги отвора податоците. Каде се наоѓа: „Шифрирањето на дискот“.",
            },
        },
    ],
    # ------------------------------------------------------------------
    # 3) Si raportohet një incident
    #    Ka: scenario, multi, single → shtohet: true_false, single
    # ------------------------------------------------------------------
    "si-raportohet-nje-incident": [
        {
            "type": "true_false",
            "points": 10,
            "prompt": {
                "sq": "Nëse nuk jeni i sigurt nëse diçka ndodhi vërtet, duhet të prisni të verifikoni para se të raportoni incidentin.",
                "en": "If you are not sure whether something actually happened, you should wait and verify before reporting the incident.",
                "mk": "Ако не сте сигурни дали навистина нешто се случило, треба да почекате и да проверите пред да го пријавите инцидентот.",
            },
            "options": [
                {
                    "label": {"sq": "E saktë", "en": "True", "mk": "Тачно"},
                    "correct": False,
                },
                {
                    "label": {"sq": "E pasaktë", "en": "False", "mk": "Неточно"},
                    "correct": True,
                },
            ],
            "explanation": {
                "sq": "Nuk pritet të jeni i sigurt se diçka ndodhi, raportoni menjëherë. Ku gjendet: 'Raportimi është veprim i menjëhershëm'.",
                "en": "You are not expected to be sure that something happened, report immediately. Find this: 'Reporting is an immediate action'.",
                "mk": "Не се очекува да сте сигурни дека нешто се случило, пријавете веднаш. Каде се наоѓа: „Пријавата е итно дејство“.",
            },
        },
        {
            "type": "single",
            "points": 10,
            "prompt": {
                "sq": "Sipas leksionit, cili është hapi i parë pasi të klikoni një lidhje të dyshuar?",
                "en": "According to the lesson, what is the first step after you click a suspicious link?",
                "mk": "Според лекцијата, кој е првиот чекор по клик на сомнежен линк?",
            },
            "options": [
                {
                    "label": {
                        "sq": "Ndaloni kontaktin — mbyllni faqen dhe mos vazhdoni të klikoni",
                        "en": "Stop the contact — close the page and stop clicking",
                        "mk": "Застанете — затворете ја страницата и престанете да кликате",
                    },
                    "correct": True,
                },
                {
                    "label": {
                        "sq": "Njoftoni ekipin e sigurisë ose menaxherin tuaj",
                        "en": "Notify the security team or your manager",
                        "mk": "Известете го тимот за безбедност или вашиот раководител",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Dokumentoni çfarë ndodhi dhe çfarë klikuat",
                        "en": "Document what happened and what you clicked",
                        "mk": "Документирајте што се случи и што кликнавте",
                    },
                    "correct": False,
                },
                {
                    "label": {
                        "sq": "Prisni deri në fund të ditës për të parë nëse ka problem",
                        "en": "Wait until the end of the day to see whether there is a problem",
                        "mk": "Почекајте до крајот на денот за да видите дали има проблем",
                    },
                    "correct": False,
                },
            ],
            "explanation": {
                "sq": "Ndalimi i kontaktit vjen i pari, njoftimi dhe dokumentimi vijnë më pas. Ku gjendet: 'Tri hapat e parë'.",
                "en": "Stopping the contact comes first, notifying and documenting come after. Find this: 'The first three steps'.",
                "mk": "Застанувањето доаѓа прво, известувањето и документирањето следуваат. Каде се наоѓа: „Првите три чекори“.",
            },
        },
    ],
}
