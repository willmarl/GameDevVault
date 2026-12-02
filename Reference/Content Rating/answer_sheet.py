"""Turn a game's content-rating answers into the click-by-click sheet the owner follows on the
Creator Hub form, in the order the form asks, with the follow-ups each answer opens.

usage:
  python "<vault>/Reference/Content Rating/answer_sheet.py" docs/content-rating.json [--out docs/content-rating.md]

The game's answers file:
  {
    "game": "My Game",
    "app_type": "Game",
    "answers": {"Q1": "No", "Q79": "Yes", "Q80": ["Purchases of digital goods"], "Q81": "Yes", ...},
    "why":     {"Q81": "Robux wheel spins are a loot box", ...}
  }
Pick-one questions take the option's label ("Yes" / "No" / ...); check-all questions take a list
of labels. Every question the form will show must be answered: the sheet marks a missing one
UNANSWERED and the script exits with code 1. Answers to questions the form won't show (because a
parent answer hides them) are listed as unused, so stale answers are easy to spot.
"""
import argparse, json, os, sys

HERE = os.path.dirname(os.path.abspath(__file__))


def short(text, n=150):
    text = " ".join(text.split())
    return text if len(text) <= n else text[: n - 1].rstrip() + "…"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("answers")
    ap.add_argument("--out")
    a = ap.parse_args()
    with open(os.path.join(HERE, "questionnaire.json"), encoding="utf-8") as f:
        form = json.load(f)
    with open(a.answers, encoding="utf-8-sig") as f:
        game = json.load(f)
    answers, why = game.get("answers", {}), game.get("why", {})
    used, missing, bad, lines = set(), [], [], []
    w = lines.append

    def walk(node, depth):
        qid, ind = node["id"], "  " * depth
        ans = answers.get(qid)
        used.add(qid)
        multi = node["type"] != "single"
        labels = [o["label"] for o in node["options"]]
        if ans is None:
            missing.append(qid)
            w(f"{ind}- **{qid}** {short(node['q'])}  \n{ind}  → **UNANSWERED** (options: {' / '.join(labels)})")
            return
        picked = ans if isinstance(ans, list) else [ans]
        for p in picked:
            if p not in labels:
                bad.append(f"{qid}: '{p}' isn't an option ({' / '.join(labels)})")
        if not multi and len(picked) != 1:
            bad.append(f"{qid}: pick exactly one")
        shown = ", ".join(picked) if picked else "(none checked)"
        note = f" — {why[qid]}" if qid in why else ""
        w(f"{ind}- **{qid}** {short(node['q'])}  \n{ind}  → **{'check: ' if multi else ''}{shown}**{note}")
        for opt in node["options"]:
            if opt["label"] in picked:
                for child in opt.get("opens", []):
                    walk(child, depth + 1)

    title = game.get("game", "This game")
    w(f"# Content rating answers: {title}")
    w("")
    w("Creator Hub → the game → Audience → Maturity & Compliance (Content rating). Go top to bottom;")
    w("indented lines appear only after the answer above them. Nothing is submitted until **Send**")
    w("on the preview: read the preview first. Full question texts: the vault's")
    w("`Reference/Content Rating/Content Rating Questionnaire.md` (same ids).")
    w("")
    w("## Step 1: app type")
    w(f"- → **{game.get('app_type', 'Game')}**")
    w("")
    w("## Step 2: IARC questions")
    for section, sec in form["step2_iarc_questions"].items():
        w("")
        w(f"### {section}")
        for q in sec["questions"]:
            walk(q, 0)
    w("")
    w("## Step 3: Roblox questions")
    cat = None
    for q in form["step3_roblox_questions"]:
        if q.get("category") != cat:
            cat = q.get("category")
            w("")
            w(f"### {cat}")
        walk(q, 0)
    w("")
    w("## Step 4: preview, then Send")
    expect = game.get("expected_rating")
    w((f"Expected: **{expect}**. " if expect else "")
      + "Check the preview's ratings and descriptors make sense for the game, then press **Send**.")
    unused = sorted(set(answers) - used, key=lambda k: (k[0], int(k[1:]) if k[1:].isdigit() else 0))
    if unused:
        w("")
        w(f"_Answers the form won't ask for (a parent answer hides them): {', '.join(unused)}_")

    text = "\n".join(lines) + "\n"
    if a.out:
        with open(a.out, "w", encoding="utf-8") as f:
            f.write(text)
        print(f"wrote {a.out}")
    else:
        sys.stdout.write(text)
    for b in bad:
        print(f"ERROR {b}", file=sys.stderr)
    if missing:
        print(f"UNANSWERED: {', '.join(missing)}", file=sys.stderr)
    if missing or bad:
        sys.exit(1)


if __name__ == "__main__":
    main()
