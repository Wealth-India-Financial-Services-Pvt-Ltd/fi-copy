# States and scenarios

Two maps the copy agent reads before writing anything. First, the **14 investor states**: an investor is always in exactly one, and the state decides what the app shows, what it says and what we want to happen next. Second, the **92 scenarios** of the Experience plan: the moments, with the investor's mindset, our move and a sample line, so a new touchpoint can be placed beside its neighbours.

## 1. The 14 states (journey map, user-state stories tab; docs 49 and 50)

Rules: KYC is complete or incomplete, never split by step (holds and rejections change the copy, not the state). Invested covers one-time and SIP alike. Every figure is an example. Outcomes are past results with as-of date and worst period. The RM is "your RM" or named. Rupees first; exact dates; one action or "nothing to do".

| State | Where they are | Feels now → leave with | Hierarchy (where things stand · one next job · proof · explore and help) | Next goal, and its signal |
|---|---|---|---|---|
| **V** Value-prop screens | Just submitted a prefilled PAN after phone and email OTP; three full-page screens (simple / expert / trusted), 10–15 s, Skip on each, shown once | Cautious: is this safe, who are these people? → simple, experts behind it, and I know how long it takes | Simple from day one · Expert guidance on your terms · Widely trusted, with the real time to invest from the PAN check | Lands on the first homepage knowing the time to invest |
| **S0** New user, first homepage | Logged in, no plan, KYC incomplete | Curious, comparing with the FD, afraid of losing money → this is for me, and I can see what my money would do | Two questions, how much and when (amount, SIP/one-time, three horizons with past results; no "wealth plan" heading since 21 Dec 2026) · Show my plan · trust row, where the money goes · import card, research picks, RM card, Explore, risk questionnaire, tools, why, footer | Confirms a plan, then continues into KYC with the plan saved |
| **S0x** Existing FundsIndia investor, blocked | Legacy lookup ran behind the OTP | Surprised, a flicker of worry → nothing is lost, I know where to go | Hero only: good to see you again; you already have an account and we value you; investments safe and visible in the FundsIndia app · Go to FundsIndia · Have questions? Request a callback | In the existing app, or a callback booked |
| **S1** Signed up, plan saved, KYC incomplete | Between the first KYC step and the KRA result, whatever step, hold or rejection | Cautious and impatient; frustrated if sent back → nearly done, and everything is saved | "A few steps away from investing", about 10 minutes, saved as you go; the saved plan inside the hero with Edit · Complete KYC · where your money goes · Learn. If sent back: the exact problem and the exact fix, with a callback. One reminder, never a sequence | KYC complete with the plan intact |
| **S2** KYC complete, not invested | Verified, plan ready, nothing paid | Hesitant: am I guessing? → sure enough to start | "You're verified. Complete your payment to start." · Complete payment / Check my choice first · plan card with past outcome and worst 12 months, Change plan · RM card: Ananya checks the plan with you, calls back within 4 business hours · Explore below the fold; no trust strip | First order confirmed within 7 days |
| **S3** First order in flight | Money left the bank, units not allotted | Watchful: did it work, where is my money? → nothing to do | Order ladder: paid → with the fund house → units by an exact date · Nothing to do · View order · plan card from the first order · where your money goes · Learn. Push and SMS at each step deep-link here | Units allotted and seen, no ticket |
| **S4** Invested, first plan running | First 90 days; RM assigned | Committed, checking often → on track, and handled | Plan card: invested, next SIP date, "up ₹X since you started · as of (date)", "nothing to do" · View portfolio · RM card (three things she does, one-tap call) · import card · next-horizon bundles (one a month at most) · Learn | Active at 90 days: second instalment, RM met, import or second plan started |
| **S5** Imported, outside funds in | Other folios in through MFCentral | Curious, slightly exposed → I can see it, and I know what to fix | Wealth card: one number across sources, as of date, "N things to check", folios missing and why; Direct kept Direct · Review the N things (overlap, no nominee, old mobile) · RM in review mode · plan card · move into a bundle with exit load and tax in rupees | Open actions closed or dismissed; imported money mapped to a horizon |
| **S6** Multi-horizon, second plan | First need covered | Confident → the next pot is as clear as the first | Import card · horizon ladder (Running / Open / Later, the FD she told us about, the gap) · Plan the next horizon (invest-now preset) · first plan "Taken care of. Nothing to do." · RM: check it with Ananya first | Second plan confirmed; persists to 12 months |
| **S7** Instalment failed, mandate lapsed | This month's SIP didn't go through, or the mandate is about to expire | Embarrassed, worried about charges → fixed, no harm done | Fix card: no blame, the date, the bank's reason and possible fee · Pay it now / Skip this month (never Stop) · plan card unchanged, "one instalment behind" · RM: reduce instead of stopping; nothing changes unless you say so · Learn. Mandate variant: renew before (date) | Retry paid within 3 days; the SIP not stopped |
| **S8** Needs money now | A planned or unplanned expense; one information screen reached from the portfolio or plan card, not a homepage | Torn, under pressure → I met it without wrecking the plan | Withdraw ₹X: where it comes from, exit load and tax in rupees per source, the date it lands, the loss locked in if any; near-term pot is the default · Confirm · Talk to Ananya first · then no friction | Expense met from the pot; no SIP stopped; cost shown before the click |
| **S9** Market fell, first real drop | First time the money goes down; the state that decides the relationship | Anxious; urge to stop or sell → steady, my plan is intact | Information & announcements: market vs you on the same date, rupees first, why yours fell less, what the SIP bought, "Nothing to do. Ananya will call if that changes." See why: past falls and recoveries as history · plan card · RM calls first-time-drop and high-risk investors this week · one information screen before any redemption | SIP continues 30 days after; no panic redemption |
| **S10** Settled, nothing new | Plan running, between reviews | Settled → still settled | Plan card as the calm hero · Information & announcements: the monthly story (markets vs you, what we reviewed, your RM, to do: nothing) · Grow your plan: step-up once from month 6 · Learn. Otherwise silence | Monthly story opened; no opt-out, no uninstall |
| **S11** Lapsed, SIPs stopped | Holdings remain; stress or drift | Guilty, or drifted → welcome back, no judgement | "Your SIP has been paused since June. The ₹X in your plan is still invested. Restart at any amount, even ₹500 a month." · Restart at any amount / Nothing to do for now · plan card · RM: no questions asked; reduce, or restart on a different date. One goal-linked message a quarter | Restart within a quarter |
| **S12** Exited, zero balance | Moved out or never started; the account stays open | Decided; braced for a guilt trip → treated fairly | "Done. ₹X reaches your bank by Friday, 20 Mar." exit load and tax already shown; the units were held over a year · Download statements / Tell us why (optional) · where your money goes · invest-now quiet below the fold, "Whenever you're ready" | Money lands on the stated date; the door stays open |

