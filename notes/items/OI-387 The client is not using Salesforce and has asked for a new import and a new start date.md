---
id: OI-387
type: open-item
status: in-progress
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku, Sabatino Rinaldi
org: both
raised: 2026-11-27
updated: 2026-12-11
depends_on: [OI-375, OI-376, OI-380, OI-385]
blocks: [fase-1-closure, go-live]
severity: gating
uncertain: Fabrizio Paganelli's request of 25 November is attested only inside Elena Spini's status post of 27/11 - no mail, message, document or recording carrying it was found in any source this account can reach, so its exact wording, channel and recipient are unknown. Nothing states what the new import covers, which data it moves, whether it replaces or adds to the 13 November migration, or whether it is Fase 1 or Fase 2. That the client still has working Zoho access past the 31 October contract expiry is an inference from "hanno continuato a lavorare su Zoho", not a stated fact
source: Slack C0B5T3RB4FM 2026-11-27 17:00:00 CET
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Slack D0B5QHS2T7H 2026-12-02 16:12-16:49 CET; Slack C0B5T3RB4FM 2026-12-07 12:00 CET
---

# OI-387 - The client is not using Salesforce and has asked for a new import and a new start date

**Pienissimo is not using the platform. ROMI's own weekly status of 27 November
records that the client has gone on working in Zoho, and that on 25 November
Fabrizio Paganelli asked for a fresh data import and a new start date on
Salesforce. The go-live of 16 November did not produce adoption, and the project
now has neither a start date nor an estimated end date.**

## What the status post says

Elena Spini, `#tproj-pienissimo`, **27 November 17:00:00 CET** - the first
weekly status on this channel since the PEC:

> _"**Avvio sulla piattaforma: Pienissimo non la usa ancora.** In questi giorni
> hanno continuato a lavorare su Zoho e **Fabrizio P. (25/11) ci chiede una nuova
> importazione dei dati e una nuova data di avvio su Salesforce**."_

And as a red flag in the same post:

> _"**Avvio senza data:** hanno proseguito su Zoho e serve una nuova importazione
> dei dati."_

| | |
| --- | --- |
| Is the client using Salesforce? | 🔴 **No** - _"non la usa ancora"_, stated by ROMI |
| What they are using instead | 🔴 **Zoho**, still, on 27 November |
| What the client asked for | A **new data import** and a **new start date**, Fabrizio Paganelli, **25/11** |
| Where that request is recorded | 🔴 **Nowhere this account can reach** - only inside this status post |
| New start date | 🔴 **None.** Elena Spini owns it: _"dopo il 30/11, fissare con il cliente perimetro e nuova data di avvio"_ |
| Estimated project close | 🔴 _"da definire dopo la call del 30/11"_ |
| Estimated days to finish | 🔴 _"da definire dopo la call del 30/11, dipende da cosa esce"_ |

## Why this is an item

1. 🔴 **It is the first explicit statement in the record that the go-live did not
   take.** The project's position since 16 November has been that Fase 1 is in
   production - _"Per noi tutto quello concordato per la Fase 1 e in PROD dal
   16/11"_
   ([OI-380](OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md)).
   Both can be true at once, and together they are the dispute: delivered but
   not adopted.
2. 🔴 **A second migration is now a client request, not just a ROMI plan.**
   [OI-385](OI-385%20A%20scope%20perimeter%20call%20and%20a%20new%20migration%20are%20planned%20for%2030%20November.md)
   recorded _"la nuova migrazione"_ appearing in the 25/11 calendar mail with a
   definite article and no antecedent. This post supplies the antecedent - a
   client request of the same day - **without supplying the request itself.**
3. 🔴 **The data in production is going stale while the dispute runs.** The last
   import on record is
   [13 November](../meetings/2026-11-12%20Check%20Pre-Import.md); every working
   day the client spends in Zoho widens the gap the new import has to close, and
   nothing records how that is reconciled with records already created in
   Salesforce.
4. ⚠ **It changes what the 30 November call has to settle.** That meeting was
   called to fix the perimeter of what remains
   ([OI-385](OI-385%20A%20scope%20perimeter%20call%20and%20a%20new%20migration%20are%20planned%20for%2030%20November.md));
   it now also has to produce a start date and a migration plan, in one hour,
   without the technical lead.
