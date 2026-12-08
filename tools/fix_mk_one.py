"""Rregullon çelësin admin_org_user_not_found (MK) me AST — byte offsets."""
from pathlib import Path
import ast

I18N = Path(r"C:\Users\andii\OneDrive\Desktop\Sirota\i18n.py")
NEW_MK = "Не е пронајден корисник со тоа е-пошта."

raw = I18N.read_bytes()
source = raw.decode("utf-8")
tree = ast.parse(source)

strings = None
for node in tree.body:
    if isinstance(node, ast.Assign):
        for target in node.targets:
            if getattr(target, "id", "") == "STRINGS":
                strings = node.value
    if isinstance(node, ast.AnnAssign) and getattr(node.target, "id", "") == "STRINGS":
        strings = node.value

lines = raw.splitlines(keepends=True)
offsets, total = [], 0
for line in lines:
    offsets.append(total)
    total += len(line)

edits = []
for key_node, value_node in zip(strings.keys, strings.values):
    if not isinstance(key_node, ast.Constant):
        continue
    if key_node.value != "admin_org_user_not_found":
        continue
    mk = value_node.elts[2]
    start = offsets[mk.lineno - 1] + mk.col_offset
    end = offsets[mk.end_lineno - 1] + mk.end_col_offset
    edits.append((start, end, repr(NEW_MK).encode("utf-8")))

buffer = bytearray(raw)
for start, end, literal in sorted(edits, reverse=True):
    buffer[start:end] = literal
I18N.write_bytes(bytes(buffer))
compile(I18N.read_text(encoding="utf-8"), str(I18N), "exec")
print(f"OK: {len(edits)} rresht u rregullua | py_compile OK")