Post-MVP (kept documented, not on MVP screens): goal-based cards (named goal, % funded, progress to a date) and the RM review card with the next review date and a question to bring.

The four-part copy for each state (what happened · what it means in rupees · why · what next) is in the journey map's journey table and reproduced in the register under HOME-*.

## 2. The 92 scenarios (Experience plan)

Format: id · scenario · investor mindset · our move · sample line (illustrative; names and numbers are examples) · note. "Held" means the sample uses a word or feature the MVP does not have; write the MVP-safe form.

### A. Discovery and first impression — welcoming, brief, zero pressure
- **A1** First open, no account · "Another app that wants to sell me funds?" · lead with the promise and how we work; explore before any sign-up · "Experts watch your money and tell you what they see. Look around first." · proof: how we pick funds in three lines, how we earn in one, SEBI and AMFI numbers. Screen: splash, trust markers in the footer.
- **A2** Browsing funds before KYC · curious, low commitment · full browsing with no KYC wall; "Speak to an expert" on every explore screen · "Want a second opinion on this fund? Ask us, no sign-up needed." · held: before the mobile OTP passes, answers only, no callback (CoC 4(i)).
- **A3** Arrives via RM, IFA or friend · trust borrowed · carry the referrer's context; name the RM · "Ananya from FundsIndia invited you. She'll be your point of contact."
- **A4** Switcher with a portfolio elsewhere · "Why move? What will I lose?" · free portfolio review via import before any ask to switch · "See what we'd change in your current portfolio. You don't have to move anything." · note: import copy should say "review" as well; review without KYC is a product ask, not settled.
- **A5** Arrives after a market headline · FOMO or fear · context first; never amplify · "Markets moved 3% today. Here's what that means for someone investing for 5+ years."
- **A6** Existing FundsIndia customer on the new app · "Where's my money?" · **MVP: blocked at sign-up (S0x)**; the new app cannot see the legacy book, so no fund counts · "Welcome, Priya. Everything you've invested is right where it was, in the FundsIndia app. Pick up where you left off." (product, 16 Dec 2026).

