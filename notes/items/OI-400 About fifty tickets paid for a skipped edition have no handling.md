---
id: OI-400
type: open-item
status: open
owner: Elena Spini
with: Daniela Morgese, Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-04
updated: 2026-12-09
depends_on: [OI-392, OI-405]
blocks: [fase-1-closure]
severity: high
uncertain: the count "circa 50" is ROMI's, given to the client without a stated derivation, and no query or report behind it appears in any source. Whether these are the same customers as any previously discussed ticket scenario is not stated. "Biglietto omaggio" is offered explicitly as one hypothesis among others, not as a decision
source: Gmail thread 1a2404accb193dd6 2026-12-04 09:02:41Z
also_source: Gmail thread 1a241a5d08efe330 2026-12-04 15:21:55Z; Drive 1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc 2026-12-09; Gmail thread 1a25c090ead784d1 2026-12-09 18:20:15Z
---

# OI-400 - About fifty tickets paid for a skipped edition have no handling

**A new ticket scenario reached the client in writing on 4 December: roughly fifty
customers paid for an edition they then did not attend. How to treat them is
undefined, a complimentary ticket is floated as one option, and a dedicated meeting
was booked for 9 December — the day before the migration data is due.**

## What the client was told

From Elena Spini's migration recap mail to Pienissimo, **4 December 09:02:41Z**,
under _BIGLIETTI_:

> _"**Clienti che hanno pagato ma saltato un'edizione (circa 50 biglietti)**: la
> gestione è da definire, tra le ipotesi c'è il **biglietto omaggio**. Facciamo un
> meeting dedicato di circa un'ora, indicativamente mercoledì 9/12."_

🔑 **This is a new scenario in the record.** The 30 November call settled the
scadenziario reverse flow and the credit-note design and ruled the
already-sent-ticket case and check-in verification out of scope; this is none of
those. It is a commercial-remedy question about customers who are owed something.

## 🟢 The meeting was booked the same day

The invitation went out at **15:21:55Z on 4 December**:

| | |
| --- | --- |
| **Title** | `[ROMI-PIENISSIMO] - Temi aperti biglietti` |
| **When** | **Wednesday 9 December 2026, 11:00-12:00 CET** |
| **Organiser** | Elena Spini |
| **Guests** | Elena Spini, the Pienissimo amministrazione mailbox, Fabrizio Paganelli, Aurel Mrruku (**attendance optional**) |

Its agenda carries two items — this one, and the past-event asset state
([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)).

