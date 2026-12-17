---
id: OI-446
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Aurel Mrruku
org: both
raised: 2026-12-16
updated: 2026-12-17
depends_on: [OI-434, OI-420]
severity: high
uncertain: the error message itself is in a screenshot that was not opened, so what failed is not in this record. The quoted header shows the client mailed the screenshot to himself on 15 December at 18:09 and forwarded it a day later, so the error occurred on 15/12, not 16/12. Whether it is the same fault as the LeadConversionTrigger exceptions or the Mexal order flow is not established
source: Gmail 1a27fc1d3b997318 2026-12-16 16:48:57Z
---

# OI-446 - An order went into error during a client test and there is no anomaly report

**The client hit an order error they could not interpret, and asked the question that
matters more than the error: when this happens on a real order, how would anyone know?**

## The report

Fabrizio Paganelli, **16 December 16:48:57Z**, subject `Ordine in Errore`, attaching a
screenshot and quoting a message he sent to himself on **15 December at 18:09**:

> _"Tra le varie prove mi e capitato anche questo errore. Si tratta di un nostro test ma
> **non ho capito il senso del messaggio**. **Se dovessero emergere anomalie anche su
> ordini "veri", c'e la possibilita di avere un report anomalie?**"_

## 🔑 The second question is the finding

🔴 **There is no anomaly report, and this is the second time in a week that the absence of
an error surface has been raised by someone outside ROMI.**
[OI-420](OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md)
records the same gap on the public forms: a refused submission goes nowhere, with no
queue, no log and no notice. 🔑 **Now the same gap is reported one layer in, on orders,
by the client's own project lead.**

🔴 **Today's production errors prove the point exactly.** Two `LeadConversionTrigger`
exceptions ([OI-447](OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md))
and roughly a hundred consent-flow notifications
([OI-423](OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md))
landed on 16 December in **one unread inbox**. The client is asking for the surface that
this project has repeatedly been told it needs and does not have.

⚠ **The error itself is unknown.** The message is only in the screenshot, which was not
opened; the client says he does not understand it either. It happened on **15 December**,
during the same first-use session as the contract defects.

## What is owed

- **What the error was** — open the screenshot or reproduce it.
- 🔴 **A decision on an anomaly report**, which is now an explicit client request and not
  only an internal observation. Integration Logs already exist in this org; whether they
  cover order failures and who can read them is not established.

## 🔑 2026-12-17 - the screenshot was opened and the error has a name

**The standing _"the error itself is unknown"_ is resolved.** The attachment on the
16 December mail was opened on 17 December, and the order page carries:

> **Errore integrazione Mexal** — _"Creazione ordine Mexal fallita (HTTP 400): **6001 -
> errore gestionale [Codice di esenzione con Natura differente da quella prevista N4
> (riga 1)]**"_

Order `00009377`, account `TEST PIENISSIMO SRL`, **15/12/2026 18:00**, created by
**Landing Page Site Guest User**, quote _Richiesta per Performance Plus Rinnovo_, contract
`00000108`, payment condition `RID FINE MESE DATA FATTURA`, `Mexal Integration Status` =
**`Fallito`**, `ID Ordine Mexal` empty, order still at `Ordinato`.

🔑 **It happened again on 17 December** on order `00009396`, a WooCommerce order, with the
identical message — and the client linked it to San Marino. The defect now has its own
item: [OI-448](OI-448%20The%20Mexal%20order%20integration%20fails%20on%20an%20exemption%20Natura%20mismatch.md).

### 🟢 The per-record surface exists; the aggregate is what is missing

Reading the screenshot also answers part of the anomaly question. The Order page already
carries a **`Mexal Integration Status`** field, an **`Errore integrazione Mexal`** banner
with the full message, and a **`Reinvia a Mexal`** button; the app has an **Integration
Logs** tab. 🔴 **So the record tells you — if you open it.** What does not exist is
anything that tells anyone a failure happened. The client found both of these by looking
at orders he had created himself.

🔴 **This item stays open on its own terms**: the client asked _"se dovessero emergere
anomalie anche su ordini veri, c'e la possibilita di avere una segnalazione?"_ and has had
no answer in two days.
