# Touchpoint register

The single list of every place an investor reads or hears from FundsIndia | One, with the copy that exists for it, where it sits in the journey, and what sits before and after it. **FiCopy, the copy agent, reads this before writing anything and appends to it after.** Entries are grouped by surface; every entry has an ID that other entries and the agent refer to.

Status values: **Written** (copy exists in a published source), **Partial** (some strings exist, the rest is to write), **To write**, **Draft** (written by the agent, not yet reviewed), **Reviewed** (product has read it), **Approved** (Compliance cleared it where needed). Each entry names its source so a reader can check the words in context.

How to add an entry: copy the block shape in section 2, give it the next ID in its group (HOME-, MSG-, SCR-, RM-, HELP-, WEB-), fill *Before* and *After* with the IDs of the touchpoints the investor reaches it from and leaves it to, and set the status to Draft. Never change an Approved string without noting the date and who asked.

## 1. Journey map at a glance

```
Install → Splash (SCR-001) → Welcome (SCR-002) → Mobile (SCR-008) → OTP (SCR-009, MSG-OC1.1)
  → Email (SCR-010) → OTP (SCR-011, MSG-OC1.2) → Consent (SCR-012) → Residency (SCR-013)
  → [NRI exit SCR-014] [Existing investor HOME-S0x]
  → Prefilled PAN confirm (SCR-018) → [fresh KYC: V screens REG-V1..3] → Plan-first bridge (HOME-T, Draft) → Home S0 (HOME-S0)
  → Invest now: amount, horizon → plan saved → KYC flow (SCR-017..SCR-059) → Home S1 (HOME-S1)
  → KRA result (MSG-OC2.4/2.5/2.6/2.7) → BSE account (SCR-062..064, MSG-OC3.x) → Home S2 (HOME-S2)
  → Payment (SCR-092..099) → Home S3 (HOME-S3) → first allotment (MSG-OC4.2) → Home S4 (HOME-S4)
  → grows into: S5 import · S6 second plan · S10 settled (monthly story)
  → pulled on by: S7 instalment failed · S8 needs money now · S9 market fell
  → exits: S11 lapsed · S12 exited — each with a way back
```

Messages fire off moments in this flow, never off screens (doc 37). A push that leads to a screen is listed under MSG- with its deep-link target in *After*.

## 2. Homepage by state (doc 50 hi-fi; v3 of 21 Dec 2026 applies the Design Freeze Narrative, ledger on the page; archived v2 at `claude.ai/artifact/2HciW2tNU3q8HdJGH8PPtd`; copy in the journey map's four-part order)

