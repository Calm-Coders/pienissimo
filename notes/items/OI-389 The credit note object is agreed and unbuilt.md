---
id: OI-389
type: open-item
status: open
owner: Aurel Mrruku
with: Anita Aga, Elena Spini, Fabrizio Paganelli, Daniela Morgese, Angelo Pastorelli
org: both
raised: 2026-11-30
updated: 2026-11-30
depends_on: [OI-380, OI-387]
blocks: [fase-1-closure]
severity: high
uncertain: three sources describe the opportunity tracking field differently and none is authoritative - Daniela Morgese asked for a categoria/sottocategoria upgrade plus an order reference, Angelo Pastorelli for one selectable field, the recap mail for a flag "Upgrade/da nota di credito (nome da definire)", and the internal call settled on a flag without the word upgrade. Whether the Annullato transition is automatic or manual is also unsettled. The one-credit-note-per-order constraint exists only in the internal call and was not put to the client. Who issues credit notes is Elena Spini's inference, not a client decision
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
also_source: Gmail thread 1a22d694d9acad23 2026-11-30 17:03:12Z; notes/meetings/2026-11-30 INTERNA Scadenziario e note di credito.md
---

# OI-389 - The credit note object is agreed and unbuilt

**Credit notes are issued by hand on Mexal today, and Salesforce never learns
about them, so the ticket warehouse drifts. The client's requirement is exactly
that one thing — Daniela Morgese: "quando c'e una nota credito questa cosa crea
un aggiornamento nel sistema magazzino biglietti". On 30 November the design was
agreed, and the client rejected ROMI's preferred flow for a commercial reason.
It is the second half of the release promised "entro il 10 di gennaio".**

## The requirement, in the client's words

> _Daniela Morgese:_ **"Noi abbiamo bisogno di fare in modo che quando c'e una
> nota credito questa cosa crea un aggiornamento nel sistema magazzino biglietti.
> Questo e il vero tema, in maniera tale che non ci ritroviamo che poi diventa
> un'attivita manuale che ogni 3x2 e sicuro che poi ci perdiamo i pezzi."**
>
> _Angelo Pastorelli:_ **"basta che gli aggiorni il magazzino, basta."**

Everything else in the scenario is tracking; the warehouse is the deliverable.

## What was agreed

| # | Rule | Note |
| --- | --- | --- |
| 1 | **Issuance stays manual on both Mexal and Salesforce.** No integration on issuance | Fabrizio Paganelli: _"la nota di credito la faccio a mano solo su Mexal"_ |
| 2 | On Salesforce the credit note is **created from the reference order**, and **order LINES** are selected to reverse — so total and partial reversals are both handled | Elena Spini: _"relazionata alle righe dell'ordine, non a un ordine intero"_ |
| 3 | On confirmation, the **tickets linked to the reversed lines go to Annullato** and the ticket warehouse realigns | recap mail |
| 4 | A **confirmation pop-up** precedes the commit, because it cannot be undone | recap mail; internal call |
| 5 | **Emails already sent cannot be recalled** — accepted | recap mail |
| 6 | **The order goes Annullato only on a total reversal.** A partial reversal leaves the order state unchanged, but the reversed lines still realign the warehouse | recap mail; Daniela Morgese |
| 7 | **The upgrade starts from a NEW opportunity opened by sales, not from the credit note** | recap mail; Angelo Pastorelli |
| 8 | The opportunity carries a **flag** and a **lookup of the originating order by number**; the new order stays linked to the old one, useful for upgrade statistics and list views | recap mail |
| 9 | The **`ordine incassato`** logic accounts for reversed lines: an order with credit notes counts as closed when the other lines are collected | recap mail |

## 🔑 Why the new sale comes first — the client rejected ROMI's flow

Aurel Mrruku wanted the opportunity generated **from** the credit-note record.
Daniela Morgese refused, and her reason is commercial, not technical:

