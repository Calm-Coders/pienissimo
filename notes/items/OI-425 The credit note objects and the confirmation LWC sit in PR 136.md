---
id: OI-425
type: open-item
status: open
owner: Anita Aga
with: Aurel Mrruku
org: ROMI
raised: 2026-12-11
updated: 2026-12-31
depends_on: [OI-389, OI-157, OI-380]
blocks: []
severity: medium
uncertain: the branch content is read from commit subjects and the pull request metadata only. No file-level review was made, no acceptance criteria exist, and whether this is the design agreed with the client on 30 November is not verified. Whether Anita Aga is still formally allocated to Pienissimo is unresolved in OI-384
source: GitHub Calm-Coders/pienissimo pull 136, opened 2026-12-11 16:50:23Z
also_source: git 4d8d035, 40ae9a6, 2157863, 69c23a4, f142610, 5145d4b on origin/CreditNotes 2026-12-11 16:07-17:44+01:00
---

# OI-425 - The credit note objects and the confirmation LWC sit in PR 136

**The credit-note work the client has demanded since 20 November was built on 11
December, in six commits between 16:07 and 17:44 CET, and opened as PR #136 against
`DevMain`. It arrived on the same day as go-live was announced and it is unreviewed.**

## What is in it

`origin/CreditNotes`, cut from `DevMain`, by **Anita Aga**:

| Commit | CET | Subject |
| --- | --- | --- |
| `4d8d035` | 16:07 | `Nota Credito and Riga Nota Credito custom objects` |
| `40ae9a6` | 16:43 | `LWC for Nota di Credito Creation` |
| `2157863` | 17:28 | `Added modifications` |
| `69c23a4` | 17:29 | `Confirmation LWC` |
| `f142610` | 17:34 | `Add credit note confirmation action to cancel tickets linked to selected order products` |
| `5145d4b` | 17:44 | `Layouts and permissions` |

PR **#136** _"Credit notes"_, `anitaaga`, base `DevMain`, opened **16:50:23Z**, not a
draft.

🔑 **Two custom objects — `Nota Credito` and `Riga Nota Credito` — plus a creation
LWC, a confirmation LWC, and an action that cancels the tickets linked to the selected
order products.** That last commit is the substantive one: it is the second piece of
code in this project that moves a ticket backwards, after the payment reversal of
[OI-415](OI-415%20The%20payment%20reversal%20automation%20and%20the%20marketing%20metadata%20sit%20unmerged%20in%20PR%20134.md).

## Where it sits against the record

- [OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md) has
  carried this as agreed and unbuilt since 30 November. 🟢 **It is now built.**
- [OI-157](OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md)
  recorded it as undefined as well as unbuilt. ⚠ **It is still undefined**: no
  requirement id, no acceptance criteria.
- [OI-380](OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md)
  is the client demand of 20 November. 🔑 **Both halves now exist in code**: the
  scadenziario reverse flow merged as PR #134 on 11/12 at 15:01 CET, and this.
- ⚠ **The stated delivery expectation is mid-January.** The weekly status of 11/12:
  _"Scadenziario e note di credito: idealmente da meta gennaio"_, inside a remaining
  estimate of **20 days**. So this is early code against a January date, not a release.

## 🔴 What is owed

1. 🔴 **A review.** PR #134 went in unreviewed on 11/12 and PR #133 before it; this
   would be the third. **It creates two objects and cancels tickets.**
2. 🔴 **A requirement id and acceptance criteria.** The register is still **v1.6**,
   and this is now the **nineteenth** item in front of it. `AGENTS.md` forbids
   restructuring the register from a note, so it needs a person.
3. 🔴 **No Apex test is written here, and none is to be written.** Standing
   instruction: Aurel Mrruku requests the suite separately before the production
   deploy. ⚠ Recorded only because the brief for that task keeps growing — see
   [OI-64](OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md),
   [OI-66](OI-66%20No%20test%20classes%20for%20the%20Biglietto%20stack.md) and
   [the deploy risk](../risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md).
4. ⚠ **Its relationship to the reverse-payment state machine.** Both now move tickets
   backwards. Whether they share a path or duplicate one is unexamined.
5. ⚠ **Who owns it from Monday.**
   [OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)
   has Anita Aga reallocated off Pienissimo from 1 December; she has now written the
   project's last three pull requests.

---

## 🔴 15 December: four days open, against the half of Fase 1 it closes

**PR #136 has not been touched since it was opened** — `updated_at` still
**2026-12-11T16:50:23Z**, base `DevMain`, head `CreditNotes`, state **open**. No review,
no comment, no commit anywhere in the repository since 11 December. **Four days.**

