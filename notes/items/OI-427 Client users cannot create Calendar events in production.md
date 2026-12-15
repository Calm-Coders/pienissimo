---
id: OI-427
type: open-item
status: open
owner: Aurel Mrruku
with: Elena Spini, Fabrizio Paganelli
org: both
raised: 2026-12-14
updated: 2026-12-15
depends_on: [OI-417, OI-356, OI-363]
blocks: [OI-417]
severity: high
uncertain: ROMI named the Agente profile as the cause on 15 December, which answers whether the other users are affected; the statement is ROMI's own and was not verified against the org by this sweep, and the specific permission within that profile is still not named. Which object the record is - standard Event, or a custom calendar record - is not stated in either the mail or the screenshot, and is inferred from the Salesforce calendar month view behind the dialog. The roles of the five copied recipients are not recorded anywhere in this project
source: Gmail 1a27549891f21473 2026-12-14 16:01:21Z, with PNG attachment
also_source: Gmail 1a278f0516c0278a 2026-12-15 09:02:10Z (ROMI names the Agente profile)
---

# OI-427 - Client users cannot create Calendar events in production

**On the first working day of the platform, a named client user was refused permission
to create a calendar event in production. Fabrizio Paganelli reported it to ROMI and
asked whether the other users are affected too. Nobody has answered: the only developer
who could is unavailable, and the mail is still unread five hours on.**

## The report

Fabrizio Paganelli to Elena Spini and Aurel Mrruku, **14 December 16:01:21Z**, subject
`Calendario Salesforce`, copying **Barbara, Valentina Veronesi, Sara D., Carmen T. and
Martina Pizzoni** at `pienissimo.com`:

> _"vi segnalo questo messaggio (utente **Valentina Veronesi**) quando si tenta di
> creare un nuovo evento nel calendario. **potete verificare, anche per gli altri
> utenti?**"_

The attached screenshot (`image.png`, 22,374 bytes) is a Salesforce new-event dialog
over a month view, carrying the platform's own refusal:

> _"Sembra che ci sia un problema. **Non si dispone dei privilegi necessari per creare
> questo record.** Contattare l'amministratore per ricevere assistenza."_

🔑 **That is an object-level or record-type create permission, not a validation rule
and not a flow.** The Save button is still offered, so the block is raised on save.

## 🔴 Why this is the sharpest item of the day

1. 🔴 **It is go-live day.** The platform was declared open to the tutors this
   morning → [OI-417](OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md).
   The first thing the client reports is a user who cannot do a basic thing.
2. 🔴 **The copied list is five client people this project has never recorded.** Four
   of the five appear nowhere in the notes; `carmen.t@pienissimo.com` is the first
   evidence that the _"Carmen Troiano"_ seen as a screen example on 15 October is a
   real Pienissimo mailbox, not a test record. ⚠ **If these are the tutors, the project
   has gone live without a user list** →
   [OI-356](OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md).
3. 🔴 **There is no one to answer it today.** Aurel Mrruku is unavailable from this
   morning → [OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).
   Elena Spini is the stated contact and is a project manager, not an administrator.
4. ⚠ **It is the permission class the project already knows it has not settled** —
   the marketing and Performance Plus profiles were never specified
   ([OI-363](OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md)),
   and the marketing user was given admin precisely because the requirements to scope
   it never arrived
   ([OI-397](OI-397%20The%20client%20marketing%20team%20had%20no%20Salesforce%20user%20and%20was%20given%20admin.md)).
   **One group of users has too much; this one has too little.**

## What is owed

- 🟢 ~~**Which profile is refusing the create**~~ — **answered 15 December, see below.**
- **Which permission within the Agente profile**, and whether the object is `Event` or
  a custom record type. Still not named.
- 🟢 ~~**Whether the other users are affected**~~ — **answered: all of them.**
- **A named person to answer client mail while the technical lead is away**, which is
  the same gap [OI-417](OI-417%20The%20platform%20goes%20live%20for%20the%20tutors%20on%2014%20December.md)
  already records and which has now been exercised on day one.
- **The identity and role of the five copied users**, and whether they are the tutors.

---

## 🟢 15 December: ROMI named the cause, and it is every user

Elena Spini to Fabrizio Paganelli, **15 December 09:02:10Z**, copying the same five
client mailboxes:

> _"si **e un problema del profilo Agente, quindi comune per tutti**. Vi aggiorno non
> appena avremo risolto."_

🟢 **The question the client actually asked is answered**: it is not one user, it is the
**Agente profile**, so every tutor on that profile is affected. 🔑 **That also confirms
the class of fault** read off the screenshot on 14 December — a profile-level create
permission, not a validation rule and not a flow.

⚠ **It is ROMI's own diagnosis, stated to the client, and was not verified against the
org by this sweep.** The specific permission is still not named, and neither is the
object.

🔴 **Not fixed.** _"Vi aggiorno non appena avremo risolto"_ carries **no date and no
named owner**, and the one developer is away until the evening of 16 December →
[OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).

⏱ **Seventeen hours from report to answer** — raised 14/12 16:01:21Z, answered 15/12
09:02:10Z, which is the first working hour after it was raised.

🔑 **A second refusal on the same population arrived the same morning** and is still
unanswered: the tutors cannot use list filters on the quotes list →
[OI-432](OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md).
⚠ **Plausibly the same profile**, unverified.
