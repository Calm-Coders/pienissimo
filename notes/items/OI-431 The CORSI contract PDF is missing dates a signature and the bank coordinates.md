---
id: OI-431
type: open-item
status: resolved
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-15
updated: 2026-12-21
depends_on: [OI-326, OI-336, OI-417]
blocks: [OI-417]
severity: high
uncertain: which generated document the three pages belong to is not stated beyond the subject `Contratto CORSI` and the attached signed test quote; whether the defects are in the PDF template, the signature block of the DocuSign envelope, or both, was not established and no org inspection was made by this sweep. The page numbers are the client's own and were not verified against a rendered document. No date was given for the corrected version. The PPLUS contract corrections were promised the same day and had not arrived when this sweep ran
source: Gmail 1a279d7646af5c0f 2026-12-15 13:14:45Z
also_source: Gmail 1a27a1949ac2e7ec 2026-12-15 14:26:34Z (ROMI accepts); Gmail 1a27a1dbce472cd3 2026-12-15 14:31:34Z (PPLUS corrections promised)
---

# OI-431 - The CORSI contract PDF is missing dates a signature and the bank coordinates

**The client ran a real signed-contract test on the second working day of the platform
and came back with three defects on three pages of the CORSI contract. ROMI accepted all
three in writing within ninety minutes and committed to a corrected version with no
date. A second set of corrections, for the PPLUS contract, was promised the same day and
has not arrived.**

## The report

Fabrizio Paganelli to Elena Spini and Aurel Mrruku, **15 December 13:14:45Z**, subject
`Contratto CORSI`, copying `amministrazione@pienissimo.com`:

> _"Vi segnalo alcuni punti sui contratti (pag.4, pag.8, pag.9 - **di cui avevamo gia
> parlato**) e di cui allego **un test che abbiamo fatto questa mattina**."_

| Page | Defect, in the client's words |
| --- | --- |
| **4** | _"Non e presente **la data**"_ |
| **8** | _"Anche qui non e presente la data e **manca una firma**"_ |
| **9** | _"Sotto la modalita di pagamento dovremmo aggiungere **le coordinate bancarie**"_ |

🔒 **The client supplied the bank and the account identifiers in the message body. They
are not copied into this repository** — what is recorded is that they were provided by
mail on 15 December and that the correct source for them is that message.

🟢 **The report carries evidence**: `Preventivo_00000056_-_firma_digitale.pdf`, a
digitally signed quote from a test run that morning. ⚠ **It was not opened by this
sweep** — it is a real customer-facing contract document and the defects are already
stated in the body.

## 🔑 Why this is not a cosmetic item

1. 🔑 **It is the signed contract, not a preview.** The attachment name says
   `firma digitale`, so the document that reached the client's test is the one that goes
   to a customer through DocuSign. A missing date on a signed contract is a defect in
   the artefact the business runs on.
2. 🔴 **_"di cui avevamo gia parlato"_** — the client says these points were raised
   before. ⚠ **Nothing in this record carries an earlier report of them**, so either it
   was spoken and not minuted, or it is a different conversation. Not resolved here.
3. ⚠ **A missing signature block is the same class of defect as
   [OI-336](OI-336%20The%20quote%20PDF%20allegato%20B%20has%20no%20signature%20field.md)**,
   which records a quote PDF annex with no signature field and a contract that went out
   with a third signature missing. **Whether page 8 is that same annex was not
   established.**
4. ⚠ **Two templates are in play** —
   [OI-326](OI-326%20A%20second%20PDF%20template%20is%20needed%20for%20corsi%20and%20for%20Plus.md)
   records that corsi and Plus need separate PDF templates. This report is the **corsi**
   one; the client said the **Plus** one has its own corrections coming.

## What ROMI answered

Elena Spini, **15 December 14:26:34Z**, to Fabrizio Paganelli:

> _"Prendiamo nota delle mancanze su pag. 4, 8 e 9 e **procediamo ad aggiornare il
> contratto** inserendo la data, la firma mancante e le coordinate bancarie che ci hai
> fornito. **Vi aggiorniamo appena la versione corretta e pronta.**"_

🟢 **All three accepted, unargued, in ninety minutes.** 🔴 **No date, no owner named, and
the one developer is away** →
[OI-428](OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md).

Fabrizio Paganelli, **14:31:34Z**:

> _"se riesco in giornata, vi mando anche **alcune correzioni sul contratto PPLUS**"_

🔴 **They had not arrived when this sweep ran** (21:30Z). A second document with unknown
defects is outstanding against the same unowned fix.

## What is owed

- **The corrected CORSI contract**, with a date on pages 4 and 8, the missing signature
  on page 8, and the bank coordinates under the payment method on page 9 — **taken from
  the client's mail, not from this note.**
- **A date for it**, which ROMI did not give.
- **The PPLUS corrections** the client promised for the same day.
- **Whether the three defects are template, envelope, or both**, which needs the org.

---

## 🟢 16 December: all three defects are fixed in source

