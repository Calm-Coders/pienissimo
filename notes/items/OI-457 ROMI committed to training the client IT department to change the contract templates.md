---
id: OI-457
type: open-item
status: open
owner: Elena Spini
with: Fabrizio Paganelli, Elisa Migliano, Aurel Mrruku
org: both
raised: 2026-12-21
updated: 2026-12-21
depends_on: [OI-434]
blocks: []
severity: medium
uncertain: no date, no number of hours, no audience and no named client IT resource were given - "a chiusura del progetto" is the only timing, and project close is itself undated. Whether Pienissimo has an internal IT department that can take this on is the client's own claim ("abbiamo sviluppatori"), unverified. Whether the training is chargeable was not raised by either side
source: meetings/2026-12-21-richieste-tutor-fabrizio-transcript.it.md 00:19:46-00:23:39
---

# OI-457 - ROMI committed to training the client IT department to change the contract templates

**The client asked to change contract PDF wording without going through ROMI. The answer
is that they cannot, because the contracts are generated from Apex and HTML and a comma
needs a full release cycle. Elena Spini then committed ROMI to training the client's
internal IT at project close so they can do it themselves - over Aurel Mrruku's explicit
objection that the platform cannot be taught in two sessions.**

## How it arose

Fabrizio Paganelli put a concrete case: the CORSI contract opens with a capitalised line
_"contratto in riferimento ai corsi anno con pienissimo"_, and he wanted to drop three
words of it (00:06:13, 00:07:23). Elisa Migliano framed the general problem at 00:06:13:

> _"principale nel passare sempre da voi per queste modifiche per noi e limitante"_

Aurel Mrruku's answer, at 00:09:55 and again at 00:14:17:

> _"No, da solo no, perche si deve fare tramite un rilascio e per fare un rilascio si
> devono compilare le classi di test … su Sales Force tu non puoi fare modifiche
> direttamente in produzione a livello di codice."_

He set out the mandatory path in the room: apply the change in **AT or UAT**, cover it to
**at least 75%** with tests, request the move, validate in production as a dry run, then
release. Shown on screen, the generator is a **Class Apex producing HTML**, not a
template - _"non e un testo come pensate voi"_ (00:14:17). Asked at 00:16:53 whether one
word inside article 430 could be changed, he answered _"se modifichi anche una virgola di
questa frase, lo devi per forza fare in un ambiente di testa"_.

Fabrizio Paganelli accepted it and restated it himself at 00:19:46:

> _"gli scenari sono due … dobbiamo o chiamare a voi oppure se avessimo un IT interno,
> far fare all'IT interno questo tipo di modifica … e molto limitante, pero e
> chiarissimo."_

## The commitment, and the disagreement under it

Elena Spini, 00:21:22:

> _"se voi avete un reparto IT, a chiusura del progetto facciamo tutta la parte di
> passaggio di consegna, cosi che siete totalmente autonomi anche nel fare queste
> modifiche"_

Aurel Mrruku objected twice, on the record (00:21:22, 00:22:25):

> _"deve essere qualcuno che capisce di codice perche non e una cosa banale"_
>
> _"non tutti i medici sanno operare, non tutti gli sviluppatori sanno programmare su
> sales force"_
>
> _"ma non si puo fare formazione in due sessioni a qualcuno per spiegare una cosa cosi
> complessa, Elena?"_

Elena Spini closed it without resolving the objection:

> _"pero li dobbiamo rendere autonomi nel fare anche queste modifiche … Per me sara cosi,
> sara cosi, non preoccupatevi. E sara nostra cura fare delle ore di formazione per
> rendervi autonomi quando effettivamente anche la nostra parte sara finita."_

Elisa Migliano, 00:21:22: _"non stiamo minimizzando il vostro lavoro, stiamo solo dicendo
se questa cosa e limitante a voi o puo farlo anche un nostro reparto dello sviluppo"_.

## Why it matters

- 🔴 **It is an undated obligation with no scope.** "Ore di formazione" at "chiusura del
  progetto" is the whole specification. The project close date is itself unsettled - the
  21/12 weekly status puts scadenziario and note di credito at "idealmente da meta
  gennaio" with **16 days to finish**.
- 🔑 **The thing being handed over is the hardest surface in the build.** Changing a
  contract means editing Apex, writing or maintaining the test coverage for it, and
  running a validated deploy. The coverage records
  ([OI-64](OI-64%20The%20bundle%20Apex%20test%20suite%20is%20broken.md),
  [OI-66](OI-66%20No%20test%20classes%20for%20the%20Biglietto%20stack.md)) say what state
  that suite is in.
- ⚠ **The 75% rule was explained to the client as the reason their text edits are slow.**
  That is now a client-facing justification, and it rests on a test suite ROMI has not
  yet written.
- This is the recorded outcome of **row 4** of
  [the New Requests tracker](../The%20New%20Requests%20tracker%20of%2016%20December.md)
  (`QuotePdfStandardContract >> vorrebbero non passare dal codice`), whose Note now reads
  _"Chiarito con Fabrizio/Elisa che verra gestito tramite formazione gruppo IT
  Pienissimo"_.
- Aurel Mrruku offered a partial alternative at 00:18:02 that was not taken up: move the
  frequently-edited passages onto **fields of the quote or the opportunity**, so an admin
  can change the text in production without a release. Nobody scoped which passages.

## Related

- [OI-326 A second PDF template is needed for corsi and for Plus](OI-326%20A%20second%20PDF%20template%20is%20needed%20for%20corsi%20and%20for%20Plus.md)
- [OI-431 The CORSI contract PDF is missing dates a signature and the bank coordinates](OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)
- [OI-246 Key User training cannot be completed before the new go-live](OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)
