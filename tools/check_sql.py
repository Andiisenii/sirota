"""Kontrollon skedarët SQL me pglast (parseri real i PostgreSQL-it).

    python tools/check_sql.py            # të gjitha skedarët db/
    python tools/check_sql.py db/004_content_seed.sql

Kontrollon:
  1. sintaksa (pglast — i njëjti parser si serveri i Postgres-it)
  2. që çdo rresht VALUES të ketë të njëjtin numër kolonash si lista v(...)
  3. që kolonat e përdorura në insert ekzistojnë në skemën (001_schema.sql)
  4. që çdo insert të targetojë një tabelë që ekziston
"""
from __future__ import annotations

import glob
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DB = os.path.join(ROOT, "db")


def walk(node, seen=None):
    """Yield të gjitha nyjet e AST-it."""
    if seen is None:
        seen = set()
    if id(node) in seen:
        return
    seen.add(id(node))
    yield node
    for attr in dir(node):
        if attr.startswith("_") or attr in ("parent",):
            continue
        try:
            value = getattr(node, attr)
        except Exception:
            continue
        if callable(value) or isinstance(value, (str, int, float, bool, bytes)):
            continue
        if isinstance(value, (list, tuple)):
            for item in value:
                if hasattr(item, "__slots__") or hasattr(item, "stmt"):
                    yield from walk(item, seen)
        elif hasattr(value, "__slots__") or hasattr(value, "stmt"):
            yield from walk(value, seen)


def check_values(path: str) -> list[str]:
    """Numër kolonash për çdo VALUES (përmes AST-it, jo regex)."""
    try:
        import pglast
        from pglast import ast
    except ImportError:
        return []

    sql = open(path, encoding="utf-8").read()
    problems: list[str] = []
    for statement in pglast.parse_sql(sql):
        for node in walk(statement):
            if not isinstance(node, ast.RangeVar):
                continue
            if not node.values:
                continue
            columns = []
            if node.alias and node.alias.colnames:
                columns = list(node.alias.colnames)
            if not columns:
                problems.append(f"VALUES pa listë kolonash (alias: {node.alias})")
                continue
            for index, row in enumerate(node.values, start=1):
                if len(row) != len(columns):
                    problems.append(
                        f"VALUES rreshti {index}: {len(row)} vlera, pritej {len(columns)}"
                    )
    return problems


def schema_columns(schema_path: str) -> dict[str, set[str]]:
    src = open(schema_path, encoding="utf-8").read()
    tables: dict[str, set[str]] = {}
    for match in re.finditer(
        r"create table\s+(?:if not exists\s+)?(?:public\.)?(\w+)\s*\((.*?)\n\);",
        src,
        re.S | re.I,
    ):
        name = match.group(1).lower()
        columns: set[str] = set()
        for line in match.group(2).split("\n"):
            line = line.strip()
            if not line or line.startswith("--"):
                continue
            token = line.split()[0].lower()
            if token in ("unique", "primary", "constraint", "check", "foreign"):
                continue
            columns.add(token)
        tables[name] = columns
    return tables


def check_columns(path: str, tables: dict[str, set[str]]) -> list[str]:
    src = open(path, encoding="utf-8").read()
    problems: list[str] = []
    for match in re.finditer(r"insert into (?:public\.)?(\w+)\s*\(([^)]*)\)", src, re.I):
        table = match.group(1).lower()
        if table not in tables:
            problems.append(f"tabelë e panjohur: {table}")
            continue
        for column in match.group(2).split(","):
            column = column.strip().lower()
            if column and column not in tables[table]:
                problems.append(f"{table}: kolonë e panjohur '{column}'")
    return problems


def check_rls(schema_path: str, rls_path: str) -> list[str]:
    """Çdo tabelë duhet të ketë RLS aktiv dhe të paktën një politikë."""
    if not os.path.exists(rls_path):
        return ["002_rls.sql mungon"]
    tables = {t.lower() for t in re.findall(r"create table\s+(?:if not exists\s+)?(?:public\.)?(\w+)\s*\(", open(schema_path, encoding="utf-8").read(), re.I)}
    rls = open(rls_path, encoding="utf-8").read()
    enabled = {
        m.lower()
        for m in re.findall(r"alter table\s+(?:if exists\s+)?(?:public\.)?(\w+)\s+enable row level security", rls, re.I)
    }
    policies: dict[str, int] = {}
    for match in re.finditer(r"create policy\s+[\w\"]+.*?\s+on\s+(?:public\.)?(\w+)", rls, re.I | re.S):
        policies[match.group(1).lower()] = policies.get(match.group(1).lower(), 0) + 1
    problems: list[str] = []
    for table in sorted(tables):
        if table not in enabled:
            problems.append(f"{table}: RLS jo aktiv")
        if policies.get(table, 0) == 0:
            problems.append(f"{table}: pa asnjë politikë")
    for table in sorted(policies):
        if table not in tables:
            problems.append(f"politikë për tabelë që nuk ekziston: {table}")
    return problems


def main() -> int:
    paths = sys.argv[1:] or sorted(glob.glob(os.path.join(DB, "*.sql")))
    schema_path = os.path.join(DB, "001_schema.sql")
    tables = schema_columns(schema_path)
    # Tabelat e shtesave (005_exam_admin.sql) i njohim si pjesë e skemës.
    extra_path = os.path.join(DB, "005_exam_admin.sql")
    if os.path.exists(extra_path):
        extra = schema_columns(extra_path)
        for name, cols in extra.items():
            tables.setdefault(name, set()).update(cols)
    total = 0
    rls_problems = check_rls(os.path.join(DB, "001_schema.sql"), os.path.join(DB, "002_rls.sql"))
    total += len(rls_problems)
    print(f"[{'OK' if not rls_problems else 'PROBLEM'}] RLS (002_rls.sql)")
    for problem in rls_problems[:10]:
        print("   ", problem)
    for path in paths:
        name = os.path.basename(path)
        problems: list[str] = []
        try:
            import pglast

            pglast.parse_sql(open(path, encoding="utf-8").read())
        except ImportError:
            print("[?] pglast mungon — vetëm kontrolli i kolonave")
        except Exception as exc:
            problems.append("sintaksë: " + str(exc)[:400])
        problems += check_values(path)
        problems += check_columns(path, tables)
        total += len(problems)
        print(f"[{'OK' if not problems else 'PROBLEM'}] {name}")
        for problem in problems[:8]:
            print("   ", problem)
    print()
    print("Të gjitha skedarët u kontrolluan." if total == 0 else f"{total} probleme.")
    return 1 if total else 0


if __name__ == "__main__":
    raise SystemExit(main())
