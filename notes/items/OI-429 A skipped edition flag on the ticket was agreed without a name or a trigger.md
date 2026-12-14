---
id: OI-429
type: open-item
status: open
owner: Elena Spini
with: Rebecca Marmo, Fabrizio Mastracci, Aurel Mrruku
org: both
raised: 2026-12-14
updated: 2026-12-14
depends_on: [OI-418, OI-400]
blocks: []
severity: medium
uncertain: the field has no agreed API name - four candidate labels were spoken in the room and none was chosen. Who raises the flag, and when, was explicitly deferred. No ROMI delivery date was given and no ticket exists for the build; the commitment is verbal, on the call, and the only developer who could make it was absent from it
source: meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md 00:15-00:22
---

# OI-429 - A skipped edition flag on the ticket was agreed without a name or a trigger

**ROMI committed on the 14 December call to add a boolean on the ticket marking a holder
who skipped an edition. It is the one thing from the differentiated-send request that
survived the meeting — and it left the room with no name, no owner for raising it, and
no date.**

## What was agreed

Elena Spini, **00:17**, inventing the field in the room:

> _"ci potrebbe essere **un campo in più che sul biglietto** … per indicare che il
> biglietto in realtà è un biglietto tipo speciale perché … **un'edizione saltata**"_

and committing to it at **00:22**:

> _"lato nostro sarà semplicemente **vi aggiungiamo un flag true** e poi voi fate tutte
> le regole che volete, ma il giro per ora è così"_

Fabrizio Mastracci accepted it as sufficient for the marketing side, **00:18**:

> _"a me basterebbe già in effetti **quel il campo lì** e il fatto che ha ricevuto tutti
> i reminder e che lo status lì è come lo volete"_

### The design it sits inside

🔑 **The ticket is not reused — a new one is issued and flagged.** Elena Spini corrected
the client's language explicitly at **00:16**: _"non dite biglietto vecchio perché **il
biglietto è sempre nuovo** … riferito all'edizione nuova"_. So the holder who skipped
Academy 2026 gets a **new** Academy 2027 asset carrying the flag, through the ordinary
quote → order → payment → ticket chain
([the ticket lifecycle](../flows/The%20ticket%20lifecycle.md)). Elena Spini, **00:20**:
_"facciamo il giro completo, quindi asset disponibile e nomina dei biglietti"_.

🔑 **That resolves, in ROMI's favour, the client's attempt to edit the existing asset
instead** — point 2 of the
[OI-418](OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)
mail. Elena Spini, **00:07**: _"se tu mi modifichi un record esistente **perdi lo
storico** … ma perché dovete sporcare in questo modo il CRM?"_

## 🔴 What it does not have

1. 🔴 **No name.** Four were spoken and none chosen: _"edizione saltata true"_,
   _"edizione passata saltata"_, _"salto edizione true"_, _"edizione passata true"_ —
   Elena Spini closing on _"Boh, non lo so neanche io"_ (**00:17-00:20**). ⚠ **There is
   no API name in any source**, so nothing can be built or tested against it.
2. 🔴 **No rule for when it is raised.** Elena Spini deferred it outright, **00:19**:
   _"poi poi capiamo quando va alzato questo flag"_. Nothing says whether it is set by
   the person creating the manual order, by a flow at edition close, or at ticket
   generation.
3. 🔴 **No rule for a second skip.** Rebecca Marmo put the case precisely at **00:21** —
   a holder flagged for skipping 2026, who then also misses 2027, keeps the same flag and
   is indistinguishable: _"devi poi nell'Academy 2028 controllare che **io ne ho già
   saltate due**"_. Elena Spini deferred that too: _"tutte queste regole poi le mettiamo
   in piedi quando facciamo il flusso"_. **A boolean cannot carry a count.**
4. ⚠ **No ROMI owner was in the room.** The only developer was absent →
   [OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).

## What is owed

- **The API name, the object and the type** — and whether a boolean is the right shape
  given point 3.
- **The rule that raises it**, and who owns it.
- **A build date**, against a client who has a February send already planned.
