---
id: OI-390
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini
org: ROMI
raised: 2026-11-30
updated: 2026-12-01
depends_on: [OI-353, OI-388]
blocks: [go-live]
severity: high
uncertain: the finding is Elena Spini's, reported in a one-to-one DM with one example record and no analysis - how many assets are affected, which editions, and whether the cause is the migration or the asset state machine are all unestablished. Aurel Mrruku had not replied in any source read on 30 November
source: Slack D0B5QHS2T7H 2026-11-30 16:46:51-16:47:54 CET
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
