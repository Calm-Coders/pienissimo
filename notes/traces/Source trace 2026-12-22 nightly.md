---
id: trace-2026-12-22-nightly
type: reference
status: active
updated: 2026-12-22
watermark_used: 2026-12-21T22:00Z
external_watermark: 2026-12-22T22:00Z
account: a.mrruku@romicompany.com
---

# Source trace 2026-12-22 nightly

**Watermark for the next `requirements-check` run: 2026-12-22T22:00Z, single value.**

**Watermark used: 2026-12-21T22:00Z**, the `external_watermark` stated by
[the 21/12 nightly trace](Source%20trace%202026-12-21%20nightly.md), selected by `updated:`
frontmatter. **One day** — Tuesday 22 December. Scheduled nightly run, executed
2026-12-22 ~21:35Z.

🔑 **A good day with two bad findings underneath it.** The WhatsApp question two ROMI people
could not answer was answered and built in one afternoon by a third who is not on the
project. Meanwhile a tutor found that the ticket availability rule the client's own
administration wrote in August does not hold in production, and the Academy lead form was
found to have been dropping conversions silently since 18 December.

🟢 **Environment note.** The clone opened on **`main`** (config only) with none of the
knowledge layer present; `DevMain` did not exist locally and needed `git fetch origin`
first. **Fifty-ninth run, same opening pattern.** Working tree **clean** at start,
`DevMain` at **`0a40e6a`** — the previous nightly commit, with no human work on top of it.

⚠ **`MAP.md`'s first 130 lines are ~145 KB**, not the read the protocol assumes; a
byte-capped slice was used. ⚠ The `requirements-check` skill still cites **"step 6a-bis" of
`org-status-check`** for regenerating the Flows page and **no such step exists** in that
file — pre-existing documentation defect, reported for an **eleventh** run, not fixed.

## Sources searched

