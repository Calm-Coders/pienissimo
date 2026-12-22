---
id: person-davide-bocchieri
type: person
status: active
org: ROMI
updated: 2026-12-22
uncertain: his job title is not stated anywhere in the sources - "Salesforce specialist" is this record's description of what he was asked to do, not a title he or anyone else used. Whether he has any continuing role on Pienissimo after 22 December is unknown; he asked "che progetto?" before starting and nothing says he was briefed on anything else
source: Slack C0A43NQLZ24 2026-12-22 08:46:27-09:11:16 CET
also_source: Slack C0C38JJ9D1T 2026-12-22 13:09:17 CET (his work report, relayed by Elena Spini)
---

# Davide Bocchieri - Salesforce specialist ROMI

**`d.bocchieri@romicompany.com`, Slack `U0A3NUF5DEK`.** ROMI, not previously on this
project. He configured inbound WhatsApp in Pienissimo production on 22 December 2026, in
a single afternoon, after being recruited for it in `#team-romi-tech` the same morning.

## How he arrived

Elena Spini asked the ROMI tech channel on **21 December 18:45:59 CET** whether customer
replies to WhatsApp messages can be read inside Salesforce for a client with Marketing
Cloud Growth plus WhatsApp and Digital Engagement. He answered the next morning at
**08:46:27**:

> _"Si, con **Digital Engagement** puoi vedere le risposte dei clienti e anche rispondere
> direttamente da SF"_

🔑 **That single sentence settled the licence dispute of
[OI-462](../items/OI-462%20Customer%20WhatsApp%20replies%20cannot%20be%20handled%20as%20chats%20in%20Salesforce.md)**,
which two other ROMI people had left unresolved the day before. Asked for help with the
configuration he agreed immediately (_"Certo, scadenza?"_), was told the client was
already using the channel and could not find the replies, scheduled himself for _"verso le
12/14"_, and asked **"che progetto?"** — Elena Spini answered _"Pienissimo"_ at 09:11:16.

## What he did

The five-step build and the operating procedure are recorded in
[OI-465](../items/OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md).
All of it went **directly into production** and none of it into the repository.

## What to know when consulting him

- 🟢 **He is the only person in this record who has demonstrated Omni-Channel and Messaging
  knowledge.** On the licence question he was decisive where the project's own marketing
  lead said three times that he was not an expert.
- ⚠ **He has no project context.** He asked which project it was after agreeing to do the
  work, and no requirement, note or tracker row was shown to him.
- 🔴 **He left one question unanswered**: Aurel Mrruku asked whether agent capacity was
  configured and the question was closed by Elena Spini on schedule grounds, not by him.

## Related

- [OI-465 The inbound WhatsApp configuration exists only in production](../items/OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md)
- [OI-462 Customer WhatsApp replies cannot be handled as chats in Salesforce](../items/OI-462%20Customer%20WhatsApp%20replies%20cannot%20be%20handled%20as%20chats%20in%20Salesforce.md)
- [Elena Spini - project manager ROMI](Elena%20Spini%20-%20project%20manager%20ROMI.md)