> **"potrebbe accadere che la nota di credito sia postuma... invece io voglio prima
> vendergli di piu e poi faccio nota di credito, perche senno rischio che i furboni
> che noi abbiamo in giro con la nota di credito in mano si sconvincono"** ·
> **"piu diamo opportunita ai clienti di tornare indietro piu io devo far fatica
> per andare avanti"**

Angelo Pastorelli closed it: _"devono poter creare una nuova opportunita, non
partire direttamente dalla nota di credito, perche magari prima tu devi mettere la
nota di credito, non e sempre cosi che funziona"_.

⚠ Aurel Mrruku recorded his preference for the record — _"sulle note di credito
sinceramente preferisco creare le opportunita partendo dal record nota di
credito"_ — and offered a **preview** to settle it. **No preview is scheduled.**

## How it is to be built

- **A credit-note object linked to the order**, with an **LWC** to turn selected
  order lines into credit-note lines carrying quantity, product and price.
- The Order **parent-child hierarchy already exists** and carries the link.
- ⚠ **One credit note per order** — Aurel Mrruku, internal call. 🔴 **This
  constraint is in no client-facing source**, and the client asserted that partial
  reversals exist. **Check it before building it.**
- 🔑 **The integration trap, stated by the client:** credit notes live in the
  invoice archive and in the scadenziario, and _"la nota di credito avra sempre un
  flag pagato"_. So paid-invoice updates keep arriving on credit-noted lines and
  **must be bypassed** — Aurel Mrruku's conclusion is that **no ticket may ever be
  Disponibile on a credit-noted order line**. See [OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md).
- 🔴 Aurel Mrruku's own risk statement: _"di sicuro ci scappa qualche bug qua...
  sono 100 condizioni dietro, quindi devo stare molto attento"_.

## What Mexal does today

Fabrizio Paganelli, on the call: **no credit-note order is created** — only an
accounting document at the same level of detail as an invoice. The invoice loads
the ticket warehouse, the credit note unloads it, and a nightly data flow carries
it across. On the order, _"rimangono due biglietti con nota di credito
associata"_.

## Volume and scope boundaries

- 🔑 **"abbiamo fatto 30 note di credito quest'anno"** (Fabrizio Paganelli) — the
  stated reason both sides accepted a manual, low-automation design.
- **The most frequent case** is a service change: the customer upgrades from a
  package to an annual plan, so a total-reversal credit note is issued against the
  earlier invoice and a new invoice raised. There is always a new accepted quote
  behind it.
- 🔑 **Downgrade is out of scope** — Daniela Morgese handles it commercially:
  _"quelle sono le casistiche che ce le gestiamo noi commercialmente"_.
- ⚠ **A practice no requirement covers:** a customer who cannot attend is sometimes
  allowed to carry the ticket to the **next edition** rather than be refunded.

## 🔴 What is owed

- **One decision on the tracking field.** Three descriptions exist and none is
  authoritative — see `uncertain:` above. Daniela Morgese wants it for statistics
  she does not have today: _"se gli dai una sottocategoria upgrade abbiamo una
  casistica che possiamo far statistica"_.
- **Whether the Annullato transition is automatic.** Daniela Morgese would automate
  it **only** in the upgrade case, because a Performance Plus order still being
  delivered must not be cancelled; Fabrizio Paganelli asked for manual flexibility.
  The recap mail states only the total/partial rule.
- **Whether one credit note per order is acceptable** (see above).
- **Who issues them, by name.** The recap mail says _"in carico
  all'amministrazione"_; Elena Spini named Fabrizio Paganelli internally. 🔴 **A
  client decision was never taken** — Aurel Mrruku: _"Non abbiamo definito chi deve
  fare queste note di credito"_.
- **A requirement id.** Register stays **v1.6**; no acceptance criteria exist.
- **A build owner** — see [OI-388](OI-388%20The%20scadenziario%20reverse%20flow%20is%20agreed%20and%20unbuilt.md)
  and [OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md).
- **The client's reply to the recap mail**, which invited corrections.
