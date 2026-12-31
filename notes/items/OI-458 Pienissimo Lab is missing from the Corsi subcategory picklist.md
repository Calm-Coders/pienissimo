---
id: OI-458
type: open-item
status: open
owner: Elena Spini
with: Aurel Mrruku
org: both
raised: 2026-12-21
updated: 2026-12-31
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

## 🟢🔑 2026-12-24 - added, and on different objects than this note inferred

Commit **`917efb5`** (Anita Aga, 24/12 10:46:57+01:00), in **PR #141** — opened 16:59:32Z
against `DevMain`, **still open**, 0 reviews, 0 comments. The sheet's **row 20** moved to
`In UAT` the same afternoon. 🔑 It is one of the three Highs that had an unanswered
question in front of it and it moved anyway, three days after being added to the sheet
without ever being discussed.

🔑 **The `uncertain:` above is corrected: the value went onto `Sottocategoria__c` of
`Lead` and `Opportunity`, not onto a product picklist.** This note inferred
`Categoria_Prodotto__c` and a dependent product subcategory; the diff touches neither.

Seven files:

- `Lead.Sottocategoria__c` and `Opportunity.Sottocategoria__c` — a new `Pienissimo Lab`
  value, `isActive true`, with a `valueSettings` block making it available under the
  controlling values **`Cassa Zucchetti`** and **`Corso`**, the same pair every other
  course value already carries.
- The value added to five record types that expose the field — Lead `Diretta` and
  `Standard`, Opportunity `Plus_Attivazione_Rinnovo`, `Vendita_Standard` and `WooCommerce`.

⚠ **The commit subject overstates it**: it says _"a new picklist valu on Categoria and
Sottocategoria fields"_, and no `Categoria` field is in the diff. Only the dependent
subcategory changed.

### 🔴 It is not the production failure

[OI-459](OI-459%20OrderItemTrigger%20fails%20in%20production%20with%20no%20edition%20mapping%20for%20Pienissimo%20Lab.md)
throws _"Nessuna mappatura edizione trovata per il prodotto PIENISSIMO LAB (2GG-2PAX)"_ —
a missing row in the edition-mapping table, on an **Order** line. **Nothing in this diff
goes near it.** The two remain what this note already said they were: possibly two symptoms
of one incomplete product setup, possibly unrelated. 🟢 `OrderItemTrigger` has not failed
again since 21/12 — four clear days — which is absence, not a fix.

⚠ **`In UAT` is the sheet's word.** The metadata is on an unmerged branch; `DevMain` does
not carry it and no org was opened, so whether the value is usable by existing records —
[the procedure](../How%20to%20add%20a%20picklist%20value%20that%20records%20can%20actually%20use.md)
— is unverified.

## 2026-12-29 - merged to DevMain

🟢 **PR #141 merged at 14:05:18Z** (`38ff03b`), so sheet row 20 is now on `DevMain` — the
first time this change has been on the integration branch. The _"`In UAT` is the sheet's word"_ qualification above is **discharged for the
repository**.

🔴 **It is not discharged for any org.** Merged is not deployed: no run has verified that
`DevMain` reached a UAT org, and
[OI-469](OI-469%20The%20client%20UAT%20walkthrough%20has%20no%20date.md) — the client
walkthrough that would test it — still has no date. ⚠ The merge was the **fourth
consecutive unreviewed one**: 0 reviews, 0 comments, no description
([OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
