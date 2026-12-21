---
id: OI-462
type: open-item
status: open
owner: Fabrizio Mastracci
with: Elena Spini
org: ROMI
raised: 2026-12-21
updated: 2026-12-21
depends_on: [OI-271]
blocks: []
severity: medium
uncertain: whether the org actually lacks the licence is not settled - Fabrizio Mastracci says "dalla piattaforma sembrerebbero mancare le licenze" and twice that he is not an expert, and Elena Spini reads the licence page as showing Agentforce Contact Center Digital present. Neither checked with Salesforce. Who asked for chat-format handling is not named; it reaches this record only through Elena Spini relaying it. The report's own content is unverified beyond Elena Spini calling it unreadable
source: Slack C0C38JJ9D1T 2026-12-21 13:08:38-17:04:23 CET
---

# OI-462 - Customer WhatsApp replies cannot be handled as chats in Salesforce

**Customers are replying to the WhatsApp ticket messages and there is nowhere in
Salesforce to read or answer them as a conversation. What exists is a report of raw
message rows with HTML in it. ROMI's own marketing lead says a chat view was never in
scope, that the licences look absent, and that he cannot build it before the holidays.**

## The exchange

The marketing group DM, `C0C38JJ9D1T`, 21 December. Fabrizio Mastracci at 13:08:38 CET:

> _"ciao Elena per le risposte al whatsapp ho fatto un report su salesforce si chiama
> **risposte whatsapp clienti** e lo trovi nei report pubblici … se invece vogliono
> gestirle in formato chat sarebbe **uno sviluppo a parte che non era previsto
> all'inizio** e dalla piattaforma **sembrerebbero mancare le licenze** che servono, in
> alternativa si potrebbe mettere una risposta automatica a chi scrive. in ogni caso lo
> vedrei in una nuova fase che **a ridosso delle feste non riuscirei a farlo**"_

Elena Spini pushed on the licence question through the afternoon (16:21:18-16:52:48):

> _"ma questa licenza non serve ad avere una vista dove si possono vedere i messaggi ??
> >> **Agentforce Contact Center Digital - Enterprise Edition**"_
>
> _"**Agentforce Contact Center Digital - Enterprise Edition** (il nuovo nome di
> _Digital Engagement_): include il canale nativo WhatsApp e la gestione delle chat in
> entrata dentro Salesforce."_
>
> _"siamo sicuri che e stato configurato tutto?"_ … _"per questo mi sembra che ci stia
> mancando un pezzo…."_

Fabrizio Mastracci's answers, in order: _"Con la loro licenza non penso possano"_,
_"Si tratta di una cosa legata alla service credo, nn sono esperto"_, _"Prova a chiedere,
anche sentire cosa gli e stato venduto farebbe comodo in tal senso"_, _"Eh piu di questo
non posso fare"_, and finally _"Non sono esperto di questa soluzione, non saprei
indicarti"_ (17:04:23). Elena Spini also attached a licence screenshot at 16:21:18
(`image.png`, `F0CU3F1UJ6T`). 🔒 Not opened; nothing from it is recorded.

## The state of the workaround

Elena Spini on the report, 16:23:35: _"perche da quel report non si capisce un po nulla di
fondo"_. Fabrizio Mastracci's suggestion was a formula field to strip the HTML
(16:48:15). So the only channel for inbound WhatsApp today is a public report whose own
author's manager cannot read it.

## Why it matters

- 🔴 **It ends in an unanswered question about what the client bought.** Two ROMI people
  disagree about whether the org has the licence for inbound WhatsApp, neither is an
  expert, and the suggested next step is to ask the client what Salesforce sold them.
  Nobody did.
- 🔑 **It is the second half of a channel that was only ever built one-way.** The sends
  were the whole of the WhatsApp work
  ([OI-449](OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md),
  [OI-426](OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md));
  that customers would answer them was not designed for, which
  [OI-195](OI-195%20WhatsApp%20sends%20imply%20a%20mobile%20community%20that%20was%20never%20designed.md)
  anticipated in a different form.
- ⚠ **It is being routed to "una nuova fase" by ROMI, not by agreement.** The client has
  not been told that replying to customers is out of scope, and there is no Fase 2 line
  item for it - [the Fase 2 offer](../The%20Fase%202%20offer.md) does not contain it.
- 🟢 An auto-reply to anyone who writes in was offered as a stopgap. Nobody decided on it.

## Related

- [OI-271 WhatsApp cannot be connected to Salesforce](OI-271%20WhatsApp%20cannot%20be%20connected%20to%20Salesforce.md)
- [OI-382 WhatsApp is blocked because Meta blocked the client number](OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md)
- [The marketing group DM is a project source](../The%20marketing%20group%20DM%20is%20a%20project%20source.md)
