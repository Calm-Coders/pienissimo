---
id: OI-472
type: open-item
status: open
owner: Fabrizio Paganelli
with: Aurel Mrruku, Mirko Merendi
org: both
raised: 2026-12-31
updated: 2026-12-31
depends_on: []
blocks: [OI-470, OI-471]
severity: high
uncertain: what Salesforce does if the year is not open is stated by Aurel Mrruku as a possibility - "l'ordine potrebbe essere rifiutato di nuovo" - not as a tested outcome. Whether the send actually derives the accounting year from the calendar date, and where in the integration that happens, was not traced in source by this sweep. Whether anything other than order sends is affected, such as the invoice and scadenzario reads, is not addressed in the mail
source: Gmail 1a2cb87512ffc82e 2026-12-31 11:54:03Z, read in full
---

# OI-472 - Whether the 2027 accounting year is open on Mexal is unanswered

**ROMI asked the client on the afternoon of 31 December whether the 2027
accounting year is already open on Mexal, because from the next day every order
Salesforce sends will use it. The question went unanswered, and the deadline is
the following morning.**

## The question, as put to the client

Aurel Mrruku, **31 December 11:54:03Z**, the second of two confirmations he asked for
before he can unblock order `00009387`:

> _"**L'anno contabile 2027 è già aperto su Mexal?** Da domani gli invii da Salesforce
> useranno il 2027: se non è ancora aperto, **l'ordine potrebbe essere rifiutato di
> nuovo**."_

🔴 **Asked with less than twelve hours to the boundary, on a public holiday eve, and
not answered at the time of this sweep.**

## Why it is a real risk and not a formality

🔑 **Mexal keeps its documents in a separate table per calendar year.** That is already
in the record, from the client himself on 16 November —
[the Mexal sync window note](../The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md):

> _"Mexal li vede come **due tabelle diverse per anno**, quindi ogni anno lui crea un
> codice da zero."_

The invoice read was designed around it — it queries **both years** from 1 January so
late corrections to 2026 documents still arrive. 🔑 **But that defence was built for the
read side only.** Nothing in the record says what the **order send** does at the
boundary, and this mail is the first time anyone has asked whether the target year will
even exist.

⚠ **Not traced in source.** This sweep did not establish where the send derives its
accounting year, so Aurel Mrruku's _"da domani gli invii useranno il 2027"_ stands as
his statement, uncorroborated here.

## What it blocks

- **[OI-470](OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md)** — order `00009387` cannot be re-sent until both this and the e-invoicing value are settled.
- **[OI-471](OI-471%20Two%20orders%20are%20rejected%20by%20Mexal%20for%20an%20uncoded%20payment%20code.md)** — the two older orders are also queued for re-send.

🔴 **All three re-sends now fall on the far side of the year boundary**, so a single
unanswered question gates every order currently known to be stuck.

## Related

- [the Mexal sync window and the year boundary](../The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md) — the per-year tables, and the read-side workaround
- [OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md) — the other 1 January obligation