🟢 **ROMI committed to sending this invitation in the same mail and then sent it**,
which is worth recording given that the 3 and 4 December training invitations were
promised repeatedly and never sent
([OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).

## 🔴 Why its placement is a problem

| Date | What it carries |
| --- | --- |
| **Wed 9 Dec** | this meeting (11:00-12:00) — and the client's own month-end close, _"hanno bisogno del 9 per chiudere"_ |
| **Thu 10 Dec** | the client's full export is due by 11:00, 12:00 at the latest |
| **Fri 11 Dec** | the migration runs |
| **Mon 14 Dec** | go-live |

🔴 **A design decision about ~50 paying customers is scheduled one day before the
data freeze and three days before go-live.** If the answer is a complimentary
ticket, something has to create those tickets — and the only ticket-creation
mechanism in this system is an order load
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
which happens on the 11th. ⚠ **Nobody has said whether the remedy has to be inside
the migration or can follow it.**

## 🔴 What is owed

- **The decision itself** — complimentary ticket, refund, credit note, or nothing.
  The credit-note object exists as a design
  ([OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)) and is
  unbuilt until mid-January, so it cannot serve this before go-live.
- **The derivation of "circa 50"** — which query, over which editions, as at when.
- **Whether the remedy must land inside the 11 December migration.**
- **A requirement id.** This is a new commercial rule stated to the client with no
  entry in the register and no acceptance criteria.
- **Whether a complimentary ticket is even representable** — no note records a
  zero-price or comped ticket path through the bundle and order flow.

## 🟢 2026-12-09 - the meeting happened, the derivation is answered, and there is a decision

**The 11:00 meeting ran, and for the first time this item has a transcript rather
than a second-hand summary.** `[ROMI-PIENISSIMO] - Temi aperti biglietti`, 9 December
11:01 CET, **68 minutes**, with Gemini notes and a **full transcript** shared at
11:17:51Z (Drive `1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc`, owner Elena Spini).

🟢 **Attendance, first-hand from the transcript** — and it is better than the
invitation promised: **Elena Spini, Aurel Mrruku, Fabrizio Paganelli and Rebecca
Marmo.** Aurel Mrruku was optional and came; Rebecca Marmo was not on the invitation
and is the person who actually has to run the remedy.

### 🟢 The derivation of _"circa 50"_, at last

Elena Spini, on the call, pointing at the population on screen:

> _"per l'Academy circa una cinquantina di biglietti … comunque sono stati pagati.
> E da questo account, ad esempio, lui ha pagato questo biglietto, ma in realtà non
> è stato utilizzato, quindi non hanno usufruito del biglietto, quindi hanno
> chiesto…"_

🔑 **So it is one edition, not a sweep across many: the _Academy 2026_.** The Gemini
summary renders it as around fifty Academy 2026 tickets that are _"erroneamente
contrassegnati come utilizzati a causa dell'importazione massiva, nonostante i
relativi partecipanti non abbiano preso parte all'evento"_. ⚠ **The transcript line
is garbled on exactly that point** (_"non sono inutilizzato"_), so whether the ~50
are currently `Utilizzato` by import artefact or `Disponibile` is **not** settled
here — the number and its edition are. 🔴 **Still no query, report or list** behind
the figure.

🔑 **Aurel Mrruku drew the line this item needed**, against mixing the two agenda
points:

> _"prima di tutto ti dico che non sarà Academy 2027, gennaio 2027, perché stiamo
> parlando di eventi passati, non mischiare le cose, quindi andranno in utilizzato
> tutti i biglietti degli eventi passati"_

So the bulk close-out
([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md))
and this remedy are **separate operations on the same records**, and the close-out
runs first.

### 🟢 The decision

**Complimentary tickets for the Academy 2027 edition**, created as new zero-value
opportunities. Elena Spini's mail to the client the same evening, 18:20:15Z, opens
with the ruling: _"Pienissimo ha deciso di offrirgli la possibilità di venire
all'Academy 2027, senza costi aggiuntivi."_

🔑 **So of the four options this note listed — comped ticket, refund, credit note,
nothing — the first was chosen**, and it was the client's own decision, not ROMI's.
🟢 It also removes the dependency on the unbuilt credit-note object
([OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)).

🟢 **The question "must the remedy land inside the migration?" is answered: no.** It
is a post-go-live manual exercise on new opportunities, not part of the 10-11
December load. That removes this item from the critical path of the migration.

### 🔴 And it cannot be done without a procedure that does not exist

🔴 **The mechanism was tested on the call and it fails** — a zero-value quote forced
to signed does not generate an order, and a zero invoice cannot be issued at all.
What the client received instead is a **seven-step manual procedure** plus a stopgap
that mutates contact data → **[OI-405](OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)
and [OI-406](OI-406%20The%20client%20was%20told%20to%20swap%20the%20main%20referente%20to%20suppress%20the%20quote%20mail.md),
both new.**

🔴 **Rebecca Marmo said on the call what this costs her**, twice — the burden of
recreating many zero quotes and collecting DocuSign signatures, and _"a me diciamo
che la cosa che mi preoccupa, Fabri, è questa parte della firma … su queste 50
dell'Academy"_. ⚠ **No one answered the volume objection**; Elena Spini suggested
reaching the customers through the tutors instead, and the thread moved on.

🟡 Rebecca Marmo also verified one named client company as a worked example on the
call. ⚠ **The company is deliberately not recorded here** — that such specific cases
were checked is the finding.

### 🔴 What is still owed

- **The list of the ~50**, as a query or export, with its as-at date. Four runs of
  asking.
- **Who executes the procedure** and when, against that list.
- **An answer from Pienissimo** to the 18:20Z mail. 🔴 **No inbound client mail for
  nineteen days** — so the remedy they decided has been acknowledged by nobody in
  writing.
- **A requirement id.** Unchanged.
- **The Academy date it has to be ready for** — stated on this call only as _"metà
  gennaio"_ ([OI-391](OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)).
