---
id: OI-441
type: open-item
status: in-progress
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-16
updated: 2026-12-23
depends_on: [OI-434]
severity: medium
uncertain: the client states the need only as "le stesse logiche di Vendita Standard" and explicitly has not yet explained the underlying requirement - "cerchiamo di spiegare l'esigenza". Why a record type rather than a field or a picklist value is not argued. The screenshot was not opened
source: Gmail 1a27f27050c4aefa 2026-12-16 13:59:51Z
---

# OI-441 - A Vendita Standard Da Cliente Opportunity record type was requested

**The client asks for one more Opportunity record type, a duplicate of Vendita Standard
under a different name, and says outright that the reason will be explained on the call.**

## The request

Fabrizio Paganelli, **16 December 13:59:51Z**, subject `Tipo Record - Opportunita`, with a
screenshot:

> _"Nei Tipo Record Opportunita e possibile inserire una nuova voce aggiuntiva chiamata
> **"Vendita Standard - Da Cliente"** con **le stesse logiche di Vendita Standard**. Anche
> in questo caso, **ci aggiorniamo in call**. Cerchiamo di spiegare l'esigenza e magari
> **avete gia una soluzione alternativa, senza fare modifiche particolari**."_

## 🟢 The client asked the right question

🟢 _"magari avete gia una soluzione alternativa, senza fare modifiche particolari"_ — the
client is explicitly inviting ROMI to propose something cheaper than a record type. A new
Opportunity record type pulls layouts, picklist value sets, profile and permission-set
grants and anything keyed on `RecordType.DeveloperName` behind it, so the cheaper answer
probably exists.

🔴 **The requirement itself is not stated.** _"Da Cliente"_ suggests an origin — a sale
initiated by the customer rather than by a tutor — which a field or a `Origine` picklist
value would carry. **Nothing should be built until the call.**

## What is owed

- **The underlying need**, which the client has offered to explain on
  [the 21 December call](OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md).
- **A counter-proposal** — the cheaper mechanism, if one fits.

## 🔑 2026-12-21 - the record type was dropped; it is a checkbox instead

**Superseded in design, granted in substance.** [The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md),
01:09:17-01:13:30, **row 11**, priority **High**.

**The real requirement, stated plainly for the first time** (Fabrizio Paganelli, 01:09:17):

> _"i tutor ricevono i contatti lead dal marketing, in questo caso fanno vendita standard.
> A volte e il cliente stesso che su iniziativa chiama direttamente i tutor … come si fa a
> tracciare se quella vendita standard mi e arrivata da un lead generato dal marketing
> oppure da su iniziativa del cliente stesso?"_

So `Vendita Standard Da Cliente` was never about a different sales process. Fabrizio
Paganelli confirmed it himself: _"dovrebbe essere uguale alla vendita standard"_.

**Elena Spini refused the record type and gave the reason** (01:11:12): _"perche c'e la
tipologia di opportunity e un po' piu cioe ci sono delle logiche che sottostanti, quindi se
tanto e la vendita e la stessa, cioe piuttosto possiamo fare vendita standard e aggiungere
qua un campo"_.

**Agreed, 01:13:30:**

| | |
| --- | --- |
| Field | `Iniziativa cliente` |
| Type | **Checkbox** (true/false) |
| Mandatory | **No** |
| Where | the **New Opportunity** creation screen, visible to the tutors |
| Default | unchecked — Elena Spini: _"se non lo mette sara di default false"_, i.e. **marketing** |
| Priority | Fabrizio Paganelli: _"se e una cosa che si riesce a fare velocemente fate subito"_ |

- ⚠ **A picklist was considered and rejected twice over.** Elena Spini first argued for one
  (_"il flag forse e un po' piu limitante … poi magari domani vi inventate qualcos'altro"_)
  and Aurel Mrruku proposed _"una picklist con dei valori"_; Fabrizio Paganelli chose the
  boolean — _"io adesso come adesso metterei un flag, si o no"_ — on the grounds that
  everything not client-initiated comes from marketing and those leads are already
  classified. **If a third origin appears, the field cannot carry it.**
- 🔴 **The data quality depends entirely on the tutor remembering.** Elena Spini said so in
  the room: _"poi pero e la bonta del tutor inserire questa indicazione"_. An unchecked box
  means "marketing" and "the tutor forgot" identically.
- ⚠ **No reporting requirement was attached.** Nobody said what the flag is for downstream —
  no report, dashboard or commission rule was named.

## 🟢 2026-12-23 - the checkbox exists in source

`force-app/main/default/objects/Opportunity/fields/**Iniziativa_Cliente__c**.field-meta.xml`
was **added** in **PR #140** (Anita Aga, merged 23/12 16:57:14Z), with the
`Opportunity_Record_Page_Three_Column` flexipage and the `accountNewOpportunity` LWC changed
alongside it (+33/-16 and +5/+3 respectively, plus a jest test), and read access granted on
the **`Agente`** and **`Full_Permission`** permission sets. Commit `758322a`, 17:39:59+01:00:
_"Opportunity new field added it on the new costum component for opportunity"_. The requests
sheet row **11** moved to **`In UAT`**.

- 🟢 **The decision of 21 December was implemented as decided** — a checkbox on the existing
  record type, not the new `Vendita Standard Da Cliente` record type the client asked for.
- 🔴 **Everything this note warned about survives the build.** The field is **not mandatory**,
  its default is false, and false therefore means _"marketing"_ and _"the tutor forgot"_
  identically. Nothing in the diff adds a validation rule, a required flag or a default.
- ⚠ **Still no reporting requirement**, so nothing downstream reads it yet.
- ⚠ **Built, not verified**: source and a merge were read, no org.

