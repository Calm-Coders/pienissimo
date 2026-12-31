---
id: OI-448
type: open-item
status: open
owner: Aurel Mrruku
with: Fabrizio Paganelli, Elena Spini
org: both
raised: 2026-12-17
updated: 2026-12-31
depends_on: [OI-404, OI-446, OI-97]
blocks: [OI-417]
severity: high
uncertain: that the fault is the San Marino fiscal-residence configuration is the client's hypothesis, stated as "forse", plus the agreement of the two error texts - it is not verified. Which record supplies the exemption code - the product, the account's fiscal residence, or the Mexal article - is not established, and the org was not inspected. Whether real customer orders are affected as well as these two test accounts is unknown
source: Gmail 1a2836374f66bd93 2026-12-17 09:44:20Z, screenshot opened; Gmail 1a27fc1d3b997318 2026-12-16 16:48:57Z, screenshot opened
---

# OI-448 - The Mexal order integration fails on an exemption Natura mismatch

**Two production orders have now failed to reach Mexal with the same error, two days
apart, and the client thinks it is because the account is a San Marino customer. If he
is right, this is [OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)
producing its first live failure, fifteen days before the obligation.**

## The error

Both order screenshots carry the same banner, read from the attachments on **17 December**
— the first time either was opened:

> **Errore integrazione Mexal**
> _"Creazione ordine Mexal fallita (HTTP 400): **6001 - errore gestionale [Codice di
> esenzione con Natura differente da quella prevista N4 (riga 1)]**"_

🔑 **`N4` is the Italian e-invoicing _Natura_ code for exempt operations.** Mexal is
rejecting the order because the exemption code on the first line resolves to a different
_Natura_ from the one Mexal expects for that line.

## The two orders

| Order | Order date | Created by | Amount | Payment condition | Origin | Mexal status |
| --- | --- | --- | --- | --- | --- | --- |
| `00009377` | 15/12/2026 18:00 | **Landing Page Site Guest User** | stated on the record | `RID FINE MESE DATA FATTURA` | quote `Richiesta per Performance Plus Rinnovo`, contract `00000108` | **Fallito** |
| `00009396` | 17/12/2026 10:37 | Amministratore Pienissimo | stated on the record | `BONIFICO DATA FATTURA` | WooCommerce (`WooCommerce Order Key` present) | **Fallito** |

🔒 Amounts and the agent code on the records are deliberately not copied here. Both
orders are on the account `TEST PIENISSIMO SRL` and both sit at **`Ordinato`** with
`ID Ordine Mexal` empty.

🔑 **The first was created by the public guest user**, not by hand — so the failure is on
the live landing-page/Performance-Plus path, not only in manual testing, even though the
account is a test one.

## The client's reading

Fabrizio Paganelli, **17 December 09:44:20Z**, subject `Errore Integrazione Mexal`:

> _"Si tratta dello stesso errore che vi ho gia segnalato. **Forse la cosa dipende che il
> codice Account (anche se di test) e un cliente di San Marino**"_

⚠ He marks it _"forse"_. Nobody at ROMI has answered it.

## Why it matters

1. 🔴 **It is the live expression of [OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md).**
   The San Marino `Residenza_Fiscale__mdt` record governs `Fatturazione_Elettronica__c`
   and `Sezionale_IVA__c`; the repository still holds `P` and `1` against the `S` and `5`
   reportedly set in production on 9 December, and nothing has reconciled them.
   **Fifteen days to the obligation.**
2. 🔴 **An order that fails to reach Mexal is an order that cannot be invoiced.** It stays
   `Ordinato`, the scadenziario never sees it, and nothing downstream fires.
3. 🟢 **The per-record surface already exists** — a `Mexal Integration Status` field, an
   `Errore integrazione Mexal` banner and a **`Reinvia a Mexal`** button are all on the
   Order page. 🔴 **What does not exist is the aggregate**, which is exactly
   [OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md):
   nobody is told, and the client found both of these by looking.

## What is owed

- **Which exemption code is being sent and from where** — product, account fiscal
  residence, or the Mexal article registry.
- **Whether the San Marino hypothesis is right**, which is one org query and one Mexal
  read.
- **Whether any non-test order has failed the same way** since 9 December.
- **An answer to the client**, who has now reported the same error twice.

## 2026-12-31 - still unanswered, and now one of three open Mexal rejection families

🔴 **Fourteen days and nobody has answered Fabrizio Paganelli's _"forse"_.** His
17 December hypothesis — that the fault follows the San Marino fiscal residence — has
never been confirmed or refuted by anyone at ROMI, and the **1 January obligation it
points at arrives tomorrow** ([OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)).
Nothing in the 29–31 December window touched it.

🔑 **Two further rejection families opened on 31 December**, both found when the client
chased an unrelated order:

| Item | Error | Where ROMI believes the fault is |
| ---- | ----- | -------------------------------- |
| this note | `6001 … Codice di esenzione con Natura differente da quella prevista N4` | not established |
| [OI-470](OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md) | anagrafica refused — `Fatturazione elettronica` = `N` | Salesforce, `Residenza_Fiscale__mdt`, 27 rows |
| [OI-471](OI-471%20Two%20orders%20are%20rejected%20by%20Mexal%20for%20an%20uncoded%20payment%20code.md) | `Codice di pagamento errato o non codificato` | the customer's Mexal card |

⚠ **Nothing connects their root causes.** They share the integration and, in two cases,
the same custom metadata table, but no one has looked for a common factor. 🔴 **Five
production orders are now known to have failed to reach Mexal** — the two here and the
three of 31 December — and **every one of them surfaced through the client**, not through
monitoring. [OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md),
the anomaly report that would catch them, is **fifteen days** owed.
