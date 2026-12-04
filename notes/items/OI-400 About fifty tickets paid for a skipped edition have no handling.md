---
id: OI-400
type: open-item
status: open
owner: Elena Spini
with: Daniela Morgese, Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-04
updated: 2026-12-04
depends_on: [OI-392]
blocks: [fase-1-closure]
severity: high
uncertain: the count "circa 50" is ROMI's, given to the client without a stated derivation, and no query or report behind it appears in any source. Whether these are the same customers as any previously discussed ticket scenario is not stated. "Biglietto omaggio" is offered explicitly as one hypothesis among others, not as a decision
source: Gmail thread 1a2404accb193dd6 2026-12-04 09:02:41Z
also_source: Gmail thread 1a241a5d08efe330 2026-12-04 15:21:55Z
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
