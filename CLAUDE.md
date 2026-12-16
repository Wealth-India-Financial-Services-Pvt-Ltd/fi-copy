# fi-copy — FiCopy, the copy agent for FundsIndia | One

This repo is the home of FiCopy: a knowledge base of every investor-facing touchpoint in the FundsIndia | One app and an agent that writes or reviews copy in the house voice. There is no application code here. Everything a person does in this repo goes through the agent.

## Entry points

- `/FiCopy <what you need and where it sits>`: the interactive skill at `.claude/skills/FiCopy/SKILL.md`. Asks at most three questions, in plain-text a) b) c) form, then writes the copy pack, the neighbouring lines it changes, the checks and the Compliance flags, and appends a Draft entry to the register.
- `ficopy-writer`: the batch subagent at `.claude/agents/ficopy-writer.md`. Same rules, no questions; states its assumptions.

When a request is about copy and does not use the command, still follow the skill: it is the only way copy gets written here.

## The files

| File | Role |
|---|---|
| `copy/01-voice-and-rules.md` | The rules. Voice, tone by investor state, four-part message order, words to use and avoid, number and channel rules, anti-patterns, what needs Compliance, fixed facts. Changed only by product, with the date |
| `copy/02-the-investor.md` | The research: who reads this and what they fear |
| `copy/03-states-and-scenarios.md` | The 14 investor states (V, S0, S0x, S1–S12) and the 92 Experience-plan scenarios |
| `copy/04-touchpoint-register.md` | **The source of truth for copy.** Every screen (SCR-nnn), message (MSG-*), homepage state (HOME-*), RM script and Help answer, with its copy, status and Before/After links. The agent appends here; never rewrite an Approved string without a dated note |
| `copy/05-glossary-and-fixed-strings.md` | Terms, settled strings to reuse word for word, placeholders |
| `copy/Touchpoint-Register.xlsx` | The reviewer view, built by `python3 tools/copy/build_register_xlsx.py` (openpyxl). Rebuild after the register changes; never hand-edit |
| `copy/project-instructions.md` | The same rules for a claude.ai Project |
| `docs/team-guide.html` | The team guide; published at `claude.ai/artifact/XVW1qP4Wk9soZfnagNPVvj` |

## Rules that bind every change

- The register is markdown and is the source. The xlsx and the Google Sheet are views of it.
- Copy that already ships in a published page of the `fi-onboarding` repo lives in that page's generator (`tools/notes/build_homepage_hifi.py`, `build_onboarding_comms.py`). Change it there, then mirror it in the register. If that repo is not on this machine, write the register entry and say the generator still needs the change.
- Statuses: Written, Partial, To write, Draft, Reviewed, Approved. The agent writes Draft; product sets Reviewed; Compliance sets Approved.
- Commit only when asked. Commits touch `copy/` only, unless the person is changing the skill or the rules on purpose.
- The organisation's GitHub rules on `main`: every change arrives through a pull request (squash merge, no reviewer required, review threads resolved), commits must carry a verified signature, and history is linear. So "push this" means: commit on a branch, `git push -u origin <branch>`, `gh pr create --fill`, then `gh pr merge --squash --delete-branch`, and `git pull` on `main`. Signing: `git config gpg.format ssh`, `git config user.signingkey ~/.ssh/<key>.pub`, `git config commit.gpgsign true`, with `user.name` and `user.email` set in this repo to the person's GitHub identity, and the key registered on GitHub as a signing key. If a push is refused for signatures, say so and stop; do not try to bypass the rule.
- **This repo is public** (made so 16 Dec 2026). Nothing here is a secret, and nothing secret may be added: no customer data, no real PANs or account numbers, no credentials, no interview participants' names, no full Google Doc or Drive IDs, no links to private documents beyond the ones already here. Placeholders like `{amount}` and `{date}` stand in for anything the system supplies.

## Where the context came from

Built 16 Dec 2026 inside the `fi-onboarding` repo (same GitHub organisation) from the customer research deck v3, the Mumbai and Chennai interview notes, the Investor Experience Refinement plan (Google Doc `1eGDg3YJ…`), the onboarding communications catalogue (doc 37), the homepage hi-fi by state (doc 50), the journey map and the Investor Lifecycle strategy decisions (SD-1 to SD-31). The `copy/` folder in `fi-onboarding` mirrors this one.
