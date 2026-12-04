---
id: OI-390
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini
org: ROMI
raised: 2026-11-30
updated: 2026-12-04
depends_on: [OI-353, OI-388]
blocks: [go-live]
severity: high
uncertain: the finding is Elena Spini's, reported in a one-to-one DM with one example record and no analysis. Aurel Mrruku answered on 2 December, but from memory and with an explicit caveat that he had to check the meeting records - so the agreed remedy is attested as his recollection, not as a decision read off a record. How many assets are affected and across which editions is still unestablished, and nobody has yet distinguished a migration artefact from a state-machine gap
source: Slack D0B5QHS2T7H 2026-11-30 16:46:51-16:47:54 CET
also_source: Slack D0B5QHS2T7H 2026-12-02 16:41:28-16:49:52 CET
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
   scadenziario reverse flow rolls back *to* Ordinato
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
