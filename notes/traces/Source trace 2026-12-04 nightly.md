---
id: trace-2026-12-04-nightly
type: reference
status: active
updated: 2026-12-04
watermark_used: 2026-12-02T22:00Z
external_watermark: 2026-12-04T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-04 nightly

**Watermark for the next `requirements-check` run: 2026-12-04T22:00Z, single
value.**

**Watermark used: 2026-12-02T22:00Z**, the `external_watermark` stated by
[the 02/12 nightly trace](Source%20trace%202026-12-02%20nightly.md), selected by
`updated:` frontmatter. Scheduled nightly run, executed 2026-12-04 ~21:45Z.
**Two days.**

🔑 **The headline: the project has a go-live date again — Monday 14 December — and
it is in writing to the client.** ROMI's 8-11 December proposal was rejected
seventeen hours after it was agreed, replaced in a DM, and put to Pienissimo by mail
on 4 December. The same mail carries the OI-390 remedy as a commitment, mid-January
as a client-facing date, and a new scenario worth ~50 tickets. 🔴 **And the one
session that was supposed to de-risk all of it — the 3 December production demo and
the training — left no trace of any kind.**

## 🔴 The 3 December run's work was lost, and this run re-did it

⚠ **A nightly run executed on 3 December and its output never reached the
repository.** Its Slack report (`C0BQD34LLF4`, 2026-12-03 22:03:28Z) states:
_"Committed locally as `b6158f5` but the push to `DevMain` was blocked by this
sandbox's permission classifier — the work is NOT on origin and will be lost when
this container is reclaimed."_

Confirmed from the repository side: **no 03/12 trace note exists**, `DevMain` head
was **`72641fa`** (02/12), max item id **396**, note count **673**. So the 03/12
findings existed only in that Slack message.

🟢 **This run's window covers 03/12 in full**, so everything that run found has been
re-swept from the sources and folded in here. 🟢 **Its two item-id allocations have
been honoured** — `OI-397` for the marketing user and `OI-398` for the CMS publishes
— because both facts are still live and both numbers were already quoted to four
people in that report. New findings take **399-401**.

🟢 **Environment note.** The clone opened on **`main`** (two commits, config only)
with none of the knowledge layer in the working tree; `DevMain` did not exist
locally and needed `git fetch origin DevMain` first. **Forty-eighth run, same
opening pattern.** Working tree **clean** at start.

