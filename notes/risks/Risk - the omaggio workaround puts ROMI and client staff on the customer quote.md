---
id: risk-omaggio-signatory
type: risk
status: open
owner: Elena Spini
with: Rebecca Marmo, Fabrizio Paganelli
org: both
raised: 2026-12-14
updated: 2026-12-14
depends_on: [OI-405, OI-400]
blocks: []
severity: high
uncertain: whether any order has actually been created this way yet is not established - Rebecca Marmo said she would start "oggi e domani". Whether a quote signed by an internal contact and then detached leaves an auditable record of who signed was asserted on the call and not verified in the org
source: meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md 00:10-00:12
---

# Risk - the omaggio workaround puts ROMI and client staff on the customer quote

**To give roughly fifty customers the ticket they paid for and did not use, the client
was told to substitute one of their own people as the quote's primary contact so that
DocuSign sends the document to the employee instead of the customer, have the employee
sign it, then remove the contact. It was reconfirmed and scheduled on 14 December, and
it is about to be executed fifty times in production.**

## The procedure, as restated

Elena Spini, **00:10-00:11**:

> _"Il trucco l'avete capito? quello dei contatti **per evitare … di andare verso
> Docusign**."_

> _"Qua io ho il signor Francesco, che è il contatto principale. Vuol dire che lui
> riceverà il preventivo e riceverà poi il documento da firmare. Se qua io adesso
> **tolgo un attimo lui come contatto principale, metto il mio, io riceverò il
> preventivo, io firmo**."_

Rebecca Marmo confirmed she understood it as signing in the customer's place,
**00:11-00:12**:

> _"devo creare momentaneamente **un contatto nostro interno**"_ … _"se io per ora metto
> come contatto principale Rebecca, **quindi me lo firmo io**, poi nel momento in cui
> elimino il contatto non succede niente, vero? **Il preventivo a chi rimane
> intestato?**"_

Elena Spini: _"**Non succede niente al preventivo** … perché sempre a livello di
account, non c'entra il contatto, puoi andare tranquilla."_

🔑 **The workaround exists because DocuSign gates the order and a zero-value invoice is
impossible** —
[OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)
records the seven-step manual procedure it comes from. 🟢 Elena Spini called it what it
is — _"il trucchetto per ora"_ — and offered a proper flow for Fase 2.

## 🔴 Why it is recorded as a risk

1. 🔴 **An employee signs a document that names a customer's company.** The quote is
   raised against the customer's Account; only the contact is swapped. What is produced
   is a signed commercial document whose signatory is not the counterparty.
2. 🔴 **The evidence is then detached.** Deleting the contact afterwards is part of the
   instruction, and _"non succede niente al preventivo"_ is the point of it. ⚠ **Whether
   the DocuSign envelope retains the signer, and whether anyone can later tell who
   signed, was asserted and not checked.**
3. 🔴 **Scale and timing.** Elena Spini, **00:10**: _"dato che sono 50, ve li dividete
   **una decina di ordini a testa**, li mettete dentro"_ — so about five people doing ten
   each. Rebecca Marmo, **00:43**: _"prima di tutto dobbiamo mettere a posto quei 50 e
   punterei a farlo **oggi e domani**"_. **It runs in production this week, with the
   technical lead away** →
   [OI-428](../items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).
4. ⚠ **It is being done by users who already hold admin** →
   [OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md),
   and the same population has already hand-edited an asset once
   ([OI-424](../items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md)).

## What would retire it

- **The Fase 2 omaggio flow** Elena Spini offered — _"se volete, per la fase due, ci
  concentriamo su quello"_ — which is
  [OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)'s
  proper answer.
- **Or a zero-value path that does not route through DocuSign at all.**
- **In the meantime**: a record of which orders were created this way, so they can be
  identified later. Nothing in the procedure produces one.
