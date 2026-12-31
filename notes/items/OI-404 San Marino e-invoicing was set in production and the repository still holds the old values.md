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
updated: 2026-12-31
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

---

## 🔴 16 December: the test was decoupled and the values were not back-ported

Commit **`931528f`** (Anita Aga, 16/12 15:16:48+01:00, `DevMain` head), message
_"Deployment to prod modification"_, is the day's only deployment-shaped change and it
touches exactly one file: `MexalIntegrationTest.cls`. It replaces the two literal
assertions

```apex
System.assert(requestBody.contains('"gest_fatt_el":"P"'), ...);
System.assert(requestBody.contains('"serie_fatt_el":1'), ...);
```

with assertions that read `Residenza_Fiscale__mdt.getInstance('SM')` and compare the
payload against `Fatturazione_Elettronica__c` and `Sezionale_IVA__c` as configured.

🔑 **This is a sensible test change and it is not the back-port.** The test no longer pins
`P` and `1` — but **`force-app/main/default/customMetadata/Residenza_Fiscale.SM.md-meta.xml`
still holds `Fatturazione_Elettronica__c = P` and `Sezionale_IVA__c = 1`**, verified in
source at `931528f`. The file has not been touched since `731c7ac`. **The divergence this
note records is unchanged on its eighth day.**

🔴 **And the risk is now larger, not smaller.**

1. `customMetadata` is **not** listed in `.forceignore`, so the record is deployable.
   **A source deployment that includes it writes `P` and `1` over the statutory `S` and
   `5`.**
2. ⚠ **The literal assertions were the only thing in the repository that encoded the
   intended values at all.** They were wrong after 9 December — they asserted the
   pre-statutory code — but they were a marker. The test now agrees with whatever the
   record says, so **nothing in source states what San Marino is supposed to send.**
3. ⚠ **Whether a production deployment actually ran on 16 December, and what it contained,
   is not established.** The commit message says _"Deployment to prod modification"_ and
   the Slack DM has Aurel Mrruku at 15:33:18 CET saying _"ok li stiamo portando in prod"_
   about the day's four fixes — but no deployment record, no org query and no validation
   output is in evidence. **If that deployment included custom metadata, the statutory
   values may already be gone.** This is the sharpest open question on this item.

🔴 **Sixteen days to the 1 January obligation**, and a sixth consecutive sweep reporting
the back-port as owed.

## 🔴🔑 2026-12-17 - the first live failure, and the client named San Marino himself

**Two production orders have failed to reach Mexal with the same error**, and the client's
own reading of why is this record:

> Fabrizio Paganelli, **17 December 09:44:20Z**, subject `Errore Integrazione Mexal`:
> _"Si tratta dello stesso errore che vi ho gia segnalato. **Forse la cosa dipende che il
> codice Account (anche se di test) e un cliente di San Marino**"_

The error, read from the screenshots on both mails — **the first time either was
opened** — is identical on both orders:

> _"Creazione ordine Mexal fallita (HTTP 400): **6001 - errore gestionale [Codice di
> esenzione con Natura differente da quella prevista N4 (riga 1)]**"_

🔑 **`N4` is the e-invoicing _Natura_ code for exempt operations**, which is the territory
this item is about: the San Marino `Residenza_Fiscale__mdt` record carries
`Fatturazione_Elettronica__c` and `Sezionale_IVA__c`, and those govern how an exempt
San Marino sale is represented. Full detail →
[OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md).

⚠ **The connection is not proved.** The client says _"forse"_, nobody at ROMI has
answered him, and no org query was made by this read-only sweep. But it is the first time
anything outside this record has pointed at the San Marino configuration, and it points
at it from production.

### The repository is unchanged, a seventh run

`force-app/main/default/customMetadata/Residenza_Fiscale.SM.md-meta.xml` still holds
**`Fatturazione_Elettronica__c` = `P`** and **`Sezionale_IVA__c` = `1`** against the `S`
and `5` reported as set in production on 9 December. `customMetadata` is still **not** in
`.forceignore`, so a deployment from this branch would still carry the old values.
**Fifteen days to the obligation.**

## 2026-12-31 - the obligation arrives tomorrow, and the same table was found wrong on 27 other rows

🔴 **The 1 January 2027 deadline is now one day away** and nothing in this record says the
repository was ever reconciled with the production edit of 9 December. `force-app` on
`DevMain` at `38ff03b` carries `Residenza_Fiscale.SM` with
`Fatturazione_Elettronica__c = P`; whether that is what production holds is still
unverified, because no run has opened the org.

🔑 **The same table produced a live order failure today, on different rows.** A production
order could not be invoiced because Mexal refused the customer anagrafica update, and the
cause is the same field on the Germany row —
[OI-470](OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md).
Reading all 29 records of `Residenza_Fiscale__mdt` to check it showed that **27 of them
carry `N`**, a value Mexal does not accept; only `IT` (`S`) and `SM` (`P`) are valid.

🔑 **So San Marino is the one foreign row that is right**, and it is right because
somebody edited it by hand in production three weeks ago. The rest of the table has never
been looked at. ⚠ That makes the reconciliation this note has been asking for since
9 December larger than it appeared: it is not one row, it is the whole table.
