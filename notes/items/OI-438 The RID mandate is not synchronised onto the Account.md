---
id: OI-438
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-16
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
