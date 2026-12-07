---
id: OI-395
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Mastracci, Aurel Mrruku
org: ROMI
raised: 2026-12-02
updated: 2026-12-07
depends_on: [OI-378, OI-393]
blocks: [OI-378]
severity: high
uncertain: Fabrizio Mastracci asks two different questions in the same exchange - which Campaign record type to use for a marketing send, and whether an existing report type can be used to build the training campaign - and Aurel Mrruku answers the first and defers the second. Which of the two is actually unresolved is therefore not certain, and neither is whether Elena Spini answered off-platform. "report tipe" in the source is read as "report type"
source: Slack D0C2EN890P7 2026-12-02 17:17:21-17:36:18 CET
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Gmail thread 1a251837bca62ecf 2026-12-07 17:18:05Z; Slack C0C38JJ9D1T 2026-12-07 14:40:07 CET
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

## 🟢 2026-12-03/04 - answered by the client, and built

**The question was never answered by ROMI. It was escalated to the client, who
settled it, and then it was built.**

### Aurel Mrruku refused to decide it

Marketing group DM, **3 December**, fifty-five minutes before the 10:30 session:

> _Elena Spini 08:57:10:_ _"con Fabri pensavamo se lato MKT dovessero aver bisogno
> di campagne diverse da Evento ed Edizione, **ha senso creare un RT Campagne MKT**?
> ovviamente oggi Fabrizio ne capirà di più su cosa ci vorranno fare"_
>
> _Elena Spini 08:57:33:_ _"però penso che forse sia meglio **separarle dalle
> logiche dei biglietti** ecc"_
>
> _Aurel Mrruku 09:35:52:_ **_"ho fatto anche io un ragionamento con Fabrizio ma non
> tocca noi a decidere. Si deve chiedere al cliente cosa vuole"_**
>
> _Elena Spini 09:42:42:_ _"sisi infatti mi torna, **serve capire prima con loro**"_

🟢 **That was the right call and it worked within the day** — which is worth
recording against
[OI-387](OI-387%20The%20client%20is%20not%20using%20Salesforce%20and%20has%20asked%20for%20a%20new%20import%20and%20a%20new%20start%20date.md),
where ROMI deciding on the client's behalf is the recurring failure mode.

### 🟢 The client's answer

Elena Spini, **4 December 09:18:21 CET**:

> _"**ieri hanno confermato il rt per le campaign "Marketing"** perchè le usano per
> farci le cose loro boh"_

So the record type is **`Marketing`**, confirmed by Pienissimo on **3 December**.
⚠ **Second-hand and undated within the day**: the confirmation reached the record
only through Elena Spini, and no mail, message or minute of the client saying it
exists in any source read. ⚠ It is also **not** the `RT Campagne MKT` Elena Spini
floated, nor the _edizione_-plus-parent-_evento_ rule Aurel Mrruku gave on 2
December — it is a third, separate record type.

### 🟢 And it was built the same day

[PR #133](https://github.com/Calm-Coders/pienissimo/pull/133), opened **4 December
17:04:56Z** by Anita Aga from `DevAnitaMarketingUser` into `DevMain`, one commit
`ece9a3e` at 17:04:15Z, _"Marketing record type in Campaign"_:

| File | Change |
| --- | --- |
| `force-app/main/default/objects/Campaign/recordTypes/Marketing.recordType-meta.xml` | **added**, +6 |
| `force-app/main/default/permissionsets/Full_Permission.permissionset-meta.xml` | modified, +4 |

🟢 **The first commit by a person on this project since 27 November.** Mergeable,
state `clean`.

🔴 **It is unreviewed.** No review, no comment, and it is still open. ⚠ And nothing
records it being deployed to production, where the campaigns are actually being
created — so the record type the client confirmed may exist in source and not in
the org they use.

### 🔴 What is still owed

- **A review and a merge** of PR #133, then a deployment decision.
- **What the record type is for.** _"le usano per farci le cose loro"_ is not a
  specification: no page layout, no required fields, no relationship rule, and no
  statement of whether the _edizione_-to-parent-_evento_ rule applies to it.
- **A requirement id.** A new Campaign record type agreed with the client has no
  entry in the register.
- ⚠ **Whether the 3 December session it was asked for actually happened** —
  [OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)
  found no trace of it. The client confirming a record type _"ieri"_ is the best
  evidence that contact of some kind took place.

## 🟢 2026-12-07 - merged, and confirmed to the client in ROMI's own words

### 🟢 PR #133 is merged

Merged **7 December 11:09:07Z** by `aureliii` into `DevMain`, merge commit
**`0376c61`**. 🔴 **With no review and no comment** — `reviews: 0`,
`review_comments: 0`, `comments: 0` — three days open, then merged by the technical
lead who is not the author. Two files, +10/-0:

| File | Change |
| --- | --- |
| `force-app/main/default/objects/Campaign/recordTypes/Marketing.recordType-meta.xml` | added |
| `force-app/main/default/permissionsets/Full_Permission.permissionset-meta.xml` | modified |

🔴 **Still nothing records a deployment.** The record type exists in `DevMain`; the
campaigns are being created in production, where the client's marketing team now
has a user. **Source and org may differ and nothing has checked.**

### 🟢 The decision is now first-hand, in a client-facing document

The 4 December account was second-hand through Elena Spini. Fabrizio Mastracci's
recap mail to Pienissimo, **7/12 17:18:05Z**, states it as an agreed outcome of the
session itself:

> _"Formazione Marketing, Modulo 1: … **Concordata la creazione di una tipologia di
> campagna "Marketing", separata da Evento ed Edizione, per gli invii non legati ai
> biglietti.**"_

and lists it first under _"Punti da completare lato ROMI"_:

> _"Creazione del record type "Marketing" sulle campagne, **come concordato il
> 03/12**."_

🟢 **So the record type has a purpose at last**, which _"le usano per farci le cose
loro"_ did not give: **sends not tied to tickets**, deliberately separated from the
`Evento` and `Edizione` campaign logic. ⚠ It is still not a specification — no
layout, no fields, no statement about parent-campaign rules — but the *reason* is
now written down and agreed with the client.

### 🔴 Two constraints arrived after the merge

Elena Spini, marketing group DM, **7/12 14:40:07 CET**, recapping the post-training
requests:

> _"record type per le campaign "Marketing" (**senza campi obbligatori** e
> **visibili solo da app Marketing**)"_

🔴 **Neither constraint was known when the metadata was written on 4 December, and
nobody has checked the merged file against them.** "No required fields" is a layout
and field-level question; "visible only from the Marketing app" is an app and
profile/permission-set question that the `Full_Permission` change in this very PR
may contradict. ⚠ **This session did not open the metadata or the org**, so whether
PR #133 satisfies either constraint is unverified.

### 🔴 What is still owed

- **A verification that the merged record type meets both constraints**, and a fix
  if not.
- **A deployment to production**, with a date.
- **A requirement id.** A new Campaign record type agreed with the client in a
  recorded session, now merged, still has no entry in the register — **v1.6, a
  fifth consecutive run.**
