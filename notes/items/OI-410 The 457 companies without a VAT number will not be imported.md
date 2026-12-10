---
id: OI-410
type: open-item
status: resolved
owner: Fabrizio Paganelli
with: Aurel Mrruku
org: both
raised: 2026-12-10
depends_on: [OI-407]
blocks: []
severity: medium
updated: 2026-12-10
uncertain: the client's reason - mostly private individuals or old registry entries - is their characterisation, not something ROMI verified. "Non ci sono ordini collegati" is also the client's claim; ROMI did not state a check of it
source: Gmail thread 1a25f0b0e65c5ef6 2026-12-10 15:48:32Z and 16:29:00Z
---

# OI-410 - The 457 companies without a VAT number will not be imported

**457 companies in the 10 December export have no VAT number and were therefore
rejected, because Partita IVA is mandatory on Account. The client decided in writing
on the same day not to import them.**

## What happened

From ROMI's mail, 15:48:32Z:

> _"**457 aziende senza Partita IVA.** Non sono state caricate, perché in Salesforce
> la Partita IVA è obbligatoria sulle Aziende. Per 64 di queste c'è solo il Codice
> Fiscale."_

The full list went to the client in the attached workbook, on a sheet of its own.

Fabrizio Paganelli, 16:29:00Z:

> _"per la maggior parte si tratta di clienti privati, non sono società, o vecchie
> anagrafiche"_
>
> **_"Potete non importarle anche perché non ci sono ordini collegati"_**

## 🟢 Why this closes

The decision is the client's own, is in writing, and needs no build. **457 customer
registry entries stay out of Salesforce**, including the **64** that carry a Codice
Fiscale but no VAT number.

## ⚠ What it leaves behind

1. ⚠ **The mandatory-VAT rule is now a migration boundary, not just a validation.**
   Any future sale to a private individual hits the same wall, and the project record
   has no requirement covering it.
2. ⚠ **"Non ci sono ordini collegati" is unverified.** If any of the 457 appears as
   the customer on a Mexal order later, that order has no Account to land on - the
   same shape as the four 2024 orders still unanswered in
   [OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md).
3. ⚠ **The marketing-lead path may apply instead.** Referenti without a Mexal code
   are imported as marketing leads
   ([OI-351](OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md));
   nobody asked whether these 457 should take that route.
