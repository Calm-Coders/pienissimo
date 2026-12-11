---
id: OI-390
type: open-item
status: resolved
owner: Aurel Mrruku
with: Elena Spini
org: ROMI
raised: 2026-11-30
updated: 2026-12-11
depends_on: [OI-353, OI-388]
blocks: [go-live]
severity: high
uncertain: the finding is Elena Spini's, reported in a one-to-one DM with one example record and no analysis. Aurel Mrruku answered on 2 December, but from memory and with an explicit caveat that he had to check the meeting records - so the agreed remedy is attested as his recollection, not as a decision read off a record. How many assets are affected and across which editions is still unestablished, and nobody has yet distinguished a migration artefact from a state-machine gap
source: Slack D0B5QHS2T7H 2026-11-30 16:46:51-16:47:54 CET
also_source: Slack D0B5QHS2T7H 2026-12-02 16:41:28-16:49:52 CET; Drive 1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc 2026-12-09
---

# OI-390 - Migrated assets for past editions are left Disponibile in production

**Elena Spini found it in production on the afternoon of 30 November, hours after
ROMI promised the client another order migration that will create more of them.
Assets created by the migration that point at editions already held are sitting
in DISPONIBILE — the state that means the ticket is live and usable — instead of
a closed state.**

## What she reported

Three messages in the ROMI DM, 30/11:

> **16:46:51** _"ho un grosso dubbio esistenziale sul tema **asset creati dalla
> migrazione che fanno riferimento ad edizioni passate**"_
>
> **16:47:34** _"tipo questo asset di PROD >> [link to one Asset record in
> Pienissimo Prod]"_
>
> **16:47:54** _"rimane **"erroneamente" in DISPONIBILE**"_

She linked one example Asset record in Pienissimo Prod. **The record reference is
deliberately not copied into the records** — its existence is what matters here.

🔴 **Aurel Mrruku did not reply in any source read in this sweep.**

## Why it matters now, and not merely in general

1. 🔑 **The 30 November call committed ROMI to doing it again.** The recap mail to
   the client states that tickets for already-held events _"verranno creati in
   automatico, come gia fatto per gli altri eventi, quando migreremo nuovamente gli
   ordini"_ ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).
   **A known defect is about to be reproduced at scale.**
2. 🔑 **It collides with what was agreed about past events.** Aurel Mrruku, internal
   call: _"per eventi passati avevamo detto che i biglietti sono chiusi, il ciclo
   del biglietto e chiuso"_. A past-edition asset in Disponibile is the opposite of
   that.
3. 🔴 **Disponibile is the state the ticket flow reacts to.** It is the state the
   scadenziario reverse flow rolls back _to_ Ordinato
   ([OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)),
   and the state from which nomination and QR dispatch run. The guard that stops
   dispatch for past events is the **backdated event date**
   ([OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)),
   not the asset state — so these assets are held harmless only for as long as that
   backdating stands, and OI-353's restore is still unscheduled.
4. ⚠ Aurel Mrruku restated the same guard for the next load: _"tutti gli eventi
   passati dobbiamo cambiare anche la data dell'evento praticamente per non far
   partire i flussi"_.

## 🔴 What is owed

- **A reply from Aurel Mrruku**, and a cause: migration artefact or asset state
  machine.
- **The population** — how many assets, across which editions, are in this state in
  Pienissimo Prod. Nobody has counted.
- **A ruling on the correct state for a past-edition asset**, and whether anything
  has to change in [the ticket lifecycle](../flows/The%20ticket%20lifecycle.md).
- **A fix or an explicit acceptance before the next order migration runs**, because
  that migration will create more.
- ⚠ **Whether the backdated event dates must stay in place until this is settled**,
  which would further defer OI-353's restore.

## 🔴 2026-12-01 - unanswered, a second day

**Aurel Mrruku has still not replied.** Elena Spini's finding of 30/11 16:46 CET
sits in the one-to-one DM with no answer: `D0B5QHS2T7H` carried **0 new messages**
in this window, and no Slack search, mail or document in the window mentions the
Disponibile assets. 🔴 **Nobody has counted the population**, no cause is stated,
and the re-migration that will create more
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md))
is waiting only on client windows — so the fix window is defined by someone else's
calendar. ⚠ The assets remain held harmless only by the backdated event dates
([OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)),
whose restore is still unscheduled.

## 🟢 2026-12-02 - answered, from memory, and the remedy was always a script

