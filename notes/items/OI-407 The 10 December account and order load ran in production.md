---
id: OI-407
type: open-item
status: resolved
owner: Aurel Mrruku
with: Fabrizio Paganelli, Elena Spini
org: both
raised: 2026-12-10
depends_on: [OI-392]
blocks: [go-live]
severity: high
updated: 2026-12-11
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

## 🟢 2026-12-11 - the load is closed, and the client ruled on both residues

**Aurel Mrruku to the client, 16:29:05Z: _"Per noi la parte ordini e biglietti delle
edizioni passate e chiusa."_**

### What the client answered, in writing

1. 🟢 **The four 2024 orders with no account: not to be loaded.** Fabrizio Paganelli
   annotated each of `OC 1/50977`, `OC 1/52711`, `OC 1/53270` and `OC 1/50413` with
   _"ok, ordine che non va caricato"_ (08:56:30Z). 🔑 **That closes the question this
   item raised on 10 December** — no customer records are owed for them, and the
   orders stay out.
2. 🟢 **The two orders that vanished between the two exports were cancelled.** Aurel
   Mrruku had queried why `OC 1/77593` and `OC 1/77789` were in the previous import and
   not in this one. Fabrizio Paganelli, 14:02:17Z: _"**Sono ordini eliminati perche il
   cliente ha rinunciato**, quindi non sono piu da caricare"_. 🔴 **But they are still
   in production from the November load** — the client's answer says they should not
   be there, and nothing has removed them. ⚠ Their customer and amount values are in
   the mail and are deliberately not copied here.
3. 🟢 **The 2027 edition dates: left as they are** →
   [OI-411](OI-411%20The%202027%20editions%20have%20no%20event%20dates%20and%20Sold%20Out%202027%20sends%20after%20its%20event.md).
4. 🟢 **Proceed with the past-edition close-out:** _"Ok procedi"_, 14:11:17Z →
   [OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md).

### 🔑 The invoices did not link themselves, and that is a finding about the sync

The nightly Mexal sync did **not** attach the invoices, because they were already in
Salesforce. Aurel Mrruku's explanation to the client, 13:21:31Z:

> _"Le fatture di questi ordini erano gia in Salesforce da prima del caricamento,
> perche la sincronizzazione con Mexal le aveva importate nelle settimane precedenti.
> Senza l'ordine corrispondente erano rimaste scollegate, e **la sincronizzazione
> notturna non torna sulle fatture gia importate**. Abbiamo quindi riletto da Mexal
> fatture e scadenze **dal 1 ottobre** e le abbiamo ricollegate agli ordini. Su Mexal
> abbiamo fatto solo letture."_

🔑 **So an order loaded after its invoice will never reconcile by itself.** That is a
standing property of the integration, not a one-off: it also stranded **99** orders
from the November migration, now linked (72 `Incassato`, 27 `Fatturato`). ⚠ It is
recorded against [OI-244](OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)
and [the Mexal sync window](../The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md)
should carry it too.

### The 177 orders as reported to the client

| | |
| --- | --- |
| Orders with an invoice linked | **102** |
| Due dates linked | **122** |
| `Incassato` | **78** |
| `Fatturato` | **24** |
| `Ordinato`, not yet invoiced | **75** |
| Tickets `Disponibile` | **160** |

The 75 still `Ordinato` are recent — 1 October, 30 November, 44 December 2026 — with no
Mexal invoice yet; the nightly sync will advance them by itself. **No mail went to any
customer and nothing was written to Mexal.**

⚠ **One data defect left open by ROMI's own choice:** `OC 1/52770` and `OC 1/53353`
carry a single zero-amount line in the client's file while their invoices `FT 3/2712`
and `FT 3/2900` have several lines with value. Both orders are collected, so
_"per noi non serve fare nulla, salvo diversa indicazione da parte vostra"_. **No
answer received.**

**Status moves to `resolved`:** the load, its reconciliation and its residues are
closed and reported. What continues lives in OI-390, OI-411 and OI-408.
