---
id: OI-438
type: open-item
status: in-progress
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-21
depends_on: [OI-434]
severity: high
uncertain: no field name is given on either side - neither the Mexal field holding the mandate nor any Salesforce Account field intended to receive it. Whether a field exists and is empty, or no field exists at all, was not established; the screenshot was not opened and the org was not inspected. Whether the payment-method picklist actually gates on it is the client's statement, not a verified behaviour
source: Gmail 1a27f15de8ccaec3 2026-12-16 13:41:07Z
---

# OI-438 - The RID mandate is not synchronised onto the Account

**A tutor can only offer RID as a payment method if the customer has a direct-debit
mandate, and the Account does not carry whether they have one. This is a gap in the Mexal
customer sync, reported from real quoting.**

## The report

Fabrizio Paganelli, **16 December 13:41:07Z**, subject `Account - Mandato Rid`, with a
screenshot:

> _"Negli Account, mi pare **non siano sincronizzata la presenza del Mandato RID**. Questa
> informazione e importante in quanto **da visibilita al tutor della presenza del mandato**
> e quindi la possibilita di selezionare **RID come modalita di pagamento nel
> preventivo**."_

## 🔴 Why it is high severity

1. **It gates a commercial choice.** Without it the tutor either cannot offer RID or
   offers it to customers who have no mandate — and the quote's payment method flows into
   the order, the tranches and the scadenziario.
2. **It is an integration gap, not a layout gap.** The mandate lives in Mexal; the
   request is for the Salesforce Account to carry it. That is a change to the customer
   sync, which is the same surface as
   [the Mexal integration mapping](../The%20Mexal%20integration%20mapping%20workbook.md).
3. 🔴 **No field is named on either side.** Nothing can be built from the mail as it
   stands.

## What is owed

- **The Mexal field** that holds the mandate, and whether the WEBAPI exposes it — the
  credentials and contract are still owed to this project.
- **Whether an Account field exists** and is simply never written, or does not exist.
- **Whether `Modalita di pagamento` on the quote really consults it**, which the client
  states and nobody has verified.

## 🔑 2026-12-17 - the Mexal fields are named, and ROMI had them since 21 October

**The standing _"no field name is given on either side"_ is resolved on the Mexal side**,
and the resolution is uncomfortable: the names were sent to ROMI two months ago.

### ROMI answered first, and answered wrong

Elena Spini, **15:45:10Z**:

> _"questo e un campo che viene **popolato da Anticipay** (se presente), dato che il flag
> 'Anticipay Consolidato' e ancora false, prova ad usare il bottone **'Aggiorna
> Anticipay'**"_

Fabrizio Paganelli corrected it six minutes later, **15:51:40Z**:

> 🔑 _"il campo 'mandato RID' **non e popolato da Anticipay** — il mandato RID **viene
> inserito da noi su Mexal che poi deve aggiornare Salesforce**. Vi inoltro a seguire una
> mail che ci eravamo scambiati con Mirko quando avevamo parlato della cosa"_

🔑 **So the master of this datum is Mexal, entered by hand by Pienissimo administration**,
and the Anticipay consolidation flag is a different mechanism on the same Account. The
client is right and ROMI's first answer sent him to the wrong button.

### 🔑 The WEBAPI field names, from Kreosoft

Fabrizio Paganelli then forwarded, at **15:52:05Z** (`I: Mandato RID`), a thread of
**21 October 2026** in which he asked Kreosoft for the field name and **Mirko Merendi
answered at 14:42 with the API payload**. The fields exposed on the customer registry:

| Field             | What it holds              |
| ----------------- | -------------------------- |
| `nr_mandato_sepa` | the mandate number         |
| `dt_mandato_sepa` | the mandate date           |
| `dt_mandato_cli`  | a client-side mandate date |
| `stato_sepa_cli`  | client SEPA state          |
| `stato_seq_sepa`  | the sequence state         |
| `tp_incasso_sepa` | collection type            |
| `tp_mandato_sepa` | mandate type               |

🔒 **The example values in that payload are one real customer's mandate and are
deliberately not copied here.** ⚠ Four of the seven keys came back empty in the example,
which says nothing about whether they are ever populated.

### 🔴 Why this is worse than it looked

1. 🔑 **Aurel Mrruku and Elena Spini were both cc'd on the 21 October exchange.** The
   field names have been in ROMI's possession for **two months**, and the gap was still
   reported as new by the client on 16 December and answered wrongly on 17 December.
