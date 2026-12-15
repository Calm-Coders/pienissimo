---
id: OI-433
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli
org: both
raised: 2026-12-15
updated: 2026-12-15
depends_on: [OI-417]
blocks: []
severity: medium
uncertain: whether the five-day automatic transition and the two-day reminder task are actually built in production was not established - the repository holds no Flow metadata at all, so source cannot answer it, and no org inspection was made by this sweep. The register does not carry a Quote state machine, so the quoted BBP text is the only specification of it this project holds. Whether the client accepted the answer is unknown; no further reply had arrived when this sweep ran
source: Gmail 1a27999bbed84206 2026-12-15 12:07:23Z
also_source: Gmail 1a27a1ca303ae63e 2026-12-15 14:30:14Z (the answer, quoting the BBP)
---

# OI-433 - The quote validity state machine was restated to the client from the BBP

**The client asked whether it is correct that a quote sent for acceptance stays in "In
Trattativa" instead of moving to "In Attesa Accettazione". ROMI answered that it is, and
quoted the Business Blueprint. The answer is the fullest written statement of the quote
validity rules this project holds — and nothing in the repository can confirm that any
of it is built.**

## The question

Fabrizio Paganelli to Elena Spini and Aurel Mrruku, **15 December 12:07:23Z**, subject
`Stato Preventivi`, copying `amministrazione@pienissimo.com`:

> _"Quando il tutor invia il preventivo per accettazione: l'opportunita collegata va in
> stato **'In trattativa (prev.inviato)'**; il preventivo rimane in stato **'In
> Trattativa'** e **non va in stato 'In Attesa Accettazione'**. E corretto?"_

🟢 **It is an observation from real use**, on the second working day — the tutors are
sending quotes and watching the states.

## The answer

Elena Spini, **15 December 14:30:14Z**: _"e il flusso richiesto, riprendo quanto
specificato sul documento di BBP"_, then the BBP text verbatim:

| Rule, as stated to the client | |
| --- | --- |
| **Validity** | The Quote has **5 days** of validity by default |
| **Counted from** | the moment the **Opportunity** passes into _"In Trattativa"_ — ⚠ **not** from the moment the quote is sent |
| **Changing the deadline** | **deliberately left to the tutor as a manual/procedural matter**, so that making it freely configurable does not empty the five-day rule of meaning |
| **On expiry** | after 5 days with no answer the quote **moves automatically** to _"In Attesa di Accettazione"_ |
| **Reminder** | an **automatic task notifies the tutor 2 days after the quote is sent** if it is not yet accepted, **with a reminder email to the customer** |

🔑 **So the state the client expected on send is the state the design uses for
expiry.** _"In Attesa di Accettazione"_ does not mean _waiting for the customer_; it
means _the five days ran out_. That is counter-intuitive enough that the client asked,
and it is now answered in writing.

## 🔴 What the project cannot check

1. 🔴 **The repository holds no Flow metadata** — there is no `force-app/main/default/flows`
   directory at all. The five-day transition and the two-day reminder task are flows or
   scheduled actions, so **source cannot show whether either exists.**
2. 🔴 **`In Attesa di Accettazione` appears nowhere in `force-app/`.** The string the
   client is asking about is not in the build this repository holds.
3. 🔴 **The requirement register does not carry a Quote state machine.** The register has
   stood at **v1.6** while twenty-six items accumulated in front of it; the quoted BBP
   paragraph is now the only specification of quote validity the project has, and it
   lives in a mail. ⚠ **`AGENTS.md` forbids restructuring the register from a note**, so
   this is reported, not written there.
4. ⚠ **The BBP note already records a gap in the same state table** —
   [the Business Blueprint note](../The%20Business%20Blueprint%20delivered%20to%20the%20client.md)
   observes that the state list runs Bozza / In Trattativa / In Attesa di Accettazione /
   Accettato / Rifiutato while the acceptance flow ends at **`Firmato`**, which shipped
   on 29 September and is absent from the table. **The document ROMI just quoted to the
   client as authoritative is known to be incomplete.**

## What is owed

- **Verification in the org** that the five-day transition fires and that the two-day
  tutor task and customer reminder email exist — ten minutes with the org, impossible
  from source.
- **The Quote state machine in the register**, where it belongs, including `Firmato`.
- ⚠ **A check that the BBP paragraph quoted to the client still matches the build**,
  since the document predates `Firmato`.