🔴 **In the meantime the project manager told the client, on 14 December, that the
credit note is one of the two things that close Fase 1** →
[OI-386](OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md).
**The work that does it exists, is written, and is sitting in an unreviewed branch.**

⚠ **Nobody is allocated to review it**: its author is reallocated
([OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md))
and the only other developer has been away since go-live morning and states a return
for the evening of 16 December
([OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md)).

---

## 🟢 16 December: PR #136 is merged, five days after it opened

**`1999831`** — _"Merge pull request #136 from Calm-Coders/CreditNotes"_, merged by Aurel
Mrruku at **16/12 13:43:05Z**. The credit-note work Elena Spini named on 14 December as
one of the two things that close Fase 1 is now on `DevMain`.

🟢 **It was reviewed, in the sense that someone looked and then changed something.** The
last commit on the branch before the merge, **`3ba0ee0`** (12:24:37+01:00), is _"removed
some permission not needed"_ and takes **50 lines out of the `Agente` permission set** —
withdrawing from the tutors:

- read on `Nota_Credito__c` and `Riga_Nota_Credito__c` (both objects entirely),
- read on `Nota_Credito__c.Totale__c`, `Riga_Nota_Credito__c.Asset__c`,
  `Riga_Nota_Credito__c.Importo__c`, `Riga_Nota_Credito__c.Prodotto__c`,
- read on `Order.Pagamento_In_Sospeso__c` and `OrderItem.Pagamento_Stornato__c`.

🔑 **So credit notes are deliberately not a tutor-facing feature**, and neither are the
reverse-payment flags from PR #134. ⚠ **Who decided that, and whether the client knows, is
not recorded anywhere** — the commit message says only _"not needed"_.

🔴 **No review is recorded on the PR itself**: no approvals, no review comments, and the
merge is five days after opening with nothing in between on GitHub. ⚠ Whether anyone read
the Apex is unknown; the permission trim is evidence that *something* was examined.

🔴 **It is on `DevMain`, not in production.** Nothing in this sweep shows a production
deployment of the credit-note objects, and the only deployment-shaped commit of the day
touches a Mexal test class →
[OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md).

## 🟢 2026-12-17 - a second tranche, merged in eighteen minutes

**PR #138 `Credit note`**, branch `CreditNoteAndNewModifications`, opened by Anita Aga at
**17:26:03Z** and merged into `DevMain` by Aurel Mrruku at **17:44:05Z** — **eighteen
minutes**, 🔴 **no review, no approval, no comment**, like every PR before it.

Three commits, all Anita Aga, 14:43-14:45 CET:

| Commit | What it adds |
| --- | --- |
| `c567284` | `Da_Nota_di_Credito__c` and `Ordine_di_Origine__c` on the credit-note object, `Ordine_di_Origine__c` on `Order`, `Nota_Credito__c` on `OrderItem`; `Full_Permission` grants; two picklist values |
| `e3c231d` | `CreditNoteLifecycleHandler` (new), recalculation in `CreditNoteConfirmationController`, guards in `OrderTriggerHandler` and `OrderItemTriggerHandler`, `PaymentReversalService` |
| `8c0b6fa` | credit-note references and cancellation details on the Order, Order Product and community record pages and layouts |

### 🔴🔑 Two picklist values that the register does not contain

1. **`OrderStatus` gains `Annullato`**, grouped under `Activated`. 🔴 The register's order
   lifecycle is `Ordinato → Fatturato → Incassato` and has no cancelled state. **This is a
   state-machine change made in source**, and the register is the stated authority for
   state machines.
2. **`Tranche__c.Stato__c` gains `Stornata`** — 🔴 **with the label `Annullata`.** The API
   name and the label are different words for different concepts (reversed vs cancelled).
   ⚠ Whether that is deliberate is not recorded; it will read as a defect to whoever meets
   it next.

🔑 **The credit notes are priced as Fase 2 release R6, go-live 12 April 2027**, in the
offer deck Elena Spini edited the same morning — and they are being built now, as the
week's explicit priority
([OI-434](OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md)).

---

## 🟢 2026-12-22 - the work continues in PR #139, and the 21/12 record was wrong about it

