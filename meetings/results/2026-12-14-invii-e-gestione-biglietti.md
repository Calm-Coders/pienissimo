# [ROMI-PIENISSIMO] - Invii e gestione biglietti — 2026-12-14

**Sources:** [meetings/2026-12-14-invii-e-gestione-biglietti-transcript.it.md](../2026-12-14-invii-e-gestione-biglietti-transcript.it.md) (original Italian transcript, 00:46:05, ~31 KB, read in full) · Google Meet transcript document, Drive `1kPv5Oqey0X43oBeBCxcmQg2BYG73U1e3XoMUGg2BahE`, owner Elena Spini, shared 2026-12-14 10:53:14Z · the invitation chain, Gmail `1a265ee8ca5efde4` (Tue 15 Dec) and `1a265fc8150fa063` (moved to Mon 14 Dec) · the request that set the agenda, Gmail `1a265f577f13bfe9` · the ROMI-internal DM, Slack `D0B5QHS2T7H` 09:11–09:35 CET

**Attendees:** ROMI — Elena Spini, Fabrizio Mastracci. Pienissimo — Rebecca Marmo, Fabrizio Paganelli (joined ~00:05). 🔴 **Aurel Mrruku declined that morning and did not attend.** ⚠ **Elisa Migliano was not in the office.** ⚠ **No Gemini notes document and no recording exist** — only the transcript, a third consecutive session.

> **⚠ Attribution caveat.** Turns interleave heavily; in several places the transcript renders the same sentence twice, once under Rebecca Marmo and once under Fabrizio Paganelli. Attribution is reconstructed from content. The `Presentazione di Elena Spini` participant entry is her screen share, not a person.

> **Context:** held at 11:01 on **the first working day of the platform**, brought forward from Tuesday 15 December at the client's request. It was called to get a second ticket-dispatch funnel for holders who skipped an edition. The go-live, the tutors and the open production errors were not mentioned at any point.

---

## The headline

🟢 **The client withdrew its own request.** Elena Spini argued the timing rather than the merit — a month before the send, against a marketing flow already built — and Rebecca Marmo agreed: _"lasciamo per l'Academy **facciamo un invio unico. Amen.** E poi dopo sistemeremo la cosa."_ **That is the ruling the record had been asking for since 11 December.**

🔑 **ROMI conceded two things in exchange**: a boolean on the ticket marking a skipped edition, and start/end event dates in the ticket mail.

🔴 **And three things were confirmed that nobody booked the meeting for.** The marketing user can edit asset status, edition **and** campaign, because it holds admin. The WhatsApp ticket templates are **eleven**, not one, and nobody on the call knew whether Meta had approved any of them. And the DocuSign-bypass workaround for the ~50 Academy tickets was reconfirmed and scheduled for execution **this week**.

🟢 **One line answers a fifteen-day-old question**: the client has started using Salesforce.

---

## Decisions

### 1. The differentiated send is deferred → [OI-418](../../notes/items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md)

A **single send** for the ~50 Academy tickets now; the parallel funnel revisited "for the next events".

> _Elena Spini (00:34):_ **"c'e veramente cosi tanta urgenza a neanche un mese da questo invio? … per questa volta gli date il biglietto, piu che darglielo in piu … la comunicazione la sistemiamo la prossima volta"**
>
> _Rebecca Marmo (00:36):_ **"devo dire che Elena hai ragione … facciamo un invio unico. Amen."**

⚠ **Deferred by agreement, not classified.** Nobody said Fase 1 or change request. Rebecca Marmo set the revisit deadline herself: a further send is already scheduled for **early February**.

### 2. A skipped-edition flag on the ticket → [OI-429](../../notes/items/OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md)

> _Elena Spini (00:22):_ **"lato nostro sara semplicemente vi aggiungiamo un flag true e poi voi fate tutte le regole che volete"**

The ticket is **reissued, never edited** — _"non dite biglietto vecchio perche **il biglietto e sempre nuovo**"_ — through the ordinary quote → order → payment → ticket chain, with the flag set. ⚠ Four candidate names were spoken and **none chosen**; when the flag is raised was deferred; a holder who skips twice has no representation.

### 3. Start and end event dates in the ticket mail → [OI-430](../../notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md)

The single `data evento` merge field resolves to day one, and customers reply asking about the other days. Fabrizio Mastracci modifies the first template; Rebecca Marmo propagates it to the other ten she has already built.

### 4. The omaggio workaround stands, and runs this week → [the risk](../../notes/risks/Risk%20-%20the%20omaggio%20workaround%20puts%20ROMI%20and%20client%20staff%20on%20the%20customer%20quote.md)

> _Elena Spini (00:10):_ **"dato che sono 50, ve li dividete una decina di ordini a testa"** · **"il trucco … quello dei contatti per evitare di andare verso DocuSign"**

