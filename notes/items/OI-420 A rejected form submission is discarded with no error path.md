---
id: OI-420
type: open-item
status: open
owner: Aurel Mrruku
with: Matteo Distaso, Fabrizio Mastracci
org: ROMI
raised: 2026-12-11
updated: 2026-12-11
depends_on: [OI-414, OI-419]
blocks: []
severity: high
requirement: DM-04
uncertain: whether Salesforce Web-to-Lead retains any rejected submission at all - for example in a setup-level error log or a daily digest to the org default lead creator - was not inspected. The statement recorded here is Aurel Mrruku and Elena Spini answering the client on the call, not a verified org inspection
source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md 00:25-00:26
also_source: Gmail thread 1a260708c9ad8d94 2026-12-10 14:51:57Z
---

# OI-420 - A rejected form submission is discarded with no error path

**The client asked the obvious operational question on the 11 December session and
got the answer nobody wanted: a form submission Salesforce refuses is simply gone.
No queue, no log, no notice to the visitor, no notice to the client.**

## The exchange

Matteo Distaso, having just learned that `Azienda` and `Partita IVA` are mandatory:

> _**Elena Spini:** "Quindi azienda e partita IVA, se sono blank **il sistema
> scarta**."_
>
> _**Matteo Distaso:** "non prende nulla … **Ma nel caso c'e un posto dove vanno i
> record falliti?**"_
>
> _**Aurel Mrruku:** "No … su quella non e manco un'integrazione sul form … degli
> errori."_

🔴 **That is the whole answer.** A visitor who fills a form that is missing a
mandatory value, or whose submission is refused by a rule, sees no error; the client
learns nothing; and the enquiry does not exist anywhere.

## Why it matters more than it reads

1. 🔴 **It has already happened at least twice, and both times by accident.**
   A form Roberto Cevoli built was missing the company field, and the first the
   project heard of it was a mail to Fabrizio Mastracci. A `Diretta` form test on
   this very call vanished the same way →
   [OI-421](OI-421%20The%20Diretta%20form%20test%20failed%20at%20the%20client%20session.md).
2. 🔴 **Four production forms are live** and the client builds more themselves
   ([OI-398](OI-398%20A%20public%20marketing%20form%20and%20landing%20page%20were%20published%20in%20production.md)).
   Every mandatory field, every picklist value that does not exist in production, and
   every rule is a silent drop →
   [OI-422](OI-422%20The%20Categoria%20and%20Sottocategoria%20picklist%20values%20are%20incomplete.md).
3. 🔴 **The only signal is a Salesforce flow-error mail to one ROMI address.** That
   is how the 10 December failure surfaced — `a.mrruku@romicompany.com`, nobody at
   Pienissimo — and it only fires when a flow errors, not when Web-to-Lead drops a
   record.
4. ⚠ **It was recorded once before as an aside** — _"non possono gestire errori per
   causa di duplicate rules"_, in
   [OI-412](OI-412%20The%20form%20Lead%20block%20is%20ROMI%20own%20Apex%20guard%20not%20a%20standard%20duplicate%20rule.md)
   — **and never as an item with an owner.** It is one now because the client asked
   for it directly and was told there is nothing.

## What is owed

- **Whether Salesforce keeps anything.** Web-to-Lead has a default creator and a
  daily limit; whether a refused submission lands anywhere at all should be
  established from the org rather than asserted.
- **A destination for refused submissions**, or an explicit written acceptance by
  the client that they are lost. The forms are a lead-generation channel for a
  business that counts enquiries.
- **Client-side validation of the mandatory fields**, which is the cheap half of the
  fix and sits entirely with whoever builds the forms.
- **A recipient at Pienissimo** for whatever notice exists today.