**PR [#139](https://github.com/Calm-Coders/pienissimo/pull/139) _"Modifications for the
Credit Note"_ is open**: `anitaaga`, head `DevMain21/12`, base `DevMain`, **opened
2026-12-21T13:26:45Z**, 4 commits, 13 files, **+198 / -59**, `mergeable_state` clean, not a
draft.

🔴 **Correction to the 21 December record.** [That night's
trace](../traces/Source%20trace%202026-12-21%20nightly.md) and the recap both state
_"0 new pull requests and none open … `DevMain21/12` has no PR"_. **PR #139 already existed
when that sweep ran**, by about eight hours. Later evidence wins: the PR is dated
**21/12 13:26:45Z**, the sweep ran at about **21:35Z** the same day, and its GitHub query
missed it. ⚠ **Cause unknown** — the query was `pulls?state=all&sort=updated` and #139
should have sorted first.

### The fourth commit

`33875f1`, **22/12 10:17:56+01:00**, _"Modification for payment reverse"_, one file,
`PaymentReversalService.cls`, **+2 / -4**. It narrows which tickets roll back on a payment
reversal to **available ones only**, dropping the arm that also pulled back tickets that
were `Ordered` with `Fattura_Pagata__c = TRUE`, and rewrites the comment from
_"Preserve all other lifecycle states, including used/cancelled tickets"_ to _"Only
available tickets roll back; all other statuses remain untouched"_.

⚠ **No acceptance criterion exists for that rule**, and nothing says who asked for the
narrowing. 🔑 It is the only source-side change this sweep found that touches
`Fattura_Pagata__c`, on the same morning that
[OI-463](OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md)
was reported from the other direction — **recorded as adjacent, not as its remedy.**

### State

- 🔴 **Unreviewed.** 0 reviews and 0 comments after a full day open, and it carries the
  `Stornata` → `Annullata` tranche-state rename the register still does not reflect.
- 🔑 It is the week's stated priority and the thing Elena Spini told the client, on 22
  December, would fix the ticket-availability fault.

## 🔴🔑 2026-12-23 - PR #139 was merged unreviewed, and the register divergence is now on DevMain

**PR #139** _"Modifications for the Credit Note"_ (`anitaaga`, `DevMain21/12` → `DevMain`)
was **merged at 14:10:59Z by `aureliii`** after **two days** open, with **0 reviews and 0
comments**. Final shape: **6 commits, 27 files, +879 / -82.**

What came in with it:

- **New:** `AccountCreditNotesController.cls` (+97) and the `accountCreditNotes` LWC (html,
  js, css, meta, +167 of jest test), wired onto `Account_Azienda_Two_Column`; a new
  `Asset.Status` field; `Full_Permission` extended.
- **Changed:** `CreditNoteConfirmationController` (+24/-15), `OrderCreditNoteController`
  (+52/-21), `OrderItemTriggerHandler` (+1/-1), `PaymentReversalService` (+2/-4), the
  `accountNewOpportunity`, `creditNoteConfirm` and `orderCreateCreditNote` LWCs, and the
  `Asset Layout`.
- 🔴🔑 **`Tranche__c/fields/Stato__c` and `Stato_Scadenza__c`, +1/-1 each** — the
  **`Stornata` → `Annullata`** rename.

🔑 **That last line is the finding.** The tranche state the requirement register's
`state_machines` block does not contain has, until today, lived on a developer branch. It is
now on **`DevMain`**, the integration branch, and the register is still **v1.6** — a
**sixteenth** consecutive run without it moving. ⚠ The divergence has stopped being a branch
artefact and is now the project's integrated truth, renamed twice without the register
being touched once.

⚠ **Nothing was reviewed.** Two pull requests merged into `DevMain` on 23 December — **#139**
after two days and **#140** after **86 seconds** — carry **0 reviews and 0 comments between
them**, 44 changed files and +1,332 lines. 🔑 Merging one's own colleague's work unread is
the project's normal practice in this record; it is stated here because this PR is the one
Elena Spini told the client, on 22 December, would fix the ticket-availability fault of
[OI-463](OI-463%20Tickets%20are%20available%20on%20a%20partially%20paid%20invoice%20in%20production.md).

⚠ **Merged is not deployed.** No source read by this sweep says `DevMain` has been deployed
to UAT or Prod, and the scadenziario deploy the client is waiting for still has **no date**.


## 🔴 2026-12-24 - a third unreviewed pull request opened, and this one is still open

**PR #141** _"Modifications required by client2"_ (`anitaaga`,
`ModificationsRequiredByClient2` → `DevMain`) was opened **24/12 16:59:32Z** and is
**open**, mergeable, with **0 reviews, 0 comments and no description**. **5 commits, 32
files, +885 / -79.** It carries five of the requests-sheet rows —
[OI-440](OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md) (12),
[OI-458](OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md) (20),
[OI-437](OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md) (15),
[OI-443](OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md) (10) and
[OI-436](OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md) (19),
plus the Notes related list of
[OI-435](OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md).

🔑 **Three consecutive pull requests, 76 changed files, +2,217 lines, zero reviews and zero
comments between them** — #139 (merged after two days), #140 (merged after **86 seconds**)
and now #141. Two of the three are already on the integration branch.

- 🟢 **The difference with #141 is that it has not been merged.** As of this sweep nothing
  of the 24 December work has reached `DevMain`, which still stands at the 23/12 nightly
  commit. The five sheet rows marked `In UAT` describe code on a developer branch.
