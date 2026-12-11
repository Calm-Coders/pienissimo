---
id: OI-422
type: open-item
status: open
owner: Roberto Cevoli
with: Elisa Migliano, Elena Spini
org: Pienissimo
raised: 2026-12-11
updated: 2026-12-11
depends_on: [OI-265, OI-130]
blocks: []
severity: medium
uncertain: which values are missing is not stated beyond the Piattaforma example. Roberto Cevoli says he mailed a list to Fabrizio Mastracci and that it covered subcategories only; that mail was not read in this sweep and is not in the mailbox searched. Whether the values Aurel Mrruku warns about are absent by design or by omission is unknown
source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md 00:33-00:38
also_source: Slack D0B5QHS2T7H 2026-12-11 15:56:37 CET; Slack C0B5T3RB4FM 2026-12-11 18:15:00 CET
---

# OI-422 - The Categoria and Sottocategoria picklist values are incomplete

**A list the record has treated as settled since October turns out to be missing
values the client needs, and two values ROMI's own forms offer do not exist in either
org — so choosing them silently loses the enquiry.**

## What the client said

Roberto Cevoli, looking at the live picklists on the 11 December session:

> _"Qui mancano mancano alcuni … **Qualcosa va creato**. Mi sa che gli avevo mandato
> una mail a Fabrizio."_
>
> _"se ad esempio vai in categoria e c'e **piattaforma**, dovrebbe esserci
> sottocategoria … quelli che tu vedi, **Voice Pro, Wi-Fi, One assistenza** … sono
> solo una parte delle sottocategorie di piattaforma, **ne mancherebbero**."_

Elena Spini's answer sets the problem out exactly:

> _"quella li era stata vista come **definitiva** … Se per tutti voi va bene, io
> aggiungo quello che volete, ma mi serve anche — **tu mi hai scritto solo
> sottocategorie**"_
>
> _"questa cosa l'abbiamo rivista, vista e rivista, pero prima non andava bene, poi
> l'abbiamo modificata, poi rimodificata, quindi **se me ne fate una definitiva noi
> l'aggiorniamo**."_

Roberto Cevoli undertook to speak to Elisa Migliano, with whom the list was agreed,
and produce one. ⚠ **No date was set.**

## 🔴 The sharper half: two values that are not there

Aurel Mrruku, handing the production form to Elena Spini in the internal DM at
**15:56:37 CET**:

> _"**Attenzione:** in Categoria non scegliere **'Altri Servizi'** o **'Generica'**,
> e in Sottocategoria non scegliere **'Generica'**. **Non esistono ne in PROD ne in
> UAT e il lead non verrebbe creato.**"_

🔴 **So the generated Web-to-Lead HTML offers values the orgs reject**, and the
rejection is silent →
[OI-420](OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md).
This is a live production trap on forms the client is publishing themselves, and the
only mitigation in the record is a sentence in a one-to-one chat message.

## Relationship to what is already recorded

- [OI-265](OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md)
  recorded the same mismatch on **25 October** and has been owed the picklist
  workbook ever since — **a forty-eighth day**. 🔑 **This is that item resurfacing
  from the other end**: not ROMI asking for the list, but the client discovering in
  production that it is short.
- [OI-130](OI-130%20The%20opportunity%20category%20and%20subcategory%20dependency%20matrix.md)
  holds the dependency matrix, which is what makes a missing subcategory under a
  present category possible.
- ⚠ Adding a picklist value that records can actually use has its own procedure here
  — see [the note on it](../How%20to%20add%20a%20picklist%20value%20that%20records%20can%20actually%20use.md).

## What is owed

- **One definitive list, categories and subcategories together**, from Roberto Cevoli
  and Elisa Migliano. Elena Spini has committed to applying whatever arrives.
- 🔴 **The two non-existent values removed from the generated forms**, or created in
  both orgs. Until then the warning lives only in a chat message.
- **The weekly status records this as a red flag** — _"sottocategorie mancanti (la
  lista era concordata con Elisa)"_ — with no owner on the ROMI side.
