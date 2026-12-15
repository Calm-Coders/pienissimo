---
id: OI-431
type: open-item
status: in-progress
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-15
updated: 2026-12-15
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
