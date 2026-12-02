---
id: OI-394
type: open-item
status: open
owner: Anita Aga
with: Aurel Mrruku, Elena Spini
org: ROMI
raised: 2026-12-02
updated: 2026-12-02
depends_on: [OI-393]
blocks: []
severity: high
uncertain: the instruction is a two-message Slack DM in Albanian, with no stated verification step and no confirmation that Anita Aga understood it as a production change. Which edition the product must go back onto is not certain either - Aurel Mrruku said "lo devo aggiungere sul 2027" on the call and "Pienissimo Live 2027" in the DM, but also said on the call "mettere il prodotto nel pianissimo live" and "rifare in quella che abbiamo cancellato", and the mapping that was deleted was the one on the current live edition, not the 2027 one
source: Slack D0BKK1D5GF9 2026-12-02 12:49:35-12:50:05 CET
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md
---

# OI-394 - The product removed from the live edition mapping must be restored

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
