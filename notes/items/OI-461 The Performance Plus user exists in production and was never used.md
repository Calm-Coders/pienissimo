---
id: OI-461
type: open-item
status: open
owner: Fabrizio Paganelli
with: Elena Spini, Aurel Mrruku
org: both
raised: 2026-12-21
updated: 2026-12-21
depends_on: [OI-356]
blocks: []
severity: medium
uncertain: the user's exact name and username were not read out - Elena Spini said only "spaz plus, guarda, c'e gia" while screen-sharing production, and this record does not carry the username. Which licence, profile or permission sets it holds was not checked in the room. "Le ragazze" who would use it are unnamed. No date was set for Fabrizio Paganelli's mail
source: meetings/2026-12-21-richieste-tutor-fabrizio-transcript.it.md 01:28:02-01:30:58
---

# OI-461 - The Performance Plus user exists in production and was never used

**The Performance Plus department needs a shared Salesforce login to enter PL renewal
orders. One was provisioned in production and has never been logged into. It needs email
verification, a password reset and configuring, and Fabrizio Paganelli must first find
out which of his staff will use it.**

## What was established, live in production

Fabrizio Paganelli asked at 01:28:02 whether the department had an account:

> _"noi abbiamo il reparto Performance Plus, loro l'account ce l'hanno gia? … abbiamo un
> account, un'utenza di salesf generica per il reparto … devono inserire degli ordini di
> rinnovo dalla PL."_

Elena Spini's first answer was that it was not on the list the client supplied
(_"non penso se non era nelle liste di utenze che ci avete dato … in realta questo non era
nella lista"_). She then opened **Setup → Users in production** and found it (01:29:20):

> _"questa e produzione … Ce n'e una libera … Consiglio spaz plus, guarda, **c'e gia**."_

Fabrizio Paganelli: _"quella li e pero e da configurare, non e configurato."_ Aurel Mrruku
checked the row and confirmed the state: _"Vedi che c'e verifile la? **Non e mai
entrato.**"_ - the user still shows as unverified, so the sequence is **verify before
password reset** (Aurel Mrruku, 01:29:20: _"fai verify prima di fare password"_).

Fabrizio Paganelli closed it as his own action (01:30:58):

> _"dopo magari vi scrivo perche adesso le ragazze che dovranno avere l'accesso a questa
> utenza non so se sono presenti o se sono in ferie. Prima mi informo e poi dopo magari
> vi mando una mail."_

Elena Spini confirmed a second spare licence remains: _"avete ancora un'utenza, diciamo,
Jolly … oltre a quella ne abbiamo ancora una"_.

## Why it matters

- 🟢 **This is the cheapest open request in the batch** - the licence exists and is paid
  for; what is missing is a verification click, a password and a profile check.
- 🔴 **It is blocked on the client, not on ROMI**, and it is blocked on a holiday
  question: whether the Performance Plus staff are on leave. ROMI is off **24, 30 and 31
  December** (Elena Spini, 01:30:58).
- ⚠ **The client's user list was wrong.** Fabrizio Paganelli believed twelve users were
  provisioned and that this one was among them; Elena Spini's first reading of the list
  said it was not, and production says it is. That the user list and production disagree
  is the standing finding of
  [OI-356](OI-356%20The%20definitive%20list%20of%20production%20users%20is%20still%20incomplete.md).
- Entering PL renewal orders through a **shared departmental login** means the
  `Iniziativa cliente` flag and any per-user dashboard filter
  ([OI-437](OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md),
  [OI-462](OI-462%20Customer%20WhatsApp%20replies%20cannot%20be%20handled%20as%20chats%20in%20Salesforce.md))
  cannot attribute those orders to a person. Nobody raised this in the room.

## Related

- [OI-363 The marketing and Performance Plus profiles do not exist](OI-363%20The%20marketing%20and%20Performance%20Plus%20profiles%20do%20not%20exist.md)
- [OI-280 Performance Plus contract generation must be bypassed for migrated orders](OI-280%20Performance%20Plus%20contract%20generation%20must%20be%20bypassed%20for%20migrated%20orders.md)
