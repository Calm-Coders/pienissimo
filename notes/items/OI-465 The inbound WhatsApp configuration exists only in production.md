---
id: OI-465
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini, Davide Bocchieri
org: ROMI
raised: 2026-12-22
updated: 2026-12-22
depends_on: [OI-462]
blocks: []
severity: high
uncertain: no retrieval was made and the repository was not compared against the org, so which of the listed components are metadata that a deploy could actually overwrite and which are org settings outside source control is not established. Whether Davide Bocchieri also changed anything in UAT is not stated. The number of Messaging Unlimited licences is reported as four by Davide Bocchieri and was not verified
source: Slack C0C38JJ9D1T 2026-12-22 13:09:17-15:48:43 CET
---

# OI-465 - The inbound WhatsApp configuration exists only in production

**Omni-Channel, Messaging, a permission set, two queues, a routing flow and a Service
Console were built straight into Pienissimo Prod in one afternoon by a ROMI specialist who
is not on this project. None of it is in the repository, and the project manager's own
mitigation is a reminder in a group chat not to overwrite it.**

## What was built, and where

**Davide Bocchieri**, 22 December **13:05 CET**, relayed by Elena Spini into the marketing
group DM at 13:09:17. His own account of the work:

1. **Omni-Channel and Messaging activated**, with the presence statuses
   _"Disponibile - WhatsApp"_ and _"In pausa"_.
2. Permission set **`Operatori WhatsApp`**, assigned to **Tech Romi** and **Marketing
   Pienissimo**, carrying the **Messaging Unlimited** licence — _"ne abbiamo 4 in tutto"_.
3. Two queues: **`WhatsApp Assistenza`**, where chats arrive, and **`WhatsApp Fallback`**,
   _"di riserva se il flusso non riesce a instradarle"_.
4. Flow **`WhatsApp - Instradamento`**, linked to the number.
5. The **Service Console** and the chat page prepared, then reception activated on the
   number.

He also wrote the client-facing operating procedure: open the Service Console app, set
Omni-Channel status to _"Disponibile - WhatsApp"_, accept each incoming request **within 60
seconds**, and use the **Messaging Sessions** tab for all conversations including closed
ones.

## 🔴 It is production-only, and that is explicit

Elena Spini to Aurel Mrruku, **14:17:20 CET**:

> _"ricordiamoci di **non sovrascrivere con i prossimi deploy** questi setting che ha fatto
> Davide **direttamente in PROD** ok?"_

and at **15:48:43**:

> _"whatsApp e sono in PROD quindi **non si poteva fare altrimenti**"_

🔑 **So the drift is known, deliberate and undocumented outside Slack.** The only control
standing between the next `DevMain` deploy and the loss of a working customer channel is
that two people remember a chat message.

## ⚠ The capacity question was raised and dropped

Aurel Mrruku, 14:02:13: _"so che non sono cavoli miei ma hai configurato la capacity?"_ —
Omni-Channel routing without a configured agent capacity will not hand work out properly.
Elena Spini's reply (14:08:07-14:08:31):

> _"cosa intendi? **dobbiamo chiudere sto progetto indipendentemente da tutto ora** …
> considerando che abbiamo fatto le cose anche a pezzi a quanto pare"_

Aurel Mrruku withdrew it: _"ok no problem, come non detto"_. 🔴 **Whether agent capacity is
configured is therefore unknown and unowned**, and the question was closed by schedule
pressure rather than by an answer.

## Why it matters

- 🔴 **A deploy will silently undo it.** Permission sets, queues and flows are exactly the
  metadata a `sf project deploy` of `DevMain` touches. ⚠ Which of the five components are
  deployable metadata and which are org-level settings was **not** established — no
  retrieval was made.
- 🔴 **It is untested.** Davide Bocchieri's own first line: _"Manca ancora il test con un
  messaggio reale."_ Nobody has confirmed a real customer message arrives in a queue.
- 🔴 **Nothing was written down for the client**, who are the people who have to accept a
  chat within 60 seconds. The procedure exists as one Slack message in a ROMI group DM.
- ⚠ **The builder is not on this project.** Davide Bocchieri was recruited out of
  `#team-romi-tech` the same morning and asked _"che progetto?"_ before starting. There is
  no handover, and he is not an owner of anything else here.

## Related

- [OI-462 Customer WhatsApp replies cannot be handled as chats in Salesforce](OI-462%20Customer%20WhatsApp%20replies%20cannot%20be%20handled%20as%20chats%20in%20Salesforce.md)
- [OI-271 WhatsApp cannot be connected to Salesforce](OI-271%20WhatsApp%20cannot%20be%20connected%20to%20Salesforce.md)
- [Davide Bocchieri - Salesforce specialist ROMI](../people/Davide%20Bocchieri%20-%20Salesforce%20specialist%20ROMI.md)
- [The marketing group DM is a project source](../The%20marketing%20group%20DM%20is%20a%20project%20source.md)
