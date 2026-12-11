---
id: OI-389
type: open-item
status: in-progress
owner: Aurel Mrruku
with: Anita Aga, Elena Spini, Fabrizio Paganelli, Daniela Morgese, Angelo Pastorelli
org: both
raised: 2026-11-30
updated: 2026-12-11
depends_on: [OI-380, OI-387]
blocks: [fase-1-closure]
severity: high
uncertain: three sources describe the opportunity tracking field differently and none is authoritative - Daniela Morgese asked for a categoria/sottocategoria upgrade plus an order reference, Angelo Pastorelli for one selectable field, the recap mail for a flag "Upgrade/da nota di credito (nome da definire)", and the internal call settled on a flag without the word upgrade. Whether the Annullato transition is automatic or manual is also unsettled. The one-credit-note-per-order constraint exists only in the internal call and was not put to the client. Who issues credit notes is Elena Spini's inference, not a client decision
source: notes/meetings/2026-11-30 Next step - scadenziario e note di credito.md
also_source: meetings/2026-12-02-interna-pre-flusso-mkt-transcript.it.md; Gmail thread 1a22d694d9acad23 2026-11-30 17:03:12Z; notes/meetings/2026-11-30 INTERNA Scadenziario e note di credito.md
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


## 🟢 2026-12-02 - the client side accepted a date, and it is "meta gennaio"

**The question this item carried as uncertain — whether Angelo Pastorelli accepted
the estimate at all — is answered, second-hand, in the last six minutes of
[the 2 December internal call](../meetings/2026-12-02%20INTERNA%20Pre-Flusso%20MKT.md).**

> _Elena Spini:_ _"mi ha scritto **Angelo**, ha parlato con **Daniela** Aurel.
> **Abbiamo l'ok per fare quello che abbiamo detto**, quindi scadenziario, bla bla
> bla bla, per **metà gennaio**, idealmente."_
>
> _Aurel Mrruku:_ _"è fattibile per metà gennaio."_
>
> _Elena Spini:_ _"Sì, è **confermato anche da Daniela**, gli va bene averlo per
> metà di gennaio."_

### What it changes

1. 🟢 **Two client-side names are now attached to the schedule** — Angelo Pastorelli
   and Daniela Morgese — where before there was only ROMI's own 15-day figure.
2. 🟡 **The date loosened.** The 30 November internal call said _"entro il **10** di
   gennaio"_; what came back is _"**metà** gennaio, idealmente"_. Both readings now
   exist in the record, four days apart, and ⚠ **nothing says whether ROMI offered
   the looser date or the client granted it.** Later evidence wins, so **mid-January
   is the current date** — but the 10 January figure is what the estimate was built
   on and what the Fase 2 deck is inconsistent with.
3. 🔴 **"Quello che abbiamo detto" is not defined in writing anywhere the client has
   seen.** The acceptance refers back to Elena Spini's recap mail of 30/11, which
   the client has still not answered, and to a design that exists only in notes.

⚠ **The whole finding is Elena Spini's account of a message and a telephone
conversation.** Angelo Pastorelli's message is in no source this account can reach;
no mail or Slack message in the window carries either confirmation. The word
_"idealmente"_ is hers.

## 🟡 Development is cleared to start, and has not started

> _Aurel Mrruku:_ **"E posso iniziare con Anita a fare quello che … ci serve da
> portare per metà gennaio."**

He asked twice earlier in the same call (_"Io devo posso iniziare con gli
sviluppi?"_) and was deferred both times. ⚠ Elena Spini's assent is in overlapping
speech and cannot be read cleanly off the transcript. See
[OI-384](OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md).

🔴 **What he asked for first does not exist yet** — an internal planning pass to
fix dates, then dates agreed with the client:

> _"dobbiamo mettere delle date anche con loro perché **se io sviluppo e finisco il
> 24 e loro non ci sono fino al 7 di gennaio**"_ · _"entro questa data c'ho questa
> cosa, lo testiamo insieme a loro e poi parto in produzione perché **non voglio
> fare i test direttamente in produzione**"_ · _"Così io ti posso dire entro 10
> giorni hai la prima parte, dopo a inizio gennaio c'è la seconda parte"_

Elena Spini's plan: fold the proposal into the 3 December migration conversation
with Fabrizio Paganelli and then _"lo scriviamo per mail"_. 🔴 **Neither the
internal planning call nor the mail is scheduled**, and 🔴 **Aurel Mrruku is away
15-18 December**, inside the two-part plan he described.

🔴 **Still no requirement id, no acceptance criteria and no entry in either prose
document** — now with a client-confirmed delivery date attached. The register stays
**v1.6**.

## 🟢 2026-12-04 - mid-January is now in writing to the client

**The commitment moved from second-hand report to client-facing text.** Elena
Spini's mail of **4 December 09:02:41Z**, under _SCADENZIARIO E NOTE DI CREDITO_:

> _"Iniziamo a lavorare su quanto concordato (vedi recap del 30/11); per eventuali
> dubbi ci sentiamo. **Idealmente avrete questa parte da metà gennaio come
> condiviso.**"_

🟢 **Two things change.** The date no longer rests on Elena Spini relaying Angelo
Pastorelli relaying Daniela Morgese — it is in a mail the client can hold ROMI to.
And _"iniziamo a lavorare"_ is the first statement that the build has started.

⚠ **"Idealmente" survives into the client-facing text**, so what the client has is
still a soft date. And it continues to loosen the 30 November internal position of
_"entro il 10 di gennaio"_, which nothing has formally superseded — the Fase 2 deck
and the fifteen-day estimate are still built on the 10th
([OI-386](OI-386%20The%20residual%20Fase%201%20list%20omits%20the%20scadenziario%20and%20the%20credit%20notes.md)).

🔴 **Still no requirement id, no acceptance criteria and no entry in either prose
document** — now for a **fourth** consecutive sweep, against a date the client has
in writing. 🔴 **And no code**: this window produced one human commit, on the
Campaign record type, not on this.

⚠ **The fifteen days land in a calendar that has lost most of December**: the
migration takes 10-11 December, go-live is the 14th, and Aurel Mrruku is on leave
15-18 December
([OI-392](OI-392%20The%20order%20re-migration%20needs%20client%20windows%20and%20a%20production%20test%20edition.md)).

## 🟢 2026-12-11 - built, in six commits, and unreviewed

**`Nota Credito` and `Riga Nota Credito` exist.** Anita Aga built them on
`origin/CreditNotes` between 16:07 and 17:44 CET, with a creation LWC, a confirmation
LWC and an action that cancels the tickets linked to the selected order products, and
opened **PR #136** against `DevMain` at 16:50:23Z.

Detail, and what it still lacks — a review, a requirement id and acceptance criteria —
in [OI-425](OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md).
⚠ **The stated delivery expectation is mid-January**, so this is early code, not a
release.

**Status moves to `in-progress`:** agreed and now written, not yet merged or accepted.