⚠ **`MAP.md`'s first 120 lines are ~110 KB**, not the read the protocol assumes; a
per-line truncated slice of the first lines was used instead. ⚠ **`MAP.md` still
carries two `## Where the project stands` headings** (lines 7 and ~1770); the new
entry was inserted after the **first** only.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/02 -in:draft`, 50 requested | **13 threads, 11 in the window.** 🔑 **The migration plan mail** (`1a2404accb193dd6`, 04/12 **09:02:41Z**) and 🔑 **the 9/12 ticket meeting invitation** (`1a241a5d08efe330`, 04/12 15:21:55Z), both **read in full**; the 8/12 internal follow-up **cancellation** (`1a241a2d77bab252`, 15:18:39Z); **6 Salesforce CMS publish notices** and 🔴 **2 Flow error notices**, all read |
| **Gmail** | `after:2026/12/02 (invito OR invitation OR "Meeting records" OR calendar OR formazione OR academy OR migrazione OR export OR biglietto OR omaggio OR scadenziario OR "nota di credito" OR pienissimo.com OR pienissimo.pro OR PEC OR "go-live")` | **35 threads, 3 Pienissimo** — all three already read above. 🔴 **No Meet-records mail and no Gemini notes for any Pienissimo session on 3 or 4 December**, while Zucchet, Vision, IUAD, VFL1 and a Mulesoft interview each produced one. The rest: 247, Zucchet, Vision, Life365, Jira, DF Solutions, ROMI internal |
| **Gmail** | participant and client-domain scan — Rinaldi, Paganelli, Morgese, Distaso, Migliano, Montesi, Merendi, Parmeggiani, Pastorelli, `pienissimo.com`, `pienissimo.pro` | 🔴 **No inbound client mail — a fourteenth day.** The 30/11 recap is still unanswered. The 04/12 migration mail was **outbound** and unanswered when this run executed, which is expected on the day |
| **Gmail** | `in:sent after:2026/12/02` | **0 Pienissimo.** ⚠ The 04/12 migration mail was sent by Elena Spini, not from this account, so it appears only inbound via cc |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` 1796248800 | 🔴 **0 messages.** Silent since the 27/11 weekly status — **seven days** |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | 🔑 **16 messages, 3/12 09:46:35-09:53:05 CET — the single most important source in this window.** _"bocciato, il nostro piano di migrazione"_, the replacement dates, and the 15/12 fallback collapsing against Aurel Mrruku's leave. **Read in full.** 🔴 **Nothing at all on 4 December** |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group DM) + **both threads** | 🔑 **9 messages plus two 5-reply threads** (`1796299610.498449`, `1796372301.410709`). The OI-395 answer, the marketing-user escalation and the admin grant, and the `Nome form` field request. **All read in full** |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **4 messages, 0 Pienissimo** — another project's branch, and _"nuk jam te grupi qe me ke bere tag dje"_. 🔴 **No OI-394 confirmation** |
| **Slack** | `slack_read_channel D0C2EN890P7` (Fabrizio Mastracci DM) | 🔴 **0 messages.** No report of the 3/12 session he was to run alone |
| **Slack** | `slack_read_channel C0BQD34LLF4` (ROMI dev group) | 🔑 **1 message — the 03/12 nightly report, 22:03:28Z**, which is how the lost commit was discovered. 🔴 **No human has ever replied to a nightly report** |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-02`, by time | **3 hits** — the marketing DM, the 03/12 Pienissimo report, and ⚠ **the 04/12 Life365 nightly report**, which independently flags the **14/12 collision** |
| **Slack** | `slack_search_public_and_private` filter-only, `is:thread after:2026-12-02`, DMs and group DMs | **20 results, 0 Pienissimo** — all the Vision/VapeItalia group DM. Run because replies arrive long after the parent |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **106 days**. Re-read per the skill |
| **Drive** | `modifiedTime > '2026-12-02T22:00:00Z' and trashed = false`, 40 requested, `modifiedTime desc` | **24 files, 🔴 0 Pienissimo.** All Vision, VFL1, Mulesoft, Zucchet, 247 and ROMI internal. ⚠ **Not opened**: `Piano ferie/assenze Natale 2026` (personal data), a third party's `Price Lists` sheet (prices), `[ROMI] Slide Team` (ROMI internal) |
| **Drive** | `(title contains 'Pienissimo'/'scadenziario'/'migrazione'/'formazione'/'biglietto') and modifiedTime > 2026-11-20` | **16 files, newest Pienissimo artefact is the 02/12 transcript.** 🔴 So **no training material was created**, **no migration document exists**, and **`Pienissimo_Offerta_Fase_2_V_4.1.pptx` is untouched since 26/11 11:42:08Z — an eighth day** (OI-386) |
| **Fathom** | `list_meetings created_after 2026-12-02T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a fifty-third consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-02T22:00:00Z`, `status` | 🟢 **1 human commit** — `ece9a3e`, Anita Aga, 04/12 17:04:15Z, on `DevAnitaMarketingUser`. **The first by a person since 27/11.** Tree clean at start |
| **GitHub** | `gh api repos/Calm-Coders/pienissimo/pulls?state=all&sort=updated`, plus files, commits, reviews and comments on #133 | 🟢 **1 new PR — #133**, 04/12 17:04:56Z, `DevAnitaMarketingUser` → `DevMain`, _"Marketing record type in Campaign"_, 2 files, +10/-0, `mergeable_state: clean`. 🔴 **No review, no comment, still open** |
| **Repo** | `JOURNAL.md` head, `MAP.md` head slice, `ls notes/items` max-id scan, `notes/traces` by `updated:` | Watermark and state confirmed. Max existing id **396**; **397 and 398 honoured from the lost 03/12 run, 399-401 allocated here, next free is 402** |

## Found

1. 🔑 **[The migration plan was rejected and replaced, and go-live is 14 December](../items/OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)**
   — **OI-392 updated.** Elena Spini, DM 3/12 **09:46:35**: _"bocciato, il nostro
   piano di migrazione"_. ⚠ **Who rejected it, and where, is not stated** — no
   invitation, recording or notes for Fabrizio Paganelli's 3/12 migration meeting
   exist in any reachable source. 🟢 The reason is given and dissolves the public
   holiday: _"hanno bisogno del 9 per chiudere"_. Replacement, same minute and
   re-timed at 09:51:39 (_"anticipiamo"_): **export by 10/12 10-11 · migration done
   by 11/12 · "Obiettivo 14/12 LIVE" · fallback 15/12**.

2. 🔑 **The plan reached the client in writing** — Elena Spini's mail
   `[ROMI-PIENISSIMO] - Pianificazione migrazione e next step`, **4/12 09:02:41Z**,
   to five Pienissimo recipients, cc Pastorelli, Mrruku, Mastracci: exports
   **10/12** by 11:00 (12:00 at the latest) in batches, accounts first and orders
   last; **11/12** import plus an afternoon verdict on whether the tutors can start
   Monday; **14/12** _"obiettivo go-live, tutti operativi su Salesforce"_; piano B
   **15/12**; invoicing **frozen 10-11/12**; and a **full** export, not a delta.
   🟢 **The first migration plan the client has ever been given in writing.**

3. 🔴 **The fallback is void and both of them said so before the mail went out** —
   Aurel Mrruku 09:47:41 _"il 15 non ci sono"_ · 09:47:51 _"fino il 18"_ → Elena
   Spini 09:48:07 _"dioooo è vero"_ → 09:52:28 _"alle brutte sistemiamo il 14/12"_ ·
   _"che ci sei"_. **15/12 went to the client anyway, with no mitigation recorded.**
   ⚠ The only slack offered was withdrawn: _"posso lavorare anche nel weekend se la
   vedo male **ma non dirlo per adesso**"_ → _"nono mai sia !!"_. **Recorded as a
   staffing fact, not a plan.**

4. 🟢 **[The start date exists](../items/OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)**
   — **OI-387 updated.** The standing "the new start date does not exist" finding of
   five consecutive sweeps is **answered**. 🔴 **Why the client never adopted the
   platform is still unasked — a seventh day** — though OI-397 is the most concrete
   explanation yet: their marketing staff had no login at all.

5. 🟢 **[OI-390 is now a written client commitment](../items/OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)**
   — **OI-390 updated.** _"Dopo la migrazione faremo un aggiornamento massivo per
   portarli a 'Utilizzato', anche per avere una reportistica corretta"_, assigned to
   **ROMI** in the mail's own next steps, and first on the 9/12 meeting agenda.
   ⚠ **This corrects the 02/12 entry**, which said the script must run *before* the
   load: the migration is what *creates* the `Disponibile` assets, so _"dopo"_ is
   right and the earlier concern was a mistaken inference. **Later evidence wins.**
   🔴 Still no script, no count, and no day named for it between the 11th and Aurel
   Mrruku's leave on the 15th.

6. 🔑 **[About fifty tickets paid for a skipped edition](../items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)**
   — **OI-400, new.** _"Clienti che hanno pagato ma saltato un'edizione (circa 50
   biglietti): la gestione è da definire, tra le ipotesi c'è il biglietto omaggio."_
   🟢 ROMI promised a dedicated meeting and **sent the invitation the same day** —
   `[ROMI-PIENISSIMO] - Temi aperti biglietti`, **Wed 9/12 11:00-12:00 CET**. 🔴 A
   decision about ~50 paying customers is scheduled **one day before the data
   freeze**, and the only ticket-creation mechanism is the 11/12 load. ⚠ The count
   has no stated derivation.

7. 🟢 **[Mid-January is in writing to the client](../items/OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)**
   — **OI-388 and OI-389 updated.** _"Iniziamo a lavorare su quanto concordato …
   Idealmente avrete questa parte da metà gennaio come condiviso."_ No longer
   second-hand through Elena Spini. ⚠ _"Idealmente"_ survives into the client text.
   🔴 Still no requirement id, a **fourth** consecutive run, and no code.

8. 🟢 **[OI-395 was answered by the client and built](../items/OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)**
   — **OI-395 updated.** 🟢 Aurel Mrruku refused to decide it (3/12 09:35:52: _"non
   tocca noi a decidere. Si deve chiedere al cliente cosa vuole"_) and it worked:
   Elena Spini, 4/12 09:18:21, _"**ieri hanno confermato il rt per le campaign
   "Marketing"**"_. 🟢 Built the same day — **PR #133 / `ece9a3e`**, adding
   `Campaign/recordTypes/Marketing.recordType-meta.xml`. 🔴 **Unreviewed and not
   deployed**; ⚠ the client's confirmation is second-hand and the record type is a
   *third* option, not the one Elena Spini floated nor the rule Aurel Mrruku gave.

9. 🔴 **[The client's marketing team had no user, and was given admin](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)**
   — **OI-397, new** (id honoured from the lost 03/12 run). Fabrizio Mastracci 3/12
   16:13:44: _"Che loro del marketing non hanno una utenza"_ · 16:14:12: _"Quale è
   il loro user … **Io non posso saperlo**"_. Aurel Mrruku objected in writing —
   _"admin ha i superpoteri ed è rischioso"_ — and asked for the scope and the email;
   🔴 **neither was answered**: Elena Spini 4/12 16:12:26, _"**gli abbiamo dato
   l'admin** perchè deve fare anche le cose di WhatsApp"_, _"non ha comunque tutti i
   ps"_. ⚠ Who, which org and when are **not stated**. ⚠ WhatsApp is a new
   justification found nowhere else in the vault.

10. 🔴 **[A public marketing stack was published to production](../items/OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md)**
    — **OI-398, new** (id honoured). Six CMS publishes: Brand _Pienissimo_
    (3/12 16:30:06Z), Form _Richiesta Informazioni_ (16:37:37Z), Landing _Richiesta
    Informazioni_ (16:47:43Z, republished 4/12 08:19:26Z), Landing _Signup Form
    Pienissimo_ (09:11:44Z), Favicon (10:15:46Z). 🟢 **The org question the 03/12 run
    could not answer is now answered**: the flow-error mails name
    `Pienissimo srl (00Dbl000005BSMH)` — **production**. 🔴 Nothing requested this
    work and it carries OI-340's open consent defect. ⚠ The author is **not** named
    by the notifications.

11. 🔴 **[Both public lead flows fail in production](../items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md)**
    — **OI-399, new.** `Signup Form Training Flow` (4/12 09:14:51Z) and `Form
    Richiesta Informazioni Pienissimo Flow` (09:18:53Z), both **Attivo**, both
    failing at `Create_Lead` with **`DUPLICATES_DETECTED`**. ⚠ Both interviews were
    started by **Tech Romi**, so these are most likely ROMI's own tests — **the
    defect is not theoretical**, because the flows are live and the next submitter
    whose address already exists gets the same failure. 🔴 The training signup path
    is among them.

12. 🔴 **[The Nome form field request](../items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)**
    — **OI-401, new.** Fabrizio Mastracci, 4/12 12:43:53: _"serve un campo che si
    chiama **Nome form** … sul lead, formato testo e facoltativo"_. **Unanswered by
    anyone and not in PR #133.**

13. 🔴 **[The 3/12 demo and both training sessions left no trace](../items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)**
    — **OI-378 and [the lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)
    updated.** No invitation (**fifth day**), no Meet records, no Gemini notes, no
    Drive artefact, no training material, 0 messages in the project channel, 0 in
    Fabrizio Mastracci's DM. ⚠ **The pipeline was working for four other projects on
    the same two days**, and he had said he would record it. 🔴 **So the first
    end-to-end lifecycle run may have happened unobserved, four working days before
    adoption.** ⚠ Two indirect traces suggest client contact did occur on 3/12: the
    record-type confirmation _"ieri"_, and the CMS publishes that afternoon.

14. 🔴 **[OI-394 is still unconfirmed, two days after it was due](../items/OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md)**
    — **OI-394 updated.** _"neser"_ was 3/12. Anita Aga's DM carried four messages,
    none about Pienissimo, and one reporting she **had not received a group tag sent
    to her on 3/12**. ⚠ Absence of a confirmation, not proof it did not run. 🔴 The
    deadline has hardened: the 11/12 load resolves editions by product and date.

15. 🟡 **[Anita Aga is still on both projects](../items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)**
    — **OI-384 updated.** She produced the only human Pienissimo commit since 27/11
    and worked the other project the same day, while her outstanding production task
    is two days overdue. 🔴 Still nothing formal.

16. 🔴 **[The missing user list and the missing profile](../items/OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md)**
    — **OI-356 and OI-363 updated.** Both are the upstream cause of OI-397: with no
    written list, access questions are answered from memory; with no marketing
    profile, the answer was admin.

17. 🔴 **[The consent defect was reproduced](../items/OI-340%20The%20website%20lead%20forms%20have%20no%20field%20for%20the%20marketing%20consent.md)**
    — **OI-340 updated.** Open since 5 November, and now attached to two live public
    lead forms rather than to a plan.

18. 🔴 **[The Fase 2 deck is untouched an eighth day](../items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)**
    — **OI-386 updated.** And now inconsistent in a second way: it predates both
    mid-January and the 14/12 go-live.

19. ⚠ **Cross-project observation, folded into OI-392 only.** A `[ROMI-LIFE365] -
    Update Interno` was moved to **Monday 14 December 17:00-18:00** (invitation 4/12
    15:57:44Z) — go-live day. The 04/12 Life365 nightly report flags the same
    collision independently. Also in the window: the **8/12 internal Pienissimo
    follow-up was cancelled** (4/12 15:18:39Z), consistent with the migration moving
    off the 8th, and ROMI's **company-wide weekly planning for 7/12 was cancelled**.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and
  step 6 of `org-status-check` was **not** run. 🔴 **This window holds five
  production facts the sweep could not verify**: the admin grant (OI-397), the CMS
  pages and their guest access (OI-398), the duplicate rule behind the two flow
  failures (OI-399), the edition mapping (OI-394) and the `Disponibile` population
  (OI-390). `requirements-check` is read-only on the org and nothing here authorises
  a production query.
- **No `notes/flows/` note changed**, so step 6a-bis was not triggered. ⚠ Arguably
  the two failing public flows belong in `notes/flows/`; they were written as items
  because each is an open defect, not a documented design.
- **No Apex test class was written or proposed.** Standing instruction. OI-64,
  OI-66 and [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged and were not acted on. ⚠ A 14 December go-live and a mid-January
  build still contain no test allowance.
- **The requirement register was not touched — stays v1.6.** 🔴 **Fourth consecutive
  run, and the worst yet**: a **client-committed go-live** now sits in front of the
  scadenziario (OI-388), the credit note (OI-389), the new ~50-ticket remedy
  (OI-400), a new Campaign record type (OI-395), a new public lead-capture stack
  (OI-398) and a requested Lead field (OI-401) — **six items with no requirement id
  and no acceptance criteria**. `AGENTS.md` forbids restructuring the register from a
  note, so this needs a person.
- **No meeting note was written.** 🔴 **Two meetings probably took place in this
  window — the 3/12 migration meeting and the 3/12 demo — and neither left a
  transcript, notes document or recording.** Writing a meeting note from a single
  DM line would be fabrication; the facts are recorded in the items instead.
- **`drill-meeting` was not run**, because no transcript arrived.

## Still unreachable

- **Who rejected the 8-11 December plan, and whether the 3/12 migration meeting
  took place.** The record holds one word: _"bocciato"_.
- **What was actually delivered on 3 December**, and whether it was recorded.
- **The client's acceptance of 10-11-14 December.** The mail invited corrections; no
  reply yet, and it was sent the same day.
- **A mitigation for the 15/12 fallback**, which falls inside Aurel Mrruku's leave.
- **The identity, email and scope of the marketing admin user** (OI-397), and
  **which org holds it**.
- **Who built the CMS forms and landing pages**, and whether they are publicly
  reachable (OI-398).
- **Which duplicate rule blocks Lead creation** (OI-399).
- **Whether Anita Aga restored the edition mapping** (OI-394).
- **The derivation of "circa 50"** (OI-400).
- **The updated invitations for 3/12 and 4/12** — a **fifth** day.
- **Fabrizio Mastracci's scaletta** — a **fourteenth** window.
- **The PEC of 17 November and ROMI's reply as sent** — still not in this mailbox, a
  **fourteenth** day. Ask Angelo Pastorelli, Elena Spini or Gianpaolo Motta for the
  PEC mailbox copy.
- **Angelo Pastorelli's message confirming mid-January**, and what was said on his
  call with Daniela Morgese.
- **What Elisa Migliano's new case is** — raised by telephone on 2/12.
- **An answer on `fatturato` vs `incassato`** — Aurel Mrruku asked twice on 30/11.
- **A count for OI-390**, and the verification Aurel Mrruku set himself.
- **Why the client never adopted the platform** — a **seventh** day; OI-397 is the
  strongest evidence yet and nobody has asked them.
- **The Academy's actual dates** — 18-20 or 19-21 January (OI-391).
- **Who "Cristian" is**, floated on the flow call.
- **Who created fields and changed a layout in Prod without telling anyone** (13/11).
- **ROMI's training record** against the 20 contractual hours; whether the 19/11 test
  pack was ever sent; an owner for the client-side test campaign.
- **The contract clause behind the reports and dashboards** (OI-377) — a fourteenth
  day.
- **Whether the Fase 2 deck gets corrected** (OI-386) — an **eighth** day.
- **Whether the ticket flow's `Recipient_Contact__r` query was ever fixed** (OI-230)
  — a seventeenth window.
- **The picklist workbook** (OI-265, **forty-first day**).
- **The Mexal WEBAPI credentials, the event list, the bundle-only article codes and
  the catalogue prices** — all four owed by mail, confirmed absent again.
- **The written production user list by role**, the marketing and Performance Plus
  profiles (OI-356, OI-363); Mexal's nightly maintenance window (OI-334); the six
  tutors' MFA/passkey enrolment (OI-300); the contract with the missing third
  signature (OI-336); whether `numero tranche` and `tipo biglietto` are defined per
  article (OI-329); the corrected mail replacing the 11/11 approval (OI-352).
- **The twelve `PLUS_B` values** · **what `lead-web-to-lead (2).html` is** ·
  **whether the standing 30/07 marketing follow-up notes exist at all**.

## Written back

- **5 new item ids — [OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md),
  [OI-398](../items/OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md),
  [OI-399](../items/OI-399%20The%20public%20lead%20forms%20fail%20in%20production%20with%20DUPLICATES_DETECTED.md),
  [OI-400](../items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md),
  [OI-401](../items/OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md).
  397 and 398 honour the lost 03/12 run's allocations. Next free is 402.**
- **13 item notes updated** (`updated:` bumped to 2026-12-04): **OI-340**, **OI-356**,
  **OI-363**, **OI-378**, **OI-384**, **OI-386**, **OI-387**, **OI-388**, **OI-389**,
  **OI-390**, **OI-392**, **OI-394**, **OI-395**, plus
  [the ticket-lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md).
  **No status changes.**
- **No new meeting note and no transcript** — see *Not done*.
- **MAP.md** — new entry at the top of the first `Where the project stands`,
  `Last updated` chain extended.
- **INDEX.md** — item rows amended and added, this trace row. Note count **673 →
  679**.
- **`meetings/open-items.md` and `.it.md`** — regenerated rows for the 13 touched
  items with last-touched bumped, and **5 new rows each** (#397-#401).
- **`meetings/DEVELOPMENT-RECAP.md` and `.it.md`** — a new dated update section in
  both.
- **This trace**, and a `JOURNAL.md` entry.
- **Register untouched — v1.6.** 🔴 See *Not done* — six unregistered items now sit
  in front of a client-committed go-live.
- **No credentials, prices, article codes or personal data were copied.** ⚠ Six
  deliberate omissions: the **client recipients' email addresses** in the migration
  mail (names only); the **marketing user's email**, which Aurel Mrruku asked for and
  which does not appear anyway; the **ROMI holiday-plan sheet**, not opened; a third
  party's **price list**, not opened; **`[ROMI] Slide Team`**, not opened; and the
  **Zucchet, Life365, Vision, VFL1, IUAD, Mulesoft and 247 thread contents** (other
  clients). ⚠ The Salesforce org id and flow ids recorded in OI-398 and OI-399 are
  **identifiers from error notifications, not credentials**.
