"""Rregullon gabimet e gjuhës MK në i18n.py (zëvendëson vetëm elementin e 3-të të tuple-it).

Përdor ast për të gjetur pozicionin EXAKT të literalit MK → nuk prek asgjë tjetër
(asnjë komment, asnjë formatim, asnjë çelës tjetër).

Përdorim: python tools/fix_mk_i18n.py
"""
from __future__ import annotations

import ast
from pathlib import Path

ROOT = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota")
I18N = ROOT / "i18n.py"

# key -> teksti i ri në maqedonisht
MK_FIXES: dict[str, str] = {
    # --- gabime të qarta (tekst i thyer / fjalë të huaja / gabime gjinie) ---
    "admin_col_actions": "Действа",
    "admin_actions_title": "Неодашни дејства",
    "admin_audit": "Регистар на дејствата",
    "admin_audit_all_actions": "Сите дејства",
    "admin_audit_action": "Дејство",
    "admin_audit_lead": "Секое дејствие на администраторот се запишува во хеш-верига — проверива и отпорна на промени.",
    "admin_make_admin": "На администратор",
    "admin_org_created": "Организацијата е создадена.",
    "admin_org_member_added": "{name} е додаден(а) во организацијата.",
    "admin_org_error_user_not_found": "Не е пронајден корисник со тоа е-пошта.",
    "admin_org_error_slug_taken": "Тој slug веќе се користи.",
    "admin_org_slug_hint": "Оставете празно за автоматско генерирање",
    "admin_field_summary": "Скратено описание",
    "admin_resets_title": "Риведувања на лозинки",
    "admin_resets_lead": "Барања од страницата „Заборавите лозинката“ — испратете ги рачно.",
    "admin_resets_no_smtp": "SMTP не е конфигуриран — барањето ќе се покаже за копирање и да ќе го испратите рачно.",
    "admin_reset_status_sent": "Испратено",
    "admin_reset_sent_at": "Испратено на",
    "admin_reset_link_ready": "Линкот е готов — копирајте го и испратете го по е-пошта: {link}",
    "admin_reset_cancelled": "Барањето е отказано.",
    "admin_reset_error_not_found": "Барањето не е најдено.",
    "admin_reset_error_not_registered": "Тој е-пошта не е регистриран.",
    "admin_reset_error_update_failed": "Барањето не е зачувано.",
    "admin_resets_supabase_note": "Е-мејлот за ресетирање се испраќа АВТОМАТСКИ од Supabase кога корисникот го внесува е-поштата на страницата /forgot-password — вие не интервенирате. Е-мејлите се испраќаат само до членовите на проектот и со строги ограничувања, па ако не пристигне, притиснете „Испрати повторно“ и дајте го линкот рачно. Вашиот е-пошта никогаш не се користи.",
    "admin_reset_email_sent": "Е-мејлот е испратен од Supabase. Ако не го достигне клиентот, испратете го рачно овој линк: {link}",
    "admin_org_error_db_missing": "Базата на податоци не е конфигурирана.",
    "quiz_multi_notice_title": "Внимание: повеќе од еден точен одговор",
    "quiz_multi_notice_text": "Ова прашање има {count} точни одговори. Означете ги СИТЕ — еден недостаток го прави прашањето непотполно.",
    "quiz_multi_missed": "Ова прашање имаше {count} точни одговори — означете ги СИТЕ за да биде целосно точно.",
    "forgot_lead": "Внесете го вашето е-пошта и администраторот ќе ви испрати линк за нова лозинка.",
    "forgot_hint": "Ќе ви помогнеме да се вратите на вашата сметка — ништо не губите (напоредок, сертификати, улога).",
    "forgot_foot": "Лозинката не се менува — ништо не се губи.",
    "reset_link_invalid": "Линкот е истечен или невалиден. Побарајте нов линк.",
    "reset_failed": "Лозинката не може да се зачува. Контактирајте го администраторот.",
    "reset_done": "Лозинката е поставена. Сега можете да се најавите со е-поштата.",
    "reset_keep_note": "Ништо не губите — напоредок, сертификати и улога остануваат како што ги имате.",
    "org_no_codes": "Нема уште кодови — создајте еден за вашите членови.",
    "org_join_codes_lead": "Споделете ги овие кодови со вашите членови — се придружуваат со еден клик.",
    "org_join_error_db_error": "Не можеме да ја провериме организацијата.",
    "legal_terms_1_text": "Безплатна обука за поединци и пакети со сертификати за организациите. Содржината е едукативна и може да се менува со тек на времето.",
    "legal_privacy_2_text": "За да го чуваме вашиот напредок, да ги оцениме тестовите, да го издадем сертификатот и — само со вашата согласност — да го известиме обуката кај организацијата што го спонзорира.",
    "legal_privacy_5_text": "Можете да ги прегледате, промените или избришете вашиот налог и да побарате копија од вашите податоци. Преку страницата „Контакт“.",
    "legal_contact_org_text": "Обука на персоналот, пакети докази за ревизија и лиценцирање за МКД-ЦИРТ и слични организации.",
    # --- gabime gjinie / shkronja / terminologji ---
    "story_play": "Пусни",
    "lesson_next": "Следна лекција",
    "lesson_prev": "Претходна лекција",
    "app_lead": "Курсеви во тек, твојот напредок и сертификатите.",
    "app_no_certificates": "Сè уште немаш сертификат. Заврши курс за да добиеш еден.",
    "auth_email_exists": "Овој е-пошта веќе е регистрирана — најавете се или ресетирајте ја лозинката.",
    "quiz_correct_count": "{n} / {total} точни одговори",
    "quiz_summary": "{correct} целосно точни одговори · {partial} делумно точни · {total} вкупно",
    "exam_rules_3": "Времето започнува кога ќе притиснете „Почни испит“ и не се запира. Времето зависи од нивото на курсот.",
    "exam_violation_warning": "Внимание: ова прекршување е запишано. Испитот продолжува, но премногу прекршувања го прават неважечки.",
    "exam_confirm_text": "Одговоривте на {answered} од {total} прашања. По предавањето не може да ги менувате.",
    "org_cert_target": "Цел: {target} сертификати",
    "verify_holder": "Имател",
    "app_no_courses": "Немаш уште избран курс.",
    "course_not_started": "Сè уште не си започнал",
}


