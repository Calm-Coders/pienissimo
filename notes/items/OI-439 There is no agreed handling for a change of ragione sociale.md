---
id: OI-439
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-16
depends_on: [OI-434, OI-408]
severity: high
uncertain: the two fields are named only as they appear in the client's screenshot wording - "Azienda precedente" and "Azienda obsoleta" - and their API names were not established; the screenshot was not opened. Whether "Azienda Obsoleta" is a checkbox, a picklist or a formula is unknown, and what it currently does to the record is unknown. Whether the client means Mexal issues a new customer code on a name change is not stated
source: Gmail 1a27f1c8b5a864ea 2026-12-16 13:48:24Z
---

# OI-439 - There is no agreed handling for a change of ragione sociale

**Two customers have changed their company name, the fields for it were built in advance,
and nobody ever decided what happens to the open orders and the referenti. The client is
asking ROMI how to use what ROMI built.**

## The question

Fabrizio Paganelli, **16 December 13:48:24Z**, subject `Cambio Ragione Sociale`, with a
screenshot:

> _"Abbiamo gia un paio di casi cambio ragione sociale. **Avevamo gia previsto i campi
> evidenziati** (Azienda precedente e Azienda obsoleta). Volevamo capire con voi:
> **la modalita di gestione corretta, nel caso in cui sulla vecchia ragione sociale ci
> siano presente ancora ordini da fatturare**; **come gestire i referenti** (possono essere
> trasferiti dalla vecchia alla nuova, in qualche modo?). Sulla vecchia ragione sociale
> possiamo impostare "Azienda Obsoleta"=SI. **In questo caso l'account rimane attivo?**
> Poi magari ne parliamo meglio."_

## 🔴 Three unanswered questions, all of them about data already in production

1. **Orders still to be invoiced on the old company.** These carry tranches, a
   scadenziario and tickets. Moving or leaving them are both consequential and neither is
   specified.
2. **Referenti transfer.** Contacts hang off the old Account; the client asks whether they
   can be moved.
3. **What `Azienda Obsoleta = SI` actually does.** The field exists and the client does
   not know whether setting it deactivates the Account. 🔴 **A field was delivered without
   its behaviour being stated anywhere the client can read.**

## 🔑 It is the same shape as the duplicated customers

[OI-408](OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md)
records six customers that exist twice in production because a new Mexal code arrived for
a VAT number already held, and the client's ruling there was _"No lo storico non va
spostato"_ — **history stays on the old record**. 🔑 **If that ruling holds here, the
answer to question 1 is already given**: the orders stay on the old company and the new
one starts empty. ⚠ **That is an inference across two cases, not a stated policy**, and
the client is asking precisely because no policy exists.

## What is owed

- **A written handling procedure** for a name change, covering the orders, the referenti
  and the Account state.
- **What `Azienda Obsoleta` does today**, which needs the org or the field metadata.
- 🔴 **It is needed now** — the client says _"abbiamo gia un paio di casi"_, in production.
