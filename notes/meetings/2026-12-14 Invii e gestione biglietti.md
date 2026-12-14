---
id: meeting-2026-12-14-invii-e-gestione-biglietti
type: meeting
status: resolved
owner: Elena Spini
with: Fabrizio Mastracci, Fabrizio Paganelli, Rebecca Marmo
org: both
raised: 2026-12-14
updated: 2026-12-14
depends_on: [OI-418, OI-429, OI-430, OI-400, OI-405, OI-426, OI-397, OI-424, OI-417, OI-428, OI-386]
blocks: []
source: meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md
also_source: Drive 1kPv5Oqey0X43oBeBCxcmQg2BYG73U1e3XoMUGg2BahE (Google Meet transcript, owner Elena Spini, shared 2026-12-14 10:53:14Z); Gmail 1a265fc8150fa063 (invitation moved to 14/12, 2026-12-11 16:42:56Z)
---

# 2026-12-14 Invii e gestione biglietti

**The meeting the client called to get a second ticket-dispatch funnel, held on go-live
morning without the only developer. It ended with the client withdrawing the request —
_"facciamo un invio unico. Amen."_ — in exchange for one new field, one template change
and a promise to revisit in Fase 2. It also produced the first confirmation that
Pienissimo have actually started using the platform.**

| | |
| --- | --- |
| Invitation | `[ROMI-PIENISSIMO] - Invii e gestione biglietti`, first booked 11/12 **16:27:41Z** for Tue 15 Dec 10:00; **moved at 16:42:56Z** to Mon 14 Dec 11:00-12:00 CET, _"Scusate devo anticipare il meeting a lunedi"_. The ODG is the [OI-418](../items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md) mail verbatim |
| Actual | **11:01 CET**, ran **00:46:05** — inside its hour |
| 🟢 Record | **Google Meet transcript only**, Drive `1kPv5Oqey0X43oBeBCxcmQg2BYG73U1e3XoMUGg2BahE`, owner Elena Spini, shared **10:53:14Z**, ~31 KB. ⚠ **No Gemini notes and no recording** — a third consecutive session with transcript only |
| Attendees | ROMI — **Elena Spini, Fabrizio Mastracci**. Pienissimo — **Rebecca Marmo, Fabrizio Paganelli** (joined ~00:05, _"scusate il ritardo"_) |
| 🔴 Invited, absent | **Aurel Mrruku**, who declined that morning → [OI-428](../items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md). **`amministrazione`** — Elisa Migliano was not in the office, per Rebecca Marmo at 00:01 |
| Preserved | [meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md](../../meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md), ends on a proper sign-off |

> ⚠ **Attribution caveat.** Turns interleave heavily and several of Fabrizio
> Paganelli's and Rebecca Marmo's sentences are split across both labels — in places the
> transcript renders the same sentence twice under both names. Attribution below is
> reconstructed from content. The participant list carries a `Presentazione di Elena
> Spini` entry, which is her screen share, not a sixth person.

---

## 1. 🟢 The differentiated-send request was withdrawn, not granted

**This is the ruling the 11 December record asked for and nobody would give.**

Elena Spini pushed back on the urgency rather than the merit, **00:34**:

> _"c'è veramente così tanta urgenza a **neanche un mese da questo invio**? … per questa
> volta gli date il biglietto, più che darglielo in più … la comunicazione la sistemiamo
> la prossima volta"_

and offered to carry it to the originator herself: _"parliamo anche con Daniela, glielo
spiego io … **lo gestiamo, ma non ora**"_. She named the cost plainly — _"più che dargli
il biglietto in più, distruggere il flusso marketing per semplicemente dirgli vedi che
non puoi più saltare"_ — and observed that the client itself had said the mails go
unread.

Rebecca Marmo accepted, **00:36**:

> _"devo dire che **Elena hai ragione**, nel senso che lasciamo per l'Academy **facciamo
> un invio unico. Amen.** E poi dopo sistemeremo la cosa … **sistemo la cosa per i
> prossimi eventi**."_

🟢 **So [OI-418](../items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)
is deferred by the requester's own agreement** — a single send for the ~50 Academy
tickets now, the differentiated funnel revisited for the next events. ⚠ It was **not**
ruled in or out of Fase 1 in contract terms, and Rebecca Marmo immediately attached a
deadline to the revisit: _"io ho già **febbraio** un altro invio da programmare per i
primi di febbraio"_ (**00:44**).