def main() -> None:
    raw = I18N.read_bytes()
    source = raw.decode("utf-8")
    tree = ast.parse(source)

    strings = None
    for node in tree.body:
        if isinstance(node, ast.AnnAssign) and getattr(node.target, "id", "") == "STRINGS":
            strings = node.value
        if isinstance(node, ast.Assign):
            for target in node.targets:
                if getattr(target, "id", "") == "STRINGS":
                    strings = node.value
    if strings is None:
        raise SystemExit("Nuk u gjet STRINGS")

    # KUJDES: col_offset/end_col_offset nga AST janë OFFSET-e NË BYTE (jo karaktere)
    # → punojmë me bytes, jo me string.
    lines = raw.splitlines(keepends=True)
    offsets: list[int] = []
    total = 0
    for line in lines:
        offsets.append(total)
        total += len(line)

    def span(node: ast.AST) -> tuple[int, int]:
        start = offsets[node.lineno - 1] + node.col_offset
        end = offsets[node.end_lineno - 1] + node.end_col_offset
        return start, end

    edits: list[tuple[int, int, bytes]] = []
    applied: list[str] = []
    for key_node, value_node in zip(strings.keys, strings.values):
        if not isinstance(key_node, ast.Constant) or not isinstance(value_node, ast.Tuple):
            continue
        key = key_node.value
        if key not in MK_FIXES:
            continue
        if len(value_node.elts) != 3:
            continue
        mk_node = value_node.elts[2]
        start, end = span(mk_node)
        literal = repr(MK_FIXES[key]).encode("utf-8")
        edits.append((start, end, literal))
        applied.append(key)

    missing = [key for key in MK_FIXES if key not in applied]
    buffer = bytearray(raw)
    for start, end, literal in sorted(edits, reverse=True):
        buffer[start:end] = literal
    I18N.write_bytes(bytes(buffer))

    print(f"u rregulluan {len(applied)} çelësa MK")
    if missing:
        print(f"nuk u gjetën {len(missing)}: {missing}")
    compile(I18N.read_text(encoding="utf-8"), str(I18N), "exec")
    print("py_compile OK")


if __name__ == "__main__":
    main()
