# Qwen4 local workers

The owner runs Qwen4-35B-A3B on the homelab GPU so mechanical work doesn't burn Claude usage.
Opus stays the orchestrator: it plans, writes the brief, reviews the diff, runs the checks and
decides. Qwen only types. How to run one: the `qwen-worker` skill
(`~/.claude/skills/qwen-worker/SKILL.md`: lease, brief, run, review, release).

## When it pays off
- **Good fit:** work where the answer is already decided and only the typing is left.
  - Apply a pattern you wrote once to many files.
  - Rename or relabel ("foo bar baz" to real names).
  - Turn a table of coordinates you chose into parts.
  - Port data from one format to another.
  - Write checks or docs from an exact spec.
  - Hub and menu boilerplate that copies an existing screen.
- **Bad fit:** anything where the numbers ARE the design.
  - Stage layouts, jump distances, pacing and prices.
  - Debugging an unknown failure.
  - Anything the owner would judge by feel.

## First run: GooBlast course (2026-12-09)
- **The brief:** replace the maze and slick-goo stages with floating platforms, hammers and
  spikes, and keep `lune run tools/check` at 0 failed.
- **The result:**
  - Every edit was correct and stayed inside the 3 allowed files.
  - Checks passed, and it flagged a leftover it wasn't allowed to fix.
  - It took **88 turns and ~92 minutes** for about 15 minutes of Opus work.
  - The stages were **unplayable as design**: the check rejected the gaps the brief asked for,
    so Qwen shrank them to 1 stud. The stages passed the check, but a plain jump cleared them
    without a sticky.
  - Opus redid the layout by turning it into a small generator script, running it with a few
    parameter sets against the check, and reading the failures.
- **Lessons:**
  1. **Give Qwen numbers, not goals.** "Make 6-stud gaps that pass the check" is a design
     problem. "Put these boxes at these coordinates" is typing. If you don't know the numbers
     yet, find them yourself first (a quick generator + the check is fast), then hand off.
  2. **Say which way to bend when a rule and the spec clash.** Qwen will satisfy the check by
     gutting the design. Tell it to stop and report instead.
  3. **Heartbeat the lease** on any run that may pass 45 minutes. The lease had expired by the
     end of this one.
  4. **Budget the time:** a Qwen run is slow (tens of minutes). Run it in the background while
     Opus does the design-heavy part of the same change.
  5. **Review costs Opus usage too.** A small task (under ~5 tool calls for Opus) isn't worth a
     brief + run + review.

## Related
[[Parallel Agents]] (usage limits, splitting work), [[Agent and Workflow Lessons]].
