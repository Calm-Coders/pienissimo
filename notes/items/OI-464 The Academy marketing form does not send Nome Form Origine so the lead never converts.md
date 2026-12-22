---
id: OI-464
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini, Anita Aga
org: ROMI
raised: 2026-12-22
updated: 2026-12-22
depends_on: [OI-401, OI-414]
blocks: []
severity: high
uncertain: which form exactly was used is stated only as "il form Marketing per Accedemy" by Elena Spini; its name, URL and builder are not recorded. Who submitted it is not established - Elena Spini says the marketing user filled it with the same information held on a Roberto's Account and Contact, which is most plausibly Roberto Cevoli but is not stated. Whether any other lead has been lost the same way was not counted, and no org query was run by this sweep
source: Slack D0B5QHS2T7H 2026-12-22 16:11:23-16:29:54 CET
also_source: Slack D0BKK1D5GF9 2026-12-22 16:16:19 CET (the same Lead link sent to Anita Aga); force-app/main/default/classes/LeadConversionTriggerHandler.cls lines 12-14
---

# OI-464 - The Academy marketing form does not send Nome Form Origine so the lead never converts

**Marketing submitted the Academy form in production with a VAT number already on file.
A Lead was created and nothing else: no Account, no Contact, no Opportunity. It did not
error — the conversion gate simply never opened, because the form does not send the
hidden field the gate reads.**

## What happened

Elena Spini to Aurel Mrruku, DM, **22 December 16:11:23 CET**:

> _"hanno fatto il form Marketing per Accedemy … e quella cosa che avevamo sistemato
> l'altro giorno … se la p.iva esiste allora creare l'opty contact ecc"_
>
> _"si, crea sempre lead"_ (16:12:32), with a link to the Lead in **Pienissimo
> production** (`00QSW00000Wp8It2AJ`)
>
> _"hanno usato per compilare le stesse info che erano su Account e contact di roberto ma
> **non si e creata l'opty**"_ (16:17:50)

Aurel Mrruku's first hypothesis was permissions — _"controllo forse non hanno i
permessi"_, _"che user usa marketing?"_ — answered _"user marketing"_. He then found the
actual cause and stated it twice, at **16:28:17** and **16:29:54**:

> _"Il lead non si e convertito perche il form non ha inviato il campo nascosto **Nome
> Form Origine** (`Nome_Form_Origine__c`). Senza quel valore Salesforce non lo riconosce
> come lead da web, quindi la conversione automatica non e mai partita. **Non e andata in
> errore.**"_
>
> _"Alla creazione, la conversione parte solo se `Nome_Form_Origine__c` e compilato, oppure
> se `LeadSource` e `Web` o `Website`. Su questo lead sono vuoti entrambi. `Web` e arrivato
> solo in `UTM_Source__c`, che il codice non guarda."_

## 🟢 The diagnosis checks out against the repository

`force-app/main/default/classes/LeadConversionTriggerHandler.cls`, lines 12-14, is the
whole gate:

```apex
    return !String.isBlank(leadRecord.Nome_Form_Origine__c) ||
      leadRecord.LeadSource == 'Website' ||
      leadRecord.LeadSource == 'Web';
```

🔑 **`UTM_Source__c` is read by the handler but not by the gate** — it is carried onto the
converted record further down (line 80) and never tested. So a submission whose only
evidence of being a web lead is `UTM_Source__c = Web` is, to this code, not a web lead.
**Checked in the repository on 2026-12-22; the production org was not opened.**

## Why it matters

- 🔴 **It fails silently.** No exception, no flow error, no notification — the one failure
  mode this project's alerting cannot see at all, and the opposite of
  [OI-447](OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md),
  which at least sent mail. 🔑 **Nothing counts how many leads this has already affected.**
- 🔴 **The Academy funnel has been live since 18 December** (Elena Spini's 21/12 weekly
  status), so this gate has been open on real traffic for four days.
- 🔑 **The requirement it defeats is the one the client escalated for.** The
  form-to-Lead-and-Opportunity behaviour was settled under client escalation on 10
  December and built directly in production
  ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md));
  _"se la p.iva esiste allora creare l'opty contact ecc"_ is Elena Spini restating exactly
  that rule, and it did not happen.
- ⚠ **The field was marketing's own request.**
  [OI-401](OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)
  records `Nome_Form_Origine__c` being asked for by marketing; the forms marketing builds
  are now the ones not populating it.
- ⚠ **A third public form was published as a copy** while the lead flows were still
  failing (recorded 09/12). Whether the Academy form is one of those copies, and whether
  the copies carry the hidden field, is not established.

## What is owed

- 🔴 **Either the form sends `Nome_Form_Origine__c`, or the gate also reads
  `UTM_Source__c`.** Nobody chose between the two; the exchange ended with Aurel Mrruku
  stating the cause and the two of them leaving for a LIFE365 call.
- 🔴 **A count of how many production Leads sit unconverted with both fields empty.** One
  query answers it and nobody has run it.
- ⚠ **No owner and no date were set.** Recorded against Aurel Mrruku because he diagnosed
  it, not because he accepted it.

## Related

- [OI-401 Marketing asked for a Nome form field on the Lead](OI-401%20Marketing%20asked%20for%20a%20Nome%20form%20field%20on%20the%20Lead.md)
- [OI-420 A rejected form submission is discarded with no error path](OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md)
- [OI-442 Lead creation demands a codice agente the tutor cannot see](OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)
- [The Pienissimo lead source values](../The%20Pienissimo%20lead%20source%20values.md)
