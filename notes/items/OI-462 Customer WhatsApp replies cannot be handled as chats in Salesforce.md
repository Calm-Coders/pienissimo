---
id: OI-462
type: open-item
status: resolved
owner: Davide Bocchieri
with: Elena Spini
org: ROMI
raised: 2026-12-21
updated: 2026-12-22
depends_on: [OI-271]
blocked_by: [OI-465]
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

---

## 🟢🔑 2026-12-22 - built in one afternoon, by someone else, directly in production

**Resolved the day after it was raised, and not by either of the people arguing about it.**

Elena Spini took the question out of this group DM and into `#team-romi-tech` at **21/12
18:45:59 CET**. **Davide Bocchieri** answered at **22/12 08:46:27**:

> _"Si, con **Digital Engagement** puoi vedere le risposte dei clienti e anche rispondere
> direttamente da SF"_

🔑 **The licence dispute recorded above is settled, and the answer is that the capability
was there all along.** Fabrizio Mastracci's _"sembrerebbero mancare le licenze"_ was wrong;
Elena Spini's reading of the licence page was right. The org carries **Messaging Unlimited**
— four licences, per Davide Bocchieri, ⚠ unverified.

By **13:05 CET** the channel was configured: Omni-Channel and Messaging on, two presence
statuses, the `Operatori WhatsApp` permission set assigned to Tech Romi and Marketing
Pienissimo, the `WhatsApp Assistenza` and `WhatsApp Fallback` queues, the
`WhatsApp - Instradamento` flow bound to the number, and the Service Console prepared. The
full account, and the operating procedure he wrote for the client, are in
[OI-465](OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md).

### What this settles, and what it leaves

1. 🟢 **The inbound channel exists.** Customers' replies land in a queue and can be answered
   from the Service Console, which is exactly what was asked for.
2. 🔑 **"Uno sviluppo a parte che non era previsto all'inizio" was wrong.** It took one
   person one afternoon and no development at all — it was configuration. ⚠ **The routing
   to _"una nuova fase"_ recorded above was therefore a misjudgement**, and the client was
   never told either version.
3. 🔴 **It is untested.** _"Manca ancora il test con un messaggio reale."_
4. 🔴 **It is production-only and at risk from the next deploy** →
   [OI-465](OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md),
   which is why this item is resolved and that one is open.
5. 🔴 **The client still has not been told anything** — not that it was out of scope, not
   that it now works, and not how to use it.
6. 🔑 **Elena Spini's 08:53:41 line is the finding under the finding**: _"considera che **lo
   stanno gia usando**, ma poracci non capiscono dove vedere le risposte"_. The client had
   been sending WhatsApp messages and receiving replies they could not see, for an
   undetermined period.

⚠ **The report is still the only history.** An export of it,
`Risposte WhatsApp clienti-2026-12-22-16-34-32.xlsx`, was created in Drive at 15:39:34Z and
modified at 16:49:47Z. 🔒 Not opened; it carries customer message content.

## Related

- [OI-271 WhatsApp cannot be connected to Salesforce](OI-271%20WhatsApp%20cannot%20be%20connected%20to%20Salesforce.md)
- [OI-382 WhatsApp is blocked because Meta blocked the client number](OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md)
- [OI-465 The inbound WhatsApp configuration exists only in production](OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md)
- [Davide Bocchieri - Salesforce specialist ROMI](../people/Davide%20Bocchieri%20-%20Salesforce%20specialist%20ROMI.md)
- [The marketing group DM is a project source](../The%20marketing%20group%20DM%20is%20a%20project%20source.md)