**Aurel Mrruku replied after three days.** Not on
[the 2 December call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md) — the
Disponibile assets were never mentioned on it — but in the same one-to-one DM,
`D0B5QHS2T7H`, between **16:41:28 and 16:47:54 CET**:

> _**Aurel Mrruku** 16:41:28:_ _"allora su quello abbiamo detto se non mi sbaglio
> che alla fine **faccio io uno script e aggiorno tutto** ma **devo verificare
> nelle riunioni che non mi ricordo bene**"_
>
> _**Elena Spini** 16:45:21:_ _"ok anche io mi ricordavo così, tipo: **prendi le
> edizioni passate e si aggiorna tutto a UTILIZZATO**"_
>
> _16:45:29:_ _"ma **non è cosi ora**, ti torna?"_
>
> _**Aurel Mrruku** 16:46:48:_ _"**non siamo andati live** … ti torna :)"_
>
> _16:47:02:_ _"si doveva fare sta cosa **dopo l'evento**"_
>
> _16:47:28:_ _"ma **hanno deciso di bloccare tutto**"_
>
> _**Elena Spini** 16:49:52:_ _"fair enough"_

## 🔑 What this settles

1. 🟢 **The remedy was designed, not missed.** A bulk update of past-edition assets
   to **`Utilizzato`**, run by Aurel Mrruku as a script. Both participants recall it
   the same way independently, which is the strongest corroboration available here.
2. 🟢 **The cause of the current state is a sequencing one, not a defect in the
   migration.** The script was always meant to run **after the event** and after
   go-live; go-live never happened — _"hanno deciso di bloccare tutto"_ — so the
   closing step never ran. The assets are in Disponibile because the second half of
   a two-step plan is still pending.
3. 🟢 **The target state is now named:** `Utilizzato`, which is the terminal state
   in [the ticket lifecycle](../flows/The%20ticket%20lifecycle.md). That answers the
   open question about the correct state for a past-edition asset.

## 🔴 What this does not settle

- 🔴 **The count.** Nobody has queried the population. A third day.
- 🔴 **The verification Aurel Mrruku set himself** — _"devo verificare nelle
  riunioni"_. Until that is done, the agreed remedy rests on two people's memory,
  and ⚠ this note is not it: the sweep does not query the org and found no prior
  record of the script decision in the notes.
- 🔴 **The script does not exist.** No commit, no branch, no file in any window
  swept since the finding.
- 🔴 **It still has to run before the re-migration, not after.** The 8-11 December
  window now proposed
  ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md))
  will create more such assets, and the remedy is explicitly a post-event cleanup.
  ⚠ **Neither participant connected the two in this exchange**, though they
  discussed the migration dates in the same conversation twenty minutes earlier.
- ⚠ **The relationship to [OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)
  is unchanged**: the backdated event dates are still the only thing holding these
  assets harmless, and running the script to `Utilizzato` would be the thing that
  lets that backdating be reverted.

**Status stays `open`** — a recollected plan with no script, no count and no date
is not a resolution.

## 🟢 2026-12-04 - the remedy is now a written commitment to the client

**It left the realm of two people's recollection and became a deliverable.** From
Elena Spini's migration mail to Pienissimo, **4 December 09:02:41Z**, under
_BIGLIETTI_:

> _"**Eventi passati:** con la migrazione di ordini e fatture, i biglietti pagati
> risulteranno **"Disponibile"**. **Dopo la migrazione faremo un aggiornamento
> massivo per portarli a "Utilizzato"**, anche per avere una reportistica
> corretta."_

and in the same mail's _PROSSIMI PASSI_, assigned: **ROMI** — _"aggiornamento dei
biglietti passati dopo la migrazione"_.

🟢 **Three things improve at once.** The defect is now disclosed to the client in
writing rather than discovered by them; the remedy has an owner; and a reason is
given that nobody had stated before — _"per avere una reportistica corretta"_.

🟢 **It is also on the agenda of a client meeting**: the first ODG item of
`[ROMI-PIENISSIMO] - Temi aperti biglietti`, **Wednesday 9 December 11:00-12:00
CET** (invitation 4/12 15:21:55Z), alongside
[OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md).

### ⚠ Correction - the sequencing recorded on 2 December was wrong

