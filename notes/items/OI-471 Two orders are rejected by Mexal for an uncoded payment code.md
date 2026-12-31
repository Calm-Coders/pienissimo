---
id: OI-471
type: open-item
status: open
owner: Fabrizio Paganelli
with: Aurel Mrruku
org: both
raised: 2026-12-31
updated: 2026-12-31
depends_on: []
blocks: []
severity: high
uncertain: that the fault lies in the customer's Mexal record is ROMI's reading, stated as "pensiamo", not a verified finding - the Mexal record was not opened by this sweep and the org was not inspected. Why the two orders failed silently for sixteen and nine days, with nobody noticing until a third order was chased, is not established. Whether other orders are in the same state is unknown, because nothing reports the condition
source: Gmail 1a2cb87512ffc82e 2026-12-31 11:54:03Z, read in full
---

# OI-471 - Two orders are rejected by Mexal for an uncoded payment code

**While investigating a third order, ROMI found two more that had never reached
Mexal — one from 15 December and one from 22 December. Nobody had noticed either.
The rejection is a different one, and ROMI believes it is in the customer's own
Mexal record rather than in Salesforce.**

## The finding

Aurel Mrruku to the client, **31 December 11:54:03Z**, in the same mail that answered
the `00009387` question ([OI-470](OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md)):

> _"Durante la verifica abbiamo visto che **non sono passati nemmeno due ordini** di
> COUNTRY SOCIETA' COOPERATIVA: **00009366 del 15/12 e 00009423 del 22/12**. Qui il
> motivo è diverso: Mexal segnala **"Codice di pagamento errato o non codificato"**.
> Salesforce non invia quel campo con l'anagrafica, quindi pensiamo che il codice da
> correggere sia nella scheda del cliente su Mexal. Riesci a controllarlo? Una volta
> sistemato, reinviamo anche questi due ordini."_

🔒 The customer's Mexal code is in the mail and is deliberately not copied here.

## What makes this worth its own record

🔑 **Salesforce does not send the payment code with the anagrafica**, so unlike
[OI-470](OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md)
there is nothing in the repository to correct. ROMI's reading is that the code is wrong
or absent on the customer's Mexal card and only the client can fix it. ⚠ That reading is
marked _"pensiamo"_ and nothing in this sweep verified it.

🔴 **Both orders failed silently and stayed failed.** `00009366` is **sixteen days** old
and `00009423` **nine**, and neither was noticed until the client chased an unrelated
third order on 31 December. This is the same blind spot
[the Mexal sync note](../The%20Mexal%20sync%20window%20and%20the%20year%20boundary.md)
records for unlinked invoices: **nothing detects the condition.** An order sits unsent and
no alert fires, so the count of orders in this state is unknown — three is only the
number someone happened to look for.

🔑 It is also the second time in a fortnight that a Mexal order rejection surfaced
through the client rather than through monitoring:
[OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md)
came the same way on 16 and 17 December, and
[OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md)
— the anomaly report asked for outright on 16 December — is the thing that would have
caught all of them. It is now **fifteen days** owed.

## What is waited on

- **Fabrizio Paganelli** to check and correct the payment code on the customer's Mexal
  card. No date was given, and the mail went out on the afternoon of 31 December.
- ROMI to re-send both orders afterwards. 🔴 **If the re-send happens on or after
  1 January it runs into
  [OI-472](OI-472%20Whether%20the%202027%20accounting%20year%20is%20open%20on%20Mexal%20is%20unanswered.md)**,
  because the send will then use the 2027 accounting year.

## Related

- [OI-470](OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md) — the order that started the investigation
- [OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md) — the other open rejection family
- [OI-446](OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md) — the report that would surface these
