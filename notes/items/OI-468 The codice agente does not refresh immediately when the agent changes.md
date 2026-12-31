---
id: OI-468
type: open-item
status: open
owner: Aurel Mrruku
with: Fabrizio Paganelli, Anita Aga
org: both
raised: 2026-12-28
updated: 2026-12-31
depends_on: [OI-248]
blocks: []
severity: medium
uncertain: Fabrizio Paganelli names no object and no screen. The two field labels he uses - "Categoria provvigioni cliente" and "codice agente" - are the labels of Account.Categoria_Provvigioni_Cliente__c and Account.Codice_Agente_Esterno__c, which is why this record reads it as the Account; he does not say so. Whether he was editing the Account or the User, and which page he was looking at, is not established. The inline image001.png on all three messages was not opened. No org was inspected by this run - requirements-check is read-only on the org - so Aurel Mrruku's "I cannot reproduce it" is his statement, not a verified result
source: Gmail 1a2bc36c6d8564c4 2026-12-28 10:33:53Z
---

# OI-468 - The codice agente does not refresh immediately when the agent changes

**Fabrizio Paganelli reported on 28 December that when he changes the agent, the
commission category updates at once but the agent code does not - he has to go
back into the agent a second time. Aurel Mrruku checked UAT and production with
Fabrizio Paganelli's own user, could not reproduce it, and asked him to clear his
browser cache. The report is open and unexplained.**

## What was reported

Fabrizio Paganelli, **28/12 10:33:53Z** (11:33 CET), to Aurel Mrruku and Elena
Spini, cc `amministrazione@pienissimo.com`, subject _"Anomalia Aggiornamento
Codice Agente"_:

> _"ho notato una anomalia aggiornando l'agente. Mentre la Categoria provvigioni
> cliente si aggiorna subito al cambiamento dell'agente, il codice agente invece
> non si aggiorna subito, ma devo andare nuovamente in modifica dell'agente"_

He offered a call - _"se non sono stato chiaro chiamatemi pure"_. An inline
`image001.png` rides on all three messages of the thread; it was not opened.

## What ROMI did, the same day

1. **13:55:08Z (14:55 CET)** - Aurel Mrruku forwarded the mail to Anita Aga with
   no text of his own.
2. **14:35:21Z (15:35 CET)** - Aurel Mrruku replied to Fabrizio Paganelli, cc
   Elena Spini and `amministrazione@pienissimo.com`:

   > _"ho effettuato delle verifiche sia in ambiente di test che in produzione
   > utilizzando la tua utenza, ma non riscontro l'anomalia che hai segnalato. Ti
   > chiedo la cortesia di provare a pulire la cache del browser e riprovare."_

🟢 **Four hours from client report to a reasoned ROMI answer, with the client's
own user tried in both orgs.** That is the fastest response this record carries
in December.

## What the repository says about the two fields

Checked on `DevMain` at `f28ece0` this run:

- `Account.Codice_Agente_Esterno__c` carries the label **`Codice Agente`** and
  `Account.Categoria_Provvigioni_Cliente__c` the label **`Categoria Provvigioni
  Cliente`** - **exactly the two names in the mail**. Both are plain `Text`, not
  formulas.
- 🔑 **Both are written in the same loop, in the same before-save pass, from the
  same single `User` query** -
  `AccountTriggerHandler.copySelectedAgentFields()`, `AccountTriggerHandler.cls:14-58`,
  entered from `AccountTrigger` on `before insert` and `before update` and
  guarded by `accountRecord.Agente__c != oldAccount.Agente__c`. There is no
  branch, no second query and no ordering between them.
- 🔑 **So the source on `DevMain` cannot produce the asymmetry that was
  reported.** If one of the two fields updates on the agent change, the other
  must. This is the strongest thing in favour of Aurel Mrruku's reading.
- ⚠ **But the repository holds no Flow metadata at all** - there is no
  `force-app/main/default/flows/` directory - so a Flow writing
  `Categoria_Provvigioni_Cliente__c` on its own path cannot be ruled out from
  source. That is the one explanation the code review cannot close, and it needs
  the org.
- `Quote.Codice_Agente_Esterno__c` is set from
  `opportunityRecord.Account.Agente__r.Agente__c`
  (`QuoteTriggerHandler.cls:248`) - through to the User, not from the Account's
  copy - so nothing downstream reads the field under discussion.

## Why it is a row

🔴 **It is a live production report from the client's administrative lead, and it
is unresolved.** The remedy offered is _"clear the browser cache"_, which is a
hypothesis, not a cause. Nothing in the thread closes it, and at the time of this
sweep Fabrizio Paganelli has not replied.

🔑 **It is the second life of
[OI-248](OI-248%20The%20Account%20agent%20and%20provvigioni%20fields%20are%20stale%20against%20the%20User%20record.md)**,
raised by the same person on the same two fields on **15 October**, where the
agreed remedy was _"Te li metto aggiornati di la"_ - keep them current. That
remedy was built on **19 October** (`10fa31e`, Anita Aga, _"Logic to populate the
agent related fields on account"_). Fabrizio Paganelli's own words on 15/10 were
_"se io cambio l'agente mi deve cambiare anche la categoria provvigioni
cliente"_; on 28/12 the categoria **does** change and the codice does not. **Half
the 15/10 complaint is fixed and he is reporting the other half.**

⚠ **Three readings are open and this record does not choose between them:** a
stale page or browser cache on the client's side, as Aurel Mrruku proposes; an
org-only write path - a Flow - that moves one field and not the other; or a
different screen and different fields than this record infers.

## What would close it

1. Fabrizio Paganelli reproduces it, or confirms the cache cleared it - one
   reply.
2. If it reproduces: inspect the org for any Flow or process writing
   `Categoria_Provvigioni_Cliente__c` or `Codice_Agente_Esterno__c`, and capture
   the record page he is actually using. The answer is not in source.

## 2026-12-31 - three days, no reply, and the one explanation still needs the org

🔴 **Fabrizio Paganelli has not answered.** The cache-clear request went to him on
28 December at 14:35:21Z and the thread has stood at three messages ever since — verified
on 31 December. **So the report is neither confirmed nor closed**, and whether the
anomaly survives a cache clear is still the one cheap test nobody has run.

🔑 **He did write on 31 December — about something else.** The `Errore su Ordini` thread
(09:56:10Z) reports an order that could not be invoiced, and was answered in under two
hours ([OI-470](OI-470%20Salesforce%20sends%20an%20e-invoicing%20value%20Mexal%20rejects%20for%20every%20foreign%20country.md)).
⚠ That tells us the client is reading his mail and chasing what matters to him; it does
not tell us what happened to this one.

⚠ **Nothing changed in source.** `AccountTriggerHandler.copySelectedAgentFields()` still
assigns both fields in one loop from one `User` query, no commit touched it on 29, 30 or
31 December, and the repository still holds **no Flow metadata**, so the org-only write
path remains the only explanation source cannot rule out.
