---
id: OI-470
type: open-item
status: open
owner: Aurel Mrruku
with: Fabrizio Paganelli, Elena Spini
org: both
raised: 2026-12-31
updated: 2026-12-31
depends_on: [OI-404, OI-173]
blocks: [OI-448]
severity: high
uncertain: which value Germany should carry - P or S - is the question Aurel Mrruku put to the client and nobody has answered. Whether one value is right for every foreign country, EU and extra-EU alike, is also unanswered. The org was not inspected, so whether production carries the same 29 rows as source is not verified - OI-404 records that the San Marino row was edited live in production and never brought back into the repository, so source and org are known to disagree on at least one row of this table
source: Gmail 1a2cb87512ffc82e 2026-12-31 09:56:10Z and 11:54:03Z, read in full; force-app/main/default/customMetadata/Residenza_Fiscale.*.md-meta.xml
---

# OI-470 - Salesforce sends an e-invoicing value Mexal rejects for every foreign country

**A production order could not be invoiced because Mexal refused the customer
anagrafica update that runs immediately before the order is sent. The value
Salesforce sends for `Fatturazione elettronica` is one Mexal does not accept — and
source shows the same value on 27 of the 29 fiscal-residence rows, which is every
country except Italy and San Marino.**

## What the client reported

`amministrazione@pienissimo.com`, writing as Fabrizio, **31 December 09:56:10Z**, to
Elena Spini and Aurel Mrruku:

> _"dovremmo fatturare questo ordine, ma non è passato su mexal / potreste verificare
> il motivo ?"_

## What ROMI found, in writing to the client

Aurel Mrruku, **31 December 11:54:03Z** — **one hour and fifty-eight minutes later**:

> _"l'ordine 00009387 (COSENZA GASTRO GMBH) non è passato perché Mexal ha rifiutato
> l'aggiornamento dell'anagrafica del cliente, che avviene subito prima dell'invio
> dell'ordine._
>
> _Per i clienti tedeschi Salesforce invia il campo "Fatturazione elettronica" con
> valore N, mentre **Mexal accetta solo P (PDF) o S (B2B)**. La stessa impostazione vale
> per tutti i Paesi esteri tranne San Marino, quindi da capire se va corretta anche per
> i prossimi ordini."_

🔑 **The anagrafica update is a precondition of the order send**, not a parallel job.
When it is refused, the order never leaves Salesforce — so this is an order-blocking
fault, not a data-quality one.

## Source settles the scope the mail left open

The table is **`Residenza_Fiscale__mdt`**, read by `FiscalResidenceResolver` and sent by
`MexalCustomerCreateService` (`MexalCustomerCreateService.cls:174-217`). It holds **29
records** in `force-app`, and their `Fatturazione_Elettronica__c` values are:

| Value | Rows |
| ----- | ---- |
| `S` | `IT` only |
| `P` | `SM` only |
| **`N`** | **the other 27** — AT, BE, BG, CY, CZ, **DE**, DK, EE, ES, FI, FR, GR, HR, HU, IE, LT, LU, LV, MT, NL, PL, PT, RO, SE, SI, SK and the `Altri_Paesi` catch-all |

🔴 **So the mail's _"da capire se va corretta anche per i prossimi ordini"_ is answered
by source: every foreign customer is affected, not only German ones**, and the
`Altri_Paesi` default means a country with no row of its own gets `N` as well. Germany is
simply the first one to have been invoiced.

⚠ **Read from `force-app` on `DevMain` at `38ff03b`. The org was not opened.**
[OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)
records that this very table was edited **live in production** on 9 December and never
brought back into the repository, so source and production are already known to disagree
on the `SM` row. Whether the other 27 rows match production is unverified.

## What is being waited on

Aurel Mrruku asked the client two questions to unblock it:

1. **Which value for Germany, `P` or `S`** — and whether the same value serves every
   other foreign country, EU and extra-EU.
2. Whether the 2027 accounting year is open on Mexal —
   [OI-472](OI-472%20Whether%20the%202027%20accounting%20year%20is%20open%20on%20Mexal%20is%20unanswered.md).

> _"Appena ci confermi il valore, aggiorniamo l'impostazione e reinviamo l'ordine."_

🔴 **No reply from the client at the time of this sweep.** The mail went out at 11:54:03Z
on 31 December and the account has received nothing since.

## Why it is not only this order

🔑 **The 1 January San Marino obligation lands tomorrow** — the subject of
[OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)
— and this is the same custom metadata table, in the same field family, found wrong on a
different set of rows. Two separate Mexal rejection families are now open at once: this
one and the exemption-Natura mismatch of
[OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md).
Nothing in the records connects their root causes; they share only the table and the
integration.

## Related

- [OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md) — the other open Mexal order-rejection family
- [OI-471](OI-471%20Two%20orders%20are%20rejected%20by%20Mexal%20for%20an%20uncoded%20payment%20code.md) — found during the same investigation, different cause
- [OI-173](OI-173%20San%20Marino%20fiscal%20transcoding%20table.md) — the transcoding table itself
- [the Mexal integration mapping workbook](../The%20Mexal%20integration%20mapping%20workbook.md)
