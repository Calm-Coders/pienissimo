---
id: OI-438
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-17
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

| Field | What it holds |
| --- | --- |
| `nr_mandato_sepa` | the mandate number |
| `dt_mandato_sepa` | the mandate date |
| `dt_mandato_cli` | a client-side mandate date |
| `stato_sepa_cli` | client SEPA state |
| `stato_seq_sepa` | the sequence state |
| `tp_incasso_sepa` | collection type |
| `tp_mandato_sepa` | mandate type |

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
