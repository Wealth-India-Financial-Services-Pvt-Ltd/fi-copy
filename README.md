# FiCopy — the copy agent for FundsIndia | One

One place for every word an investor reads or hears from FundsIndia | One, and an agent that writes new copy in the same voice, placed in the journey beside the screens and messages around it. Built 16 Dec 2026 from the customer research, the Investor Experience Refinement plan (92 scenarios), the communications catalogue, the homepage hi-fi by state, the journey map and the strategy decisions.

Three ways to use it. Pick the one that fits you; they all run on the same files.

| Route | Who | What you need |
|---|---|---|
| **A · Claude Code in this repo** | Product, PMs, anyone with Claude Code | Claude Code, and this repo cloned |
| **B · A claude.ai Project** | Design, marketing, CRM | A claude.ai login. No Terminal, no git |
| **C · The reviewer sheet** | Reviewers, Compliance | The Google Sheet in the Drive folder. No agent at all |

The same steps, with screenshots-level detail, are in `docs/team-guide.html` (open it in a browser).

## Route A · Claude Code in this repo

**First time only**

1. Install Claude Code: [claude.com/claude-code](https://claude.com/claude-code). Sign in with your FundsIndia account.
2. The repo is public, so anyone can clone it or download it. To push your register entries back you need to be in the company GitHub organisation (`Wealth-India-Financial-Services-Pvt-Ltd`) and on the product team; ask Ruchika if you are not.
3. In Terminal:

   ```
   git clone https://github.com/Wealth-India-Financial-Services-Pvt-Ltd/fi-copy.git ~/Documents/repos/fi-copy
   cd ~/Documents/repos/fi-copy
   claude
   ```

   If git asks you to sign in: `brew install gh`, then `gh auth login` once, then clone again.
   No Terminal at all? On this page on GitHub use **Code → Download ZIP**, unzip it, and run `claude` inside that folder. You lose `git pull` and the shared register, so send your entries to Ruchika.
4. Type `/`. `FiCopy` should be in the list. If not, you are in the wrong folder: it has to be the one that holds `.claude/skills/FiCopy`.

**Every time**

1. `git pull` (or `tools/copy/sync.sh pull`), so you have the latest rules and register.
2. `claude` in this folder.
3. Ask with `/FiCopy` and what you need, in plain words:

   ```
   /FiCopy mandate expiry: the push, the email and the screen it opens, state S7
   /FiCopy add a screen after KYC complete that asks for notification permission
   /FiCopy review this against the rules:   (then paste the copy from Figma)
   /FiCopy copy pack for everything an investor meets in S3, first order in flight
   /FiCopy the RM script for a first-time market fall, same numbers as the S9 card
   ```

   For a batch with no questions: `use the ficopy-writer agent to draft the push, SMS and email for every S7 moment`.
4. Answer its questions (at most three, offered as a) b) c)), or say "assume the obvious".
5. Use the copy. The register entry is already saved in `copy/04-touchpoint-register.md` as Draft with your name.
6. When a piece of work is done, Claude Code ships it on its own: it runs `tools/copy/sync.sh push`, which commits only the copy files, opens a pull request and merges it at once (the company GitHub does not allow pushing straight to `main`, and no reviewer is needed). That is what lets everyone else pull your entries. You can also run it yourself from Terminal, once per batch of work rather than per edit. It insists on signed commits: if it reports "Commits must have verified signatures", ask Claude Code to "set up SSH commit signing for this repo and register the key on GitHub", or just send the entry to Ruchika and carry on; the commit waits on a local branch and ships next time.

## Route B · A claude.ai Project

1. On claude.ai, create a Project called **FiCopy** (one for the whole team is best; Ruchika can share hers).
2. Project instructions: paste the text of `copy/project-instructions.md`, everything below the horizontal line.
3. Project knowledge: upload `copy/01-voice-and-rules.md`, `02-the-investor.md`, `03-states-and-scenarios.md`, `04-touchpoint-register.md`, `05-glossary-and-fixed-strings.md`.
4. Ask in a chat inside the Project, the same way as route A but without the `/FiCopy` prefix.
5. It replies with the copy pack and, at the end, a register entry block. Paste that block to Ruchika or into the reviewer sheet so it is not lost; the browser cannot write to this repo.
6. When the register changes here, re-upload the new `04-touchpoint-register.md`. The other four files change rarely.

## Route C · The reviewer sheet

The Google Sheet in the Drive folder "FiCopy — FundsIndia One copy agent" is built from the register with `python3 tools/copy/build_register_xlsx.py` (needs `pip install openpyxl`). Read the Entries tab, change Status to Reviewed or Approved, add notes in a new column. The markdown register stays the source; statuses are copied back by product or by `/FiCopy update statuses from the reviewer sheet`.

## What comes back

1. Where it sits: the investor state, the emotion now and after, the research scenario, the screens before and after.
2. The copy pack, ready to paste: for a screen, heading, body, buttons, helper text, empty and error states; for a message, trigger, channels, push, SMS, email subject and body, and the screen it opens; for an RM script, the opening line, the facts, one question, the close.
3. Neighbours touched: nearby screens or messages whose lines change because of this one, with their IDs.
4. Checks: voice, numbers, channel, held words, fixed facts, anti-patterns.
5. `[COMPLIANCE]` flags on anything Compliance has to clear before it ships.
6. Open questions, at most three.

## What is in this repo

| Path | What it holds | Who edits it |
|---|---|---|
| `copy/01-voice-and-rules.md` | Voice, tone by state, message anatomy, words to use and avoid, number and channel rules, anti-patterns, what needs Compliance, fixed facts | Product, when a rule changes. Date the change |
| `copy/02-the-investor.md` | The research distilled: numbers, mindsets, personas, emotional arc, biases | Product, when new research lands |
| `copy/03-states-and-scenarios.md` | The 14 investor states and the 92 scenarios | Product |
| `copy/04-touchpoint-register.md` | Every screen, message, RM script and Help answer, with its copy, status, before and after. **The agent appends here** | The agent; reviewers change status |
| `copy/05-glossary-and-fixed-strings.md` | Product terms with their gloss, settled strings, placeholders | Product |
| `copy/project-instructions.md` | The paste-in for a claude.ai Project | Regenerate from the skill |
| `copy/Touchpoint-Register.xlsx` | The reviewer sheet, rebuilt from the register | Nobody; rebuild it |
| `.claude/skills/FiCopy/SKILL.md` | The `/FiCopy` command | Product |
| `.claude/agents/ficopy-writer.md` | The batch subagent, no questions | Product |
| `tools/copy/build_register_xlsx.py` | Builds the reviewer sheet | — |
| `docs/team-guide.html` | This guide as a page | — |

## Review and approval

| Status | Meaning | Who sets it |
|---|---|---|
| Draft | Written by FiCopy, not yet read by a person | FiCopy |
| Reviewed | Product has read it and it stands | Product |
| Approved | Compliance has cleared every flagged line | Compliance |
| Written / Partial / To write | Seed statuses for copy that already lives in a published page or still needs writing | Set at seeding |

## If you disagree with a rule

Don't argue with the output. Tell Ruchika: the rule changes in `copy/01-voice-and-rules.md` with a date, and every entry it touches is re-checked. Copy that already ships in a published page lives in its generator in the `fi-onboarding` repo and is changed there, then mirrored in the register.