5. ⚠ **The Zoho contract question becomes live again.** The project's own frame
   has the Zoho CRM contract expiring **31 October 2026**, and
   [the risk note](../risks/Risk%20-%20go-live%20now%20falls%20after%20the%20Zoho%20contract%20expires.md)
   has carried that since. The client working in Zoho on 27 November implies an
   extension nobody has recorded. ⚠ **This is an inference from the quoted line,
   not a stated fact.**

## What is owed

- 🔴 **Fabrizio Paganelli's request of 25 November itself** - its wording,
  channel and recipient - so the new import has a traceable origin.
- 🔴 **A written scope for the new import**: which objects and files, whether it
  replaces or supplements the 13 November load, how existing Salesforce records
  are reconciled, and whether it is Fase 1 or Fase 2.
- 🔴 **A new start date**, which nobody can set before 30 November by ROMI's own
  plan.
- 🔴 **Why the client has not adopted the platform** - no source states a reason,
  and the PEC
  ([OI-375](OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md))
  is the only candidate in the record.
- ⚠ **Whether Pienissimo's Zoho contract was extended past 31 October**, and
  until when.
- ⚠ **An estimate**: the status post leaves both the close date and the days to
  finish undefined, which means the project currently has no forecast at all.

## 🟡🔑 2026-11-30 - the import has a shape; the start date still does not

The 30 November call answered one half of this item and left the other half
exactly where it was.

**🟢 The import.** Fabrizio Paganelli's request of 25 November turns out to be a
**repeat of the order migration**, run so that tickets for already-held events are
created as a side effect - not a fresh data load. ROMI put it to the client in
writing at **17:03:12Z** and asked for the windows in which it may run. Tracked
from here as [OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md).
⚠ The request's own wording, channel and recipient are **still** in no reachable
source - what exists now is ROMI's reading of it, agreed on a call with the client
present and unchallenged.

**🔴 The start date.** Angelo Pastorelli asked for it on the call - _"definiamo una
nuova data adesso di start delle attivita... definiamolo insieme, Elena"_ - and
**the call ended without one**. ROMI's own sequence now puts it after the
migration, and the migration waits on dates the client has not supplied. So the
start date is **blocked behind a client action**, which is a different and worse
position than being merely undecided.

**🟢 Adoption is unblocked in principle.** Daniela Morgese: _"dobbiamo cominciare a
usare lo strumento"_, and the two residual scenarios were declared non-blocking.
🔴 **But nothing in this sweep shows anyone actually using it** - and the one
production fact that did surface is a defect
([OI-390](OI-390%20Migrated%20assets%20for%20past%20editions%20are%20left%20Disponibile%20in%20production.md)).

**⚠ Why adoption stalled is still unexplained.** No source on 30 November states a
reason. The call proceeded as though the 16 November go-live had simply not started
yet, and nobody asked.

**🟢 One inference is now better supported.** The client discussed sending the
January Academy's tickets _"di nuovo con Zoho"_
([OI-391](OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md)),
which means they expect Zoho to be usable in January - **two months past the 31
October contract expiry**. ⚠ Still an inference: no source states an extension.

🔴 **Still owed:** the start date; the import's scope in writing - replace or
supplement the 13 November load, how existing records reconcile; the migration
windows; and any explanation of the non-adoption.

## 🔴 2026-12-01 - day one of the fifteen produced nothing, and the start date is still absent

**The 30 November call dated the agreed work at 15 days, _"entro il 10 di
gennaio"_, with work starting _"1-2 dicembre"_. 1 December is the first of those
days, and it left no trace at all.** Swept from watermark 2026-11-30T22:00Z:
**0 commits** on any branch, **0 pull requests**, **0 Pienissimo files touched in
Drive**, **0 messages** in `#tproj-pienissimo`, and **no inbound client mail** — an
**eleventh** day. ⚠ Absence of evidence in these sources is not proof that no work
was done; it is the absence of any record of it, on a project whose own estimate
starts counting today.

🔴 **The new start date still does not exist**, a fourth day since the call that was
convened to produce it, and the client has **not replied to the recap mail** that
asked for corrections and for the migration windows
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).
Elena Spini's own next step — _"dopo il 30/11, fissare con il cliente perimetro e
nuova data di avvio"_ — is unactioned in every source read.