- 🔴 **The whole of it was written on 24 December**, 10:17 to 17:09 CET, a day this record
  carries as one ROMI is off (24, 30 and 31 December), by one person, and opened for review
  fifty minutes after the last commit at **17:59 CET on Christmas Eve**. Nobody was going to
  read it that evening, and nobody has.
- ⚠ **`Stornata` → `Annullata` is unaffected by this one** — the register divergence from
  #139 stands on `DevMain`, the register stays **v1.6**, now a **seventeenth** consecutive
  run. Correcting `state_machines` from a commit subject would be inventing a decision.
- ⚠ **It adds +95 lines of Apex** (`ContactTriggerHandler` +72, `QuoteManageProductsController`
  +23/-10) **and no Apex test.** The only test in it is `quoteManageProducts.test.js`, an
  LWC jest file. Recorded for
  [OI-64](OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md)'s brief; not acted on.


## 🔴 2026-12-28 - PR #141 is four days old and nothing has moved at all

Re-read from GitHub this run. **PR #141 is still open and still untouched**: created
24/12 16:59:32Z, `updated_at` **24/12 16:59:33Z** — one second after creation and
**unchanged since** — 5 commits, 32 files, +885/-79, **0 reviews, 0 comments, no
description**, `merged: false`.

- 🔴 **No commit was pushed to any branch of this repository on 26, 27 or 28 December.**
  `git log --all --since 2026-12-25T22:00Z` returns nothing; `origin/DevMain` still stands
  at `f28ece0`, the 25/12 nightly knowledge commit. **Three consecutive days with no code
  of any kind.**
- 🔴 **Four days open with not one event on it** — no review, no comment, no push, no
  label, no assignee. The 25/12 record called it _"opened at 17:59 CET on Christmas Eve;
  nobody was going to read it that evening"_. Three days later nobody has read it on a
  working Monday either.
- 🔴🔑 **Meanwhile the requests sheet moved without it.** Row 16 went to `In UAT` and row 14
  to `Deployed` on **28/12 14:30:09Z**
  ([the tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md)), so the sheet now
  claims **ten** `In UAT` rows while the integration branch has had nothing added to it for
  four days. **The gap between what the sheet says and what is integrated is widening, not
  closing.**
- ⚠ Unchanged: the +95 lines of Apex with no Apex test, and the `Stornata` → `Annullata`
  register divergence — now an **eighteenth** consecutive run with the register at v1.6.

## 2026-12-29 - PR 141 was merged on its fifth day, unreviewed, and nothing has followed it

🟢🔑 **It merged.** `38ff03b`, **29 December 14:05:18Z**, by `aureliii`, five days after
it was opened. 32 files, **+885/-79**. Its `updated_at` had been frozen one second after
creation for four days and moved only because it was merged.

🔑 **What that discharges.** The 28 December reading — _"the gap between what the sheet
says and what is integrated is widening"_ — **no longer holds.** The merge puts five of
[the tracker's](../The%20New%20Requests%20tracker%20of%2016%20December.md) `In UAT` rows
onto `DevMain` for the first time: row 10 ([OI-443](OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)),
row 12 ([OI-440](OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)),
row 15 ([OI-437](OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)),
row 19 ([OI-436](OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md))
and row 20 ([OI-458](OI-458%20Pienissimo%20Lab%20is%20missing%20from%20the%20Corsi%20subcategory%20picklist.md)),
plus the Contact change of [OI-435](OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md).

🔴 **But it is the fourth consecutive unreviewed merge.** Measured from GitHub on
31 December: #138 (merged 17/12, 18 minutes after opening), #139 (23/12), #140 (23/12,
merged in **86 seconds**), #141 (29/12). All four opened by Anita Aga, all merged by
Aurel Mrruku, **0 reviews, 0 comments and no description on any of them.** What went in
unread is specific and already recorded: the Contact-versus-Account contradiction in
`54833ea` (OI-435), the ownerless backfill (OI-440) and the removal of the duplicate-code
guard (OI-436).

🔴 **Merged is not deployed.** No run has ever verified that `DevMain` reached a UAT org.
The sheet's `In UAT` column remains the only evidence, and
[OI-469](OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md) — raised three hours
after this merge — is the client walkthrough that would test it, still without a date.

🔴 **Nothing has followed it.** **No commit reached any branch of this repository on 30 or
31 December**, and no new pull request exists. `origin/DevMain` has stood at `38ff03b`
for two days.

⚠ Unchanged: the +95 lines of Apex with no Apex test, and the `Stornata` → `Annullata`
register divergence — now a **twenty-first** consecutive run with the register at v1.6.