### HOME-V · Value-prop screen · one screen
- Surface: in-app, full page · State: V · Shown once, Skip · Position: after email OTP, before PAN confirm (LOCKED 17 Dec; "after PAN maybe?" raised 21 Dec, to finalise with Tanvi and the user)
- Before: SCR-011 email OTP · After: SCR-018 PAN confirm
- Status: **Approved** · Locked 2026-12-28 by product (chat: "lock these as final copy on onboarding screens"), the three points of HOME-V2 written fresh from the research; heads at most 8 words, subs at most 15. Previously Draft, revised 2026-12-21 by FiCopy for product from the Design Freeze Narrative (Flow 1 beats, decision "one screen", 21 Dec), and before that three full-page screens (below).
- Copy:
  - Header: "FundsIndia | One · by FundsIndia" · "Skip"
  - Heading: "Here's how we're different" (not part of the lock; unchanged)
  - Point 1: "Your money stays yours. Withdraw anytime." — "It goes to the fund house, in your name. Take it out when life needs it." (product changed "never to us" to "in your name" when locking)
  - Point 2: "Start for the money you'll need soon." — "The trip, the car, the deposit. See what past returns did, worst period included."
  - Point 3: "Dedicated wealth manager to check when in doubt." — "No sales calls. We call only per your need. We grow with your growth." (the first two sentences are the RM business card's line, so the two screens agree)
  - Previous (2026-12-23, Draft): Point 1 "Your own expert" — "A real person who calls back when you ask. No sales calls." (the no-spam promise sat here, per the doc; revised 2026-12-23 with the RM card line so "only" no longer contradicted the Why card and S9; before that, 2026-12-21: "A real person who calls only when you ask. No sales calls.") · Point 2 "Simple, no jargon" — "Clear next steps, and we say when there is nothing to do." · Point 3 "We keep watch" — "We track your money and step in when it matters, not every day."
  - Button: "Continue" · Footer: "17+ years · ₹35,000 Cr+ managed · 2L+ investors · AMFI-registered mutual fund distributor · ARN-69583 · SEBI Reg. INZ000241638"
  - Previous (2026-12-15, three screens): "Simple from day one" — "Clear next steps, explained jargon-free. We tell you what to do next, and when there is nothing to do." · "Expert guidance, on your terms" — "A research team picks and reviews the funds. Your RM checks your choices and calls when it matters. Every pick shows its reasoning." · "Widely trusted" — "₹30,000+ Cr managed · 17+ years · 3L+ investors. Your money goes to the fund house, never into our account." · "Get started · about 10 min"
- Checks: "wealth manager" is a title [COMPLIANCE: SD-31, the same question as "advisor" for an MFD without IA registration]; "No sales calls" [COMPLIANCE: as on the RM card]; "We grow with your growth" is the trail-commission disclosure in friendly form [COMPLIANCE: CoC 4(f)]; no "safe", no projection (past returns with the worst period; form with Compliance, SD-27); "withdraw anytime" holds for open-ended funds, exit loads and any ELSS lock-in belong on the fund page; trust figures per product 18 Dec, source to Compliance.
- Open: position (after email vs after PAN); whether validated-KYC users see it; the "only" in point 3 against the Why card and S9, as on the RM card.

### HOME-V2 · First-screen messages, fresh from the research · V / S0 (one screen, three points)
- Surface: in-app, full page or the first fold of the first homepage · State: V → S0 (the first homepage after PAN confirm) · Scenario: the Cautious register's "is this safe, what do I do, who is beside me"
- Before: SCR-018 PAN confirm · After: HOME-S0 invest widget
- Status: **Approved, merged into HOME-V** · Locked 2026-12-28 by product as the final copy of the onboarding value-prop screen (point 1's sub revised at the lock: "in your name" for "never to us"); HOME-V carries the live strings, this entry keeps the reasoning and the alternates · Added: 2026-12-28 by FiCopy for product. Written from the research (copy/02) and the 24 Nov positioning only, **not** from the existing HOME-V screen, on the user's instruction ("start fresh"). Structure set by the user: three heads of at most 8 words, each with a subcopy of at most 15 words. Heads and subs chosen by the user on 28 Dec; the alternates offered are kept below.
- Emotion: cautious → sure enough to start · Register: cautious
- Why these three, in this order: 78% rank access or capital safety first for 1–3 year money (safety before anything); 90% expect a big expense within 3 years and 64% keep that money in an FD, and the one question is "what do I get, and by when" (the near-term need as the way in); 93% want someone to check their decisions and the first-timer fears being sold to (the human as the backstop, not the reason to open the app). Runner-up left out: "everything in one place" (import), a second-visit message. Tension noted: positioning makes the research team the hero and the RM the safety net; the research's strongest ask is a person who checks, so the person takes point 3 here and the research team earns its place on the plan itself.
- Copy (chosen):
  - Point 1 head: "Your money stays yours. Withdraw anytime." (6 words; the user's line, 28 Dec; "anytime" in sentence case) · sub: "It goes to the fund house, never to us. Take it out when life needs it." (15)
  - Point 2 head: "Start for the money you'll need soon." (7; the user's wording) · sub: "The trip, the car, the deposit. See what past returns did, worst period included." (14)
  - Point 3 head: "Dedicated wealth manager to check when in doubt." (8; the user's wording) · sub: "No sales calls. We call only per your need. We grow with your growth." (13; the first sentence pair is the RM business card's line, so the two screens agree)
- Alternates offered (not chosen): point 1 heads "Your money. Withdraw anytime for your needs." · "Always yours. Withdraw anytime for your needs." · "Within reach, always. Withdraw anytime for your needs."; point 1 subs "Held with the fund house, in your name. Take it back whenever you decide." · "SEBI-regulated, held in your name. For the trip, the bill, the rainy day." · "Held with the fund house, in your name. For the trip, the bill, the rainy day."; point 2 heads "Start for the trip, the car, the deposit." · "Start for the next three years, not retirement."; point 2 subs "Pick when you need it. We show what the money did before, worst period too." · "Money you need in one to three years. Past results shown, nothing promised."; point 3 heads "In doubt? Your dedicated wealth manager checks first." · "A dedicated wealth manager, whenever you're unsure."; point 3 subs "No sales calls, ever. Our commission grows as your money does. Same side." · "No sales calls. We earn a share as your money grows, so we grow with you.". Earlier draft of the same day, before the user's edits: "Your money stays yours. Back in 2 days." / "No sales calls. Ananya checks before you commit." / "A named expert looks over your choices first. We earn a commission, and say so." (the 2-day promise and the named RM taken off on the user's instruction).
- Checks: no "safe" for equity (access and the worst period instead); no projection (past returns, worst period; the past-results form is still with Compliance, SD-27); no amount; rupees not needed; held words: "wealth manager" is a title [COMPLIANCE: SD-31, same question as "advisor" for an MFD without IA registration]; "No sales calls" [COMPLIANCE: already flagged on the RM card, and to the RM desk]; "We grow with your growth" is the trail-commission disclosure in friendly form [COMPLIANCE: CoC 4(f), pair with the plain commission line where the investment is invited]; "withdraw anytime" is true of open-ended funds, exit loads and any ELSS lock-in to be said on the fund page, not here.
- Open: whether this replaces HOME-V's three points or sits on the first homepage above the invest widget (the user asked for one screen with limited space; placement not decided); the "only" in point 3's sub against the Why card and S9, as on the RM card.

### HOME-T · Transition: PAN details confirmed → "When do you want the money?" · S0
- Surface: in-app, full page, shown once, tap-through · State: S0 (logged in, PAN details confirmed, no plan, KYC incomplete) · Scenario: C1 (horizon-led entry), B5 (saved progress)
- Before: SCR-018 PAN confirm (Figma `LEvZ1UjD69MvVNe5NJ8S2t` node 16748-77513: "Verify your PAN details", PAN · full name · date of birth, consent line, "Confirm") · After: HOME-S0 with the YOUR WEALTH PLAN widget in view (Figma node 18065-25261: "Hi, Ashutosh!", Monthly SIP / One-time, amount, "When do you want the money?", three horizon cards, "Show my wealth plan"); "Explore funds first" → SCR-085 Explore; Help → HELP-sheet (callback allowed: mobile OTP has passed)
- Status: Draft · Added: 2026-12-16 by FiCopy for product (the user) · Revised the same day: PAN-status agnostic, one version, on the user's instruction
- Screen design: `claude.ai/artifact/QoXvDMcXQ7yf76NFQoho9Y` (16 Dec 2026; styles and PAN card icon from Figma `LEvZ1UjD69MvVNe5NJ8S2t` node 16748-77513; Figma itself refused edits: the account has no Full seat)
- Emotion: cautious ("did that go through, what now?") → I know what comes next, and I start with what my money is for · Register: Cautious (reassuring, precise about what happens next) · Mindset most often here: first-step investor
- What the system knows: first name (the homepage already greets by it). The copy uses nothing else.
- Rule (user, 16 Dec 2026): the words are the same whatever the PAN check returned. The screen makes no claim about the PAN (active, verified, cleared) and none about KYC (on record, time to verify). The PAN step cares only that the PAN is active and not delisted on the AML check; a PAN that fails goes to its own screen (SCR-018 inline error, SCR-080 needs action) and never reaches this one. The KYC time ("about 10 minutes" / "a few minutes") is stated later, on the S0 button and the S1 hero, not here.
- Copy (1-second interstitial, revised 2026-12-16 on the user's ask for one crisp version; the longer draft is kept under Previous):
  - Heading: "Let's get started, {first name}"
  - Line: "Your PAN details are in. Next, tell us when you want the money and we'll build your plan."
  - Primary: "Let's go" (changed 16 Dec on the user's ask: distinct from the homepage's "Show my wealth plan"; previously "Build my wealth plan")
  - No eyebrow, no secondary, no fine print; footer legal line only. Auto-advances to the widget after 1 second if the CTA isn't tapped; the CTA goes to the same place.
  - Version B, chosen by the user as final on 16 Dec 2026 (version A with the CTA was removed from the design link the same day; its words stay above for the record). No CTA, 2 seconds as the user set it (the freeze narrative, Flow 1 beats, proposes 1.5 seconds: to confirm), auto-vanish, loader bar. Status pill with a tick: "PAN details done" · Heading (revised 21 Dec 2026 to the Design Freeze Narrative's transition line, Flow 1 beats; "wealth plan" is out as an umbrella name): "When you need your money decides where it goes" · previously "Next, a wealth plan built around when you need the money" · nothing else; no button, no body, footer legal line only. A thin bar under the content fills over 2 seconds, the content fades and the widget opens. Nothing to tap: a tap anywhere does nothing (an accidental tap must not skip the fade). Second board on the same design link.
  - Previous (2026-12-16, same day): eyebrow "PAN DETAILS CONFIRMED" · heading "Thanks, {first name}. Let's start with what your money is for." · body "One question decides the plan we build with you: when do you want the money? Soon, in 1 to 3 years, or in 3 years and more. You'll see what the same sum became in the past, with its worst 12 months, before you choose." · primary "Build my wealth plan · about 3 min" · secondary "Explore funds first" · fine print "Nothing is invested until you confirm a plan, verify your identity and pay. You can change the horizon any time."
  - Error state: no internet on load → SCR-005 ("keeps your place"); the confirmed PAN details are kept.
  - Help answers for this screen (HELP-plan-first):
    - "Why ask when I want the money first?" — "Your horizon decides which basket fits: money you need soon sits in steadier funds, money you can leave longer can carry more equity. Choosing first means your plan is saved and waiting while you verify your identity."
    - "What did you do with my PAN?" — "We checked it against the Income Tax records. It's stored securely and used only for your KYC and your investments."
    - "Is anything invested yet?" — "No. Nothing moves until you confirm a plan, verify your identity and pay."
    - then "Request a callback"
- Four-part message (compressed to two parts for a 1-second screen): what happened, "Your PAN details are in"; what next, "tell us when you want the money and we'll build your plan".
- Neighbours changed (Draft until the generators and Figma follow):
  - SCR-018 PAN confirm: keep "Verify your PAN details" and "Confirm". The consent sentence stays its own line, with only the brand mark corrected: "By proceeding, you allow FundsIndia | One to verify your KYC record." [COMPLIANCE: a consent sentence; any wording change needs clearing]. A separate helper under the fields: "Next: what your money is for. KYC comes after, saved as you go."
  - HOME-S0 widget on arrival: in view; no horizon card preselected, so "When do you want the money?" is a real question (the Figma frame preselects "in 1 Year").
  - HOME-V: if the three value-prop screens stay in the run, their position relative to this screen is Open 1; the "Get started · about 10 min" button on V3 is then the first place the KYC time appears.
- Review notes on the landing widget (Figma node 18065-25261, for the S0 owner, not this pack): "Insta fund" is a held word (instant redemption is out of V1; the settled line is "Money back in 2 days"); percent sits above rupees, the rule is rupees first; the outcome figures carry no as-of date and no worst 12 months (SD-27) and the footnote "*above numbers are based on past returns" should be the settled "What ₹… became in the Regular plan, as of {date}. Past results, not a promise of future returns" [COMPLIANCE]; "Penalty-free exit" is a fact to confirm for the Safety Net basket, "no exit load" is the plainer form; "Wealth Buider" is a typo; "FundsIndia ONE" on SCR-018 should be the settled "FundsIndia | One".
- Checks: one job (hand over to the widget); one primary action; same words for every PAN outcome; no status claim, no time-to-verify claim; first name, "your money"; KYC glossed as "verify your identity"; no figures, so no as-of date needed here; secondary is a clean exit to Explore; Help in the header. · Compliance: none on this screen; the SCR-018 consent sentence in the neighbours is flagged. "Which basket fits", not "we'd suggest".
- Open: (1) where the three V screens sit, before this screen, after it, or dropped; (2) whether the horizon should instead be chosen here and land preselected (asks the question twice, so not written); (3) the eyebrow: "PAN DETAILS CONFIRMED" reports the user's own action, not a check result; drop it if even that reads as a status.

### HOME-S0 · New user · first homepage
- Surface: in-app homepage · State: S0 (logged in, no plan, KYC incomplete)
- Before: HOME-T (Draft; previously HOME-V or SCR-018 directly) · After: plan saved → KYC flow (SCR-017) → HOME-S1; deferred deep link from an ad presets horizon and amount
- Status: Written · Source: docs/50 (build_homepage_hifi.py)
- Copy:
  - Greeting: "Hi, Priya!"
  - Invest widget (revised 2026-12-22 by FiCopy for product: the Figma widget copied as is, the user's instruction in chat, on every frame as the widget reference; "Wealth Buider" spelt Builder): heading "Let’s get you started" · "How much do you want to invest?" · "Monthly SIP / One-time" · "₹20,000 /monthly" · "When do you want the money?" · "in 1 Year · Safety Net · ₹2.49L* · +7.3% in 1Y" · "1–3 Years · Goal Builder · ₹4.32L* · +8.9% in 3Y" (selected: "↳ For a car, wedding, or home down payment. ✦ Grows Steadily ✦ Smaller market dips") · "3+ Years · Wealth Builder · ₹24.9L* · +12.9% in 10Y" · footnote "*above numbers are based on past returns" · "Show my Plan" · "Not sure which one fits? Get expert guidance ›" [COMPLIANCE: footnote without as-of date or worst 12 months, SD-27 and CoC 4(g); figures are the design's examples] · Departures from the 21 Dec freeze-narrative form are listed in doc 50's ledger row X-4 (heading back; "want" not "need"; ₹20,000 not ₹10,000; "Get expert guidance" instead of the Help-box line)
  - Previous (2026-12-21, from the Design Freeze Narrative): no "Wealth Plan" heading, locked 18 Dec; two questions with amount first, proposed 21 Dec; defaults SIP · ₹10,000 · 1–3 Years · Balanced, locked; CTA "Show my plan", 18 Dec): "How much do you want to invest?" · "Monthly SIP / One-time" · "₹10,000 /month" · "When do you need the money?" (the big line) · "in 1 Year · Safety Net · ₹1,24,400 · +7.3% · last 1 yr" · "1–3 Years · Goal Builder · ₹4,12,000 · +8.9% · last 3 yrs" (selected: "For a planned expense: a trip, a car, a down payment. ✦ Money back in 2 days ✦ Worst 12 months: ₹1,16,400 for ₹1,20,000 in") · "3+ Years · Wealth Builder · ₹8,30,000 · +12.9% · last 5 yrs" · footnote "All figures here come from past performance, as of 12 Dec 2026. The past is no promise of future returns" (user's comments on doc 50, 21 Dec: all figures are past performance, said simply, on every stage, without the "what ₹X became" clause; was "What ₹10,000 a month in the Regular plan became… Past results, not a promise of future returns") · "Show my plan" · "Not sure which plan to pick? Talk to your expert ›" (user, 21 Dec 2026: conversational; opens the Help box SCR-133 with three options, FAQs · Email us at help@fundsindia.com · Request a callback from your expert; was "Talk to your expert ›") [COMPLIANCE: "expert"; Safety Net tags "Money back in 1 working day" · "No exit charge after 7 days" replace the held "Insta fund"; figures are examples]
  - Previous (2026-12-15): "BUILD YOUR WEALTH PLAN" · "₹20,000 /monthly" · "When do you want the money?" · ₹2,00,000-once figures · "Show my wealth plan" · "Not sure which one fits? Get expert guidance ›"
  - Trust row (22 Dec 2026, the Figma strip as is): "Withdraw Anytime · SEBI Registered · Trusted by 20L+ users" [COMPLIANCE: 20L+ users against the footer's 2L+ investors; one figure to stand] · previously (21 Dec, freeze narrative) "SEBI Registered · Withdraw Anytime · Your own expert"
  - Import card (21 Dec 2026, readiness not tracking, freeze narrative Flow 4): "Is your money set up for what's coming?" · "Bring in the funds you hold elsewhere. In about 2 minutes we check whether they're ready for the next 3 years" · "All your funds and today's value, in one place" · "Overlap, missing nominees and risk, flagged for you" · "Import my funds" · "CAMS + KFintech via MFCentral · OTP consent · read-only" · previously "Already invest elsewhere? Bring every fund you hold into one view, in about 2 minutes"
  - Beyond your plan (21 Dec 2026, thematic recommendations, no View all, freeze narrative Flow 4): "Beyond your plan — Save tax, park idle cash, keep 1–3 year money steady. Picked by FundsIndia Research from 1,500+ funds." Groups: "Park your idle cash — Liquid and ultra-short funds; money back in a day" · "Save tax — ELSS, 3-year lock-in, under Section 80C" · "Steady for 1–3 years — Low ups and downs, money back in 2 days" (fund names and "3Y CAGR" figures are placeholders) · previously "Picked by FundsIndia Research" with "Start small" and "Long-term growth"
  - Expert card, drawn as a business card (user's comment on doc 50, 21 Dec 2026, on the freeze narrative's Flow 4 module: logo callout, name, phone, contact-us email, experience, languages; WhatsApp held; "Not now" removed on the user's second comment the same day, since the card asks nothing and needs no decline): logo: the One app icon in place of the photo (user's comment, 21 Dec; from the Figma Logos page, node 15610-302396); no wordmark and no "Your expert" badge (user's next comment the same day: the card leads with the person; the wordmark header and badge were on it for a few minutes) · "Ananya Rao" · "Your dedicated expert" · Previous (2026-12-22): "Your dedicated expert, by name" ("by name" dropped by the user, 23 Dec 2026) · rows "{RM mobile, e.g. +91 98400 12345}" · "help@fundsindia.com" · "9 yrs of experience · SEBI-registered distributor" · "Speaks English, Hindi and Tamil" · assurance line (set by the user, comment on the phone prototype page, 23 Dec 2026; the user wrote "No Sales Calls", sentence case per the voice rules): "No sales calls. We call only per your need." · Previous (2026-12-23, the FiCopy draft, kept as alternate 5): "No sales calls, ever. Ananya calls back within 4 business hours when you ask, and checks your choices before you commit." · Previous (2026-12-21, the freeze narrative's line as the user quoted it, kept as alternate 1): "Calls only when you ask. No sales calls. Checks your choices before you commit." · alternates offered: 2 "Here to check, not to sell. Ananya looks over your choices before you commit, and calls back within 4 business hours when you ask." (no absolute claim, for Compliance) · 3 "You decide when to talk. Ananya checks your choices before you commit, and calls when it matters, never to sell." · 4 three tick rows "No sales calls, ever" · "Calls back within 4 business hours" · "Checks your choices before you commit" (a design change, not applied) · [COMPLIANCE: "no sales calls, ever" is an absolute promise about a hunting RM at a commission-earning distributor; the RM desk to confirm it is kept] · "Request a call" · "Your money goes to the fund house, never to Ananya or to us." [COMPLIANCE: "expert", SD-31] · Conflict open again 2026-12-23 (the user's line has "only"): "we call only per your need" against "calls when it matters" (Why card) and the proactive S9 call, unless a sharp fall counts as a need; also open: "dedicated" against the hunting-to-farming handover after 30 days · previously "Your RM" · "Unbiased advice, suited to your goals" · "Stays with you throughout your investment journey" · "Talk to Ananya"
  - Explore (21 Dec 2026, horizon first, after Tools): "Explore mutual funds · View all" · "Funds that hold a stock" · "Under 1 year · Liquid · ultra short · money market" · "1–3 years · Short duration · corporate bond · equity savings" · "3+ years · Large cap · flexi cap · balanced advantage" · "Save tax · ELSS · 3-yr lock-in" · "Mid cap · 7+ yrs" · "Small cap · 7+ yrs"
  - Risk profile (third fold or below; inline questionnaire in a bottom drawer, freeze narrative Flow 4; assigned to the user 21 Dec): section heading "What kind of investor are you, {first name}?" (Draft, user's comment on doc 50, 21 Dec: more personal; alternatives offered: "How do you feel about risk, {first name}?" · "Make this plan yours, {first name}" · "{first name}, five questions about you"; was "Find your risk profile") · card title "Find your risk profile · 1 of 5" · "Your PAN starts you at Balanced. Five quick questions make it yours." · after a change: "Your answers moved you to Conservative, so your Goal Builder now holds more debt." (Draft) · Q1 and answers (see glossary) · "Next" · "View and update your risk profile under Profile › Risk profile."
  - Tools: "Compare funds · Plan by horizon · Tax statement"
  - Why: "Why FundsIndia One?" · "Research you can trust — Every fund is checked by our in-house research team." · "A person to call — Your expert checks your choices and calls when it matters." · "Your money, your name — Units sit with the registrar in your name, never with us." · "Don't invest blindly. Invest with full potential on FundsIndia | One"
  - Footer (21 Dec 2026; legal block added the same day on the user's comment, so the numbers read as details rather than a footnote): "17+ years of track record · ₹35,000 Cr+ managed · 2L+ investors" · legal block "FundsIndia | One is by Wealth India Financial Services Pvt. Ltd." · "AMFI-registered Mutual Fund Distributor · ARN-69583" · "SEBI Registration No. INZ000241638" · "Mutual fund investments are subject to market risks. Read all scheme related documents carefully." · previously one line "Made with care · AMFI-registered distributor · ARN-69583 · SEBI Reg. INZ000241638" · tabs "Home · Explore · Portfolio · Profile" · previously "₹30,000+ Cr managed · A personal RM to guide you"
- Four-part message (journey map): "₹2 lakh kept for 12 months in the under-1-year basket became ₹2,13,600 over the past year (as of 12 Dec); a 6.5% FD would have given ₹2,13,000. Past results, not a promise: its worst 12 months in five years ended at ₹1,99,800. It holds short-duration debt funds, with money back in 1 to 2 working days. Start your plan in about 3 minutes, or keep looking." [COMPLIANCE: form of past results]

### HOME-S0x · Existing FundsIndia investor, blocked
- Surface: in-app, hero only · State: S0x · Before: SCR-009 mobile OTP (legacy lookup) · After: the FundsIndia app, or HELP-callback
- Status: Reviewed (heading and body set by product on 2026-12-16, two comments on docs/50; carried into docs/50 v32 and docs/49 the same day). CTA wording still Draft, see Open
- Screen design: `claude.ai/artifact/QoXvDMcXQ7yf76NFQoho9Y`, third board (16 Dec 2026)
- Emotion: surprised, a flicker of worry ("where's my money?") → nothing is lost, I know where to go · Register: Cautious
- Copy:
  - Heading: "Welcome, {first name}" (product wrote "welcome Priya"; the comma is house style for a greeting with a name)
  - Body: "Everything you've invested is right where it was, in the FundsIndia app. Pick up where you left off."
  - Primary: "Go to FundsIndia" · Secondary: "Have questions? Request a callback" → HELP-callback
  - Footer legal line. Nothing else on the screen.
  - Previous (2026-12-15, docs/50): "Good to see you again, Priya" · "You already have an account with FundsIndia, and we value having you with us. Your investments are safe and secure, and you can see and manage them any time in the FundsIndia app."
  - Previous heading proposed by FiCopy (2026-12-16, not taken): "You're already with us, {first name}"
- Rule: no fund count, no dates (the new app cannot see the legacy book). No browsing, no baskets. "Safe" dropped from the body (held word; "right where it was" says the same without the promise).
- Neighbours: docs/50 (`tools/notes/build_homepage_hifi.py`, frame s0x), docs/49 (`build_homepage_by_state.py`) and copy/05 carry this text.
- Open: FiCopy's CTA wording, "Open the FundsIndia app" (opens the app, or the store listing if it isn't installed) and "Questions? Request a callback", is not yet decided; docs/50 keeps "Go to FundsIndia" · "Have questions? Request a callback" until product picks.

### HOME-S1 · Plan saved, KYC incomplete · the resume widget
- Surface: in-app homepage, first fold · State: S1 · Before: plan saved from HOME-S0 ("Save & complete KYC" on the plan screen); any KYC step; KRA hold (MSG-OC2.6) · After: SCR-017.. KYC flow; HOME-S2 on KYC complete; plan screen (Review); HOME-S0 (Cancel plan, or after 30 days)
- Status: Draft · Revised 2026-12-21 by FiCopy for product, from the Design Freeze Narrative Flow 3 (resume widget owns the first fold; tracker; CTA names the next step; Review not Edit; Cancel plan LOCKED; retires after 30 days LOCKED). Previously Written from docs/50 (below).
- Copy, three states of one widget:
  - Part-done: headline "Priya's Goal Builder is saved. Two steps to go." · tracker "Plan created ✓ · Complete your KYC (now) — About 6 minutes left, saved as you go. · Make first investment" · progress "40% done" · plan row "Priya's Goal Builder · Balanced — ₹10,000 a month · 1–3 years" · "Review" · "Cancel plan" · primary "Continue KYC" · link "Stuck? Talk to your expert"
  - Under review (no CTA; decision for the user's open item, 21 Dec: no button rather than a greyed one): headline "Priya's Goal Builder is saved. Your KYC is being checked." · step line "The KRA is verifying your details, usually within 2 working days. We'll tell you the moment it's done. Nothing to do." · link "Questions? Talk to your expert"
  - On hold or rejected (the screen product asked for on 17 Dec): headline "Your KYC needs one fix" · step line "{plain reason, e.g. Your PAN name has a middle initial your Aadhaar doesn't}. Redo the Aadhaar step, about 3 minutes, or we'll call you." · primary "Redo KYC" · link "Talk to your expert"
  - Cancel plan confirmation (Draft for the user's open item): "Cancel this plan? Nothing is invested yet, and you can start again any time." · "Cancel plan" · "Keep it". No reason asked, no guilt line.
  - Below the widget in every state: the homepage import card (same card, prominent), trust row, Learn.
  - Previous (2026-12-15): "A few steps away from investing" · "About 10 minutes, saved as you go. Your plan is ready and waits for you." · plan box "Your plan · ₹2,00,000 · one-time · 1–3 Years · Goal Builder · Money back by Dec 2027 · Edit …" · "Complete KYC"
- Four-part message: "Your KYC is 2 steps from done and Priya's Goal Builder is saved: ₹10,000 a month for 1–3 years. About 6 more minutes, then you can invest. The KRA needs your bank confirmed and your signature before it confirms you. Finish now, or we'll remind you once tomorrow."
- Rules: validated KYC says "a few minutes"; one reminder (MSG-OC2.1), never a sequence; the widget retires after 30 days and the horizon picker returns; "expert" [COMPLIANCE: SD-31].

### HOME-S2 · KYC complete, not invested · one step left
- Surface: in-app homepage, first fold (the resume widget, payment step active) · State: S2 · Before: MSG-OC3.2 ready to invest; HOME-S1 · After: SCR-094 cart / SCR-096 payment; HOME-S3; RM callback (HELP-callback)
- Status: Draft · Revised 2026-12-21 by FiCopy for product (freeze narrative Flow 3: CTA "Invest ₹X now"; Flow 2 prompt on the KYC-verified moment, assigned to the user). Previously Written from docs/50 (below).
- Copy: headline "You're verified. One step left." · tracker "Plan created ✓ · Complete your KYC ✓ · Make first investment (now) — Pay by UPI or net banking; units at today's NAV if paid before 2 pm." · plan row as S1 · primary "Invest ₹10,000 now" · link "Want a second look? Talk to your expert" · below: import card, trust row, "Check my choice" expert card, Explore
  - KYC-verified moment (Draft for the user's open item): on the plan screen for a validated PAN, before Invest now: "You're already verified. Investing takes about a minute." · KYC step headline for them: "You're already verified" with FATCA and bank on one pre-filled confirm screen, one tap.
  - Previous (2026-12-15): "You're verified. Complete your payment to start." · steps "KYC verified ✓ · Account ready ✓ · Payment" · "Your plan is saved: ₹2,00,000 once, money back by Dec 2027. Pay by UPI or net banking; units at today's NAV if paid before 2 pm." · "Complete payment" · "Check my choice first"
- Four-part message: "You're verified (12 Dec) and Priya's Goal Builder is ready: ₹10,000 a month for 1–3 years. The same monthly sum in this basket became ₹4,12,000 over the past 3 years; its worst 12 months turned ₹1,20,000 into ₹1,16,400. It holds short-duration debt funds chosen for small falls. Invest now, or ask us to check your choice first."
- Rules: no invest-now widget again; no strategy baskets; cut-off time "2 pm" is a placeholder for the BSE cut-off.

### HOME-S3 · First order in flight
- Surface: in-app homepage · State: S3 · Before: SCR-098 payment success · After: MSG-OC4.2 welcome on allotment; HOME-S4
- Status: Written · Source: docs/50
- Copy: "₹2,00,000 reached the fund house on 12 Dec" · ladder "Paid ✓ · With the fund house · Units · Tue 16 Dec" · "Units at the 12 Dec NAV show in your account by Tuesday, 16 Dec. Nothing to do." · "View order" · plan card "Your plan · 1–3 years — ₹2,00,000 invested, once. Units show once allotted. Your first plan. Ananya, your RM, will call before Friday." · Where your money goes · Learn "Reading your portfolio · explainer" · "Why a monthly SIP · 4 cards"
- Four-part message: "₹2,00,000 reached the fund house on 12 Dec. Units at the 12 Dec NAV show in your account by Tuesday, 16 Dec. The fund house allots once the exchange confirms your payment. Nothing to do."
- Rules: nothing called done before allotment; each step dated; push and SMS at each step deep-link to the ladder (transaction PRD).

### HOME-S4 · Invested, first plan running (P1)
- Surface: in-app homepage · State: S4 · Before: HOME-S3, MSG-OC4.2 · After: HOME-S5 (import), HOME-S6, HOME-S7, HOME-S9, HOME-S10
- Status: Written · Source: docs/50 (next-horizon block revised 2026-12-17 by product's comment on docs/50)
- Copy: plan card "Your plan · 3+ years — ₹30,000 invested · next SIP ₹15,000 on 5 Apr — Up ₹2,100 since you started in January · as of 5 Mar — Second SIP done. Both instalments bought units at lower prices than your first. Nothing to do. — View portfolio" · RM card "Your RM · Ananya Rao · Checks your choices · Reviews with you twice a year · Handles changes to your account · Request a call" · import card "See all your funds in one place — Performance, overlap and risk across everything you hold, in 2 minutes" + two benefits + "Import" · horizons widget (the S0 tenure widget, same rows and past results, with a status on each row): eyebrow "YOUR HORIZONS" · "₹10,000 /monthly" · "Your 3+ years plan is running. The next horizon is open when you are." · rows "in 1 Year · Safety Net · Open" · "1–3 Years · Goal Builder · Open · suggested next" (pre-selected) · "3+ Years · Wealth Builder · Running · ₹30,000 since Jan" (ticked) · fine print as S0 [COMPLIANCE: form of past results] · "Plan the next horizon" · "Check it with Ananya first ›" · Learn "Reading your portfolio" · "When markets fall · 2-min read" · "Tax on funds · 3-min read"
  - Previous (2026-12-15, docs/50): "Plan the next horizon — Your first plan is running. The next horizon is open when you are." with two bundle cards (All Weather, Wealth Builder; 3Y returns placeholders). Replaced because bundle cards were a second idiom beside the tenure widget; one widget everywhere (product, 17 Dec 2026).
- Four-part message: "Second SIP done: ₹15,000 added to your plan. Up ₹2,100 since you started in January (as of 5 Mar). Both instalments bought units at lower prices than your first. Nothing to do; Ananya, your RM, will call before Friday."
- Rules: never today's change as the hero; one next-horizon card a month at most; one job per visit.

### HOME-S5 · Imported, outside funds in
- Surface: in-app homepage · State: S5 · Before: SCR-124/125 import result · After: review with RM; SCR-125 mobile fix (SRN); bundles
- Status: Written · Source: docs/50
- Copy: "Everything you hold · 3 things to check" · "₹6,40,000 · as of 5 Mar · 2 folios missing: they hold an old mobile number" · rows "FundsIndia | One ₹2,30,000 · Imported · CAMS, KFintech ₹4,10,000 · Direct plans, kept as Direct ₹1,20,000" · "View portfolio" · "Things to check": "Two funds hold the same 30 stocks — ₹1.8 lakh doing one job · review or move" · "One folio has no nominee — The registrar's record governs · how to fix" · "2 folios missing — Old mobile number · fix in 2 minutes, tracked by SRN" · "Each one ends in a step: review with your RM, move it, fix it, or dismiss." · "Review the 3 things" · RM "Ananya sees the same portfolio, view only. The review is on the calendar twice a year. · Review with Ananya" · plan card "Up ₹13,000 since you started · as of 5 Mar" · "Move into a bundle — Each move shows exit load and tax in rupees before you confirm"
- Four-part message: "All 7 of your funds are in: ₹6.4 lakh as of 5 Mar. Two folios are missing because they hold an old mobile number. Two funds hold the same 30 stocks, so ₹1.8 lakh is doing one job. Both are large-cap funds tracking the same index. Review with Ananya, or fix the mobile number in 2 minutes."
- Rules: a partial import is its own outcome, never an error; Direct stays Direct; the badge counts open actions, never promotions.

### HOME-S6 · Multi-horizon, second plan
- Surface: in-app homepage · State: S6 · Before: HOME-S4/S5 · After: invest-now preset → SCR-096 payment (KYC done); HOME-S10
- Status: Written · Source: docs/50
- Copy: import card (S4 wording) · horizon ladder, heading **"Pick your next plan"**, subline **"Tailored to your timeline and risk comfort"** (set by product 2026-12-29, chat, Approved; the user's idea: one horizon is running, the other two are open plans to try. FiCopy offered "One horizon running. Two to plan." / "Safety Net is running. Two horizons are open to try." and plain forms of the user's line, and flagged, once, that "tailored to your risk comfort" runs ahead of the investor-type questions when they are still unanswered on the same page, and that "strategy", "tailored", "timeline" are off the voice list; product kept the line [COMPLIANCE: the risk-fit claim against the Risk Profile note, until the questionnaire or the KYC-based tag is in place]. Previous (2026-12-15 to 2026-12-28): "Your horizons", no subline) · rungs: "Under 1 year · Safety Net — ₹2,13,000 invested — Running" (the "money back by Dec 2027" date removed on the user's comment on docs/50, 29 Dec; the plan card below still carries it) · "1–3 years · Goal Builder — Nothing here yet · ₹3 lakh FD sits outside — Past 3 years: ₹1,00,000 became ₹1,40,000 · +40%* — Open" · "3+ years · Wealth Builder — After the 1–3 years plan — Past 5 years: ₹1,00,000 became ₹2,01,000 · +101%* — Later" · footnote "*Past returns to 30 Nov 2026, not a forecast. Worst 3-year stretch: +9% (Goal Builder); worst 5-year stretch: +31% (Wealth Builder)." (the return amount and % on the two open rungs added on the user's comment on docs/50, 29 Dec; the figures, the as-of date and the worst stretches are examples until the research team supplies the plan's numbers [COMPLIANCE: past-performance form, as for the first-time widget, X-4; CoC 4(g) if any figure reads as a forecast]) · "Plan the next horizon" (opens the invest-now widget preset to the open rung) · plan card "Your plan · 1–3 years — ₹2,13,000 today · money back by Dec 2027 — Taken care of. Nothing to do." · RM "Check my choice — Ananya sees the ladder and the gap. · Request a call"
  - Previous (2026-12-17, docs/50): a second invest-now widget on the page, eyebrow "PLAN YOUR NEXT HORIZON" … "See my plan" · "Check it with Ananya first ›". Removed because it repeated the horizon ladder; the ladder's "Plan the next horizon" button is the one entry (product, 21 Dec 2026).
- Four-part message: "Your first plan is funded: ₹2.1 lakh, ready for Dec 2027. Your 3+ years horizon has nothing in it yet; a ₹3 lakh FD sits beside it. Money for 3 or more years can carry more equity than the trip could. Plan it in about 3 minutes, or leave it for now."
- Rules: a rung opens only after the one below is funded or consciously skipped; risk re-scored from KYC without re-asking.

### HOME-S7 · Instalment failed, mandate lapsed
- Surface: in-app homepage · State: S7 · Before: SIP debit failure (transaction PRD message); MSG-mandate-expiry · After: SCR-110 pay now / skip; SCR-104r renew mandate (mandate variant); RM call on a second failure
- Status: Written · Source: docs/50 · Mandate variant expanded 2026-12-16 by copy agent (set-up test), see HOME-S7m
- Copy: "This month's ₹15,000 SIP didn't go through" · "On 5 Mar. Your plan hasn't changed; it is one instalment behind. The bank reported insufficient balance and may charge a bounce fee." · "Pay it now" · "Skip this month" · plan card "₹30,000 invested · one instalment behind · Up ₹2,100 since you started · as of 5 Mar" · RM "Talk to Ananya — Reduce the SIP instead of stopping · Nothing changes unless you say so · Request a call" · Learn "Why a monthly SIP" · "Is my money safe?"
- Mandate variant: the full card is HOME-S7m. Its heading and first line keep the settled string: "Your bank mandate expires on {expiry date}. Renew it before then to keep your SIP running."
  - Previous (2026-12-16, docs/50): "Your bank mandate expires on 5 Apr. Renew it before then to keep your SIP running."
- Rules: no blame; never "Stop" as the second option; a pause before a stop.

### HOME-S7m · Mandate expiring · S7 (mandate variant of the fix card)
- Surface: in-app card, hero of HOME-S7 · State: S7 · Scenario: H2 (mandate expired, warn before the next SIP date); C8 (the limit line)
- Before: MSG-mandate-expiry (push, SMS, email deep-link here); HOME-S4 / HOME-S10 plan card · After: SCR-104r renew; "Not now" stays here; HELP-callback via the S7 RM card
- Status: Draft · Added: 2026-12-16 by copy agent (set-up test)
- Emotion: unaware, then mildly worried about charges → fixed, no harm done · Register: Committed (routine), with tenet 6 making the date a real deadline · Mindset most often here: busy accumulator ("look after this so I don't have to think about it")
- Assumptions: the system knows {expiry date}, {next SIP date}, {amount}, {horizon} and the bank; the card shows while expiry is before the next debit and the mandate is not yet renewed; once the new mandate is active the investor leaves S7. An expired mandate means the bank is never asked for the money, so no bounce fee applies (to confirm in the transaction PRD).
- Copy:
  - Tag: "Needs a fix · by {expiry date}"
  - Heading: "Your bank mandate expires on {expiry date}"
  - Body: "Renew it before then to keep your SIP running. Your next instalment, ₹{amount} on {next SIP date}, needs it. If it lapses, that instalment is skipped, not charged, and your money stays invested."
  - Primary: "Renew mandate · about 2 min" · Secondary: "Not now"
  - Helper under the actions: "We'll remind you once, 3 days before {expiry date}."
  - Plan card line (replaces "one instalment behind"): "₹{invested} invested · next SIP ₹{amount} on {next SIP date} · mandate expires {expiry date} — Up ₹{gain} since you started · as of {date}"
  - RM card: unchanged S7 strings ("Reduce the SIP instead of stopping · Nothing changes unless you say so · Request a call")
  - Pending state of the same card (after SCR-105, before the bank confirms): "Your new mandate is with {bank name} — Approved on {date}. Your bank confirms it within {activation time}. Nothing to do."
- Four-part message: "Your bank mandate expires on {expiry date}. Your ₹{amount} SIP due on {next SIP date} needs it; without it, that instalment is skipped, not charged, and your money stays invested. A mandate runs for a fixed period and ends on its own. Renew it in about 2 minutes, or not now."
- Checks: date exact; rupees first; "mandate" glossed as autopay on the screen it opens (SCR-104r), not here (heading reuses the settled string); no countdown, no guilt; secondary is "Not now", never "Stop"; one job on the page. · Compliance: none on the card.
- Open: whether "renew before {expiry date}" is early enough when the bank takes {activation time} to confirm an eNACH mandate; if not, the system should show a renew-by date earlier than the expiry date and the heading reads "Renew your bank mandate by {renew by}".

### HOME-S8 · Needs money now · the one information screen
- Surface: in-app, information screen reached from the portfolio or plan card (not a homepage) · State: S8 · Before: SCR-112/113 redeem · After: SCR-115 step-up verification → SCR-116; or Talk to Ananya
- Status: Written · Source: docs/50
- Copy: "Withdraw ₹1,00,000" · "Choose where it comes from. The cost and the date are shown before you confirm." · "Safety Net pot · under 1 year — ₹2,14,600 available · past exit-load period — ₹0 exit load · ≈₹600 tax — In your bank by Wed, 18 Mar" · "Wealth Builder plan · 3+ years — ₹32,100 invested — ₹1,400 exit load · ≈₹300 tax — Locks in a ₹900 loss" · "Taking it from the Safety Net pot keeps your SIP running." · "Confirm ₹1,00,000 from the Safety Net pot" · "Talk to Ananya first ›" · Where your money goes
- Four-part message: "₹1 lakh from your Safety Net pot reaches your bank by Wednesday, 18 Mar. It costs ₹0 exit load and about ₹600 in tax; taking it from the Wealth Builder plan instead would cost ₹1,400. The pot's units are past their exit-load period. Confirm, or talk to Ananya first."
- Rules: exactly one information screen, then no friction. [COMPLIANCE: tax figures]

### HOME-S9 · Market fell, first real drop
- Surface: in-app homepage, Information & announcements · State: S9 · Before: a market fall (push: market-fall card) · After: "See why" past falls; SCR-112 redeem via HOME-S8; RM call
- Status: Written · Source: docs/50 v30
- Copy: section "Information & announcements — What happened, and why. Nothing here needs an action." · card "Markets fell this month · Update" · "−8% market · −3.4% yours · 21 Mar · −₹11,000 on ₹3.2 lakh" · "Two-thirds of your money is in debt funds for the trip, which did not fall. Your SIP bought 6% more units this month." · "Nothing to do. Ananya will call if that changes." · "See why · Past falls and recoveries" · plan card "Up ₹1,400 since you started in January · as of 21 Mar" · RM "Calls first-time-drop and high-risk investors this week · One screen, then no friction, if you still want to withdraw · Talk to Ananya" · Learn "When markets fall · 2-min read"
- Four-part message: "Markets fell 8% this month; your portfolio fell 3.4% as of 21 Mar, which is ₹11,000 on ₹3.2 lakh. Two-thirds of your money is in debt funds for the trip, which did not fall, and your SIP bought 6% more units this month. Nothing to do; Ananya will call if that changes."
- Rules: words fell, rose, recovered; past falls as history, never prediction; rupees first; never a red number alone.

### HOME-S10 · Settled, nothing new
- Surface: in-app homepage · State: S10 · Before: HOME-S4/S6 · After: monthly story (MSG-monthly, email + in-app); step-up (SCR-102 variant)
- Status: Written · Source: docs/50 v30
- Copy: plan card "₹90,000 invested · next SIP ₹15,000 on 5 Apr — Up ₹4,800 since you started in January · as of 31 Mar — View portfolio" · "Information & announcements" · card "Your March story · Monthly — Markets · you: +1.8% · +2.1% — What we reviewed: 1 fund after a manager change: hold — Your RM: No call needed this month — To do: Nothing — Read the full story" · "Grow your plan — Step up your SIP by 10% a year; you can turn it off any time. — Add a step-up" · Learn "The week in markets · weekly" · "Tax on funds"
- Monthly story (journey map): "March: markets rose 1.8%, your portfolio rose 2.1%. Next SIP on 5 Apr. We reviewed one of your funds after a manager change: hold. Nothing to do."
- Rules: step-up offered once from month 6; the RM review card (next review date, a question to bring) is post-MVP; otherwise silence.

### HOME-S11 · Lapsed, SIPs stopped
- Surface: in-app homepage · State: S11 · Before: SCR-111 cancel SIP, or a pause · After: restart (SCR-102); one goal-linked message a quarter (MSG-quarterly)
- Status: Written · Source: docs/50
- Copy: "Your SIP has been paused since June" · "The ₹1,40,000 in your plan is still invested. Restart at any amount, even ₹500 a month." · "Restart at any amount" · "Nothing to do for now" · plan card "₹1,40,000 invested · paused since June — Up ₹9,200 since you started · as of 30 Sep" · RM "No questions asked · Reduce, or restart on a different date · Talk to Ananya"
- Four-part message: "Your plan has been paused since June; the ₹1.4 lakh in it is still invested. Restart at any amount, even ₹500 a month. Restart, or nothing to do."
- Rules: no guilt; reason optional.

### HOME-S12 · Exited, zero balance
- Surface: in-app homepage · State: S12 · Before: SCR-116 redemption placed · After: statements; optional reason; a restart begins at KYC complete
- Status: Written · Source: docs/50
- Copy: "Done. ₹2,13,000 reaches your bank by Friday, 20 Mar." · ladder "Redeemed ✓ · With the registrar · In your bank · Fri 20 Mar" · "Exit load ₹0; about ₹900 of tax to declare, in your capital-gains statement. The units were held over a year. Nothing to do." · "Download statements" · "Tell us why (optional)" · Where your money goes · "WHENEVER YOU'RE READY · YOUR NEXT PLAN" invest-now · "Start again, any time"
- Rules: reason after confirmation, optional; value-first content twice a year at most. [COMPLIANCE: tax line]

### HOME-PM1 · Post-MVP · Goal-based cards — named goal, % funded, progress bar. Not on MVP screens (15 Dec 2026). Copy kept in docs/50 post-MVP section.
### HOME-PM2 · Post-MVP · RM review card (S10) — "Next review: September · Ask her: should the step-up rise with my raise?" Not on MVP screens.

### HOME-H1..H4 · The homepage structure: four user states × twelve modules (docs/50 v34, 17 Dec 2026)
- Surface: in-app homepage · States: H1 not invested · not imported (S0, S1, S2, S12) · H2 invested · not imported (S3, S4, S6, S7, S9, S10, S11) · H3 not invested · imported (S5) · H4 invested · imported (S4+S5, S6 once imported)
- Status: Draft · Added: 2026-12-17 by FiCopy for product (product's comment on docs/50: four user states, twelve unit modules, shown per state and by the internal conditions KYC, order, portfolio check)
- Modules (number · where it shows): 1 tenure widget (every state; Running/Open per horizon once a plan runs) · 2 import (until the first import) · 3 Know your RM (every state) · 4 recommended funds, three groups (every state) · 5 explore, funds by stock name first (every state) · 6 risk profile, 5 questions, result inline (until answered; full card before the first investment, one line after) · 7 tools · 8 Why FundsIndia One? (before the first investment) · 9 trust row before the first investment, ARN and SEBI footer always · 10 order status (only while in flight, plus two days; inside the action stack, not a section of its own, user 21 Dec) · 11a portfolio performance unit (leads H2–H4: amount, gain in rupees, lifetime return in brackets, nothing else) · 11b action stack, to-dos and orders in one (after it, by priority and urgency: failed payment first, then the to-dos, then orders in flight by nearest units date, allotted last; on H1 under the widget when KYC is incomplete or a plan is unpaid) · 12 information (invested users only, H2 and H4, the second and last section after the action stack; when there is one; never an action; product, 17 Dec). Order on the invested pages (product, 17 Dec, cut to two sections 21 Dec): portfolio unit → one action stack (to-dos and order cards together) → information cards. Each of the two stacks is a card stack: fixed card height and width, a count in the header and a swipe when more than one card. Full matrix and positions in docs/50.
- New strings (the rest reuse HOME-S0, HOME-S4, HOME-S5):
  - Portfolio performance unit (11a; three figures only, product 17 Dec): "Your portfolio" / "Everything you hold" · "View portfolio" · "₹32,100" · "+₹2,100 (+7.0% lifetime)" · "as of 5 Apr · ₹30,000 invested since January"; H3 "₹4,10,000 · +₹38,000 (+10.2% lifetime) · as of 5 Mar · imported from CAMS and KFintech · gain from the folios' own records"; H4 "₹6,42,100 · +₹40,100 (+9.9% lifetime) · as of 5 Apr · FundsIndia | One and imported, together"
  - Things to do (11b, Key Actions; Draft, FiCopy for product, 22 Dec 2026, from the Key Actions column of the Design Freeze Narrative's "3 information groups" table on the user's comment on docs/50; no urgency tags, the title says what it is; rupees first, one job per card; "Things to do · 3 · swipe for all 3 ›" on H2, "· 2" on H4): "Your KYC needs one fix — {plain reason}. Redo the Aadhaar step, about 3 minutes. — Redo KYC ›" · "Your autopay limit is used up — This month's SIPs add up to ₹25,000; your mandate allows ₹20,000. Raise it once, about a minute. — Raise the limit ›" · "April SIP didn't go through — ₹15,000 on 5 Apr: insufficient balance. Check the balance or change how you pay. A third miss cancels the SIP. — Fix payment ›" · "Your account with BSE is paused — Orders can't go through until it's reopened. Ananya sorts it with you. — Talk to your expert ›" [never "UCC" to the investor] · "Make your risk profile yours — Your PAN set you at Balanced. Five quick questions, about a minute. — Start ›" · "Room to grow your SIP — Your mandate is set at ₹20,000. A higher limit means a step-up never bounces. Nothing to pay now. — Raise the limit ›" · "Add a nominee — About a minute. Without one, the money is harder for your family to claim. — Add nominee ›" · imported folio: "One folio has no nominee — The registrar's record governs, not the app's. Ananya can raise it with the fund house. — How to fix ›". A SIF limit breach is listed as future in the table and left out (SIF is out of the MVP). The fund-overlap card left the stack: it belongs to the portfolio review, which the narrative keeps apart from Key Actions.
    - Previous (2026-12-21, docs/50 v49; tagged Soon / When you can / Confirmed; one stack with the order cards): "Soon · Add a nominee — About a minute. The registrar asks for one on every folio. — Add now ›" · "When you can · Next SIP · 5 May — ₹15,000 from your HDFC account. Keep the balance ready. — Change the date ›" · "Urgent · Pay this month's SIP — ₹15,000 for 5 Apr didn't go through. Your plan is one instalment behind. — Pay now ›" · "Urgent · 2 folios missing — They hold an old mobile number. Fix in 2 minutes, tracked by SRN. — Fix now ›" · "Soon · One folio has no nominee — The registrar's record governs, not the app's. — How to fix ›" · "When you can · Two funds hold the same 30 stocks — ₹1.8 lakh doing one job. — Review or move ›"; H1 (KYC incomplete): "Complete KYC · about 10 minutes, saved as you go"
  - Order event cards (10; four key states; since 22 Dec, per the narrative's table, confirmed / allotted / allotment delayed are announcement cards with the state as their tag, newest first, and a failed payment is a Things-to-do card with no tag; "View all" past five). On H4 the failed instalment is one card, the order card: "Payment failed · April SIP · ₹15,000 — Didn't go through on 5 Apr: insufficient balance. Your plan is one instalment behind; the bank may charge a bounce fee. — Pay it now ›" (was two cards, an Urgent to-do and the order). The rest: "Confirmed · One-time · ₹50,000 — Paid 6 Apr after 2 pm. NAV of 7 Apr expected; units by Thu 9 Apr. — View order ›" · "Confirmed · This month's SIP · ₹15,000 — Paid 5 Apr. NAV of 5 Apr expected; units by Wed 8 Apr. — View order ›" · "Units allotted · March SIP · ₹15,000 — 412.5 units at the 5 Mar NAV of ₹36.36. In your portfolio now." · "Payment failed · April SIP · ₹15,000 — The bank reported insufficient balance on 5 Apr. No units bought; the bank may charge a bounce fee. — Pay it now ›" · "Allotment delayed · One-time · ₹50,000 — Paid 1 Apr. Units usually show in 2 days; the fund house is running late. Your NAV date stays 1 Apr. — Track ›"
  - Risk stack (6, H1 and S0; five question cards in a swipe stack, "Find your risk profile · 5 · swipe for all 5 ›"): each card "Find your risk profile · n of 5" + the question and its three answers (glossary) · card 1 helper "About a minute. The result shapes what we suggest." · "Next" · card 5 "See my profile" · the result card (below) takes the stack's place after the fifth answer
  - Risk prompt (6, one line, after the first investment): "Find your risk profile — Five questions, about a minute. Shapes what we suggest." On H2 (22 Dec) it is a Things-to-do card instead: "Make your risk profile yours — Your PAN set you at Balanced. Five quick questions, about a minute. — Start ›".
  - Risk result (6, inline after Q5): "Your risk profile · 5 of 5 ✓" · segments "Conservative · Balanced · Aggressive" · "Balanced" · "Comfortable with ups and downs over 3 years or more, with part of your money kept steady. We flag a fund whose riskometer sits above this; we never block it." · "What this changes" · "See funds for me" · final: "Set from your answers and your KYC details. Update any time under Profile › Risk profile." · before KYC: "From your answers. Until your KYC is done we treat you as Conservative; it is re-checked then, without asking again." (doc 43 O4)
  - Explore, stock tile (5; a tile like the others, not a search module, product 17 Dec): "Funds that hold a stock — Reliance, HDFC Bank, Infosys… every fund holding it, by stock name"; the search opens on tap
  - Announcement cards (12, H2/H4 only; **header "Updates for you"**, set by product 2026-12-29 (chat; Approved; the Figma's "What's happening" was dropped by the team, FiCopy offered "Good to know", "Where things stand", "Your updates", "What we're tracking for you", "Your money in motion", "Updates on your orders"), with the count: "Updates for you · 4" on H2, "· 2" on H4; the same heading on the S-state information section (S9 market card, S10 monthly story; was "Information & announcements"); Previous (2026-12-21 to 2026-12-28): "Announcements"; was "Information" until the user's 21 Dec comment on the matrix; from 22 Dec it also carries the order events, after the narrative's Information & Announcement column). Draft examples (FiCopy for product, 22 Dec): "SIP paused for 3 months — Your Goal Builder SIP is paused until 5 Jul. Restart any time; nothing to do now." · "ELSS funds are getting attention — Tax-saving season is on. Our view: only if 80C has room. Nothing to do." · "KYC confirmation delayed — The KYC agency is running late; usually 2 working days. Nothing to do." Settled strings: "Monthly · Your March story — Markets +1.8%, you +2.1%. One fund reviewed after a manager change: hold. — Read the story ›" · "Notice · Market holiday on 14 Apr — Orders placed that day get the next business day's NAV. SIPs due that day run the day after. — Details ›" (example; dates from the exchange calendar)
  - Expert card (3) (21 Dec 2026, was "Know your RM · Your RM"): "Your expert" · "Checks your choices before you commit" · "Sees the same portfolio as you, view only" · "Calls back within 4 business hours" · "Request a call"; H3 widget eyebrow "MAP YOUR MONEY TO A HORIZON" · "₹3,00,000 once" · "The ₹3 lakh FD outside: which horizon is it for?" · lump-sum figures "₹3,21,900 · ₹3,87,400 · ₹5,50,200" · "Show my plan" · "Talk to your expert ›"; H3 snapshot "See the review" with a red dot on the Portfolio tab
- Checks: rupees first, as-of dates on every number, no projection, "Nothing to do" where nothing is needed, no amount in any push (none here) · Compliance: the risk-result description and the riskometer line [COMPLIANCE: suitability wording]; past-returns fine print as HOME-S0
- Open: (a) risk questionnaire after the first investment: one-line prompt until answered, then gone (my call, said in the thread); (b) stock-name search as a tile inside Explore, not its own module (my call); (c) the "two days after allotment" window for order status is a placeholder for product to set.

## 3. Messages (doc 37 communications catalogue, 28 Oct 2026, plus the moments the homepage states name)

Each message: trigger · channels · the SMS · the email subject and body · push text (lock-screen safe, no amounts) · deep link. The full text of OC1–OC4 is in `tools/notes/build_onboarding_comms.py` and docs/37; the lines below are the SMS so neighbours can be checked at a glance.

| ID | Moment | Channels | SMS (DLT, signed FundsIndia) | Deep link / After | Status |
|---|---|---|---|---|---|
| MSG-OC1.1 | Mobile verification code; re-entry before an MPIN | SMS only | {code} is your FundsIndia OTP to {purpose}. Valid for {validity} mins. Do not share it with anyone. {app_signature_hash} | SCR-009 | Written |
| MSG-OC1.2 | Email verification code | Email only | subject "Your FundsIndia verification code"; "Did not ask for this? Ignore this email — nothing changes until the code is entered." | SCR-011 | Written |
| MSG-OC1.4 | MPIN reset, new-phone sign-in | SMS + email, separate codes | generic OTP template; email warns "Someone may be trying to get into your account" | SCR-071/073 | Written |
| MSG-OC2.1 | KYC unfinished reminder, once at 24 h (push), once at 72 h (SMS + email), then never | Push → SMS, email | Your FundsIndia KYC is {percent}% done. Finish it in a few minutes in the app — we have saved your progress. | HOME-S1 | Written |
| MSG-OC2.4 | KYC submitted (no-record only) | SMS, email, push | Your KYC is submitted. The KRA usually verifies it in 2 working days — we will message you then. | SCR-060 | Written |
| MSG-OC2.5 | KYC verified — one step left (BSE confirm) | SMS, email, push | Your KYC is verified. One last step: confirm your account with BSE in the app. It takes a minute. | SCR-063 | Written |
| MSG-OC2.6 | KYC on hold or rejected | SMS, email, push | Your KYC needs a correction: {plain reason}. Fix it in the app and we will resubmit. | SCR-029/030, HOME-S1 sent-back | Written; never "rejected" in a subject |
| MSG-OC2.7 | KYC taking longer (optional) | SMS, email, push | Your KYC is taking longer than usual at the KRA. Nothing is needed from you — we are following it up. | SCR-060 | Written, optional |
| MSG-OC3.1 | Confirm your account with BSE reminder, 24 h / 72 h | Push → SMS, email | One step left before you can invest: confirm your account with BSE in the FundsIndia app. | SCR-063 | Written |
| MSG-OC3.2 | Ready to invest | SMS, email, push | Your FundsIndia account is ready. You can now invest in mutual funds through the app. (email carries the Regular-plan commission disclosure) | HOME-S2 | Written [COMPLIANCE] |
| MSG-OC3.3 | Account registration needs a correction | SMS, email, push | Your account registration needs a correction: {plain reason}. Fix it in the app — your KYC is not affected. | SCR-062 | Written |
| MSG-OC3.4 | Account registration refused | SMS, email, push | We could not register your account with BSE. Our team will call you within {1 working day}. Ref {case reference}. | call | Written |
| MSG-OC4.1 | Ready but not invested, 7 days, once (promotional) | Push, email; SMS with consent | Your FundsIndia account is ready and waiting. Start with a SIP from Rs {minimum} a month in the app. | HOME-S2 | Written [COMPLIANCE] |
| MSG-OC4.2 | Welcome — first investment allotted | Email first; push, SMS alert | Welcome aboard. Your first investment of Rs {amount} in {scheme} is done. | HOME-S4 | Written; must not double with the transaction PRD's allotment message |
| MSG-order-status | Each order step: paid, sent, allotted (S3) | Push, SMS | Transaction PRD owns these | HOME-S3 ladder | Owned elsewhere |
| MSG-sip-failed | SIP instalment failed (S7) | Push, SMS, email | Transaction PRD owns; the screen copy is HOME-S7 | HOME-S7 | To align |
| MSG-mandate-expiry | Mandate expiring before the next debit (S7); full pack in the block below | Push, SMS, email; one push reminder 3 days before expiry | Your FundsIndia SIP mandate expires on {expiry date}. Renew it in the app to keep the SIP running. If not, the {next SIP date} SIP is skipped, not charged. FundsIndia | SCR-104r, HOME-S7m | Draft (2026-12-16) |
| MSG-mandate-renewed | New mandate active after a renewal (S7 → S4 / S10) | Push, SMS | Transaction PRD owns; it must exist because SCR-106 promises "we'll message you when it's active" | HOME-S4 / HOME-S10 | To align |
| MSG-market-fall | Sharp fall, first drop (S9) | Push (counts against the two-a-week cap: it is not a transaction confirmation), in-app card | Push: "Markets fell this month. Here's what it means for your plan, and what we're doing." (no amounts) | HOME-S9 | Draft |
| MSG-monthly | The monthly story, same day each month (S10) | In-app first, then email | Email subject "Your {month} story" | HOME-S10 | Draft |
| MSG-quarterly | One goal-linked message a quarter, lapsed (S11) | Push or email | "Your plan has been paused since {month}. Restart at any amount, even ₹500 a month." | HOME-S11 | Draft |
| MSG-redeemed | Redemption placed and paid out (S12) | SMS, email, push | Transaction PRD owns; the screen copy is HOME-S12 | HOME-S12 | Owned elsewhere |

### MSG-mandate-expiry · Mandate expiring before the next debit · S7
- Surface: push + SMS + email at the moment; one push reminder · State: S7 · Scenario: H2
- Before: HOME-S4 or HOME-S10 (plan running); the moment is "expiry date is before the next SIP date and no new mandate exists" · After: SCR-104r (push and email deep-link, behind the MPIN); HOME-S7m
- Status: Draft · Added: 2026-12-16 by copy agent (set-up test)
  - Previous (2026-12-16, register seed): Push, email · "Your bank mandate expires on {date}. Renew it before then to keep your SIP running."
- Emotion: unaware → fixed, no harm done · Register: Committed (routine); a real deadline, so it goes out in one go (tenet 6)
- Assumptions: fires once when the system first sees the expiry falling before the next debit (we assume about 10 days ahead; the transaction PRD sets the lead time). One reminder, push only, 3 days before {expiry date}, only if not renewed; then silence. The push counts against the two-a-week cap and keeps quiet hours. The SMS is transactional (status change) and carries no link. If the date passes unrenewed, the skipped instalment is the transaction PRD's message and the S7 card.
- Copy:
  - Push (first notice): title "Your bank mandate expires on {expiry date}" · body "Renew it in about 2 minutes to keep your monthly SIP running. Your money stays invested either way." · deep link SCR-104r
  - Push (one reminder, 3 days before expiry): title "Renew your bank mandate by {expiry date}" · body "Without it, the {next SIP date} SIP is skipped, not charged. Your plan stays as it is." · deep link SCR-104r
  - SMS (DLT, transactional, 150 characters with two 6-character dates): "Your FundsIndia SIP mandate expires on {expiry date}. Renew it in the app to keep the SIP running. If not, the {next SIP date} SIP is skipped, not charged. FundsIndia"
  - Email subject: "Your SIP bank mandate expires on {expiry date}"
  - Email body:
    "Hi {first name},
    The bank mandate behind your monthly SIP, the autopay that moves ₹{amount} into your {horizon} plan on the {SIP day} of each month, expires on {expiry date}. Your next instalment is due on {next SIP date}.
    Unless the mandate is renewed before {expiry date}, that instalment is skipped. It is not a failed payment: your bank is not asked for the money, nothing is charged, and the ₹{invested} already in your plan stays invested.
    A bank mandate runs for a fixed period and ends on its own. It can't be extended, only set up again.
    Renew it in the app in about 2 minutes. You approve a new mandate in your bank or UPI app, the same way as the first time. Your SIP amount, date and funds don't change, and we only debit your SIP amount.
    [Renew mandate]
    Want to change the amount first, or talk it through? Ananya, your RM, calls back within 4 business hours. [Request a callback]
    AMFI-registered mutual fund distributor · ARN-69583 · SEBI Reg. INZ000241638"
- Checks: push carries a date, no amount, no identifier; SMS under 160, signed FundsIndia, no link; subject says what happened; email in the four-part order with rupees first; "mandate" glossed as autopay the first time; "about 2 minutes" is an honest time (assumed); no countdown, no "only N days left"; same facts and dates as HOME-S7m and SCR-104r. · Compliance: none; "nothing is charged" is a product fact to confirm, not a Compliance line.
- Open: the lead time before expiry (assumed about 10 days); whether the reminder should instead key off a renew-by date that allows for the bank's eNACH confirmation time.

Silent moments (nothing is sent): wrong OTP, wrong MPIN, invalid PAN; KYC validated at the PAN step; DigiLocker fetched, liveness passed, bank verified on the spot; e-Sign completed; MPIN set; KYC Registered re-KYC; existing investor blocked; no-Aadhaar exit; nominee chosen or declined; bank verified; ELOG failure on BSE's page.

Others send their own messages (do not duplicate, but warn the investor where doc 37 says so): UIDAI (Aadhaar OTPs), the e-Sign provider, the investor's bank (₹1 penny-drop credit), CVL KRA, CERSAI (the KIN), BSE (ELOG and nomination OTPs), CAMS / KFintech (welcome, folio, statements).

## 4. RM scripts and Help

| ID | Touchpoint | What exists | Status |
|---|---|---|---|
| RM-callback | Callback within 4 business hours; confirm a specific time | "Ananya will call you at 6:30 pm today." (G8) | Draft |
| RM-first-intro | First RM introduction at the first transaction (G1) | "Meet Ananya, your RM. She checks your choices, reviews with you twice a year, and calls when markets move sharply." · held: "not on commission" (SD-24) | Draft |
| RM-market-fall | E1 call to first-time-drop and high-risk investors | To write with the Head of Advisory (Experience plan next step 5) | To write |
| RM-withdraw-in-fall | I2 call offer | To write | To write |
| RM-job-loss | F4 pause, not stop | To write | To write |
| RM-after-call | G3 summary in the app after every call | "From your call with Ananya today: we'll move ₹50,000 to debt; you'll add a nominee." | Draft |
| HELP-sheet | Help node on every screen: answers for where you are, then Request a callback; before mobile OTP, answers only | doc 29, doc 47 F0–F5 | Partial |
| HELP-faq | 27 seed FAQs linked to journey ids | doc 47 | Partial |
| HELP-callback | "Callback requested — Ananya will call back within 4 business hours" | SCR-134 | Written |

## 5. Web and legal pages

| ID | Page | What exists | Status |
|---|---|---|---|
| WEB-S0 | Public web homepage (doc 31 S0) | Hero, how we pick funds in three lines, how we earn in one, SEBI and AMFI numbers | Partial |
| WEB-delete | Delete your FundsIndia One account page (doc 48) | Full copy written: how to ask, what happens, SIPs first, KYC record stays with the KRA | Written |
| WEB-playstore | Google Play store listing for the first Android submission: short description, full description, About blurb, risk disclaimer | Full pack in the block below; working text in the Claude Doc `claude.ai/artifact/4kPFH9Dx2SAqMqzrxYwErM` | Draft (2026-12-17) |
| LEGAL-L1..L6 | Legal hub, policy reader, updated-terms acceptance, consents, grievance ladder (SCORES, ODR), distributor disclosures (doc 47) | Structure and placeholders; legal text pending | Partial |

### WEB-playstore · Google Play store listing · before install (ahead of V)
- Surface: Google Play listing (short description, 80 characters; full description, 4,000 characters, shown under "About this app"; a short About blurb for the in-app About screen and the website) · State: before install, ahead of V · Scenario: A1 (first open, "another app that wants to sell me funds?"), A6 (existing FundsIndia investor)
- Before: an ad, a friend's link, a Play search; HOME-S0x if "Go to FundsIndia" ever opens a store page · After: install → SCR-001 splash → SCR-002 welcome → SCR-008 mobile
- Status: Draft · Added: 2026-12-17 by FiCopy for product (the user); a review of the listing text product wrote and edited in the Claude Doc on 7–8 Dec 2026
- Working text: Claude Doc `claude.ai/artifact/4kPFH9Dx2SAqMqzrxYwErM`. The fixes below sit there as 16 suggestions for product to accept or reject one by one; the doc is the text of record until they are decided.
- Emotion: curious, sceptical of being sold to → this is for me, experts are behind it, and I know what the app does · Register: Curious (welcoming, brief, no pressure) · Mindset most often here: first-step investor; the salaried investor with near-term money in FDs
- Scope of the listed build (product, doc comments 7–8 Dec 2026): one-time investment only, SIP left out of the listing "for now"; opening rewritten warmer on product's ask; a line added for the investor who picks their own funds.
- Copy (the doc's text with the suggested fixes applied; 3,488 of 4,000 characters):
  - Short description, recommended (77): "Mutual funds made simple: clear next steps and expert guidance on your phone." · others: "Investing, simplified. Mutual funds, powered by expertise." (58) · "Invest in mutual funds by when you need the money, with expert guidance." (72) · "Simple mutual fund investing: research-backed picks and help at every step." (75)
  - Title ideas (30-character limit): "FundsIndia One: Mutual Funds" (28) · "FundsIndia One: Invest in MFs" (29)
  - Full description:

    Investing, simplified. Powered by expertise.

    FundsIndia One is a mutual fund app from FundsIndia, made for anyone who wants simple, clear guidance from experts at every step. Open your account right on your phone, pick funds based on when you'll need the money, and make a one-time investment. We'll walk you through each step along the way.

    And we're always close by. Tap Help on any screen, ask us to call you back, or reach our team by email or phone. However you'd like to talk, we're here to help.

    What you can do

    Open your account without paperwork
    • Sign up with your mobile number and email.
    • Verify your identity (KYC) on your phone in about 10 minutes, with guided steps that save as you go.
    • Link your bank account and add a nominee. Nothing to print or courier.

    Invest your way
    • Invest a one-time amount whenever you like.
    • Withdraw to your linked bank account when you need the money.

    Choose by when you need the money
    • Safety Net, under 1 year: for money you may need soon. Money back in 2 days.
    • Goal Builder, 1–3 years: for a planned expense, like a trip, a car or a down payment.
    • Wealth Builder, 3+ years: for money you can leave invested for the long term.
    Each option is a ready set of funds chosen by the FundsIndia research team, so you do not have to compare hundreds of schemes on your own.
    Already know the funds you want? Search across all funds and invest in the ones you choose.

    Research you can lean on
    • Fund choices come from FundsIndia's in-house research team.
    • Fund pages show the scheme's riskometer and link to the scheme documents.
    • Explore mutual funds by category, or search for a fund you already know.

    Help when you want it
    • A Help button on every screen, with plain answers to common questions.
    • Request a callback and we'll call you back within 4 business hours.
    • Write to help@fundsindia.com or call [helpline number], [days and hours].

    Secure and private
    • Lock the app with a PIN or your fingerprint.
    • One-time passwords protect sign-in and important actions.
    • Your money goes to the fund house, never into our account. Units are held in your name by CAMS or KFintech, the funds' registrars. No demat account is needed.

    Get started in four steps
    1. Download the app and sign up with your mobile number.
    2. Complete your KYC on your phone.
    3. Pick Safety Net, Goal Builder or Wealth Builder, or choose your own funds.
    4. Make a one-time investment.

    Who it is for
    FundsIndia One is for resident Indian individuals aged 18 and above who are new to FundsIndia. Already invest with FundsIndia? Everything you've invested is right where it was, in the FundsIndia app. Please continue there.

    Good to know
    • You invest in Regular plans of mutual funds only, on which we earn a commission from the fund house.
    • We do not promise or guarantee returns on any investment.

    About FundsIndia
    FundsIndia One comes from FundsIndia: 17+ years · ₹35,000 Cr+ managed · 2L+ investors. (figures revised 21 Dec 2026, product’s 18 Dec decision; were ₹30,000+ Cr · 3L+)

    Disclaimer
    Mutual fund investments are subject to market risks. Read all scheme related documents carefully. Past performance may or may not be sustained in future and is not a guarantee of any future returns.

    FundsIndia One offers Regular plans only. Wealth India Financial Services Pvt. Ltd. earns commission from asset management companies on investments made through the app.

    Wealth India Financial Services Pvt. Ltd. is an AMFI-registered mutual fund distributor · ARN-69583 · SEBI Reg. INZ000241638.
    Registered office: [address] · CIN: [CIN]

  - About blurb (373): "FundsIndia One is a mutual fund app from FundsIndia. Open your account on your phone, choose funds by how soon you need the money, and make a one-time investment. Fund choices come from FundsIndia's research team, and help is one tap away on every screen. Regular plans only. Mutual fund investments are subject to market risks. Read all scheme related documents carefully."
  - Previous (2026-12-08, product's text in the doc, 3,273 characters), the lines the review changes: "Complete onboarding via KYC with quick, easy and guided steps." · "Short term: for money you may need within a year." · "Medium term: for goals one to three years away." · "Long term: for money you can leave invested for three years or more." · "Experienced investor? Search across all funds and pick the ones you want to invest in, as per your choice." · "Request a callback and our team will call you." · "Write to [support email]…" · "Your units are held in your own name with the fund house." · "If you already invest with FundsIndia, please continue on the FundsIndia app." · "FundsIndia One offers Regular plans of mutual funds only. We earn commission from the fund houses on your investments." · "…which has served investors across India for [17+ years · ₹__ Cr+ in assets · __ lakh+ investors]." · "Mutual Fund investments are subject to market risks, read all scheme related documents carefully." · "[Legal entity name] is an AMFI-registered Mutual Fund Distributor · ARN-69583 [· registration valid till DD-MM-YYYY]." · short descriptions and titles that named SIP.
- Fixes, with the rule each comes from:
  - KYC line → "verify your identity (KYC)… about 10 minutes… save as you go": first-time gloss for KYC; honest stated time (numbers rule 9; fixed fact).
  - Short / Medium / Long term → Safety Net · Goal Builder · Wealth Builder with their settled glosses and "Money back in 2 days": the three horizon names are fixed (copy/01 §10, 15–16 Dec, later than the 7 Dec basket lines); access ranks first for near-term money (copy/02).
  - "as per your choice" → "invest in the ones you choose": plain words; the self-directed switcher wants control, not a label.
  - Callback → "within 4 business hours": fixed fact; a stated time over "our team will call you".
  - Support email → help@fundsindia.com (settled Help string). Helpline number and hours stay placeholders.
  - Units line → "Your money goes to the fund house, never into our account. Units are held in your name by CAMS or KFintech, the funds' registrars.": settled trust strings; the first fear is where the money goes.
  - Existing investors → "Everything you've invested is right where it was, in the FundsIndia app.": one story, every channel (tenet 8); same words as HOME-S0x.
  - Commission bullet → the glossary's Regular-plan gloss.
  - Trust figures → "17+ years · ₹35,000 Cr+ managed · 2L+ investors" (product, 18 Dec 2026; was "₹30,000+ Cr managed · 17+ years · 3L+ investors"): one set, not mixed with others.
  - Risk line → the settled string, word for word, in the description, the About blurb and the disclaimer.
  - Legal line → Wealth India Financial Services Pvt. Ltd. and the settled footer line with SEBI Reg. INZ000241638. Registered office and CIN stay placeholders.
  - Short descriptions and titles → SIP removed, because product took SIP out of this listing.
- Neighbours: HOME-S0x (same sentence for the existing investor; if its CTA opens a store page, this listing is what they land on) · SCR-001 / SCR-002 (the listing's first line, "Investing, simplified. Powered by expertise.", is the splash headline) · HOME-V (same trust figures and legal line) · HELP-callback (same 4 business hours). No neighbour's words change.
- Checks: voice plain and second person, no jargon without a gloss; no projection, no return figure, no FD comparison, no fund house named; no "best", "top", "safe", "adviser", "instant", WhatsApp or goal cards; "guarantee" appears only in "We do not promise or guarantee returns" and in the past-performance sentence; no urgency, no "download now"; time claims are the fixed ones (about 10 minutes, 2 days, 4 business hours); Play limits met (80 / 4,000 / title 30).
- Compliance: [COMPLIANCE] the Regular-plan commission lines (CoC 4(f)) · [COMPLIANCE] the risk line and the past-performance sentence · [COMPLIANCE] "Money back in 2 days" for Safety Net in a public listing · [COMPLIANCE] the trust figures (the live FundsIndia listing says ₹33,000 Cr+; the approved value-prop set says ₹30,000+ Cr) · [COMPLIANCE] "guidance from experts" and "chosen by the FundsIndia research team" (recommendation language) · [COMPLIANCE] the SEBI registration number on a mutual-fund-only listing.
- Open: (1) the brand mark in the store: the house mark is "FundsIndia | One", the listing and title say "FundsIndia One" (as "Why FundsIndia One?" does); product to pick one for Play. (2) Whether SIP returns to the listing with the next build; the SIP lines are kept in the doc's history. (3) Helpline number, days and hours; registered office and CIN.

## 6. App screens (MVP-Design-Screens.xlsx, 137 screens)

The screen inventory with a copy status and a pointer to where the words, or the scenario to write from, live. HyperVerge SDK screens are built by HyperVerge; we own the theme and the copy. External screens belong to another app or page; we write only the hand-off around them.

#### 01 App entry and system

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-001 | Splash | Brand mark, "by FundsIndia" endorsement | Our app | Partial | V screens (REG V-1..3 footer line) |
| SCR-002 | Welcome | What the app does, Sign up / Log in | Our app | Partial | doc 31 S0; A1 |
| SCR-003 | Notification permission | Why we ask, Allow / Not now (Android 13+) | Our app | Partial | doc 37 open point 6: ask with a reason the investor cares about |
| SCR-004 | Force update | Blocking prompt when the build is below minimum version | Our app | To write |  |
| SCR-005 | No internet | Retry; keeps the user's place | Our app | To write |  |
| SCR-006 | Service unavailable | Maintenance or kill switch on a path; what still works | Our app | To write |  |
| SCR-007 | Generic error | Something went wrong; retry and help | Our app | To write |  |

#### 02 Sign-up and contact verification

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-008 | Mobile number | Entry, consent to terms and privacy, invalid number state | Our app | Partial | B1 |
| SCR-009 | Mobile OTP | Autofill, resend timer, wrong / expired code, too many attempts | Our app | Written | MSG OC1.1 |
| SCR-010 | Email | Typed email; Google option only if C6 is cleared | Our app | Partial | doc 29 C6 |
| SCR-011 | Email OTP | Resend, wrong / expired code, change email | Our app | Written | MSG OC1.2 |
| SCR-012 | Data consent | Purpose-wise consent: service, tracking, marketing | Our app | Partial | B10; L4 consents |
| SCR-013 | Residency question | Resident Indian or NRI, asked before PAN | Our app | Partial | K1 |
| SCR-014 | NRI exit | We can't open an NRI account here yet; ticket raised to an RM | Our app | Partial | K1 — exit + ticket to one RM |
| SCR-015 | Existing investor redirect | You already invest with FundsIndia; open or install the FundsIndia app | Our app | Written | HOME-S0x |
| SCR-016 | Check unavailable | Existing-investor check is down; degraded-mode message | Our app | To write |  |

#### 03 KYC — identity and KRA (HyperVerge)

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-017 | KYC intro | What you'll need: PAN, Aadhaar-linked mobile, bank; time it takes | Our app | Partial | doc 29: explain before asking; 'about 10 minutes, saved as you go' |
| SCR-018 | PAN entry | PAN field, immutability warning as field subtext, invalid PAN | HV SDK (themed) | Partial | PAN immutability as field subtext |
| SCR-019 | Checking KRA | Loader while KRA search runs | HV SDK (themed) | To write |  |
| SCR-020 | Confirm KRA details | Validated: read-back of name, DOB, address from the KRA | HV SDK (themed) | To write |  |
| SCR-021 | Address upgrade explainer | Registered: why an Aadhaar address check is needed | HV SDK (themed) | To write |  |
| SCR-022 | Aadhaar explainer | No record: what DigiLocker will share and why | HV SDK (themed) | To write |  |
| SCR-023 | DigiLocker consent and fetch | DigiLocker web view under our credentials | External | To write |  |
| SCR-024 | DigiLocker outcome | Consent declined, fetch failed, Aadhaar not linked | HV SDK (themed) | To write |  |
| SCR-025 | Selfie instructions | Lighting, face in frame; camera permission | HV SDK (themed) | To write |  |
| SCR-026 | Selfie capture | Passive liveness capture | HV SDK (themed) | To write |  |
| SCR-027 | Selfie retry | Liveness or face match failed; retry count | HV SDK (themed) | To write |  |
| SCR-028 | No Aadhaar exit | Can't complete without Aadhaar for now; what next | Our app | To write |  |
| SCR-029 | KYC on hold | Reason we're allowed to show, how to fix, help | Our app | Partial | B4; MSG OC2.6 |
| SCR-030 | KYC rejected | Reason, re-submit path, help | Our app | Partial | B4; MSG OC2.6 |
| SCR-031 | Technical pending | Couldn't confirm yet; we'll retry, nothing lost | Our app | Partial | MSG OC2.7 ('nothing lost') |

#### 04 Bank verification (HyperVerge)

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-032 | Bank choice | Verify with UPI (recommended) or enter details | HV SDK (themed) | To write |  |
| SCR-033 | UPI app hand-off | Pick UPI app; ₹1 debit and refund explained | External | Partial | '₹1 debit and refund' explained |
| SCR-034 | Manual bank entry | Account number, confirm, IFSC search | HV SDK (themed) | To write |  |
| SCR-035 | Bank confirmation | Read-back: bank, holder name, account, IFSC, name match | HV SDK (themed) | To write |  |
| SCR-036 | Name mismatch — under review | Name didn't match; sent for review; what happens next | Our app | Partial | B8 |
| SCR-037 | Bank verification failed | Retry or try another account | HV SDK (themed) | Partial | B8 |

#### 05 Nominee (HyperVerge)

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-038 | Nominee choice | Add nominees or opt out — no default | HV SDK (themed) | Partial | B9 — no default |
| SCR-039 | Add nominee | Name, relationship, DOB, share %; add another | HV SDK (themed) | To write |  |
| SCR-040 | Minor nominee guardian | Guardian details when nominee is a minor | HV SDK (themed) | To write |  |
| SCR-041 | Opt-out declaration | SEBI text; I confirm I don't want to nominate | HV SDK (themed) | Partial | B9 [COMPLIANCE] |
| SCR-042 | Nominee OTP | OTP to confirm nominees or opt-out | HV SDK (themed) | To write |  |

#### 06 About you and declarations (HyperVerge)

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-043 | About you | Gender, marital status, father's name | HV SDK (themed) | To write |  |
| SCR-044 | Occupation and income | Nine occupations, six income slabs | HV SDK (themed) | To write |  |
| SCR-045 | Tax residency and PEP | FATCA, PEP three-way choice, disability; nothing pre-ticked | HV SDK (themed) | To write |  |

#### 07 Investor profile questionnaire

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-046 | Questionnaire intro | Five quick questions; why we ask | Our app | Written | QUEST intro |
| SCR-047 | Q1 Investing experience | How long have you been investing? | Our app | Written | QUEST Q1 |
| SCR-048 | Q2 Horizon | When might you need this money back? | Our app | Written | QUEST Q2 |
| SCR-049 | Q3 Reaction to a fall | Your investment falls 20%. What would you do? | Our app | Written | QUEST Q3 |
| SCR-050 | Q4 Comparing funds | How you compare funds before investing | Our app | Written | QUEST Q4 |
| SCR-051 | Q5 Hot tip | A fund went up 40% last year. What do you do? | Our app | Written | QUEST Q5 |
| SCR-052 | Your profile result | Risk tier and personality type; what it means | Our app | Written | QUEST result |

#### 08 Signature, e-Sign and submission

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-053 | Signature options | Upload a photo of your signature (draw option behind a switch, K8) | HV SDK (themed) | To write |  |
| SCR-054 | Signature photo capture and crop | Sign on white paper, capture, crop, confirm | HV SDK (themed) | To write |  |
| SCR-055 | Draw signature | On-screen pad — only if CVL accepts it | HV SDK (themed) | To write |  |
| SCR-056 | KYC form preview | The full KYC PDF before signing | HV SDK (themed) | To write |  |
| SCR-057 | Aadhaar e-Sign | e-Sign provider page; Aadhaar OTP | External | To write |  |
| SCR-058 | e-Sign failed or cancelled | Back to the step; nothing submitted | HV SDK (themed) | To write |  |
| SCR-059 | KYC submitted | Submitted to the KRA; 2–3 working days; what happens next | Our app | Written | MSG OC2.4 |

#### 09 KYC status and BSE account

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-060 | KYC under review | Status tracker while the KRA validates | Our app | Partial | doc 29 'KYC under review' before/after |
| SCR-061 | KYC complete | You're verified; next: set your MPIN | Our app | Written | MSG OC2.5 |
| SCR-062 | Setting up your investment account | BSE account being created | Our app | To write |  |
| SCR-063 | Authenticate your account | BSE link sent by SMS / email; open and approve; 10-minute window | Our app | Written | MSG OC3.1 |
| SCR-064 | Account ready | KYC, bank, nominee done; Explore funds | Our app | Written | MSG OC3.2 |

#### 10 App access and security

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-065 | Set MPIN | Create a 4-digit MPIN (after KYC only) | Our app | To write |  |
| SCR-066 | Confirm MPIN | Re-enter; mismatch state | Our app | To write |  |
| SCR-067 | Enable biometric | Use fingerprint / face to unlock | Our app | To write |  |
| SCR-068 | Unlock — MPIN | Cold start, 60 s idle, return from background | Our app | To write |  |
| SCR-069 | Unlock — biometric prompt | System prompt with MPIN fallback | Our app | To write |  |
| SCR-070 | Log in with OTP (before KYC) | Returning user before KYC is complete | Our app | To write |  |
| SCR-071 | Forgot MPIN | Reset via OTP to mobile and email | Our app | To write |  |
| SCR-072 | MPIN locked | Too many attempts; how to reset | Our app | To write |  |
| SCR-073 | New device verification | OTP to mobile and email on a new phone | Our app | To write |  |
| SCR-074 | 24-hour hold notice | Sensitive actions paused after MPIN reset / new phone | Our app | To write |  |

#### 11 Homepage

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-075 | Home — S0 Visitor | Not signed up: value, explore, sign up | Our app | Written | HOME-S0 (doc 50) |
| SCR-076 | Home — S1 Signed up, KYC not started | Start KYC card | Our app | Written | HOME-S1 |
| SCR-077 | Home — S2 KYC in progress | Resume at the saved step | Our app | Written | HOME-S1 |
| SCR-078 | Home — S3 KYC under review | Reassurance while the KRA works | Our app | Written | HOME-S1 (KYC is one state) |
| SCR-079 | Home — S3b UCC pending | Investment account being set up / authenticate | Our app | Partial | MSG OC3.1 |
| SCR-080 | Home — S4 Needs action | The fix: Aadhaar upgrade, on hold, rejected | Our app | Written | HOME-S1 sent-back variant |
| SCR-081 | Home — S5 Ready to invest | Buy buttons on, first-investment prompts | Our app | Written | HOME-S2 |
| SCR-082 | Home — S6 First order in flight | Order tracker on top | Our app | Written | HOME-S3 |
| SCR-083 | Home — S7 Investor | Portfolio snapshot, SIPs, what's next | Our app | Written | HOME-S4..S12 |
| SCR-084 | Start here library | 13 help topics, ordered per persona | Our app | Partial | doc 29 E2 Knowledge Center |

#### 12 Discovery

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-085 | Explore | Explore mutual funds collections | Our app | To write |  |
| SCR-086 | Explore — a category | Funds in one collection | Our app | To write |  |
| SCR-087 | Search | Search, recent searches, no results | Our app | To write |  |
| SCR-088 | Filters and sort | Basic filters and sort | Our app | To write |  |
| SCR-089 | Fund page | Regular-plan disclosure, commission link, SID/SAI/KIM, riskometer, buy callout by state | Our app | Partial | CoC 4(f) disclosure; buy callout by state (doc 29) |
| SCR-090 | Riskometer mismatch warning | Fund riskier than your profile — warning, never a block | Our app | Partial | B7 |
| SCR-091 | Who can invest here | Eligibility explained per state | Our app | To write |  |

#### 13 Purchase and payment

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-092 | Invest — choose one-time or SIP | Entry from fund page | Our app | To write |  |
| SCR-093 | One-time amount | Amount, minimum, cut-off and NAV note | Our app | To write |  |
| SCR-094 | Order review (cart) | Fund, amount, bank, payment method shown, disclosures, consent | Our app | To write; CTA Draft (2026-12-16, FiCopy for product): "Place order" (journey per product, 16 Dec: the cart carries the chosen payment method; the tap sends the order OTP, which is auto-read, so this tap is the commit). Helper under the button: "We read the OTP sent to {mobile, masked} and place your order." | SCR-095, SCR-096 |
| SCR-095 | Order OTP / 2FA consent | Confirm the order; OTP auto-read, no CTA on the happy path | Our app | To write; Draft lines (2026-12-16): heading "Placing your order" · line "Reading the OTP sent to {mobile, masked}…" · fallback after ~10 s or on iOS (no SMS auto-read): OTP field + "Enter the OTP" + "Resend OTP" · never "Confirm" as a second tap when auto-read works | Fallback input is a build item, not copy |
| SCR-096 | Change payment method | Net banking / UPI from the verified bank only; reached from the cart's "Change" | Our app | To write; CTA Draft (2026-12-16, FiCopy for product, revised on the journey from product): "Place order" recommended, the same word as the cart (SCR-094), since the tap does the same thing: sends the auto-read OTP and places the order. "Confirm order" (product's current label) is acceptable but gives one action two names. Withdrawn the same day: "Review order", "Check order", "Get OTP", "Send OTP" (the OTP is read for them, so it is not the thing they are asking for). Avoid "Pay now" (bank or UPI hand-off comes after the OTP), "Proceed", "Submit" | SCR-094, SCR-095 |
| SCR-097 | Payment hand-off | Bank or UPI app | External | To write |  |
| SCR-098 | Payment success | Order placed; expected NAV date | Our app | Partial | C6; HOME-S3 |
| SCR-059n | Notification permission ask · at KYC submitted | Draft (2026-12-21, from the Design Freeze Narrative, LOCKED: notifications asked early, at KYC submitted and at order placed): "Want to know the moment your KYC is confirmed?" · "Yes, tell me" · "Not now" | Our app | Draft | SCR-098n |
| SCR-098n | Notification permission ask · at order placed | Draft (2026-12-21): "Want an update when your units arrive?" · "Yes, tell me" · "Not now". If declined, no second ask for 30 days. | Our app | Draft | SCR-059n |
| SCR-099 | Payment failed / pending | Retry, pending reconciliation, money-back note | Our app | Partial | C7; doc 29 'no money left your account' |
| SCR-100 | Order status | Placed → paid → sent → NAV → allotted | Our app | Partial | HOME-S3 ladder |
| SCR-101 | Orders list | All orders with status filter | Our app | To write |  |

#### 14 SIP and mandate

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-102 | SIP amount and date | Amount, date, frequency, minimums from BSE SIP master | Our app | To write |  |
| SCR-103 | SIP review | Summary, mandate needed, consent | Our app | To write |  |
| SCR-104 | Mandate set-up | eNACH or UPI Autopay; limit explained | Our app | Partial; renew variant Draft (SCR-104r, section 6a) | C8; H2 |
| SCR-105 | Mandate authorisation | Bank / UPI app authorisation | External | To write; hand-off line in SCR-104r | SCR-104r helper |
| SCR-106 | Mandate status | Pending, active, rejected | Our app | Partial; renew-variant lines Draft (section 6a) | SCR-104r → SCR-106 |
| SCR-107 | SIP confirmed | First instalment date | Our app | Partial | D1 |
| SCR-108 | My SIPs | Active SIPs list, next instalment | Our app | To write |  |
| SCR-109 | SIP detail | Instalment history, failed debits | Our app | To write |  |
| SCR-110 | Pause / skip SIP | Skip next instalment or pause | Our app | Partial | I7; S7 'Skip this month' |
| SCR-111 | Cancel SIP | Confirm cancellation | Our app | Partial | I7 — pause offered once, then stop immediately |

#### 15 Redemption

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-112 | Redeem — choose holding | Folio, scheme, units and value available | Our app | To write |  |
| SCR-113 | Redeem amount | All / partial by amount; exit load and tax note | Our app | Written | I4; HOME-S8 |
| SCR-114 | Redemption review | Pre-redemption summary; payout bank | Our app | Written | HOME-S8 (the one information screen) |
| SCR-115 | Step-up verification | MPIN + OTP before redeeming | Our app | To write |  |
| SCR-116 | Redemption placed | Expected payout date | Our app | Written | I3; HOME-S12 |
| SCR-117 | Redemption status | Placed → processed → paid out; failure state | Our app | Partial | I6 |

#### 16 Portfolio and import

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-118 | Portfolio overview | Value, invested, returns; FundsIndia vs external | Our app | Written | HOME-S5 wealth card |
| SCR-119 | Holding detail | Folio, units, NAV, plan as held, SIPs on it | Our app | To write |  |
| SCR-120 | Folio nominee note | Registrar's folio nominee governs | Our app | Partial | folio nominee governs |
| SCR-121 | Import intro and consent | Why import, what MFCentral shares | Our app | Written | A4, B10; import card strings |
| SCR-122 | Import OTP | MFCentral consent OTP | Our app | To write |  |
| SCR-123 | Importing | Fetching from CAMS and KFintech | Our app | To write |  |
| SCR-124 | Import result — complete | Holdings found, source tagged | Our app | To write |  |
| SCR-125 | Import result — partial | Some folios missing; why (mobile split); how to fix | Our app | Partial | K10; HOME-S5 'old mobile number' |
| SCR-126 | Import result — none found | No holdings — not a failure | Our app | Partial | 'not a failure' |
| SCR-127 | Portfolio empty | Before first investment | Our app | To write |  |

#### 17 Profile, help and notifications

| ID | Screen | What it shows | Built in | Copy status | Copy source / scenario |
|---|---|---|---|---|---|
| SCR-128 | Profile | Name, PAN (masked), contact, KYC status, risk profile | Our app | Partial | risk profile line |
| SCR-129 | Bank details | Verified bank (view only in MVP) | Our app | To write |  |
| SCR-130 | Nominee details | View; folio nominee note | Our app | To write |  |
| SCR-131 | Security settings | Change MPIN, biometric, devices, log out | Our app | To write |  |
| SCR-132 | Retake profile questionnaire | Entry to the five questions | Our app | To write |  |
| SCR-133 | Help sheet | Opened by "Talk to your expert" on the fold (user, 21 Dec 2026): three options, Draft: "FAQs" · "Email us at help@fundsindia.com" · "Request a callback from your expert" (sheet title "How can we help?"); answers then callback | Our app | Partial | doc 29 Help sheet; G8; HOME-S0 |
| SCR-134 | Callback requested | Ticket raised; RM calls back within 4 business hours | Our app | Partial | 'within 4 business hours' |
| SCR-135 | Notifications inbox | Status and reminder messages | Our app | To write |  |
| SCR-136 | Legal and disclosures | Terms, privacy, grievance (SCORES / ODR), ARN, entity | Our app | Partial | doc 47 L1–L6 |
| SCR-137 | Log out | Confirm | Our app | To write |  |

## 6a. Screen copy packs

Full copy for screens in section 6 once written. Each pack keeps the screen's SCR- ID; a variant of a screen takes a letter suffix (SCR-104r is the renew variant of SCR-104).

### SCR-104r · Mandate set-up — renew variant · S7
- Surface: in-app screen, behind the MPIN · State: S7 · Scenario: H2, C8
- Before: MSG-mandate-expiry (push or email deep link); HOME-S7m "Renew mandate" · After: SCR-105 (bank or UPI app, external) → SCR-106; "Not now" → HOME-S7m
- Status: Draft · Added: 2026-12-16 by copy agent (set-up test)
- Emotion: mildly put out (admin) → done, nothing else to think about · Register: Committed (routine)
- Assumptions: renewal is a new eNACH or UPI Autopay mandate approved in the investor's bank or UPI app (SCR-105); the old mandate lapses on its own and needs no cancellation; the app links the SIP to the new mandate with no further step from the investor; "about 2 minutes" is the time to approve, not the bank's confirmation time ({activation time} is the transaction PRD's number; UPI Autopay assumed usually same day); the mandate limit is the one from first set-up ({mandate limit}).
- Copy:
  - Header: "Renew your bank mandate" · Help
  - Heading: "Renew your bank mandate by {expiry date}"
  - Lead: "It's the autopay behind your ₹{amount} monthly SIP in your {horizon} plan. A mandate runs for a fixed period and can't be extended, so you set it up again, the same way as the first time. About 2 minutes."
  - Read-back: "Bank · {bank name} ····{last 4}" · "SIP · ₹{amount} on the {SIP day} of every month" · "Next instalment · {next SIP date}" · "Mandate limit · ₹{mandate limit}" with subtext "The limit lets future step-ups run without a new mandate. We only debit your SIP amount."
  - Choice: "How do you want to approve it?" · "UPI Autopay — Approve in your UPI app. Usually active the same day." · "Net banking or debit card (eNACH) — Approve on your bank's page. Your bank confirms within {activation time}."
  - Primary: "Renew mandate" · Secondary: "Not now"
  - Helper (the SCR-105 hand-off line): "You'll go to {bank or UPI app} to approve, then come back here. We check the status for you."
  - Fine print: "Your current mandate ends on its own on {expiry date}; there's nothing to cancel. Renewing doesn't change your SIP amount, date or funds." · [COMPLIANCE] "Your SIP continues in Regular plans, on which we earn a commission — {link to commission disclosure}."
  - Empty state (SIP stopped since the message was sent): "This SIP has been stopped, so there's no mandate to renew. Start a SIP any time." → SCR-102
  - Error states: hand-off failed — "Your bank's page didn't open. Try again, or approve with UPI Autopay instead." · cancelled or declined at SCR-105 — "The mandate wasn't approved. Nothing has changed: your current mandate runs until {expiry date}. Try again, or pick the other way." · already renewed — "Your new mandate is already set up. Nothing to do."
  - Help answers for this screen (HELP-mandate-renew): "What happens if I don't renew?" — "Your {next SIP date} instalment is skipped, not charged, and your money stays invested. Renew any time: your SIP picks up from the first date after the new mandate is active. If several instalments in a row are missed, the fund house may stop the SIP; we'd message you before that." · "Why can't it just be extended?" — "A bank mandate is an approval you give your bank for a fixed period. Banks don't extend them, so the app sets up a new one with the same limit." · then "Request a callback"
- Checks: one primary action; "mandate" glossed as autopay in the lead; rupees first, exact dates; honest times ("about 2 minutes", {activation time}); no cost hidden (there is none; nothing is charged); "Not now" is a clean exit; same numbers as the card and the message. · Compliance: the Regular-plan commission line, because a renewal keeps an investment running (CoC 4(f)); Compliance to say whether a renewal counts as inviting an investment, in which case the line stays, or not, in which case it goes. Also: "the fund house may stop the SIP" in the Help answer is a claim about a third party's rule; confirm the number of missed instalments with the transaction PRD before it ships.
- Open: whether "by {expiry date}" is early enough given the bank's eNACH confirmation time (see HOME-S7m); whether UPI Autopay is live on BSE for the December cohort, else the choice collapses to eNACH only.

### SCR-106 · Mandate status — lines that change for a renewal · S7
- Surface: in-app screen · State: S7 (pending, rejected) → S4 / S10 (active) · Scenario: H2
- Before: SCR-105 · After: HOME-S7m (pending, rejected); HOME-S4 / HOME-S10 (active); HELP-callback
- Status: Draft (renew-variant lines only; first-set-up lines still To write) · Added: 2026-12-16 by copy agent (set-up test)
- Emotion: "did it work?" → nothing to do · Register: Committed (routine); Frustrated row for the rejected state (accountable, specific)
- Copy:
  - Pending: heading "Your new mandate is with {bank name}" · body "Approved on {date}. Your bank confirms it within {activation time}. Your SIP on {next SIP date} uses it once it's active. Nothing to do; we'll message you when it's active." · primary "Back to home"
  - Active: heading "Mandate renewed" · body "Your ₹{amount} SIP runs on {next SIP date} as planned. Nothing to do." · primary "Back to home"
  - Rejected: heading "Your bank declined the mandate" · body "{plain reason}. Nothing has changed: your current mandate runs until {expiry date}. Try again, or approve with UPI Autopay instead." · primary "Try again" · secondary "Request a callback"
  - Pending past the next SIP date: heading "Still waiting for {bank name}" · body "Your bank hasn't confirmed the mandate yet, so the {next SIP date} instalment was skipped, not charged. Your SIP continues from {following SIP date} once it's active. Nothing to do."
- Checks: outcome first; exact dates; rupees first; the "we'll message you" promise needs MSG-mandate-renewed (transaction PRD) to exist; no blame in the rejected state; the decline reason is the bank's, in plain words. · Compliance: none.
- Open: the exact {plain reason} set the bank or BSE returns for a declined mandate; whether a skipped instalment during a pending renewal counts towards the fund house's missed-instalment limit.

## 7. Change log

| Date | Entry | Change | By |
|---|---|---|---|
| 2026-12-29 | HOME-S6 (horizon ladder) | Past return as an amount and a percentage on the two open rungs, on the user's comment on docs/50 ("Add the Absolute return amount and % return in both options"): "Past 3 years: ₹1,00,000 became ₹1,40,000 · +40%*" and "Past 5 years: ₹1,00,000 became ₹2,01,000 · +101%*", footnote with the as-of date and the worst stretches; example figures, flagged to Compliance; docs/50, 52, 53, 54 rebuilt | product, via FiCopy |
| 2026-12-29 | HOME-S6 (horizon ladder) | "money back by Dec 2027" removed from the running rung on the user's comment on docs/50; the rung now reads "₹2,13,000 invested · Running"; docs/50, 52, 53, 54 rebuilt | product, via FiCopy |
| 2026-12-29 | HOME-S6 (horizon ladder) | Heading and subline set by product (chat): "Pick your next plan" · "Tailored to your timeline and risk comfort" (was "Your horizons", no subline); FiCopy's plainer options and the risk-fit flag recorded in the entry; rungs and button unchanged; docs/50, 52, 53, 54, 55 rebuilt | product, via FiCopy |
| 2026-12-29 | HOME-H1..H4 (H2, H4), HOME-S9, HOME-S10 | Heading of the no-action stack set by product (chat): "Updates for you" replaces "Announcements" on H2/H4 and "Information & announcements" on the S-state section; the Figma's "What's happening" dropped; glossary row renamed; docs/50, 52, 53, 54, 55 rebuilt | product, via FiCopy |
| 2026-12-28 | HOME-V, HOME-V2 | Product locked the HOME-V2 points as the final onboarding copy (chat): HOME-V now Approved with "Your money stays yours. Withdraw anytime." · "Start for the money you'll need soon." · "Dedicated wealth manager to check when in doubt." and their subs (point 1 sub: "in your name"); previous points kept under Previous; docs/50, 52, 53, 54, 55 rebuilt | product, via FiCopy |
| 2026-12-28 | HOME-V2 (new) | Three first-screen messages written fresh from the research and the 24 Nov positioning, not from the existing value-prop screen (user: "start fresh"); structure set by the user (heads ≤ 8 words, subs ≤ 15); heads and subs picked by the user from three options each; "wealth manager" (SD-31) and "we grow with your growth" (CoC 4(f)) flagged to Compliance; placement open | FiCopy for product |
| 2026-12-23 | HOME expert card | Business card line "Your dedicated expert, by name" → "Your dedicated expert" ("by name" dropped on the user's comment on the homepage prototype page); docs/50, 52, 53, 54, 55 rebuilt | product, via FiCopy |
| 2026-12-23 | HOME expert card (H1, S0), HOME-V point 1 | Assurance line on the RM business card for trust (product, chat): "No sales calls, ever. Ananya calls back within 4 business hours when you ask, and checks your choices before you commit." replaces "Calls only when you ask. No sales calls. Checks your choices before you commit." (kept as alternate 1 with three others); the value-prop screen's point 1 now "calls back when you ask"; the "only" conflict with the Why card and S9 closed; "no sales calls, ever" flagged to Compliance; docs/50, 52, 53, 54, 55 rebuilt | FiCopy for product |
| 2026-12-23 | HOME expert card (H1, S0) | Assurance line set by the user (comment on the phone prototype page): "No sales calls. We call only per your need." replaces the FiCopy draft of the same day, which stays as alternate 5; "only" is back, so the contact-promise conflict with the Why card and S9 is open again; docs/50, 52, 53, 54, 55 rebuilt | product, via FiCopy |
| 2026-12-22 | HOME-H1..H4 (H2, H4) | Things to do redrawn from the Key Actions column of the Design Freeze Narrative's "3 information groups" table on the user's comment on docs/50: no Soon / When you can tags; KYC fix, autopay limit, failed SIP, paused BSE account, risk profile, higher limit, nominee as Draft cards; order events (confirmed, allotted, delayed) moved to Announcements, a failed payment stays a to-do; fund overlap left the stack for the review; SIF breach left out; docs/50 | product, via FiCopy |
| 2026-12-21 | HOME-H1..H4 (H2, H4) | Two sections only after the portfolio unit, on the user's comment on doc 50: the to-dos and the order cards fold into one action stack by priority and urgency (failed payment first, then to-dos, then orders in flight, allotted last), Announcements second (the section header, was Information; module 12 is one stack of information and announcement cards); the H4 failed instalment is one card, not two; matrix rows 10 and 11b updated; docs/50 | product, via FiCopy |
| 2026-12-21 | HOME-S6 | Second invest-now widget ("PLAN YOUR NEXT HORIZON") removed: it repeated the horizon ladder; the ladder's "Plan the next horizon" button is the one entry; docs/50 v38 | product, via FiCopy |
| 2026-12-17 | HOME-H1..H4, HOME-S0 | Three comments on docs/50: several orders are several cards in the stack (three drawn on H2, View all past five); the stock-name search is a plain Explore tile; the risk questionnaire is a five-card swipe stack on H1 and S0 with the result card taking its place; docs/50 v37 | product, via FiCopy |
| 2026-12-17 | HOME-H1..H4 | Invested pages reordered by product's comment: portfolio unit (three figures) → critical action cards → order status cards (confirmed, allotted, failed, delayed) → information cards, each a swipe stack with a count; docs/50 v36 | product, via FiCopy |
| 2026-12-17 | HOME-H1..H4 | Homepage structure added: four user states (invested × imported) × twelve modules with the show/hide rule per module and the KYC / order / portfolio-check conditions; new module strings (action area, order status, risk prompt and inline result, stock-name tile, announcement); docs/50 v34 | product, via FiCopy |
| 2026-12-17 | WEB-playstore | Play Store listing added to the register as a Draft: a review of product's listing text (Claude Doc, 7–8 Dec) against the voice rules, glossary and fixed facts; 16 fixes laid as suggestions in the doc; horizon names, trust figures, risk line, legal line and KYC time aligned to the settled strings; SIP removed from the short descriptions | FiCopy for product |
| 2026-12-16 | all | Register seeded from docs/37, docs/43, docs/47, docs/48, docs/50 v30, the journey map and MVP-Design-Screens.xlsx | copy agent set-up |
| 2026-12-22 | HOME-S0 · H1 · H3 invest widget and trust row | The first-time widget and the trust strip copied from the Figma design as is, on every frame, on the user's instruction (chat): "Let’s get you started", ₹20,000 /monthly, "When do you want the money?", ₹2.49L* / ₹4.32L* / ₹24.9L*, "*above numbers are based on past returns", "Show my Plan", "Get expert guidance", "Trusted by 20L+ users". Supersedes the 21 Dec freeze-narrative form on those strings; ledger row X-4 lists the departures and flags | FiCopy for product |
| 2026-12-21 | HOME-S5 · H3 · H4 tab bar | A red dot on the Portfolio tab in every freshly imported state (H3 already had it; added to H4 and S5), so the state shows in the bottom navigation (user's comment on doc 50). The dot clears once Portfolio is opened: Draft rule | FiCopy for product |
| 2026-12-21 | HOME-S0 footer | SEBI and ARN details as a legal block on every homepage footer (entity, distributor + ARN, SEBI registration, risk line); was one faint line (user's comment on doc 50) | FiCopy for product |
| 2026-12-21 | HOME-S0 expert card logo | The photo circle on the business card replaced by the One app icon from the Figma Logos page; the header row ("FundsIndia | One" name and "Your expert" badge) removed on the user's next comment (both on doc 50) | FiCopy for product |
| 2026-12-21 | HOME-S0 risk profile heading | "What kind of investor are you, {first name}?" replaces "Find your risk profile" as the section heading on S0 and H1 (user's comment on doc 50; card title unchanged) | FiCopy for product |
| 2026-12-21 | HOME-S0 expert card | "Not now" removed under "Request a call" on the user's comment on doc 50: the card asks nothing, so it needs no decline; one button; docs/50 v45 | product, via FiCopy |
| 2026-12-21 | HOME-S0 expert card | Redrawn as a business card on the user's comment on doc 50: FundsIndia logo callout, name, phone number, help@fundsindia.com, experience, languages, promise line, Request a call / Not now | FiCopy for product |
| 2026-12-21 | HOME-S0 guide line, SCR-133 Help sheet | "Not sure which plan to pick? Talk to your expert", opening the Help box with FAQs · Email us at help@fundsindia.com · Request a callback from your expert (user's comment on doc 50) | FiCopy for product |
| 2026-12-21 | HOME-S0 footnote (every invest widget: S0, H1–H4, S4, S12; lump-sum form on H3) and the plan-card "Worst 12 months" tag | Reworded on the user's comments on doc 50: "All figures here come from past performance, as of 12 Dec 2026. The past is no promise of future returns". Every stage now says plainly that all figures are past performance | FiCopy for product |
| 2026-12-21 | HOME-V, HOME-T, HOME-S0, HOME-S1 (three states + cancel), HOME-S2, SCR-059n, SCR-098n; copy/01 rule and fixed facts; copy/05 settled strings | Applied the Design Freeze Narrative (16 Dec, comments to 21 Dec) to the homepage and first-investment copy: no "wealth plan"; plan named by horizon; two-question first fold with SIP · ₹10,000 · 1–3 Years defaults; "Show my plan"; "Your own expert" trust marker; "Talk to your expert" as the one RM line (Draft); resume widget in three states; one value-prop screen; readiness import card; thematic picks; horizon-first Explore; trust figures 17+ · ₹35,000 Cr+ · 2L+. Ledger with sources and statuses on doc 50 v3; v2 archived | FiCopy for product |
| 2026-12-16 | SCR-094, SCR-095, SCR-096 | Order CTAs on the journey product described: cart "Place order" → auto-read OTP (no CTA) → payment; change-payment screen uses the same "Place order"; OTP screen draft lines and fallback | FiCopy for product |
| 2026-12-17 | HOME-S4 | Next-horizon bundle cards replaced by the S0 tenure widget with a status per row (Running · ₹30,000 since Jan on 3+ years; Open on the other two, 1–3 years suggested next); docs/50 v33 | product, via FiCopy |
| 2026-12-16 | HOME-S0x | Product set the heading "Welcome, {first name}" and the body "Everything you've invested is right where it was…" by two comments on docs/50; carried into docs/50 v32, docs/49, copy/01, 03, 05 and the journey docx. CTA wording left open | product, via FiCopy |
| 2026-12-16 | HOME-S0x | Crisper block screen for the existing investor: three lines, no "safe", CTA "Open the FundsIndia app"; third board on the transition design link; previous text kept | FiCopy for product |
| 2026-12-16 | HOME-T (version B) | No-CTA version of the transition: "PAN details done" pill, one value-prop heading, 2-second loader bar, auto-advance; second board on the design link | FiCopy for product |
| 2026-12-16 | HOME-T, HOME-V, HOME-S0, SCR-018 (neighbour line), journey line | Transition between PAN confirm and the S0 wealth-plan widget: one PAN-status-agnostic version (revised from five variants on the user's instruction), Help answers, neighbour lines on SCR-018 and the S0 widget; review notes on the Figma landing frame | FiCopy for product |
| 2026-12-16 | MSG-mandate-expiry, MSG-mandate-renewed, HOME-S7, HOME-S7m, SCR-104r, SCR-106 | Mandate-expiry copy pack for S7: push, reminder push, SMS, email, the S7 card (mandate variant), the renew screen and its Help answers, the mandate-status lines; HOME-S7's mandate variant now points at HOME-S7m (previous text kept); section 6a added for screen copy packs; MSG-mandate-renewed added as a neighbour the transaction PRD owns | copy agent (set-up test) |
