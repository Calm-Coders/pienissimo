---
id: OI-394
type: open-item
status: resolved
owner: Aurel Mrruku
with: Aurel Mrruku, Elena Spini
org: ROMI
raised: 2026-12-02
updated: 2026-12-09
depends_on: [OI-393]
blocks: []
severity: high
uncertain: the instruction is a two-message Slack DM in Albanian, with no stated verification step and no confirmation that Anita Aga understood it as a production change. Which edition the product must go back onto is not certain either - Aurel Mrruku said "lo devo aggiungere sul 2027" on the call and "Pienissimo Live 2027" in the DM, but also said on the call "mettere il prodotto nel pianissimo live" and "rifare in quella che abbiamo cancellato", and the mapping that was deleted was the one on the current live edition, not the 2027 one
source: Slack D0BKK1D5GF9 2026-12-02 12:49:35-12:50:05 CET
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Slack D0BKK1D5GF9 2026-12-07 09:16:17-18:54:58 CET; Slack D0B5QHS2T7H 2026-12-09 14:15:16-14:26:01 CET
---

# OI-394 - The product removed from the live edition mapping must be restored

✅ **Resolved 2026-12-09 14:22 CET, the day before the load, by Aurel Mrruku and not
by the person it was assigned to.** See
[the resolution](#-2026-12-09---done-by-the-wrong-person-on-the-last-available-day)
at the foot of this note. The rest is the finding as it stood.

**To build the test edition for the 3 December client demo, an active product was
unmapped from a live edition in Pienissimo Production. The restore is one Slack
message to a developer who is now mostly on another project, it is due on the day
of the demo, and nothing records a verification step.**

## What was changed, and why

[The 2 December internal call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md)
could not create a test edition because the product it needed was already mapped
to an edition active on the same dates
([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)).
Aurel Mrruku deleted the existing edition-mapping row **in production** and mapped
the product to Elena Spini's test edition instead:

> _"lo tolgo dalla mappatura edizione e poi lo riaggiungo. Ci ricordiamo del
> prodotto dei prodotti praticamente"_
>
> _"quando abbiamo finito il test **lo devo aggiungere sul 2027**"_
>
> _Elena Spini:_ _"quindi adesso tu praticamente elimini la riga della mappatura
> edizione con quel prodotto"_ — _Aurel Mrruku:_ _"e facciamo la mappatura sulla
> tua edizione e usiamo quel prodotto"_

Elena Spini and Aurel Mrruku both took a note of the product so it could be put
back — she by screenshot, he by writing it into the meeting chat
(_"salvatela da qualche parte questo"_).

## 🔑 The instruction, and its owner

Slack DM `D0BKK1D5GF9`, Aurel Mrruku to **Anita Aga**:

| Time (CET) | Message |
| --- | --- |
| **12:49:35** | the product code |
| **12:50:05** | _"per tu shtuar **Pienissimo Live 2027** neser"_ — "to add to Pienissimo Live 2027 **tomorrow**" |

⚠ **The product code is deliberately not recorded here.**

🔑 **This is the first Pienissimo work assigned to Anita Aga since she moved to
another project on 1 December** ([OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md)).
She was working with Aurel Mrruku on Pienissimo-adjacent order checks the same
morning, and he sent her a VFL1 Jira link at 15:29 the same afternoon.

## 🔴 Why it matters

1. **It is a production data change left half-done.** Until it is restored, a live
   product sits mapped to a throwaway test edition, and the edition it belongs to
   has a gap in its mapping.
2. **The overlap rule cuts both ways.** Re-adding the product will itself be
   refused for as long as the test edition's date range still covers it
   ([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)) —
   so the test edition has to be retired or re-dated **first**. ⚠ **Nobody said
   this on the call or in the DM**, and the order of operations is not recorded
   anywhere.
3. **The demo has to happen first.** The restore cannot run before the 3 December
   10:30-11:30 session completes, which leaves the same afternoon.
4. ⚠ **Aurel Mrruku is unavailable 10:30-11:30 on 3 December** and away from 15
   December, so a restore that slips a week has no obvious second owner.

## 🔴 What is owed

- **The restore itself**, and **which edition** the product goes back onto —
  ⚠ the call and the DM point at two different editions (see `uncertain:`).
- **A confirmation from Anita Aga** that it was done, with the mapping verified in
  the org afterwards. 🔴 Nothing in the instruction asks for one.
- **The test edition's disposal** — retired, re-dated or left in production as a
  permanent artefact. Not decided.
- ⚠ **Whether the test order, opportunity and asset created on 3 December are
  cleaned up too.** The call planned to create them in production and never
  discussed removing them.

## 🔴 2026-12-03/04 - still unconfirmed, two days after it was due

**_"neser"_ was 3 December. Nothing confirms the restore happened.**

Anita Aga's DM carried **four messages** in this window — 4 December 09:21:59,
09:22:30, 11:03:09 and 11:19:19 CET — and **none of them is about Pienissimo**. Two
concern another project's branch; one is _"Mgjes besoj se nuk jam te grupi qe me ke
bere tag dje se nuk me ka ardh mesazhi"_ — she had **not received a group tag sent
to her on 3 December**, which is a plausible delivery failure on an instruction
given in chat, though it does not say the tag was this one.

🔴 **No acknowledgement of the restore exists in any source read**: not in her DM,
not in `#tproj-pienissimo` (0 messages), not in the marketing group DM, not in mail.
⚠ **This is absence of a confirmation, not proof it did not run** — the sweep does
not open the org.

🟢 **Her only recorded Pienissimo output in the window is unrelated**: commit
`ece9a3e` and [PR #133](https://github.com/Calm-Coders/pienissimo/pull/133), the
Campaign `Marketing` record type, 4/12 17:04Z
([OI-395](OI-395%20The%20marketing%20campaign%20record%20type%20for%20the%20training%20send%20is%20undecided.md)).

### 🔴 Why the deadline has hardened

The migration window moved and shortened
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)):
the client's full export arrives **10 December**, the load runs **11 December**, and
go-live is **14 December**. That load resolves each order's edition from **product +
date** — the exact rule that refused the mapping three times on 2 December
([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)).