The 2 December entry above states that the script _"still has to run before the
re-migration, not after"_. **The 4 December mail makes clear that it cannot.** The
migration of orders and invoices is itself what creates the paid tickets in the
`Disponibile` state — _"con la migrazione di ordini e fatture, i biglietti pagati
risulteranno 'Disponibile'"_. A cleanup run before the load would have nothing to
correct, and the load would recreate the condition.

🟢 **So "dopo la migrazione" is the correct order**, and the concern recorded on 2
December was a mistaken inference, not a gap in ROMI's plan. **Later evidence wins:
2 December is superseded by 4 December on this point.** What remains true from the
earlier entry is that the cleanup is **unwritten**, and it now has a date it must
be ready for.

### 🔴 What is still owed

- **The script.** Still no commit, no branch, no file — in a window that produced
  one human commit on an unrelated object.
- **A count.** _"circa 50"_ exists for
  [OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)
  but no figure has ever been given for this population.
- **A slot.** The migration finishes **11 December** and go-live is **14 December**
  ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
  so the mass update has to land in a weekend, and 🔴 **Aurel Mrruku is on leave from
  the 15th**. Nothing in the mail or the DMs names the day it runs.
- **Its interaction with [OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)** —
  unchanged, and still the thing that lets the backdating be reverted.

## 🔑 2026-12-09 - the failure mode is named, the owner is not

**The 9 December client call put this item first on its agenda and produced the one
thing it never had: a concrete description of what goes wrong if the cleanup does
not run.** Aurel Mrruku, on the call:

> _"facciamo finta di fare tutto il lavoro su Salesforce. Quando sarà il primo di
> gennaio, la Rebecca farà invio biglietti e manderà via **tutti i biglietti
> relativi ai clienti che hanno comprato l'Academy nel 2026** per partecipare al
> gennaio 27, **ma anche quelli che l'avevano comprata negli anni precedenti**"_

🔑 **That is the defect in one sentence.** Every past-edition asset still in
`Disponibile` is a ticket the January dispatch will send. The guard is not the asset
state but the backdated event date
([OI-353](OI-353%20Production%20event%20end%20dates%20are%20backdated%20to%20stop%20ticket%20mails%20during%20the%20load.md)),
and the January send is precisely the moment those dates stop protecting anything.
🔴 **So this is no longer a reporting-hygiene item** — _"anche per avere una
reportistica corretta"_, as the client was told on 4 December — **it is a
mis-delivery risk aimed at real customers on a known date.**

### 🟢 Confirmed, and 🔴 unassigned

🟢 **The remedy is restated unchanged**: after the migration, a mass update of
past-event tickets to `Utilizzato`. It is the first item in the Gemini notes, and the
client's own people were in the room for it.

🔴 **And it went into the action list as `[Unassigned]`**: _"Aggiornare massivamente i
biglietti degli eventi passati dallo stato disponibile allo stato utilizzato al
termine della migrazione."_ 🔴 **The owner this note has carried since 30 November —
Aurel Mrruku — is not named on it**, four days before he goes on leave, and the only
window is between the load finishing (11/12) and the 14-15/12 go-live. 🔴 **Still no
script, no count, no day.**

### 🔑 Why the participants cannot be recovered, and where the history now lives

Two facts from the same call explain the shape of this data and are new to the
record:

1. 🔑 **Past-edition tickets carry no participants.** Aurel Mrruku: the historic
   tickets are linked only to the order and the company referente, not to individual
   contacts, _"poiché la procedura di inserimento dei nomi non è stata completata dai
   rappresentanti d'azienda"_. So a past-edition asset cannot be closed out
   per-person even in principle — only in bulk, which is what the remedy does.
2. 🔑 **The old system stays alive to hold the history.** Fabrizio Paganelli:
   _"continueremo a pagare una licenza … rimarrà attivo solo l'utente master"_,
   because _"su Zoho adesso abbiamo tutti i documenti, tutti i moduli, tutti i
   contratti"_, and _"se spegniamo definitivamente, metti che tra un anno e mezzo
   dobbiamo cercare qualche cosa"_. Rebecca Marmo and he agreed that looking up who
   actually attended a past event happens **in Zoho, not in Salesforce**.

🟢 **This closes a question the migration record never answered** — past-event
attendance is out of scope by design, not by omission. ⚠ **It also contradicts the
project's standing assumption that Zoho ends with its contract**, which
[AGENTS.md](../../AGENTS.md) still records as expiring 31 October 2026; a paid master
licence continuing past that date is **stated by the client on this call and recorded
nowhere else**, with no end date and no cost attached.

