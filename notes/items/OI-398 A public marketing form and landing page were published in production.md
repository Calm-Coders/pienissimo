---
id: OI-398
type: open-item
status: open
owner: Fabrizio Mastracci
with: Aurel Mrruku, Elena Spini
org: ROMI
raised: 2026-12-03
updated: 2026-12-09
depends_on: [OI-340]
blocks: []
severity: high
uncertain: the CMS notifications name neither the org nor the author, so authorship is inferred from who was running the marketing work that week and is NOT established. The org IS established, but indirectly - the two flow-error mails of 4/12 name "Pienissimo srl (00Dbl000005BSMH)" for the flow behind the published form. Whether the pages are reachable by the public, and whether any real visitor has submitted them, is unknown
source: Gmail threads 1a23cbde2d805bb6, 1a23cc4c4bc7d1cf, 1a23cce002fa10e1 2026-12-03
also_source: Gmail threads 1a2402306a84551e, 1a24052e653b7294, 1a2408d8979292c3 2026-12-04; Gmail thread 1a2405975355ff6d 2026-12-04 09:18:53Z
---

# OI-398 - A public marketing form and landing page were published in production

**A complete public-facing lead-capture stack — a brand, two forms, two landing
pages and a favicon — was built and published to the Pienissimo production org on
3 and 4 December. No source read by any sweep asks for this work, no note
specifies it, and it carries the open consent defect from
[OI-340](OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md).**

## What was published, and when

Salesforce CMS notifications to the ROMI project mailbox. Times are the mail
timestamps:

| When (UTC) | Artifact | Type |
| --- | --- | --- |
| **03/12 16:30:06** | _Pienissimo_ | Brand |
| **03/12 16:37:37** | _Form Richiesta Informazioni Pienissimo_ | Form |
| **03/12 16:47:43** | _Landing Richiesta Informazioni Pienissimo_ | Landing Page |
| **04/12 08:19:26** | _Landing Richiesta Informazioni Pienissimo_ | Landing Page (**republished**) |
| **04/12 09:11:44** | _Signup Form Pienissimo_ | Landing Page |
| **04/12 10:15:46** | _Favicon Pienissimo_ | Image |

🟢 **This is the only build activity of its kind in the window**, and it is the
first sign since 27 November that marketing work is being done rather than
discussed.

## 🟢 The org is production, established indirectly

The CMS notifications themselves name no org. ⚠ **The flow-error mails of 4
December do**, and they close the question:

> _"Organizzazione: **Pienissimo srl (00Dbl000005BSMH)**"_ — for the flow
> `Form Richiesta Informazioni Pienissimo Flow`, which is the flow behind the form
> published at 16:37:37Z on 3 December.

🔴 So this is **Pienissimo Production**, not a sandbox. See
[OI-399](OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)
— both of these forms' flows are **active and failing**.

## 🔴 Why it is an open item and not just progress

1. 🔴 **Nothing requested it.** No meeting note, no tracker row, no requirement id
   and no message in any swept source asks for a public information-request form, a
   signup landing page or a Pienissimo brand in the CMS. It appeared.
2. 🔴 **It inherits [OI-340](OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md)**,
   open since **5 November**: the website lead forms have no field for the marketing
   consent. These are new public lead forms, built while that defect is open, and
   nothing in the record says the consent field was added to them.
3. ⚠ **The author is not named.** The notifications carry no author. Fabrizio
   Mastracci is recorded as owner here because he was running the marketing
   workstream and asked for the related Lead field the same day
   ([OI-401](OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md))
   — **this is an inference, not an attribution.**
4. ⚠ **Its relationship to the 3 December training is unestablished.** The sessions
   left no trace at all
   ([OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)),
   and the first three publishes land at 16:30-16:47Z on 3 December, hours after the
   10:30-11:30 CET slot. They may be the output of that day's work or unrelated to
   it; nothing says which.

## 🔴 What is owed

- **Who built this and under what instruction.**
- **Whether the pages are publicly reachable**, and whether the guest access they
  need was granted deliberately.
- **Whether the marketing consent field exists on these forms**
  ([OI-340](OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md)).
  Publishing a public lead form without it is the exact defect that note describes.
- **A requirement id.** This is net new functionality in production with no entry in
  the register.
- ⚠ **An org inspection.** Everything here comes from notification mail; the pages
  and their guest access have **not** been looked at.

## 🔴 2026-12-09 - a third page, published as a copy, with the defects unfixed

**Salesforce CMS notified a new publication at 9 December 18:51:35Z:**

> _Your Form "**Copia di Pienissimo Pro - Form Home**" was published successfully._

🔑 **The name is the finding.** It is a **copy** of the Pienissimo Pro home form —
so the public lead-capture stack is being extended by duplication while every
question this note asks is still open: who builds it, whether the pages are publicly
reachable, whether the marketing consent field is on them
([OI-340](OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md)),
and whether the flows behind them work
([OI-399](OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md) —
still failing on `DUPLICATES_DETECTED`, and its root-cause question was asked eight
minutes **after** this form went live and left unanswered).

🔴 **Five days before the client adopts the platform**, and on the eve of the full
data load, net-new public functionality is going into production with no commit, no
PR, no requirement id and no org inspection. ⚠ As with the first three notifications,
the mail names **neither the org nor the author**, so authorship remains inferred and
not established.
