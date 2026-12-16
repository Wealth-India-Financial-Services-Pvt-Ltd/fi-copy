# FiCopy — the copy agent, and how to use it

One place for every word an investor reads or hears from FundsIndia | One, and an agent that writes new copy in the same voice, placed in the journey beside the screens and messages around it. Its home is the `fi-copy` repo (`github.com/Wealth-India-Financial-Services-Pvt-Ltd/fi-copy`); the copy inside `fi-onboarding` mirrors it. Built 16 Dec 2026 from the customer research (38 interviews, 411 surveyed, the Mumbai and Chennai notes), the Investor Experience Refinement plan (92 scenarios), the communications catalogue (doc 37), the homepage hi-fi (doc 50), the journey map and the strategy decisions.

## What is in this folder

| File | What it holds | Who edits it |
|---|---|---|
| `01-voice-and-rules.md` | The voice, tone by emotional state, message anatomy, words to use and avoid, number rules, channel rules, anti-patterns, what needs Compliance, fixed facts | Product, when a rule changes. Date the change |
| `02-the-investor.md` | The research distilled: who the reader is, the numbers, the six mindsets, the personas, the emotional arc, the biases | Product, when new research lands |
| `03-states-and-scenarios.md` | The 14 investor states and the 92 scenarios, each with a sample line and whether it is MVP-safe | Product |
| `04-touchpoint-register.md` | Every screen, message, RM script and Help answer, with its copy, status, and what sits before and after it. **The agent appends here** | The agent; reviewers change status |
| `05-glossary-and-fixed-strings.md` | Product terms with their first-time gloss; strings already settled, to reuse word for word; placeholders | Product |
| `project-instructions.md` | The same working rules as the skill, in a form you can paste into a claude.ai Project | Nobody; regenerate from the skill |

The agent is called **FiCopy**: `.claude/skills/FiCopy/SKILL.md` (the `/FiCopy` command, interactive) and `.claude/agents/ficopy-writer.md` (a subagent for batch jobs that need no questions).

## How to ask

In Claude Code, inside this repo:

```
/FiCopy mandate expiry: the push, the email and the screen it opens, state S7
/FiCopy add a screen after KYC complete that asks for notification permission
/FiCopy review the KYC on-hold screen copy against the rules
/FiCopy copy pack for everything an investor meets in S3, first order in flight
/FiCopy the SMS for "units allotted" — what does it say, and what does the screen it opens say
```

Say what the copy is for and roughly where it sits. The agent places it in the journey, writes the full copy pack (heading, body, actions, helper text, empty and error states, or push / SMS / email in their channel shapes), writes the lines on neighbouring screens that change, runs the checks, flags anything Compliance has to clear, and appends a **Draft** entry to the register with an ID you can refer to.

It will ask at most three questions, and only ones that change the words (the trigger, what the system knows at that moment, whether an RM is reachable). It never asks about tone or format; those are decided.

For a batch with no questions, send the same request to the subagent: "use the ficopy-writer agent to draft every S7 touchpoint".

## What comes back

1. The copy, ready to paste.
2. Neighbours touched: the IDs of screens or messages whose lines changed because of this one.
3. Checks: voice, numbers, channel, held words, fixed facts, anti-patterns.
4. `[COMPLIANCE]` flags: return figures, tax figures, recommendation language, "adviser", "unbiased", commission wording, nomination opt-out.
5. Open questions, at most three.

## Reviewing and approving

The register entry starts as **Draft**. Product reads it and sets **Reviewed**. Where a line is flagged, Compliance sets **Approved** or asks for a change. Approved strings are not changed without a dated note in the entry. The change log at the end of the register records what moved.

## Two ways to use it (decided 16 Dec 2026)

- **Claude Code on this repo** (product, and anyone who has it): `/FiCopy …` as above. The register updates itself and stays in git.
- **A claude.ai Project** (design team, anyone without Claude Code): create a Project, paste `project-instructions.md` as its instructions, upload `01`–`05` as project knowledge. The agent answers in the chat and gives the register entry as a block; paste it into `04-touchpoint-register.md` (or send it to whoever runs the repo). Re-upload `04` after the repo copy changes.
- **The reviewer sheet**: `Touchpoint-Register.xlsx` is built from the markdown by `python3 tools/copy/build_register_xlsx.py` (tabs: Entries, Screens, Messages, RM and Help, Web and legal, Change log). Drop it into the Drive folder "FiCopy — FundsIndia One copy agent" and Drive opens it as a Google Sheet. Reviewers change the Status column there; the markdown stays the source and statuses are copied back by hand or by `/FiCopy update statuses from the sheet`.

## Testing it: a first run for product and design

1. Open a terminal in this repo and start Claude Code (`claude`). Type `/` and check `FiCopy` is in the list.
2. Ask for something real that is not yet written, for example: `/FiCopy the KYC on-hold screen (SCR-029) and the push that brings people to it, state S1`.
3. Expect: a one-line placement (state, emotion, scenario, before and after), at most three questions in a) b) c) form, then the copy pack, the neighbours touched, the checks, the Compliance flags and up to three open questions.
4. Answer the questions in plain words, or say "assume the obvious" and it proceeds.
5. Open `copy/04-touchpoint-register.md` and search for the new ID: the entry should be there as Draft with today's date and your name.
6. Try a review: `/FiCopy review this against the rules:` and paste any screen copy from Figma. Expect a list of fixes, each with the rule it comes from.
7. Try the batch route: `use the ficopy-writer agent to draft the push, SMS and email for the "units allotted" moment, S3`. No questions; it reports IDs and primary strings.
8. Judge it on: does it sound like a person helping; rupees first and exact dates; nothing to do said plainly; no projection; no "adviser"; a Compliance flag on anything that needs one; the neighbouring screens named.

## Keeping it current

- A product decision that changes a rule (a held word released, a feature moved in or out of MVP) goes into `01-voice-and-rules.md` with the date, and the affected register entries are re-checked.
- Copy that lives in a generator (`tools/notes/build_homepage_hifi.py`, `build_onboarding_comms.py`, both in the `fi-onboarding` repo) is changed in the generator and the register entry updated to match; the published HTML is never hand-edited.
- New research goes into `02-the-investor.md` as numbers and quotes, not as a summary of the deck.
