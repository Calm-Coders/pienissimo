---
id: OI-388
type: open-item
status: open
owner: Aurel Mrruku
with: Anita Aga, Elena Spini, Fabrizio Paganelli, Daniela Morgese
org: both
raised: 2026-11-30
updated: 2026-11-30
depends_on: [OI-380, OI-387]
blocks: [fase-1-closure]
severity: high
uncertain: the 10 January completion date and the 15-day estimate are Aurel Mrruku's own figures given in a two-person internal call and are not confirmed by Angelo Pastorelli, who was to be told a number the same afternoon; what that number was is not recorded. The distinction between fatturato and incassato was asked of the client twice and never answered. No requirement id exists for any of this
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
also_source: Gmail thread 1a22d694d9acad23 2026-11-30 17:03:12Z; notes/meetings/2026-11-30 INTERNA Scadenziario e note di credito.md
---

# OI-388 - The scadenziario reverse flow is agreed and unbuilt

**The forward path is live: Mexal marks an invoice paid, the asset goes from
Ordinato to Disponibile, the ticket flow runs. The reverse path does not exist.
On 30 November the client validated what it should do, ROMI confirmed it in
writing the same evening, and it is now the first half of a release estimated at
15 days and promised "entro il 10 di gennaio".**

## What was agreed

Validated on the [30/11 client call](../meetings/2026-11-30%20Next%20step%20-%20scadenziario%20e%20note%20di%20credito.md)
and put to the client in writing in Elena Spini's recap mail of **30/11
17:03:12Z**.

| # | Rule | Source |
| --- | --- | --- |
| 1 | When an invoice payment state moves **from paid to any earlier state, blank included**, the asset returns from **Disponibile** to **Ordinato** | recap mail; call |
| 2 | **The opportunity does not move.** It stays Chiusa Vinta, which it becomes on the **first** paid instalment | [the decision](../decisions/Decision%20-%20the%20opportunity%20does%20not%20roll%20back%20when%20a%20payment%20reverses.md) |
| 3 | Instead, every such change raises **a notification and a task to the commercial who handled the opportunity** | call; recap mail |
| 4 | The order carries an **"in sospeso" indicator visible in the header**, which clears when the correct payment arrives | recap mail |
| 5 | **No control on tickets already named or sent.** The QR code stays valid and check-in does not verify asset state | recap mail; call |

## How it is to be built

From the [internal call](../meetings/2026-11-30%20INTERNA%20Scadenziario%20e%20note%20di%20credito.md)
an hour later — detail that is **not** in the client mail:

- **A trigger on the invoice/scadenza**, not on the instalment. The condition is
  deliberately coarse: previous state paid, new state anything else.
- The indicator is **a new value on the existing order status field** (_"stato
  mexal"_), not a new field.
- **Three records update, not two** — **asset → order line → order**. Elena Spini
  tried to drop the order line; Aurel Mrruku held that one invoice spans several
  lines and several assets.
- 🔴 **No ticket may ever be Disponibile on a credit-noted order line** — credit
  notes arrive from Mexal carrying a paid flag, so this path must be bypassed for
  them. See [OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md).

## The two realities that trigger it

Both from Fabrizio Paganelli, on the call:

1. **A mis-registered collection**, noticed a day or two later. _"e soggetta
   all'errore umano, pero e capitato veramente poco"_ — and reconciliation is
   continuous.
2. **The monthly RID/RiBa run on the 20th**, which sets instalments to `E`;
   a bounce at month end then removes `E`/`P`, or the state returns to blank where
   payment was due by transfer.

## 🔴 Why the hard case was ruled out, and by whom

The scenario ROMI raised — asset reverted after the QR code has gone out and been
named — was refused as a non-event by **Daniela Morgese**:

> **"non e che una casistica succede raramente, non succede proprio, cioe non
> diciamo cose che non hanno senso... e inutile che noi mettiamo 1 2 3 4 e vari
> eventuali a investire tempo ed energia"**

Her reasons: under-date payments are transfers or cards, and RiBa blocks carry at
least 10-15 days of margin before the event, so reconciliation always catches it
first. Angelo Pastorelli agreed on cost grounds — _"sono cose che capitano tre
volte all'anno"_. Fabrizio Paganelli: _"fare le regole sulle eccezioni fai
fatica"_.

⚠ **This is a deliberate, client-owned acceptance of residual risk**, not an
oversight. If check-in is ever to verify asset state, the check-in app must call
Salesforce, and the recap mail says so: _"oggi e fuori perimetro"_.

## Timing

- **15 working days** for both this and [OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md)
  together, including migration, client testing and deploy.
- **"entro il 10 di gennaio"** (Aurel Mrruku). ⚠ The 10th is a Sunday; the working
  day is the 11th.
- Work to start **1-2 December**. 🔴 Aurel Mrruku is on leave around **20-26
  December** (exact dates uncertain).
- 🔑 **It does not gate adoption.** Daniela Morgese: _"per questi due casi non e
  bloccante... io andrei avanti"_. The sequence is go live after the migration,
  then this as the first release.

## 🔴 What is owed

- **A build owner who is actually available.** Aurel Mrruku assigned _"la maggior
  parte del lavoro"_ to Anita Aga on the morning before she starts on another
  project ([OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)).
  **The two plans are incompatible.**
- **The number Elena Spini gave Angelo Pastorelli** on the ~12:57 call, and whether
  he accepted 10 January.
- **An answer on `fatturato` versus `incassato`** — asked twice, never given.
- **A requirement id.** This is a client-agreed scenario confirmed in writing with
  **no entry in the register, which stays v1.6**, and no acceptance criteria.
- **Confirmation that the client accepts the recap mail.** It invites corrections
  — _"se qualcosa non vi torna, rispondete a questa mail"_ — and no reply existed
  when this sweep ran.
