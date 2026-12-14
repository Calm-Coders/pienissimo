---
id: OI-424
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Rebecca Marmo, Daniela Morgese
org: both
raised: 2026-12-11
updated: 2026-12-14
depends_on: [OI-397, OI-405, OI-418]
blocks: []
severity: high
uncertain: Fabrizio Paganelli says they went into an asset and saw that they could change it - whether anything was actually saved in production is not stated and was not verified. Which asset, and whether it is one of the Academy 2026 records of OI-400, is unknown. The 18,582 ticket close-out ran on 11 December, so a hand-edited record may or may not have been inside it
source: meetings/2026-12-11-gestione-lead-account-da-form-transcript.it.md 00:58-00:59
also_source: Gmail 1a265f577f13bfe9 2026-12-11 16:35:03Z
---

# OI-424 - Marketing hand-edited an Academy asset edition with the administration user

**The risk of giving the client's marketing team an admin permission set, objected to
in writing on 4 December, arrived on 11 December: they went into a paid Academy ticket
in production and found they could move it to next year's edition by hand.**

## What was said

Fabrizio Paganelli, explaining where their proposal comes from:

> _"quello li dipende dal fatto che eh **con l'account amministrazione siamo andati
> dentro un asset**, abbiamo tipo era un **asset dell Academy 0000**, no? Abbiamo
> visto che **quell'asset lo potevamo modificare, quindi potevamo mettere a mano
> Academy 27**. Capite cosa voglio dire?"_

Elena Spini's answer names both the limit and the cause:

> _"**ma non si possono generare poi i biglietti**, e questo il problema."_
>
> _"**Lo potete fare perche e l'utenza di amministratore**, eppure a marketing e
> stata data quell'utenza."_

## 🔴 Why this is a finding and not a curiosity

1. 🔴 **It is the realised form of
   [OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md).**
   That item records that the client's marketing team had no user and was given admin
   over a written objection. **This is the first evidence of that access being used
   to change delivery data by hand**, in the week of go-live.
2. 🔴 **The edition is not an editable attribute in the design.** The ticket's edition
   is chosen once, at creation, from `Mappatura_Edizione__c` on product plus order
   date — established on 11 December while reloading 37 orders
   ([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)).
   ROMI had to **delete and recreate orders** to move tickets between editions.
   **A hand-edited asset bypasses that and produces a record the system would never
   create.**
3. 🔴 **Elena Spini's objection is the operative one**: moving the asset does not
   generate the ticket. So the hand edit produces something that looks right in a
   list view and does not deliver — which is worse than an error.
4. 🔑 **It is the origin of the client's proposal in
   [OI-418](OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)**
   — handle previous-edition tickets by tagging them _"senza dover necessariamente
   creare un preventivo a zero"_, which is a direct attempt to avoid the manual
   procedure of
   [OI-405](OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md).
   🟢 **To the client's credit they disclosed it and asked whether their reasoning was
   sound** — _"per capire se abbiamo detto delle fesserie"_ — rather than proceeding.
5. ⚠ **Timing against the close-out is unknown.** All 18,582 past-edition tickets
   were set to `Utilizzato` on 11 December. Whether the record they touched was in
   that population, and in what state it now sits, is not established.

## What is owed

- 🔴 **An inspection**: whether any asset in Pienissimo Prod has an edition or state
  that its order date and product mapping do not account for, and whether anything was
  saved by the `amministrazione` user.
- 🔴 **A written answer to the client's question** before they do it at scale — they
  have asked it twice now, verbally and in Rebecca Marmo's mail.
- **A decision on the admin permission set**, which
  [OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)
  has carried unresolved since 4 December, and the **user access matrix** that is
  still an unassigned deliverable.
- ⚠ **What editing `Campagna` and `Stato` together on an asset actually triggers**,
  which is answerable from the repository and has not been checked.

## 🔑 2026-12-14 - confirmed with both users, and the cost was finally stated

Rebecca Marmo, asked by Elena Spini which user she had tested with, **00:03**:

> _"si puo fare **sia con marketing che con amministrazione**"_

🔑 **So it is not only the `amministrazione` account** — the marketing user can do it
too, because it also holds admin
([OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)).
Rebecca Marmo also established that the **campaign** is editable alongside the status
and the edition (**00:07**).

🔑 **And the consequence was put on the record for the first time.** Elena Spini,
**00:07**:

> _"facciamo finta Academy, sia andato all'Academy 2026 e poi e passato all'Academy
> 2027. **Se tu mi modifichi un record esistente perdi lo storico.** Ma perche dovete
> sporcare in questo modo il CRM?"_

and, **00:06**: _"di certo **non generi il biglietto**"_ — the edit changes the record
without producing a ticket, so the data says a ticket was issued for an edition when
none was.

🟢 **The client accepted the reasoning** and the correct path was reaffirmed: a new
opportunity, quote and order, with the ticket reissued rather than edited →
[OI-429](OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md).
🔴 **Nothing was said about the records already edited**, and no audit was proposed.