🔴 **Fabrizio Mastracci's objection was never answered.** He argued twice (**00:15**,
**00:19**) that an automated second send means the asset and campaign have to be
re-pointed to a new year — _"tutte queste informazioni che stiamo vedendo poi devono
essere **puntate un nuovo anno**"_ — and asked whether marketing wanted a list to
campaign by hand or a real automation: _"**mi cambia tutto**"_. The meeting moved on
without choosing.

## 2. 🔑 What ROMI gave instead: a flag and a template change

→ [OI-429](../items/OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md),
[OI-430](../items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md)

- 🔑 **A boolean on the ticket** marking a holder who skipped an edition — _"lato nostro
  sarà semplicemente vi aggiungiamo un flag true e poi voi fate tutte le regole che
  volete"_ (**00:22**). ⚠ Four candidate names were spoken and none chosen; when the
  flag is raised was deferred; a second skip has no representation.
- 🔑 **`data inizio evento` and `data fine evento`** in the ticket mail, replacing the
  single `data evento` that resolves to day one and makes customers think a three-day
  event lasts one (**00:40-00:42**). Fabrizio Mastracci modifies the first template,
  Rebecca Marmo propagates it to the other ten.

🔑 **The ticket is reissued, never edited.** Elena Spini corrected the client's wording
at **00:16** — _"non dite biglietto vecchio perché **il biglietto è sempre nuovo**"_ —
and the holder goes through the ordinary quote → order → payment → ticket chain with the
flag set.

## 3. 🔴 The client confirmed they can edit assets, and with which users

Rebecca Marmo, **00:03**, answering which user she had tested with:

> _"si può fare **sia con marketing che con amministrazione**"_

Elena Spini's answer is the clearest statement of
[OI-397](../items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)
in this record (**00:03**, **00:06**):

> _"marketing in realtà **non dovrebbe poter fare queste modifiche** perché abbiamo detto
> che gli davamo i permessi giusti nell'attesa momentaneamente, dato che **non sono
> arrivate i requisiti** per limitare la possibilità di fare modifiche strane, cose per
> le quali **Fabrizio era super scettico** nel dare l'utenza d'amministratore anche a
> loro."_

> _"attualmente l'hanno come admin … tu in qualsiasi punto del CRM puoi fare quello che
> vuoi, quindi spostare a non utilizzato, annullato, **cambiare l'edizione** … ma di
> certo **non generi il biglietto** e soprattutto sporchi il dato."_

🔑 **And the cost of editing, stated for the first time** (**00:07**): _"facciamo finta
Academy, sia andato all'Academy 2026 e poi è passato all'Academy 2027. **Se tu mi
modifichi un record esistente perdi lo storico.**"_ → extends
[OI-424](../items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md).

## 4. 🔴 The omaggio workaround was reconfirmed and scheduled

→ [the risk](../risks/Risk%20-%20the%20omaggio%20workaround%20puts%20ROMI%20and%20client%20staff%20on%20the%20customer%20quote.md),
[OI-400](../items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md),
[OI-405](../items/OI-405%20There%20is%20no%20zero%20value%20omaggio%20ticket%20path%20and%20the%20client%20got%20a%20manual%20procedure.md)

Elena Spini restated the DocuSign bypass in full (**00:10-00:12**) — substitute an
internal contact as primary so the envelope goes to the employee, sign it, then remove
the contact — and assigned the volume: _"dato che sono 50, **ve li dividete una decina di
ordini a testa**"_. Rebecca Marmo is executing _"oggi e domani"_ (**00:43**).

🟢 **It is explicitly a stopgap**: _"il trucchetto per ora"_, with a Fase 2 flow offered.

## 5. 🔑 An omaggio product and campaign design emerged, unresolved

The second half of the call is the first substantive design discussion of the omaggio
path. Positions, none of them closed:

| Proposal | Who | Objection |
| --- | --- | --- |
| Duplicate the send flow with a segment | Rebecca Marmo, 00:13 | Contacts land in two campaigns and get two mails (00:25) |
| Campaign `Academy 2027 omaggio` with product `Academy omaggio` | Elena Spini, 00:26 | `Academy omaggio` is already sold in ordinary quotes alongside a paid ticket — Fabrizio Paganelli: _"possono mettere due omaggi, un omaggio, uno a pagamento"_ (00:28) |
| A dedicated product, e.g. `Academy edizione passata omaggio` | Elena Spini, 00:29 | Associating it to the same campaign still sends to everyone, _"a meno che non mettiamo un filtro a monte"_ (00:30) |
| A separate campaign `Academy 27 Recall` | Rebecca Marmo, 00:32 | — |