🟡 Related, from the same call: the contacts the client's extract could not attach to
a company are parked in a shared list view **`Lead referenti marketing`** which
Fabrizio Paganelli's team is to work through and match progressively — see
[OI-351](OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md).

## 2026-12-10 - 🔑 the dispatch condition is now stated, and the population just grew

Checking whether the 177-order load could fire a mass send, Aurel Mrruku stated the
rule the flow evaluates:

> _"lui controlla che la data invio biglietto sia minore della start date, quindi va
> nel periodo da data invio biglietto a start date"_ — `start date` being
> **`Inizio evento`**.

🟢 **For tonight that means nothing sends.** Elena Spini read the value out of
production: _"Campagna Academy 2027 data invio biglietto 31/12/2027, quindi siamo a
posto"_, and deactivated the test edition's campaign as a precaution.

🔴 **The relief is accidental and temporary.** The same far-future date is what the
client is expected to change in order to dispatch at all — _"quando loro vogliono
mandare i biglietti … aggiornano quella data e chi ha pagato rientra nel ciclo lì
della morte"_ (Elena Spini's own phrase). **The moment it moves, every paid ticket on
that edition sends at once**, which is this item.

🔴 **The population grew today.** The load created tickets for 177 orders, and the
nightly Mexal sync at **05:00** will flip paid orders to `Incassato` and their tickets
to `Disponibile` ([OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md)).
⚠ Aurel Mrruku said he still owes _"un'analisi se in tutti gli ordini che ci sono ci
sono degli ordini pagati"_ and raised switching the dispatch flows off; Elena Spini
said she would — _"Io li spegnerei momentaneamente"_ — and **no decision was taken**.

🔴 **The `Utilizzato` mass update still has no owner and no day**, and three further
2027 editions have no dates at all →
[OI-411](OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md).

## 2026-12-11 - the population is counted, and 37 open orders were moved to the 2027 editions

🟢 **Fabrizio Paganelli cleared the close-out** (per Aurel Mrruku, 11/12): every ticket of
every past edition goes to `Utilizzato`. 🔴 **Not yet run.**

🟢 **The population, counted read-only in production on 11/12:** the eight `0000`
editions plus Pienissimo Live, Intensive and LAB 2026 hold **18,538 `Disponibile`**
tickets and 9,046 Ready plus 54 Pending invitations. None has a participant or a
check-in. Out of scope: the 2027 editions, the six `ROMI Training` editions (three of them
are still in the future), `Edizione Test`, and six tickets with no edition.

🔑 **The ticket's edition is chosen once, at creation**, from `Mappatura_Edizione__c`
(product + order date). So 37 orders that were not yet invoiced, dated September to
November 2026, had their 57 tickets on editions that are already over. Aurel Mrruku:
their order date should have been 01/01/2027. **On his instruction they were deleted and
reloaded** with `EffectiveDate` 2027-01-01. The run went to production after a
rolled-back dry run, with a backup and field-by-field verification:

- 37 orders, 97 lines, same Mexal keys, agents, totals and Mexal document date. The
  37 tranches were not shared, so they were reused.
- 85 tickets regenerated by the trigger, all on 2027 editions, still `Ordinato`. 51
  invitations, all Pending, with links ready.
- No Mexal call, no integration log, no mail. Only `EventInvitationUrlJob` ran.
- **New order numbers:** 00006833…00008691 became 00009302…00009338. The map is in the
  session scratchpad, not in the repository.
- The 4 already-invoiced Intensive "AT HOME" orders of October and November (00008399,
  00008405, 00009102, 00009089) were **left on Intensive 2026**. Whether they should move
  too is open.

🔴 **What remains before the close-out:**

1. **27 `Ordinato` tickets** on past editions, on 15 invoiced-but-unpaid orders.
   `markTicketsAvailableForFullyPaidTranches` in `OrderItemTriggerHandler` selects
   `Status = Ordinato OR Fattura_Pagata__c = FALSE` whatever the status. So if one of
   them is closed to `Utilizzato` and then paid, it goes back to `Disponibile`. The 18,538
   `Disponibile` tickets already carry `Fattura_Pagata__c = true` and are not exposed.
2. The ~50 Academy 2026 tickets of
   [OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)
   sit inside `Academy 0000` with no list. `Non utilizzato` exists as a status if a list
   arrives.
3. Volume: 18.5k updates exceed one anonymous-Apex transaction, so the run should use the
   Bulk API, after a backup and a rolled-back sample.