### B. Onboarding and KYC — reassuring and precise; every step says why we ask and how long is left
- **B1** Phone and OTP sign-up · "Will they spam me?" · minimum fields; say what we'll send · "We'll only message you about your money. No promotions unless you ask."
- **B2** Already KYC-verified · expects friction · detect and skip; make it feel fast · "Good news: you're already verified. You can invest in about 2 minutes." (MVP: "a few minutes").
- **B3** Not KYC-verified · unsure which route · **held: the Aadhaar-OTP quick route is not in MVP**; one route, "about 10 minutes, saved as you go".
- **B4** KYC on hold or rejected · frustrated, blames us · name the exact problem and the exact fix; offer a person · "Your PAN name has a middle initial your Aadhaar doesn't. Here's how to fix it in 2 steps, or we can call you." · never "rejected" in a subject line (doc 37).
- **B5** Drops off mid-KYC · distracted · save progress; one reminder, never a sequence · "You're 2 steps from done. Pick up where you left off."
- **B6** Risk profiling · wants to look like a good investor · scenario questions about feelings, not knowledge · "There are no right answers. This helps us avoid putting you in something that keeps you up at night."
- **B7** Disagrees with the risk result · feels boxed in · explain, let them choose, record it · "You can choose a higher-risk mix. Here's what a bad year could look like with it." (worst historical year, never a projection).
- **B8** Bank linking fails · annoyed, suspicious · exact reason, one retry, another account · "Your bank didn't confirm the account name. Try a different account." (held: cancelled-cheque upload is not the MVP path).
- **B9** Nominee · feels morbid · frame as protecting family; opt-out is a declared choice, never a default · "Make sure your family can claim this money without paperwork. Takes 1 minute." · [COMPLIANCE] opt-out wording.
- **B10** Consent asks · wary · in context, one at a time, each tied to an outcome · "Share your mutual fund statement so we can spot overlap across all your funds."

### C. First investment — confident guidance, crisp confirmations
- **C1** "I don't know what to invest in" · paralysed · horizon-led entry: when do you want the money? (MVP: the three horizon cards) · "What's this money for? When do you want it back?"
- **C2** Knows the fund · doesn't want second-guessing · don't block; light fit check · "Good pick for a 7-year horizon. Note: it overlaps 40% with a fund you already own."
- **C3** Picks a basket · "Why these funds?" · plain rationale with "see how we picked them" · "Three funds, chosen for steady returns and smaller falls. Here's how we picked them."
- **C4** Lump sum or SIP · fears the top · explain without predicting; suggest spreading · "Nobody can time the market. Spreading ₹5 lakh over 6 months lowers the regret if markets fall." · held: STP is post-MVP; any illustration is labelled an example and [COMPLIANCE].
- **C5** Large first ticket · wants a human check · offer an RM call before payment; never force · "This is a big step. Want 10 minutes with Ananya before you invest?" (never "adviser").
- **C6** Payment succeeds · "did it work?" · outcome first with exact dates · "Done. ₹25,000 is on its way to 3 funds. You'll see units by Wed, 26 Nov."
- **C7** Debited but order not placed · peak anxiety · proactive, own it, give a choice · "Your payment reached us but the order didn't go through. Refund by Fri, 28 Nov, or we place it today."
- **C8** SIP mandate set-up · confused by the limit · one line on the ceiling · "We set a ₹50,000 limit so future step-ups don't need a new mandate. We only debit your SIP amount."
- **C9** Waiting for units · "where's my money?" · live tracker, no silence · "The fund house has your money. Units will show by tomorrow evening."
- **C10** ELSS in the tax rush · rushed · make the 3-year lock-in impossible to miss · "This saves tax under the old regime. It's locked for 3 years from each investment date."
- **C11** First liquid fund · thinks it's a savings account · set expectations · held: instant redemption is not in V1; write "money back by (date)".