Substitute an internal contact as the quote's primary so the envelope reaches the employee, sign, then remove the contact. Rebecca Marmo is executing _"oggi e domani"_. 🟢 Explicitly a stopgap, with a proper Fase 2 flow offered.

### 5. What closes Fase 1 → [OI-386](../../notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)

> _Elena Spini (00:38):_ **"il nostro obiettivo adesso e lavorare su scadenziario e nota di credito. Questi, detti da Daniela, sono i punti che mancavano per chiudere la fase uno."**

Named as **Fase 2** in the same breath: the infopoint / check-in theme, _"multiedizione, multiingresso"_, and the differentiated-send funnel. The Fase 2 perimeter is being revised internally the same day and then taken to Daniela Morgese with Angelo Pastorelli.

---

## Action Items

| # | Item | Owner | Due | State |
| --- | --- | --- | --- | --- |
| [OI-429](../../notes/items/OI-429%20A%20skipped%20edition%20flag%20on%20the%20ticket%20was%20agreed%20without%20a%20name%20or%20a%20trigger.md) | Name, build and trigger the skipped-edition flag | Elena Spini / ROMI | 🔴 none given | open |
| [OI-430](../../notes/items/OI-430%20The%20ticket%20mail%20needs%20an%20event%20end%20date%20as%20well%20as%20a%20start%20date.md) | Add `data inizio evento` / `data fine evento` to the first mail | Fabrizio Mastracci | this week, implied | in-progress |
| [OI-400](../../notes/items/OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md) | Create the ~50 Academy orders by hand, ten each | Rebecca Marmo, Pienissimo | **today and tomorrow** | open |
| [OI-426](../../notes/items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md) | Find out whether the 11 WhatsApp templates are approved | Rebecca Marmo → Matteo Distaso | before the send | open |
| [OI-418](../../notes/items/OI-418%20Marketing%20asked%20for%20differentiated%20ticket%20sends%20for%20the%20skipped%20academic%20year.md) | Explain the deferral to Daniela Morgese | Elena Spini | — | open |
| [OI-386](../../notes/items/OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md) | Settle the Fase 2 perimeter and come back to the client | Elena Spini | "in settimana" | open |

---

## Open Questions / Risks

1. 🔴 **The ODG's second question was never answered.** What editing `Campagna` and `Stato` together on an asset actually triggers was argued down as bad practice — _"se tu mi modifichi un record esistente **perdi lo storico**"_ — which is a reason, not an answer.
2. 🔴 **Fabrizio Mastracci's objection stands.** He argued twice that an automated second send means the asset and campaign must be re-pointed to a new year, and asked whether marketing wanted a hand-campaigned list or real automation: _"**mi cambia tutto**"_. Nobody chose.
3. 🔴 **The marketing user can edit assets** → [OI-397](../../notes/items/OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md), [OI-424](../../notes/items/OI-424%20Marketing%20hand%20edited%20an%20Academy%20asset%20edition%20with%20the%20administration%20user.md). _"si puo fare sia con marketing che con amministrazione"_ — the grant was conditional on scoping requirements that have never arrived, and the client's own product owner objected to it at the time.
4. 🔴 **Eleven WhatsApp templates, approval unknown** → [OI-426](../../notes/items/OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md). Neither ROMI person on the call could answer; the owner, Matteo Distaso, was not there.
5. ⚠ **The omaggio product design is unresolved.** Four proposals, all objected to; Elena Spini closed on doing **both** a duplicate product and a duplicate campaign _"per estrema sicurezza"_, with the product hidden from all but `amministrazione` — against Rebecca Marmo's objection: _"se gli mettiamo davanti in grassetto non usare, **lo usano**"_. Nothing was written down, owned or dated.
6. ⚠ **No state mapping.** `EDIZIONE SALTATA`, `PARTECIPATO`, `NON PARTECIPATO` still have no correspondence to [the ticket lifecycle](../../notes/flows/The%20ticket%20lifecycle.md).
7. 🔴 **The ~50 Academy list is owed a seventh time**, and the round starts this week against a population production can no longer identify.

---

## Notes

🟢 **Adoption, finally stated** (00:44) → [OI-417](../../notes/items/OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md):

> _Elena Spini:_ "E oggi quindi state usando Salesforce, tutto confermato?"
> _Rebecca Marmo:_ **"la domanda e pericolosa, non ti rispondo neanche si per scaramanzia, pero si, hanno iniziato a utilizzarlo."**
> _Elena Spini:_ **"Mi devo aspettare un'altra PEC?"**

🔴 **And the cover is one person** → [OI-428](../../notes/items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md). Rebecca Marmo asked who to call; Elena Spini named herself, because Aurel Mrruku was unavailable from that morning. 🔴 **Five hours after the call, the first client bug report arrived** — a named user who cannot create a calendar event → [OI-427](../../notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md).

⚠ **Cost note:** Elena Spini observed that the client pays per WhatsApp message — _"considerate che comunque li pagate pure i WhatsApp"_ — the first statement of this channel's cost in the record.
