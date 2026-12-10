---
id: OI-408
type: open-item
status: open
owner: Fabrizio Paganelli
with: Aurel Mrruku
org: both
raised: 2026-12-10
depends_on: [OI-407]
blocks: []
severity: high
updated: 2026-12-10
uncertain: how the second Mexal code came to exist is inferred, not established. Aurel Mrruku's reading is that the records were deleted and re-created in Mexal, because the code is system-generated and an edit would not mint a new one; nobody at Pienissimo has confirmed that. No record values are copied here
source: Gmail thread 1a25f0b0e65c5ef6 2026-12-10 15:48:32Z and 16:29:00Z
also_source: meetings/2026-12-10-pienissimo-interno-transcript.it.md 00:00-00:08
---

# OI-408 - Six client accounts arrived with a new Mexal code for an existing VAT number

**Six companies in the 10 December export carry the same VAT number and the same
Zoho id as a company already in Salesforce, under a different Mexal customer code.
They were loaded as new companies, and the client has ruled that the history stays
on the old record - so six customers now exist twice in production, with their
orders, invoices, payment schedules, referenti and locali attached to the half that
the export no longer names.**

## What was found

The load keys on the Mexal customer code, so six rows did not update - they
inserted. Aurel Mrruku on the call:

> _"Come fanno due file, uno che è stato caricato un mese fa con uno che è stato
> caricato oggi, avere lo stesso ID Zo, ma dei codici maxal diversi."_
>
> _"il codice Mexal non è una cosa che definiscono loro, lo definisce il sistema"_ -
> an edit _"va in modifica, non va in creazione del nuovo codice"_ - so
> _"è come se in qualche modo hanno cancellato gli account che avevamo caricato e
> hanno aggiunti gli stessi account"_.

⚠ **Mexal rejected nothing**, and Salesforce rejected the insert only on the VAT
uniqueness check: _"m'ha dato errore su questi sei perché dice che esiste già una
partita IVA"_. The six were created once the key was switched to the Mexal code.

## 🔴 Why it matters

The **old** Salesforce record is the one that carries history. Aurel Mrruku:

> _"il problema è che gli account con vecchio codice Mexale … quando Mexal ha portato
> fatture e scadenziario ha legato anche le fatture e lo scadenziario"_ - and the
> orders - so keeping the new code _"devo per forza poi fare una bonifica ad
> agganciare tutte le entità che erano collegate a quell'account"_.

Across the six, the old records hold **13 orders, 20 referenti and 4 locali** by
ROMI's own count in the mail. One of them alone has ten referenti and two locali.

## The client's answer, 10 December 16:29:00Z

Fabrizio Paganelli answered inline, in red:

- creating them as new companies - _"Ok"_;
- the old records and their history stay - _"Ok"_;
- **_"No lo storico non va spostato"_**;
- keep the descriptions as received, asterisks included.

🔴 **He did not say which Mexal code is the valid one**, which is what ROMI asked.
The outcome is therefore **six duplicated customers, deliberately**, with a split
history and no reconciliation.

## 🔴 What is owed

- **Which code is authoritative per company**, still unanswered.
- **A rule for the next sync.** Mexal drives the scadenziario and invoice links; if
  new documents arrive under the new code and old ones hang off the old record, the
  customer's financial position is readable from neither record alone.
- **Whether this will recur.** The cause is on the client's side and is not
  understood; the same export mechanism produces the referenti and locali loads.
- ⚠ **A view for ROMI and the client that shows a customer across both records**,
  or a decision to merge. Neither exists.
