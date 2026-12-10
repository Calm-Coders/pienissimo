---
id: OI-403
type: open-item
status: open
owner: Aurel Mrruku
with: Fabrizio Mastracci, Elena Spini, Anita Aga
org: ROMI
raised: 2026-12-07
updated: 2026-12-10
depends_on: [OI-392, OI-394]
blocks: [go-live]
severity: high
requirement:
uncertain: how many records the 3 December run created, and with which account, product and edition, is not stated anywhere. The recap confirms the run and its positive outcome but names no record, no id and no count. Whether the records were removed afterwards is also unrecorded - this is absence of evidence, not evidence that they are still there
source: Gmail thread 1a251837bca62ecf, 2026-12-07 17:18:05Z
---

# OI-403 - The 3 December production test records have no cleanup owner before the load

**ROMI ran the full ticket chain in production on 3 December and it passed. That
run necessarily created a live opportunity, a signed quote, an order, a paid
invoice and an asset in the client's production org. Nothing records what they
are, nobody owns removing them, and the client's full data export loads into the
same org on 10-11 December.**

## What the run created

From Fabrizio Mastracci's recap mail, **7 December 17:18:05Z**:

> _"Sessione "Flusso Finale MKT": **test end-to-end in produzione** del flusso
> biglietti (opportunità, preventivo firmato con DocuSign, ordine, pagamento della
> fattura, asset da "Ordinato" a "Disponibile", invio email di registrazione
> all'evento), **con esito positivo**."_

Every stage named is a record written to production:

| Stage | Record |
| --- | --- |
| opportunità | `Opportunity` |
| preventivo firmato con DocuSign | `Quote` + a DocuSign envelope |
| ordine | `Order` and its lines |
| pagamento della fattura | an invoice and a payment/tranche record |
| asset da Ordinato a Disponibile | `Biglietto__c` / asset |
| invio email di registrazione | an event invitation and a send |

🔑 **This is a direct consequence of the flow having no test seam.** Aurel Mrruku
established on 2 December that there is no way to produce a demonstrable ticket
without walking the entire production chain
([the lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)).
A successful rehearsal and a set of fake production records are the same event.

## 🔴 Why the date matters

The migration plan put to the client on 4 December
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)):
**exports 10/12**, **import and fixes 11/12**, **go-live 14/12**, and the export is
a **full** one, not a delta. So:

- 🔴 **the test records are in the org the load lands in**, and the load resolves
  editions by product and date — the same mechanism that already refused a mapping
  three times on 2 December
  ([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md))
  and left a live product unmapped
  ([OI-394](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md));
- 🔴 **a production test edition is part of that same unresolved knot.** OI-392
  already carries the test edition built in production on 2 December; this run is
  a second set of records on top of it;
- 🔴 **production test orders have been impossible to delete before.** The 3
  November end-to-end run recorded exactly that problem, and it was never closed;
- 🔴 **the client sees this data on 14 December.** _"tutti operativi su
  Salesforce"_ means the client's tutors working in the org these records are in,
  and a stray paid order against a real-looking account is a reporting defect the
  moment anyone opens a report.

## What is not known

⚠ **The recap names no record, no id, no account and no count**, and no Drive
artefact or transcript exists for the session — the recording link in the mail is
**not accessible to this account** (OI-378). So this note records the
*consequence* of a run that is confirmed in writing, not an inventory. ⚠ It is
equally unrecorded whether somebody deleted them the same afternoon.

## 🔴 What is owed

- **An inventory**: which opportunity, quote, order, invoice, asset and event
  invitation the 3 December run created, with ids.
- **A cleanup decision and an owner**, before the 10/12 export arrives — and
  whether the records *can* be deleted, given the 3 November finding that
  production test orders could not be.
- **Whether the test edition and the test products are in the way of the load**,
  which is the same question OI-394 has been waiting on for five days.
- **A rule for the next rehearsal.** The flow has no test seam, so every future
  demonstration creates the same residue; nothing says who clears it.

## 🟡 2026-12-09 - one record has an owner, the rest still do not

**Elena Spini took one action out of this item and nobody took the others.** From the
9 December call's next-step list, under her name:

> _"**Cancellare il record di test** identificato tramite l'ID annotato
> sull'edizione test"_

🟢 **So an id does exist somewhere** — written onto the test edition itself — which
is the first evidence in this item that any of the 3 December production records can
be located at all. 🟢 And it is owned, by name, by the person who created it.

🔴 **It is one record.** The chain the 3 December session ran end to end wrote an
opportunity, a signed quote, an order, a paid invoice, an asset moved to
`Disponibile` and an event registration mail
([the lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)).
**One deletion does not cover that**, and no inventory of the rest was produced,
asked for or mentioned on a call that spent 68 minutes on ticket data with the
client's administrative lead present.

🔴 **The deadline passed inside this window.** The client's full export was due
**10 December** and the load runs **10-11/12**
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
so the test records are now going to be in the org while real data lands on top of
them. ⚠ The 3 November finding that production test orders could not be deleted still
stands and was not raised.

🟢 **The related test-edition mapping is at least no longer half-done** — the product
was restored on 9 December at 14:22 CET
([OI-394](OI-394%20The%20product%20removed%20from%20the%20live%20edition%20mapping%20must%20be%20restored.md),
now **resolved**) — ⚠ which implies something happened to the test edition's dates or
status, and **nothing says what.**

## 2026-12-10 - 🟢 permission arrived, for a wider set

Pienissimo authorised deleting the **twenty test companies** in production together
with their orders, referenti, opportunities and locali — _"Ok, cancellate pure tutto
per le aziende di test"_, 16:29:00Z →
[OI-409](OI-409%20The%20client%20authorised%20deleting%20the%20twenty%20production%20test%20companies.md).

🟢 **The permission this item was missing now exists in writing.** ⚠ **It is not the
same list.** That authorisation is scoped to companies present in Salesforce and
absent from the export; whether all six of the 3 December records fall inside it is
**unverified**, and nothing records the deletion being executed.

**Still owed:** an inventory of the 3 December records against the authorised twenty,
and confirmation that whatever is deleted does not trigger the ticket, invoice or
Mexal automations while the migration is mid-flight.
