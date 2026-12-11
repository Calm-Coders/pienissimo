---
id: OI-419
type: open-item
status: open
owner: Aurel Mrruku
with: Matteo Distaso, Roberto Cevoli, Elena Spini
org: both
raised: 2026-12-11
updated: 2026-12-11
depends_on: [OI-412, OI-414, OI-072]
blocks: []
severity: high
requirement: DM-04
uncertain: whether the client will actually implement the hidden dynamic value, and on which forms, is not recorded - the exchange ends with their agreement and no commitment. Whether anyone has told them the guard was removed twenty-five minutes before the advice was given is unknown
source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md 00:15-00:30
also_source: force-app/main/default/classes/LeadConversionTriggerHandler.cls at 89da79f (no addError); git f7874da 2026-12-11 15:51:52+01:00
---

# OI-419 - The client was told to send a dynamic fake VAT in a hidden form field

**On the 11 December client session ROMI resolved a real design conflict by telling
the client to hide the mandatory `Azienda` and `Partita IVA` fields and auto-fill
them — with a value that must be different every time, because of an Apex guard that
ROMI had removed from production twenty-five minutes earlier.**

## The conflict

Matteo Distaso pressed for a short form — name, surname, email, phone — for use
during a live broadcast:

> _"se io nel form che tu devi compilare in diretta non ti metto azienda, ma metto
> solo nome, cognome, mail e telefono, posso farlo?"_

Elena Spini refused on the design: a Lead cannot be created without `Societa`, and
the VAT is what matches the submission to an existing Account —
_"perche senno le logiche di deduplica … non funzionano"_, and it was Daniela
Morgese's first requirement
([OI-072](OI-72%20Partita%20IVA%20mandatory%20on%20lead%20forms.md)).

Roberto Cevoli then gave the business case that is not a preference:

> _"un cliente potrebbe non avere ancora un locale, quindi non ha partita IVA …
> potrebbe essere una persona che vuole informarsi … non lo possiamo gestire in
> nessun tipo di stato, **non esiste uno stato intermedio**"_

## The resolution, as given

Aurel Mrruku:

> _"Facciamo in modo che il sistema dietro le quinte lo nasconde, perche li puoi
> nascondere questi campi … e lo popoli con un dato autogenerato"_
>
> _"In teoria voi potete nascondere tutti i campi, anche nome e cognome … non ho un
> problema."_
>
> _"lato sales force ci interessa un valore. Poi quello che mettete sul valore non ha
> molto senso … **A noi basta che ci mandate il valore**, tutto qui."_

🔑 **And the constraint he attached to it:**

> _"partita IVA in teoria tu lo puoi mettere nascosto, **ma non e un valore statico**
> … devi fare un valore dinamico, per esempio, mettere il daytime, quindi il momento
> in secondi quando e stato creato questo lead … Perche noi facciamo un check su
> partita IVA quando si genera un lead. **Non puoi avere due lead praticamente con la
> stessa partita IVA.**"_

Matteo Distaso accepted and said he would do it. Both client-side participants
welcomed it — _"Era quello che volevo sentire io"_.

## 🔴 The constraint was already false when it was given

**The open-Lead VAT guard was removed in PR #135 and released to Pienissimo Prod at
15:51:52+01:00** (`f7874da`) →
[OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md).
`LeadConversionTriggerHandler.cls` at `89da79f` contains **no `addError`** and the
message string is gone from the repository.

The advice was given at roughly **00:30 into a call that started 16:15 CET**, so
about **twenty-five minutes after his own release had removed the rule he cited**.

🔴 **Consequences, in order of cost:**

1. 🔴 **The client is building forms against a constraint that no longer exists.**
   Nothing breaks if they comply — but they will be injecting a **unique invented VAT
   number per submission** into the production customer registry for no reason.
2. 🔴 **A fake VAT defeats the only matching key.** The whole form-to-Lead design
   matches an Account **by VAT**
   ([OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md)).
   A hidden generated value guarantees **no match**, so a known customer filling a
   short form becomes a new Lead — exactly the outcome Daniela Morgese's requirement
   exists to prevent. Elena Spini said so on the call — _"non sta piu in piedi il
   check"_ — and was overruled in practice.
3. ⚠ **The stated safety net is manual.** Aurel Mrruku: before the order goes to
   Mexal there is an automatic lookup of the company by VAT, and _"quando ti da picche
   qualcuno deve entrare a mano sul sistema a mettere i dati a posto … **c'e un
   controllo manuale, quindi siamo coperti**"_. That net is downstream of the Lead and
   does nothing for marketing segmentation.

## 🟢 What the session did settle: the form field contract

The first written statement of what a Pienissimo form must carry:

| Field | Required | May be hidden and pre-filled |
| --- | --- | --- |
| Nome, Cognome, Email, Telefono | yes | not discussed |
| `Azienda` / `Societa` | **yes** | yes, static value |
| `Partita IVA` | **yes** | yes, **dynamic value only** |
| `Tipo opportunita` | **yes** | yes — `Vendita da tutor` for now |
| `Tipo lead` / record type | **yes** | yes — `Standard`, or `Diretta` for broadcasts |
| `Categoria`, `Sottocategoria` | no | yes, or left blank |
| UTM fields | no | yes, auto-filled from the link |

🔑 **Opportunity types, as stated:** `Performance Plus`, `attivazione Performance
Plus rinnovo` and `Vendita da tutor` — _"sono tre per il momento, molto probabilmente
piu in avanti diventano quattro"_ — and the type decides which products may go on the
order. Everything except the Plus products can be sold as `Vendita da tutor`.

⚠ **Two picklist values must not be chosen**, per Aurel Mrruku's own Slack message of
15:56:37 CET: `Altri Servizi` and `Generica` under Categoria, and `Generica` under
Sottocategoria — _"Non esistono ne in PROD ne in UAT e il lead non verrebbe
creato."_ → [OI-422](OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md)

## What is owed

- 🔴 **Tell the client the VAT guard is gone**, and withdraw or confirm the dynamic
  value instruction. If it stands, say why.
- 🔴 **A decision on short forms that is not a fake VAT**: whether Roberto Cevoli's
  prospect-without-a-venue is a Lead with a blank VAT, an intermediate state, or a
  rejected case. The form field is mandatory in Salesforce, so this is a design
  question, not a configuration one.
- **The single written request with Daniela Morgese in copy** that Elena Spini
  demanded before anything is removed: _"mi fate una mail univoca con una richiesta
  con anche Daniela in copia"_.
