---
id: OI-467
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Mastracci, Elisa Migliano
org: both
raised: 2026-12-23
updated: 2026-12-25
depends_on: [OI-456]
blocks: []
severity: medium
uncertain: the client report reached ROMI through Elena Spini relaying "Elisa dice", so the original wording, time and channel of the client's own report are not in this record. "Elisa" is read as Elisa Migliano, the Pienissimo administration mailbox, on the strength of the same signature in the Blu srl thread - the Slack message gives only the first name. Whether the mail Elena Spini said she would write was actually sent on 23 December is not established; this account sent no Pienissimo mail all day and her own mailbox is not readable from here. That the client declined a dedicated product for the Academy omaggio is her account of an earlier decision and no source in this record minutes it. Whether completing one invitation stops the duplicate for the other order follows from the analysis, not from an observed case
source: Slack C0C38JJ9D1T 2026-12-23 11:14:36 CET, Slack C0C38JJ9D1T 2026-12-23 12:04:26 CET, Slack C0C38JJ9D1T 2026-12-23 13:15:36-13:16:27 CET
---

# OI-467 - Academy 2027 referenti with two orders receive duplicate ticket messages

**Referenti on the Academy 2027 campaign are getting two identical ticket-confirmation
emails and two WhatsApp messages. The flow is doing exactly what it was built to do: it
sends per event invitation, and a company with two orders on one edition has two
invitations. ROMI investigated it in fifty minutes and found no defect. Nobody has told
the client.**

## The report

Elena Spini to Fabrizio Mastracci, ROMI marketing group, **23 December 11:14:36 CET**:

> _"Elisa dice che stanno arrivando **mail e whatsApp doppi**"_

She supplied a production `MessagingSession` link at 11:31:22 and confirmed at 11:31:43
that the duplicate mail had gone out too — _"+ a mandato la mail"_ — after Fabrizio
Mastracci asked for a phone number on a reported case.

## 🟢 The analysis, fifty minutes later

Fabrizio Mastracci, **12:04:26 CET**, on the flow `Invio Richiesta conferma biglietto`:

- **The flow works on event invitations, not contacts.** _"Il sistema crea un invito per
  ogni ordine sulla stessa edizione: se un'azienda ha due ordini per Academy 2027, ha due
  inviti distinti, ognuno con i propri biglietti da generare e il proprio link."_
- **Both invitations satisfy the entry conditions**, so each sent its own email and its own
  WhatsApp. _"Il testo dei due messaggi e lo stesso. I pulsanti 'Genera i biglietti' e
  'Non partecipero' portano invece ciascuno all'invito del proprio ordine: **non sono due
  copie dello stesso messaggio**."_
- **It stops by itself once tickets are assigned** on one of the orders: that invitation
  goes to `Completed` and leaves the sequence.
- **Verifications made:** 🟢 _"Nel flow e attiva **solo la versione 58**"_ and no other flow
  sends the same messages; no invitation received the same step twice.
- **Numbers for 23/12:** **70 WhatsApp messages to 64 numbers**; the **six** numbers that
  received two are referenti with two open orders in the campaign.
- **Scope:** **fifteen** referenti hold more than one invitation on Academy 2027, listed in
  the public report `Contatti con piu inviti Academy 2027`, grouped by referente with the
  company, order and invitation state.
- **Verdict:** _"Non si tratta di un errore del flow, che ha funzionato secondo le regole
  impostate."_

🔑 **This closes [OI-456](OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)
as a side effect** — version 58, the one left in draft on 17 December for the client to
activate, is active in production and is the only active version.

## 🔴 Why it is still an item

1. **The client is receiving duplicates and has not been answered.** Elena Spini,
   13:16:27: _"dopo preparo una mail e capisco come dirgli sta roba….."_ 🔴 **No such mail
   is in this record at the end of the day.**
2. 🔑 **The cause is a product-data decision, not the flow.** Elena Spini, 13:15:36 and
   13:16:11: _"qua il tema e che loro non hanno voluto creare un prodotto dedicato per sti
   … omaggio"_ … _"chi riceve le mail doppie sono quelli che hanno sto … **Academy
   omaggio**. Non hanno voluto fare un prodotto dedicato, hanno voluto fare di testa loro"_.
   ⚠ **That decision is nowhere in this record as a minuted decision**, and nothing says
   the client was warned of this consequence when they took it.
3. **No remedy was chosen.** Not one of: merge the invitations per referente per edition,
   create the dedicated omaggio product, suppress the second message, or accept it and
   explain it. The thread ends on _"non so che dire"_.
4. ⚠ **The Academy 2027 edition is 19 January** and the campaign is sending now, so the
   duplicates continue every send until something changes.

## What is owed

- **The mail to the client** — owner Elena Spini, said on 23/12, no date.
- **A decision between fixing the data and fixing the flow**, with whoever owns the
  product catalogue.
- ⚠ **Whether any referente generated tickets twice** — the analysis says the buttons point
  at different orders, so two sets of real tickets on two real orders is the intended
  outcome, not a duplicate. **Not verified against the org by this sweep.**

## 🔴 2026-12-25 - two days silent, and nothing has been sent

Swept 24 and 25 December. **No mail**, in or out, on either day: this account sent nothing
at all on 24/12 and nothing on 25/12, and the marketing group has been silent since
13:16:27 CET on 23 December. **No remedy was chosen, no owner was named and the client has
still not been told.**

- 🔴 **The mail Elena Spini said she would write does not exist** two days on. ⚠ Her own
  mailbox is not readable from here, so this is absence of evidence in this account, not
  proof she wrote nothing.
- 🔴 **25 days to the 19 January Academy edition** and the campaign keeps sending.
- 🟢 Nothing new was reported — no second complaint from the administration mailbox.

## Related

- [OI-456 The definitive ticket confirmation flow version is left in draft for the client to activate](OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)
- [OI-449 Ticket sending failed in production and the WhatsApp messages do not arrive](OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md)
- [OI-465 The inbound WhatsApp configuration exists only in production](OI-465%20The%20inbound%20WhatsApp%20configuration%20exists%20only%20in%20production.md)