## 🔑 2026-12-02 - the first evidence of *why*, and it is not reluctance

**The question this item has carried since 27 November — why the client never
adopted the platform — got its first piece of evidence, and it did not come from
the client. It came from ROMI's own project manager failing to do the task
herself.**

On [the 2 December internal call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md),
Elena Spini spent roughly 40 minutes of a 56-minute call trying to create one test
edition in production, with the technical lead on the line, and the platform
refused her three times
([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)).
Mid-failure:

> **"Perché non lo potevo fare da sola? Cioè, come potevo fare sta roba da
> sola?"**

🔑 And the call opened on the same point — the client has asked ROMI to do the
configuration **for** them:

> _Elena Spini:_ _"**ci hanno chiesto di fare eh noi la campagna, l'edizione, la
> mappatura**, bla bla bla bla"_

⚠ **This is evidence, not an explanation.** It establishes that a core
configuration task is hard enough to defeat an experienced internal user, and that
the client has stopped attempting it. It does **not** establish that difficulty is
why they went on working in Zoho — nobody has asked them, and the earlier
candidates (training never delivered, the two residual scenarios, the stalled
migration) are untouched by this. 🔴 **Nobody has asked the client why, a sixth
day.**

## 🟢 Mid-January is confirmed by the client side

The first client-side acceptance of a date since the PEC, reported by Elena Spini
in the last six minutes of the call:

> _"mi ha scritto **Angelo**, ha parlato con **Daniela** Aurel. Abbiamo l'ok per
> fare quello che abbiamo detto, quindi scadenziario, bla bla bla, per **metà
> gennaio**, idealmente."_ · _"Sì, è **confermato anche da Daniela**, gli va bene
> averlo per metà di gennaio."_

⚠ Second-hand, and it **loosens** the 30 November _"entro il 10 di gennaio"_ →
[OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md),
[OI-389](OI-389%20The%20credit%20note%20object%20is%20agreed%20and%20unbuilt.md).

## 🟡 The start date now has a route, and it is still not a date

ROMI's sequence is unchanged — migration, then go-live — but the migration finally
has a proposed window (**data ready 8 December, freeze 9-10, live from the 11th**)
and the client has asked for a meeting about it on 3 December
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).

🔴 **The new start date itself still does not exist**, a **fifth** day after the
call convened to produce it. Elena Spini's own next step — _"dopo il 30/11, fissare
con il cliente perimetro e nuova data di avvio"_ — is still unactioned: the
perimeter was not discussed on 2 December and the proposal that exists is about the
migration, not about when the client starts working in Salesforce.

## 🔴 The second day of the fifteen also left almost no trace

Swept from watermark 2026-12-01T22:00Z: **0 commits** on any branch, **0 pull
requests**, **0 messages** in `#tproj-pienissimo`, **no inbound client mail** — a
**twelfth** day — and no reply to the 30/11 recap mail. ⚠ What the day *did*
produce is this call, one production test edition and a migration proposal. None of
it is development work on the fifteen days, and 🔴 **development has still not
started**: Aurel Mrruku asked twice on the call whether he could begin
(_"Io devo posso iniziare con gli sviluppi?"_) and was deferred both times.

⚠ **Unrecorded client traffic.** Elena Spini, DM 16:38:20: _"e mi ha appena
chiamato **Elisa** con un altro dei loro casi"_; Aurel Mrruku: _"digli di no"_.
**The content of that case is in no source** — it arrived by telephone. A client
that is not using the platform is still raising cases through channels that leave
no record.

🔴 **Still owed:** the start date; the import's scope in writing; **an answer from
the client on why they never adopted it**; and the perimeter conversation Elena
Spini set herself.

## 🟢🔑 2026-12-04 - the start date exists: Monday 14 December

**After five days in which "the new start date does not exist" was the standing
finding of every sweep, it exists, it is in writing, and the client has it.**

From Elena Spini's mail to Pienissimo, **4 December 09:02:41Z**
(`[ROMI-PIENISSIMO] - Pianificazione migrazione e next step`):

> _"**Lunedì 14/12: obiettivo go-live, tutti operativi su Salesforce.**"_

with a stated fallback of **Tuesday 15/12** and, the day before,
_"nel pomeriggio vi diciamo se i tutor possono lavorare su Salesforce da lunedì"_.

