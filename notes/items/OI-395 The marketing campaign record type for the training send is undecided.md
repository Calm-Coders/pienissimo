---
id: OI-395
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Mastracci, Aurel Mrruku
org: ROMI
raised: 2026-12-02
updated: 2026-12-02
depends_on: [OI-378, OI-393]
blocks: [OI-378]
severity: high
uncertain: Fabrizio Mastracci asks two different questions in the same exchange - which Campaign record type to use for a marketing send, and whether an existing report type can be used to build the training campaign - and Aurel Mrruku answers the first and defers the second. Which of the two is actually unresolved is therefore not certain, and neither is whether Elena Spini answered off-platform. "report tipe" in the source is read as "report type"
source: Slack D0C2EN890P7 2026-12-02 17:17:21-17:36:18 CET
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md
---

# OI-395 - The marketing campaign record type for the training send is undecided

**Fifteen hours before he had to teach the client how to build a marketing
campaign, the consultant delivering the training did not know which record type
to use, and the technical lead told him to ask the project manager. No answer
reached any source this account can read.**

## The exchange

Slack DM `D0C2EN890P7`, the evening of 2 December, after
[the internal pre-flow call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md):

> _**Fabrizio Mastracci**, 17:17:21:_ _"Aurel, ma se domani devo fargli vedere
> come creare una campagna per gestire un invio **quale record type posso
> scegliere** per creare una campagna da marketing?"_
>
> _17:17:44:_ _"edizione va bene?"_
>
> _**Aurel Mrruku**, 17:22:33:_ _"si devi sempre creare **edizione** e collegare
> con una **campagna padre evento**"_
>
> _**Fabrizio Mastracci**, 17:25:44:_ _"Nono intendo che io da marketing cloud uno
> strumento che uso per fare gli invii e la campagna"_
>
> _17:26:18:_ _"Se devo creare una campagna per fare il training posso usare un
> **report type** di quelli che ci sono?"_
>
> _**Aurel Mrruku**, 17:35:32:_ **"sta cosa meglio se lo chiedi ad Elena perche non
> so come hanno deciso"**
>
> _17:36:02:_ _"molto probabilmente sono le edizioni ma **meglio chiedere una
> conferma prima**"_
>
> _**Fabrizio Mastracci**, 17:36:18:_ _"oook"_

🔴 **Nothing further.** `#tproj-pienissimo` carried 0 messages in the window, the
ROMI DM carries no answer, and no mail addresses it.

## 🟢 What is settled

**The campaign structure itself:** an _edizione_ campaign must always be created
and linked to a parent _evento_ campaign. Aurel Mrruku stated it twice, and the
2 December call demonstrated it.

🔑 He also warned Fabrizio Mastracci, in the same exchange, that the mapping will
refuse a product already on an active edition in those dates
([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)) —
so the training itself can hit the wall that cost the internal call 40 minutes.

## 🔴 What is not settled

- **Which record type Fabrizio Mastracci uses for the training send**, and whether
  an existing report type serves for building the campaign audience.
- **Whose decision it is.** Aurel Mrruku's _"non so come hanno deciso"_ says the
  decision was taken without him; nothing records what it was.
- ⚠ **Whether the training uses the Marketing Cloud tool or the Salesforce
  campaign** — Fabrizio Mastracci distinguishes them and the answer he got is
  about the Salesforce side.

## Why it matters

🔴 **It lands on the one person who is alone in the room.** Elena Spini is not
attending the training (_"Ti ricordi che io non ci sono poi per la formazione?"_)
and Aurel Mrruku is on other calls from 10:30
([OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).
Fabrizio Mastracci's own expectation: _"mi lasci nella gabbia dei leoni"_ — and he
said he would record the whole session.

🔴 **The training is the second named ground of the PEC.** A session that stalls on
an unanswered configuration question is the specific failure the record already
carries twice.