### D. Ownership and monitoring — matter-of-fact when fine; candid when not
- **D1** First SIP debited · "is this working?" · quiet confirmation tied to the plan · "First SIP done. ₹10,000 added to your plan." (goal % is post-MVP).
- **D2** Checking daily · reacting to noise · "since you started" by default · "Up ₹14,200 since you started in March." XIRR explained as "your real annual return".
- **D3** Negative in the first months · "did I make a mistake?" · normalise; show the extra units · "A dip in month 3 is common. Your last SIP bought 6% more units than your first."
- **D4** A fund trails its benchmark · "should I switch?" · research view; cost of switching · "Behind by 3% this year, mostly from its lower small-cap exposure. We're holding. Switching now would cost about ₹2,100 in tax." [COMPLIANCE]
- **D5** Allocation drifts · unaware · one action with the rupee amount · "Your equity has grown to 78% against a 65% target. Moving ₹40,000 to debt brings it back."
- **D6** Overlap or concentration · thinks they're diversified · show it plainly · "Your 4 large-cap funds hold mostly the same 30 stocks. You could hold one and get nearly the same result."
- **D7** Manager change, merger · alarmed by an AMC letter · our take with the notice · "This fund has a new manager. We've reviewed their record. Our view: hold, and we'll review in 6 months."
- **D8** Held fund moves to our exit list · unaware · reasoned recommendation with the cost to act · "We no longer recommend this fund. Here's why, and what we'd move to. Exit load ends on 12 Jan, so you may want to wait."
- **D9** Tax harvesting window · unaware · personal rupee benefit · "You can book ₹60,000 of gains tax-free before 31 March and reinvest." [COMPLIANCE]
- **D10** Dividend or unclaimed dividend · surprised · confirm; help recover · "We found ₹3,200 in unclaimed dividends in your name. Claim it in 2 steps." (post-MVP: AMFI flow integration).
- **D11** Plan on or off track · "am I OK?" · status and the one lever · held: needs the goal layer; MVP says "on track · next SIP (date)".
- **D12** Anniversary · annual review · "Your first year with us: ₹2.4 lakh invested, up 11%. Here's our review of your plan."
- **D13** Tax season · wants documents fast · self-serve statements · "Your capital gains statement for FY 2025–26 is ready. Share it with your CA in one tap."

### E. Market events — steady, empathetic, numbers first; we speak before they ask
- **E1** Sharp fall · fear; urge to stop · proactive card, market vs you on the same date; RM calls first-time-drop and high-risk investors · "Markets fell 8% this month. Your portfolio fell 5.2% as of 21 Nov. Your SIPs are buying more units now. We're not changing your plan, and here's why."
- **E2** Long bear market · fatigue · units accumulated; monthly reassurance · "You've bought 18% more units this year than last, at lower prices."
- **E3** Rally or highs · greed · grounded; no celebration · "Markets are at a high. Your plan doesn't change because of it."
- **E4** Theme frenzy, NFO · FOMO · existing exposure; no trending lists · "This new defence fund is popular. You already hold 6% in defence stocks through your current funds."
- **E5** Credit event in a debt fund · fear of losing capital · same-day, factual, their exposure · "A bond in your fund was downgraded. Your exposure is ₹1,800. Here's what happens next."
- **E6** Budget or tax change · "does this affect me?" · personalised impact · "The new rules change tax on 2 of your funds. On today's values, about ₹1,200 more a year. No action needed yet."
- **E7** Global shock, election day · glued to the news · short note, no predictions · "A volatile day. Nothing in your plan needs to change today. We'll write again if anything does."