| Source | Query / scope | Result |
| ------ | ------------- | ------ |
| **Gmail** | `pienissimo after:2026/12/21 -in:draft`, 50 requested, summary view | **7 estimated, 7 threads. 🔑 Three new**: the `verifica Blu srl - biglietti disponibili` thread (17:18:44Z), `Visibilita Stato in visualizzazione kanban` (14:42:02Z) and the `Update_Lead_Consent` error (14:23:11Z). The other four are 21/12 threads already held |
| **Gmail** | `(pienissimo.com OR pienissimo.pro OR kreosoft OR mexal OR preventivo OR biglietti OR tutor OR contratto OR calendario OR lead OR bundle OR referente OR "san marino" OR scadenziario OR "nota di credito" OR omaggio OR academy OR whatsapp) after:2026/12/21` | **12 estimated.** Adds only **other clients**: two LIFE365 internal sessions of 22/12 with their Gemini notes and transcripts plus an invitation for **Mon 28 Dec 16:00**, the `VISION - Allineamento Sviluppi` notes, an IUAD web-to-lead thread, and 🔒 a **Jira assignment `VISION - VAPEITALIA / VI-302 [SV-26] Richiesta di nota di credito dal case`** — same subject matter, different client, not opened |
| **Gmail** | `(from:noreply@salesforce.com OR from:info@salesforce.com) after:2026/12/21` | **5 threads, 2 new** — the consent pair **14:23:02Z** (`noreply`, English) and **14:23:11Z** (`info`, Italian). 🟢 **No `OrderItemTrigger` failure and no `LeadConversionTrigger` failure on 22 December** |
| **Gmail** | `in:sent after:2026/12/21`, 30 requested | **3 threads, none Pienissimo.** 🔴 **Not one outbound Pienissimo mail was sent by this account all day**; the two client-facing mails of the day are Elena Spini's. The rest are 247.it and Bandwidth/DAZE, other clients |
| **Gmail** | `get_thread` in full on `1a29ec36b3de8b6d` and `1a29e33cb720bb92` | **Both read in full.** The Blu srl thread carries the tutor's original request and the administration forward quoted inside Elena Spini's reply. 🔒 Six `image00*.jpg/png` signature and screenshot artefacts across the two — **not opened** |
| **Drive** | `modifiedTime > '2026-12-21T22:00:00Z' and trashed = false`, 50 requested, `modifiedTime desc` | **17 files, 1 Pienissimo.** 🔑 **`Risposte WhatsApp clienti-2026-12-22-16-34-32.xlsx`**, owner Elena Spini, created **15:39:34Z**, modified **16:49:47Z** — an export of the inbound-WhatsApp report. 🔒 **Not opened**: it carries customer message content. Everything else is LIFE365, VISION or DAZE — other clients. 🟢 **No Pienissimo meeting folder, recording or transcript was created today** |
| **Slack** | `slack_read_channel C0B5T3RB4FM` (`#tproj-pienissimo`), `oldest` = watermark | 🔴 **0 messages.** Silent again the day after the weekly status that broke a ten-day silence |
| **Slack** | `slack_read_channel C0C38JJ9D1T` (marketing group) | 🔑 **4 messages, 13:09–15:48 CET, all new** — Davide Bocchieri's WhatsApp configuration report relayed by Elena Spini, the production-drift warning, and the capacity exchange → **new OI-465**, **OI-462 resolved** |
| **Slack** | `slack_read_thread C0C38JJ9D1T 1797944533.282489` | **3 replies.** The agent-capacity question, closed by Elena Spini on schedule grounds and withdrawn by Aurel Mrruku |
| **Slack** | `slack_read_thread C0A43NQLZ24 1797875159.621139` (`#team-romi-tech`) | 🔑 **6 replies, the origin of the fix.** Elena Spini's question of 21/12 18:45:59 and Davide Bocchieri's answer at 22/12 08:46:27 naming **Digital Engagement**, then the recruitment — _"che progetto?"_ / _"Pienissimo"_ at 09:11:16. **A channel this record had never read** |
| **Slack** | `slack_read_channel D0B5QHS2T7H` (Elena Spini DM) | 🔑 **28 messages, 16:11–16:53 CET.** The **Pienissimo production lead-conversion diagnosis** → **new OI-464**, on a named Lead in the `ability-customization-52152` org. The remainder is the LIFE365 call |
| **Slack** | `slack_read_channel D0BKK1D5GF9` (Anita Aga DM) | **7 messages, mostly another client (Zucchet)** — a Postman collection, a .docx and a UAT username. ⚠ **A plaintext password was posted at 15:24:02 CET.** 🔒 Recorded as having happened; the value is **not** copied, and it is not Pienissimo material. The one Pienissimo line is Aurel Mrruku forwarding the same production Lead link at 16:16:19 |
| **Slack** | `slack_search_public_and_private` `pienissimo`, `after:2026-12-21`, by timestamp | **3 hits.** Two already read; the third surfaced **`#team-romi-tech`**, which is how the WhatsApp origin thread was found |
| **Slack** | `slack_read_canvas F0BD2H5A9HT` (`Link utili Pienissimo`) | **Unchanged.** Newest entry still 20.08.2026 — **124 days** |
| **Fathom** | `list_meetings created_after 2026-12-21T22:00Z`, 3 pages, summaries on | 🔴 **0 meetings, a sixty-fifth consecutive run.** Google Meet has fully replaced it |
| **Git** | `fetch --all`, `log --all --since 2026-12-21T22:00:00Z` | **1 commit.** `33875f1` _"Modification for payment reverse"_, **Anita Aga**, 22/12 10:17:56+01:00, on `DevMain21/12`: `PaymentReversalService.cls`, **+2/-4**. 🟢 No commit on `DevMain` |
| **GitHub** | `pulls?state=all&sort=updated`, then `pulls/139`, `pulls/139/reviews`, `issues/139/comments` | 🔴🔑 **PR #139 is open and the 21/12 run said there were none.** `anitaaga`, _"Modifications for the Credit Note"_, head `DevMain21/12`, base `DevMain`, **created 2026-12-21T13:26:45Z**, 4 commits, 13 files, **+198/-59**, `mergeable_state` clean, not a draft, **0 reviews, 0 comments** |
| **Repo** | `LeadConversionTriggerHandler.cls`; `notes/` ids; `ls notes/items` max-id | 🟢 **Lines 12-14 confirm the lead-conversion gate** exactly as Aurel Mrruku described it. Max existing id **462** before this run; **four allocated, 463-466**. 🔑 **Next free is 467** |

## Found