🟢 **The ask this note has carried since 25 November is therefore answered in both
halves**: the new import has a date (10-11 December) and the new start date is 14
December. The sequence Elena Spini described after the 30 November call — migrate,
then adopt, then the scadenziario release — is now calendared end to end.

🔴 **What has not changed is the reason this note exists.** Nothing in this window
records anyone asking the client **why** they never used the platform. That is now
a **seventh** day. The evidence has only accumulated:

- **The client confirmed a campaign record type on 3 December** rather than ROMI
  specifying it — Elena Spini, 4/12 09:18:21: _"ieri hanno confermato il rt per le
  campaign 'Marketing' **perchè le usano per farci le cose loro**"_
  ([OI-395](OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)).
- 🔴 **Their marketing team has no Salesforce user at all**, discovered on 3
  December, three days before adoption
  ([OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)).
  ⚠ **An organisation whose marketing staff have never had a login cannot have
  declined to adopt the platform; they could not reach it.** This is the most
  concrete explanation the record has yet produced, and it is still an inference —
  nobody has asked them.
- 🔴 **The training that was to precede adoption left no trace on 3 or 4 December**
  ([OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).

⚠ **So adoption is scheduled for 14 December with the training unevidenced, the
marketing users created only on the 4th, and the first end-to-end lifecycle run
still unobserved** ([the lifecycle risk](../risks/Risk%20-%20the%20ticket%20lifecycle%20has%20never%20run%20end%20to%20end.md)).

🔴 **Still owed:** the scope statement for the re-migration, open since 25
November; the client's written acceptance of 14 December; and the question nobody
has put to them.

## 🟡 2026-12-07 - the start date holds, the silence does not break, and nobody has asked why

🟢 **The start date survived the week.** Elena Spini's weekly status, **7/12 12:00
CET**, repeats it unchanged and unqualified: _"Obiettivo go-live lunedì 14/12, piano
B martedì 15"_, _"go-live per gli utenti lunedì 14/12/2026 … da confermare l'11/12
dopo l'import"_, and names the tutor verdict for the afternoon of the 11th. So the
request this item records — a new import and a new start date — is **answered on
both counts and still standing four working days out.**

🔴 **The silence is the unanswered half.** Seventeen days with no inbound client
mail of any kind. The 4 December migration mail explicitly invited corrections and
has one message in its thread; the 7 December training recap is likewise unanswered.
🔴 **So the client has not accepted 10-11-14 December in writing** — the dates were
set in a meeting with Fabrizio Paganelli and Elisa Migliano on 3 December
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md))
and confirmed by ROMI to the client, which is not the same as the client confirming
them to ROMI.

🔴 **Why the client never adopted the platform is still unasked — a tenth day.** The
strongest answer on the record remains an access one: their marketing people had no
user at all until 4 December
([OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)),
and the definitive production user list has never been written
([OI-356](OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md)).
⚠ **Nobody has put the question to Pienissimo**, and the 14 December plan assumes an
adoption failure whose cause is undiagnosed.

🟢 **Two things did move in the client's direction this week** and are worth
recording against this item's pattern of ROMI deciding on the client's behalf: the
campaign record type was referred to the client and answered by them
([OI-395](OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)),
and the marketing training was actually delivered and documented
([OI-378](OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md)).

🟡 ROMI's remaining estimate rose to **20 days** on the same day
([OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)).

## 🟡 2026-12-09 - the client turned up and worked, and still has not written

**The best adoption signal this item has recorded, and it is a meeting rather than a
message.** The 9 December call ran 68 minutes with **Fabrizio Paganelli and Rebecca
Marmo** on the client side — the project lead and the administrative lead — working
through ticket data, invoicing configuration and access, with screen shares and live
changes. 🟢 **Rebecca Marmo pushed back on operational burden** (_"la cosa che mi
preoccupa … è questa parte della firma"_), 🟢 **Fabrizio Paganelli raised a security
concern unprompted** ([OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)),
and 🟢 **he brought ROMI a statutory change ROMI did not know about**
([OI-404](OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)).
🔑 **That is a client engaged with the system, not one avoiding it.**

🔴 **And still no inbound client mail — a nineteenth day.** Neither the 4/12 migration
plan (which asked for corrections) nor the 7/12 recap has a reply, and the 9/12
procedure mail went out unanswered. 🟢 The dates are no longer only ROMI's assertion —
Fabrizio Paganelli said _"se riusciamo lunedì 14 siamo live, sennò martedì 15"_ on the
recording ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)) —
but 🔴 **nothing is in writing from them**, and the export due on 10 December is being
chased **by telephone**.