### F. Goals and life events — personal, practical; never upsell in a hard moment
- **F1** Setting a goal · vague · held: the sample uses "assuming 11% a year", a projection; MVP uses the horizon and past results.
- **F2** Bonus or windfall · tempted to spend or go all-in · a split across horizons · "Got a bonus? Here's a split across your plans."
- **F3** Salary hike · lifestyle creep · step-up as the default · "A 10% yearly step-up. You can turn it off any time." (held: "4 years sooner" is a projection).
- **F4** Job loss · stressed; ashamed to stop · pause, not stop; emergency access; zero upsell · "You can pause your SIPs for up to 6 months. Your investments keep working. Here's how to reach your Safety Net pot fast if you need it."
- **F5** Marriage · merging finances · household view, nominee update (post-MVP family view).
- **F6** New child · education goal, guardian and nominee prompts · "Start a plan for Aarav. Even ₹2,000 a month adds up over 18 years." (no projected figure).
- **F7** Goal date approaching · sequence risk · move gradually to safer funds · "Your money is due in 24 months. We suggest moving ₹1.5 lakh to safer funds each quarter so a late fall can't derail it."
- **F8** Death of an investor · grief · human-led, one named case owner, no automated nudges · "We're very sorry for your loss. Meera will handle this with you personally. Here is the one list of documents needed."
- **F9** Retirement · needs income · SWP; held: "projected to last past age 90" is a projection.
- **F10** Needs cash but doesn't want to sell · torn · both options honestly (loan against funds is post-MVP).

### G. Service and the RM — personal, accountable; app and RM share the same facts
- **G1** First RM introduction · "is this a salesperson?" · a role, not a quota; the contact rhythm · "Meet Ananya, your RM. She checks your choices, reviews with you twice a year, and calls when markets move sharply." · held: "She's not on commission for any fund" (SD-24).
- **G2** "Should I…?" in the app · wants a direct answer · our view and reasoning; hand off when personal · "Our view: hold. Here's why. Want Ananya to look at this with you?" [COMPLIANCE]
- **G3** RM call done · forgets what was agreed · summary after every call · "From your call with Ananya today: we'll move ₹50,000 to debt; you'll add a nominee."
- **G4** RM changes · feels abandoned · warm handover · "Ananya has moved roles. Vikram has read your history and will call this week."
- **G5** Support ticket · expects to be ignored · expectation and owner · "Got it. Ananya will call you back within 4 business hours." (MVP: the ticket goes to the RM).
- **G6** Ticket delayed · irritated · update before the deadline passes · "We need one more day from the fund house. New date: Friday. Sorry for the wait."
- **G7** Complaint · wants to be heard · acknowledge, own, escalate; show the formal grievance path · "You're right to be upset. A senior manager will call you within 4 hours."
- **G8** Requests a callback · wants a person now · a specific time, not a window · "Ananya will call you at 6:30 pm today."

### H. Payments and mandates — neutral and blame-free
- **H1** SIP bounce · embarrassed · no shame; one-tap retry; the bank may charge · "This month's SIP didn't go through. Want to pay it now? Your bank may charge a bounce fee."
- **H2** Mandate rejected or expired · unaware · warn before the next SIP date · "Your bank mandate has expired. Renew it before 5 Dec to keep your SIPs running."
- **H3** Change SIP date, amount or pause · wants control · instant confirmation · "Done. Your SIP now runs on the 10th." (note: BSE allows amount edit only, planned Feb).
- **H4** Step-up · hasn't considered it · offer at set-up and on each anniversary · "Add a 10% yearly step-up? You can turn it off any time."
- **H5** Switch · wants to act on a view · exit load, tax and time out before confirming · "This switch costs ₹1,400 in exit load and about ₹2,200 in tax."
- **H6** STP or SWP · unsure · one line with their numbers (post-MVP).