1. 🟢🔑 **[The inbound WhatsApp channel was built in one afternoon, and the licence dispute is over](../items/OI-462%20Customer%20WhatsApp%20replies%20cannot%20be%20handled%20as%20chats%20in%20Salesforce.md)**
   — **OI-462 resolved, one day after it was raised, by someone who is not on this project.**
   **Davide Bocchieri** answered the licence question at **08:46:27** — _"con **Digital
   Engagement** puoi vedere le risposte dei clienti e anche rispondere direttamente da SF"_ —
   and by **13:05** had activated Omni-Channel and Messaging, created two presence statuses,
   the **`Operatori WhatsApp`** permission set on **Messaging Unlimited** (four licences,
   ⚠ unverified), the **`WhatsApp Assistenza`** and **`WhatsApp Fallback`** queues, the
   **`WhatsApp - Instradamento`** flow bound to the number, and the Service Console, plus a
   written operating procedure. 🔑 **Fabrizio Mastracci's _"sembrerebbero mancare le
   licenze"_ was wrong and Elena Spini's reading of the licence page was right**; 🔑 so was
   _"uno sviluppo a parte che non era previsto all'inizio"_ — it was configuration. 🔴 It is
   **untested** and **the client has still been told nothing**. 🔑 Elena Spini at 08:53:41:
   _"considera che **lo stanno gia usando**, ma poracci non capiscono dove vedere le
   risposte"_ — the client had been running a channel it could not read.

2. 🔴 **[The whole WhatsApp configuration exists only in production](../items/OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md)**
   — **new OI-465.** Elena Spini, 14:17:20: _"ricordiamoci di **non sovrascrivere con i
   prossimi deploy** questi setting che ha fatto Davide **direttamente in PROD** ok?"_, and
   15:48:43: _"whatsApp e sono in PROD quindi non si poteva fare altrimenti"_. 🔑 **The only
   control between the next `DevMain` deploy and the loss of a working customer channel is
   that two people remember a chat message.** 🔴 **Agent capacity is unknown and unowned** —
   Aurel Mrruku asked at 14:02:13, Elena Spini answered _"dobbiamo chiudere sto progetto
   indipendentemente da tutto ora … abbiamo fatto le cose anche a pezzi a quanto pare"_, and
   he withdrew the question. ⚠ No retrieval was made, so which components are deployable
   metadata and which are org settings is not established.

3. 🔴🔑 **[Tickets are available on a partially paid invoice in production](../items/OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md)**
   — **new OI-463, and it breaks [OI-75](../items/OI-75%20Ticket%20availability%20rule.md).**
   **Barbara Giordani**, a Pienissimo tutor, 14:29 CET: _"come mai i biglietti mastery del
   cliente in oggetto sono **disponibili anche se la rata non e stata saldata totalmente ma
   solo parzialmente pagata**"_. Administration forwarded it at 16:20Z: the invoice is open
   because one instalment came back **insoluto**. 🔑 **The rule and the breach come from the
   same place** — administration settled _"paid in full; partial payment releases nothing"_
   on 06/08 and administration reported the breach. 🔴 **Nothing ever verified that rule
   against the build in four and a half months.** Elena Spini answered 17:18:44Z that the
   **scadenziario** deploy will correct it, citing the 30/11 specifications to the client;
   🔴 **no date**, 🔴 **no established cause**, ⚠ **and no source says the scadenziario scope
   contains this rule**. 🔒 The customer, invoice number and amount are in the thread and are
   not recorded.

4. 🔴🔑 **[The Academy marketing form does not send Nome Form Origine, so the lead never converts](../items/OI-464%20The%20Academy%20marketing%20form%20does%20not%20send%20Nome%20Form%20Origine%20so%20the%20lead%20never%20converts.md)**
   — **new OI-464.** Marketing submitted the form in production against a VAT number already
   on file; a Lead was created and no Account, Contact or Opportunity. Aurel Mrruku, 16:28:17
   and 16:29:54: _"il form non ha inviato il campo nascosto **Nome Form Origine** … la
   conversione automatica non e mai partita. **Non e andata in errore**"_ … _"`Web` e arrivato
   solo in `UTM_Source__c`, **che il codice non guarda**"_. 🟢 **Verified against this
   repository**: `LeadConversionTriggerHandler.cls` lines 12-14 are the gate, and
   `UTM_Source__c` is carried at line 80 but never tested. 🔴 **It raises nothing** — no
   exception, no flow error, invisible to every alerting path this project has. 🔴 **The
   funnel has been live since 18/12** and **nothing counts the losses**. 🔴 No fix was chosen
   and no owner was taken; both people left for another project's call.

5. 🔴 **[The consent flow failed a second consecutive day](../items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)**
   — **OI-423 updated.** 14:23:02Z and 14:23:11Z. The run reads 13 across 14-15/12, **253** on
   16/12, none 17-20/12, 21/12, **22/12**. 🔑 **Two days running makes the 21/12 return a
   trend**, confirming again that the clear days were a weekend and not a remedy. Eleven days
   open, nobody has looked at it, second recipient owed eleven days.