🔴 **Why they never adopted is still unasked — a twelfth day**, with the client in the
room for 68 minutes and the question never put.

🟢 **The scope boundary held.** Asked whether to start building the new omaggio flow,
Elena Spini drew it back to the two agreed items: _"ci hanno già detto che le cose che
servivano solo scadenziario + note di credito, il resto sarà fase 2"_
([OI-405](OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)).
🟡 ROMI also offered the client places on its own Cloud training courses, which
Fabrizio Paganelli and Rebecca Marmo had not received — _"È un regalo che fa Romi"_.

## 2026-12-10 - 🟢 the silence broke, in volume

**Four inbound client mails in one morning** — `Anagrafica ACCOUNT` (08:21:25Z),
`Anagrafica ARTICOLI` (08:23:57Z), `Anagrafica REFERENTI` (08:36:07Z) and
`LISTA LOCALI AGGIORNATA` (08:56:32Z, from Elisa Migliano) — then `Impor ORDINI`
(10:30:06Z), a correction, and **five answered questions in writing at 16:29:00Z**.

🟢 **This ends nineteen days with no inbound client mail**, and it is substantive:
the client confirmed agent changes, authorised a production deletion, ruled on 457
registry entries and resolved three verification points
([OI-407](OI-407%20The%2010%20December%20account%20and%20order%20load%20ran%20in%20production.md),
[OI-409](OI-409%20The%20client%20authorised%20deleting%20the%20twenty%20production%20test%20companies.md),
[OI-410](OI-410%20The%20457%20companies%20without%20a%20VAT%20number%20will%20not%20be%20imported.md)).
🟢 Fabrizio Paganelli also **telephoned Aurel Mrruku** to hold the order load back
while he ran a bonifica, and offered the phone again — _"Se non è chiaro chiamami
pure"_.

🔑 **And the client's marketing team is pressing to use the system.** Sabatino
Rinaldi escalated mid-afternoon that they cannot see how a form becomes a Lead and
_"lo vuole vedere ora"_ →
[OI-414](OI-414%20The%20form%20to%20Lead%20and%20Opportunity%20behaviour%20is%20undemonstrated%20before%20a%20client%20demo.md).
Elena Spini, DM 10:41:22 CET: _"stanno iniziando ad arrivare i primi dati per la
migrazione"_.

⚠ **This is engagement with the migration, not adoption of the platform.** The
question this item carries — why the client never used what was delivered — has still
never been asked of them, a **thirteenth** day.

## 🟢 2026-12-11 - answered: the tutors start on Monday

**The new start date this item asked for exists and is in writing to the client.**
Elena Spini, 11 December 17:18:35Z: _"tutta la migrazione e stata conclusa … **da
lunedi 14/12 i tutor potranno utilizzare la piattaforma**"_, with no fallback date
attached →
[OI-417](OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md).

🟢 **And the import this item asked for is done**: 48 new companies and 177 orders on
10/12, their invoices and scadenziario linked on 11/12, 18,582 past-edition tickets
closed, 22 unpaid orders moved to 2027.

🟡 **Engagement, measured over the two days:** four inbound client mails on 10/12 and
seven more messages on the orders thread on 11/12, with five written answers; a client
session with **six** Pienissimo attendees; and a new requirement raised in writing the
same afternoon
([OI-418](OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)).
🔑 **A client that asks for a second dispatch funnel is a client intending to use the
platform**, which is what this item has been waiting for since 27 November.

🔴 **What is still not answered is the question this item actually opened with: why
they never adopted it.** Nobody has asked, a fourteenth day. ⚠ **Adoption is still
prospective** — not one tutor has worked in Salesforce as of this sweep, and the
reasons given in November (no data, no training that landed) were addressed only this
week.

**Status moves to `in-progress`:** the blockers this item named are cleared and the
outcome it tracks has not happened yet.