### I. Redemption and exit — respectful, transparent; never harder than arriving
- **I1** Partial withdrawal for a planned need · practical · the most tax-efficient units · "Withdrawing from these units avoids exit load and saves about ₹900 in tax."
- **I2** Withdrawal during a fall · panic · **one information screen, no more**: the loss locked in, the horizon, an offer to talk, then no friction · "Selling now locks in a ₹38,000 loss. Your money is due in 9 years. You can still go ahead, or talk to Ananya first."
- **I3** Full exit · braced for a guilt trip · graceful; reason optional and after confirmation; statements kept · "Done. Your money will reach your bank by Fri, 28 Nov. Your statements stay available here."
- **I4** Exit load or tax applies · always before confirmation, in rupees · "You'll pay ₹600 exit load (1% on units under a year old) and about ₹1,900 tax."
- **I5** Instant withdrawal from a liquid fund · held: not in V1; "Withdraw Anytime" flow, money back by date.
- **I6** Withdrawal delayed · "where's my money?" · who is holding it and a new date · "The fund house is taking an extra day. New date: Mon, 1 Dec."
- **I7** Stopping a SIP · cash crunch or doubt · offer a pause once; reason optional; stop immediately if confirmed · "Want to pause for 3 months instead? Or stop: it's done right away."

### J. Dormancy and win-back — light, value-first; dormant with running SIPs is a success
- **J1** No visit in 60+ days, SIPs running · content · leave them alone apart from the monthly story.
- **J2** All SIPs stopped, holdings remain · drifted or stressed · one goal-linked message a quarter; no guilt · "Your plan has been paused since June. Restart at any amount, even ₹500."
- **J3** Zero balance, account open · left or never started · value-first content twice a year at most · "Here's what a ₹3,000 SIP started a year ago would be worth today, with its ups and downs." (past performance, labelled).
- **J4** Moved money out · decided · optional exit question, no guilt · "Sorry to see your money go. Mind telling us why? It takes 10 seconds and is entirely optional."

### K. Special cohorts and failure states — extra care
- **K1** NRI · compliance anxiety · **MVP: exit screen and a ticket to one RM**; "We can't open an NRI account in the app yet. {RM name} will call you within {1 working day} to help offline."
- **K2** Minor turning 18 · post-MVP (AMJ).
- **K3** Senior investor · wary of fraud · "We'll never ask for your OTP on a call. If anyone does, hang up and call us."
- **K4** Low financial confidence · glossary in context · "NAV is the price of one unit. You don't need to track it daily."
- **K5** Large portfolio · route to private wealth · "Given the size of your portfolio, a senior RM will look after you personally."
- **K6** Joint holders · post-MVP (Feb).
- **K7** App downtime or stale data · honest status with the last-updated time · "Prices are from 21 Nov, 9:40 pm. Today's update is running late."
- **K8** Holdings don't match their statement · distrust · own it, show the gap, fix with a deadline · "We show 2 fewer funds than your fund-house statement. We're fixing it by Wednesday."
- **K9** Suspected fraud · fear · instant freeze; human within minutes · "We've paused withdrawals on your account. A security specialist is calling you now."
- **K10** Import fails · wasted effort · exact reason, retry · for the MFCentral path: "Two folios are missing because they hold an old mobile number. Fix it in 2 minutes, tracked by SRN."

## 3. The engagement model (what gets sent at all)

Four layers: the home view (always on, calm when nothing is happening); the **monthly story** on the same day each month (the engagement spine: markets vs you, what we reviewed, your RM, at most three actions, what's coming); event-driven moments (transactions, falls, drift, tax windows, never a marketing calendar); and the RM (a rhythm by segment plus calls triggered by E1, I2 and F4). Nudges: at most two non-transactional pushes a week, quiet period 9 pm to 8 am, every nudge shows its value in rupees or time, three ignored nudges of a type stops that type, no promotional content without opt-in, NFOs never pushed.