### 🔴 Correction, same day - 33 of the 37 were invoiced, and 30 were paid

The 37 orders were called "not yet invoiced" above because **no invoice was linked to
them in Salesforce**. A general check later on 11/12 showed that invoices for 33 of them
were already in production but not linked. It is the same link gap as the 10/12 orders
in [OI-244](OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md).

- **30** are invoiced and paid, with invoices dated 26/10 to 03/11/2026, before Live,
  Intensive and LAB 2026 took place. 3 are invoiced but not paid in full. 4 have no
  invoice (00009305, 00009307, 00009334, 00009335).
- 🔴 **So moving them to the 2027 editions was decided on a wrong premise.** Their
  customers very probably attended the 2026 editions. Restoring the original order date
  and the 2026 editions is **open, awaiting Aurel Mrruku's decision**. Data was not lost:
  keys, totals, agents and tranches are identical, and the pre-reload backup is in the
  session scratchpad.

🟢 **The invoices are now linked** (11/12, Aurel Mrruku's instruction). 99 orders had a
2026 Mexal invoice in production that was not linked to them: the 33 above plus 66 from
the November migration. `MexalInvoiceLineImportBatch` was run on those 99 invoices
(`707SW00000oO5f0YAC`, 2/2 batches, 0 errors). Verified:

- 99/99 invoices, 113 due dates and 189/189 lines are linked.
- The orders are now 72 `Incassato` and 27 `Fatturato`. Of the 33 reloaded orders, 30 are
  `Incassato` and 3 `Fatturato`.
- Paid tickets became `Disponibile`, all on 2027 editions, so the invitations are 54
  Ready and 26 Pending.
- No mail, no log, no send due: no invitation is due today and none is Ready inside a
  send window.

### 🟢 The rule, stated by Aurel Mrruku, and applied the same evening

> _"questi ordini sono pagati quindi vuol dire che hanno partecipato all'edizione, sono
> gli ordini non pagati che si devono collegare alle edizioni del 2027 così quando pagano
> viene inviato il biglietto"_

🔑 **So a paid order belongs to the edition its date maps to, and an order that is not
fully paid moves to 2027** (order date 01/01/2027). Partly paid counts as not paid,
because a ticket only becomes `Disponibile` when its tranche is fully paid.

Applied in production on 11/12. A backup and a rolled-back dry run came first, and the
general check was rerun afterwards:

- **30 paid orders** from the morning reload went back to their own order date, with
  `EffectiveDate` set to the Mexal document date. Their 50 tickets are back on exactly
  the editions they had before the reload: Live 2026 28, LAB 2026 9, Intensive 2026 5,
  Mastery 0000 1, ODB Live 0000 1, plus 6 already on 2027 editions. They are now
  `Disponibile`.
- **15 invoiced, not fully paid orders** (00004835, 00006023, 00006430, 00006480,
  00006481, 00007314, 00007315, 00007390, 00007855, 00008081, 00008399, 00008405,
  00009089, 00009102, 00009128) moved to 01/01/2027. Their tickets are on 2027 editions
  and still `Ordinato`.
- 🔑 **Activated orders refuse an `EffectiveDate` change.** Each affected order was set
  to `Ordinato`, its date changed, and its status restored, all in one transaction. No
  order changed status in the end, and that state change calls nothing.
- Invitations were rebuilt per order and edition: 47 emptied ones deleted, the new ones
  have links. There was no mail, no log and no send due.

🟢 **After it:** 22 orders carry 01/01/2027, which is the 15 above plus the 7 unpaid ones
from the reload. **No `Ordinato` ticket is left on a past edition.** 18,582 `Disponibile`
tickets remain there. So the paid-tranche trigger risk no longer applies to the close-out,
and the close-out is the only step left.

## 2026-12-11 - 🟢 closed: every past-edition ticket is `Utilizzato`

Run in production by Aurel Mrruku's agent on 11/12, on Fabrizio Paganelli's clearance.
A CSV backup of the 18,582 tickets and 9,076 invitations came first, then a
rolled-back dry run. The run itself was 13 anonymous-Apex chunks of about 1,500 tickets,
each kept whole per order and each its own transaction.

| Edition                      | Tickets now `Utilizzato` |
| ---------------------------- | -----------------------: |
| Sold Out 0000                |                    4,986 |
| Camerieri Venditori 0000     |                    4,405 |
| Food Marketing Festival 0000 |                    2,699 |
| ODB Live 0000                |                    1,426 |
| Pienissimo Live 0000         |                    1,338 |
| Mastery 0000                 |                    1,198 |
| Academy 0000                 |                    1,123 |
| Happy Team 0000              |                      798 |
| Pienissimo Live 2026         |                      453 |
| Pienissimo Intensive 2026    |                       78 |
| Pienissimo LAB 2026          |                       78 |
| **Total**                    |               **18,582** |

🟢 **Verified separately:**

- No ticket on those editions is in any other state.
- All 9,076 of their invitations are `Completed`, so none can be sent.
- Every chunk had 0 mail, 0 callouts, 0 jobs and 0 integration logs. No `EmailMessage`
  was created and no invitation is due today.
- `Data_CheckIn__c` was left empty, so a bulk close-out cannot be mistaken for a real
  check-in.

🟢 **What the January dispatch now sees:** 1,412 `Disponibile` and 637 `Ordinato` tickets,
734 Ready and 307 Pending invitations, all on 2027 editions or on the `ROMI Training` test
editions. ⚠ The ~50 Academy 2026 tickets of OI-400 were closed with the rest, as Aurel
Mrruku ruled on 9/12. The complimentary Academy 2027 tickets are a separate operation.

🟢 **Reported to the client and confirmed.** Aurel Mrruku sent the summary on the "Impor
ORDINI" thread on 11/12 at 15:39Z. It carried an Excel with the 22 orders now on 2027 and
the old-to-new numbers of the 37 reloaded orders. On the same day Aurel Mrruku reported
that **Fabrizio Paganelli confirmed** the four orders without an invoice stay on the
2027 editions: OC 1/77571, OC 1/77624, OC 1/77241 and OC 1/77883. ⚠ The confirmation did
not come by mail on that thread, and its channel is not recorded.

🔴 **Still open, separately:**

- 645 Mexal order lines carry the due date 01/01/2021, a placeholder from the November
  migration: 579 on `Ordinato` orders, 51 on `Fatturato` and 15 on `Incassato`. Whether
  that date affects the tranches or the payment reminders is unchecked.
- The two orders that Fabrizio Paganelli says were cancelled after the customer withdrew
  (11/12, 14:02Z) are still in production from the November load.

### 🟢 2026-12-11, later - the confirmation channel is identified, and the 2021 date explained

Two gaps above are closed by
[the 16:18 CET client session](../meetings/2026-12-11%20Gestione%20Lead%20Account%20da%20form.md),
whose transcript this sweep preserved.

1. 🟢 **The confirmation on the four invoice-less orders came on that call, not by
   mail.** The entry above records it as _"the confirmation did not come by mail on
   that thread, and its channel is not recorded"_. At 01:00 Aurel Mrruku took Fabrizio
   Paganelli aside — _"ti posso rubare 2 minuti … prima che facciamo avanti e indietro
   con le email"_ — showed him `OC 1/77571`, and asked whether orders with no invoice
   but a 2021 due date should go onto the new editions. Fabrizio Paganelli: **"Si,
   si."** Aurel Mrruku: _"Quindi gli sposto sulle nuove edizioni … finisco anche questi
   quattro e ho finito."_ The 16:29:05Z mail thanking him for the confirmation follows
   it by half an hour.
2. 🔑 **The 01/01/2021 due date is a client convention, not a data defect.** Asked
   where it comes from, Fabrizio Paganelli: _"erano quelli che noi avevamo messo …
   **per gli ordini che devono essere ancora fatturati abbiamo messo a 1121**"_. 🟢 So
   the 645 Mexal lines carrying it, and the 75 orders of the 10/12 load, are marked
   that way **deliberately, to mean "not yet invoiced"**. ⚠ Whether the placeholder
   still distorts the tranches or the payment reminders is unchanged and unchecked —
   but it is no longer an unexplained artefact of the November migration.

⚠ **And a correction the client needed.** Fabrizio Paganelli stated on the same call
that the migrated 2025 tickets would be `non utilizzato`; Elena Spini corrected him to
**`Utilizzato`** — _"hai detto saranno tutti su non partecipato, invece il contrario"_,
answered _"vabbe, ho sbagliato"_. 🔴 **The client's own understanding of the close-out
that had run hours earlier was wrong**, which matters because the differentiated-send
proposal they tabled the same afternoon depends on the distinction →
[OI-418](OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md).
