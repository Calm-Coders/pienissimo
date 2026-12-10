---
id: OI-407
type: open-item
status: in-progress
owner: Aurel Mrruku
with: Fabrizio Paganelli, Elena Spini
org: both
raised: 2026-12-10
depends_on: [OI-392]
blocks: [go-live]
severity: high
updated: 2026-12-10
uncertain: the loads are reported by Aurel Mrruku in client-facing mail and in the internal call; the org was not opened by this sweep, so the record counts are as stated, not as verified. Whether the referenti and locali loads ran is unknown - no mail or message reports them
source: Gmail thread 1a25f0b0e65c5ef6 2026-12-10 08:21:25Z-16:56:42Z
also_source: Gmail thread 1a25f80d948d1692 2026-12-10 10:30:06Z-17:32:09Z
---

# OI-407 - The 10 December account and order load ran in production

**The export the project had been chasing by telephone arrived on 10 December and
was loaded into production the same day: 48 new companies, 10 updated, and 177
orders with their lines, tranches and tickets. Nothing was sent to Mexal and no
customer mail went out.**

## What arrived, and when

| Time (UTC) | From | Subject | Carried |
| ---------- | ---- | ------- | ------- |
| 08:21:25 | Fabrizio Paganelli | `Anagrafica ACCOUNT` | the account export, revised for agent |
| 08:23:57 | Fabrizio Paganelli | `Anagrafica ARTICOLI` | **no file** - _"gli articoli, se non ricordo male, sono già sincronizzati con mexal"_ |
| 08:36:07 | Fabrizio Paganelli | `Anagrafica REFERENTI` | _"vi giro i referenti"_ - 🔴 **no attachment** ([OI-416](OI-416%20The%20referenti%20export%20was%20announced%20with%20no%20file%20and%20the%20locali%20list%20is%20unloaded.md)) |
| 08:56:32 | Elisa Migliano | `LISTA LOCALI AGGIORNATA` | the locali list with Mexal codes - 🔴 **not loaded** (OI-416) |
| 10:30:06 | Fabrizio Paganelli | `Impor ORDINI` | the order export |
| 16:33:41 | Fabrizio Paganelli | `Impor ORDINI` | **rev_01**, after ROMI rejected the first file |

🔑 **This breaks nineteen days of client silence.** Before today the last inbound
client mail in this mailbox was 20 November
([OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md)).

## The account load

Reported to the client at **15:48:32Z**, keyed on the **Mexal customer code**:

- **48 new companies inserted**;
- **10 existing companies updated** - ragione sociale, addresses, email, ATECO,
  Zoho id;
- **nothing was sent to Mexal**;
- **the agent was not changed on companies already present**.

Five points went back to the client with a workbook, one sheet per point. 🟢 **All
five were answered in writing at 16:29:00Z**, in red inside the quoted mail - see
[OI-408](OI-408%20Six%20client%20accounts%20arrived%20with%20a%20new%20Mexal%20code%20for%20an%20existing%20VAT%20number.md),
[OI-409](OI-409%20The%20client%20authorised%20deleting%20the%20twenty%20production%20test%20companies.md)
and [OI-410](OI-410%20The%20457%20companies%20without%20a%20VAT%20number%20will%20not%20be%20imported.md).

🟢 **Twenty-two agent changes were confirmed as intended** - _"si, i cambi sono
voluti"_, _"considerate il codice agente presente nel file inviato oggi"_ - and
Aurel Mrruku applied them: _"Ho aggiornato tutto in prod"_ (16:56:42Z). ⚠ Orders
already created keep the agent code they were born with, stated by ROMI and not
contradicted.

🟢 Three verification points were cleared by the client: the asterisk-prefixed
ragioni sociali are to be kept **as received**, one provisional company name is
correct as sent, and an invalid PEC was correctly left empty. ⚠ The export truncates
ragione sociale at **60 characters**; ROMI kept the longer existing name on one
company.

## The order load

The first file was rejected. Aurel Mrruku, **16:08:47Z**, with a screenshot:

> _"vedo che il file dei ordini è sporco. qui la data della tranche a quanto pare ha
> l'importo del ordine. Puoi per cortesia rimandare il file."_

On the call he put numbers on it: **188 rows with no tranche date at all**, and on
the rest _"ha preso l'importo e l'ha messa sulla data della tranche"_. `rev_01`
arrived 25 minutes later and was loaded. Reported at **17:32:09Z**:

- **177 new orders**, with their lines, tranches and **tickets**;
- **no order was sent to Mexal and no mail went to customers**;
- the **November load's rules were reapplied**: agent taken from the file, **payment
  code 4 promoted to 12 (29 orders)**, **tranche date 01/01/2021 left as-is (75
  orders)**.

🔑 **What happens next is automatic.** _"Le fatture di questi ordini verranno
collegate dalla sincronizzazione notturna con Mexal. Gli ordini pagati passeranno
quindi a Incassato e i loro biglietti a Disponibile."_ On the call: _"alle 5 di
mattina si fa da solo"_. ⚠ Aurel Mrruku said he still owes an analysis of **which
of the loaded orders are already paid**, and considered switching the dispatch flows
off - _"devo fare attenzione o li devo spegnere questi flussi"_. Elena Spini:
_"Io li spegnerei momentaneamente"_. **No decision is recorded.**

## 🔴 What is owed

- **Verification in the org** of the 48 + 10 + 177 counts, and of the 22 agent
  updates.
- **The paid-order analysis** before the 05:00 sync, and a decision on whether the
  ticket-dispatch flows are off for it. The safety check that was actually done
  covers one edition only ([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md),
  [OI-411](OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md)).
- **An answer on four 2024 orders** whose Mexal customer codes are not in the
  account registry: ROMI asked whether to create the customers or drop the orders.
  ⚠ Unanswered at the close of this window.
- **The referenti and locali loads** (OI-416), which the 11 December freeze needs.
