#!/usr/bin/env python3
"""Flatten copy/04-touchpoint-register.md into copy/Touchpoint-Register.xlsx for reviewers.

The markdown is the source. Run this after the register changes; drag the xlsx into the
Drive folder "FiCopy — FundsIndia One copy agent" (Drive converts it to a Google Sheet) or replace
the sheet's contents. Status changes made in the sheet are copied back into the markdown by
hand, or by the copy agent when asked.

Tabs: Entries (every block entry: HOME-, MSG-, SCR- blocks, RM-, HELP-, WEB-), Screens (the
137-screen inventory table), Messages (the MSG table), Change log.
"""
import re, sys, pathlib
from openpyxl import Workbook
from openpyxl.styles import Font, Alignment, PatternFill
from openpyxl.utils import get_column_letter

ROOT = pathlib.Path(__file__).resolve().parents[2]
SRC = ROOT / "copy" / "04-touchpoint-register.md"
OUT = ROOT / "copy" / "Touchpoint-Register.xlsx"

text = SRC.read_text()

# ---------- block entries: "### ID · name · state" followed by "- Key: value" lines
blocks = []
for m in re.finditer(r"^### (\S+) · (.+?)$\n((?:(?!^#{2,3} ).*\n?)*)", text, re.M):
    ident, title, body = m.group(1), m.group(2), m.group(3)
    fields = {"ID": ident, "Touchpoint": title}
    cur = None
    copy_lines = []
    for line in body.splitlines():
        mm = re.match(r"^- ([A-Za-z /]+?): ?(.*)$", line)
        if mm:
            cur = mm.group(1).strip()
            fields[cur] = mm.group(2).strip()
        elif line.startswith("  ") and cur:
            if cur == "Copy":
                copy_lines.append(line.strip())
            else:
                fields[cur] = (fields.get(cur, "") + "\n" + line.strip()).strip()
    if copy_lines:
        fields["Copy"] = ((fields.get("Copy") or "") + "\n" + "\n".join(copy_lines)).strip()
    # split "Surface: x · State: y · Scenario: z" style fields
    for key in ("Surface", "Before", "Status"):
        v = fields.get(key, "")
        for part in v.split(" · "):
            k, _, val = part.partition(": ")
            if val and k.strip() in ("State", "Scenario", "After", "Added", "Source", "Shown once, Skip on every screen, 10–15 s each"):
                fields[k.strip()] = val.strip()
        if key == "Surface" and " · " in v:
            fields["Surface"] = v.split(" · ")[0]
        if key == "Before" and " · After: " in v:
            fields["Before"] = v.split(" · After: ")[0]
        if key == "Status" and " · " in v:
            fields["Status"] = v.split(" · ")[0]
    blocks.append(fields)

# ---------- tables
def table_rows(section_heading):
    i = text.find(section_heading)
    if i < 0:
        return [], []
    j = text.find("\n## ", i + 1)
    chunk = text[i:j if j > 0 else None]
    rows = [l for l in chunk.splitlines() if l.startswith("| ")]
    out, header = [], None
    for r in rows:
        cells = [c.strip() for c in r.strip("|").split("|")]
        if header is None:
            header = cells; continue
        if set("".join(cells)) <= set("-: "):
            continue
        if cells == header:
            continue
        out.append(cells)
    return header, out

scr_h, scr_rows = table_rows("## 6. App screens")
msg_h, msg_rows = table_rows("## 3. Messages")
log_h, log_rows = table_rows("## 7. Change log")
rm_h, rm_rows = table_rows("## 4. RM scripts and Help")
web_h, web_rows = table_rows("## 5. Web and legal pages")

# ---------- workbook
wb = Workbook()
head_font = Font(name="Arial", bold=True, color="FFFFFF")
body_font = Font(name="Arial", size=10)
fill = PatternFill("solid", fgColor="1F3A5F")
wrap = Alignment(wrap_text=True, vertical="top")

def sheet(ws, header, rows, widths):
    ws.append(header)
    for c in ws[1]:
        c.font = head_font; c.fill = fill; c.alignment = wrap
    for r in rows:
        ws.append([str(x) if x is not None else "" for x in r])
    for row in ws.iter_rows(min_row=2):
        for c in row:
            c.font = body_font; c.alignment = wrap
    for i, w in enumerate(widths, 1):
        ws.column_dimensions[get_column_letter(i)].width = w
    ws.freeze_panes = "A2"
    ws.auto_filter.ref = ws.dimensions

cols = ["ID", "Touchpoint", "Surface", "State", "Scenario", "Before", "After", "Status", "Added", "Emotion", "Register", "Copy", "Checks", "Compliance", "Open", "Rules", "Four-part message", "Source"]
ws = wb.active; ws.title = "Entries"
rows = []
for b in blocks:
    rows.append([b.get(c, "") if c != "Four-part message" else b.get("Four-part message", b.get("Monthly story", "")) for c in cols])
sheet(ws, cols, rows, [16, 34, 18, 8, 10, 22, 22, 10, 14, 24, 14, 90, 40, 30, 30, 30, 50, 24])

ws2 = wb.create_sheet("Screens"); sheet(ws2, scr_h, scr_rows, [10, 32, 50, 16, 12, 40])
ws3 = wb.create_sheet("Messages"); sheet(ws3, msg_h, msg_rows, [20, 34, 22, 80, 24, 24])
ws4 = wb.create_sheet("RM and Help"); sheet(ws4, rm_h + [""] * 0, rm_rows, [18, 40, 60, 12])
ws5 = wb.create_sheet("Web and legal"); sheet(ws5, web_h, web_rows, [16, 40, 60, 12])
ws6 = wb.create_sheet("Change log"); sheet(ws6, log_h, log_rows, [12, 20, 70, 24])

legend = wb.create_sheet("Read me", 0)
for line in [
    "Touchpoint register — FiCopy, the FundsIndia | One copy agent",
    "Source of truth: copy/04-touchpoint-register.md in the fi-onboarding repo. This sheet is rebuilt from it by tools/copy/build_register_xlsx.py.",
    "Reviewers: change only the Status column (Draft → Reviewed → Approved) and add notes in a new column; FiCopy copies statuses back to the markdown when asked.",
    "Status values: Written, Partial, To write, Draft, Reviewed, Approved.",
    "[COMPLIANCE] marks a line Compliance must clear before it ships.",
]:
    legend.append([line])
legend.column_dimensions["A"].width = 140
legend["A1"].font = Font(name="Arial", bold=True, size=12)
for r in range(2, 6):
    legend[f"A{r}"].font = body_font; legend[f"A{r}"].alignment = wrap

wb.save(OUT)
print(f"wrote {OUT.relative_to(ROOT)}: {len(blocks)} entries, {len(scr_rows)} screens, {len(msg_rows)} messages, {len(log_rows)} log rows")