🔴 **So an unmapped live product is now a defect inside a dated production load**,
and the trap recorded on 2 December still stands and is still unacknowledged by
anyone: **the re-add will be refused while the test edition's dates still cover the
product**, so the test edition has to be retired or re-dated first. ⚠ **Nobody has
said that to Anita Aga**, and no verification step was ever asked of her.

## 🔴 2026-12-07 - a fifth day unconfirmed, three days before the load

**Anita Aga's DM carried eleven messages on 7 December and none of them is about
Pienissimo.** The exchange (09:16:17-18:54:58 CET) is entirely VFL1 and Vision
work: whether an account integration is active (_"te dyja jane inactive"_), Jira
task VF1-62 and an Opportunity field on another project. Aurel Mrruku closed with
_"ok e diskutojm te merkuren"_ — **about that project, not this one.**

🔴 **So the instruction of 2 December is five days old, unacknowledged and
unverified**, and the window has effectively closed on it:

- the client's **full export arrives 10/12**, the **load runs 10-11/12**, and it
  **resolves editions by product and date**
  ([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md));
- 8 December is a public holiday and 9 December is taken by the client's own close
  and the 11:00 ticket meeting, so **the only working time left is 9 December**;
- the overlap rule will refuse the re-add while the production test edition is
  still live in those dates
  ([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)) —
  so this is a **two-step** fix and only one step was ever instructed.

⚠ **This remains absence of a confirmation, not proof the restore did not happen.**
Nothing in the repository, the channel, the marketing DM or ROMI's own weekly status
mentions it — and Elena Spini's 7/12 next-step list does not carry it either, so it
is not being tracked anywhere outside this note.

🔴 It is also now one of **three** unresolved production-data facts standing in
front of the same load: this, the test edition, and the 3 December test records
([OI-403](OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md)).

## 🟢 2026-12-09 - done, by the wrong person, on the last available day

**It was restored, and Anita Aga never touched it.** The ROMI DM `D0B5QHS2T7H`:

| Time (CET) | |
| --- | --- |
| **14:15:16** | _Elena Spini:_ _"il record di mappatura edizione è ora ok?"_ |
| **14:16:17** | _Aurel Mrruku:_ _"adesso ci sto olavorando"_ |
| **14:17:29** | _Elena Spini:_ _"fammi sapere quando è ok"_ |
| **14:22:34** | _Aurel Mrruku:_ _"**fatto**"_ |
| **14:26:01** | _Aurel Mrruku:_ a link to the restored `Mappatura_Edizione__c` record |

🟢 **This is the verification step the instruction never asked for**, supplied by
the requester: Elena Spini chased it, Aurel Mrruku did the work and posted the
record as evidence. ⚠ **The record reference is deliberately not copied here.**

🔑 **The seven-day chase ends with the instruction having failed, not the fix.** The
2 December DM to Anita Aga was never acknowledged in any source read across five
sweeps; what closed the item was Elena Spini asking a direct question on the last
working day before the export. 🟢 Worth keeping as a pattern note: a production
change handed over in a one-line chat message in a second language, with no
verification asked for, was not done — and the same change took six minutes once
someone asked for it by name.

### ⚠ What is still not established

- **Which edition the product went back onto.** The `uncertain:` field above records
  that the call and the DM named two different editions; the resolution message says
  only _"fatto"_ and links one record. 🔴 **The ambiguity is unresolved, and the load
  on 10-11/12 resolves editions by product and date.**
- **The two-step trap.** Nobody ever said the re-add would be refused while the test
  edition's dates still covered the product
  ([OI-393](OI-393%20Edition%20mapping%20rejects%20a%20product%20already%20on%20an%20active%20edition%20in%20the%20same%20dates.md)).
  It evidently did not block — ⚠ which implies the test edition was retired, re-dated
  or never overlapped, and **none of those is stated**.
- **The test edition's disposal.** Still open, and now partly owned: Elena Spini's
  own next step from the 9/12 call is _"cancellare il record di test identificato
  tramite l'ID annotato sull'edizione test"_ → see
  [OI-403](OI-403%20The%203%20December%20production%20test%20records%20have%20no%20cleanup%20owner%20before%20the%20load.md).
- ⚠ **The org was not opened by this sweep**, so this rests on Aurel Mrruku's word
  plus a record link, which is the strongest evidence this procedure can obtain.