2. 🟢 **The WEBAPI exposes it**, so this is a mapping change, not a Mexal development —
   which moves it from "owed by Kreosoft" to "owed by ROMI".
3. 🔴 **No Salesforce field is named yet.** Whether an Account field exists to receive it
   is still unestablished.
4. ⚠ **It is one of the twelve deferred to 21 December**, and it has two tracker rows —
   14 and 19 — both owned by Aurel, both unstarted.

## 2026-12-21 - `nr_mandato_sepa` mapped onto `Mandato_RID__c` and deployed to Prod

🟢 **Point 3 above was wrong: the Salesforce field existed.** `Account.Mandato_RID__c`
(Text 255) was added by Anita Aga on 27/10 (`82cce78`), on the Account layout and the
Azienda page, its description already naming `nr_mandato_sepa` as the source. **No code
wrote it**, and the customer sync did not request any SEPA field.

**The change** (Aurel Mrruku's instruction, 21/12):

- `nr_mandato_sepa` added to the customer search fields in `MexalSearchCalloutService`.
  The Prod `Mexal_Clienti_Ricerca` endpoint path carries no `fields=`, so the constant
  applies.
- `MexalCustomerSearchService.mapCustomerToAccount` writes it, trimmed, to
  `Mandato_RID__c` **only when the key is in the response**: a payload without the key
  leaves the value alone, a blank value clears it (Mexal is the master, so a revoked
  mandate empties the field). Only the mandate number is carried; date and state are not.
- Before the deploy, **no Prod Account had `Mandato_RID__c` populated**, so nothing typed
  by hand could be overwritten, and the Prod versions of both classes matched source except
  for formatting.

**Deploy `0AfSW000001QBwv0AG`, Pienissimo Prod, `RunSpecifiedTests MexalIntegrationTest`,
59/59 passed.** The first attempt was refused because the six Mexal sync jobs (Articoli,
Clienti, Fatture e Scadenziario at 05:xx and 13:xx) reference the classes. With the
user's approval they were aborted by verified id, name and owner, the deploy run, and
rescheduled through each scheduler's `scheduleDaily()` as Tech Romi: **same six names,
same crons, Europe/Rome, owner Tech Romi, next fire 22/12 05:00**, verified on
`CronTrigger`. The org-wide "deploy with pending Apex jobs" setting was not touched.

⚠ **Not yet verified end to end:** no Mexal call has run with the new field. The first
is the **05:15 Clienti sync on 22/12**; check its integration log for a rejected field
and a sample of Accounts with a mandate. **The tutor-facing behaviour is unchanged** — the
field is informational and does not gate `RID` on the quote. Not committed.

## 2026-12-21 (later) - 🔴 Mexal rejects `nr_mandato_sepa` on the customer search

**The mapping above does not work, and for about twenty minutes it broke the customer
search in Prod.** The first full customer pull after the deploy returned
**`400 - 6001 errore gestionale [Campi non validi: nr_mandato_sepa]`** from
`/webapi/risorse/clienti/ricerca`. **Every `Mexal_Clienti_Ricerca` call fails while the
field is in `fields=`**, which would have failed the 05:15 Clienti sync on 22/12.

**Hotfix, no deploy:** the Prod `Integration_Configuration2__c` record
`Mexal_Clienti_Ricerca` now carries the pre-change field list in its `Endpoint_Path__c`
(`/webapi/risorse/clienti/ricerca?fields=...` without `nr_mandato_sepa`).
`appendActionQueryParameters` uses a `fields=` already present in the path instead of
the code constant. Verified: the search returns `200` again.

- ⚠ **While that record pins the list, changes to `CUSTOMER_SEARCH_FIELDS` in code have
  no effect in Prod.** Remove the query string from the record when the constant is next
  deployed.
- In source, `nr_mandato_sepa` has been removed from the constant again (not deployed;
  the Prod class still carries it but the record overrides it). The mapping in
  `mapCustomerToAccount` stays and does nothing: it writes only when the key is in the
  response.
- 🔴 **So the RID mandate is still not synchronised.** The Kreosoft field names of
  21/10 probably describe the customer **detail** resource (`clienti/{codice}`), not the
  search. **Owed by Kreosoft:** which resource and which read exposes the SEPA fields.
