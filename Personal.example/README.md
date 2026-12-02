# Personal (template)

Your own layer of the vault: who you are, your machine, your generation services, your git
identity. To set it up:

1. Copy this folder to `Personal/` in the vault root and rename `Environment (template).md` to
   `Environment.md` (the template has its own name so Obsidian never sees two `Environment` pages).
2. Fill in `Personal/Environment.md`.
3. Optional: add a page per service you run yourself (a local image or sound server) and link it
   from `Environment.md`.
4. Optional: `git init` inside `Personal/` and push it to a private repo of your own for a backup.

`Personal/` is in the vault's `.gitignore`, so it never goes out with the shared vault.
