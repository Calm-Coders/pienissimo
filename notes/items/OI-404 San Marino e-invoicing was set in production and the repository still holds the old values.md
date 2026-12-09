---
id: OI-404
type: open-item
status: open
owner: Aurel Mrruku
with: Fabrizio Paganelli, Elena Spini
org: both
raised: 2026-12-09
blocks: [go-live]
depends_on: [OI-97]
severity: high
updated: 2026-12-09
uncertain: the change was made live on a screen share and attested only by the Gemini transcript of the call - no deployment record, no screenshot and no org query confirms the saved values. Which org was open is not stated in words; it is inferred from Elena Spini's "allora la facciamo direttamente in produzione" and from Fabrizio Paganelli, the client's own admin, watching his own data. Whether the accounting side of the obligation needs anything further from Salesforce is not stated
source: Drive 1_wzLB_fkh0nqL7djFDg23SmllcXZJixRMPn6Brjwmmc, 2026-12-09 meeting transcript 00:55:04-00:59:11
---

# OI-404 - San Marino e-invoicing was set in production and the repository still holds the old values

**A legal obligation arrived with four weeks' notice, was configured live in
production during a client call, and the repository still carries the values it
replaced. This is the first change in this record where source and production are
known to disagree on a field with a statutory deadline.**

## The obligation

Fabrizio Paganelli, on the 9 December call, first-hand:

> _"dal primo gennaio 27 a San Marino è obbligatoria la fatturazione elettronica
> anche tra aziende San Marino verso San Marino. Fino ad oggi è obbligatoria da San
> Marino verso clienti italiani. Dal primo di gennaio 27 sarà obbligatoria anche da
> società di San Marino verso clienti di San Marino"_

🔑 **It is already live on the accounting side.** _"me l'hanno già attivata nel
sistema contabile questa fatturazione elettronica"_, and _"ce l'hanno attivata
venerdì scorso"_ — so Mexal was switched on **4 December** and Salesforce was the
part still sending the old parameters.

## What was changed, and where

The table is the custom metadata type **`Residenza_Fiscale__mdt`**, which
`FiscalResidenceResolver`
and `MexalCustomerCreateService` read when a customer is created in Mexal.

Aurel Mrruku read the San Marino row out loud before editing it — _"codice paese San
Marino, codice residenza fiscale R, fatturazione elettronica P, sezione IVA 1 e
allegato PDF FT"_ — and then made two changes on Fabrizio Paganelli's instruction:

| Field | Before | After | Instruction |
| --- | --- | --- | --- |
| `Sezionale_IVA__c` | `1` | **`5`** | _"quell'uno bisogna metterlo in cinque, deve diventare cinque"_ → _"Ok. Eh, fatto."_ |
| `Fatturazione_Elettronica__c` | `P` | **`S`** | _"Sul San Marino bisogna mettere S"_ → _"S su fatturazione elettronica dove c'è la P adesso deve mettere S"_ |

🟢 **Italy was inspected and left alone.** Aurel Mrruku: _"Italia c'ha S come
fatturazione elettronica"_, sezionale `3` — which is what
`Residenza_Fiscale.IT` holds in source, so the Italian row needed nothing. ⚠ Elena
Spini's closing line _"Fatturazione elettronica IVA 5 e Italia Ja"_ is garbled in
the transcript and should not be read as an Italian change.

🟢 Fabrizio Paganelli accepted the result on the call: _"Dopodiché dovrebbe già
funzionare tutto."_ ⚠ That is his expectation, **not a test**.

## 🔴 Why this is an item and not a done task

1. 🔴 **Source and production have diverged, verifiably.** At `52f9b95`,
   `force-app/main/default/customMetadata/Residenza_Fiscale.SM.md-meta.xml` still
   holds `Fatturazione_Elettronica__c = P` and `Sezionale_IVA__c = 1` — **exactly
   the two values the call replaced.** Unlike
   [OI-402](OI-402%20The%20ticket%20flow%20email%20sender%20was%20changed%20in%20production%20with%20no%20source%20copy.md),
   where no Flow metadata exists at all to diverge, here the file **is** in the
   repository and is now wrong. The next deployment that includes it reverts a
   statutory setting.
2. 🔴 **Nobody said so.** Elena Spini's _"allora la facciamo direttamente in
   produzione"_ follows Aurel Mrruku's _"Non si può fare il deploy in ogni caso"_,
   and the conversation moved straight on to the next agenda item. No one mentioned
   the source file, a branch, or a back-port.
3. 🔴 **It was done inside a client call, with no change record.** No commit, no
   deployment, no ticket, no requirement id, and no second pair of eyes — on a field
   that decides how invoices are transmitted to a tax authority.
4. ⚠ **It was done five days before a full data migration** into the same org
   ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)),
   and the obligation itself starts **1 January 2027**, inside the period when the
   only developer is on leave and no Fase 2 developer is committed
   ([OI-349](OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md)).

## 🔴 What is owed

- **The source back-port** — `Residenza_Fiscale.SM` to `S` and `5` on `DevMain`, so
  the next deploy does not undo it.
- **A verification in the org** that both values saved, and **a test** that a San
  Marino customer now goes to Mexal with the new sezionale. Nothing has been
  exercised end to end.
- **A requirement id.** A statutory invoicing rule is now configured with no entry
  in the register and no acceptance criteria — the **ninth** such item.
- ⚠ **Whether any other country row is affected** by the same 1 January change, and
  whether existing San Marino accounts need reprocessing.