Elena Spini closed on **both**, **00:32**: _"**Bisogna fare entrambe per estrema
sicurezza, sia campagna che prodotto.** C'è niente da fare"_, with the new product
hidden from everyone but `amministrazione`. 🔴 Rebecca Marmo's objection to that is on
the record and unanswered: _"se gli mettiamo davanti in grassetto non usare, **lo
usano**"_ — and Elena Spini agreed she would not bet on it.

⚠ **Nothing here was written down as a decision, given an owner or dated.**

## 6. 🔴 The WhatsApp templates are eleven, and nobody knows if Meta approved them

→ [OI-426](../items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md),
[OI-133](../items/OI-133%20The%20WhatsApp%20templates%20are%20missing%20from%20the%20marketing%20material.md)

Elena Spini, **00:35**: _"non so neanche se sono stati approvati i template"_. Fabrizio
Mastracci: _"**non è in carico a noi questa attività. Serve Matteo** per questa
risposta."_ Rebecca Marmo corrected the count: _"il primo in realtà **dovrebbero essere
11 template**"_, and undertook to ask Matteo Distaso herself.

🔴 **So the record's "a template was sent to Meta on 10 December" is one of eleven, the
approval state is unknown to both ROMI people on the call, and the send is due within
the month.**

## 7. 🔑 Elena Spini stated what closes Fase 1

**00:38**, unprompted, answering where the check-in and infopoint themes sit:

> _"il nostro obiettivo adesso è lavorare su **scadenziario e nota di credito**. Questi,
> detti da Daniela, sono **i punti che mancavano per chiudere la fase uno**."_

🔑 **That is a definition of done for Fase 1 from the project manager**, and it matches
what is in flight: the scadenziario reverse flow merged in PR #134 and the credit-note
objects sitting unreviewed in PR #136 →
[OI-425](../items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md),
[OI-386](../items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md).

**Named as Fase 2 in the same breath**: the infopoint / check-in theme, _"multiedizione,
multiingresso"_, and the differentiated-send flow of §1. ⚠ Elena Spini: _"ce n'erano
diversi, però poi non so se effettivamente li volete includere tutti"_ — the Fase 2
perimeter is being revised internally **today** (`Pienissimo_Offerta_Fase_2_V_4.1.pptx`
modified 14:14:35Z) and then taken to Daniela Morgese with Angelo Pastorelli.

## 8. 🟢 The client has started using the platform

**00:44**, the exchange that answers a question this record has asked for fifteen days:

> Elena Spini: _"E oggi quindi **state usando Salesforce**, tutto confermato?"_
> Rebecca Marmo: _"la domanda è pericolosa, non ti rispondo neanche sì **per
> scaramanzia**, però sì, **hanno iniziato a utilizzarlo**."_
> Elena Spini: _"**Mi devo aspettare un'altra PEC?**"_

🟢 **First confirmation of actual adoption in this record** →
[OI-417](../items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md).
⚠ It is second-hand — Rebecca Marmo is marketing, reporting on the commercial office,
and she went to help them immediately after the call. 🔴 **Five hours later the first
client bug report arrived** →
[OI-427](../items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md).

🔴 **And the cover is one person.** Rebecca Marmo asked who to call; Elena Spini named
herself, because the technical lead is unavailable →
[OI-428](../items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).

## What this meeting did not do

- ⚠ **Did not answer point 2 of the ODG** — what editing `Campagna` and `Stato` together
  actually triggers. It was argued down as bad practice (§3), which is not the same as
  an answer about triggers.
- ⚠ **Did not map the client's state words** (`EDIZIONE SALTATA`, `PARTECIPATO`, `NON
  PARTECIPATO`) onto [the ticket lifecycle](../flows/The%20ticket%20lifecycle.md).
- ⚠ **Did not produce the list of the ~50 Academy customers** — a seventh run.
- ⚠ **Did not mention the go-live, the tutors, the form chain or the open production
  errors at all.**
