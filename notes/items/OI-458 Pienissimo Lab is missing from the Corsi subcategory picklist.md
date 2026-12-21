---
id: OI-458
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku
org: both
raised: 2026-12-21
updated: 2026-12-21
depends_on: [OI-434]
blocks: []
severity: high
uncertain: this request appears only as row 20 of the requests sheet and was not discussed in the 21/12 call - who raised it, when, and against which record is not stated. Which picklist pair is meant is inferred from the row text (Categoria_Prodotto__c and a dependent sottocategoria on the product), not verified against the org by this sweep. Whether the missing value is the cause of the same day's PIENISSIMO LAB order failure is not established
source: Drive 1nYEaMYsj9gdGomzQ5MtUCjJD8m8RyRMrY1_HsSKevw8 row 20, read 2026-12-21 17:51Z
---

# OI-458 - Pienissimo Lab is missing from the Corsi subcategory picklist

**The product subcategory picklist has no `Pienissimo Lab` value when the category is
Corsi, so a Pienissimo Lab product cannot be classified. It was added to the requests
sheet as High on 21 December and was never spoken about in the call.**

## What the record says

Row 20 of [the New Requests tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md),
in full:

> _"Aggiunta valore \"Pienissimo Lab\" alla depndent picklist sottocategoria quando la
> categria e Corsi"_ — **Priorita: High**, Stato blank, Note blank.

It is one of two rows (with 19) that appeared in the sheet between the 17/12 read and the
21/12 one. Row 19 was decided in the call; **row 20 was not raised at all** in 1h33m of
transcript.

## Why it matters

- 🔑 **The same product name failed in production on the same day.** At **21/12
  14:10:02Z** `OrderItemTrigger` threw _"Nessuna mappatura edizione trovata per il
  prodotto **PIENISSIMO LAB (2GG-2PAX)** alla data ordine 2026-12-21"_ —
  [OI-459](OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md).
  ⚠ The two are **not** shown to be the same fault: one is a product-classification
  picklist, the other is a missing row in the edition mapping table. They may be two
  symptoms of the same product having been set up incompletely, or unrelated. **Nothing
  in any source links them**, and no org inspection was made.
- 🔴 **It is marked High and has no owner and no status.** Four of the twenty rows are
  `Deployed`; this is not one of them.
- A dependent picklist value is a declarative change, so unlike most of this batch it
  needs no Apex release — but adding a value that existing records can use has its own
  procedure, recorded in
  [how to add a picklist value](../How%20to%20add%20a%20picklist%20value%20that%20records%20can%20actually%20use.md).

## Related

- [OI-46 Bundle classification picklists](OI-46%20Bundle%20classification%20picklists.md)
- [OI-188 Performance Plus products are identified by the Mexal article category](OI-188%20Performance%20Plus%20products%20are%20identified%20by%20the%20Mexal%20article%20category.md)