6. 🟡 **[The kanban view does not show the Chiusa and Persa stages](../items/OI-466%20The%20kanban%20view%20does%20not%20show%20the%20Chiusa%20and%20Persa%20stages.md)**
   — **new OI-466.** Fabrizio Paganelli, 14:42:02Z: _"in questa visualizzazione non si vede lo
   stato Chiusa/Persa. E' corretto o dobbiamo fare qualcosa …?"_ 🟢 It may be nothing — kanban
   columns follow the list view filter. 🔴 Not answered on the day. 🔑 **Second request this
   week arriving outside the triage sheet**, one day after Elena Spini's own red flag
   _"Richieste che continuano ad arrivare"_.

7. 🔴🔑 **[PR #139 is open, and the 21 December record said there were none](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)**
   — **OI-425 updated, correcting the previous run.** PR #139 _"Modifications for the Credit
   Note"_ was **created 2026-12-21T13:26:45Z**, about eight hours before the 21/12 sweep ran,
   and that sweep reported _"0 new pull requests and none open … `DevMain21/12` has no PR"_.
   **Later evidence wins; both dates are cited in the note.** ⚠ Cause of the miss unknown —
   the query was `pulls?state=all&sort=updated` and #139 should have sorted first. It is now
   a full day open with **0 reviews and 0 comments**, still carrying the `Stornata` →
   `Annullata` tranche-state rename the register does not reflect.

8. ⚠ **The payment-reversal rollback was narrowed.** Anita Aga's `33875f1`, 22/12
   10:17:56+01:00, changes `PaymentReversalService` so that only tickets in the **available**
   state roll back, dropping the arm that also pulled back `Ordered` tickets with
   `Fattura_Pagata__c = TRUE`, and rewrites the comment to match. ⚠ **No acceptance criterion
   exists for that rule and nobody is recorded as having asked for it.** 🔑 It is the only
   source-side change touching `Fattura_Pagata__c` on the morning OI-463 was reported from
   the other direction — **recorded as adjacent, not as the remedy.**

9. 🔑 **Two people joined the record.**
   [Davide Bocchieri](../people/Davide%20Bocchieri%20-%20Salesforce%20specialist%20ROMI.md)
   (ROMI, `U0A3NUF5DEK`) and
   [Barbara Giordani](../people/Barbara%20Giordani%20-%20Pienissimo%20tutor.md) (Pienissimo
   tutor). ⚠ Both notes carry `uncertain:` on role: his title is nowhere stated, and she
   signs only _"Tutor"_.

## Not done, and why

- **The org was not opened.** `STATUS.md` and its Notion mirror are **stale** and step 6 of
  `org-status-check` was **not** run. 🔴 **Four of this run's questions terminate in the org**:
  how many production Leads sit unconverted with both gate fields empty (OI-464), what set the
  Blu srl tickets available (OI-463), whether the WhatsApp components are deployable metadata
  (OI-465), and whether agent capacity is configured (OI-465). `requirements-check` is
  read-only on the org.
- **The Flows page was not regenerated.** No `notes/flows/` note changed this run, so it was
  not due — ⚠ and the skill still cites **step 6a-bis of `org-status-check`**, which **does
  not exist**, reported as a documentation defect for an **eleventh** run.
  🔴 ⚠ **Note that a flow was created in production this run** (`WhatsApp - Instradamento`)
  and is not in `notes/flows/` because nothing about its internals is known beyond its name
  and that it is bound to the number. A session that can open the org should write it.
- **The requirement register was not touched — stays v1.6.** 🔴 **Fifteenth consecutive run.**
  **Fifty-nine** items now sit in front of it. ⚠ OI-463 is the first item in this run that is
  arguably a *requirement* failure rather than a new request — the availability rule is
  contract-adjacent — but whether OI-75's rule has a register entry to correct was **not**
  determined, and inventing one is worse than leaving it.
- **`REQUIREMENTS.md` and `REQUISITI.it.md` were not touched.** No requirement text changed.
  ⚠ Stated explicitly because OI-463 contradicts an agreed rule: the rule itself did not
  change, the build disagrees with it. That is an item, not a requirement edit.
- ⚠ **A requirement citation of this run's own was caught and removed.** OI-463 was first
  written with `requirement: BIG-13`; BIG-13 is _"Signature collection method"_ and has
  nothing to do with ticket availability. **Removed before commit** — the standing warning of
  [the fabricated mappings note](../The%20requirement%20mappings%20were%20fabricated.md).
- **Seven attachments were not opened** — six signature and screenshot artefacts on the two
  client threads (including the kanban screenshot, which would name the object), and the
  consent error report, which carries personal data. 🔒 Their existence is recorded.
- **`Risposte WhatsApp clienti-2026-12-22-16-34-32.xlsx` was not opened.** 🔒 It is an export
  of customer WhatsApp replies; only its existence and timestamps are recorded.
- ⚠ **A plaintext password was seen in the Anita Aga DM** at 15:24:02 CET, for another
  client's UAT user. 🔒 **Recorded as having happened and nothing else.** Not Pienissimo
  material and not acted on.
- **The LIFE365, VISION, IUAD, DAZE and Zucchet material was not opened.** Different clients.
- **No Apex test class was written or proposed.** Standing instruction. OI-64, OI-66 and
  [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md)
  are unchanged.
- **`JOURNAL.md` was not archived.** It holds **117** session entries against the protocol's
  _"twenty most recent"_. A standing drift, reported since mid-October.
- ⚠ **`npm run prettier:verify` could not run** — no `node_modules` in this clone.
  `vault:check` is dependency-free and is the gate this run used.
- **The canvas was not updated.** Not this run's to write — ⚠ and it is now **124 days** stale.

## Still unreachable

- 🔴 **How many production Leads have been created and never converted with both
  `Nome_Form_Origine__c` and `LeadSource` empty** since 18 December (OI-464). One query
  answers it; it is the size of the loss and nobody has measured it.
- 🔴 **Whether the Academy form can be changed to send the hidden field, and by whom.** The
  form's name, URL and builder are not recorded anywhere in this repository.
- 🔴 **What set the Blu srl tickets available** — the availability automation or the migration
  (OI-463, OI-390) — and **whether the scadenziario scope actually contains that rule**.
- 🔴 **A date for the scadenziario deploy**, which is now a client-facing commitment made on
  22 December.
- 🔴 **Whether a real WhatsApp message has ever reached a queue** (OI-465), and **whether agent
  capacity is configured**.
- 🔴 **Which of the WhatsApp components a `DevMain` deploy would overwrite** (OI-465).
- 🔴 **Which object the kanban in OI-466 belongs to.** The screenshot was not opened.
- 🔴 **Whether an edition mapping row exists for `PIENISSIMO LAB (2GG-2PAX)`** (OI-459), 🟢
  which did **not** fail again on 22 December — second day clear.
- 🔴 **Who `005SW00000R9lJV` is** (OI-447), now six days on; 🟢 no further failure on 22/12.
- 🔴 **Whether flow version 58 was ever activated** in production, and by whom (OI-456).
- 🔴 **What the `Nome referente` lookup actually breaks** (OI-440), still never asked.
- 🔴 **Whether the exemption code on the failing orders comes from the San Marino fiscal
  residence** (OI-448). **Nine days to the 1 January obligation**, and nobody has answered
  Fabrizio Paganelli since 17/12 09:44Z.
- 🔴 **The PPLUS contract corrections** — promised 15/12, re-promised in the 21/12 call, now a
  **seventh** day owed (OI-431) — and the corrected CORSI contract retested.
- 🔴 **The product → email template mapping**, owed by Elisa Migliano with no date (OI-460).
- 🔴 **Which Fase 1 / maintenance / chargeable position each of the twenty sheet rows holds**
  (OI-434), and now **where requests arriving after the triage are recorded at all** (OI-466).
- 🔴 **Why the consent notifications come and go** (OI-423), and **whether the 16,028-member
  `Cmap` campaign add was this org**.
- **Confirmation of Sabatino Rinaldi's resignation** with an effective date, and who maintains
  the WooCommerce plugin afterwards (OI-455).
- **Which validation rule demands `Agente__c`** (OI-452), and **what `Account Personali`
  filters on** (OI-451).
- **The anomaly report**, asked for outright on 16/12 and unanswered for a **sixth** day
  (OI-446) — ⚠ sharpened by OI-464, which no anomaly report would have caught either, because
  it throws nothing.
- **A second recipient on the production notifications** — owed since 11 December, now
  **eleven days**.
- 🔒 **`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`**, modified 21/12
  17:51:46Z and still not opened by any run.
- **The 03/12 end-to-end recording** (`1Z-6f81AO…`) — not re-checked this run; **404 on ten
  prior verifications**, still a sharing request to raise.
