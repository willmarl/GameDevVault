"""Merge raw/*.json into questionnaire.json and render "Content Rating Questionnaire.md".

Run: python "Reference/Content Rating/build.py" (from the vault root)
"""
import json
from pathlib import Path

HERE = Path(__file__).parent
RAW = HERE / "raw"

tree = json.loads((RAW / "step2-iarc-tree.json").read_text())
details = json.loads((RAW / "view-details.json").read_text())
other = json.loads((RAW / "other-steps.json").read_text())
guidance = other["step2_roblox_guidance"]

counter = {"n": 0}


def enrich(node, path):
    """Give each question an id + path, fold in View-details text."""
    counter["n"] += 1
    node["id"] = f"Q{counter['n']}"
    node["path"] = path
    if node.get("details") and node["q"] in details:
        node["details"] = details[node["q"]]
    elif node.get("details"):
        node.pop("details")
    for opt in node["options"]:
        key = "[option] " + opt["label"]
        if key in details:
            opt["details"] = details[key]
        for child in opt.get("opens", []):
            enrich(child, path + [f"{node['id']}={opt['label']}"])
    return node


step2 = {}
for top in tree:
    cat = top.pop("category")
    step2.setdefault(cat, {"guidance": guidance.get(cat), "questions": []})
    if f"[category] {cat}" in details:
        step2[cat]["category_details"] = details[f"[category] {cat}"]
    step2[cat]["questions"].append(enrich(top, []))

def enrich3(node, path, prefix):
    counter["n"] += 1
    node["id"] = f"{prefix}{counter['n']}"
    node["path"] = path
    for opt in node["options"]:
        for child in opt.get("opens", []):
            enrich3(child, path + [f"{node['id']}={opt['label']}"], prefix)
    return node


counter["n"] = 0
step3 = [enrich3(q, [], "R") for q in other["step3_roblox_questions"]]

out = {
    "_about": (
        "Roblox Creator Hub > Experience > Content rating questionnaire, captured 2026-11-26. "
        "Tree format: each question has options; an option's 'opens' lists the follow-up "
        "questions that appear only when that option is selected. type 'single' = radio "
        "(pick one), 'multi' = checkboxes (pick any; each checked box opens its own follow-ups). "
        "'answer' and 'answer_notes' are blank slots for a guide/agent to fill in."
    ),
    "step1_app_type": other["step1_app_type"],
    "step2_iarc_questions": step2,
    "step3_roblox_questions": step3,
    "step4_preview": other["step4_preview"],
}
(HERE / "questionnaire.json").write_text(json.dumps(out, indent=2, ensure_ascii=False) + "\n")

# ---------- Markdown ----------
L = []
w = L.append


def quote(text, indent):
    for line in text.strip().splitlines():
        if line.strip():
            w(f"{indent}> {line.strip()}")


def render(node, depth):
    ind = "  " * depth
    kind = "pick one" if node["type"] == "single" else "check all that apply"
    w(f"{ind}- **{node['id']}** ({kind}) {node['q']}")
    if node.get("help"):
        quote(node["help"], ind + "  ")
    if isinstance(node.get("details"), str):
        w(f"{ind}  <details><summary>View details</summary>")
        w("")
        quote(node["details"], ind + "  ")
        w(f"{ind}  </details>")
        w("")
    for opt in node["options"]:
        box = "( )" if node["type"] == "single" else "[ ]"
        w(f"{ind}  - {box} {opt['label']}")
        if opt.get("details"):
            quote(opt["details"], ind + "      ")
        for child in opt.get("opens", []):
            render(child, depth + 2)
    w(f"{ind}  - _Answer:_ ")


w("# Roblox content rating questionnaire")
w("")
w("Every question and answer choice in the Creator Hub **Content rating** form "
  "(Experience → Content rating), captured 2026-11-26 by clicking through every branch.")
w("")
w("- Indented questions only appear when the option directly above them is selected.")
w("- `( )` = pick one (radio), `[ ]` = check any (checkbox). Each checked box opens its own follow-ups.")
w("- `_Answer:_` lines are blank on purpose: fill them per game, or write a default policy.")
w("- Machine-readable version: [questionnaire.json](questionnaire.json) (same ids). "
  "Regenerate both with `python \"Reference/Content Rating/build.py\"` after editing `raw/`. "
  "Answers per game: [[Content Rating]].")
w("")
w("## Step 1 — App type")
w("")
s1 = other["step1_app_type"]
w(f"{s1['q']}")
w("")
for o in s1["options"]:
    w(f"- ( ) {o['label']}")
w("")
w(f"_{s1['note']}_")
w("")
w("## Step 2 — IARC questions")
w("")
w("Nine sections. The **Roblox guidance** block is the side panel Roblox shows for that section.")
w("")
for cat, sec in step2.items():
    w(f"### {cat}")
    w("")
    if sec.get("category_details"):
        quote(sec["category_details"], "")
        w("")
    if sec.get("guidance"):
        w("**Roblox guidance:**")
        w("")
        quote(sec["guidance"], "")
        w("")
    for q in sec["questions"]:
        render(q, 0)
    w("")
w("## Step 3 — Roblox questions")
w("")
for q in step3:
    w(f"### {q['category']}")
    w("")
    render(q, 0)
    w("")
w("## Step 4 — Preview")
w("")
p = other["step4_preview"]
w(p["description"])
w("")
w("**The Send button submits the rating.** Everything before it only autosaves a draft.")
w("")
w("Result when every answer is No:")
w("")
w("| System | Rating |")
w("|---|---|")
for k, v in p["example_all_no"].items():
    w(f"| {k} | {v} |")
w("")
w("## Gaps")
w("")
w("- Step 2 for **All Other App Types** was not crawled. Game and Social or Communication produced identical trees.")
w("- Some View-details popups have tabs. Only the first tab's text was captured "
  "(Presentation, Blood and Gore, Setting, Reactions, Depictions of Sexual Activity, drug Reference/Use tabs).")
w("- Example screenshots inside the popups were not saved.")
w("")
(HERE / "Content Rating Questionnaire.md").write_text("\n".join(L))
print("ok", sum(1 for _ in json.dumps(out)), "chars json")