Commit **`2b83aff`** (Anita Aga, 16/12 14:49:29+01:00, PR #137, merged 13:56:06Z) changes
`QuotePdfStandardContract.component` and `QuotePdf.page`. Each of the three reported
defects is addressed, in order:

| Page | Defect | Fix in `2b83aff` |
| --- | --- | --- |
| 4 | _"Non e presente la data"_ | 🟢 A required `documentDate` attribute was added to the component and `Falciano, li ____________________` is replaced by the rendered value; `QuotePdf.page` passes `documentDate="{!generatedDate}"` |
| 8 | No date | 🟢 The same substitution in the negotiated-clauses paragraph — _"il contratto stipulato in data ____________________"_ now renders the date |
| 8 | Missing signature | 🟢 A `signing-line` block with a **`/sig1/`** anchor and the label _"Firma del Cliente"_ was added |
| 9 | Bank coordinates owed under the payment method | 🟢 A `notes` block was added beneath the payment method carrying the bank, the IBAN and the BIC. 🔒 **The identifiers are not reproduced in this note** |

🔑 **`/sig1/` is a DocuSign anchor tag**, rendered at 1px in the document's own
background colour — so the missing signature was a missing *envelope anchor*, not a
missing line on the page. 🔑 **That answers one of the questions this note left open**:
the fault was in the template, and specifically in what the template offered DocuSign.

🟢 [The 16 December request tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md),
row 3: _"Mail Fabrizio: Contratto CORSI → tema firme contratti"_, owner Ana,
**`Deployed`**. Elena Spini forwarded the thread to Anita Aga at 16/12 10:33:05Z, _"FYI >>
ID 3"_.

## 🔴 What is still open

1. 🔴 **Nobody told the client.** Elena Spini wrote on 15/12 _"procediamo ad aggiornare il
   contratto"_ and no further mail went to Pienissimo on 16 December. **The client does
   not know the corrections exist.**
2. 🔴 **The PPLUS corrections never arrived.** Fabrizio Paganelli promised them _"se
   riesco in giornata"_ on 15/12 and nothing came on 16/12 either. **A second day owed**,
   and they were his to send.
3. ⚠ **`Deployed` is the tracker's word.** This sweep is read-only on the org; nothing
   confirms the Visualforce reached production, and nothing confirms that a fresh envelope
   now carries the anchor.
4. 🔴 **No test of the corrected document is recorded.** The defects were found by the
   client running a real signed-contract test; nothing shows ROMI has run one.
5. ⚠ **Row 4 of the same tracker is unresolved** — _"QuotePdfStandardContract >>
   vorrebbero non passare dal codice perche ora devo fare una modifica"_, owner Aurel, no
   status. 🔑 **The client would rather the contract text not live in Apex/Visualforce at
   all**, which this fix makes the case for: a wording change is a deployment.

## 🟢 2026-12-17 - announced to the client as in production

Elena Spini, **17 December 15:35:32Z**, in the production-release mail:

> _"**Modifiche richieste da Fabrizio nel thread: 'Contratto CORSI' (data, firma e
> coordinate bancarie)**"_

🟢 **All three defects, fixed in source on 16/12 by `2b83aff`, are now stated to be in
production and the client has been told.** ⏱ **Two days and two hours** from the client's
report of 15/12 13:14:45Z.

🔴 **Two things are still owed.** The corrected contract has **not been tested** by anyone
— nothing records a re-run of the signed-contract test that found the defects. And the
**PPLUS corrections** Fabrizio Paganelli promised _"se riesco in giornata"_ on 15/12 are
now **two days** overdue and have not arrived.

## 2026-12-21 - the client has still not tested it, and PPLUS is a sixth day owed

[The 21 December call](../meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md), 00:03:21.
Sheet **row 3**, `Deployed`, Note _"Fabrizio fornira modifiche anche per la PPlus"_.

Elena Spini stated the fix as delivered — _"il tema firme e contratti e stato corretto,
erano ad aggiungere i riferimenti bancari, una data e una firma"_. Fabrizio Paganelli's
answer is weaker than the sheet's `Deployed`:

> _"si, mi sembra di si. **dopo magari faccio un test e vi do conferma**"_

- 🔴 **So the corrected CORSI contract has still not been tested by the client**, seven
  days after the fix went to production on 17/12, and the confirmation Fabrizio Paganelli
  promised had not arrived when this sweep ran. This note's `resolved` status rests on
  ROMI's deploy, not on the client's verification.
- 🔴 **The PPLUS corrections are a sixth day owed.** Promised 15/12 14:31:34Z, re-promised
  here: _"vi anticipo gia che dovremmo rivedere anche il contratto quello della PL, sempre
  piu o meno con la stessa cosa, pero non ho avuto ancora modo"_. Elena Spini pressed —
  _"su quello stesso tratti mi ricordo che avevi detto ti mando anche la PL, pero poi non
  era piu arrivato"_ — and got _"arrivera adesso. Non ho avuto tempo, pero arrivera"_. No
  date.
- ⚠ With ROMI off **24, 30 and 31 December** and the client's own holidays unstated, a
  PPLUS correction arriving late in the week has nowhere to land before January.
