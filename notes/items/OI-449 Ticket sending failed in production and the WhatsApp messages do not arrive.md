---
id: OI-449
type: open-item
status: open
owner: Fabrizio Mastracci
with: Elena Spini, Rebecca Marmo
org: both
raised: 2026-12-17
updated: 2026-12-18
depends_on: [OI-426, OI-382, OI-450, OI-225]
blocks: [OI-391, OI-400]
severity: high
uncertain: everything here is from one ROMI internal group DM; no client mail reports it and no org inspection was made. Whether the WhatsApp failure and the contacts-not-entering-the-flow failure are one fault or two is not established. The sends did recover at 14:31-14:46 CET - see the 18/12 correction - but on whose numbers, and whether any client recipient was among them, is not stated. The note title records the reported state of 14:22 and is superseded by its own correction; it is kept because the id and the links are cited across the record
source: Slack C0C38JJ9D1T 2026-12-17 11:50:30-14:46:30 CET
---

# OI-449 - Ticket sending failed in production and the WhatsApp messages do not arrive

**The client tried to send tickets on the fourth working day and nothing went out. Three
hours of ROMI's internal channel went into it, two separate causes were found, one was
fixed and the other was declared not fixable by the person who found it.**

## The report

Elena Spini relayed it to the ROMI marketing group at **11:50:30 CET**, prefixing it
`@channel` with _"mi fanno impazzire i nostri amici"_:

> **Elisa** (Pienissimo administration): _"**Abbiamo una grossa urgenza**, abbiamo
> provato a fare dei test per **l'invio biglietti ma non partono**. Eventualmente
> possiamo fare una call con Fabrizio alle 12?"_

## What was found

1. **12:06:22** — Fabrizio Mastracci: _"**Non e entrato nulla nel flow**, stanno
   sbagliando il giro per l'assegnazione"_. 🔑 **The contacts never entered the flow**,
   and his first reading is that the client is using the wrong assignment route.
2. **12:26:42** — the second cause: _"Mi dicono: **'Ma i nostri contatti non hanno tutti
   +39'**"_ → [OI-450](OI-450%20The%20migrated%20contacts%20carry%20no%20international%20dialling%20prefix.md).
3. **12:51:44** — the division of what can be fixed: _"**Io posso permettere che i
   contatti entrino nel flow, sui prefissi non posso fare niente**"_.
4. **14:16:14** — 🟢 the WhatsApp leg was unblocked: _"ho sbloccato i WhatsApp nel flow
   **'Invio Richiesta conferma biglietto'** e ho fatto i test sul mio numero: i WhatsApp
   della richiesta e quello del biglietto sono arrivati correttamente"_ →
   [OI-456](OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md).
5. 🔴 **14:19-14:22 — it still did not work for the client.** Elena Spini: _"comunque dice
   che **non arrivano i WhatsApp**"_ … _"perche loro dicono che **la mail arriva**"_ …
   _"**le mail vanno** … **ma whatsapp no**"_ … _"quindi e qualcosa di whatsapp che solo
   te hai fatto"_.
6. **14:23:22** — Fabrizio Mastracci pressed for a retest: _"non hanno fatto piu test da
   prima di pranzo, DI LORO DI RIPROVARE"_.
7. 🟢 **14:31:22** — the retest came back: **_"email+whatspp arrivano"_**.
8. **14:34:46** — Fabrizio Mastracci: _"**Se il test e ok fai attivare la V 58**"_
   ([OI-456](OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)).
9. 🟢 **14:40:06** _"siamo al flusso 2 ora"_ → **14:46:30 _"arrivato tutto"_**, the channel's
   last word on it.

🔑 **So the sends recovered the same afternoon, twenty-four minutes after the failure was
last restated.**

## Why it is an item

1. 🔴 **Ticket dispatch is the core of the delivered system.** It is the mechanism behind
   [OI-225](OI-225%20The%20ticket%20dispatch%20flow%20sends%20to%20a%20null%20recipient%20and%20fails%20the%20asset%20write.md)
   and the thing the January Academy send depends on
   ([OI-391](OI-391%20The%20January%20Academy%20tickets%20have%20no%20dispatch%20decision.md),
   [OI-400](OI-400%20About%20fifty%20tickets%20paid%20for%20a%20skipped%20edition%20have%20no%20handling.md)).
2. 🔴 **It is the client's own word: _"grossa urgenza"_** — the second urgency of the week
   after the blocked Lead save
   ([OI-442](OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)).
3. 🟢 **It was fixed inside one working day** — 11:50 to 14:46 CET, failure to
   _"arrivato tutto"_ — which is the fastest remedy in this record this month.
4. ⚠ **WhatsApp was reported unblocked on 11 December**
   ([OI-426](OI-426%20The%20WhatsApp%20template%20was%20sent%20to%20Meta%20on%2010%20December.md))
   and is failing for the client six days later. Whether the eleven templates are approved
   is still unanswered and Matteo Distaso still owns that answer.
5. 🔴 **None of this reached a ROMI-to-client record.** The exchange is entirely internal;
   the client was handled by phone and in a 14:30 meeting nobody minuted.

## What is owed

- **Confirmation to the client, in writing**, that the sends work. The recovery is recorded
  only in a ROMI internal DM; nothing went to Pienissimo.
- **Why WhatsApp failed for two and a half hours** — it recovered without anyone saying
  what fixed it, so the same fault can return unexplained.
- **Whether any client recipient was in the 14:31 retest**, or only ROMI numbers.
- **The correct assignment route**, since _"stanno sbagliando il giro"_ was diagnosed and
  never explained to them in writing.

## 2026-12-18 - correction: the day did not end with WhatsApp failing

🔑 **This note's headline fact was wrong, and the evidence was in the same channel.** The
17 December sweep read the marketing group DM to **14:23:22 CET** and recorded _"at the end
of the day email arrives and WhatsApp does not"_. The channel continues past that point and
ends five messages later:

| Time (CET) | Who | Message |
| --- | --- | --- |
| 14:31:11 | Elena Spini | _"perche esce spam mo?"_ |
| **14:31:22** | Elena Spini | 🟢 **_"email+whatspp arrivano"_** |
| 14:34:29 | Fabrizio Mastracci | _"Non lo so, dipende dalla loro casella di posta non possiamo fare niente noi"_ |
| **14:34:46** | Fabrizio Mastracci | _"**Se il test e ok fai attivare la V 58**"_ |
| 14:40:06 | Elena Spini | _"siamo al flusso 2 ora"_ |
| **14:46:30** | Elena Spini | 🟢 **_"arrivato tutto"_** |

🟢 **So both channels were delivering by 14:31 and everything had arrived by 14:46**, and
the channel has been silent on it since — no regression reported on 18 December.

🔴 **Two things survive the correction.** The _"esce spam"_ remark at 14:31:11 is the only
mention of deliverability in this record and nobody followed it up; and
[the missing dialling prefixes](OI-450%20The%20migrated%20contacts%20carry%20no%20international%20dialling%20prefix.md)
were **never addressed** — the sends recovered around them, which means the prefix defect
is now invisible rather than fixed, and it is still unowned.

⚠ **Method note.** The 17/12 run stopped at a message that read like a closing line. Nothing
marked the channel as continuing, and the five messages that reverse the finding are the
newest in it. 🔑 **The earlier record is superseded on this point; both dates are cited
above.**
