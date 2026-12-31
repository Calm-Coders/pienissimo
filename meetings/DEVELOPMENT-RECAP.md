# ROMI-PIENISSIMO — Salesforce Development Recap

> Consolidated from the 8 tracked meetings (2026-05-27 → 2026-07-23), **latest decision wins**. Each item cites its source meeting date. Status legend: ✅ DECIDED · 🟡 CONDITIONAL (decided, pending a verification) · 🔴 OPEN (blocks build — see §9).
> Companion files: per-meeting recaps in `results/`, rolling tracker in `open-items.md`.
> ⚠ **Precedence, newest first: §45 → §44 → §43 → §42 → §41 → §40 → §39 → §38 → §37 → §36 → §35 → §34 → §33 → §32 → §31 → §30 → §29 → §28 → §27 → §26 → §25 → §24 → §23 → §22 → §21 → §20 → §19 → §18 → §17 → §16 → §15 → §14 → §13 → §12 → [§11](#11-update-2026-08-06--closing-session-on-open-points) → [§10](#10-update-2026-08-03--multi-source-sweep) → §1–§9.** §45 is the newest BUILD-STATE section (23/09, Pienissimo UAT); §17, §19, §22, §25, §31, §36 and §45 are all build-state checks and the most recent wins on what **exists**, never on what was **agreed**.
>
> §17, §19, §22 and §25 are **build-state checks** against the Pienissimo UAT
> org, on 25/08, 26/08, 31/08 and 02/09. Where one contradicts an earlier
> section about what **exists**, the most recent wins. Where an earlier section
> records what was **agreed**, that section stands. §25 withdraws §19's claim
> that the org held no email templates — the instrument could not see them.
> §1–§9 are current to 2026-07-23. §10 carries the 07/24 → 08/03 delta; §11 the 06/08 closing session; §12 the 14/08 document sweep; §13 the 24/08 product workbook; §15 the standard-Asset selection; §16 the four meetings recovered on 24/08. **§14 is Aurel Mrruku's direct tranche decision and overrides every earlier statement that tranches are created from Order Items or imported from `BLO-` codes.** **§17 and §19 are build-state checks against the live UAT org, on 25/08 and 26/08 — where they contradict an earlier section on what _exists_, the newer wins; where an earlier section records what was _agreed_, that section still governs. §19 corrects one finding of §17 outright.** §18 is the 25/08 Anticipay call.

---

## 1. Project frame

| Fact                               | Value                                                                                                                                                                         | Source              |
| ---------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------- |
| Zoho CRM contract expiry           | **October 31, 2026** (corrects kickoff's "end September")                                                                                                                     | 06/08               |
| Dual-run window                    | Zoho + Salesforce in parallel until end of October; stage-sale invoicing stays on Zoho through Food Marketing; ticket data double-entered                                     | 06/08               |
| Hard calendar                      | Tour (free events): Sept 7–19 · Food Marketing Festival: Sept 29 · Big kickoff event (1,500+): Oct 29                                                                         | 05/27, 06/08        |
| Data import into Salesforce        | ~September 1, after dedupe (~6,000 leads/accounts vs ~7,500 paying clients)                                                                                                   | 06/30, 07/07        |
| Phase 1 (by end September, usable) | Everything the Zoho CRM does today: lead/opty flow, quotes/orders, **ticket warehouse + attendance** (top priority), Mexal + WooCommerce integrations                         | 05/27, 06/08        |
| Phase 2 (by end October)           | Product sales via WooCommerce/GLS (books, video courses), Pienissimo Pro flows, Data Cloud analytics, remaining automation                                                    | 06/30               |
| Method                             | ROMI writes the **blueprint** doc → Pienissimo approves → configure (partly in parallel) → key-user reviews in test env                                                       | 05/27               |
| Guiding principles                 | No "accrocchi" (hacks) — redesign don't replicate; start simple/manual, automate what proves repetitive; every design decision must serve the **final statistics/dashboards** | 05/27, 06/16, 07/07 |
| Org language                       | Italian (translate custom labels via translation workbench)                                                                                                                   | 06/03               |

## 2. Data model

| Object                               | Usage / decisions                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        | Status                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| ------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Lead**                             | Only self-serve actions with no purchase intent (live-stream signup, free video download, quiz). Early workflow stages (in lavorazione, non risponde, primo contatto, da ricontattare, prequalifica) live here. Owned by marketing.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      | ✅ 06/30                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| **Account / Contact**                | Account = azienda (add **nome locale** field alongside ragione sociale). Opportunity always requires an account: forms create "primordial" account+contact automatically; sales completes registry after first call. Dedup keys: **email OR phone** (forms), **email + VAT** (WooCommerce orders). Converted-lead origin stays visible.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  | ✅ 06/16                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| **Opportunity**                      | Created directly (skipping Lead) for: explicit contact-request forms (sponsored landings, live QR) and all existing-client requests. 4 phases (negotiation w/ sub-levels → rinviata / persa / vinta). Closed-won driven by **payment** (admin manual). Mandatory loss reason, **two picklist sets** (opportunity-stage vs quote-stage; "errato" must not exist for quotes). SLA: new → in lavorazione within **48 working hours**, else escalation to sales manager. Manual stage transitions at go-live. **Record Types** separate commercial vs e-commerce flows for clean statistics (decided drill-me 07/13; dynamic forms may complement field-level layout inside each type). Track **existing-client vs new-business** origin per opportunity (Daniela's ad-spend attribution).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   | ✅ 06/16–06/30                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| **Quote (Preventivo)**               | Always under an opportunity; multiple quotes per opportunity; 5-day validity → "scaduto" substatus is routine; retry = **clone** the expired quote (keeps history). Statuses follow the opportunity. Quote = "condizioni generali + economic summary" in one PDF. Terminology: Zoho's pre-acceptance "ordine" = Salesforce **Quote**.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | ✅ 06/30                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| **Order**                            | ONE order object; **one order line per installment** with due date (kills the Zoho child-order/"blocchi" pattern). Max **one bundle per order**, never bundle + loose product (two orders instead). Immutable once invoiced (narrow admin correction permission set). Needs an **order typology** field (stage sale / tutor / book / video course / PP activation / PP renewal…) driving admin processes. Orders/products from Mexal are **read-only** in Salesforce.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | ✅ 06/30–07/07                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| **Bundle (custom)**                  | Custom container record (NOT Revenue Cloud/CPQ — not licensed, oversized). Fixed price defined at configuration (manual extra discount only); components carry **spread/discounted prices** so product-level revenue stats survive (acceptance criterion). Configured per event (3–5 per event), identical for all buyers, never modified after sale, never reused (activate/deactivate). BLO block codes and €0 omaggio lines are dead: real product codes at 100% discount instead; BLO codes not migrated. UI: bundle as one order line, expandable to components. **Data model (07/16): `BundleComponent__c` junction — the spread price lives on the bundle↔product _link_, not on the product**, so the same product sits in several bundles at a different spread in each (`Spread_Total__c` / `Spread_Variance__c` on the bundle must reconcile to the fixed price). The earlier `Parent__c` self-lookup is retired: one bundle per product only, no per-bundle spread, and it computed the price upward from components. **Pricing (07/23): both a fixed bundle price _and_ an auto-calc-from-components option are delivered; business picks per bundle (fixed → instalments set manually).** **Classification (07/23): three fields — `Anno solare` (master) → `Evento` (dependent picklist) + `Tipologia bundle` (independent). Event seed = 7 canonical events (Tour, Food Marketing Festival, Pienissimo Live, Academy, Sold Out, O.D.B. Live, Camerieri Venditori, Mastery). Values re-created clean, NOT migrated from the legacy LIVELLO_3/4 columns.** | 🟢 07/16 — built and passing in UAT (`proposals/2026-07-16-bundle-spread-demo.md`), junction accepted internally; source file `anar_PIE_ricla.xlsx` decoded & bundle mechanism confirmed with Fabrizio 07/23; 🟡 still to be **shown to Pienissimo** + Andrea's effort estimate (#13, #46). Revenue Cloud question reopens only if the demo disappoints. 🟡 08/18 — the event list and bundle codes (#46, #48) were **delivered on 07/08 as `Prodotti e Bundle.xlsx`** and surfaced when Elena forwarded the thread on 18/08; **the file is still unread**, so the picklist seed data cannot yet be configured |
| **Product / Article master**         | Imported from Mexal (`anar_PIE_ricla.xlsx` = the extract). Legacy structure decoded 07/23: `_ARTIP` **A** = ordinary product · **Z** = rata/block (`BLO-` codes, carry the instalment price) · **C** = bundle (`PACK-` codes). The whole C/Z/BLO/PACK apparatus is **NOT migrated** — it only existed to build bundles-of-instalments on Mexal. The 7 `LIVELLO_` levels are legacy (only L0 + L6 maintained; L3 ≈ event, L4 ≈ package type, but picklists are rebuilt clean not migrated). Two admin-managed flags added at import: **`Genera biglietto` (yes/no)** — the set of ticket-generating codes, toggleable without dev; **`Solo bundle` (yes/no)** — bundle-only codes tutors can't sell directly (no agent commission on bundles). Article codes are **unique & stable** (not changed).                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       | ✅ 07/23                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| **Standard Asset — ticket movement** | Reproduces the Zoho "magazzino biglietti": joins order + contacts; states track the ticket lifecycle (§3.4). **Decision 2026-08-24: standard Salesforce Asset, one Asset record per ticket.** The direct instruction did not identify the decision-maker. UAT still uses custom `Biglietto__c`; its fields, relationships and automations must be mapped and migrated, rewritten or retired.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             | ✅ Object choice closed 08/24 · ⚠ Asset migration unbuilt and unestimated                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| **Campaign = event**                 | One campaign per event edition; campaign members = participants with check-in status (participated / no-show) → feeds no-show and room-composition analytics. Product codes stay cross-year; year handled via campaign dates + competence-year field on movements.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       | ✅ 06/08                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| **Contract (Performance Plus)**      | Standard Contract object + custom logic: contracts-as-database (start/end/renewal dates, amount, linked quote/invoices/payments), renewals panel, invoiced-vs-collected per contract, service-block flag on serious arrears. Annual, invoiced in N tranches (12× monthly = same product code; quarterly = different code). Contract sent manually (button) on client's confirmed intent. ~100/year and growing. Elena to propose a distinct name/type for renewable orders (not "bundle").                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | ✅ 06/08–07/07 (dedicated analysis session still to hold)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| **Invoice**                          | Created in Salesforce as reference shell when order closes → Mexal invoices → returns number/status into dedicated searchable fields. Same pattern for every order origin.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               | ✅ 06/16                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |
| **Credit note**                      | ~30/year, some large. Check license for standard object, else custom.                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    | 🔴 06/30 — license check pending (Andrea)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |

## 3. Core flows to build

### 3.1 Lead/Opportunity intake (form routing)

- Routing decided by **source, not form content**: hidden pre-filled fields (fonte, categoria, sottocategoria, UTM) discriminate. Source A → Lead; source B → Opportunity (+auto account/contact). Forms change ~every 15 days → repeatable field-mapping process; new fields must pre-exist; Pienissimo can self-manage mappings; consider Marketing Cloud forms/landings. (06/16)
- Multi-select service interest must land readable + reportable on the opportunity (multi-picklist or `;`-joined text + "contains" reports; every value individually countable). (06/16)
- ⚠ Elena's rewritten Salesforce-oriented flow (states, actions) is 🔴 **still not reviewed** — postponed on 07/07; direction has NOT pre-accepted it.

### 3.2 Sales flow (tutor)

- Quote sent → statuses per §2; "da ricontattare" = task/alert (48h parking). New-opportunity SLA 48h. Tutor daily-activities dashboard + manager cross-tutor dashboard (standard components identified). Notification channel (bell vs email) 🔴 TBD by Pienissimo. (06/16, 06/30)
- Tutors on fixed price list, no discretionary discounts unless authorized; installment dates must always keep the client fully paid **before** attending. (06/30)

### 3.3 E-commerce parallel flow (phase 2 build, design now)

- Book: WooCommerce order arrives closed → GLS delivery confirmation (greenfield integration) → **+15 days** → nightly job creates non-commercial opportunity. Video course: Teachable completion API → opportunity immediately → **48 working-hours** task SLA. Opportunity chosen over bare task (funnel reporting). (06/16) Architecture: **Record Types** (decided drill-me 07/13).

### 3.4 Ticket lifecycle — THE priority (phase 1)

Three stages (this reconciles all meetings — state it verbatim in the blueprint):

1. **ORDER** placed → movement _loaded_ (parked, not usable);
2. **PAYMENT** of the linked invoice completed → movement _available_ (today: nightly Mexal→Zoho procedure; replicate via Mexal integration; manual check until then — painful at Food Marketing volumes, 100–150 invoices/day);
3. **SIGNATURE** of docs (privacy, non-compete, photo/video consent) via DocuSign → **QR code (usable ticket) generated**;
4. **CHECK-IN**: QR scanned (internal phone app today) → unload movement → per-client algebraic sum 0; unused tickets stay visible (no-show data).

- **Ticket-generation set = a product-level `Genera biglietto` flag** (07/23), admin-toggleable, not a letter read from the code; the same four+ article codes generate a ticket regardless of whether sold in a bundle, by a tutor, or on the website. Codes are unique & stable. ⚠ The **"anno accademico" (May→Sept)** used here for ticket generation is a **different field** from the bundle's **"anno solare"** — keep them separate (07/23).
- Participants ≠ account contacts: post-payment email to referent → fills **participant list** → contacts auto-created → per-participant signature → QR. Reminder funnel (60/30/15/1 days); **day-of-event fallback button** (instant email / identity check → QR at the door); last-minute purchases accepted until day before. (06/08)
- Payment split: card = auto-completed; bonifico = manual admin confirmation (stays manual at go-live). (06/30)

### 3.5 Documents & signatures

- **DocuSign** (AppExchange package; Salesforce user emails must match DocuSign users; ONE sending user = funnel-owner mailbox; async sends N days pre-event). Purchase in negotiation (Sabatino). (07/07)
- 4+ templates: order/contract (incl. general conditions — sent only for big packages ≥ ~€10k; never small orders), event T&C participation acceptance, **RID mandate** (~50% of payments; dynamic template, client-filled bank fields, requires Mexal client code → prospect→customer flow), quote print. Line-by-line design with ROMI; current docs not normalized. (07/07)
- PDF generation: front-end (button) fully stylable; server-side limited → pattern: generate PDF on user action/status flag, send stored PDF via DocuSign later. (07/07)
- Storage: org has **35.2 GB**; plan purge batch (e.g. 30 days post-event after client cloud backup) or SharePoint/Drive links. (06/08, 07/07)
- 🔴 Quote+contract double-signature vs sequential — Pienissimo internal decision pending. Manual-signature fallback path needed. (06/30)

### 3.6 Performance Plus contracts → §2 Contract. Monthly "what to invoice" report, exportable + schedulable by email; year-end revenue projection for direction (target €4–5M). (05/27, 07/07)

## 4. Integrations map

| #   | Integration                                               | Direction / notes                                                                                                                                                                                                                                                                                                                                                         | Status                   |
| --- | --------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------ |
| 1   | **Mexal (Passepartout)**                                  | **REST API** (reversed from CSV/FTP on 07/07). Inbound: clients, agents, payment conditions, destinations, invoices, orders, products, exposure. Outbound: orders (+ account creation for prospects, together with the order). Agents API missing → manual code copy on hire. Contact: Mirko (Creosoft) — Fabrizio connecting him with ROMI. Dual-run sync design needed. | 🟡 in analysis           |
| 2   | **WooCommerce ×2** (events/stage-sales + books/marketing) | API (not plugin). Check Salesforce standard APIs suffice; CK/CS keys from Sabatino; dedup email+VAT; 2×1 promos = qty 2 @50%.                                                                                                                                                                                                                                             | 🟡                       |
| 3   | **DocuSign**                                              | AppExchange; envelope status tracking; three signed-doc types + quote template.                                                                                                                                                                                                                                                                                           | 🟡 awaiting purchase     |
| 4   | **Anticipay (ex CreditSafe)**                             | VAT lookup auto-filling registry + legal representative; must fire for ALL new accounts (not only at order); alert on invalid VAT; probably Italian VAT only (verify foreign skip). Timing decision (with Mexal integration per Pienissimo vs phase 2 per ROMI) 🔴 pending.                                                                                               | 🔴                       |
| 5   | **GLS**                                                   | Delivery confirmation events (book flow trigger). Greenfield.                                                                                                                                                                                                                                                                                                             | phase 2                  |
| 6   | **Teachable**                                             | Course-completion API (confirmed easy).                                                                                                                                                                                                                                                                                                                                   | phase 2                  |
| 7   | **Pienissimo Software SRL (Zoho)**                        | Orders containing the P-Pro product auto-pass to the software company (separate entity, keeps Zoho). Discriminator = product.                                                                                                                                                                                                                                             | 🟡 design                |
| 8   | **Gmail/Outlook**                                         | Native connectors, email + calendar sync — urgent (paper agendas).                                                                                                                                                                                                                                                                                                        | ✅ decided, to configure |
| 9   | **3CX + internal AI**                                     | Call recording → CRM → coaching insights. Status of 3CX commercial setup NEVER reported (open since kickoff).                                                                                                                                                                                                                                                             | 🔴 stalled               |
| 10  | **Meta/Google Ads**                                       | Acquisition cost + origin campaign on contact (feeds RFM panel).                                                                                                                                                                                                                                                                                                          | later                    |

## 5. Analytics & reporting requirements

- **Traceability chain both directions**: invoice ↔ order ↔ quote ↔ opportunity ↔ campaign ↔ lead — cascading IDs; blueprint acceptance criterion. (06/16)
- **RFM matrix rebuilt in Salesforce**: order-date base (not invoice date — annual billing falsifies), segmented per product line (courses / platform / PP), on the account page with acquisition cost + origin campaign. Replaces Fabrizio's SQL-on-Mexal. Dedicated workshop. (06/16)
- **No-show analytics**: acquisition-source tag per customer + no-show propensity per source + room-composition dashboards (fed by campaign check-in statuses). (05/27, 06/08)
- Dashboards: rep-filtered by default; manager cross-view; per-source opportunity counts incl. existing-client vs new-business split. (06/03)
- Reports exportable to Excel + schedulable by email. (05/27)

## 6. Security & visibility

- ~6 salespeople; sharing model mirrors the org chart (in survey). Default **restrict-then-widen**, never the reverse. Reassignment (dormant clients) manual now; automatic rules once Pienissimo defines dormancy thresholds (🔴 open since kickoff). Order edit lock post-invoicing with 1–2 admin exceptions. (06/03, 06/30)

## 7. Cross-cutting configuration decisions

- Italian translations for custom labels/states/guidance. (06/03)
- Terminology reference = Salesforce: lead → opportunity → quote → order. (06/30)
- Start simple: manual stage transitions, automate later. (06/16)
- Duplicate rules: forms email OR phone; WooCommerce email + VAT; lead↔account VAT/company matching on conversion. (06/16, 07/02)

## 8. What's already resolved (don't re-litigate)

Morris AI discarded (internal AI instead) · demo phase done · Zoho deadline = Oct 31 · NBA/Einstein parked (not licensed) · signature-gated QR approved by direction · Mexal multi-tranche invoicing confirmed possible (line-level due dates) · file-vs-API reversed to API · BLO codes retired · WooCommerce = API · one-bundle-per-order confirmed · ticket-trigger "contradiction" was terminology (3-stage lifecycle) · opportunity flow separation = **Record Types** (drill-me 07/13) · bundle data model = **junction, spread on the link**, so one product can live in many bundles (07/16) — `Parent__c` self-lookup retired · product master `anar_PIE_ricla.xlsx` decoded (07/23): `_ARTIP` A=product / Z=BLO rata / C=PACK bundle; the C/Z/BLO/PACK apparatus is **not migrated**; bundle classification = anno-solare→evento (dependent) + tipologia-bundle, rebuilt clean; **"anno solare" (bundles) ≠ "anno accademico" (tickets)**.

## 9. 🔴 Blocking decisions / inputs — chase these before the blueprint freezes

1. ~~**Lead/opty flow review** with Daniela (Elena's rewrite + recorded segment) — the last big unapproved design; postponed AGAIN past July 9, no news as of 07/13 → chase hard. (#19)~~ → ✅ **CONFIRMED in the 07/31 business review**; only configuration items remain (#59). See §10.
2. **Custom bundle demo** — ✅ built and passing in UAT 07/16 on the `BundleComponent__c` junction; accept/reject criterion (product-level stats via spread prices) is met, including one product in two bundles at different spreads. Now needs **showing to Pienissimo** + Andrea's effort estimate. (#13)
3. **Marketing forms + subdomain** answers from Matteo — blocking the whole marketing stream since 06/23. (#14)
4. **DocuSign purchase** closure. (#16)
5. **Anticipay timing** (with Mexal integration vs phase 2) + docs + foreign-VAT rule. (#21)
6. **Quote+contract signature flow** decision (Pienissimo internal). (#27)
7. **Key-users list** (never delivered since kickoff) and **3CX status** (never reported). (#1, #3)
8. **Data model workbook** kickoff: ROMI structure + Pienissimo field lists from Zoho. (#24) ⚠ **Must carry the 24/08 rule that `_ARCOD` is an opaque string** — codes differing by one leading zero are different products, and `Product2.Code__c` is a unique external id. See §13.6.
   8b. 🔴 **`Product2.Evento__c` is wrong against the client's own event list** — no `Happy Team` value although Happy Team is priced and sits in the Academy bundle at qty 2; `Camerieri` truncated; an invented `ND`; and the `Anno_Solare__c` dependency matrix has **no client source at all**. Fix before any product import. (#46, §13.2)
9. Pienissimo inputs still due: quote templates + real client emails (#26), form-links Google Sheet with hidden-source fields (#33), WooCommerce CK/CS keys (#22), dormancy rules (#8), notification-channel choice.
10. Feasibility confirmation: scope achievable by Sept 29 / Oct 31 with the current integration list — ROMI to re-plan and commit. (#4)

---

## 10. Update 2026-08-03 — multi-source sweep

Compiled 2026-08-03 from Slack `#tproj-pienissimo`, Gmail, Google Drive and Fathom, covering five sessions never folded into §1–§9: **07-14** Mexal integration, **07-16** bundle demo + order flow, **07-22** bundle + ticket flow, **07-29** follow-up temi aperti (no minuta circulated), **07-31** business review. Where this section contradicts §1–§9, this section wins.

### 10.1 Timeline — the date is 6 October 2026

Elena has published the same line in every weekly status since 26/06: **go-live 6 October 2026, focus on the WooCommerce + Mexal integrations**, with minor integrations deferred to a second phase. The §1 "Phase 1 by end September / Phase 2 by end October" framing predates that and is superseded — though the Zoho contract still expires **31 October**, so the dual-run window is now ~3 weeks, not a month plus. Elena's own 31/07 note: the go-live date "is starting to stop being good news given the timings." A **closing session is booked for Thursday 6 August, 15:00–17:00** ("Chiusura ultimi punti aperti"), and several client-side answers are due _before_ it.

### 10.2 What got approved

- **Lead/Opportunity flow — CONFIRMED (07/31).** Marketing converts leads into opportunities; tutors handle recalls through automatic tasks and dedicated states; qualified contacts bypass the early stages to speed up negotiation. The single largest unapproved design in the project is now closed. Remaining work is configuration: "qualificato da ricontattare" state, manual quote-creation button, mandatory expiry field at send, automatic alerts on day 2 and at expiry. Marco Montesi owes the preset validity timings per product category and business line.
- **Bundle — APPROVED (07/22–24).** Confirmed with Daniela: **invoicing is per elementary product**, never a lump sum. The bundle name becomes the description carried to Mexal; code and due-date references stay at line level. **Only administration** creates bundles in Salesforce; single products keep being configured in Mexal. Residual: Andrea's effort estimate, plus a real gap — nothing stops administration attaching an article incoherent with the bundle's category (manual attention only today).

### 10.3 Order flow — tranche, contracts, reports

- **"Rate" is renamed "tranche"** (custom object). Tranches are auto-built from **order-line due dates**: lines sharing a due date form one tranche. The full order goes Salesforce → Mexal with the tranche reference travelling **at line level**, not as an object. Mexal updates payment status per line; Salesforce aggregates upward to the tranche — Mexal never writes the tranche directly. At invoicing, **n Mexal invoices → n Salesforce invoices**.
- **Contract auto-generation is keyed to the product code, not the order status** — the Performance Plus contract and its logic (dates, status, total, invoiced, collected, overdue) fire off the product code, exactly as bundles do. "Tipi ordine" (bundle da palco, palco/performance) were floated to separate workflows and reporting.
- **Two standing reports**: _insoluti_ weekly (e.g. Monday) to sales + administration — invoices issued and unpaid with a due date before the check date, production removed from distribution; and _tranche in scadenza_ mailed to administration before month end for the following month. Both permanently available and refreshed, no manual launch.
- **Performance Plus** can originate from a stage bundle or from direct tutor entry. Marco's read — an opinion, not a certainty — is that stage-selling this service is now unlikely given the shift to a tutor-led consultative model; keep it as a supported case anyway.

### 10.4 Tickets & signature — DocuSign reversed

- **Asset generation rule**: every order containing an "evento" product automatically creates a **Campaign** (if absent) plus **one Asset per event article code** — including multi-event bundles and tutor-entered orders. Terminology settled: the **Asset is the record**, the **QR is a value inside it**.
- 🔴 **DocuSign is no longer certain.** On 07/22 Sabatino reported that, per his latest exchange with Daniela, DocuSign may be dropped and the current **paper process kept temporarily** (PDF printed, signed, handed over at check-in). Aurel proposed a middle path: paper signature with the scanned/photographed document uploaded to a **custom Community page**, avoiding the ~**€1.80–2 per document**, but needing human verification since no automated check on a PDF is possible. "Firma in link" was discarded — no legal/GDPR standing. Andrea flagged that some clients won't manage download → sign → re-upload and will arrive with paper regardless. **31/07: Sabatino must find a working solution by 6 August, otherwise prepare the printed-contract procedure.** Elena's ultimatum stands: no news = paper as-is. ⚠ The uncertainty touches **only the signature-collection step** — order/asset creation upstream and QR scanning/access control downstream are unaffected.
- **Credit notes** (upgrade of §2's licensing question into a real flow): administration creates the credit note and links it to **both the order and the order line** — line level matters for partial reversals on multi-event bundles. Credit notes on "evento" products **auto-set the matching Asset to Annullato**. Refunds are normally granted as credit toward future purchases rather than bank transfers, operated by the tutor. Not urgent, but Elena owes a dedicated diagram.

### 10.5 New workstream — WooCommerce checkout links (Salesforce → WooCommerce)

Decided 07/31, specified in `Integrazione_Salesforce_WooCommerce.docx` (Sabatino, 31/07). The tutor generates a checkout URL from the Opportunity that carries the Opportunity id, so the resulting order comes back attributable:

1. **Salesforce** builds `https://<sito>/checkout/?add-to-cart=<woo_product_id>&sf_opp_id=<opportunity_id>` (optionally `quantity[...]` and a `coupon`).
2. **WooCommerce** — a must-use plugin (`wp-content/mu-plugins/sf-opportunity-tracker.php`, deliberately _not_ `functions.php`) captures `sf_opp_id` into session + a 30-day cookie, writes it on order creation as meta `_sf_opportunity_id`, and re-exposes it through the REST API as `sf_opportunity_id`.
3. **Salesforce** reads `/wp-json/wc/v3/orders/{id}` with Consumer Key/Secret, matches the Opportunity by id, writes `WooCommerce_Order_Id__c`, Amount and CloseDate, and moves the stage to **Closed Won**, firing downstream automation.

Build list — Salesforce: `WooCommerce_Product_Id__c` on Product (populated per catalogue item), `WooCommerce_Order_Id__c` on Opportunity, the link-generator button with product/quantity pickers (Aurel), the order-read logic. Pienissimo: install the mu-plugin, generate REST credentials, hand them over, build the pre-filled email template (Sabatino), schedule the joint technical call (Sabatino), then end-to-end test (Aurel + Sabatino).

🔴 **Three decisions still open**: pull job vs WooCommerce webhook (webhook recommended for production); price source of truth — WooCommerce listino vs Salesforce negotiated prices via **dynamic one-shot coupons**; and whether the id travels in clear (guessable) or as a signed token.

### 10.6 Mexal — unblocked

**WEBAPI credentials were delivered on 15/07** by Mirko Merendi (Kreosoft): `https://services.passepartout.cloud/`, dominio **PIENISSIMO**, azienda **PIE**, dedicated user, password sent separately to Fabrizio. Mechanics agreed 07/14:

| Topic           | Decision                                                                                                             |
| --------------- | -------------------------------------------------------------------------------------------------------------------- |
| Source of truth | **Salesforce** for new records; **Mexal** for administrative edits; periodic realignment                             |
| Permissions     | Edit rights on the synced client registry restricted to admin users — sales must not alter it post-sync              |
| Sync strategy   | Scheduled **nightly GETs**, delta-only, keyed on "data ultima modifica"                                              |
| Invoices        | ~**2,300 invoices in 2025** → date filters + pagination, against 6 MB sync / 12 MB async callout limits              |
| Orders          | No repeated GETs (the id returns on create); instead a **"rinvio ordine" button** for errors/changes                 |
| Products        | Configured in Mexal; an **on-demand import button** (not only nightly) so new items are sellable immediately         |
| Agents          | Live in Mexal as **suppliers**, filtered by mastro — codes start with **610** for azienda "P"                        |
| Test env        | **None exists** → a test company must be created to validate POSTs and dummy orders without touching real accounting |
| Registry        | Add a field referencing the previous client code/VAT so **ragione-sociale changes** don't break history              |

Also fixed on 07/14: **zero-euro orders** (free tickets) stay in the CRM to fire the ticket-generation flow and are **not** pushed to Mexal; VAT is the primary client key and Anticipay currently validates only at order import, which today blocks Zoho→Mexal transfers on bad data.

### 10.7 Analytics — Data 360 ingestion path

Internal answer from Davide Bocchieri (29/06), not yet designed or shown to the client: the as-is chain (Mexal nightly CSV → FTP on Zoho Work Drive → Zoho Data Prep ETL → data warehouse → Zoho Analytics) maps onto Salesforce as **Mexal → Google Cloud Storage → Data 360 ingestion → transform → standard reports/dashboards over Data 360 objects** — external data usable for reporting without loading everything as CRM records. Licensing is covered via MC Growth. Transformation capability inside Data 360 has limits worth testing before committing.

### 10.8 🔴 Commercial dispute — out-of-contract scope

Elena has flagged the same red item in three consecutive weekly statuses: **GLS, Teachable and the Salesforce↔Zoho integration** (Pienissimo Pro orders belonging to **Pienissimo Software Srl — a different legal entity from this project's client**) were never discussed pre-sale, **do not appear in the contract**, and should be scoped and priced as a separate evolutiva, as agreed with Andrea G. Sabatino and Fabrizio pushed back, insisting Zoho was discussed, and escalated to Daniela. ROMI owes a quotation for the Salesforce↔Zoho build should it stay in scope. **Still unresolved on 03/08** — and it directly contradicts §4's integration map, which lists GLS and Teachable as ordinary phase-2 deliverables.

### 10.9 Other open threads from the sweep

- **Marketing partially unblocked**: the subdomain was created and the requested information delivered; ROMI-side ownership passed to **Fabrizio Mastracci**. Still waiting on Pienissimo's review of the **100+ form** Excel.
- **Data model workbook**: Sabatino committed on 07/22 to complete it within the following week — `Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx` in the `[Pienissimo] Fase Progettuale` Drive folder. Pienissimo owes the Zoho field lists for Account, Referente, Opportunity, Offerta, Ordine, Articoli.
- **Order-acceptance and contract procedure**: Marco Montesi + Elisa Migliano must settle it with Daniela and tell Elena **before Thursday 6 August**.
- **Accept/reject buttons inside the quote email** driving the Preventivo/Opportunity status: ROMI to assess feasibility and the risk of external clients mutating CRM data.
- **Event dates**: "Camerieri Venditori" 3 November or postponed to April; **Pienissimo Live 24–26 November** ticket-delivery lead time (60 days as-is — can it be pushed?).
- **Bundle code → WooCommerce is communicated manually, verbally**, by design, to keep flexibility close to events.

---

## 11. Update 2026-08-06 — closing session on open points

Compiled from the **06/08 "Chiusura ultimi punti aperti"** session (2h30m, Google Meet + Gemini notes), surfaced 07/08 from the Slack `#tproj-pienissimo` canvas. This is the session §10.1 anticipated but could not report on. **Where this section contradicts §1–§10, this section wins.** It is the most decision-dense meeting since 07/22 and the last substantive working session before the Italian August break — everyone returns ~**24–26 August**.

⚠ Source caveats: the Gemini auto-summary contains at least one outright error (it claims assets stay _Disponibile_ until use — Sabatino reversed himself 40 seconds later and kept _Assegnato_), and it credits admin/technical statements loosely — the operational authority throughout is **Elisa Migliano**, who runs the event infopoint herself and made the decisive corrections on invoicing and matching. Note also that **Fabrizio Mastracci, though on the invite, disconnected at 00:01:30** and contributed nothing. This section follows the transcript. **Return dates agreed in session:** Elisa 17 Aug · Aurel 24 Aug · Sabatino 25 Aug (asks to be booked from the 26th) · Fabrizio Paganelli ~31 Aug · Andrea Parmeggiani third week of August. Working window: **26–29 August**. Full detail: [`results/2026-08-06-chiusura-punti-aperti.md`](results/2026-08-06-chiusura-punti-aperti.md).

### 11.1 Signature — DocuSign is settled, split in two

§10.4's 🔴 "DocuSign may be dropped" is **resolved**, by splitting the question:

- ✅ **Quotes / contracts → DocuSign is IN.** Flow: email with a **link, not buttons** → landing page showing preventivo + contratto + condizioni generali (**a single PDF**) → client clicks **Accetto / Rifiuto** → reject sets the quote _Rifiutato_; accept sends the documents **via DocuSign** → signature flips the quote to _Accettato_ → **the order is generated automatically**. The quote goes out while the opportunity is _in trattativa_, and **the 5-day validity starts there**; once it lapses the opportunity sits in _in attesa accettazione_ and **the same landing page still works** — the client can accept weeks later and the flow proceeds unchanged. ROMI's reason for rejecting Elisa's in-email buttons: _"noi non abbiamo controllo su quello che mandiamo a livello di email, dobbiamo per forza rimanere sul CRM."_
- ✅ **Ticket / participant documentation → DocuSign is OUT.** Elena: _"la firma digitale c'è solo per i preventivi."_ Participants sign **on paper** at check-in. The planned "mancata firma digitale" edge case was struck from the design.

This also **kills the §10.9 accept/reject-buttons-in-email idea** — the landing page replaces it, and with it the risk of external clients mutating CRM data directly.

### 11.2 Order and opportunity state models

- ✅ **Order states: Ordinato → Fatturato → Incassato.** The old **"Chiuso acquisito" is deleted** (Fabrizio Paganelli: _"non serve più"_). 🟡 A fourth state **_Perso_**, tied to credit notes, was floated and left undecided (_"Non lo so come funzionerà"_), and Elena flagged the set as thin: _"mi sembrano troppo pochi"_.
- ✅ **Opportunity goes Closed Won only when the order reaches _Incassato_** — payment closes the opportunity, not signature. This binds §2's "closed-won driven by payment" to an explicit state.
- ✅ **Performance Plus opportunities must be typed by the tutor at creation** — **attivazione** vs **rinnovo**, mandatory and manual, because contract generation depends on it.
- ✅ **Service start/end date belongs to the Strategist, not the contract.** Signature ≠ service start; clients queue days-to-weeks (Marco Montesi). The department head enters the real start date at kick-off. ROMI to build a **banner/alert or email when the start-date field is empty**.

### 11.3 Tickets and assets — the state machine, final as of 06/08 and queried again on 19/08 and 20/08

| State                           | Trigger                                                       |
| ------------------------------- | ------------------------------------------------------------- |
| **Ordinato**                    | The order lands (e.g. from WooCommerce); the asset is created |
| **Disponibile**                 | The invoice carrying that order line is **collected in full** |
| **Assegnato**                   | Documentation + QR code emailed to the named participant      |
| **Utilizzato / Non utilizzato** | Set by the QR scan at the event                               |

_Assegnato_ was nearly dropped once signature left the ticket flow; **Sabatino kept it for reporting** — _"ci fa statistica per capire quante persone hanno il biglietto nelle mani."_

🔴 **Queried 19/08, and not yet resolved.** A new `Flusso Biglietti.drawio` appeared in `[Pienissimo] Fase Progettuale` on 19 August, drawn by Elena Spini. It draws the status row with **seven boxes**, adding **`Rinuncia`** — annotated _"avviene nella comunicazione dei partecipanti o accetta o rinuncia"_ — as a box distinct from `Annullato`. Until 19/08 the record treated _rinuncia_ as loose prose for `Annullato`; on this drawing they are two different moments, the first when the referent declines at the participant-list request, the second on a name change or credit note. The same file adds an admin-only **`Aggiornamento Incasso`** button that moves an asset **backwards**, `Disponibile → Ordinato`, when an amount was booked against the wrong tranche (#91). ⚠ **No minute, recording or message accompanies the drawing**, so nothing here is agreed — the picklist must not be reconfigured on it. See #74, #91.

🔴 **Escalated 20/08 — it is in the master now.** `Flows & Objects.drawio` was re-decoded on 20 August at its 15:36 UTC version and the seven-box row **has been folded into the master file**, on the `Flusso Biglietti` page, with the same annotation — as has the `Aggiornamento Incasso` button. `Rinuncia` is therefore no longer confined to a side drawing: it now sits in **the file the requirement register is validated against**. The register was still not changed, because the edit remains unminuted, but the gap between the register and its own source document is now real. A **new question** was drawn beside the button the same day: _"Scadenziario MEXAL - Check con Andrea. Capire se da fattura NON pagata (Scadenziario) è possibile aggiornare ASSET allo stato prima"_ — i.e. whether an **unpaid** Mexal invoice could drive the same reversal automatically, which would make it an integration behaviour rather than a button (#92). There is a forum for it: the client-facing **Mexal review of Wed 26/08**. ⚠ Elisa Migliano's asset meeting, called for 20/08, left **no recording, no canvas entry and no message**; whether it ran is unrecorded. See #74, #91, #92.

⚠ **The availability rule in §10 was ambiguous; the agreed wording is "fattura pagata a livello di rata/tranche".** Elisa: _"quel biglietto è disponibile quando la fattura con la quale l'ho fatturato deve essere integralmente pagata, tutta pagata."_ Partial payment releases **nothing**. Order lines are grouped into tranches by **due date** (events 1+2 → tranche 1 at 31 Jan, events 3+4 → tranche 2 at 28 Feb, …); each tranche is invoiced separately, and when _that_ invoice is fully collected _those_ tickets go Disponibile. ⚠ Critically, **tranche composition follows customer payment convenience, not events** — _"ci sono tot rate che vengono suddivise sulla base della gestione del cliente, non sulla base dell'evento"_ — so an event's ticket can sit behind unrelated items in the same invoice.

**The invoice must arrive in Salesforce, and the match is on order-line number — not date, not product.** Two candidate keys were tested and killed in session, both by Elisa:

- **By date** — fails because the tranche date is the _presumed collection date_ and Pienissimo invoices **in advance** (tranches due 31 Jan are invoiced in early January).
- **By product** — fails because _"un tutor può mettere anche lo stesso codice due volte nello stesso ordine"_.

The Mexal invoice carries **cliente, numero documento, riferimento numero d'ordine, codice articolo and numero di riga d'ordine**; the match is on **numero di riga d'ordine**, on Elisa's principle: _"è bene lavorare su elementi che sono nascosti ai tutor."_ Aurel suggested a "lines paid" signal would suffice without the invoice; **Elena overruled** — the invoice is required for the agreed reporting logic.

Also decided:

- ✅ **A Mexal event product auto-creates the matching Salesforce Campaign** on the nightly sync, so attendance indexes against the campaign at scan time.
- ✅ **Ticket type becomes a picklist on the product record** (Gold / Silver / Executive …). Precise position: each type **already has its own product code** (Camerieri Venditori Silver ≠ Gold), but a code is not reliably filterable, so Elisa agreed to add the field — _"mettiamo un campo in anagrafica, un menù a tendina tipo biglietto"_. Fabrizio Paganelli additionally adds an **event flag** (distinct from the existing bundle-eligibility flags).
- ✅ **A multi-event bundle auto-creates one asset per event.**
- ✅ **Participant data collection**: the buyer — always the company owner who paid, and initial holder of **all** the tickets — receives a landing page with one row per purchased ticket and enters **name, surname, email and phone** per participant → Salesforce links contact to asset, **creates the contact if absent**, adds a **Campaign Member**. Each participant then receives their own QR document and prints it. ⚠ ROMI's assumed "choose your event" step is **deleted** — Sabatino: _"No, non scelgono mai loro. Noi gli diciamo cosa devono fare."_
- ✅ **Two distinct edge-case paths — do not conflate them.** _Name change **before** the event_: a button on the account lists that account's assets; cancel the old name, enter the new one, **a new QR is generated** (the document prints participant name and event above the code) and updated documentation is emailed **to the new person's address**. _Substitution or missing documents **at** check-in_: staff verify ticket + order + payment at the infopoint, the attendee **re-signs the paper form**, staff key the data in — **no QR is issued in this path**. The commonest case is not substitution but people who never printed or never received the email; Elisa named a live root cause — clients who had **unsubscribed from marketing email** stopped receiving tickets, _"un cane che si mordeva la coda"_.
- 🔴 **The manual path has an unclosed tracking gap**: a hand-keyed substitute may never be recorded as Campaign Member with the ticket marked used. Elena raised it; Elisa waved it off on staff competence. **Campaign Member handling for manual entries is still undesigned** — and attendance/no-show analytics is a stated project goal.
- ✅ **Credit notes**: a button at **order level** selects the order line(s) to reverse, partially or fully; for _evento_ products it also cancels the linked **asset**.

### 11.4 Bundles — duplication removed

✅ **Bundles are created only in Salesforce, only by administration**; single products keep coming from Mexal. The previously-planned duplication for stage sales vs tutor recall is gone — that distinction now rides on the **Opportunity typing**. ✅ Confirmed again: **no per-bundle composition validation**. Precise scope — two product-level flags **do** exist (bundle-eligible, bundle-only, confirmed by Aurel when Fabrizio Paganelli challenged the point); what does **not** exist is validation that an eligible product belongs in _this particular_ bundle. The §10.2 gap is therefore **accepted, not fixed**.

### 11.5 WooCommerce — webhooks, and a build start date

- ✅ **Integration is via Webhooks**, decided against polling. This closes the first of §10.5's three open decisions.
- ✅ **"Crea link" button on Opportunity for the "Recall tutor" opportunity type**, generating the checkout link carrying the Salesforce Opportunity id, emailed to the client.
- 📅 Credential exchange and payload testing start **26 August** (Sabatino + Aurel).
- 🔴 §10.5's other two decisions — **price source of truth** (WooCommerce listino vs Salesforce negotiated prices via one-shot coupons) and **clear-text vs signed opportunity id** — were **not** discussed and remain open.

### 11.6 Data quality and migration

- ✅ **VAT validation moves into Salesforce and runs at the FIRST order of an account**, not at account creation. The as-is runs pre-invoicing in Mexal: read the order's VAT, check the Mexal registry, and if absent call a **business-information service** returning ragione sociale, address, PEC and legal representative — a registry _"corretta al 99,5%"_. **Elisa proposed relocating the call to Salesforce at order generation**, writing the official data straight into Salesforce _"per cui quando Salesforce passa i dati a Mexal siamo sicuri che i dati sono già puliti"_; Elena: _"Questo mi piace molto."_ Same rule for WooCommerce orders. Elisa's cost argument: free events draw 3,000–6,000 registrants (6,000 at Food Marketing last year) of whom perhaps 250 buy. An already-checked account carries a **"consolidato" flag** and is never re-checked; failures send a **notification email to an administration address Pienissimo will supply**; a **manual re-check button** sits on both order and account (account-side manual, same API). Today a failed VAT blocks order generation in Mexal and admin phone the client to fix it by hand. ⚠ The provider is **not named unambiguously** — the audio garbles it; prior meetings say **Anticipay**, **CreditSafe** also appears. Elisa confirmed the service is **already live at Pienissimo** and she can hand over the references. Technical call with **Andrea Parmeggiani** (`a.parmeggiani@pienissimo.pro`), third week of August.
- ✅ **Partita IVA becomes mandatory on the live-stream lead forms** — accepted knowing free-event registrants will enter junk ("00"), corrected at payment time. The order-time validation above is what actually catches it.
- ✅ **Migration volumes corrected**: ~**17,000** records in the Zoho client registry, of which only ~**8,500** are real clients with a registered ragione sociale; the rest is deleted before import. The operative cleanup filter is the **Mexal client code** — _"andremo a caricare solo i clienti che hanno il codice cliente Mexal."_ _(This supersedes §1's "~6,000 leads/accounts vs ~7,500 paying clients".)_
- ✅ **Field mapping keeps the original Zoho labels** in the shared workbook. The client module holds ~**150 fields of which about a quarter are used**; Pienissimo lists only what is worth moving, and Aurel maps at insert time after a **joint field-by-field call**. Mapping was ~95% done in session, promised for the next day. 🟡 **Lead and Referente/Contatti are the exception** — Elisa declined to do them alone (_"non sono sufficientemente competente"_); to be done three-handed with Sabatino and Marco. 🟡 **Asset fields deliberately deferred** until the flow review: today Pienissimo hold **evento/edizione, anno accademico, anno di competenza** (the last drives the ticket "magazzino" movement).
- 📅 Andrea Di Cicco sends a file of open **Mexal field-mapping questions**; Elisa answers, escalating to Kreosoft if needed.

### 11.7 Marketing and leads

- ✅ **Event communication funnel automates at 60 days before the event** (30–60 day window, to cut no-shows), driven by account tags + event date, auto-sending the participant-data link. Multi-event bundles get **per-event** communications, each on its own countdown — not all at once.
- ✅ **Trigger design**: a **nightly job** reading the Campaign start date and selecting accounts holding ≥1 ticket for that event at start-date − 60 days. The funnel keys off a **tag** applied in the CRM to accounts that have paid and hold tickets.
- ✅ **The per-participant QR email is sent from Salesforce, not marketing**; only the opening funnel communication is marketing-side. 🟡 **Who hosts the participant-data landing page is undecided** (Salesforce community vs marketing platform).
- 📅 Dedicated marketing-funnel meeting after **17 August** with **Rebecca Marmo** (`rebecca.m@pienissimo.com`, owns the ticket funnels), Marco and Matteo. Rebecca joins **all** flow/field/ticket calls from now on. Sabatino wants **both** ready-made funnels pointed at tickets. ➖ The 100+ marketing-form review was **deprioritised by the client** in session.
- 🟡 **Lead routing**: today Zoho round-robins one lead per tutor and Marco says it no longer works. Agreed direction is **queues by service type and/or geography** with automatic assignment. ⚠ **Load-based automatic assignment is not available on their licences** (a Case-oriented capability), so the practical answer is **rules + mass transfer** — select many leads, reassign in two clicks. **Marco owes the concrete desiderata** once he has seen the real platform.

### 11.8 🔴 Programme and the commercial dispute

- ✅ **Daniela approved the Phase 1 / Phase 2 timeline** as sent — Sabatino: _"l'ha vista tutta, mi ha dato l'ok, non mi ha chiesto niente."_
- 🔴 **But she was never told the scope dispute exists.** Sabatino, 02:24:17: _"Tutto questo è pienissimo pro, però **Daniela non sapeva questa informazione qui**, quindi tocca rifare un altro giro, ma questo giro me lo faccio dopo le ferie."_ Her approval therefore cannot be read as scope or budget acceptance, and the correcting conversation is deferred to after the holidays. The §10.8 dispute — **GLS, Teachable and the Zoho integration for Pienissimo Pro orders (Pienissimo Software Srl)** — still needs _"valutazione economica contrattuale con Daniela per definire se il lavoro rientra in una fase aggiuntiva quotata o potrà essere gestita internamente da Pienissimo."_ Elena raised it; **Sabatino admitted he had not read the minuta** flagging it (_"Io non l'ho nemmeno letto quello, ho preso direttamente il link"_). Fourth consecutive meeting/status carrying this item. **Risk: the timeline approval gets cited later as scope acceptance.** No Phase 2 cost/effort estimate exists — explicitly deferred to "on return from holidays".
- 🔴 **Schedule risk is now concentrated in one week.** Sabatino, Aurel and Andrea Parmeggiani are out until ~24–26 August. The WooCommerce webhook build, the VAT-service integration, the Zoho mapping, the asset-flow review and the marketing funnels **all** start in the final week of August — against a **6 October go-live** and a **31 October Zoho expiry**. Elena in-session: _"a voi scade il contratto di Zoho."_
- 🟡 **The asset/ticket flow still needs a dedicated review** — both Elisa and Elena said it is not fully specified. Meeting after 17 August, Rebecca included. Sabatino's own prediction: _"vedrai che anche dopo lo sviluppo esce qualcosa che tocca cambiare."_

---

## 12. Update 2026-08-14 — document sweep, no meeting

Compiled from a full sweep of Gmail (67 threads back to April), the whole `[Pienissimo] Fase Progettuale` Drive folder, Slack and Fathom. **No meeting took place** — everything here comes from documents that already existed and had never been read. **Where this section contradicts §1–§11, this section wins.**

### 12.1 🔴 Development on Fase 1 ends 10 September, not 6 October

`Pienissimo_Project Plan.pptx` (Elena Spini, 10 July, in the Drive project folder) sets the full milestone chain, and had never been opened:

| Date             | Milestone                                     |
| ---------------- | --------------------------------------------- |
| **10 September** | **Fine sviluppi Fase 1**                      |
| 25 September     | Approvazione Soluzione 1                      |
| 6 October        | **GO-LIVE Fase 1**                            |
| 24 October       | Fine sviluppi Fase 2                          |
| 31 October       | Approvazione Soluzione 2 · Zoho expires       |
| **9 November**   | **GO-LIVE Fase 2**, then post go-live support |

The 6 October everyone quotes is **go-live**; UAT, fine tuning, bug fixing, training and the ~1 September data import all sit before it. With the team back 24–26 August that is **about two weeks of build**. **The 9 November Fase 2 go-live appears in no meeting record, tracker or recap.** ⚠ The plan is dated 10 July and may have been revised — confirm with Elena before planning against it.

### 12.2 The phase split is in ROMI's own plan, and it cuts both ways

The same deck lists **Fase 1**: WooCommerce → SFDC · Mexal ⇆ SFDC · Anticipay (ex CreditSafe) → SFDC. **Fase 2**: GLS → SFDC · Teachable → SFDC · Ordini Pienissimo Pro → Zoho Pienissimo Software SRL.

It supports ROMI's "separate phase" position. It does **not** support "outside the project" — the three appear in ROMI's own plan as scope, and that plan is what Sabatino says Daniela approved. See §12.3.

### 12.3 The client put the three disputed items in writing on 11 June

`Salesforce - Requisiti e Domande per Elena (16-06-2026).pdf` — Pienissimo's own requirements paper, seven pages, absent from every tracker until now. §2.9 lists **GLS** and **Teachball** under _"Integrazioni richieste"_; §2.7 describes **Pienissimo Pro** with _"instradamento diretto alla Software"_; **question 10** asks about GLS and Teachable, **question 11** about routing Pienissimo Pro to the software team.

⚠ **This does not decide the dispute and must not be presented as if it does.** 11 June is _after_ the 27 May kickoff, so it says nothing about the pre-sale conversation ROMI's position rests on. It does explain why Sabatino and Fabrizio are confident, and it means the argument cannot be won by asserting the topics never came up. The deciding question is narrower: **were they in the contract.** The pre-sale record is not in Aurel's mailbox — his earliest Pienissimo mail is 24 June, a month after kickoff.

The same document is the origin of **"rinuncia al servizio"** (an internal open point owned by Fabrizio Paganelli) and of a still-unanswered question on whether to introduce a **Prospect** state (#90).

### 12.4 🔴 The ticket-release key is missing from the Mexal mapping

`Integrazioni pienissimo.xlsx` — Kreosoft's completed field mapping, answered by Mirko Merendi on 11 August — defines **Get Fatture** as `numero_fattura`, `data_fattura`, `codice_cliente`, `codice_agente`, `note_testata`, `codice_prodotto`, `quantita`, `prezzo_unitario`, `sconto`, `totale_riga`, `aliquota_iva`, `codice_pagamento`, **`numero_ordine`**.

**There is no order _line_ number.** §11 fixed ticket availability on _numero di riga d'ordine_ because Elisa killed by-date and by-product — the latter precisely because a tutor can put the same code twice on one order. The order number alone cannot separate those lines.

The data exists at source (the per-document call returns the lines), so this is a **mapping gap, not a Mexal limitation**. **Raise it at the 27 August call.** Until then ticket release is unimplementable as specified (#75).

Other mapping facts now known: three calls nobody had recorded — **Condizioni pagamento** (p.122, daily), **destinazioni / Indirizzi-spedizione** (p.180–188, _"da verificare"_), **ordini** (p.146); `totale_riga` is **not returned** and must be computed as (qta × prezzo) − sconto; `Get Scoperto` carries `stato_pagamento` (`P` = paid, empty = unpaid) and is the better payment-state source; agents filter on code prefix **610**; order **serie 1 in production, serie 10 for tests** — a test lane inside the production company, not the test company that was asked for.

### 12.5 State machines — the register was right; two gaps remain

`Flows & Objects.drawio` was decoded in full. **The requirement register's extracted state machines match the current diagram** — six asset states including `Annullato`, the tranche states, the `preventivo scaduto → In attesa di accettazione` rename flagged as a retired label, and `CHIUSO/ACQUISITO` documented as a deliberate Order/Tranche **name collision**. No re-extraction was needed.

Two real gaps were found:

- 🔴 **`order.states` still reads `[CREATO, CHIUSO/ACQUISITO]`** — the diagram's values, not §11.2's `Ordinato → Fatturato → Incassato`. **Nobody has said whether `Incassato` is `CHIUSO/ACQUISITO` renamed or a different milestone**, and the tranche rule still depends on the old name. Now marked `status: conflict` in the register, owner Elena Spini. **Must close before Order or Tranche is configured** (#69, #50). **⚠ Updated 20/08 — the diagram moved, the question did not close.** `Flows & Objects.drawio` now **draws** `Ordinato · Fatturato · Incasato` (one `s`, as drawn) on the LEAD-OPTY page as a new `ORDINE` block and again on the Ordini page, with the rule _"Status Order == Incassato >> Aggiornamento dell'Opty in **Chiusa Vinta**"_ — confirming that the Opportunity closes on payment, not signature. **But it did not strike the old values**: `Order Status SF == CHIUSO/ACQUISITO` and `== CREATO` remain on the Ordini page and the tranche rule still sends the first tranche to `CHIUSO/ACQUISITO`. The source now carries **both vocabularies at once**, which removes the excuse that the drawing simply predated the decision — and still does not say whether the two are the same milestone. Only three states are drawn; **no `Perso`** (#85). The register was deliberately left unchanged: the edit is unminuted.
- ✅ **`opportunity_types` was missing `Plus + Attivazione o Rinnovo`** — added.

⚠ **Naming:** the asset cancellation state is **`Annullato`** in both the diagram and the register. Elena's `PIENISSIMO - Project Status.docx` and the client's June document both call it _"rinuncia al servizio"_. **Build `Annullato`**; the prose is the outlier.

📌 The register recorded both diagrams as modified **31 July**; Drive says **6 August** (DGM-2) and **4 August** (DGM-1). Provenance dates corrected in the register, `README.md`, `REQUIREMENTS.md` and `REQUISITI.it.md`. The extracted content was verified against the current versions and did not change.

### 12.6 The restart calendar is fixed

**19 Aug** marketing funnels, both now ticket-focused · **20 Aug** asset flow, requested by Elisa because _"ci sono delle cose di cui non abbiamo mai parlato"_ · **25 Aug** Anticipay with Andrea Parmeggiani · **27 Aug** WooCommerce webhooks and credential exchange.

⚠ **Two of the four are design discovery, not build.** Both internal ROMI follow-ups (10 and 17 August) were cancelled on 7 August, so there is no checkpoint before the 19th.

### 12.7 People — the April org chart resolves four gaps and adds one

`Organigrammi Pienissimo (EV - SW) (APRILE 26).pdf`: **Matteo = Matteo Distaso, Responsabile Marketing** — holder of the #14 blocker, surname unknown until now · **Sabatino Rinaldi = Growth Manager** · **Fabrizio Paganelli = Responsabile Amministrazione**, with Elisa Migliano in Accounting under him · **Rebecca Marmo = Content Creator**, not a decision-maker although two designs are parked pending her call.

New: **G. Lanzetti is CEO of both Pienissimo Srl and Pienissimo Software Srl**, with Daniela Morgese General Executive of both — and he appears in no meeting record. ⚠ **Andrea Parmeggiani works for Pienissimo Software Srl**, the entity at the centre of the scope dispute, while being the named technical contact for a Fase 1 integration.

### 12.8 Other items raised

- **#88 NEW** — the **Zoho import template is a ROMI deliverable** with no prior tracker row, and the only migration item ROMI owns. Gates the ~1 September import.
- **#89 NEW** — `BigliettoPdfQueueable` fails at runtime: _"Callout not allowed from this future method"_ (sandbox mail, 17 July). This is the mechanism behind "17 envelopes sent, 0 QR codes generated" in the 03/08 org check. The class is in the org but not in `force-app/`.
- **#90 NEW** — whether to introduce a **Prospect** state, open since 11 June.
- **#49** — the WooCommerce spec was read in full. It closes with **five** points to agree; the trackers carried two. Newly recorded: the **URL parameter name** and the **ID format**. Coupons are **excluded from phase 1**, which settles the price-source question in favour of the WooCommerce listino.

### 12.9 ⚠ Data hygiene

Three project artifacts use **real customer data** as worked examples: the design diagram (`SO_Ordine Nr. SO-72216 … DUOMO 2.0 SRL`), the Mexal mapping workbook (a full client registry record with VAT, address, phone, email and PEC), and the contents of `01 Documenti forniti dal cliente/Documenti inviati ai clienti/`. None of those values may enter `notes/`, these recaps, or `site/`.

---

## 13. Update 2026-08-24 — the `Prodotti e Bundle` workbook, read at last

**Source:** `Prodotti e Bundle.xlsx`, Fabrizio Paganelli → Elena Spini, 2026-08-07 12:17 CEST, forwarded 2026-08-18, **opened 2026-08-24**. A copy now lives in the repository root beside `anar_PIE_ricla.xlsx`. Decode: [notes/The Prodotti e Bundle workbook.md](../notes/The%20Prodotti%20e%20Bundle%20workbook.md). ⚠ **It carries real list prices — private repo only. Never into `notes/`, these recaps, or `site/`.**

No meeting produced this section. It is a client document that answered four questions and was not read for seventeen days.

### 13.1 The prices arrived — #87 resolved, #42 not

`Lista Prodotti` holds **29 articles across 9 events, with `Prezzo Listino` populated on every row** — the client's own registry export. That closes **#87**.

It does **not** close **#42**: UAT still holds the `[PLACEHOLDER …]` numbers. The input arrived, the load has not happened, and until it does every price-bearing output stays internal.

⚠ **Coverage is partial and it bites the demo.** There is **no bundle price anywhere** — `Esempio di Bundle` shows composition only, and `PACK-93` carries no price. So a bundle still cannot be demoed at a number Pienissimo would recognise, and **#13 stays short of what it needs**.

### 13.2 🔴 The event list is eleven events, and the built picklist is wrong

`Lista Eventi` is **11 events in 4 types**, against the 7-event seed the register has carried since 23/07. It also carries a `tipologia evento` column nobody asked for and no field exists for: `a pagamento` (7), `a pagamento/gratuito` (Food Marketing Festival — attendable both ways), `gratuito` (Sold Out, Tour), `annullato` (**Golden Numbers**), `in fase di ridefinizione` (**Pienissimo Intensive**).

**Golden Numbers and Pienissimo Intensive appear nowhere else in this project's entire record.** Neither has articles, consistent with their state. Whether either belongs in the picklist is undecided.

🔴 **"Happy Team sells nothing" is a misreading, and it put a hole in the build.** The 23/07 transcript says _"c'è Happy Team, ma durante l'Happy Team non vendiamo niente"_ — **we don't sell _during_ Happy Team**. It was recorded as "Happy Team has nothing to sell". The registry disagrees: `CS-00154 HAPPY TEAM` is priced, has a complimentary twin, and is **a component of the Academy bundle at quantity 2**.

`Product2.Evento__c` is a **restricted** picklist and has **no `Happy Team` value**. A Happy Team article therefore cannot be classified, and the asset it generates has no event. Two further built values do not match the client's names — `Camerieri` (truncated from _Camerieri Venditori_) and `Odb Live` — plus an invented `ND` with no counterpart in the client's list. Values are supposed to be re-created clean from Fabrizio's lists, so his spelling governs.

⚠ **The `Anno_Solare__c` → `Evento__c` dependency matrix has no client source.** It is already built with a specific mapping — FMF on 2026+2028, Mastery on 2026+2027, Pienissimo Live on 2026 only. **The workbook has no year column at all**; the only year in it is the literal `2026` inside the six Tour article names. The controlling half of the mechanism #46 specifies is ROMI guesswork. Ask Fabrizio which events run in which calendar years.

### 13.3 Tier vocabulary settled — `Silver` and `Dinamond` both die

The registry's real tiers are **`EXECUTIVE`, `GOLD`, `DIAMOND`**. Food Marketing Festival carries all three; Camerieri Venditori carries `EXECUTIVE` alone; the other seven selling events carry none.

So both contested values are wrong. **`Dinamond` is `Diamond` misspelt** — the unminuted 20/08 diagram edit was a typo, not a new tier. **`Silver` exists nowhere in the registry**, and the minuted 06/08 line _"camerieri venditori Silver ha un codice diverso da camerieri venditori gold"_ names two tiers for an event that has neither. The example was illustrative and was read as literal.

⚠ **Tier is not a uniform attribute.** Seven of nine selling events have none, and only one event has more than one. A three-value restricted picklist on every product would be mostly blank and would invite an admin to invent a tier.

**#76 stays open, because the field does not exist.** `Lista Prodotti` has four columns — `LIVELLO_6`, `_ARCOD`, `Articolo`, `Prezzo Listino`. No ticket type, no event flag. Tier is still readable only by parsing the article name, which is the exact practice #76 and #47 exist to end.

**The build is ahead of the record again:** `Product2.Genera_Biglietto__c` and `Solo_Bundle__c` already exist in `force-app`, with nothing upstream to populate them.

### 13.4 A bundle is two levels deep, and the junction is flat

`Esempio di Bundle` is the first whole bundle the client has ever shown:

```
PACK-93   ACADEMY 2026 - UN ANNO CON PIENISSIMO (NUOVI)
  BLO-0299  BLOCCO I    → 2 articles, qty 1 each
  BLO-0300  BLOCCO II   → 2 articles, qty 2 each
  BLO-0301  BLOCCO III  → 1 article,  qty 2
  BLO-0302  BLOCCO IV   → 1 article,  qty 2
  BLO-0303  BLOCCO V    → 1 article,  qty 2
```

The five `BLO-` rows are **filled green in the source file** — the client formatted them as the grouping level deliberately. This confirms the 23/07 decode of `anar_PIE_ricla.xlsx` (`_ARTIP` **A** = product, **Z** = `BLO-`, **C** = `PACK-`) from an independent document for the first time.

⚠ **ROMI decided on 23/07 not to migrate the C/Z/BLO/PACK apparatus.** The client's 07/08 deliverable describes its target bundle model **in that same apparatus**, two weeks later.

**The middle level is the tranche — the sheet's own headings say _"i componenti delle tranche"_.** That gives **#50** a problem the register does not currently see: this grouping exists **in the catalogue, before any order**, with its own article code, whereas #50 derives a tranche from **order-line due dates after the sale**. Two things, one name. **Decide which before building `Tranche__c`** — it sets whether the object is created at import from `BLO-` codes or at order time from due dates.

**`BundleComponent__c` is a flat junction** (bundle → article, with a per-bundle `Spread_Price__c`). It cannot currently express `PACK-93 → BLO-0300 → CS-00003` at all. Either the blocco collapses into a field on the junction or it becomes a record. Undecided.

**Quantity is per blocco, not per bundle.** This one bundle yields **twelve tickets across seven articles**. Any asset-generation rule assuming one asset per component line is wrong (#53).

### 13.5 🆕 #93 — the client wants bundle components to carry their price

The sheet draws `PACK-93` **twice**, and the two headings are the whole request: `BUNDLE COME SONO ADESSO` _(i componenti delle tranche sono articoli omaggio)_ versus `BUNDLE COME LO VORREMMO` _(… articoli non omaggio)_. Same bundle, same five blocchi, same quantities — only the component codes change, each `OMAGGIO` swapped for its priced twin.

**One does not swap:** `CS-00002 SOLD OUT OMAGGIO` stays complimentary in both, consistent with Sold Out being an `Evento gratuito` with no priced article at all. So the rule is not "nothing is free" — it is "a component that _has_ a price should carry it".

**No stated reason.** The mail has no body and the workbook no comment. The revenue-attribution reading is plausible but is **ROMI inference — do not present it back to Pienissimo as their reason.**

⚠ **This may already be built. Do not assume it is.** `BundleComponent__c.Spread_Price__c`, `Bundle_Selling_Price__c`, `Spread_Total__c` and `Spread_Variance__c` exist for exactly this purpose. **But they are not the same mechanism:** the client asks to change _which article code_ sits in the bundle; ROMI keeps the code and attaches a spread price to the junction. Same revenue answer, **different data** — and which code Mexal receives, and which one an asset is generated from, is a different question.

Also unresolved: the components' list total is not the bundle price (none was supplied), and the swap uses **base** articles, never the `AGGIUNTIVO` ones, even where a blocco takes quantity 2 — so what `AGGIUNTIVO` is for remains unexplained.

### 13.6 ⚠ `_ARCOD` is an opaque string — a rule for the September import

Three code shapes coexist in one 29-row sheet: `CS` + 6 digits (`CS000114`, 9 of them), `CS-` + 5 digits (`CS-00001`, 18), `CS-` + 4 digits (`CS-0118`, 2). There is no rule behind which article gets which.

**Two pairs differ only by a separator or a leading zero:**

- `CS-00061` and `CS-0061` — **different events, different prices**, one leading zero apart.
- `CS000058` and `CS-00058` — the priced and complimentary twins of the same product, separator apart. Merging them destroys the exact distinction **#93** turns on.

`Product2.Code__c` is `unique`, `externalId` **and `caseSensitive=false`**, so a normalising import does not fail cleanly. It either **overwrites** a product silently, or throws an opaque duplicate-value error **at load time** — around the ~1 September import, far from the transform that caused it.

**The rule: match `_ARCOD` byte-for-byte. No trim, pad, separator-strip or case-fold, in any import mapping, matching rule, dedup or Mexal reconciliation.** If a readable form is needed, carry it in a separate field and never key on it. This binds the **import template (#88)** and the **data model workbook (#24)**, both still being written and both cheap to get right now.

### 13.7 The Tour is six articles, one per city

Padova, Brescia, Milano, Pescara, Roma, Catania — six codes, all free, each named `TOUR PIENISSIMO 2026 <CITTA>`. One event, six saleable instances, with **the year and the city readable only out of the name string**. That bears on Campaign auto-creation (#77) — six products for one event — and on `Evento__c` carrying a single `Tour` value.

### 13.8 Still owed

The 22/07 session paired the workbook with an action on Aurel Mrruku to **attend a review meeting on the anagrafica prodotti after receiving it**. The file arrived on 07/08. **The meeting has not happened.** #46, #48, #76 and #93 all want the same forum: the **26/08 client Mexal review**, where Fabrizio Paganelli is an invitee and which is the first client-facing session since the workbook landed.

## 14. Update 2026-08-24 — tranche creation decided by Aurel Mrruku

This is a direct architecture decision by Aurel Mrruku, not a reconstructed
meeting statement.

- The operational payment tranche is created **on the Quote, after products
  have been selected**.
- A guided action asks which Quote Line Items belong to the tranche and the
  planned payment due date. Every selected line stores the tranche reference
  and date; one line belongs to one tranche.
- When the accepted Quote generates the Order, both values propagate to the
  corresponding Order Items. The Order inherits the plan; it does not recreate
  tranches by merely grouping equal dates.
- Mexal updates payment status per Order Item / invoice line. Salesforce rolls
  those states up, and the tranche reaches its final paid state only when
  **every included line is fully paid**. Partial payment closes nothing; Mexal
  never creates or writes the tranche.
- The `BLO-` middle level in the product catalogue is a separate bundle block.
  It does not create `Tranche__c` during import. This closes the ambiguity raised
  in §13.4.
- The final state API value is **still open**. Conceptually it is
  `Pagata`/`Incassata`; the legacy `CHIUSO/ACQUISITO` value must not be assumed
  until #69 is resolved.

`Tranche__c`, the Quote-side action and fields, propagation to Order Items and
the roll-up automation are all still unbuilt.

## 15. Update 2026-08-24 — standard Asset selected for tickets

The ticket-object decision in #41 is closed: the target is the **standard
Salesforce Asset object**, with one Asset record per ticket. The direct
instruction did not identify the decision-maker, so this recap does not assign
personal attribution.

This decision does not describe the current UAT build. UAT still uses the
custom `Biglietto__c` object, with ticket fields, relationships, order-trigger
logic and six active Apex classes for DocuSign/PDF behaviour. Those elements
must be mapped to Asset and then migrated, rewritten or retired. The migration
effort is not estimated, and no standard-Asset replacement exists yet.

#41 is resolved as a design decision; the implementation divergence remains an
open delivery risk.

## 16. Update 2026-08-24 — four meetings recovered in one nightly sweep

The nightly `requirements-check` folded in **four previously untracked
sessions**. Two of them — 19 and 20 August — had been reported missing by three
consecutive sweeps and are now fully minuted. Sources: canvas entries added
between 21 and 24 August, and Elena Spini's own minute forwarded on 24 August.

| Date  | Session                             | Nature                                                            | Weight                                                        |
| ----- | ----------------------------------- | ----------------------------------------------------------------- | ------------------------------------------------------------- |
| 19/08 | Flussi MKT Biglietti                | Client + ROMI marketing                                           | Gemini notes + transcript                                     |
| 20/08 | Flusso Asset/Biglietti              | Client, called by Elisa Migliano                                  | **Elena Spini's minute, sent to the client the same evening** |
| 24/08 | Interna per update flusso Lead/Opty | ROMI-internal (Elena + Aurel)                                     | Gemini notes + transcript                                     |
| 24/08 | Follow-up Interno                   | ROMI-internal (Elena, Aurel, Andrea Di Cicco, Fabrizio Mastracci) | Gemini notes + transcript                                     |

⚠ **Aurel Mrruku was in neither client session.** The 20/08 technical decisions
were taken without ROMI's technical lead, and the minute reached him four days
later.

### 16.1 🔴 The event edition is not an attribute of the product

Fabrizio Paganelli, minuted to the client on 20/08:

- **Mexal article codes are transversal across years** — no code per edition.
- Classification is **Evento → Tipo Biglietto → Edizione**, and the **edition is
  determined by the order date, not by the product**.
- **Mexal supports at most three article classifications**, insufficient for
  event + ticket type + variants.

The built `Product2.Anno_Solare__c` picklist and its `Evento__c` dependency
matrix assume the year lives on the product. **The question is no longer what
values the picklist needs but whether the field should exist.** §13's finding
that the matrix was ROMI guesswork now has its answer: there is no client source
because there is no client concept. Blocks #46; needs Aurel Mrruku's ruling.

Compounding it: Elisa Migliano's 19/08 example was the **academic year
2026-2027**, and Rebecca Marmo described Zoho's hierarchy as **four** levels
(Evento → Edizione Evento → Evento Biglietto → Evento Biglietto Prodotto)
against the build's two.

### 16.2 🆕 What carries the edition instead: a three-level campaign model

Agreed with the client 20/08, configured internally 24/08:

**Campagna Padre** (grouping container, statistics) → **Campagna Figlio** (the
annual edition — dates, venue, check-in) → **Campaign Member** (participants).

- Created **manually, once a year, ~10 a year**, with cloning. Fabrizio
  Paganelli confirmed the volume is manageable by hand, so **no generation
  tooling is owed**.
- **Two Record Types** on Campaign, parent and child.
- **A lookup on Product holding the parent campaign code**, populated **by hand
  after the campaign is created**.
- **Automation enforcing one active child campaign per parent**, so the asset can
  resolve "the current edition".
- **Campaign membership is created at enrolment only** — buying does not make the
  purchaser a member.

**Entirely unbuilt.** This supersedes the flat model in §11 and rewrites the
scope of #77 and #84. ⚠ The whole edition-resolution mechanism hangs on a lookup
an administrator must remember to fill in, ten times a year, with no minuted
control that catches an empty one.

### 16.3 ✅ Settled

- **#76 — ticket type is a manually maintained Salesforce field**, owned by
  **amministrazione (Fabrizio Paganelli + Elisa Migliano)** with periodic
  verification reminders; the **one-off mass update at go-live is ROMI's**. It
  cannot come from Mexal — hence 16.1's three-classification limit. This
  reverses the standing instruction to ask for a tier _column_: ask for the
  agreed **value list** instead.
- **#50 — the tranche is created and managed manually on the Quote**, before the
  order; **products and tranches are editable only in `Bozza`**.
- **#75 — ticket availability follows the tranche chronologically**: an unpaid
  earlier instalment blocks the later events, so availability is a function of
  the order's whole payment history.
- **#73 — the VAT provider is `Anticipay`**, called on the **first order for an
  Account**; unhappy path is an email to amministrazione.
- **#82 — resolved.** The dedicated asset-flow review is the 20/08 session.
- **#59 — the quote lifecycle is fully specified**, and the **picklist values now
  exist** (in the design diagram, not the register): `Motivazione da
Ricontattare` and `Motivazione da Ricontattare - Preventivo Inviato`.
- **#58 — a field-level Mexal mapping exists** for the first time
  (`Integrazioni pienissimo.xlsx`, Andrea Di Cicco, 24/08): entities, methods,
  cadence, per-field customer payload. Sandbox pattern fixed — **code 501 for
  new customers, series 10 for new orders**.

### 16.4 🔴 Two contradictions that block building

1. **#59 — "Da ricontattare".** The 20/08 minute told the **client** it generates
   **no automatic task**, using an informational banner instead. The 24/08
   internal session specifies a validation rule, a trigger and reminder
   notifications on the same state. A banner and a validation rule can coexist,
   but the "no automatic task" line is a client-facing commitment the internal
   session never referenced. **Neither is buildable until reconciled.**
2. **#53 — asset generation.** The 19/08 minute says it two ways in one document:
   the **Dettagli** say the asset is created when an **order** with an
   event-type product is generated (with the motivation — avoiding assets
   created at quote stage); the auto-generated **Decisioni** line says "order
   **or quote**". Prefer the Dettagli, but get it ruled on.

Still unruled and now sharper: **#74 — `Rinuncia`.** The 19/08 minute describes
_rinuncia_ as a marketing tag and funnel opt-out applying to the **whole
participation**, and does not list it among the asset states; the master diagram
still draws it as a state box. Diagram and minute now disagree.

### 16.5 The design file moved a fourth time — and this edit is minuted

`Flows & Objects.drawio` re-decoded at **2026-08-24T16:34:34Z**. For the first
time the edit is downstream of a meeting: it lands the same afternoon as Elena
Spini's action to circulate the minutes and the updated workflow link, and its
new content restates that session's decisions — the campaign lookup rule, the
two `RULES + FLOW` specification blocks with the picklist values, a third loss
reason list (`Motivazioni CHIUSA PERSA`), and `Anticipay`.

⚠ The last two **cannot be dated** to 24/08 — they are present now and absent
from the 20/08 prose write-up, but prose is not a byte-level record. Recorded as
_present, not previously registered_.

### 16.6 Not done, deliberately

**No requirement was changed.** `requirements/pienissimo-requirements.yaml`,
`REQUIREMENTS.md` and `REQUISITI.it.md` were not touched. Several of these
decisions bear on signed requirement text — most directly #46 and #76 — but a
nightly sweep is not the right instrument for rewriting a contractual document.
**Flagged for Aurel Mrruku and Elena Spini.**

⚠ `Integrazioni pienissimo.xlsx` **holds real customer records** — company name,
address, VAT number, personal email, telephone. Existence and coverage are
recorded; **no value from it is in this repository**. It is the third artifact
with this problem, after the master diagram and `anar_PIE_ricla.xlsx`.

## 17. Update 2026-08-25 — org check against the Pienissimo UAT org

A **read-only check of the live Pienissimo UAT org** (`a.mrruku@pienissimo.uat`),
cross-checked against `force-app/` on `DevMain`. It supersedes the 2026-08-03
verification, which was stale in both directions.

⚠ **This section records build state only.** No requirement moved, no design
decision moved, and nothing here reopens a settled point. Where it contradicts
an earlier section on **what exists**, §17 wins; where an earlier section records
**what was agreed**, that section still governs. Full gap table: the
org-verification block in `open-items.md`.

### 17.1 ✅ The tranche is built — the record said it existed nowhere

`Tranche__c` is live, with state, due date, planned amount, sequence and a Quote
lookup, plus `QuoteLineItem.Tranche__c`. Six records, all open. The manual
creation path agreed in §14 — quick action, LWC and controller — **exists and
works**.

⚠ Two qualifications, both material:

- The creation UI (`quoteCreateTranche` and its controller) is **org-only** — it
  is not in source control and has no test.
- **Propagation to Order Item and payment aggregation are not built.**

So #50 moves from "not started" to **partly built**, and its remainder is
narrower and better understood than the tracker had it.

### 17.2 🔴 There is not one Flow in the org

**Every declarative automation designed since June is absent.** All automation in
the org is three Apex triggers — `BigliettoTrigger`, `BundleComponentTrigger`,
`OrderBigliettoTrigger`.

Nothing stands behind: asset generation (#53), the quote alerts and reminders
(#59), the participant funnel (#78), campaign members (§16.2 — `Campaign` has
zero custom fields, no record types and no validation rules), or the Lead/Opty
validation specified on 24/08.

The flows in §3 and §11 are therefore **designs with no implementation**, not
partial builds.

### 17.3 🔴 Every state machine is still stock Salesforce

Order, Quote, Lead and Opportunity carry the **out-of-the-box picklists**. Not
one agreed value is configured. The order vocabulary settled on 06/08 (#69) and
the quote lifecycle specified on 24/08 (#59) — picklist values included — exist
on paper only.

### 17.4 🔴 The repository is now ahead of the org, and behind it, at the same time

Both directions at once, which is why a claim about "what is built" has to name
which side it was read from:

- **`OrderItem.Tranche__c` is committed to `force-app/` and absent from the
  org.** Tranche-to-order propagation cannot run, while the repository reads as
  done.
- **Seven `Biglietto` components and the whole tranche creation stack exist only
  in the org** and are not in source control — so a scratch org or a refresh
  loses them.

### 17.5 🔴 Thirty-seven tickets are parked in a state deleted on 6 August

None has ever reached `Disponibile`; thirty await a signature step the design
removed. The ticket lifecycle has still **never run end to end**.

Meanwhile the decided migration target — standard **Asset** — carries **zero
custom fields**, so #41's target object is empty and the mapping is unestimated.
This sharpens #74 rather than settling it.

### 17.6 🔴 Nothing can deploy today

Apex coverage is **0%** against the 75% platform floor — 24 classes and triggers,
1028 uncovered lines, zero covered, measured 2026-08-25. #64 and #66 gate every
other item on this list. The suite is written as **one task, requested
separately before the production deploy**, and is not to be started as a side
effect of other work.

### 17.7 The classification apparatus is not merely disputed — it is empty

Measured across the 280 products in the org:

| Field                                             | Populated                                        |
| ------------------------------------------------- | ------------------------------------------------ |
| `Genera_Biglietto__c`                             | true on **4 of 280**                             |
| `Solo_Bundle__c`                                  | true on **0 of 280**, and no automation reads it |
| `Anno_Solare__c` · `Evento__c` · `Bundle_Type__c` | **1 of 280**                                     |
| `WooCommerce_Product_Id__c`                       | **0 records**                                    |

So the `Anno_Solare__c` question raised in §16.1 — whether the field should exist
at all — costs almost nothing to answer either way. There is no populated data to
migrate off it.

### 17.8 Not done, deliberately

**No requirement was changed.** An org check records what is built; it does not
rewrite a contractual document. The rulings still owed from §16 — #46
(`Anno_Solare__c`), #53 (asset generation stated two ways) and #59 ("Da
ricontattare") — are **unaffected by this check and still owed**.

---

## 18. Update 2026-08-25 — the Anticipay technical call

Source:
[2026-08-25 Integrazione Anticipay](../notes/meetings/2026-08-25%20Integrazione%20Anticipay.md).
Client-facing, 10:00 CEST. Elena Spini, Aurel Mrruku, Andrea Di Cicco for ROMI;
Andrea Parmeggiani (Pienissimo Software), Fabrizio Paganelli and Elisa Migliano
for Pienissimo. Gemini notes, transcript and recording exist. This is the call
#73 had been waiting for since 6 August.

### 18.1 🔴 Salesforce will not call Anticipay

**The counterparty changed.** Salesforce calls an API **built and hosted by
Pienissimo Software Srl**, which fronts Anticipay, caches lookups and returns a
standardised payload. New item **#94**.

Two reasons, both accepted in the room:

- **Cost** — Andrea Parmeggiani's argument. Anticipay charges per lookup, and
  Pienissimo already holds much of the data, so the middleware stops the same VAT
  number being paid for twice.
- **Insulation** — Aurel Mrruku's addition. If Anticipay changes its endpoints,
  only the middleware moves.

### 18.2 The contract as far as it is agreed

| Element         | Agreed                                                                           |
| --------------- | -------------------------------------------------------------------------------- |
| Caller → callee | Salesforce → **Pienissimo middleware**, not Anticipay                            |
| Trigger         | the **first Order inserted for an Account** — confirmed, unchanged               |
| Authentication  | a **token in the HTTP request header**                                           |
| Errors          | `404` VAT not found · `500` generic — **code and message both returned**         |
| Error storage   | **saved in Salesforce, kept three months**, used to raise internal notifications |
| Conflicts       | the returned value **overwrites** Salesforce                                     |
| Payload         | **trimmed** to the needed fields — see §18.3                                     |

### 18.3 Which fields is now its own open item

The payload is deliberately trimmed, and **nobody has said what to keep**. New
item **#95**, owned by Fabrizio Paganelli and Elisa Migliano. Candidates raised
and none decided: ragione sociale, rappresentante fiscale, legale rappresentante,
the **Anticipay reliability score**, and **e-invoice routing via PEC**. Fabrizio
Paganelli framed it as a chance to revisit the Mexal registry fields too.

⚠ Two of those are not registry data. A reliability score is a commercial
judgement about a customer; PEC routing is invoicing configuration. The
three-month retention agreed for **error codes** was **not** stated to cover the
returned **data**, and nobody asked how long the company details are kept.

### 18.4 Nothing is buildable yet, and the dates are tight

No endpoint, no schema, no token, no test environment. **Andrea Parmeggiani owes
the API structure example by Friday 4 September** — committed as "end of next
week" — plus an example of every field Anticipay returns. A follow-up call is
booked for **Tuesday 1 September, 10:00 CEST**, cancellable if the material
arrives first.

Set against the **10 September** end of Fase 1 development, that leaves roughly
four working days between the specification arriving and development closing.

### 18.5 ⚠ One action is wrongly assigned in the client-facing invitation

The Gemini minute assigns _"create a dedicated test environment"_ to **Aurel
Mrruku**. That is not what was agreed. Elena Spini put the list to him on Slack
at 15:03 CEST and he corrected it: ROMI's test environment already exists — it is
UAT — and what is needed is **Pienissimo's, for ROMI to point at**. Elena Spini
accepted the correction.

**The calendar invitation sent to the client at 13:17 UTC carries the
uncorrected wording and has not been re-sent.**

### 18.6 🔴 A Fase 1 integration now depends on the disputed entity

Anticipay → SFDC is **Fase 1** in ROMI's own project plan. As of this session,
Fase 1 cannot go live unless **Pienissimo Software Srl** — the separate legal
entity ROMI argues is not this project's client, and the entity at the centre of
the phase 2 scope dispute — writes a service, stands up a test environment for
it, and keeps it running.

Who pays for that work, and who owns the middleware's uptime after go-live, was
not raised. The decision was taken on technical merit and both arguments are
good ones; the point is that a **commercial boundary moved inside a technical
decision**, and nobody in the session said so.

### 18.7 The master diagram now contradicts itself

`Flows & Objects.drawio` was edited **during the call**, at 08:23 UTC. The
**LEAD-OPTY** page now reads _"chiamata API **al middleware Pienissimo** per
check P.IVA Account"_. The **Ordini** page still reads _"chiamata API
**Anticipay**"_. The LEAD-OPTY wording is the later and correct one.

### 18.8 Also landed on 25 August, from Slack rather than a meeting

- 🟢 **The Postman collection** — `Mexal Dev.postman_collection.json`, sent by
  Andrea Di Cicco at 11:52 CEST, closing an action from 24 August. **Incomplete
  and he says so.** (#58)
- 🟢 **The invoice-to-order-line link is answered.** A single Mexal invoice
  carries the list of its items, so per-line payment status is reachable —
  _"quindi per le trance sappiamo come capire quando sono state pagate"_. That is
  the input the tranche aggregation needs. It is a reading of the data, not a
  built call, and **how tranches are created on the Mexal side is still
  unknown**. (#50, #58)
- 🟢 **Marco Montesi's reminder-email copy arrived**, owed since 20 August. A
  quote-expiry reminder built from merge fields. The **preset expiry timings** he
  also owes are still outstanding. (#59)

### 18.9 Not done, deliberately

**No requirement document was touched.** `pienissimo-requirements.yaml`,
`REQUIREMENTS.md` and `REQUISITI.it.md` are unchanged. §18.1 bears directly on
the signed integration text — the counterparty in a Fase 1 integration is not a
detail — but rewriting a contractual document off a nightly sweep is a human's
call. Flagged, not done.

---

## 19. Update 2026-08-26 — org check against the Pienissimo UAT org

A second **read-only check of the live Pienissimo UAT org**
(`a.mrruku@pienissimo.uat`), one day after §17, cross-checked against
`force-app/` on `DevMain` at `dc513c6`. It supersedes §17 on build state.

⚠ **This section records build state only.** No requirement moved, no design
decision moved, and nothing here reopens a settled point. Where it contradicts
an earlier section on **what exists**, §19 wins; where an earlier section
records **what was agreed**, that section still governs. Full gap table: the
2026-08-26 org-verification block in `open-items.md`.

### 19.1 ❌ §17.4 was wrong, and the instrument was at fault

§17.4 reported `OrderItem.Tranche__c` as _"committed to `force-app/` and absent
from the org"_. **The field is in the org.** It was created 24/08 at 15:18Z,
one minute after its Quote-side twin.

`sf sobject describe` — the instrument §17 used — **filters its field list by
the running user's field-level security**. This field is granted to no profile
and no project permission set, so it is invisible to every user including System
Administrator, and `describe` omitted it exactly as it would omit a field that
was never created. Every field comparison from §17 was re-run against Tooling
`FieldDefinition`, which is not filtered. **Only this one finding changed.**

The consequence §17.4 drew still holds, for different reasons: **propagation
cannot run.** No user can read the field, and nothing in `force-app/` writes it
— not the classes, not the triggers, not the LWC. The `Tranche_Management`
permission set grants the `QuoteLineItem` twin read and edit, and omits the
`OrderItem` side entirely.

### 19.2 🟢 The first agreed state machine reached the org

`Quote.Status` now carries **`Bozza · Nuovo Preventivo · In Trattativa · In
Attesa Accettazione · Accettato · Rifiutato`**, with the eight stock English
values deactivated. That is the lifecycle specified on 24/08 (#59), including
`In Attesa Accettazione`, the rename that item singles out as mattering most.

§17.3 said every state machine was still stock. **That is now true of Order,
Lead and Opportunity, and no longer true of Quote.**

🔴 One qualification: **the records were left on the old values.** Three of the
four quotes in UAT still sit on deactivated stock values. Four development
records is nothing — but it is a rehearsal for the same operation against the
**37 tickets** stranded at #74, and it went the wrong way.

### 19.3 🟢 The retrieve gap closed within a day

§17.4 recorded the tranche creation stack as org-only. PR #12 (`dc513c6`,
merged 26/08) brought `QuoteTrancheController`, the `quoteCreateTranche` LWC,
`Quote.Crea_Tranche`, two `Tranche__c` fields and the `Tranche_Management`
permission set into `force-app/`. The committed controller is **byte-identical
to the org copy**.

**One component is still org-only: the `Tranche__c-Tranche Layout`.** And the
Biglietto stack has not moved since 22/07 — it is in fact **three components
larger** than recorded, since the `BigliettoPdf` Visualforce page, the
`DocuSign` named credential and the `BundleComponent__c` custom tab were never
on the list. Without the page and the credential the stack could not run in a
fresh org even if the six classes were retrieved.

### 19.4 🔴 §17.2 understated the absence

There is still not one Flow. The check was widened, and the rest is empty too:
**zero** `WorkflowRule`, `ApprovalProcess`, `EmailTemplate`,
`CustomNotificationType`, and **no scheduled Apex**. Two validation rules exist
in the whole org, both on `BundleComponent__c`.

So there is no declarative automation, **no notification channel, no email
template and no timer**. Three designed behaviours have nothing to sit on:
Marco Montesi's reminder copy (#59, delivered 25/08), the reminder
notifications specified on 24/08, and the automatism that moves unscanned
tickets three days after an event.

### 19.5 🔴 The integration scaffolding has never been configured

New finding, not in §17. `Integration_Configuration__c` and
`Integration_Log__c` hold **zero records**, the org has **one** named credential
(`DocuSign`) and no remote site settings.

So no outbound integration — Mexal (#58), WooCommerce (#49), VAT through the
middleware (#73, #94) — has an endpoint defined in the org. `API_Callout_Engine`
is committed, working, and wired to nothing. The engine is not the integration;
the configuration row is.

DocuSign is the exception and the proof: it is the one integration with a
credential and it has demonstrably run — `DocuSign_Envelope_Id__c` is populated
on **19 of the 37** tickets — and it does not use this scaffolding. It runs on
the org-only classes above.

### 19.6 🔴 The tranche ordering key cannot be trusted

`Tranche__c.Sequenza__c` is what ticket release (#75) reads to mean "every
tranche before this one". It runs **1, 4, 3** on one quote — a gap, out of
creation order — and is **null** on the three older records. No validation rule,
no Flow, nothing enforcing presence, uniqueness or contiguity.

One tranche also moved to `Parzialmente Pagata` **by hand**; no automation
exists that could have set it. Payment roll-up remains unproven, as §17.1 said.

### 19.7 Unchanged since §17

The ticket stall (§17.5): still **37 tickets**, 30 in `In attesa firma`, **0**
ever `Disponibile`, **0** QR codes. Standard **Asset** still zero custom fields
— confirmed against `FieldDefinition`, so this is not an FLS artefact — holding
one record named `Test`. Campaign and Campaign Member both still zero custom
fields, so the parent/child model of §16.2 remains entirely unbuilt.

Deployability (§17.6): coverage **0%**, now **1069** uncovered lines across the
same 24 classes. The rise from 1028 is entirely `QuoteTrancheController`, whose
body has not changed since 25/08 12:50Z — the snapshot caught up with the
deploy, the code did not grow.

The classification apparatus (§17.7) is unchanged, with one number worth adding:
`Tipologia__c` is populated on **249 of 280** products, which no earlier check
recorded.

### 19.8 Not done, deliberately

**No requirement was changed.** `pienissimo-requirements.yaml`,
`REQUIREMENTS.md` and `REQUISITI.it.md` carry no edit from this check beyond the
register's own `build_state` block, which exists to record exactly this.

Two things are **flagged for a human, not corrected**: the register's
`state_machines.quote.states` still carries the older DGM-derived labels and now
disagrees with both the org and #59; and the rulings owed since §16 — #46, #53
and #59's "Da ricontattare" contradiction — are untouched by an org check and
**still owed**.

---

## 20. Update 2026-08-26 — the Mexal review, and the edition mechanism changes again

The **26 August `[ROMI-PIENISSIMO] - Review Temi Integrazione Mexal`** client
session, 16:00–17:26 CEST, 1h25m45s, recovered by the nightly
`requirements-check` sweep the same evening. Gemini notes, full transcript and
recording all exist and were read; the transcript is preserved at
`meetings/2026-08-26-review-temi-integrazione-mexal-transcript.it.md` and the
bilingual recap at `meetings/results/2026-08-26-review-temi-integrazione-mexal.md`.

**First Mexal session since 14 July.** Present: Elena Spini (left ~01:02), Aurel
Mrruku, Andrea Di Cicco (ROMI); Fabrizio Paganelli, Elisa Migliano (Pienissimo).
Sabatino Rinaldi was invited and never spoke.

⚠ **This section records decisions, not build state.** Where it meets §19, §19
still governs what exists in the org.

### 20.1 🔴 §16.2's active-child-campaign rule is dead

§16.2 records the edition being carried by **a parent-campaign code in a lookup
on Product, plus a rule enforcing one active child campaign per parent**. Both
halves were abandoned on 26 August.

**The edition now comes from a hand-maintained Salesforce table**, one row per
`article code × data inizio × data fine → edizione`. At order time each **order
line** is matched on the **order date** against its article's window and takes
the edition from the matching row.

Elena Spini killed her own rule in the session: a bundle spanning two events
cannot resolve to a single active edition — _"quello che avevamo pensato Aurel,
cioè non può esistere perché… se prendi il bundle, cioè come fai?"_ Aurel Mrruku
accepted the replacement: _"non mettono il flag campagna attiva… mettono solo le
date, faccio io il check nel momento in cui si genera l'ordine."_

Three properties are easy to get wrong and all three are load-bearing:

- **It resolves per order line, not per order.** Elena Spini asked; Fabrizio
  Paganelli confirmed — _"a livello di riga ordine."_ One order legitimately
  splits across editions.
- **The windows are arbitrary.** They are the period during which orders for an
  edition are taken, set by hand, and are **not** the edition's calendar year and
  **not** the event's own dates. Aurel Mrruku restated it and got confirmation:
  _"puoi mettere data a piacere… io mi baso solo su quelle date."_
- **The order date governs, not the tranche date.** Fabrizio Paganelli:
  _"le tranche ci servono a noi solo per definire i pagamenti."_

A **separate hand-entered event date** — column G of the same table — carries the
real event date and is what the post-event no-show deactivation keys on.

Recorded as **#96**. ⚠ **Agreed in principle and explicitly not finished.** The
Gemini decisions list files the order-line-to-campaign mapping under
_"Da approfondire"_, the only item there, and Aurel Mrruku asked for a dedicated
hour of concrete worked examples first. **That session is not scheduled.**

### 20.2 §16.1 is confirmed, and now has a mechanism

§16.1 records the client's ruling that the edition is not an attribute of the
product. Fabrizio Paganelli restated it unprompted in the first two minutes —
_"l'anno accademico avevamo detto di no perché deve essere derivato in base alla
data dell'ordine"_ — and §20.1 is the mechanism it always lacked.

**This settles what #46 turns on.** `Product2.Anno_Solare__c` does not merely
lack a client source for its dependency matrix; its job now belongs to #96. It is
populated on 1 of 280 products, so removing it costs one record.

The **event** half gets a carrier too, and it is not a Salesforce picklist: it
descends from Mexal's `categoria statistica`.

### 20.3 🟢 The three Mexal classification fields are assigned and tested on the wire

Fabrizio Paganelli's constraint, stated at the top of the call: **the Mexal
article registry has at most three fields available to classify a product**, and
none of them is in use — _"siamo liberissimi di fare come è più comodo per noi."_

Each assignment below was proved during the session, Fabrizio Paganelli editing
in Mexal while Andrea Di Cicco diffed the API response in real time.

| Mexal field            | API name                           | Carries                        | Verified                                                   |
| ---------------------- | ---------------------------------- | ------------------------------ | ---------------------------------------------------------- |
| `natura`               | `COD_Natura`                       | genera biglietto sì/no         | ✅ set on `CS_00154`, seen over the API                    |
| `categoria statistica` | `Sigla cat sta` + `Numero cat sta` | the event (Campagna Padre)     | ✅ `C01` then `P02`. **Two API fields**                    |
| `gruppo merceologico`  | `GRP merch`                        | candidate for tipo biglietto   | ⚠ hierarchical; **only the code came over, not the level** |
| `Gest. annullato`      | `Gest. annullato` — `n`/`S`        | product disabled in Salesforce | ✅ `CS58` cancelled and restored live                      |

`natura` resolves against a managed base table, **not free text** — which answers
Andrea Di Cicco's objection that an operator could type anything.

⚠ **The values themselves are not chosen.** Fabrizio Paganelli takes the scheme to
Pienissimo's direction on **Monday 31 August**.

This answers the question §16 left open at #47: **the event flag falls on the
Mexal side.**

### 20.4 🔴 The bundle twin needs its own article code — #48 reverses

The record read on 24 August that `Product2.Solo_Bundle__c` made the `(B)`
convention obsolete. Aurel Mrruku established the opposite: _"devi per forza
avere due prodotti, non lo puoi fare un unico prodotto."_ Fabrizio Paganelli
agreed and named it — code A outside the bundle, code B for tutors.

The flag marks which is which; it does not remove the twin. The codes will be
minted inside §20.7's registry re-creation, and the `(B)` string was never
mentioned — **ask for the convention when the new registry arrives.** Two such
articles are promised as a test next week.

### 20.5 Obsolete products disabled via `Gest. annullato`, at a known manual cost

~1000 legacy article codes exist and tutors pick from them. Mexal's
`annulla/ripristina` sets the flag, the integration maps it to an inactive flag on
`Product2`, the product stops being selectable. Tested against a real invoice:
the cancelled article's line stayed visible on the issued invoice.

⚠ **Elisa Migliano supplied the failure mode from live experience** — tutors have
quoted a code while administration cancelled it underneath, the quote then failed
to reach Mexal and was fixed by hand. Andrea Di Cicco confirmed Salesforce
behaves the same: **nobody can re-select a disabled product, master and
administration users included**, but an existing order line can be edited to swap
in the replacement code. Both accepted that cost.

### 20.6 New: fiscal residence is mandatory, and the API documentation is incomplete

Andrea Di Cicco's live customer-creation call failed on **`tipo nazionalità`**,
which is `residenza fiscale` in the Mexal UI. It must distinguish **Italia, San
Marino, Città del Vaticano, Unione Europea, extra-Unione Europea**, because it
drives invoice transmission to the San Marino _ufficio tributario_. Whether
Salesforce carries or derives the value **was not discussed** — **#97**.

⚠ It was not the only undocumented mandatory field: _"tutti sti campi non
c'erano sulla documentazione."_ `valuta` was set to `1` by trial and **nobody
knows whether 1 is euro**. Treat the Mexal documentation as a partial description
of the contract.

Once set, both write calls worked: customer `501.08721` and order `OC11`, on
serie 10 — **in production**. 🔴 **There is still no Mexal test environment.**

### 20.7 🔴 The entire Mexal article registry is scheduled to be re-created

The opening statement of the meeting, and the largest thing in it by consequence:

> _"vorrei chiudere tutti i codici prodotto che abbiamo adesso e crearne di nuovi
> in base alle regole che ci siamo dati fino ad oggi… è probabile che ci sia
> l'intenzione di rivedere un attimo i listini."_

It goes to Pienissimo's direction on **31 August**; the revised registry is
promised "next week". Recorded as **#98**.

It renders provisional almost everything derived from `Prodotti e Bundle.xlsx` —
the event list (§13, #46), the tier evidence (#76), the bundle-only codes (#48),
the priced-component request (#93) — and the 280 `Product2` rows in UAT. ⚠ Price
lists are in scope, so the prices delivered on 07/08 have a shelf life; record
that they change, never the values. **Nobody connected it to the 10 September end
of Fase 1 development.**

### 20.8 ✅ Settled, and one thing removed from scope

- **Only listino 1 is used.** _"usiamo solo l'uno."_ Open since July, deferred by
  Mirko Merendi to Fabrizio Paganelli — now answered (#58).
- **Ticket tiers are Executive, Gold and Diamond**, said out loud by Fabrizio
  Paganelli and matching the registry. `Silver` and `Dinamond` are both dead
  (#76). ⚠ Where the tier _lives_ reopened and did not close — see §20.10.
- 🟢 **Invoicing stays piloted by Mexal for roughly six months.** Andrea Di Cicco
  had the JSON; Fabrizio Paganelli declined — _"per il momento preferisco che
  venga pilotata solo da Mexal la fatturazione."_ Salesforce reads invoices, it
  does not create them. That removes an unestimated build item.
- **Multi-edition bundles of the same article are out of scope** —
  _"questa qui è una cosa che non facciamo."_ Read narrowly: different articles
  with different windows still split across editions in one order.
- **New requirement:** when a no-show is manually given a goodwill ticket for the
  next edition, **the Asset must be linked to the next Campagna Figlio by hand**,
  or the reminder automation never fires again. No control catches it.

### 20.9 🔴 #92 was the question this meeting existed to answer, and was never asked

The scadenziario question — can an _unpaid_ Mexal invoice drive an Asset back to
its previous state? — was minuted on 20 August as an action for this forum. Its
proposer (Fabrizio Paganelli) and its owner (Andrea Di Cicco) were both in the
room for 1h25m. **The word _scadenziario_ does not appear once** in the
transcript, the notes, the decisions or the next steps.

It now has **no scheduled forum**: 27 August is WooCommerce, and the 2 September
`Follow-up Anagrafica Articoli` is scoped to the article registry. Put it on an
agenda explicitly.

### 20.10 Open questions this session leaves behind

- ⚠ **Ticket type has two live answers.** The 20 August client minute says a
  Salesforce-only field; this session put Mexal's `gruppo merceologico` back on
  the table without retracting it and ended on _"facciamo una prova"_. **Later
  evidence does not win here** — the discussion did not conclude. Treat 20 August
  as standing and Mexal as an open alternative.
- ⚠ **The four-value encoding scheme was proposed and abandoned mid-discussion.**
  Aurel Mrruku floated packing two booleans into `natura`, backed off when ticket
  type turned out to have three values, and Andrea Di Cicco called it
  _"un po' complicato"_. **Do not build against it.**
- ⚠ **The tranche-to-order-row relationship is still unexplained.** Aurel Mrruku
  asked Andrea Di Cicco directly — _"mi devi spiegare sta roba"_ — and the call
  ended first. It bears on #50.
- 🟢 **The customer-registry session was booked the same evening** — 2 September
  10:00–11:30 CEST — though the invitation is titled
  `Follow-up Anagrafica Articoli` and the thread that produced it covers both
  registries. **Put the customer-registry agenda in writing before it** (**#99**).
- 🔴 **Mexal's coded-value dictionaries are unknown to ROMI as a class.** Andrea
  Di Cicco on Slack at 18:16 CEST: _"loro hanno dei valori che sono tipo per
  valuta: 1,2,3,4 — che lato nostro non sappiamo"_. He had already asked for them
  by email and is unanswered. His verdict on the day's work:
  _"le integrazioni per ordini e clienti funzionicchiano"_.
- ⚠ **The master design file is now stale on campaigns.** `Flows & Objects.drawio`
  moved a **sixth** time on 26 August at 14:06Z — six minutes into this meeting —
  and **no tracked text cell changed**. It still carries _"Sulle campagne figlie
  deve esserci logica solo una campagna attiva"_ and the manual product→parent
  lookup, both superseded here, and the Ordini page still reads _Anticipay_
  against LEAD-OPTY's _middleware Pienissimo_ (§18.7), unfixed after two further
  edits.

### 20.11 Not done, deliberately

**No requirement was changed.** `pienissimo-requirements.yaml`, `REQUIREMENTS.md`
and `REQUISITI.it.md` carry no edit from this session. Two of its decisions —
§20.1's replacement of the edition mechanism and §20.4's twin-code rule — plainly
bear on `BIG-02`, `BUN-12`, `BUN-13` and the campaign requirements, but the
session settled a **mechanism** rather than a contractual clause, and #96 is
explicitly unfinished. **Raise the register change with Aurel Mrruku once the
worked-examples session has run**, so the Italian text the client signs is
written against a design that is finished.

The rulings owed since §16 — #46, #53 and #59's "Da ricontattare" contradiction —
are unchanged by this session. #46 is now decidable; the other two are not.
---

## 21. Update 2026-08-27 — the WooCommerce integration is built, on the client side

Source: two client sessions the same day, both with Gemini notes, a **full transcript** and a recording — [Integrazione WooCommerce](results/2026-08-27-integrazione-woocommerce.md) (10:00–10:48 CEST, 48m20s, Elena Spini chairing, six present) and [Test Integrazione WooCommerce](results/2026-08-27-test-integrazione-woocommerce.md) (15:59–16:16 CEST, 17m13s, **two people**). Found by the nightly `requirements-check` sweep of 2026-08-27.

### 21.1 🟢 The integration direction is settled, and more specifically than "webhook"

**WooCommerce writes into Salesforce.** Standard WooCommerce webhooks were evaluated on screen and **rejected** — one topic per webhook, no multi-select, no control of the body; they would push every order in every state and could not carry the customer structure. The agreed mechanism is a **custom WooCommerce plugin using a PHP action hook on the order status transition**, composing one JSON body.

`INT-14` moves **open → agreed**. The pre-existing design was the opposite shape: Sabatino Rinaldi's own platform **polling** WooCommerce on a cron, which Aurel Mrruku identified as both asynchronous and pointing the wrong way for Salesforce. Full contract: [the WooCommerce order integration](../notes/flows/The%20WooCommerce%20order%20integration.md).

### 21.2 🟢 The client side is built and demonstrated working

Sabatino Rinaldi wrote the plugin **between the two sessions** and drove it live against the production shop: **version 1.3, always active, HTTP 200 on the wire**, with a manual re-send button on the order. Trigger verified live: order status `in lavorazione` **or** `completato`, **any payment method** — bank transfer, card, PayPal.

Payload observed: order key, totals, traffic source · customer with nome, ragione sociale and partita IVA · lines with the **`SC` product code**, name, quantity, subtotal, total. The authoritative copy is a text file mailed at 14:20Z that **no connected tool can open**.

### 21.3 🔴 `ORD-12` is corrected

The register and the design diagram said a WooCommerce order is **invisible in Salesforce until COMPLETATO**. The delivered plugin fires on **processing as well**, verified live. Later evidence wins: the rule is **IN LAVORAZIONE or COMPLETATO**, both dates cited in the register. The bank-transfer half stands — administration still flips the order manually on receipt.

Consequence: **every line arriving from WooCommerce is already paid**, and the payload carries no line-level status.

### 21.4 🔴 The mu-plugin and the link anatomy both shrink

Carts are built with **Funnel Kit**, which ROMI did not know. The funnel URL already contains the product, so the checkout link Salesforce generates carries the **opportunity id alone** — no `add-to-cart`, no `quantity`. The link-generator button therefore needs **no product or quantity pickers**, which removes work from the `INT-13` build list. And the client-side component is **Sabatino Rinaldi's plugin, owned by Pienissimo**, not the ROMI-specified mu-plugin.

⚠ The three spec points still open — id in clear vs signed token, URL parameter name, id format — are now being **decided by the implementation** rather than agreed. `INT-16` still recommends a signed token; the demo URL appeared to carry the id in clear.

### 21.5 🔴 The credential owed has reversed direction

`INT-11` has recorded **WooCommerce CK/CS owed by Sabatino Rinaldi** since 14 July, promised again for this session's invitation — _"comprensiva dello scambio di credenziali"_ — and never raised. With WooCommerce pushing, the blocking credential is **ROMI's: a Salesforce endpoint and a header token**, which Aurel Mrruku committed to and which blocks the integration tests set for the **week of 31 August** ([OI-102](../notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)).

Whether Salesforce still reads orders back over the WooCommerce REST API — and so whether CK/CS are needed at all — was **not decided**. Report them neither as owed nor as closed.

### 21.6 🔴 A VAT rule moved in a two-person room

**No P.IVA check fires on an inbound WooCommerce order**; validation stays on the Salesforce → Mexal leg. Aurel Mrruku corrected himself into this mid-exchange and Sabatino Rinaldi agreed.

⚠ [OI-73](../notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md) is a **client decision of 6 August** — proposed by Elisa Migliano, approved by Elena Spini — that the check fires **at the first order of an Account**. That is Account-scoped and once-only; this is per-order, and a WooCommerce order that never reaches Mexal would never be checked. **Neither Elisa Migliano nor Elena Spini was in the room.** Have it restated.

### 21.7 🔴 Stage sales are the money, and they are untested

Fabrizio Paganelli, unprompted at the close of the design session: WooCommerce is used _heavily_ for **vendite da palco** — customer in the room, QR code, **€8,900–9,000 and up** against ~€97 for a book or a stream — and a stage sale **triggers downstream mechanisms, contract generation among them**. He asked for both cases in the tests. The afternoon session ran **one €50 product through the happy path**; stage sales were deferred to the Salesforce-connected round. [OI-101](../notes/items/OI-101%20Stage%20sales%20must%20be%20in%20the%20WooCommerce%20test%20set.md).

### 21.8 🔴 Two things nobody owns

- **The WooCommerce and Mexal field sets will collide.** Andrea Di Cicco raised it early — _"onde evitare di creare 12.000 campi"_ — and nobody picked it up. It is in neither session's next steps. [OI-103](../notes/items/OI-103%20WooCommerce%20and%20Mexal%20field%20overlap.md).
- **There is no WooCommerce test lane.** Testing runs on the production shop; during the tests **real customer orders reached a throwaway third-party endpoint** before Sabatino Rinaldi deactivated the plugin. Same shape as Mexal's serie 10. [The risk](../notes/risks/Risk%20-%20real%20WooCommerce%20orders%20reached%20a%20third-party%20test%20server.md).

### 21.9 🔴 Off the meetings: Lead conversion is broken in the sandbox

Not from either session. A Salesforce error mail at **15:08:13Z** reports `LeadConversionQueueable` failing in the Pienissimo **partial sandbox**: _"No such column 'Servizio_Interesse__c' on entity 'Lead'"_ at line 22. **The repository's copy of that class does not select that field**, and the field's metadata **is** in `force-app/`. So the org runs a different version of the class, and the sandbox is missing a field the repository has. **Lead conversion does not complete there.** [The risk](../notes/risks/Risk%20-%20LeadConversionQueueable%20is%20broken%20in%20the%20Pienissimo%20sandbox.md).

✅ **Resolved on 2026-08-28, and the reading above was wrong.** The paragraph stands as the record of what was believed on 27 August, written **without org access**. An org check on **28 August (14:45–14:56Z)** found `Lead.Servizio_Interesse__c` **present** in the org and **neither** the deployed class **nor** the repository's copy selecting it — the only org-vs-repo difference in that class is Prettier line-wrapping. The failure at 15:08:13Z was real, but it recorded a **transient state on 27 August**, not a standing divergence; nothing in the record shows what changed between the two observations, so it is not attributed. 🟢 It no longer blocks testing [OI-100](../notes/items/OI-100%20Same%20lead%20email%20with%20different%20VAT%20during%20conversion.md).

### 21.10 Status of the WooCommerce build

| Side                                                                                      | State                                                                                                                                                                                                                        |
| ----------------------------------------------------------------------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Pienissimo — plugin, trigger, payload, re-send**                                        | 🟢 **built and demonstrated**                                                                                                                                                                                                |
| **ROMI — endpoint, token**                                                                | ⚠ **corrected 31/08** — the endpoint **is deployed and taking live traffic** (`WoocommerceOrderService`, unversioned); the **token is still not created**, and the endpoint has no authentication of any kind (§22.3, §22.5) |
| **ROMI — link-generator button, email template, order type, `SC` match, customer-create** | 🔴 nothing exists                                                                                                                                                                                                            |
| Org configuration                                                                         | 🔴 no Flow, no named credential, no integration configuration row (26/08 org check; `Integration_Configuration__c` still 0 rows and 0 object permissions on 31/08)                                                           |

The client side is real and waiting on ROMI, eleven working days from the **10 September** end of Fase 1 development.

## 22. Update 2026-08-31 — a destructive deploy, and the first client commitment met early

Neither of these came from a meeting. Both come from an `org-status-check` run at
**09:36–09:52Z** which, for the **second consecutive run**, published nothing to
the record, and from a client mail that evening.

### 22.1 🔴🔴 `Biglietto__c` was deleted from the org, with all 37 records

Tooling `EntityDefinition` returns zero rows and SOQL against the object no
longer parses. **The records were not migrated**: Asset held 4 on 28 August and
holds 5 today — one was added, not thirty-seven.

The deletion was **deliberate and is in the repository**. Commit `5d8cdb3`
(28 August 18:10 CEST) removes the object from `force-app/` and adds
`manifest/biglietto-cleanup-destructiveChangesPost.xml`, a destructive-changes
manifest naming the object, its tab, layout and list view, six Apex classes, a
trigger and a Visualforce page. It follows the 24 August decision to adopt
standard Asset, so it is a planned cleanup — **but nothing anywhere records that
an export was taken first**, and that is the whole of the recovery decision.

Salesforce retains a deleted custom object and its rows for roughly **15 days**,
so the window closes around **12 September** — one day after Fase 1 development
is due to end. This is the only item in this document that **decays if nobody
acts**. [The risk](../notes/risks/Risk%20-%20the%20Biglietto%20UAT%20ticket%20dataset%20was%20deleted.md).

### 22.2 🔴🔴 Seven Apex components went with it, and none was in source control

`BigliettoTriggerHandler`, `BigliettoDocuSignService`,
`BigliettoDocuSignQueueable`, `BigliettoPdfService`, `BigliettoPdfQueueable`,
`BigliettoPdfBatch`, `BigliettoTrigger` and the `BigliettoPdf` page are gone from
the org — 31 Apex classes now against 37 on 28 August.

**Verified against the whole of git history: not one of them ever existed in this
repository, on any branch.** So roughly **270 lines of the DocuSign send path and
the PDF generation stack** are gone from the only copy that existed. That code had
demonstrably run — **19 of the 37 deleted records carried a populated
`DocuSign_Envelope_Id__c`**, the only evidence on this project that the DocuSign
leg ever worked.

⚠ The org check reported this as _"the Biglietto Apex source-control drift is
resolved, albeit by deletion from both sides."_ **There were never two sides.** The
drift is not resolved; the unversioned half was destroyed. A deleted object can be
undeleted from the recycle bin; **deleted Apex has no equivalent user-facing
restore**, so the code is the harder half, not the same problem.
[The risk](../notes/risks/Risk%20-%20the%20Biglietto%20Apex%20stack%20is%20not%20in%20source%20control.md).

⚠ **The project now has neither ticket implementation** — the old one removed, and
standard Asset carrying 8 custom fields, 5 records and none of the agreed
lifecycle. §3.4 and the Asset row in §1 should be read with that in mind.

### 22.3 🔴 The same pattern is live again, on WooCommerce

|              | In `force-app/`                           | In the org                               |
| ------------ | ----------------------------------------- | ---------------------------------------- |
| Class        | `WooCommerceOrderEndpoint` (16,789 chars) | `WoocommerceOrderService` (23,087 chars) |
| `urlMapping` | `/woocommerce/orders/*`                   | `/woocommerce/orders/*`                  |
| Deployed     | no                                        | **yes, modified 31 August**              |
| Versioned    | yes                                       | **no**                                   |

A clean deploy from this repository would **publish a second class on a route
that already has one** and orphan the class currently serving the plugin. The org
copy is live and busy — 16 inbound integration logs and 7 Woo-keyed orders — and
it is the largest single uncovered class at 396 lines. **Retrieving it is one
command and nobody has run it.**
[The risk](../notes/risks/Risk%20-%20a%20clean%20deploy%20would%20orphan%20the%20live%20WooCommerce%20endpoint.md).

### 22.4 🔴 The duplicate-order contract changed without telling the counterparty

A duplicate delivery now returns **HTTP 200 with `duplicate: true`** and updates
the Opportunity, where on 28 August it returned **409**. Idempotent-success is a
defensible choice; changing it silently on a live integration is not. Sabatino
Rinaldi's plugin can no longer distinguish "created" from "already existed" by
status code, and the integration tests run **this week**. §21.10 and
[OI-104](../notes/items/OI-104%20The%20WooCommerce%20payload%20has%20no%20idempotency%20key.md)
both still say 409; the org is right.

### 22.5 🔴 `INT-16` survived a full rewrite, still unauthenticated

The rewritten service is still `global without sharing` with **no token and no
signature check anywhere**. Its only handling of `Authorization` redacts the
header for logging (lines 418–427) — proof it is received and stored safely, and
none that it is verified. The endpoint has been taking **real production traffic
with no application-level authentication for four days**, and the token owed under
[OI-102](../notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)
remains the entire authentication.

### 22.6 Coverage: the number fell, and it is not progress

**0% of 1,571 lines across 21 classes**, down from 1,769 across 28. ⚠ **The whole
of the decrease is the deleted Biglietto code. No test was written.** Largest
uncovered: `WoocommerceOrderService` 396, `QuoteTrancheController` 386,
`LeadConversionQueueable` 148 — and the largest of the three cannot be read from
the repository. The register still records `current: "1%"`; it has been 0% on
every measurement since 25 August.

### 22.7 Also verified, unchanged since 28 August

`Integration_Configuration__c` still holds **0 rows and 0 object permissions**, so
Anticipay and Mexal still have neither an endpoint nor a principal that can read
one. Permission sets still reach **one user each against 8 active users**, so
business users still cannot exercise UAT. `OrderItem.Tranche__c` is null on
**15 of 15** order lines, up from 10 of 10 — five new lines arrived with no
tranche. A **half-deployed bundle-price feature** silently displays the spread
total instead of the calculated price, with no error. And the register's
`build_state` cites **`QUO-01` and `QUO-06`, which are not among the 154
requirement ids**.

### 22.8 🟢 The Anticipay API documentation arrived, four days early

Andrea Parmeggiani sent `Documentazione API – Salesforce.pdf` at **16:15Z** to
Aurel Mrruku, cc Elena Spini, amministrazione, Fabrizio Paganelli and Sabatino
Rinaldi. It was owed by **4 September** — the first client commitment on this
project delivered ahead of its date, and it turns the 1 September follow-up into a
review rather than a chase.

⚠ **The PDF has not been read.** The nightly sweep cannot open a Gmail attachment,
so the API contract is still not in the record.

🔴 **The mail body alone changes something.** For the test period the middleware
**serves only from the Pienissimo cache and does not call Anticipay**: _"l'API
ritorna i dati solamente se già presenti sul nostro database … alla fine del test
invece inoltreremo le chiamate ad Anticipay e per voi sarà trasparente."_ So an
uncached P.IVA returns nothing, and a test-period **`404` cannot be distinguished
from a genuine not-found** — the agreed error semantics give `404` one meaning and
during testing it carries two. Do not read test-period 404 rates as a measure of
Anticipay's coverage. The switch to pass-through is Pienissimo Software's to flip,
on **no named date**, with no signal to ROMI when it happens.
[OI-94](../notes/items/OI-94%20Anticipay%20is%20called%20through%20the%20Pienissimo%20middleware.md) ·
[OI-95](../notes/items/OI-95%20Which%20Anticipay%20fields%20land%20in%20Salesforce.md).

### 22.9 🟢 A marketing session is booked at last

`[PIENISSIMO]- Interna Flussi MKT`, **Monday 7 September 10:00–11:00 CEST**
(invitation 31 August 16:07Z): Elena Spini, Aurel Mrruku, Fabrizio Mastracci —
ROMI-internal, no client. First marketing session since 19 August, and the natural
forum for `30 vs 60` and the plain-text style constraint. ⚠ Both have a
client-side dependency an internal meeting cannot discharge; deciding `30 vs 60`
internally is ROMI choosing on the client's behalf and should be minuted as such.
No agenda was published.

## 23. Update 2026-09-01 — the Anticipay API contract, read at last

No meeting. Aurel Mrruku downloaded `Documentazione API - Salesforce.pdf` by hand
at **12:51 CEST** and it was drilled the same morning — the outstanding ask §22
listed as _"the cheapest in the record and the most valuable"_. Full decode at
[the contract](../notes/The%20Anticipay%20middleware%20API%20contract.md).

### 23.1 🟢 There were two versions, seventeen hours apart

| Version | Sent                 | Difference                                                                          |
| ------- | -------------------- | ----------------------------------------------------------------------------------- |
| v1      | **31 Aug 16:15:00Z** | the contract as first written                                                       |
| v2      | **1 Sep 10:46:38Z**  | _"Ho aggiunto un parametro `:env` nel path, prevede un valore tra 'test' e 'prod'"_ |

Both from Andrea Parmeggiani, same recipients. **ROMI holds v2.** Nothing has
been built, so there is no rework — but a specification that moves twice in
seventeen hours, the second time on the morning of the call it was written for,
**is not frozen**. Ask whether more changes are expected before a developer starts.

### 23.2 The contract

`GET https://romi.pienissimo.com/salesforce/account/:env/:piva`, with a
**bearer token in the `Authorization` header** and no request body. `:env` takes
`test` or `prod` and precedes the VAT number. A `200` returns
`{ success, status, info }`, where `info` carries **eleven string fields**.

🟢 **The eleven fields exactly match the as-is Mexal pre-invoicing lookup** that
Elisa Migliano described on 6 August — ragione sociale, the registered-office
address block, PEC, and the legal representative. The middleware is **not** a
trimmed view of a larger Anticipay response; it is **the service Pienissimo
already uses, re-exposed**. Her rating of that registry, _"corretta al 99,5%"_,
therefore applies to the same data Salesforce will read.

### 23.3 🟢 Two things that were inference on 31 August are now specification

- **The cache-only test mode is written into the contract.** Under `env=test` the
  middleware makes **no Anticipay call** and returns `404` for any company not
  already in the Pienissimo database. The reading taken from the mail body on
  31 August was correct, and `404` demonstrably carries two meanings during
  testing — _unknown company_ and _not cached yet_ — with nothing in the response
  to tell them apart.
- **The test environment Pienissimo Software has owed since 25 August appears to
  be `:env`.** Not a separate deployment: a path parameter on the same host,
  behind the same token, over the same database. That may be adequate for a
  cache-read lookup. It is not what the phrase normally means, and **nobody has
  said the action is now closed** — close it explicitly or restate what is wanted.

### 23.4 🟢 The error store already works — but two engine defects break the notification

The 25 August session agreed that the middleware returns error codes **together
with their descriptive messages**, that code and message are **both stored in
Salesforce for three months**, and that the stored record raises internal
notifications — Aurel Mrruku asked for precisely this so a verifiable history
would exist.

🟢 **That store exists and needs no design work.** It is `Integration_Log__c`,
ROMI's standard callout audit trail, already committed: `API_Callout_Engine`
writes the HTTP status into `Response_State__c` and the **raw response body**
into `Response_Body__c` (`LongTextArea(131072)`). Whatever shape an error body
has, code and message both land. ⚠ **An earlier draft of this section said the
store could not be built. That was wrong** — it read the missing error-body spec
as a storage problem when storage was already solved by scaffolding.

🔴 **The real defects are in that engine, and they are ROMI's to fix.**

1. **`Is_Error__c` is never set for an HTTP error.** The flag is set only when the
   configuration record is missing or an Apex exception is thrown. A `404`, `401`
   or `500` from the middleware is a **successful** HTTP send, so the row is
   written with `Is_Error__c = false` — **the agreed internal notification, built
   the obvious way, is silent for exactly the case this integration exists to
   handle**, and the error rows cannot be filtered at all.
2. **A non-matching error body loses the status code.** The engine deserialises
   into the `200` wrapper **before checking the status**; if the error body has a
   different shape the deserialise throws, and the `catch` rebuilds the log row
   **without `Response_State__c`**. So a `404` can be recorded as an Apex
   exception with no HTTP code — the precise outcome the 25 August agreement was
   written to prevent.

Both are generic scaffolding behaviour, so they affect **Mexal and every other
outbound callout** too. Fixing them once fixes them everywhere.

⚠ **This is why the missing error body still matters** — a much narrower reason
than "no store". One example of each error response lets the response wrapper be
written to tolerate the error shape without throwing. Small ask, still worth
making of Andrea Parmeggiani.

⚠ **And the three-month retention has no implementation.** The scaffolding ships
no purge job. Somebody has to write a scheduled delete, or "three months" becomes
"forever" — which interacts with §23.5: a **successful** lookup logs the full
response body, so the legal representative's personal data sits in
`Response_Body__c` regardless of which fields are mapped onto the Account.

⚠ **Two of the four codes are also new.** `400` (malformed VAT number) and `401`
(bad token) were never part of the 25 August protocol. They are a different kind
of error — `404` and `500` describe the company being looked up, `400` and `401`
describe **a defect in ROMI's own call**. The agreed design puts all four in one
bucket behind one notification, so **a broken deployment or a rotated token would
present as a run of unknown VAT numbers**.
[OI-107](../notes/items/OI-107%20The%20Anticipay%20error%20path%20does%20not%20reach%20the%20integration%20log%20intact.md).

### 23.5 🔴 Six of the eleven fields identify a private individual

The legal representative's **full name, codice fiscale, date of birth, place of
birth and home address**, plus a PEC that in a ditta individuale is often a
person's own routing address.

Nobody hid anything. The 25 August session agreed the payload would be _"trimmed
to the needed fields"_ because Anticipay returns far more than anyone wants, and
everyone present reasonably pictured **company registry data**. The trimmed set
turns out to be **mostly personal data about someone who is not the customer
contact and has never interacted with ROMI or Salesforce**.

The stated purpose of the whole integration is _clean data pushed to Mexal_.
`ragione_sociale`, the address block and `pec` serve that; a director's date of
birth and home address do not. The three-month retention agreed on 25 August
covers **error codes**, and no retention has ever been stated for the returned
data. **Recommendation: store the company block, leave the five
legal-representative fields unmapped** — offered so the field choice is made with
this in view, not imposed.
[OI-108](../notes/items/OI-108%20The%20Anticipay%20payload%20carries%20personal%20data%20of%20the%20legale%20rappresentante.md).

### 23.6 🔴 One static token serves both environments, and it was mailed twice

There is no second token for `test`. One host, one credential, no rotation,
expiry or scope described anywhere — and it was sent to **six addresses on two
occasions**, including the shared `amministrazione@` mailbox and Sabatino
Rinaldi, who has no role in this integration.

Mailing a token is ordinary practice and the deliberately simple auth was
accepted on 25 August; nobody did anything wrong. The consequence is only that
**the token should be treated as already disclosed** when deciding whether to
rotate before go-live — and that with one credential there is no blast radius: a
token leaked from a sandbox calls `env=prod`, which after the pass-through switch
**spends money at Anticipay per lookup**, the cost control that was Andrea
Parmeggiani's own founding argument for the middleware.
[OI-106](../notes/items/OI-106%20One%20static%20bearer%20token%20serves%20both%20Anticipay%20environments.md).

⚠ ROMI owes Pienissimo a token in the opposite direction for the WooCommerce
endpoint ([OI-102](../notes/items/OI-102%20Salesforce%20endpoint%20and%20token%20for%20the%20WooCommerce%20plugin.md)),
where §22 found the receiving class has no application-level auth at all. Two
integrations, two static shared secrets, both distributed by mail — worth **one**
decision about how this project handles credentials.

### 23.7 ⚠ A typo in the wire format, and two answers OI-95 did not expect

The date of birth is returned as **`data_di_dascita_legale_rappresentante`** —
`dascita`, not `nascita` — identically in both the sample and the field table, so
it is the wire format rather than a slip in the document. If Pienissimo fixes it
quietly after ROMI codes against it, **the date of birth silently becomes null on
a `200 OK`**, with no error and no notification, and under the agreed overwrite
rule a null can overwrite a good stored value. Fix it now or freeze it in
writing. [OI-105](../notes/items/OI-105%20The%20Anticipay%20date%20of%20birth%20field%20name%20is%20misspelled.md).

Two candidates named on 25 August are **not available at all**:

- **the Anticipay reliability score** Fabrizio Paganelli asked about is **not
  returned** — wanting it is now a change request to Pienissimo Software, and
  would make this a credit-risk feed rather than a registry lookup;
- **`rappresentante fiscale`** is not returned either. The document returns
  `legale rappresentante`, a different role. Worth checking whether the terms were
  used loosely on the day.

**`pec` is present**, as §22 predicted.

### 23.8 ⚠ Nothing is built, and nine of the eleven fields have nowhere to land

`force-app/` contains **no Anticipay client, no callout and no VAT-check flow** —
only `Account.Partita_IVA__c` and `Lead.Partita_IVA__c`, both `Text(32)`,
**neither unique nor an external id**. `Integration_Configuration__c` has the
right shape (`Endpoint_Host__c`, `Endpoint_Path__c`, `Token__c`, `Timeout__c`)
but **zero rows and zero object permissions**; and its
`Named_Credential_Prod__c` / `_Sandbox__c` split assumes two hosts, where this API
has one host and a path segment. `:env` belongs in `Endpoint_Path__c`.

Account carries **three custom fields in total**. `ragione_sociale` maps to `Name`
and the address block to the standard billing address, so those are free — but
**PEC and all five legal-representative fields have no home in the org**, and
creating, exposing and securing them is unestimated work that follows the OI-95
decision rather than preceding it.

Undocumented and unasked anywhere: **rate limits, timeout, retry policy and cache
TTL**. The manual re-check button agreed in
[OI-73](../notes/items/OI-73%20VAT%20validation%20moves%20into%20Salesforce.md) has
**no documented way to bypass the cache**, so it may return the same stale answer
it was pressed to escape.

### 23.9 ⚠ The 1 September call ran, and this recap has not read its minute

The follow-up **went ahead**: the calendar event carries a **recording timed
10:02 CEST** and a Gemini notes document. It had been booked as cancellable if
the material raised no questions.

⚠ Note the ordering: **v2 of the documentation arrived at 12:46 CEST, after the
call ended at 11:00.** So the `:env` parameter is plausibly an outcome of the
session rather than something the session had in front of it.

**Everything in §23 comes from the document, not from that meeting.** The six
questions below are what the specification raises; **several may already have
been answered in the room.** They are recorded so the minute can be checked
against them — not as an agenda, and not as a list to send anyone:

1. **The error response body** — one example per code, exactly as emitted. ⚠ No
   longer a blocker (§23.4): it lets the response wrapper tolerate the error
   shape, rather than unblocking the store.
2. **A date from Fabrizio Paganelli and Elisa Migliano** on which fields
   Salesforce stores. Held since 25 August with no date; they have had the list
   since 31 August and are both on the thread.
3. **The token** — one or two, does it rotate, can it be rotated before go-live.
4. **The date `env=test` becomes pass-through**, and how ROMI is told.
5. **The `dascita` typo** — fix or freeze.
6. **Rate limits, timeout and cache TTL**, including how the re-check button
   forces a refresh.

⚠ **The entity question is untouched by any of this.** A Fase 1 integration still
depends on Pienissimo Software Srl building, hosting and running a service, and
the document — which is theirs — does not say who owns its uptime after the
project closes. **Reading a specification is not the same as having a
commitment.**

🔴 **Development on Fase 1 must end 10 September** — seven working days away, and
items 1 and 2 are what the build waits on.

🔴 **The next step is to drill the 1 September minute**, not to send questions.
Until the recording and Gemini notes are read, nobody knows which of the six are
still open.

## 24. Update 2026-09-01 (evening) — the follow-up call, drilled the same night

The instruction closing §23 was to drill the 1 September minute before chasing
anything. **That has been done.** The Gemini notes, the full transcript and the
recording were all read on the night of 1 September. The call ran ~20 minutes
from 10:02 CEST with Elena Spini, Aurel Mrruku (ROMI), Andrea Parmeggiani
(Pienissimo Software) and Elisa Migliano. Fabrizio Paganelli was invited and is
addressed twice in the room but never speaks; whether he attended is uncertain.

### 24.1 🟢 The field selection is decided, and the answer is every field

**#95 is resolved.** The action Fabrizio Paganelli and Elisa Migliano had held
**undated since 25 August** — which three consecutive sweeps recommended chasing
a date for — was discharged in the room. Aurel Mrruku walked point 6 of the
documentation field by field and **all eleven fields are taken**.

| Field                                    | Lands on                                                 |
| ---------------------------------------- | -------------------------------------------------------- |
| `ragione_sociale`                        | `Account.Name`                                           |
| `indirizzo`, `citta`, `provincia`, `cap` | the standard billing address block                       |
| `pec`                                    | **a new dedicated field on Account**                     |
| `nome_legale_rappresentante`             | **a new text field on Account**                          |
| `codice_fiscale_legale_rappresentante`   | **a new field on Account**                               |
| `data_di_dascita_legale_rappresentante`  | **a new field on Account**, misspelled key and all       |
| `luogo_nascita_legale_rappresentante`    | **a new field on Account**                               |
| `indirizzo_legale_rappresentante`        | **one single free-text field**, not a structured address |

Two shape rulings sit inside that decision:

- **The legal representative goes on the Account, not on a Contact.** Aurel
  Mrruku proposed a typed Contact record; Elisa Migliano overruled it, because
  the data is _"fondamentale per la firma dei contratti"_. He accepted while
  recording a reservation — flat Account fields carry no history, and a company
  changing its director is an ordinary event.
- **The person's address is one text field.** Andrea Parmeggiani: _"non è
  importante che salviamo il CAP del legale rappresentante"_. Note the
  asymmetry — the **company** address is structured, the **person's** is not.

🔴 **This unblocks the VAT build (#73) and simultaneously commits six fields of
unestimated work** — creation, page layout and field-level security — with nine
days to the 10 September end of Fase 1 development.

### 24.2 🟢 The environment split was invented in this call, and the shared token is deliberate

Aurel Mrruku proposed **two distinct paths** so that continuous testing never
touches production. Andrea Parmeggiani agreed on the spot — _"facciamo due path
diversi"_ — and mailed the final paths **2.5 hours later**. That is v2 of the
documentation, and it settles the open question from §23: the `:env` parameter
is an **outcome** of this session, confirmed rather than inferred.

On the token, the question in **#106** was put outright and answered:

> **Aurel Mrruku:** _"si può usare anche lo stesso token perché praticamente
> l'ambiente è lo stesso?"_ — **Andrea Parmeggiani:** _"sì, sì."_

**Two paths, one token, on purpose.** The rationale is coherent — the two
environments share a database — and it converts #106 from an unnoticed gap into
a decision both sides took knowingly. It also discharges the 25 August
test-environment action as explicitly as this project is going to manage.
🔴 What remains is narrower and still open: **rotation before go-live**, on the
assumption that a value mailed to six addresses is already public. Rotation and
expiry were not discussed at all.

Also settled: the **test environment is free and uncapped** (_"non ci sono costi,
possiamo fare chiamate a piacere"_), **production is configured identically**
save that the middleware then forwards to Anticipay, and the **happy path is
`200`**, confirmed out loud.

### 24.3 🔴 Anticipay serves Italian companies only — and that answers a requirement

Andrea Parmeggiani, unprompted and in passing:

> _"Diamo per scontato che la richiesta facciamo solo per aziende italiane perché
> Anticipay dà i dati solo per aziende italiane. Quindi la nazione non l'ho
> inserita perché è scontato che sia Italia, altrimenti torna sempre non
> trovato."_

So `nazione` is **deliberately absent** from the payload, and **a non-Italian VAT
number always returns `404`** — the same code as an unknown Italian company and,
during the test period, the same code as a cold cache. **Three distinct meanings
on one status code**, against an agreed protocol that gives `404` one meaning and
one notification.

⚠ `INT-18` is _"Anticipay VAT check timing and **foreign-VAT handling**"_. The
foreign-VAT half is not deferred to phase 2 — **it is not deliverable through
this integration in any phase**. Nobody in the room connected the remark to the
requirement. This sharpens the register contradiction §23 already recorded:
`INT-18` now needs its **scope** corrected as well as its **phase**, and both are
changes to a signed document. Still Elena Spini's to raise.

### 24.4 What the call did not touch

Four of the six questions §23 derived from the document were **never raised**:

| Question                              | After the call                                                    |
| ------------------------------------- | ----------------------------------------------------------------- |
| The **error response body**           | 🔴 still open — the last technical blocker on the build           |
| Which fields, and a date              | 🟢 closed — all eleven, above                                     |
| The token — one or two                | 🟢 closed — one, deliberately                                     |
| The date `env=test` goes pass-through | 🔴 still open, never mentioned                                    |
| The `dascita` typo (#105)             | 🔴 still open — and its escape hatch closed                       |
| Rate limits, timeout, cache TTL       | ⚠ half — test is free and uncapped; **production was not raised** |

**Chase three things, not six.** Re-asking the two that closed would cost
credibility.

On **#105**: the note argued the typo might close itself if the date of birth
were dropped. It is being stored, and nobody looked at the key names — so the
item stands and is more urgent than when written. Practical guidance meanwhile:
**build against the misspelled key as documented and keep the Salesforce field
name correctly spelled**, so a later fix costs one mapping line rather than an
org rename.

### 24.5 🔴 The personal-data question was never raised, and the decision went the other way

**#108** recommended storing the company block and dropping the person block. The
room took all five legal-representative fields onto the Account.

⚠ **That is not a rejection.** The question was never put in the twenty minutes;
recording it as "considered and declined" would be false.

🟢 **One field now has a purpose on the record** — the first the record holds.
Elisa Migliano: the legal representative is _"fondamentale per la firma dei
contratti"_. That plainly justifies **the name**.

🔴 **It does not justify the other four.** Signing a contract needs to identify
the signatory; it is not obvious why it needs the signatory's **date of birth,
place of birth, codice fiscale and home address**, and none of those was reasoned
for individually. Retention, lawful basis, **field-level security** — the fields
go on the Account, which Pienissimo administration reads routinely, the exact
exposure #108 flagged — and erasure were all unmentioned.

The revised ask is small: **five minutes at the data-model call**, one purpose
sentence per personal field, and a retention.

### 24.6 New from the call

- **#109 — the codice destinatario SDI.** Elisa Migliano asked whether the
  middleware can return it: a **twelfth** field, not in the documented contract.
  She said herself it is not critical (invoices route by PEC), but Mexal has
  _"una valanga di clienti dove lo SDI non è valorizzato"_, which makes it a
  data-quality win on the as-is registry. ⚠ Andrea Parmeggiani's first
  impression was that it is **not available**. Must not delay the eleven.
- **A data-model call, owed by Elena Spini, with no date.** She asked for it
  plainly — _"ancora non abbiamo ricevuto niente"_ — and Elisa Migliano
  immediately parked further material into it, naming **tipo fatturazione
  elettronica**. It is the natural forum for the workbook owed since July, and
  for §24.5.
- 🔴 **An action with no home: switch off the test-environment call at go-live.**
  Aurel Mrruku raised it himself, since two identical configurations risk the
  test lane firing paid production lookups. _"Lo mettiamo nei punti da
  tracciare."_ It is tracked in the meeting note and nowhere else.

### 24.7 The article registry moved, and the material is unread

Separately from the call, **Fabrizio Paganelli mailed `Anagrafica Articoli.xlsx`
at 01/09 14:04Z** to Elena Spini, Aurel Mrruku and Andrea Di Cicco, for the
**2 September** _Follow-up Anagrafica Articoli_ session: an article-registry
extract **covering the courses only**, plus _"una ipotesi di nuovi codici da
gestire solo nei bundle"_ and _"un paio di domande"_ put to ROMI for an opinion.

🟢 It is the first client-side material on **#48** since 26 August and the first
tangible output of the registry re-creation (**#98**).

🔴 **It has not been read** — a sweep cannot open a Gmail attachment — so nothing
beyond the mail body is known: not the number of codes, not the convention, not
whether it matches the A/B twin scheme Fabrizio Paganelli named himself, and not
what his questions are. ⚠ It is an **extract**, and the wording does not say
whether these are the **new** codes or the **current** ones under review.

**This is the third time the same gap has cost a day**, after the WooCommerce
payload on 27 August and the API PDF on 31 August — both of which, once opened by
hand, carried findings no inference had produced. **It is needed before the
2 September meeting, not after it.**

## 25. Update 2026-09-02 — org check against the Pienissimo UAT org

> ⚠ **This section records BUILD STATE only.** It supersedes earlier sections'
> claims about what **exists** in the org. It does **not** supersede any earlier
> section's record of what was **agreed** — a decision stays decided even where
> the implementation contradicts it.

Read-only check of **Pienissimo UAT** (`00DMA000004nMMr2AM`, partial sandbox,
API 68.0) on **2026-09-02, 08:05–08:14Z**, against `force-app/` on `DevMain` at
`4a49376`. 165 repository components compared with 1,072 org components.
Method: Metadata API listing across 20 component types, Tooling
`FieldDefinition`, `FieldPermissions`, `ObjectPermissions`,
`ApexCodeCoverageAggregate`, `ApexTestRunResult`, `FlowDefinitionView`,
`PermissionSetAssignment` and targeted SOQL aggregates.

It supersedes §22 and §19 on build state.

### 25.1 🟢 Everything in the repository is deployed, and the WooCommerce collision is gone

**All 30 project components in `force-app/` exist in the org.** No
repository-only drift for project metadata.

The route collision §22 raised is **resolved on both sides**:

|                            | 31 August                           | 2 September                 |
| -------------------------- | ----------------------------------- | --------------------------- |
| `WooCommerceOrderEndpoint` | in the repository, undeployed       | **removed from both sides** |
| `WoocommerceOrderService`  | deployed, **not** in source control | **deployed and committed**  |
| REST routes claimed        | 2 classes, 1 route                  | **1 class, 1 route**        |

The deployed class body was read back and compared with the committed file:
after normalising line endings the two are **identical**. The 848-character size
difference is exactly the CRLF-versus-LF difference across the file's ~848 lines.
A clean deploy now publishes the class that is already running.

⚠ It is safe from the _deploy_, not otherwise finished — **`INT-16` is still
unauthenticated**, so the header token ROMI owes remains the entire
authentication.

### 25.2 🔴 The eleven Anticipay fields are not built

`OI-95` was resolved on 1 September precisely so this could start. `Account`
carries **three** custom fields — `Lead_Email__c`, `Nome_Locale__c`,
`Partita_IVA__c`. **No PEC, none of the five legal-representative fields, no
representative address.** Proven absent by Tooling `FieldDefinition`, which is
not filtered by field-level security.

**Fase 1 development ends 10 September.** The fields themselves are buildable
today — they need no endpoint, no token and no further client answer. What is
blocked is the callout and the error path, not the schema.

### 25.3 🔴 The org has zero project Flows, and one of them was never versioned

Verified two independent ways, because one empty listing is not proof: the
Metadata API `Flow` list is empty, and `FlowDefinitionView` returns **79** flows
of which **none is non-namespaced**.

`Lead_Non_Risponde_Follow_Up` was added on 27 August and deleted on 31 August
with its own commit message saying so — deliberate, and **recoverable from
git**. But §22's predecessor run recorded **two** Flows on 28 August, and
`git log --all` proves only **one** flow file has ever existed in this
repository. The second was org-only and is gone, and **no surviving record names
it**.

Nothing is known to have been lost with it. The point is that the project cannot
tell — the third org-only loss in six days.

### 25.4 🔴 Two named credentials exist only in the org

`Anticipay` and `DocuSign` are configured in the org and exist in **no branch**
of this repository, as do the permission sets `DocuSign`, `Full_Permission` and
`Sales_User`.

A named credential is where the endpoint and the authentication live. Losing one
produces no compile error and no missing-component message — the callout simply
fails at runtime. A sandbox refresh takes both the credential and the only record
of how it was configured.

### 25.5 The integration scaffolding is unchanged, and now blocks a dated build

|                                     | 26 August | 2 September |
| ----------------------------------- | --------- | ----------- |
| `Integration_Configuration__c` rows | 0         | **0**       |
| its object permissions              | 0         | **0**       |
| `Integration_Log__c` rows           | 0         | **21**      |
| Remote site settings                | 0         | **0**       |

The log rows are real traffic, but they come from the **inbound** WooCommerce
endpoint, which uses none of this scaffolding. **Nothing outbound has run.**
`Integration_Configuration__c` still has zero object permissions, so no user can
read it even once a row exists.

### 25.6 Coverage: the number is unmeasured, not measured at zero

`ApexCodeCoverageAggregate` reports **0 covered, 1,646 uncovered, 0%**, up from
1,571 on 31 August as code lands. Against the 75% floor, **nothing can ship —
unchanged and still gating.**

But the figure has been read too literally. **The last Apex test run in this org
is 2026-08-04** — 10 methods, **0 failed** — while classes changed continuously
through 31 August. The aggregate is populated only by a test run and is
invalidated when classes recompile, so the stored 0% measures nothing about the
current code.

**Three project test classes are deployed**, and on their last recorded run they
passed. That does not mean coverage is secretly adequate — three test classes
against 1,646 lines will not reach 75%. It means **nobody currently knows the
real figure**. No test was run, written or offered.

### 25.7 🟢 Org access is fixed, and 🔴 UAT still cannot be exercised

The 1 September lockout no longer reproduces: the check authenticated and
completed a full inventory with no authentication failure, and Aurel Mrruku
confirmed it directly — _"yes its working, we have fixed it"_.

But **every project permission set still reaches exactly one active user**
against **8** active users, unchanged since 28 August. Business users cannot
exercise UAT.

### 25.8 Also verified

- **`Biglietto__c` is confirmed absent.** Asset holds **5** records, not 41, so
  the 37-record dataset was **not migrated**. Asset carries 8 custom fields and
  a Ticket record type; the rebuild has not started.
- 🟢 **`OrderItem.Tranche__c` is now granted** read and edit to
  `Tranche_Management`, closing the 26 August blockage. **Propagation is still
  unbuilt** — 0 of 18 order items carry a tranche.
- 🟢 **The order lifecycle is live and in use** — `Incassato` on 12 of 15 orders,
  and `Order` carries 3 custom fields. This corrects §19's record that the order
  state machine was stock and the object had no custom fields.
- ⚠ **Records stranded on deactivated values, on two objects now**: 3 of 10
  quotes (`Accepted` ×2, `Needs Review` ×1) and 3 of 15 orders (`Activated` ×2,
  `Draft` ×1). A record on a deactivated value cannot be re-saved without being
  moved first.

### 25.9 Two defects in the record itself, both corrected

**The register cited requirement ids that do not exist.** The build-state block
referenced `QUO-01` (four times) and `QUO-06` — there is no `QUO-` prefix among
the 154 requirement ids; the sales area uses `SAL-`. Where the entry text names
a requirement directly it now cites `SAL-08` and `SAL-09`; the entries that
observe the quote **state machine** carry `state_machine: quote` and no
requirement ref, because the register has no id for it. Strict validation now
passes.

**The check's own inventory reported zero email templates, and was wrong.**
Metadata API `listMetadata` cannot enumerate folder-scoped types without being
given a folder, so it returned an empty `EmailTemplate` list and recorded no
unavailability. SOQL proves **88** templates, including the project's active
`WooCommerce_Checkout_Link`. §19's claim that the org held "zero …
EmailTemplate" rested on this artefact and is **withdrawn**.

> An empty result from an instrument that cannot enumerate the thing is not
> absence. It is silence.

## 26. Update 2026-09-02 — the Anticipay endpoint moved, and now works

The third revision of the API documentation in three days, and the first time
anything on this integration has been **proven rather than read**.

### 26.1 🟢 What happened, in two hours

| Time (UTC)   | Event                                                                                                                       |
| ------------ | --------------------------------------------------------------------------------------------------------------------------- |
| **08:21:59** | Aurel Mrruku reports the host **does not resolve**: `HTTP/1.1 404 Not Found`, `Content-Type: text/html; charset=iso-8859-1` |
| **10:18:26** | Andrea Parmeggiani: _"Ho impostato un nuovo terzo livello: romi.pienissimo.com"_ — **v3** attached                          |
| **10:40:45** | Aurel Mrruku: _"Confermo che adesso funziona."_                                                                             |

So **`integration.pienissimo.com`, the host in v1 and v2, never worked at all.**
Every statement written about this API before today rested on a document
describing an endpoint that did not exist. The new host is
**`romi.pienissimo.com`** and it has been exercised by ROMI.

Two hours from report to confirmed fix. That is the second time this counterparty
has turned something around inside a morning, and it is worth recording next to
the failures.

### 26.2 v3 changes the host and nothing else

Verified by diffing the extracted text of v2 against v3 — not inferred from the
mail body. **Two lines differ**, both carrying the hostname. Everything else is
byte-identical, which means all of the following **survived a third revision
unchanged**:

- the **`data_di_dascita_legale_rappresentante` typo** (§23.7, OI-105) — three
  revisions, still there, because **nobody has asked**
- the **entirely absent error response body** (§23.4, OI-107)
- the `404` description still naming **Salesforce** as the system searched
- **the bearer token** — the same string since 31 August, now sent four times

### 26.3 🔴 Reachability is not the contract

A confirmed call is not a working integration. **No lookup has ever run**: no
`200`, no `404`, no error body has been observed by anyone. What is proven is
that the hostname resolves and TLS terminates. Everything about the payload is
still a reading of a PDF.

### 26.4 🔴 The dead host produced a finding worth more than the fix

The failure Aurel Mrruku hit by hand is precisely the one the house callout
engine handles worst.

An HTML `404` from a wrong hostname gives `404` a **third meaning**, on top of
_VAT number unknown_ and _not cached under `env=test`_:

| `404` because                                 | Body                                 | Distinguishable by      |
| --------------------------------------------- | ------------------------------------ | ----------------------- |
| the VAT number is genuinely unknown           | the API's error shape (undocumented) | —                       |
| `env=test` and the company is not cached      | same as above                        | **nothing**             |
| **the endpoint is wrong or the host is down** | `text/html`                          | **`Content-Type` only** |

Trace it through `API_Callout_Engine`: the send succeeds, `Is_Error__c` is never
set (§23.4 defect 1), `deserializeResponse` tries to parse **HTML as JSON**,
throws, and the `catch` rebuilds the log row **without `Response_State__c`**
(defect 2). **A completely dead endpoint would be recorded as an Apex parse
error with no HTTP status and no error flag** — something that reads like a
Salesforce code bug, not an outage.

Aurel Mrruku diagnosed it in seconds because he was in a mail client. Through
the engine as it stands, it would have been invisible. **This raises the priority
of the status-check-before-deserialise fix**, which was previously defensive
coding against a shape nobody had seen.

### 26.5 ⚠ The org's `Anticipay` named credential predates the move

The 2 September org check (§25) found a named credential `Anticipay` configured
in the org and in **no branch of this repository** — at **08:05–08:14Z**, which
is _before_ the new host existed and _before_ Aurel Mrruku had even reported the
old one dead.

So it was created against the only hostname anyone had: the one that never
worked. **It very probably carries `integration.pienissimo.com`.** Because it is
org-only there is no diff, no review and no deploy that would surface it; it
simply fails at runtime, as the HTML `404` described above.

**Check it in Setup before anything is wired to it**, and correct the host as
part of the retrieve §25 already asks for. ⚠ Read the endpoint only — the token
must not be copied anywhere.

### 26.6 Where this leaves the build

🔴 **Still eight days to 10 September, and the eleven fields agreed on
1 September are still not built.** The endpoint working removes an excuse, not a
blocker — the field build never needed an endpoint or a token. It remains the
cheapest unblocked work on the project.

Two small asks are now overdue and belong in **one** mail to Andrea Parmeggiani:
**an example of each error response**, and **the `dascita` typo** — fix or freeze.
He has revised the documentation three times in three days; there is no reason to
think a fourth is hard.

## 27. Update 2026-09-02 (evening) — the Anagrafica Articoli session, drilled from the transcript

The 2 September client session was noted the same morning from the Gemini summary
mail, and that note said in its own first line that the full drill was still
owed. **The Gemini document, carrying the complete 1h16m37s transcript, became
readable in Drive at 10:36Z.** It was read in full by the nightly sweep. This
section is what the transcript adds.

Present: **Elisa Migliano and Fabrizio Paganelli together in one room** — he
attended and does not speak on the recording — with Andrea Di Cicco, Aurel
Mrruku, and Elena Spini a few minutes late.

### 27.1 The two questions the client came with

The 1 September mail promised _"un paio di domande"_ that were in neither the
mail nor the workbook, and the record has been carrying them as unknown. **They
were asked verbally at the top of this call and both were answered.**

1. **_"vale la pena di impegnare un campo di mexal per solo 15 codici
   articolo?"_** — **No.** `Tipo biglietto` becomes a Salesforce-only field,
   editable by system administrators only, and the product-registry menu is to be
   visible _"esclusivamente all'account amministrazione@pienissimo.com"_. That
   also retires the double-coding trick agreed on 26 August, where one scarce
   Mexal field was to carry two classifications packed together.
2. **_"prezzo di listino sui ci metto zero, dico bene?"_** — **No.** The
   bundle-only codes keep their real list price; the bundle-specific price is set
   when the article is attached to the bundle. That is the same mechanism the
   open change request `OI-93` asks for, which makes the two consistent for the
   first time — though nobody in the room appeared to know that request existed.

⚠ **Authorship correction.** The workbook was mailed from Fabrizio Paganelli's
address and the record has been treating it as his. On the recording **Elisa
Migliano says she wrote it**: _"questo qui è un file che ho fatto io a mano."_
Ask her about its contents.

🔴 **`Tipo biglietto` has no validation and both sides know it.** Aurel Mrruku
said so plainly — _"se metti su un prodotto una tipologia di biglietto che non
c'entra niente con quel prodotto, lì non ti posso aiutare"_ — and the mitigation
agreed is access control, not logic. About 15 codes carry a value out of a course
registry of 40-50 rows, so roughly twenty manual updates a year.

### 27.2 Anticipay is called for every account, including foreign ones

**This is the reversal of the section.** The 1 September call established that
Anticipay serves Italian companies only and that a foreign VAT always returns
`404`; §24 read that as answering the foreign half of `INT-18` in the negative.

Andrea Di Cicco proposed the economy — _"secondo me non la facciamo proprio la
chiamata se estera"_ — and Aurel Mrruku offered to gate the call on a country
field. **Elisa Migliano argued for calling every time**, on a ground that is not
about Anticipay at all:

> _"nelle partite IVA estere soprattutto ci sono dei caratteri speciali… a
> prescindere secondo me è bene che ci arrivi comunque una sorta di errore per
> controllare che non abbiano scritto cose inusuali."_

Tutors type these by hand and some arrive from public web forms. So the call is
**also input validation**, and the error is the product rather than a failure.
Agreed: _"quindi io lo farei sempre la chiamata verso anticipay."_

**The failure path was designed in the room**, and it closes a gap open since
6 August — the administration address nobody had supplied. On a failed lookup a
mail goes to `amministrazione@pienissimo.com`, and Aurel Mrruku added the detail
that makes it usable: _"nella mail mettiamo proprio il link del dato su
salesforce, così se cliccate entrate e controllate."_ The account is created in
Salesforce either way; Anticipay is a check on it, never a gate.

🔴 **Two things this now rests on, and neither exists.**

First, **the error body for a foreign company is not documented.** Elena Spini
went looking for it during the call and did not find it: _"la cosa estera in
effetti non c'è negli errori. Non so cosa può rispondere."_ Aurel Mrruku's
reading is that it falls into the generic `404`, which would make it the
**fourth** meaning on that one status code after _VAT unknown_, _not cached under
`env=test`_ and _wrong hostname_. That is an inference, not a contract.

Second, **the notification cannot fire as the code stands.** `Is_Error__c` is
never set for an HTTP error, so the agreed mail would be silent for exactly the
`404` the design is built on — the defect §23 recorded as generic now has a
client-agreed feature sitting on top of it.

**The outstanding ask to Andrea Parmeggiani has therefore changed shape.** It is
no longer "an example of each error body": it is _what does the middleware return
for a non-Italian VAT, and how is that distinguishable from a VAT that is simply
unknown?_ Without the distinction the notification cannot say which happened and
administration has to open every one.

### 27.3 The Mexal order tracciato, written down for the first time

The second half of the call is Elisa Migliano reading her Mexal screens aloud
while Andrea Di Cicco maps them. Everything written before today assumed one
order type; there are two.

| Rule                    | Services             | Books                |
| ----------------------- | -------------------- | -------------------- |
| **sigla**               | `OC`                 | **`BC`**             |
| **causale**             | 1 IT · 2 SM · 3 else | 4 IT · 5 SM · 6 else |
| **magazzino di uscita** | 1                    | 2                    |
| **costi ricavi**        | 3 (servizi)          | 1 (materie prime)    |
| **IVA**                 | exempt, `E01`        | exempt, `E10`        |

Books never share an order with services. `BC` was a late catch — _"questa c'era
sfuggita effettivamente"_ — and the cost-centre values were recalled rather than
read (_"se non ricordo male"_), so both want confirming against a real document.

🔴 **Every order line must carry a `data di scadenza`, and it is the tranche due
date.** Andrea Di Cicco: _"è per le tranche."_ Elisa Migliano: _"oggi noi non la
gestiamo, però un domani andrà messa."_ So the tranche stops being a
Salesforce-only concept and becomes part of the ERP tracciato — new behaviour on
**both** sides, agreed eight days before the end of Fase 1 development, and
unestimated. Note that `OrderItem.Tranche__c` exists, is deployed, and **no Apex
in the repository writes it**.

🔴 **New: `OI-110`.** Elisa Migliano needs `codice agente`, `zona` and
`classificatore rete` on the order header, and Andrea Di Cicco could not find
them in the field set his integration reads. The three fields are how commission
is calculated: the tutors are the sales network, all have CRM access, some are
employees and **two work under agency contracts and are paid commission**.

On the customer side: fiscal residence is **derived automatically from the
country code** into five values, closing `OI-97`; `tipo fattura elettronica` is
the B2B value for Italian companies and blank for everyone else — **the blank was
verified against a real record and the B2B code was guessed** (_"potrebbe essere
S"_); PEC drives electronic invoicing; the currency is **Euro only**, which
retires the 26 August unknown about `valuta = 1`; and only listino 1 is used.

`OI-109` closes by withdrawal: Elisa Migliano dropped the codice destinatario SDI
herself — _"comunque non ci serve"_ — a day after asking for it.

### 27.4 The customer registry gets a series, and the client asked for it

Elisa Migliano raised it, with the number that makes it a problem: the Zoho
customer registry has **150 fields**, and _"sono andata in confusione io da sola
con me stessa, su un'anagrafica che conosco."_ Her proposal — half-hour calls,
one table at a time, deciding for each Zoho field whether Salesforce needs it —
was accepted.

**Three client-facing sessions were booked the same morning**: `Data Model`
Parte 1 on **3 September 11:00**, Parte 2 on **4 September 16:00**, Parte 3 on
**7 September 11:00**.

🟢 **And the input to them arrived the same afternoon.** Elisa Migliano filled
ROMI's shared workbook straight after the call — Drive modification 14:05:38Z,
Fabrizio Paganelli's mail _"Abbiamo aggiornata la tabella condivisa. A domani"_
at 14:06:38Z. `OI-24`, open since 2 July and gating, has substantially arrived:
Zoho field lists for Lead, Account, Referente, Opportunità, Offerta and Articoli,
with the **Account sheet grouped into sections** — `Dati Anagrafici`, `Dati
Tecnici`, `LEGALE RAPPRESENTANTE`, `MEXAL`, `MEXAL - DATI PER PROVVIGIONI`,
`UTILIZZATO PER PERFORMANCE` and a large **`NON UTILIZZATO O OBSOLETO`**, which
is the client saying field by field what not to migrate.

🔴 **Still empty: the Ordine field list, Utenti, Profili, and the initial-load
plan.** The `Flussi` sheet carries only F-1 (Salesforce → ERP account upsert,
realtime, _"scatta alla prima opty won"_) and F-2 (ERP → Salesforce, nightly
batch); F-3 to F-7 are blank, so every other integration has a slot and no
content.

🔴 **One sheet contradicts a decision taken the day before.** The
`LEGALE RAPPRESENTANTE` section shows the representative's residence already
**split into street, town, province, postcode and country** in Zoho, while the
1 September room agreed to model it on Account as **one free-text field**.
Migrating structured data into unstructured is lossy and irreversible. **Raise it
at Parte 1.**

⚠ **The workbook is populated with live records** — a real company with its VAT,
PEC and IBAN, a named legal representative with codice fiscale and date and place
of birth, a named lead and a named contact. That it exists is recorded here; none
of it is reproduced, and none of it may be.

### 27.5 The calendar nobody laid over the plan

Elena Spini, while picking dates: _"noi dal 9 all'11 siamo a un evento aziendale,
quindi 9 10 11 anche noi non ci saremo."_

🔴 **Fase 1 development is supposed to end on 10 September, inside that offsite.**
Nobody in the room connected the two, the date was not renegotiated, and the
project plan was not mentioned. Counting from tonight that leaves **four working
days**, three of which carry a client session — against the eleven Anticipay
fields (unbuilt), the Asset build from scratch (unstarted), the whole Salesforce
side of WooCommerce (unstarted), the campaign parent/child model (unbuilt), the
tranche remainder, and now the order tracciato agreed today.

Elisa Migliano is also unavailable on **17 September, 09:00-13:00**.

### 27.6 One thing outside the meeting

🔴 **Nobody has confirmed that Pienissimo owns DocuSign.** Aurel Mrruku asked
Elena Spini directly the same afternoon: _"hanno già un contratto con loro?"_ Her
answer separates the want from the contract, and only the want is settled — _"si
DocuSign per la firma del preventivo lo vogliono"_ … _"richiedo conferma, ma mi
aspetto di sì."_ A developer sandbox is free; the production tenant needs a signed
commercial agreement, go-live is 6 October, and a licence purchase was claimed by
telephone in July and never confirmed since. `BIG-13` is still `open` in the
register, and the org already carries an org-only `DocuSign` named credential —
so something is wired to an account nobody can name. New row `OI-111`.

## 28. Update 2026-09-03 — Data Model Parte 1, and a community that arrived on its own

Two unrelated things happened on 3 September. The first was planned; the second
was not in any tracker.

### 28.1 The session

**`[ROMI-PIENISSIMO] - Data Model: Parte 1`, client-facing, 10:59 CEST, booked
for one hour and run to 2h08m.** Present: Elena Spini, Aurel Mrruku, Andrea Di
Cicco, Elisa Migliano, Fabrizio Paganelli. Sabatino Rinaldi was invited optional
and did not attend. Drilled from the full transcript; fifteen decisions recorded
as agreed, one formally deferred, sixteen actions out.

This is the first of the three sessions Elisa Migliano asked for after saying she
had confused herself on a registry she knows — _"sono andata in confusione io da
sola con me stessa"_ — and it covered **the Account object and nothing else**.

### 28.2 Who owns the customer registry, and when

The largest thing the session settled, and it was not in the record before:

1. **Salesforce creates the account** and pushes it to Mexal **immediately before
   the order is created**.
2. **From then on Mexal owns the anagrafica.** Later changes are made on Mexal
   only.
3. **A nightly batch returns them to Salesforce** — the client's own `F-2`, and
   Aurel Mrruku's _"get notturno"_. **It does not exist**: new row `OI-116`.
4. **Salesforce locks its administrative and accounting fields** once
   `Codice Cliente Mexal` is populated, editable only by amministrazione, by
   validation rule. **Also does not exist**: new row `OI-117`.

Commercial fields sit outside the lock. The hour the session spent sorting 150
fields into **Dati Commerciali / Dati Tecnici / MEXAL / MEXAL - DATI PER
PROVVIGIONI** was not tidying: those sections **are** the lock's boundary.

### 28.3 The commission fields, answered from the other direction

`OI-110` asked why `codice agente`, `zona` and `classificatore rete` could not be
found in the Mexal order call. They are not supposed to come from there.

**They are inherited from the Salesforce user — the tutor — assigned to the
account.** Fabrizio Paganelli demonstrated the existing behaviour live: change
the account's owner and all three follow. **On the order they freeze**, because
commission belongs to whoever held the customer when the order was accepted —
_"tu puoi cambiare l'agente a livello di account, ma a livello di ordine deve
rimanere quello precedente,"_ confirmed in the room.

**Mexal reconciles the rest by itself.** Receiving an order whose agent differs
from its own registry, it rewrites the registry and returns the pairing on the
nightly flow. Aurel Mrruku asked whether Salesforce had to notify anything; the
answer was no.

🔴 What remains of `OI-110` is one question, not two: **whether the Mexal
order-creation call can carry the three fields on the wire.** Andrea Di Cicco's
JSON update and test send, owed since 2 September, have appeared on no source.

### 28.4 Ragione sociale continuity

Three mechanisms, agreed, none built (`OI-118`): an **inner lookup** on Account
labelled **`Azienda Precedente`** chaining back **five** predecessors;
**History Tracking** on the critical fields within Salesforce's **10-field**
limit; and the predecessor's code passed to Mexal's **`codice alternativo`**.

🔴 **Traversal is not aggregation.** A five-deep lookup lets a person click
backwards; it does not make a report sum orders across predecessors, and roll-ups
do not cross this kind of lookup. Fabrizio Paganelli asked for statistics.

### 28.5 The field-by-field pass

**Renamed** — `codice cliente esterno` → **`Codice Cliente Mexal`**;
`Ultima Verifica Credit Safe` → **`Ultima Verifica Anticipay`** (⚠ **Credit Safe
was the predecessor VAT-lookup provider**, never before named in the record).

**Added** — `Azienda obsoleta`; **`Azienda Test`**, so internal sales rehearsals
can be excluded from the commercial statistics; the three ATECO fields, whose
source is `OI-112`.

**Deleted** — company-level marketing email and commercial phone (both are
contact-level; the administrative phone stays and becomes mandatory); `Livello`;
`Stato cliente`; the RID and legacy contract-signature fields; and **the whole
legal-representative block**, which is the best thing to happen to `OI-95`:
Fabrizio Paganelli _"per me li potete eliminare tutti"_, Aurel Mrruku _"Li
toglierei tutte in base a quello che ci restituisce. Faccio io il mapping."_ The
Salesforce field list becomes a consequence of the live Anticipay response
instead of a list agreed from a PDF.

**Moved** — `Tipologia Attività` leaves the Account for the **Preventivo** as a
non-restrictive picklist; Elisa Migliano owes the values (`OI-115`).

**Kept deliberately** — the **SDI**, which Fabrizio Paganelli wants populated
against a future change in the rules even though San Marino ↔ Italy uses the PEC.
⚠ **`OI-109` recorded the SDI as withdrawn on 2 September**, because Elisa
Migliano did not need it _from Anticipay_. Here the same field is kept and fed
_from Mexal_. Two people, opposite reasons, 24 hours apart, neither aware of the
other.

**Deferred** — whether Mexal needs both the billing and the shipping address
(`OI-113`), the session's only formal deferral; and whether the RFM
`Stato Azienda` migrates at all (`OI-114`).

### 28.6 A whole-system decision taken in passing

🔴 **Every label and every state on Salesforce will be translated into Italian** —
offers and orders included. Recorded as agreed, by all participants. It touches
every layout, picklist and state machine already built, and **nothing in the
session estimated it.**

### 28.7 What the session did not reach

🔴 The **Lead table was deliberately skipped** so Sabatino Rinaldi can be present,
and **Utenti, Profili, the Ordine field list and the initial-load plan were not
opened at all** — the same four gaps `OI-24` recorded on 2 September. **Two hours
produced one object.** Parte 2 (4 September, 16:00) and Parte 3 (7 September,
11:00) have one hour each for the remainder, plus a Lead session needing a
participant who has not been attending.

🟢 Elena Spini acted on her own template actions within four minutes: the shared
workbook was modified at 11:11:04Z. The `NON UTILIZZATO O OBSOLETO` block is gone
and the Account sheet now carries the sections, renames and additions agreed in
the room.

### 28.8 An entire Experience Cloud community merged the same afternoon

**PR #31, branch `DevMain_RexhinaPien`, opened by Rexhina Hysi at 14:21Z and
merged to `DevMain` by Aurel Mrruku at 15:02:59Z — 41 minutes later. 82 files,
+4,402 lines.** It contains a `Landing Page` Experience site, its network and
profile, a 67-file experience bundle, and two LWCs with their Apex controllers:
**`participantRegistrationPage`** / `ParticipantRegistrationController` (576
lines) and **`quoteAcceptancePage`** / `QuoteAcceptanceController` (268 lines).
It was published to the Pienissimo UAT sandbox at 13:48Z and again at 14:10Z —
**before it was merged**.

🟢 **It builds `OI-78` and `OI-68` on one shared surface**, which answers the
question both rows left open: yes, the participant page and the quote page are
the same site.

🟢 **The quote page uses the agreed lifecycle** — `In Trattativa` and `In Attesa
Accettazione` actionable, `Accettato` / `Rifiutato` as outcomes. The first time
built code has matched what `OI-59` fought for. ⚠ It is code, not configuration:
if the org picklist still lacks those values, the controller fails at run time.

🔴 **`OI-86` is answered by build and still open in the record.** The question was
Salesforce community versus the marketing platform's own page; the deciding call
with Rebecca Marmo has never been scheduled beyond _"after 17 August"_; no
session minuted it and the PR has no description. A developer was told to work on
_"the Pienissimo community"_ in a Slack DM on 2 September and the community
merged the next day. **A build is evidence of what happened, not a record of a
decision** — and Rebecca Marmo has not been told.

🔴 **The quote page skips DocuSign entirely.** The agreed flow is accept →
DocuSign → on signature the quote flips and the order is generated. The built
`submitAction` sets `Quote.Status` on the click; there is no envelope and no
order generation. It arrived the day after `OI-111` recorded that nobody has
confirmed the client owns DocuSign, and **nothing anywhere connects the two** —
equally consistent with a first pass that has not reached the signature step.
**Ask, rather than infer.**

🔴 **Neither page has application-level authentication.** Both controllers are
`without sharing`; the quote page's `submitAction` takes a bare **quote id** and
writes, and the participant page's `loadPage` and `findContact` take a bare
**account id and campaign id**. The whole access check is that the ids parse and
the records exist. Salesforce ids are not secret — this project mails them out
deliberately, in the marketing link and in the WooCommerce checkout link. **Third
instance of the same pattern**, after `INT-16`'s unauthenticated WooCommerce
endpoint and the checkout link that carries the opportunity id in clear. Worth
fixing once as a signed, expiring token rather than three times.

⚠ **+844 uncovered Apex lines in one day**, against a deficit last measured at
1,571 lines and zero covered. Recorded because the coverage records are the brief
for the test suite; **not acted on**, per the standing instruction that the suite
is written once, as its own task, before the production deploy.

### 28.9 Two calendar facts

⚠ **The 9–11 September ROMI company event is now corroborated in writing.**
Gianpaolo Motta, mailing an external contact on an unrelated subject: _"(da
mercoledì a venerdì saremo out)"_. **Fase 1 development ends on 10 September**,
inside it.

⚠ **Elena Spini is off on 14 and 15 September.** She moved the 14 September
internal follow-up to **Thursday 17 September, 14:15–15:15 CEST**, and lengthened
the recurring slot to an hour because _"andiamo sempre lunghi"_. Between 9 and
17 September there is **one working day** with the full team available.

### 28.10 Also noted

⚠ **The production My Domain `pienissimo.my.salesforce.com` is provisioned and
"ready to be deployed"** (Salesforce notice, 08:06Z). Not deployed. First
movement on the production org in the record.

⚠ **`Flows & Objects.drawio` moved a fifth time** at 09:20:01Z, about 100 minutes
before the session — so probably preparation for it. **It was not decoded**: the
Drive text reader cannot render the format, and every previous decode was done by
hand from the XML. Worth taking before Parte 2.

⚠ **The Slack canvas is now eight client sessions behind** — re-read directly
this run, and its newest entry is still 20 August.

## 29. Update 2026-09-04 — Data Model Parte 2, an edition table that ships empty, and two records that were wrong

Four things happened on 4 September and only one of them arrived through a
message. The session was drilled from its full transcript; everything else came
from the repository, a Postman file and a Notion notification.

### 29.1 Data Model Parte 2 — the contact registry, finished inside its hour

Client-facing, **16:04 CEST, 1h01m33s**. Present: Elena Spini, Aurel Mrruku,
Andrea Di Cicco, Elisa Migliano. Unlike Parte 1, which overran by 108%, it kept
to its slot and completed what it opened —
[the minute](../notes/meetings/2026-09-04%20Data%20Model%20Parte%202.md).

**The shipping address becomes a hidden mirror of billing.** Both sets exist in
the data model, the shipping set is populated automatically from the billing
values, hidden on the Salesforce screens, and both are passed to Mexal. The
stated reason is to stop Mexal rejecting an order for a missing address.

That is a workaround adopted **before `#113` was answered**, and it is worth
being precise about what it buys and what it costs. It removes eight fields from
the critical path, which is real relief four working days from the Fase 1
deadline. But if Mexal genuinely requires a _distinct_ shipping address for some
customer, a mirrored billing address is a **wrong value rather than a missing
one** — and a wrong address that passes validation is worse than a rejection,
because nothing reports it. The failure moves from order creation to delivery.

**Contacts get a role picklist instead of duplicate records** — `commerciale`,
`amministrativo`, `amministrativo e commerciale` — and the distinction is
load-bearing, because **commercial contacts are the recipients of event
tickets**. 🔴 The client's own workbook, saved at 15:03:03Z **during the same
call**, gives the third value as `Piattaforma` instead. Two of three match; the
one that differs is precisely the combination value that makes the whole design
work (`#120`).

**The reference contact becomes editable inside the quote**, with a
self-deactivating `contatto principale` flag — Aurel Mrruku's case was chains and
franchises where each site answers to a different referent.

**Five fields leave the Contact**: `Origine lead`, `Telefono abitazione`,
`Segreteria`, `Tipologia attività` and `Contatto obsoleto`. ⚠ The
`Tipologia attività` deletion is the **Contact** field and does **not** reverse
`#115`, which moves the Account-level field onto the quote. The name now appears
on three objects and has been decided differently on each.

**`#112` is resolved, and the answer is yes.** Elisa Migliano went to Andrea
Parmeggiani herself rather than waiting for the queued mail: Anticipay will
return the **ATECO code, its description and the codice fiscale**, in the same
call. The documented eleven-field response is therefore incomplete — the second
time it has been wrong by omission rather than wrong. ⚠ **The two mails
confirming it are not in the swept mailbox**, so this rests on the meeting record
and whoever maps the response will need to find them.

**DocuSign moved, verbally.** Elena Spini: _"comunque tutto confermato… ha detto
che Massimo settimana prossima ci fa sapere."_ The delay is attributed to
DocuSign's own sales team being on holiday rather than to the client's silence,
and there is a named contact for the first time. Nothing is written down, and the
window is narrowing: the client's tour starts Tuesday 8 September and Sabatino
Rinaldi has stopped answering his phone.

🔴 **The calendar does not match what the room agreed.** The group agreed to move
to Tuesday. What was booked is a **new `Parte 4`** (Tue 8 Sept 12:00–13:00) while
**`Parte 3` remains on Monday 7 Sept 11:00, with Andrea Di Cicco invited to a
slot he said he could not attend.** No cancellation appeared on any source. Both
readings are coherent — a Monday hour with a reduced cast is exactly what Elena
Spini proposed first — and one message settles it. Against a 10 September
deadline the difference is one of four remaining working days.

🔴 **The same four gaps survive a third session**: Utenti, Profili, the
initial-load plan and the Ordine field mapping. The Ordine sheet did gain a
requirement — _"Codice Agente, Classificatore Rete, Codice Zona"_ (`#110`) — but
no mapping. The Lead table was not opened either, and Sabatino Rinaldi, for whom
it was deferred, is unavailable from Tuesday.

### 29.2 The edition mapping table shipped, and it is empty

**PR #34 builds `Mappatura_Edizione__c`** —
[`#96`](../notes/objects/The%20Mappatura%20Edizione%20object.md), and faithfully.
All three properties the record called easy to get wrong are honoured:
resolution is **per order line and per bundle component** (which is the case that
killed the one-active-child-campaign rule on 26 August), the windows match
`Order.EffectiveDate`, and _colonna G_ exists as `Data_Evento__c` with its
purpose written into the field description.

🟢 **Two things were built that nobody specified, and both are improvements.**
The product key is a **lookup to `Product2`** rather than a text article code, so
it cannot drift from the registry or be broken by the code-normalisation hazard.
And **overlapping active windows are refused** by a before-save trigger, in one
bounded query — without which the edition of an order line would be ambiguous.
Neither was asked for.

🟢 **Campaign record types `Campagna_Padre` and `Campagna_Figlio` arrived with
it**, with validation rules — the first time the parent/child campaign model
exists as metadata rather than as a design note.

🔴 **But `assignCampaigns` throws rather than degrading**, and it runs when an
Order transitions into **`Incassato`** — a state 12 of 15 orders were already in
at the 2 September check. So an unmapped ticket-generating product does not block
order creation; it **blocks the order reaching `Incassato`, and rolls the update
back**. The table is hand-maintained, has no rows in source control, and **nobody
has been asked to populate it** (`#121`). It should also be sequenced against
`#98`, since re-creating the ~1000 Mexal articles would orphan rows entered
first.

### 29.3 A `git diff` found two records that had been wrong for two sweeps

Both were fixed on **2 September** in commit `9b38d1a` and were already present
in `DevMain` at the 3 September trace's own commit.

✅ **`#107`'s three code defects are all fixed.** `Is_Error__c` is now set from
the HTTP status on the success path; `Response_State__c` is set **before** the
deserialize and the `catch` reuses the same log row, so the status survives a
parse failure; and a non-JSON body — the HTML `404` from a wrong hostname —
short-circuits to a clean log instead of throwing. Only the client-side half
remains: the error bodies are still owed and no lookup has ever run.

✅ **The Anticipay field-build risk is resolved.** `Account` carries **ten**
custom fields, including `PEC__c` and all five legal-representative fields —
exactly the `#95` design. The org check that raised the risk ran at 08:05–08:14Z
on 2 September, **hours before the commit**; it was correct when taken and stale
by that evening.

⚠ **The method lesson is the 3 September one from the other side.** That run
concluded that a pull request is a source. This one adds: **an org check is a
photograph of a moving branch**, and a `git diff` against the previous watermark
would have caught both of these in one command.

### 29.4 The WooCommerce endpoint exists, and so do two loose credentials

Anita Aga sent Aurel Mrruku a Postman collection by mail (16:23, 16:37 CEST) and
Slack DM (17:08) carrying a working call against the inbound Apex REST route.

🟢 **The authentication is stronger than the record feared** — **OAuth 2.0 JWT
bearer**, a signed assertion exchanged at the Salesforce token endpoint for a
session used as the bearer, not the static shared secret `INT-16` warns against.

🔴 **Sabatino Rinaldi has been given neither the endpoint nor the credential.**
His side has been ready since 27 August and the integration tests were set for
the week of 31 August (`#102`).

🔴 **Both credentials were circulated in plaintext across two systems, and the
JWT assertion's expiry is roughly sixty years out** — effectively a permanent
credential for a UAT integration user
([the risk](../notes/risks/Risk%20-%20Salesforce%20integration%20credentials%20were%20circulated%20in%20plaintext.md)).
Rotate them, and do not carry the pattern to production — which is closer than it
was, since `pienissimo.my.salesforce.com` was provisioned on 3 September.

⚠ `INT-16` is **not** closed by this. Platform authentication is a different
guarantee from the class verifying its caller, and the org was not opened this
run.

### 29.5 Three smaller things

⚠ **The Anticipay failure mail is built and addressed to the developer.**
`AnticipayErrorNotificationService` does exactly what was agreed — it filters the
log rows on `Is_Error__c` and sends — but to a **hardcoded ROMI address**, where
the agreed recipient is `amministrazione@pienissimo.com` with a link to the
record (`#119`). It reads like a placeholder and is merged unmarked.

⚠ **An external Gmail address requested access to the internal Notion status
page**, and the request is unanswered (`#122`). That page names people and
carries internal risk language; `site/` is the sanitised surface. The identity is
unknown to the record and should not be inferred from the name.

⚠ **`#tproj-pienissimo` broke a week's silence, and mostly repeated itself.**
Elena Spini posted a status at 19:48 CEST — but its **red-flag block is copied
verbatim from 28 August and five earlier posts**, so the phase-2 scope dispute it
describes is **not** new movement. The only new content is that the data-model
sessions are the current activity and that **Sabatino Rinaldi has stopped
answering his phone** because the client is busy with an event. The canvas is
unchanged and now **nine client sessions behind**.

---

## 30. Update 2026-09-07 — three sessions, a contested go-live, and Fase 2 parked

Three Pienissimo sessions ran on 7 September: `[PIENISSIMO]- Interna Flussi MKT`
(ROMI-internal, 10:00 CEST), `[ROMI-PIENISSIMO] - Data Model: Parte 3`
(client-facing, 11:06 CEST) and `[PIENISSIMO] - Follow-up Interno` (ROMI-internal,
17:01 CEST). The first two were drilled from their full transcripts; the third has
no transcript and is read from its Gemini notes.

### 30.1 Go-live moved to 21 September, in a room with no client in it

The internal follow-up agreed, under `Concordato`, **go-live 21 September 2026
with approval by 13 September**, release to production preceding go-live.

🔴 **Every governing document in this project says 6 October 2026** — `CTX-02` in
both prose documents, both milestone tables, the `M` priority definition, the
Fase 2 escalation rule, and §10.1 above. 21 September is **fifteen days earlier**,
yet the session describes it as a _slittamento_ that **adds** development and test
weeks, which only makes sense against a plan whose go-live was earlier than 21
September and which **is not in this repository**.

Either ROMI's internal plan has diverged from the signed requirements, or the date
has genuinely been pulled forward. The two readings have opposite consequences and
the notes do not distinguish them. **Nothing has been changed in the register**:
`REQUISITI.it.md` is the text presented for signature, and no source shows
Pienissimo being asked. Item **#124** carries the conflict.

It collides with the Fase 1 development deadline of 10 September falling inside a
**9–12 September** offsite (four days, Wednesday to Saturday morning, as described
in this session), with Elena Spini being off 14–15 September, with the edition
mapping window that sits "immediately before go-live" (#121), with the unscheduled
Apex test suite, and with client demonstration sessions being organised **from 24
September** — after the proposed go-live.

### 30.2 Fase 2 is parked, and work is being deferred into it

**Fase 2 is held back until the client confirms payment.** Elena Spini restated
the aim of getting it quoted to cover the accumulated out-of-scope work. That is
the first movement on the phase-2 dispute since 24 July, and it is a **ROMI
posture, not a client answer** — Daniela Morgese has still not been approached
(#83).

🔴 **In the same session, the Mexal scadenzario correction path was deferred to
Fase 2.** Fabrizio Paganelli had asked for asset status to follow unpaid invoices
and for incassi and tranche errors to be correctable; Andrea Di Cicco assessed it
as needing a sequence of calls deleting and recreating orders and invoices. So
client-facing scope moved into a phase with no quote, no date and no payment, and
the notes do not connect the two decisions.

The session also opened on **accumulated project delay**, attributed to workload
and to unforeseen marketing requirements — the rinuncia button is named as the
example — with Aurel Mrruku raising that requirements keep changing and Andrea Di
Cicco proposing that **Gianpaolo Motta be pre-warned**.

### 30.3 Six Mexal decisions that make the integration buildable

- **Header coordinates are static**: `azienda = PE`, `anno = 2025`, set in code.
  Authorization is basic — a base64 user-and-password pair. 🔴 **`anno = 2025` is
  hardcoded against a 2026 go-live and nobody raised it.**
- **The modified-customers POST gets a field filter**, because the unfiltered
  response risks breaching JSON size limits; pagination is to be evaluated.
- 🔴 **PUT or PATCH is required for customer update** — POST on an existing account
  fails on a duplicate partita IVA. And **the customer is pushed on every order
  creation**, as an empty update when nothing changed, so every order after a
  customer's first hits the broken path (**#125**).
- **Invoices are generated manually** on Mexal by Fabrizio Paganelli. Salesforce
  retrieves the progress of non-final invoices with a GET over documents modified
  in the last 24 hours.
- **Agent lookup is manual**, chosen to route around Salesforce user licence and
  permission problems (#110).
- **The shipping address is never read back from Mexal** — Salesforce sends it and
  owns changes. So the Parte 2 hidden mirror is **one-directional by design**, and
  a wrong address is wrong on both systems with no return path (#113).

🟢 **Product-to-campaign mapping now has a _when_**: products loaded from Excel
first, mapping entered by hand in the days immediately before go-live — the first
statement anywhere of when `Mappatura_Edizione__c` gets populated, though still
**not by whom** (#121). **In-flight orders must be closed directly from
Salesforce**; the wider migration of historical customers, accounts and orders
raised concerns and produced no plan.

### 30.4 Data Model Parte 3 finished the contact registry

Client-facing, 11:06 CEST, **1h12m02s**. Present: Elena Spini, Aurel Mrruku, Elisa
Migliano, with **Rebecca Marmo by telephone for two minutes**. **Andrea Di Cicco
did not attend** — he said so in the ROMI group DM at 09:12:53 CEST — which
resolves the 4 September calendar ambiguity the first way: Parte 3 was **not
cancelled**, it was held with a reduced cast, and Elena Spini sent an updated
invitation that morning.

🟢 **Consents stay on the Contact; edition participation moves to Campaign and
CampaignMember.** `Consenso finalità commerciali` and `Consenso profilazione`
become picklists with `Autorizzo` / `Non autorizzo` and a **blank default**.
Rebecca Marmo confirmed the Zoho behaviour this fixes: consent carries forward
automatically to later tickets and **only the edition is overwritten**, because
Zoho holds a single `ultima iscrizione` block per contact.

⚠ **A migration consequence nobody in the room raised**: Salesforce wants one
CampaignMember per edition attended, and Zoho holds only the latest, because each
registration overwrote the last. **Historical edition participation is not
migratable from that field.**

🟢 **The Zoho tag vocabulary is decoded and retired.** `<EVENT>_I` means
_iscritto_ and `<EVENT>CP` means _contatto principale_ — `FMF_I`, `FMFCP` for the
Food Marketing Festival. These become CampaignMember status values, and the whole
tag block was deleted from the Contact in session.

🟢 **The primary-contact rule is sharpened.** The participant-data link goes to
whoever the **preventivo** was made out to — possibly an assistant, not the
titolare — and the `contatto principale` flag is set by hand by tutors and **is
sometimes absent**. Agreed: the form's contact field is **mandatory, freely
selectable among the account's contacts, pre-filled with the contatto principale
where one exists, and editable**.

**Deleted from the Contact**: the whole second-address block, the Google Ads
block, `Nome campagna di annunci`, the `Invio email contatto principale` fields,
`Contatto con telefono duplicato`, `Spesa marketing`, `Tipologia contatto`,
`Tipologia locale`, `Ufficio di competenza`, `Punteggio visitatore di campagna`
and all the `CF*` ticket-mail merge fields. **Kept**: the three contact-role
checkboxes (needed for the solleciti), `Auto marketer` — a **blocking flag**,
because Pienissimo does not deal with marketers as a matter of company privacy
policy — `Ruolo iscrizione` (`titolare` / `collaboratore`, filled by the customer
and not editable by Pienissimo) and `Tutor`.

⏸ **The UTM fields are removed pending a reporting decision**: a Contact or
Account created by lead conversion keeps its link to the Lead, so the values can
be read from there rather than duplicated. To be settled during flow testing.

🔴 **A dozen Contact fields turned out to be a verbal tutor questionnaire** —
`Coperto medio`, `Apertura locale`, TripAdvisor position, staff and cover counts,
and the rest. Their natural owner is an individual **locale**, an object that does
not exist anywhere in this project, and they were deleted with no destination and
no date on the conversation that decides one (**#123**).

🔴 **The four gaps survive a fourth session** — Utenti, Profili, the Ordine field
list and the initial-load plan, plus the Lead table (#24). **Four sessions have
produced two objects.** Parte 4, Tuesday 8 September 12:00, is the last one
booked, and Andrea Di Cicco is not on it either.

### 30.5 The marketing session, and rinuncia leaving the email

ROMI-internal, 10:00 CEST: Elena Spini, Aurel Mrruku, Fabrizio Mastracci — the
first marketing-flow session since 19 August.

🟢 **`30 vs 60` is settled as a window**: communications run **30 to 60 days
before the event**, and the data-collection mail goes **roughly 60 days** out.
It is corroborated by Fabrizio Mastracci's own **20 August recap to the client**,
which says the nurturing flow is _"avviato 30-60 giorni prima dell'evento"_ and
runs to **10–11 communications** until a name is entered or Rinuncia is clicked.
⚠ **The single figure is still ROMI choosing for the client**, exactly as #81
warned: the confirmation was Elisa Migliano's and Rebecca Marmo's to obtain from
Matteo Distaso, and no source records it happening.

🔴 **Rinuncia moves off the marketing email onto the community page.** Handling it
at whole-order or bundle level inside Marketing Cloud is too complex and risks
invalidating the child-campaign structure; on the community page the system knows
exactly which assets are in scope and the partial-completion problem disappears.
That is **unbuilt work on a page merged on 3 September** (#78).

New: **#126**, a Salesforce flag for tickets whose participant data is not filled
in, so Marketing Cloud can query it simply — ⚠ check `Event_Invitation__c` first,
committed the same day, before adding a second overlapping status field. And
**#127**, what a total rinuncia does to the order and to the credit Elena Spini
mentioned. ⚠ **The ticket half of #127 was already answered in writing** on 20
August — rinuncia _"annulla tutti i biglietti, non è parziale"_ — and was treated
as open in a room containing the author of that sentence.

⚠ **The plain-text style constraint was still not restated.** Matteo Distaso's
rule — no header, no images, no buttons, written as if from Giuliano personally —
appears nowhere in the session, while Fabrizio Mastracci is now starting the first
email's configuration. It is at least in his own 20 August text.

### 30.6 The 20 August recap, and what the client still owes

Elena Spini forwarded that recap into ROMI's mailbox at 08:48Z with the body
_"FYI"_. **Its text was not in this record before.** It itemises deliverables with
dates now two to three weeks past: **DNS records** from Matteo Distaso and
**segment logic, criteria and mail detail** from Rebecca Marmo, both due 21
August; a **landing-page and hidden-field document** due 26 August at a named
Google Sheet. Still outstanding beyond those: segment and flow screenshots, the
text of the other email and WhatsApp communications, logos and images (#14).

⚠ The spreadsheet link is **corrupted in transit** and the file was **not opened
this run**. It is the specification for the hidden fields on a page that is
already built.

### 30.7 An org check that published nothing, and corrects two records

Reported by Aurel Mrruku in the ROMI Salesforce group DM at 10:04 CEST,
read-only against Pienissimo UAT at repo `012d49d`, explicitly **report mode — no
reconciliation, no publication**.

🔴 **`Mappatura_Edizione__c` is not empty**: **4 rows, 3 active, covering 3
distinct products** — against **226 of 229 products unmapped** and **17 of 22
orders already on `Incassato`**, up from 12 of 15. The "no rows" reading in #121
is corrected and **the substance is worse, not better**.

🔴 **Apex coverage measures 0 of 2,741 lines**, with the last test run still **4
August**; lines grew by 1,095 since 2 September. ⚠ The count **predates
`d562af0`**, which added roughly 290 more the same day. **Recorded, not acted on.**

Also reported and not yet folded into the register: `Account.Partita_IVA__c` has
no edit grant for any principal, including System Administrator; tranche-to-order
propagation is at 0 of 24 OrderItem; there are zero declarative flows; six
components live only in the org; every project permission set reaches exactly one
of nine active users; `Product2` fell 281 → 229; and `Integration_Log__c` holds 32
errors in 57 rows.

⚠ **This sweep did not open the org.** Every figure above is ROMI's own check as
posted to Slack, and `STATUS.md`, the Notion mirror and the register's
`build_state` carry none of it.

---

## 31. Update 2026-09-08 — go-live 21 October, the locale gets a home, and a password goes into a transcript

Nightly `requirements-check` from watermark **2026-09-07T22:00Z**. Two sessions
drilled from full transcripts, one client mail that resets the plan, one merged
PR, and one org check posted to Slack.

### 31.1 🔴 The go-live is 21 October, and the 07/09 record was wrong

At **14:15Z** Elena Spini sent `[ROMI-PIENISSIMO] - Stato Avanzamento Progetto`
to Sabatino Rinaldi, Fabrizio Paganelli, amministrazione@ and Marco Montesi, cc
Aurel Mrruku and Andrea Di Cicco:

| Milestone             | Date                      |
| --------------------- | ------------------------- |
| **UAT ready, Fase 1** | 23 September              |
| **UAT and test**      | 23 September – 13 October |
| **Solution approval** | 13 October                |
| **Go-live Fase 1**    | **21 October 2026**       |

The stated cause is _"diversi temi ancora pending e i lavori stanno procedendo a
rilento"_ — the data model still open, and repeated revisions to the analysis
flows. The plan is `Pienissimo_Project Plan 2.pptx`, saved 14:08:27Z.

✅ **This corrects §30.** The 07/09 internal session's _"21 settembre … entro il
13 dello stesso mese"_ were **21 and 13 October** with the month dropped from
Gemini's paraphrase. §30 recorded a date fifteen days _earlier_ than the register
yet described as a _slittamento_ adding development weeks, called the combination
impossible to reconcile, and refused to act on it. That refusal was correct: a
Gemini decision list dropped the month from two dates and produced a
coherent-looking reading that was wrong in direction as well as value.

🔴 **The register is unchanged, deliberately.** `CTX-02`, the `M` priority
definition, both milestone tables, the Fase 2 escalation rule and
`go_live: 2026-10-06` all still say 6 October. `REQUISITI.it.md` is the text
presented for signature, and the client has been asked for acknowledgement but
has not replied (**#128**). ⚠ The escalation rule reads _"unless the go-live date
is explicitly renegotiated"_ — it now has been, and the rule has not been
re-examined.

🔴 **Fase 2 is declared out of perimeter in writing.** Slide 4 names **GLS**,
**Teachable** and **Ordini Pienissimo Pro → Zoho Pienissimo Software SRL** as
`FUORI PERIMETRO DA QUOTARE`. The last is exactly what Pienissimo disputed and
escalated to Daniela Morgese — **who is not a recipient of this mail**. A stated
perimeter is not an agreed perimeter, and _"presa visione"_ is not agreement.

🟢 The deck also confirms in a client-facing artifact that Anticipay is
**"ex CreditSafe"**, named until now only from a transcript aside.

🔴 **The Zoho margin halves.** Zoho expires 31 October: overlap falls from
twenty-five days to **ten**.

🔴 **UAT starts in fifteen days on a build that has never been UAT-tested.** Two
hours before the mail, Aurel Mrruku said _"non abbiamo ancora fatto dei UAT
noi"_ and that a first production release needs _"almeno un paio di settimane"_
(**#134**). The nine flows listed for UAT include several the record shows
unbuilt or unproven.

Elena Spini checked the four blockers with the delivery team in DM 32 minutes
before sending and had Aurel Mrruku's **"OK da parte mia"** at 16:03:59 CEST.
⚠ **Andrea Di Cicco was in that DM and did not answer**; the Mexal integration is
his and it is one of the nine UAT flows.

### 31.2 🟢 Data Model Parte 4 — the locale becomes an Account record type

Client-facing, **12:01 CEST**, **1h25m58s**, drilled from the full transcript.
Elena Spini, Elisa Migliano, Aurel Mrruku. **Andrea Di Cicco absent for the
second session running**; Fabrizio Paganelli invited and silent.

**Agreed, under `Concordato`:** _"I locali vengono configurati come account figli
dell'azienda di fatturazione su Salesforce, mentre a Mexal vengono inviate
unicamente le aziende padri."_ Quotes carry a lookup to the specific locale.

✅ **This resolves #123.** Elisa Migliano brought Marco Montesi's answer — the
questionnaire holds **2022 operating data** and one company can own several
locali on different terms. The answer is a **record type on an object that
already exists**, not the new object #123 feared with its relationships, layouts
and migration.

🟢 **Built the same evening.** PR **#35** / commit `c877631` (Anita Aga, merged by
Aurel Mrruku 18:21 CEST): `Azienda` and `Locale` record types, the
`locale_requires_parent_azienda` and `parent_must_be_azienda` validation rules,
`AccountTriggerHandler` with delete protection, `CommercialAccountResolver`, ten
Account fields, and `WoocommerceOrderService` and `LeadConversionQueueable`
updated to resolve through the parent.

Also settled:

- **Contracts, quotes and tickets go only to the billing company's `contatto
principale`** — for legal reasons, never to an individual locale. DocuSign
  sends will allow additional CC addresses. Tutors must be instructed.
- **Ticket dispatch is a marketing-calendar decision, not a payment trigger.**
  There is no fixed rule tying dispatch to tranche payment.
- **Duplicate control moves to the Lead, on email AND phone in combo** — chosen
  over either-or because a customer may hold several email addresses. The
  Zoho-inherited phone-check fields are deleted from the Opportunity.
- **The Opportunity field list is cleaned**: standard-duplicating customs,
  address detail, sales-cycle duration and conversion time removed; closed-lost
  reason kept; amount driven from the primary quote; the Pienissimo Software /
  Zoho hand-off checkboxes removed until that Fase 2 flow is analysed.
- **Opportunity naming from QR codes and web forms** is standardised by Marketing
  Cloud plus a back-end trigger, keyed to provenance.

🟢 **Parte 5 (Wed 16/09) and Parte 6 (Fri 18/09), two hours each** — products,
quotes and orders, then campaigns and leads **with Rebecca Marmo**. Products
first, at Aurel Mrruku's request, as propedeutico.

🔴 **The Lead table is deferred a fifth time**, and **Utenti, Profili and the
initial-load plan are in no booked session** (**#24**). Five sessions, three
objects. Four new client deliverables came out of the session: **#129, #130,
#131**, plus Aurel Mrruku's own technical check **#132**.

### 31.3 🔴 Flussi MKT Parte 2 — a password read aloud, and flows that cannot be tested

ROMI-internal, **14:32 CEST**, **42m21s**. Elena Spini, Aurel Mrruku, Fabrizio
Mastracci; Aurel Mrruku left at ~00:26.

🟢 **The invitation record carries the dates.** Agreed: put **`data evento`** and
**`data invio`** directly on `Event_Invitation__c`, with the account email, so
the Marketing Cloud flow fires on `data invio = today` and **never queries the
Campaign**. This supersedes both the nightly 60-day campaign check and Fabrizio
Mastracci's Campaign formula-plus-checkbox counter-proposal. 🔴 The cost Aurel
Mrruku named himself — **triggers to propagate a changed Campaign date onto every
invitation record** — is unbuilt and unestimated, and two designs are still live.

🔴 **A Salesforce UAT sandbox password was spoken aloud** to work around a One
Password failure, and **Fabrizio Mastracci signed in as Aurel Mrruku** rather
than under his own user. Gemini transcribed it verbatim into a Drive document
that is shared and linked from the calendar event. **The value is not recorded in
this repository.** The durable finding is the shared login: everything Fabrizio
Mastracci does in UAT is attributed to Aurel Mrruku, which corrupts
`LastModifiedBy` as evidence — and **Utenti and Profili is the workbook section
nobody has opened in five sessions**. Second credential disclosure in five days,
fourth authentication finding in six.

🔴 **The marketing flows cannot be tested end to end** (**#134**): no
authenticated domain in the sandbox, no community in production, and a first
production release two weeks out.

🟢 **The tag vocabulary is complete.** `SEGMENTI FUNNEL BIGLIETTI.docx` adds two
members to the two decoded at Parte 3: `<EVENT>` for the principal contact
holding at least one ticket, and **`<EVENT>_R` for rinuncia**. ⚠ Only `_R` is a
real Tag Associati value; the other three are CRM-written contact properties.

🔴 **The funnel exit rule is a contact-level aggregate, not an asset flag** —
_"un contatto avente 3 biglietti può decidere di partecipare anche solo con 1
biglietto e … esce dal funnel"_. A per-Asset boolean cannot express it (**#126**).

🔴 **The WhatsApp templates are absent** from Rebecca Marmo's four attachments,
confirmed live; Elena Spini confirmed they exist client-side (**#133**). ⚠ Two of
the three funnel documents are effectively empty as text, their logic sitting in
screenshots that have **not** been read into this record.

### 31.4 ✅ The WooCommerce endpoint reached the client

Aurel Mrruku mailed Sabatino Rinaldi the **Postman collection** at 14:17Z, after a
Slack reminder from Elena Spini that morning — twelve days after the client's
side was ready (**#102**).

🔴 **The credentials were not rotated first**, as this record twice asked: the JWT
assertion whose `exp` is roughly sixty years out went to the client unchanged.
**That pattern has now left ROMI.**

⚠ **A newer collection exists and this is not it.** Forty minutes _after_ sending,
Aurel Mrruku asked Andrea Di Cicco in DM for the updated collection; Andrea Di
Cicco answered _"Devo mettere i filtri ancora"_. Sabatino Rinaldi holds the
pre-filter version, and had not replied by end of day.

### 31.5 ⚠ An org check ran, published nothing, and was overtaken by a merge

Full scope, report mode, **16:31–16:39 CEST**, live UAT versus `c81578f`, posted
to the dev group only.

⚠ **Its org-only drift findings closed themselves.** `AccountTriggerHandler`,
`CommercialAccountResolver`, `AccountTrigger`, the Account record types and ten
Account fields were reported present in UAT and absent from the checkout — and
were **committed at 17:53 and merged at 18:21**, ninety minutes later. _An org
check is a photograph of a moving branch; diff `DevMain` before trusting any
drift claim._ This is the second time the lesson has landed, after 04/09.

What stands:

| Finding                    | Detail                                                                                                                                                                                            |
| -------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Edition mapping**        | **40 of 43** ticket-generating products have no active mapping; 3 active rows cover 3 products; **22 of 27** orders on `Incassato`. Corrects the older 226/229 all-product denominator (**#121**) |
| **Tranche propagation**    | 34 quote lines linked, **0 of 32 order lines**; no writer in inspected Apex, no active Flow (**#50**)                                                                                             |
| **Invitations**            | 3 records URL Ready, collection Pending, none with recipient or `Send_After`                                                                                                                      |
| **Tickets**                | **0 Assets carry a QR value**; 15 Assets, 14 Ordinato, 1 Assegnato; neither controller invokes signature processing (**#68/#78**)                                                                 |
| **Anticipay notification** | still compiled-in to a ROMI developer mailbox; 36 error-flagged of 65 integration logs (**#119**)                                                                                                 |
| **Community auth**         | controllers still accept record identifiers without establishing caller identity                                                                                                                  |
| **Flows**                  | zero, confirmed three ways — Metadata listing, Tooling `FlowDefinition`, active-Flow query                                                                                                        |
| **Coverage**               | **0 of 2,957 lines**, 42 entries, last test run still 4 August (**NFR-06**)                                                                                                                       |
| **Tranche access**         | fields exist with edit grants; one active assignee, a System Administrator — **not** a "nobody can access it" finding                                                                             |

⚠ **This sweep did not open the org.** Every figure above is ROMI's own check as
posted to Slack. `STATUS.md`, the Notion mirror and the register's `build_state`
carry none of it, for a ninth run.

---

## 32. Update 2026-09-09 — the client acknowledged, and the register moved for the first time since v1.4

Interactive `requirements-check` from watermark **2026-09-08T22:00Z**. A thin day:
**one** Pienissimo message in the whole window, no meetings, no commits, no Drive
activity on this project. That one message does three things.

### 32.1 ✅ "Presa visione" — and the go-live date is now 21 October in the register

At **07:08:22Z** **Fabrizio Paganelli** replied into
`[ROMI-PIENISSIMO] - Stato Avanzamento Progetto`, to Elena Spini and the three
other client addressees, cc Aurel Mrruku, Andrea Di Cicco and — newly —
`daniela@pienissimo.com`:

> _"Ciao Elena, presa visione e aggiungo Daniela in cc, per sua conoscenza.
> Fabrizio"_

_"Presa visione"_ is verbatim the phrase Elena Spini asked for on 08/09:
_"conferma di avvenuta lettura e di **presa visione delle nuove tempistiche** e
del perimetro di progetto."_ For the **date**, that is the acknowledgement §31 was
waiting on.

**The register moved the same day**, in both languages in one session — the first
requirement change since `version: "1.4"` on 2026-08-24:

| File                                        | Changed                                                                                               |
| ------------------------------------------- | ----------------------------------------------------------------------------------------------------- |
| `requirements/pienissimo-requirements.yaml` | `go_live: 2026-10-21`, `CTX-02` text, `version: "1.5"`, `date: 2026-09-09`, plus a provenance comment |
| `REQUIREMENTS.md`                           | `CTX-02`, the `M` priority definition, the §1.1 milestone table, the §14 Fase 2 rule                  |
| `REQUISITI.it.md`                           | `CTX-02`, the `M` priority definition, the §1.1 milestone table, the §14 Fase 2 rule                  |

⚠ **One mention of 6 October was left deliberately**, in §2.2 of both prose
documents — _"do not count toward the 6 October date"_ / _"non concorrono alla
data del 6 ottobre"_. That paragraph is prefaced _"To be settled in this
session"_ and records the **06/08 sign-off session**. Editing the date inside it
would misquote the session; it is a quotation, not a live rule.

⚠ **The §14 escalation rule was re-dated, not re-examined.** It now reads
_"requests that endanger the 21 October 2026 date are automatically candidates for
Phase 2, unless the go-live date is explicitly renegotiated"_ — and the date has
just been renegotiated once, which is the precedent the rule exists to constrain.

### 32.2 🟢 Daniela Morgese is on the thread, and the client put her there

The most consequential thing in the reply is the half nobody asked for. Fabrizio
Paganelli added Pienissimo's decision-maker to the thread **himself, unprompted,
in his first sentence**.

**This is the first movement on the Fase 2 scope dispute in sixty-one days.**
Since 10 July the record's own diagnosis has been that the dispute cannot close
because it has never reached her — in Sabatino Rinaldi's words on 06/08,
_"Daniela non sapeva questa informazione qui."_ She is now on a thread carrying
the written perimeter, the plan-deck link and the instruction to read **Slide 4**,
where `Ordini Pienissimo Pro (SFDC → Zoho Pienissimo Software SRL)` is listed
`FUORI PERIMETRO DA QUOTARE`.

⚠ **Do not overread it.** She is **cc, not addressee**; _"per sua conoscenza"_ is
for information; nothing is asked of her; she has not replied; and **there is
still no Fase 2 quotation** for her to accept or refuse — §11's `#83` does not
move, and it is now five weeks past _"dopo le ferie"_. What she has been sent
presents the perimeter as settled and does not mention that her own company has
contested part of it since July.

⚠ `daniela@pienissimo.com` had **never appeared in the record before today**.

### 32.3 🔴 The perimeter was not accepted, and three of four never replied

The 08/09 record predicted this outcome in writing: _"If the reply is a bare
acknowledgement, the scope dispute is not closed by it — and it should not be
recorded here as closed."_

It is a bare acknowledgement. Four words of substance. It does not mention Slide
4, Fase 2, GLS, Teachable, `Ordini Pienissimo Pro`, or the quotation. **The scope
dispute stays open, unchanged in substance from 6 August.**

| Addressee                                     | Replied         |
| --------------------------------------------- | --------------- |
| **Fabrizio Paganelli** — product and registry | ✅ 09/09 07:08Z |
| **Sabatino Rinaldi** — project lead           | 🔴 no           |
| **Elisa Migliano** — `amministrazione@`       | 🔴 no           |
| **Marco Montesi** — sales                     | 🔴 no           |

⚠ **Sabatino Rinaldi's silence is the one that matters.** He is the client's
project lead, he carried the dispute to Daniela Morgese, and on 06/08 he admitted
he had not read the minuta that flagged it — _"Io non l'ho nemmeno letto quello,
ho preso direttamente il link."_ A perimeter he has not acknowledged is a
perimeter he can say he did not see.

⚠ **The Mexal scadenzario item is still invisible to its own requester.** The
07/09 session deferred the scadenzario correction path into Fase 2. It was
**Fabrizio Paganelli's own ask**. He has now written _"presa visione"_ against a
perimeter that silently contains it, and neither the mail nor Slide 4 names it.

### 32.4 🔴 The four blocking decisions got no answer at all

Nothing in the reply addresses any of them:

| Topic                             | Status after 09/09                               |
| --------------------------------- | ------------------------------------------------ |
| **DocuSign licences** (`#111`)    | 🔴 unanswered — named as blocking the quote flow |
| **Marketing form review** (`#14`) | 🔴 unanswered                                    |
| **Data model** (`#24`)            | 🔴 WIP; Parte 5 on 16/09, Parte 6 on 18/09       |
| **Data migration** (`#79`)        | 🔴 formally in stand-by                          |

**UAT begins on 23 September — fourteen days — and `Preventivi, Contratti e Firme
Digitali (DocuSign)` is on its list.** Aurel Mrruku's 08/09 statement is
unreconciled and one day older: _"non abbiamo ancora fatto dei UAT noi"_,
production release _"almeno un paio di settimane"_.

⚠ **This sweep did not open the org.** `STATUS.md`, the Notion mirror and the
Flows page are owed by `org-status-check` for a **tenth** run.

## 33. Update 2026-09-09 (evening) — the commercial process automation shipped

**PR #37 / `a53345a`** (Anita Aga, _"Added automations for opportunity, order and
relating commercial processes to Azienda record type"_), merged to `DevMain` by
Aurel Mrruku at **18:41 CEST** as `0fe07f6`. **30 files, +1,499 / −74 lines,
+729 net Apex lines.** It landed after the morning's interactive sweep, so no
earlier section of this document holds it. Full build note:
[the commercial process automation](../notes/objects/The%20commercial%20process%20automation.md).

⚠ **Read from the repository at `0fe07f6`, not from the org.** The last org check
ran **08/09 16:31–16:39 CEST** and predates both this merge and `c877631`.

### 33.1 🟢 An accepted quote generates its order — the first code that has ever done this

`QuoteTriggerHandler.createOrdersForAcceptedQuotes` fires on a Quote transition
into `Accettato` and creates one `Order` per quote (`Status = 'Ordinato'`,
`EffectiveDate = TODAY`, `Origine__c = 'Salesforce'`, carrying account,
opportunity, pricebook and locale), then copies every `QuoteLineItem` to an
`OrderItem`. A guard query on `Order.Quote__c` prevents double generation.

🟢 **The order lines carry `Tranche__c` and `Data_Scadenza__c`.** That closes the
gap [#50](open-items.md) has carried since 25 August — `OrderItem.Tranche__c`
finally has a writer — and supplies the `data di scadenza` the Mexal order
tracciato requires on every line.

🔴 **Only quote-born orders get one.** WooCommerce orders and hand-created orders
still carry no tranche and no due date, and the tracciato wants it on **every**
line. 🔴 **Tranche payment aggregation is now the only genuinely unbuilt gap** of
the three recorded on 25 August: `Completamente_Pagata__c` is still a checkbox
nothing computes.

### 33.2 🔴 DocuSign is absent from the entire diff

The agreed design has an accepted quote produce a signed envelope and **then** the
order. This builds the order half and no envelope. It lands seven days after
[#111](open-items.md) recorded that **nobody has confirmed the client owns
DocuSign**, and nothing in the commit, the PR or any message connects the two.

**Whether the ordering was a decision or an omission is recorded nowhere. Ask, do
not infer.** `Preventivi, Contratti e Firme Digitali (DocuSign)` is on the UAT
list for 23 September.

### 33.3 🟢 The Opportunity lifecycle exists, and it matches the register exactly

`standardValueSets/OpportunityStage` is now in source control with five values —
`Qualificato` (default, 10%), `In trattativa (Prev inviato)` (75%),
`Da ricontattare - Prev. inviato` (35%), `Chiusa/Vinta` (100%, won),
`Chiusa/Persa` (0%) — rendered by a new `opportunityCustomPath` LWC. Two
transitions are automated: creating a Quote moves a `Qualificato` opportunity
into negotiation, and an Order reaching `Incassato` closes it won.

🟢 **The five values match the register character for character** at
`state_machines.opportunity.states`, and the close-won rule is implemented as
written — the register's _"Chiusa/Vinta requires at least one quote sent; payment
confirms the win"_ **is** `closeWonOpportunitiesForConfirmedOrders`. This is a
faithful build, not a drift.

🔴 **The Quote states are the ones that disagree, and this commit deepens it.**
The register's `state_machines.quote.states` (`In trattativa (Prev inviato)`,
`In attesa di accettazione`, `Accettato - Copia Contabile Ricevuta`, `Rifiutata`,
with no `Nuovo Preventivo`) has never matched the built code (`In Trattativa`,
`In Attesa Accettazione`, `Accettato`, `Rifiutato`, `Nuovo Preventivo`). ⚠ The
register **disagrees with itself** — its `build_state` block records the code
spelling. `a53345a` adds a **third** class hard-coding that spelling. Reconciling
it is a requirement change touching the YAML and both prose documents, and
somebody must first decide which spelling is canonical ([#59](open-items.md)).

🔴 Nothing automates `Chiusa/Persa` or `Da ricontattare - Prev. inviato`, and the
5-day validity, the mandatory expiry at send, the day-2 and expiry alerts, the
3-day owner email, the manual creation button and quote revival are all still
unbuilt ([#59](open-items.md)).

### 33.4 🟢 The Azienda/Locale split is now built end to end

`c877631` built the record types; this commit carries them through the commercial
process, which is exactly what
[the decision](../notes/decisions/Decision%20-%20Account%20record%20types%20split%20Azienda%20and%20Locale.md)
listed under **Process Ownership** and left undone:

- `Locale__c` lookups to Account on **Opportunity, Order and Quote**.
- `OpportunityTriggerHandler.normalizeCommercialAccounts` rewrites an Opportunity
  booked against a `Locale`: the locale moves to `Locale__c`, `AccountId` becomes
  the parent Azienda via `CommercialAccountResolver`.
- `QuoteTriggerHandler.copyLocaleFromOpportunity` inherits the locale and raises a
  field error when quote and opportunity disagree.
- Validation rule `Opportunity.Locale_must_belong_to_azienda`.
- `WoocommerceOrderService` stamps `RecordTypeId = Azienda` on accounts it creates.

🔴 **A new failure mode on a live inbound route.** `WoocommerceOrderService` now
**throws when the `Azienda` record type is not found**. UAT has it; **production
has never been deployed to and does not**. The first production deploy therefore
has an ordering constraint nobody has written down.

⚠ **The Order is normalised only by inheritance** — an Order created directly
against a `Locale` account is not rewritten, and `Order` has no counterpart to the
Opportunity validation rule.

### 33.5 🔴 The unauthenticated community page now creates commercial records

`QuoteAcceptanceController.act()` was not changed. What it **causes** was.

The page still sets `Status = 'Accettato'` on a quote identified by a **bare id,
with no application-level authentication**. The new trigger fires on exactly that
transition. So the same anonymous click that previously flipped a picklist now
**inserts an Order, inserts an OrderItem for every quote line, and advances the
Opportunity**.

Because the order lands in `Ordinato` rather than `Incassato`, it does **not**
trip the [#121](open-items.md) exception that would have rolled it back — it
persists quietly. **Nothing shows this being considered.** See
[the risk](../notes/risks/Risk%20-%20the%20community%20pages%20have%20no%20application-level%20authentication.md).

### 33.6 🔴 +729 uncovered Apex lines, and one existing test left behind

| Class                          | Net lines | New?          |
| ------------------------------ | --------- | ------------- |
| `LeadConversionTriggerHandler` | +248      | new (extract) |
| `QuoteTriggerHandler`          | +219      | **new**       |
| `LeadConversionQueueable`      | +134      | refactored    |
| `OpportunityTriggerHandler`    | +62       | **new**       |
| `OrderTriggerHandler`          | +47       | existing      |
| `WoocommerceOrderService`      | +19       | existing      |

The last **measured** figure is **0 of 2,957** (08/09 ROMI org check), which
predates this merge. Read together: **at least 3,686 lines, still zero covered**,
and the last actual Apex test run is **still 4 August**.

🔴 `OrderTriggerHandlerTest` **was not updated** for the opportunity-closing
behaviour added to the class it covers. Whether it still compiles was not checked.

⏸ **Recorded, not acted on.** The test suite is a separate task Aurel Mrruku
requests in one pass before the production deploy.

### 33.7 ⚠ The filtered WooCommerce collection was chased again and did not come

Andrea Di Cicco promised it 17:00–18:00 on 08/09. Aurel Mrruku chased in DM at
**12:26 CEST** — _"alla fine non mhai passato la collectioon"_ — and **had no
reply eleven hours later**. Sabatino Rinaldi still holds the **pre-filter**
collection, **the sixty-year JWT is still unrotated**, and no test result has come
back ([#102](open-items.md)). ⚠ 9–11 September is the ROMI offsite, which is a
sufficient explanation for one day's silence.

## 34. Update 2026-09-10 — the first Mexal Apex, on a pull request nobody has opened

**Fase 1 development was due to end today.** It ends with the Mexal integration's
first code sitting unreviewed on an open pull request, a credential pasted into
Slack, and five records moved by a Postman file.

### 34.1 🟢🔴 PR #39 — the first Mexal transport, **open and unmerged**

**`bc2ed5d`** (Anita Aga, _"Edited Create Tranch Lwc, and opportunity custom path,
added logic for Mexal Integration"_), pushed **17:58 CEST**, opened as PR **#39**
two minutes later against `DevMain`. **17 files, +682 / −94 lines, +496 new
Apex.** 🔴 **It is not merged**; `DevMain` still ends at `9113453`.

⚠ **Read from the repository, not from the org.** No test was run.

**`MexalSearchCalloutService` (260 lines)** — a configuration-driven callout
wrapper reading `Integration_Configuration__c`.

- 🟢 **Authenticated by Named Credential** (`callout:Mexal<path>`, sandbox and
  production rows separate), and the `Integration_Log__c` row deliberately writes
  `Authorization=<managed by Named Credential>`. **The secret never reaches the
  log.** After the sixty-year JWT, this is the first integration in the project
  built the way the record has been asking for.
- 🟢 **Hard-guarded read-only** by three independent checks: an allow-list of two
  actions, a refusal of any path not ending `/ricerca`, and a refusal of any
  method but `POST`. **It cannot write to Mexal by construction.**
- 🔴 **The named credential and its external credential are org-only.** The
  repository has **no `namedCredentials/` directory at all**, yet
  `Full_Permission` now grants `Mexal_External_Credential-Mexal_Principal`. A
  permission set that names a principal an org does not hold **fails to deploy**
  — so the org-only pattern has stopped being an absence and started blocking
  deploys.
- 🔴 **`Integration_Configuration__c` still holds zero rows**, and two are now
  needed by exact name — `Mexal_Clienti_Ricerca` and `Mexal_Articoli_Ricerca`.
  Second hand-maintained table in a week with code depending on it and nobody
  assigned to fill it.

**`MexalCustomerSearchService` (236 lines)** — the anagrafica read.

- 🟢 Builds the agreed `data_ult_mod >=` delta filter and maps **fourteen** Mexal
  customer fields onto `Account`, including `codice_sdi`, `pec` and a
  reconstructed IBAN.
- 🔴 **Nothing persists.** The mapped `Account` records are returned in memory.
  **No DML, no upsert, no matching on `Codice_Cliente_Mexal__c`.** [#116](open-items.md)
  gets a read, not a sync.
- 🔴 **The nightly job is commented out by design**, and the code names its own
  blocker: _"Automatic daily search is intentionally paused while the Mexal sync
  schedule and date window are finalized."_ That window has been unspecified since
  03/09.
- 🔴 The agent-reassignment payload is unmapped; [#117](open-items.md)'s lock is
  untouched.
- ⚠ **One mapping to check before merge:** `IBAN__c` prefers `banca_appoggio` over
  the assembled IBAN, so a bank _name_ may land in the IBAN field. Read from the
  code, not confirmed against a live response.

**The rest of the commit.** 🟢 The **unpriced Italianisation decision of 03/09** is
being executed — every user-facing string in `opportunityCustomPath`,
`quoteCreateTranche`, the `Crea Tranche` quick action and two Apex exceptions.
🟢 Two functional fixes on the tranche editor: deleted tranches no longer trip the
"already assigned" guard, and an empty tranche can be deleted in edit mode.
🔴 **No Opportunity or Quote state value changed** — only the labels around them,
so [#59](open-items.md)'s Quote-state disagreement survives untouched.

### 34.2 🔑🔴 The Mexal WEBAPI credential went into a Slack DM

Aurel Mrruku sent Anita Aga **`Mexal Dev v.2.postman_collection`** at **14:45:51
CEST**. **All fourteen requests carry the live Passepartout `Authorization`
header.** **Third credential circulated in plaintext in seven days**, after the
WooCommerce JWT (04/09) and the sandbox password spoken into a Gemini transcript
(08/09) — three secrets, three channels, three people. The common factor is that
the project has **no agreed place to put one**.

⚠ **The value is not in this repository and must never be.** Recorded: that it
exists, what kind of credential it is, where it went, and when.

🟢 The code written from it three hours later does the right thing — see 34.1.
So the credential should not have needed to travel at all.

### 34.3 What the collection settles

It is the first readable statement of the Mexal contract, and it moves five rows.

- ✅ **`azienda` is `PIE`, not `PE`.** The 07/09 minute was a transcription slip;
  the notes' own 15 July entry said `PIE` all along. Both artefacts now agree.
- 🔴 **`anno` is wrong in two directions.** The collection hardcodes `Anno=2025`;
  the code sends `Date.today().year()`, so `2026`. They shipped three hours apart
  and **nobody has decided**. The original question — is this a fiscal-year
  selector, and what happens at the boundary — is still unasked.
- 🟢 **[#125](open-items.md) is answered**: `Modifica Cliente` is
  **`PUT /clienti/{codice}`** with the full body, keyed on the Mexal customer
  code. 🔴 It stays open — the built code is guarded to POST-on-`/ricerca` and
  **cannot issue a PUT**.
- 🔴 **[#110](open-items.md) is answered negatively**: the `ordini-clienti` create
  body carries `sigla`, `serie`, `numero`, `cod_conto`, `data_documento` and five
  line arrays — **no `cod_agente`, no `zona`, no `classificatore rete`**. Only the
  _customer_ carries the agent code. **That contradicts the freeze-on-order
  commission rule agreed 03/09**: a later reassignment would retro-attribute every
  past order. ⚠ A reading of one collection, not a statement from Mexal —
  **ask Mirko Merendi at Kreosoft.**
- 🟢🔴 **[#50](open-items.md) — the tranche has a Mexal mechanism at last.** An
  instalment is an **`FT` _evasione_** of named order rows on a date, with ten
  back-references to the originating `OC`. 🔴 **But the order body carries no
  per-line `data di scadenza`** — exactly the field PR #37 propagated to
  `OrderItem` the day before. Unreconciled.
- 🟢 **[#109](open-items.md)'s 24-hour ambiguity is settled by build** —
  `Account.Codice_Destinatario_SDI__c`, Text(7), _"restituito da Mexal"_. Mexal,
  not Anticipay.
- 🟢 Also corroborated: agents are `POST /risorse/fornitori/ricerca`; the invoice
  read is the two-step N+1; `scadenzario/ricerca` exists and is filterable by
  customer code. ⚠ `serie: 10` throughout — the **test** series.

### 34.4 🔴 Coverage: +496, and the first callout class on the brief

| Class                        | New lines | Tests |
| ---------------------------- | --------- | ----- |
| `MexalSearchCalloutService`  | 260       | none  |
| `MexalCustomerSearchService` | 236       | none  |

Estimate past **4,182 lines, still zero covered**, last actual Apex test run
**still 4 August**. 🔴 `MexalSearchCalloutService` is an **HTTP callout** class —
the category that needs `HttpCalloutMock`, or the house scaffolding's own
`Use_Mock__c` path. ⏸ **Recorded, not acted on. No test class written or
proposed.**

### 34.5 ⚠ A second day of silence on the WooCommerce collection

The 09/09 chase is **still unanswered**, and the offsite no longer explains it
alone: **Andrea Di Cicco was active in the same DM at 14:44–14:47 CEST on
10/09**, on other clients. Sabatino Rinaldi still holds the **pre-filter**
collection, **the sixty-year JWT is still unrotated**, no test result has come
back ([#102](open-items.md)), and **UAT begins in thirteen days**. ⚠ A _Mexal_
collection did move that afternoon; it is not this one.

### 34.6 Everything else in the window

**Nothing.** Gmail carried no Pienissimo message; Drive's newest Pienissimo item
is still 08/09 and neither the `.drawio` nor the workbook moved; Fathom recorded
no meeting; `#tproj-pienissimo` is silent since 04/09 and its status block still
says **go-live 6 October**, three days after the register moved to 21 October.

## 35. Update 2026-09-11 — the Mexal integration starts writing

Source: `DevMain` at `c9a0b7e`, read directly. **Every external source returned
nothing**: no Pienissimo mail, no Drive movement, no Fathom recording, no Slack
message about this project. The whole of this section is repository and GitHub.

### 35.1 Two merges, and the second one crosses a line

**PR #39 merged at 10:27 CEST** (`b9cfc1b`), putting the previous day's Mexal
read Apex onto the working branch. Then **PR #41** / **`80420cf`** (Anita Aga,
_"Added logic for API calls (Ricerca,Creazione,Modifica) rebuilt the Integration
Configuration object."_) was pushed **17:57**, opened **17:58** and **merged
18:05 CEST** — **seven minutes, no description, no review**. **32 files,
+1,326 / −193 lines.**

**This is the first code in the project that writes to Mexal.**
[Full detail](../notes/objects/The%20Mexal%20customer%20create%20and%20update%20path.md).

### 35.2 🟢 The read-only guard was extended, not removed

`MexalSearchCalloutService` now carries two allow-lists, not one:
`READ_ONLY_ACTIONS` (`Mexal_Clienti_Ricerca`, `Mexal_Articoli_Ricerca`), still
refusing any path that does not end `/ricerca` and any method but `POST`; and a
new `WRITE_ACTIONS` (`Mexal_Clienti_Creazione`, `Mexal_Clienti_Modifica`) behind
its own validation. A read action still cannot reach a write endpoint, and the
write surface is exactly two named actions. Named Credential authentication is
unchanged and the secret still never reaches `Integration_Log__c`.

### 35.3 🟢 `MexalCustomerCreateService` — the create path

`createForAccount` is reachable from a new **`Crea_Cliente_Mexal`** quick action
on Account. It sends `codice = '501.AUTO'`, so **Mexal assigns the customer
number**, then recovers the generated code from the response headers (any header
naming `codice`, `cliente` or `customer`, else the last path segment of
`Location`), falling back to the body, and **writes it onto
`Account.Codice_Cliente_Mexal__c`**.

🟢 **The duplicate `partita IVA` failure recorded on 7 September is handled**: the
error detail is parsed and **the colliding customer's existing Mexal code** is
returned with an Italian message, instead of an opaque throw.

### 35.4 🟢🔴 OI-116 gains its DML and keeps its blocker

The anagrafica read now **persists**: partial-success `Database.update` and
`Database.insert` on `Account`, per-row errors collected, the **`Azienda`** record
type stamped on inserts, **ambiguous matches skipped rather than guessed**, and a
blank `Name` refused.

🔴 **The nightly job is still commented out**, with the identical blocker in the
code: _"paused while the Mexal sync schedule and date window are finalized."_ So
the row moves from _a read, not a sync_ to **a sync with no schedule** — and what
is missing is no longer code but the **sync window and watermark**, unspecified
since 3 September.

### 35.5 🔴 OI-125 built, OI-117 exposed

**[OI-125](../notes/items/OI-125%20Mexal%20customer%20update%20needs%20a%20PUT%20method.md):
`PUT /clienti/{codice}` exists and nothing calls it.** An already-linked Account
throws, and the update call sits directly above as a block comment headed
_"Future Modifica Cliente path"_.

**[OI-117](../notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)
is the day's real exposure.** Two writers now populate the Mexal code, and **the
lock that this row exists to specify is still unbuilt** — no validation rule, no
field-level enforcement. A user edit made after the Mexal code lands can be
overwritten by the sync without trace.

### 35.6 🔴 The configuration object was renamed and retyped

`Integration_Configuration__c` became **`Integration_Configuration2__c`**, and a
**Hierarchy** custom setting became a **List** one; the per-user/profile/org
`SetupOwnerId` resolution was deleted for `ORDER BY Name LIMIT 1`. The rename is
very likely forced — Salesforce cannot convert between the two in place — but the
**`2` suffix is now permanent** across every class, the permission set and the
layouts.

🔴 **Still zero rows, still no owner, and four are now needed by exact name.**
What happened to the original object in the org is unrecorded.

### 35.7 🔴 The undeployable credential reference reached `DevMain`

`Full_Permission` grants `Mexal_External_Credential-Mexal_Principal` and the
repository still has **no `namedCredentials/` or `externalCredentials/` directory
at all**. Yesterday this sat on an unmerged branch; **it is now on the working
branch**, so a clean deploy of `DevMain` to a fresh org fails on that permission
set. **Twelve days before UAT, this is the cheapest open defect on the project.**

### 35.8 ⚠ A decision arrived outside the sweep

`80420cf` also committed
[a decision note](../notes/decisions/Decision%20-%20first%20order%20runs%20Anticipay%20before%20Mexal%20customer%20creation.md)
directly: the **first Order of an Account runs a queued Anticipay call, then the
Account update, then the Mexal customer creation, then the Order**; later Orders
skip Anticipay and take the `Modifica` path. Its stated source is a direct
instruction to an agent session, and **no swept source corroborates it**.

🔴 **What shipped does not follow it**: a synchronous button on the Account, with
no Anticipay step, no queueing and no Order trigger. The note says itself that it
does not activate the flow. **The rule is recorded; it is not built.**

### 35.9 🔴 Coverage

**30 Apex classes, 8,193 lines**, measured from the repository. **Last Apex test
run is still 4 August**, thirty-eight days and four merges ago — and the brief now
includes a class that **creates records in an external ERP**. Recorded as brief;
nothing acted on.

## 36. Update 2026-09-14 — org check: the order-to-Mexal chain exists, in the org only

> ⚠ **This section records BUILD STATE only.** It supersedes earlier sections'
> claims about what **exists** in the org. It does **not** supersede any earlier
> section's record of what was **agreed** — a decision stays decided even where
> the implementation contradicts it.

Read-only check of **Pienissimo UAT** (`00DMA000004nMMr2AM`, partial sandbox,
API 68.0) on **2026-09-14, 10:51Z**, against `force-app/` on `DevMain` at
`cc3c571`, clean worktree. **335** repository component keys compared with
**1,218** org components. Method: Metadata API listing, Tooling
`FieldDefinition` / `FieldPermissions` / `ObjectPermissions` /
`ApexCodeCoverageAggregate` / `ApexClass.Body`, `CronTrigger`, `AsyncApexJob`,
`FlowDefinitionView` and targeted SOQL aggregates. No test was run, nothing was
deployed and no org data was modified.

### 36.1 🔴 The headline: nine Apex classes exist in the org and in no branch

Between **09:12 and 10:33 UTC that morning**, **nine Apex classes** totalling
roughly **28,000 characters** were created in the org by Aurel Mrruku, together
with two `Order` fields. **None of it is in this repository.**

| Class                            | Created (UTC) | Role                               |
| -------------------------------- | ------------- | ---------------------------------- |
| `OrderMexalIntegrationService`   | 09:12         | Orchestrates the chain             |
| `OrderMexalIntegrationQueueable` | 09:12         | One queueable per step             |
| `MexalOrderSendService`          | 09:12         | Sends the order to Mexal           |
| `MexalHttpClient`                | 09:44         | The transport                      |
| `MexalIntegrationLogger`         | 09:44         | Writes `Integration_Log__c`        |
| `MexalCustomerSyncBatch`         | 09:44         | The nightly anagrafica batch       |
| `MexalCustomerSyncScheduler`     | 09:44         | Its `Schedulable`                  |
| `MexalSyncCursorService`         | 09:44         | The sync watermark                 |
| `MexalCustomerUpdateQueueable`   | 10:33         | Pushes an admin edit back to Mexal |

`Order.Mexal_Integration_Status__c` and `Order.Mexal_Order_Number__c` are
org-only with them. This is the **fourth** instance of the org-only pattern and
by far the largest.

### 36.2 🟢 What was built is right, and it answers three open rows

`OrderTriggerHandler.afterInsert` in the org enqueues the chain, which runs one
step per job:

```
Mark Running → [Anticipay, first order only] → Mexal Customer → Mexal Order
```

- **The 11/09 sequencing decision is built.** "First order" is resolved by
  querying for earlier Orders on the Account, not assumed. The Anticipay step is
  skipped when the Account is already consolidated and **its failure is
  non-blocking** — it logs and Mexal continues.
- **#125 has its caller.** An already-linked Account now takes
  `updateForAccount` — **the PUT**. The block comment of 11/09 is gone. A
  non-first order with no Mexal code throws rather than duplicating.
- **#116 got its batch, its scheduler and its watermark.** `MexalSyncCursorService`
  is the delta cursor that row has been blocked on since 03/09.
- Failures are caught per step, logged with the step name, and **the remaining
  orders still run**.

### 36.3 🟢 The integration scaffolding is configured — every "zero rows" claim is withdrawn

`Integration_Configuration2__c` holds **six rows**: `Anticipay_Account_Check`,
`Mexal_Clienti_Ricerca`, `Mexal_Clienti_Creazione`, `Mexal_Clienti_Modifica`,
`Mexal_Articoli_Ricerca`, `Mexal_Ordini_Creazione`. **All four that #116 said
were needed by exact name are present.** `Integration_Log__c` holds **85** rows
(45 error-flagged, 40 not). The org has **three** named credentials.

**Every "zero rows" statement in §25 through §35 is superseded.** Row values were
deliberately not read — they carry endpoints and principals.

### 36.4 🔴 Nothing is scheduled, and nothing has run

- The org holds **seven `CronTrigger` rows and every one is a Salesforce platform
  job**. `MexalCustomerSyncScheduler` has never been scheduled. **#116 keeps its
  diagnosis — a sync with no schedule — but it is now one `System.schedule`
  call, not a decision.**
- **All 30 Orders carry an empty `Mexal_Integration_Status__c`** and no
  `OrderMexalIntegrationQueueable` appears in seven days of `AsyncApexJob`. Only
  `MexalCustomerUpdateQueueable` has run, **once**. **Two** Accounts have a Mexal
  code.

### 36.5 🔴 A deploy from `DevMain` would silently revert the chain

The repository's `OrderTriggerHandler.afterInsert` calls
`AnticipayOrderAutomation.enqueueForFirstOrders`; the org's calls
`OrderMexalIntegrationService.enqueueForCreatedOrders`. **Deploying `DevMain`
into this org today reverts the chain to the old behaviour and orphans nine
classes.** Three repository classes were also edited in the org on top of it —
`MexalCustomerCreateService` was repointed to `MexalHttpClient`, a class that
does not exist in git.

### 36.6 🔴 #117 was answered by building the opposite

`AccountTriggerHandler.afterUpdate` in the org watches `Email__c`, `Phone`,
`Partita_IVA__c` and `Name` on an Account carrying a Mexal code and **pushes the
edit to Mexal**. #117 was recorded as _Concordato_ on 03/09 as a **read-only
lock**. The trigger condition matches; the response is the opposite. **No minute,
no decision note.** The silent-overwrite exposure is **doubled, not closed**:
the inbound nightly batch and this outbound push write the same fields with no
conflict rule.

### 36.7 🔴 Source drift has more than doubled

All **76** unmanaged classes and triggers were body-compared: **27 equal, 12
mismatched** — against 4 mismatches on 08/09. **Eight differ at token level**:
`ParticipantRegistrationController`, `EventInvitationService`,
`OrderTriggerHandler`, `AccountTriggerHandler`, `MexalCustomerSearchService`,
`MexalSearchCalloutService`, `MexalCustomerCreateService`, `AccountTrigger`.
Four differ only in formatting. **Repository-only is zero** in the twelve kinds
compared both ways: everything in `force-app/` is deployed.

### 36.8 🔴 Two permission sets now break a clean deploy

`Full_Permission` grants `Mexal_External_Credential-Mexal_Principal` and
`Integration_Management` grants `Anticipay_External_Credential-Anticipay
Principal`. `force-app/` has **no `namedCredentials/` and no
`externalCredentials/` directory**. A clean deploy fails **twice**.

### 36.9 🔴 Coverage

`ApexCodeCoverageAggregate`: **0 covered, 4,737 uncovered, 0%, 60 entries** — up
from **2,957 across 42** on 08/09. **+1,780 uncovered lines in six days**, the
steepest rise recorded, and the new members are callout classes that write to an
external ERP. Last test run still **4 August**. Recorded as brief; nothing acted
on.

### 36.10 ⚠ Unchanged since 08/09

**43** ticket-generating products, **3** with an active edition mapping — **40
unmapped** (#121). **3** invitations, all Pending/Ready, **all without a
recipient**. **15** Assets, **0** with a QR id. `AnticipayErrorNotificationService`
still addresses a hardcoded ROMI developer mailbox (#119). **Zero project-authored
Flows** — all 66 active flows are Salesforce stock or managed templates.

## 37. Update 2026-09-14 (evening) — the org-only chain lands in source control, with the lock

Seven hours after the morning org check reported the whole order-to-Mexal
integration living in the org and in no branch, **`e06a1b4`** (Anita Aga, pushed
18:05 CEST to `DevAnita`) put it in source control. **PR #43 was opened at 16:06Z
and is open and unmerged** as at this sweep. **40 files, +2,057 / −143.**

Read from the commit only. **The org was not opened this evening**, so every
statement below is repository evidence unless it cites the morning check.

### 37.1 🟢 Eight of the nine org-only classes are now committed

`OrderMexalIntegrationService` · `OrderMexalIntegrationQueueable` ·
`MexalOrderSendService` · `MexalCustomerSyncBatch` · `MexalCustomerSyncScheduler` ·
`MexalSyncCursorService` · `MexalCustomerUpdateQueueable` ·
`MexalIntegrationLogger` — plus `Order.Mexal_Integration_Status__c` and
`Order.Mexal_Order_Number__c`.

### 37.2 🟢 The repository no longer contradicts the org

`OrderTriggerHandler.afterInsert` now calls
`OrderMexalIntegrationService.enqueueForCreatedOrders`, and
`AnticipayOrderAutomation.cls` is **deleted**. The "a `DevMain` deploy silently
reverts the chain and orphans nine classes" failure ends when PR #43 merges — and
**not before**.

### 37.3 🟢 OI-117's lock exists, and so does a conflict rule

An **active** Account validation rule, `Lock_Mexal_Synced_Admin_Fields`, refuses
thirteen administrative fields to non-admin users once `Codice_Cliente_Mexal__c`
is populated, with an Italian error pointing at amministrazione. Commercial fields
are outside it, as the 3 September session required.

Separately, `AccountTriggerHandler.setBypassMexalCustomerUpdate` is a suppression
flag set by `MexalCustomerSearchService` around the inbound sync's DML, so the
nightly read **cannot** bounce back out through the outbound push. The echo loop
is closed.

🔴 **Two gaps remain.** The principal is `$Profile.Name <> "System
Administrator"` — a literal profile name, not the amministrazione grouping the
session asked for. And **the lock covers thirteen fields while the outbound push
covers four**: an admin editing `Codice_Fiscale__c`, `PEC__c`,
`Codice_Destinatario_SDI__c` or the billing address changes Salesforce and not
Mexal, silently.

### 37.4 🟢 OI-116's watermark has storage, and an article twin

Four fields on `Integration_Configuration2__c` — `Last_Successful_Sync__c`,
`Last_Sync_Status__c`, `Last_Sync_Error__c`, `Initial_Sync_Lookback_Hours__c`.
`MexalSyncCursorService` reads the first and falls back to the lookback on a cold
start. **The sync window unspecified since 3 September is now a configuration
row.**

`MexalArticleSyncBatch` + `MexalArticleSyncService` (534 lines) arrived with it,
action `Mexal_Articoli_Ricerca`, upserting Mexal articles onto `Product2` by
`External_Product_Code__c` and **skipping — not merging** — a code that collides
with a non-Item product. 🔴 **It is not the edition mapping**: 40 of 43
ticket-generating products remain unmapped (#121).

🔴 **Nothing is scheduled.** Committing a `Schedulable` does not schedule it.

### 37.5 🟢 The named credentials reach source, without their secrets

`namedCredentials/Mexal` and `Anticipay`, and both external credentials. The auth
headers are **merge-field references** (`$Credential.<name>.<parameter>`), so the
token stays in the org — exactly the shape the risk asked for. 🔴 **`DocuSign` is
still org-only**, and none of it is on `DevMain`.

### 37.6 🟢 The PUT was executed against Mexal, and there is no PATCH

Slack DM, 14/09: Aurel Mrruku ran a customer update **from Salesforce** and it
succeeded (12:07:44); `PUT /clienti/{codice}` returns **204 No Content** with the
useful data in the headers; and Andrea Di Cicco confirmed at 15:18:38 that **no
PATCH exists**. 🔴 Aurel's own objection — a full-body PUT may overwrite Mexal's
auto-populated fields — **is unanswered**.

🔴 **The test ran against Mexal production.** _"ricordati che è sempre
produzione"_ (Andrea Di Cicco, 12:07:03), after Aurel had created a customer
record there from Salesforce. There is no Mexal test environment anywhere in this
record.

### 37.7 🔴 What the commit does not settle

`MexalHttpClient` is **neither committed nor referenced** anywhere in the diff,
while the morning check found it in the org with `MexalCustomerCreateService`
repointed onto it. What landed is a **reconciled** version, not a raw retrieve —
⚠ inferred from two records, unverified against the org. PR #43 carries **no
description and no review**, the third consecutive Mexal PR to do so. And
**coverage**: +2,057 lines on top of the morning's 0 covered / 4,737 uncovered /
0%, now including two batchables, two queueables and a trigger-driven async path.
Brief only.

## 38. Update 2026-09-15 — three pull requests in one day, and the integration is switched off in UAT

The largest single day of delivery on this project, and the day its central
integration stopped being runnable in the environment that is meant to accept it.

### 38.1 🟢 PR #43 merged — the custody risk is closed

`23f1375`, **08:07:04Z**. The entire order-to-Mexal chain, the OI-117 validation
rule, the article sync and both named credentials are on `DevMain`. The
2026-09-15 `org-status-check` confirms it from the other side: **all 48
repository Apex classes and triggers are deployed, 44 token-equivalent to UAT**,
and `MexalHttpClient` is absent from both sides — so the orphaned-class question
of 14/09 resolves as **no orphan**. The "a deploy from `DevMain` silently reverts
the chain" failure mode is over.

The **permission-set deploy failure** is over too: `Full_Permission` and
`Integration_Management` reference the Mexal external credential, and
`namedCredentials/` now exists in source with the secrets left in the org as
merge-field references. 🔴 **DocuSign is still org-only.**

### 38.2 🔴 `1830fce` — and the chain does not run in UAT

Five minutes before that merge, eight lines went in under the message _"Added an
check to not do the callout on order creation"_:

```apex
public static void enqueueForCreatedOrders(List<Order> newOrders) {
  if (isSandbox()) { return; }
```

**UAT is a sandbox.** The trigger fires and nothing downstream runs — no
Anticipay step, no customer create, no order create, no status field, no log row.
It explains the org check's _"all 31 Orders have blank Mexal integration status"_
exactly: that is now designed behaviour.

🟢 Read as a response to the **production-ERP risk** recorded the night before, it
is the responsible thing to have shipped: a UAT order can no longer create a real
order in Pienissimo's live billing system. ⚠ **That reading is inferred** — the
commit message does not say it, PR #43 has no description, and no message on any
channel discusses it.

🔴 **UAT runs 23 September – 13 October; go-live is 21 October.** So the first
end-to-end execution of the chain from an order would be **in production, after
acceptance**. A finer mechanism already existed and was not used —
`buildEndpoint` has chosen between a sandbox and a production named credential
since 10 September, and the same custom setting carries `Use_Mock__c`. And the
guard is asymmetric: a sandbox can still write **customers** to Mexal production,
which is the thing that already happened on 14 September.

### 38.3 🟢🔴 PR #44 merged — the participant page moves to tokens, and gains a public write

`f51365b`, **13:43:52Z**, Rexhina Hysi. **+2,487 lines.** The invitation and
participant work that the 15/09 org check reported as diverging from source is now
**in** source: `ContactTriggerHandler`, a rewritten
`ParticipantRegistrationController`, `Event_Invitation__c.Token__c`, Campaign
event dates, a Campaign and a Contact record page, and `Rinuncia` as a real Asset
status. The commit also carries its own recap note into `notes/objects/` — the
**third** time a decision has reached this repository through a code commit.

🟢 **The invitation link is now an opaque per-invitation token** — 64 hex
characters from `Crypto.generateAesKey(256)` — instead of the raw Account and
Campaign ids. That **supersedes BIG-18 in practice**, and both prose documents
and the register now say so.

🔴 **The same page can set an order to `Incassato`.**
`ParticipantRegistrationController` is `public without sharing` and exposes
`markOrderIncassato(String token)`, rendered as a **"Segna ordine incassato"**
button on the public landing page. The token is strong; what it authorises is the
problem — a payment state, set by a guest user, with no expiry, no revocation
short of invalidating the link already sent, and no attribution. **No requirement
authorises it and nobody has discussed it.** New row **#136**.

### 38.4 🟢 PR #45 opened — the tranche roll-up, at last

`400c195`, **16:07:59Z**, Anita Aga, **open**. **+2,290 lines, seven new Apex
classes.** `OrderItemTriggerHandler` recalculates a tranche whenever a line's
tranche or Mexal payment status changes and marks it `Pagata` **only when every
line is `Paid`** — `ORD-03` and `AC-06` as written, and the writer the org check
had reported missing that morning. The per-line status comes from Mexal through
`MexalScadenzarioSearchService` and `MexalInvoiceOrderLineMappingService`;
`MexalOrderMappingService` writes the Mexal document coordinates back onto the
Order and its lines.

🟢 **OI-117's principal is fixed** — the validation rule moves from a literal
profile name to `NOT($Permission.Edit_Mexal_Synced_Admin_Fields)` against a new
custom permission, which is what "editable only by amministrazione" needs. 🔴 **No
permission set grants it yet**, which locks the fields for everyone including
amministrazione.

🔴 **A third unscheduled batch.** `MexalMaggazinoSyncBatch` joins the customer and
article batches on one scheduler that **still nothing calls**. Six
`Integration_Configuration2__c` rows exist; **none of the org's 7 scheduled jobs
is Mexal.** The sync window has been unspecified for twelve days.

### 38.5 🔴 Coverage, and the first test run in forty-two days

The 15/09 org check records a run against UAT: **37 pass, 4 fail** — all four
`OrderTriggerHandlerTest` methods, **blocked by the missing edition mappings of
#121**, where 40 of 43 ticket-generating products are still unmapped. Coverage
**0 covered / 5,095 uncovered / 0%**, and that snapshot **predates both of the
day's pull requests**. The repository now holds **40 Apex classes, three of them
tests**, and the untested surface now includes a guest-reachable write to Order
status. **Brief only — no test was written, proposed or scaffolded.**

## 39. Update 2026-09-16 — the client opened the product and quote registries, and a button disappeared without a decision

The fifth data-model session ran for **2h21m30s** against a two-hour booking and
covered more ground than any before it. On the delivery side, PR #45 merged, one
pull request opened, and the most severe finding of 15 September was removed
from the code by somebody who left no record of why.

### 39.1 🟢 Data Model Parte 5 — ten rulings on products, quotes and order headers

**16 September, 11:00 CEST, client-facing.** Elena Spini, Elisa Migliano and
Aurel Mrruku throughout; **Fabrizio Paganelli joined, greeted the room and
dropped off at ~00:06**; **Sabatino Rinaldi did not attend**. Full minute:
[the session note](../notes/meetings/2026-09-16%20Data%20Model%20Parte%205.md).

**Product registry.** Superfluous fields deleted (`tassabile`, commission cost,
quantities, sales dates) — under **San Marino** rules VAT does not apply and the
Mexal article registry uses fixed exemption codes. Unit of measure is **`NR`,
whole numbers**. **Product active state is owned by Salesforce**: products are
always created active, deactivation is manual, and Mexal never overwrites it; a
deactivated product leaves new quotes and bundles but stays on historical
orders. **Mexal's `natura` maps to two Salesforce checkboxes** — `genera
biglietto` and `is bundle` — through a custom transformation. `tipo biglietto`
takes `Executive` / `Gold` / `Diamond`, **not mandatory**; `Academy` belongs to
`categoria statistica`. `gruppo merceologico` survives as an empty picklist.
Reclassification **`livelli 0–6`** become picklists.

**Quote and order.** 🔑 **A won quote and its accepted order are frozen** — no
line added or removed, no price or article code changed, editing only at
opportunity and quote stage
([OI-138](../notes/items/OI-138%20Quotes%20and%20orders%20freeze%20once%20the%20order%20is%20accepted.md),
unbuilt). **`Tipologia attività` is created on the Locale-record-type Account**
as a global non-restrictive picklist and pre-fills the quote, which makes
selecting a locale mandatory there. Quote name = quote number + partita IVA;
the quote number is the same code Mexal invoices against. **Quote expiry five
days** from entering _trattativa_, tutor-editable. A lost primary quote closes
its opportunity as lost with the same reason. 🔑 **`Codice agente`,
`classificatore rete` and `codice zona` are historicised on the quote and the
order** — a later reassignment on the Account does not reach existing records.
The order header takes the quote's field structure; **order lines were
deferred**.

**Left open.** Post-event tutor sales may be **bundles only**, pending Sabatino
Rinaldi. **Complex tutor quotes have no tranche mechanism** — tutors build
multi-line quotes whose per-line due dates do not match Mexal's monthly
invoices and explain the instalments by hand in the quote PDF's notes field;
Elisa Migliano asked for a summary table, Aurel Mrruku named the structural
limit, Elena Spini raised a ~€20,000 contract split into tranches, and it was
deferred to Friday. **WooCommerce links for multi-product, non-bundle offers**
are untested; the links actually sent to attendees carry predefined bundle ids.

🔴 **Utenti, Profili, the initial-load plan and the Lead table were not opened —
a sixth consecutive session** ([OI-24](../notes/items/OI-24%20Data%20model%20workbook.md)).
🔴 **A calendar conflict needs resolving**: Parte 4 booked Parte 6 for 18/09 on
Campagne/Lead with Rebecca Marmo; Parte 5 booked Friday 18/09 for order lines.

### 39.2 🟢 PR #45 merged — the tranche roll-up reaches `DevMain`

`0d2b779`, **08:21:19Z**. `OrderItemTriggerHandler` — `Tranche__c.Pagata__c`
true only when every line is `Paid`, which is `ORD-03` and `AC-06` verbatim — is
on the main line. It has never run.

✅ **And a correction to the 15 September record.** That night's reading said the
new custom permission `Edit_Mexal_Synced_Admin_Fields` was granted by nothing.
It was granted in the same commit that created it, in
`Full_Permission.permissionset-meta.xml` lines 43–46; the claim came from that
file's **diff hunks**, which do not include the `customPermissions` block.

🔴 **What is genuinely wrong is narrower and real.** `Full_Permission` is the
only permission set in `force-app/` that grants it, and it is the all-access
developer set. Honouring what 3 September promised amministrazione means either
granting the permission from an **amministrazione** permission set — which does
not exist in this repository — or assigning amministrazione `Full_Permission`,
which would be a security regression dressed as a fix
([OI-117](../notes/items/OI-117%20Administrative%20fields%20lock%20once%20the%20Mexal%20customer%20code%20is%20set.md)).

### 39.3 🟢🔴 The `Incassato` button was removed, on a branch, with no decision behind it

`4132dab` (Rexhina Hysi, **09:24:55 CEST**, `DEV_ComponentBundle`) —
**3 insertions, 122 deletions**. `markOrderIncassato`, `collectLinkedOrderIds`,
the `canMarkOrderIncassato` flag and the loop that set it, and the LWC button
are all gone. **No `Order` DML of any kind remains in
`ParticipantRegistrationController`.**

🔴 **It is not on `DevMain` and no pull request proposes it.** The branch has
since taken four further commits on unrelated work, so the fix now travels with
them. The guest-reachable write to `Order.Status` is still on `DevMain` and
still in UAT.

⚠ **Why it happened is recorded nowhere.** The 15 September report reached the
dev group at 23:51 CEST and the commit is 09:24 the next morning; that ordering
is all the evidence there is. Nobody replied to the report, no channel mentions
the button, and the commit has no description. **A person acted; no person
ruled** — and **Elisa Migliano, the operational authority on invoicing, still
has not been asked** whether a customer-facing actor should ever assert that an
order is collected
([OI-136](../notes/items/OI-136%20Public%20participant%20link%20can%20mark%20an%20order%20Incassato.md)).

🔴 **`QuoteAcceptanceController` is unchanged** — still `public without sharing`
on a bare `quoteId`, and a working `/gestione-preventivo?quoteId=…` URL was
pasted into Slack at 14:21 CEST the same day.

### 39.4 🔴 Both integration counterparts went off the board on the same day

**Andrea Di Cicco was released from the project at 18:04 CEST** — Elena Spini,
_"per ora ti puoi lentamente staccare"_ — with four questions behind him:
OI-110's JSON update and test send (**14 days**), OI-102's filtered WooCommerce
collection (**8 days**), OI-125's unanswered PUT objection and OI-135's
unanswered "who must be told". Three of the four are not answerable by anyone
else at ROMI
([OI-139](../notes/items/OI-139%20Andrea%20Di%20Cicco%20is%20winding%20down%20with%20four%20integration%20questions%20unanswered.md)).

**Sabatino Rinaldi is unreachable too** — on tour with the client's direction,
no WhatsApp reply the previous week, per Elisa Migliano at Parte 5. He owes the
two new WooCommerce answers and is owed the filtered collection.

**UAT opens on 23 September, seven days out.**

### 39.5 ⚠ Work in flight, unmerged

**PR #47** (`7cabe51`, Anita Aga, opened 16:03:27Z, **open**, no description) —
an `Indirizzo Spedizione` endpoint on `MexalCustomerCreateService`, an
`OpportunityQuoteDefaultsController` with a **Nuovo Preventivo** screen action,
`Order.Tipo_Ordine__c` and layout changes: **+883 lines across 13 files.**

**`DEV_ComponentBundle`** (Rexhina Hysi) — besides the button removal, quote PDF
generation for `Bozza` quotes with a `Modalita_Pagamento_PDF__c` payment-
instructions field, a **Invia per accettazione** email action, bundle work in
products, and `Rinuncia` levelling. 🔴 **Two more classes hard-code quote status
spellings** (`Bozza`, `In Attesa Accettazione`), making four since 09/09, while
[OI-59](../notes/items/OI-59%20Quote%20workflow%20configuration.md)'s canonical
spelling has gone unruled for a seventh day.

⚠ **Two further developer-authored notes arrived inside those commits** —
`How the Quote acceptance email action works.md` and
`Quote PDF generation for Bozza quotes.md`. Both are honest about their own
limits ("not deployed or verified", "no Apex test classes"). They are the fourth
and fifth notes to reach this repository through a code commit rather than a
meeting. Indexed as they stand, not rewritten.

## 40. Update 2026-09-17 — the mail gap closed with nothing in it, and two unread sources were finally read

**Gmail was reconnected** at the start of this session, after three consecutive
runs in which it answered _"needs you to sign in again"_ and no mail query ran at
all. The mail watermark had been frozen at **2026-09-11T22:00Z** for five days;
it has now been swept and **the split watermark is closed**.

### 🟢 The five unswept days contain no client mail

An explicit sender/recipient search on the client's domain across
**11/09 → 17/09** returns **zero threads**. The last message from anyone at
`@pienissimo.com` is **Fabrizio Paganelli on 09/09 at 07:08Z**, acknowledging
Elena Spini's status mail of 08/09 and adding Daniela Morgese in copy.

So the risk the three failed runs carried — that a client answer to the four
blocking decisions of 08/09 was sitting unread — **did not materialise**. The
finding is simpler and worse: **the client has been silent by mail for eight
days**, and none of the four artifacts owed by mail has arrived — the Mexal
WEBAPI credentials, the event list, the bundle-only article codes, the catalogue
prices. 🔴 **No mail from Kreosoft exists in the mailbox at all**, so the standing
advice to "just ask Mirko Merendi" means opening a cold approach, not replying to
a thread.

### 🟢 The data-model workbook was read at its Parte 5 version

`Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`, saved at
**11:20:06Z during Parte 5** and left unread by the previous run, has been read.

**The product rulings are in it** — `NR` as the whole-number unit, `Categoria
statistica` and `Gruppo Merceologico` as Mexal-sourced picklists, `Natura`
annotated _"genera biglietto SI/NO"_, `Tipo Biglietto` as `Executive / Gold /
Diamond`. 🔑 **`LIVELLO_0` finally carries values** — Eventi, Consulenze,
Prodotti, Software, Addebiti — where on 03/09 the seven level fields were
recorded as being in no note and no minuted session. The **Preventivo** sheet has
gained `Codice_agente`, `Classificatore_rete` and `Zona`, the historicised
commission fields.

🔴 **But `Tipologia Attività` went mandatory and its reminder was deleted.** The
cell is now marked `TRUE` mandatory and typed `Global picklist`; on 03/09 it read
_"Picklist non restrittiva >> PIENISSIMO TO DO: Inserire i valori esistenti"_.
The TO-DO text is gone and **no values replaced it**. The client removed the
marker tracking their own debt without paying it, and the cost has risen: a
mandatory global picklist with no values cannot be deployed at all. Fourteenth
day.

🔴 **The four gaps survive a sixth session.** The Ordine sheet still carries only
standard Salesforce fields plus the three-line note that the order must hold
`Codice Agente`, `Classificatore Rete` and `Codice Zona`; `Utenti` and `Profili`
still hold nothing but a header row, and they are half the file's title; the
flow slots `F-3`–`F-7` and every initial-load row `C-1`–`C-6` are still empty.

### 🔴 The design diagram was decoded after five skipped runs — and it has absorbed nothing

`Flows & Objects.drawio` had been recorded as undecodable for five consecutive
runs, on the correct ground that the Drive reader returns ~178 KB of base64 into
context. **That constraint no longer holds** — oversized results now spill to a
file on disk — and the file decoded in three commands.

Decoded at its **`2026-09-16T08:42:38Z`** version, eighteen minutes before Parte
5 began: 133,644 bytes, three pages, all text cells compared against the
26 August record.

🔴 **Not one ruling from Parte 1 through Parte 5 is in it.** Searched over the
raw XML rather than a summary: `natura`, `categoria statistica`, `gruppo
merceologico`, `LIVELLO_0`–`LIVELLO_6`, `Executive`, `Diamond`, `Codice_agente`,
`classificatore`, `Tipologia Attività` and every freeze term return **zero
occurrences**. The 16/09 edit was preparation for the session, not a record of
it, and no later edit folded the outcome back in.

🔴 **The participant link still reads _"Link (con Account ID nel link)"_**, and
`token` appears nowhere in the file. PR #44 replaced that mechanism on 15/09 with
a 64-hex per-invitation token, and the register row **`BIG-18`** was superseded on
exactly that ground. **`DGM-2` is the cited `source:` of several register rows and
now documents the retired design** — anyone auditing the register against its own
source will find the source agreeing with the text that was withdrawn.

Both cells stale since 26 August are **still stale**: the `middleware Pienissimo`
versus `Anticipay` split across two pages, and the abandoned _"solo una campagna
attiva"_ rule. ⚠ The file also **contradicts itself on the order status** —
`Incasato` (one `s`) is the status box on both pages, `Incassato` appears once in
the rules block, and the deployed Apex uses `Incassato`. That is
[OI-59](../notes/items/OI-59%20Quote%20workflow%20configuration.md)'s defect class
one object over.

🟢 **It is still the fullest statement of the Lead design anywhere** — the state
machine, the qualification and disqualification criteria, the 48-hour automatic
task after `Non Risponde`, the `CODE` assignment queue and the `LEAD SOURCE:
Diretta` self-qualification branch. **Whoever runs Parte 6 on Friday should read
that page first.**

### 🟢 Friday is not double-booked, and the trigger was backwards

The previous run flagged Friday 18/09 as contested between Parte 6
(Campagne/Lead) and order lines, and asked Elena Spini to rule. The calendar
settles it without anyone being asked: **Friday holds one Pienissimo event**,
` [ROMI-PIENISSIMO] - Data Model: Parte 6`, 11:00–13:00 CEST, focus Campagne and
Lead, with Rebecca Marmo invited.

🔴 **So the deferral falls the other way than feared.** The Lead table is not
deferred a sixth time — it finally gets its session. **Order lines, deferred out
of Parte 5, have no booking at all**, and the Ordine sheet has no route to
completion with UAT six days out.

### ⚠ An internal sync on 16/09 that no run had seen

`Sync flussi Pienissimo`, 16/09 15:00–16:00 CEST, organised by Aurel Mrruku with
Rexhina Hysi and Anita Aga. It produced no notes and no recording, and its only
trace anywhere is the calendar acceptance mail — which is why it was invisible
while Gmail was down.

⚠ It corrects one sentence of the previous recap. On the `Incassato` button
removal, §39 concluded _"the sequence is the 15/09 report at 23:51 and the commit
at 09:24 the next morning — that is the entire evidence."_ It was not: a meeting
of the three developers sat between the commit and the evening. **This does not
show the button was discussed**, since no artifact from the meeting exists, but
the claim that the record held all the evidence was wrong.

### ⚠ The WooCommerce restatement was produced to settle an argument

§39 recorded Elena Spini's NotebookLM paste of 16/09 18:51–19:04 but not what
preceded it. **Three messages from Aurel Mrruku at 15:55–15:56 CEST** dispute the
mechanism directly — _"non mi pare di aver parlato di menu a tendina"_, _"sta cosa
che è uscito oggi dei boundle noon boundle noon mi torna"_, _"mai sentito e
disegnato un caso del genere"_.

So the sequence is: **a named participant contests the design → NotebookLM is
queried → the summary is pasted → Elena Spini concludes _"a quanto pare Sabatino
aveva ragione"_**. The output was produced to settle a disagreement, and **the
participant who disputed it has not agreed with it**. It remains an AI summary of
meetings this record already holds.

### The build is quiet, and two things are still waiting

One commit since the last run, the nightly's own. **PR #47 is still open and
untouched** since 16/09 16:03Z, still with no description. 🔴 **`4132dab`, the
`Incassato` removal, still has no pull request**, so the guest-reachable write to
order payment state remains on `DevMain` and in UAT.

🔴 **Five questions now sit behind Andrea Di Cicco**, not four. The fifth has been
drawn on the design file since 20 August — the `Scadenziario MEXAL - Check con
Andrea` sticky asking whether an unpaid invoice can return an Asset to its
previous state, which governs whether the admin-only `Aggiornamento Incasso`
button can work at all. He declined today's internal meeting, and was active on
Slack this morning for another client: he is not unavailable, he is unassigned.

## 41. Update 2026-09-17 (nightly) — a second cited source turns out to document a retired design

The nightly run swept a **ninety-minute window** — the interactive run of the
same day closed at 11:00Z and committed at 12:17Z; this one fired at 12:27Z. A
thin result was the expected result. It produced one finding, and that finding
is the same shape as the morning's.

### 🔑 The 31/07 WooCommerce specification was edited, and nothing in it was answered

`Integrazione_Salesforce_WooCommerce.docx` — Sabatino Rinaldi's specification of
31 July, the document this project's checkout-link flow was designed from —
carries `modifiedTime` **2026-09-17T07:40:42Z**.

⚠ **No trace note before tonight records that change**, although the timestamp
falls inside the window the 11:00Z run swept: that run's Drive query began at
2026-09-16T21:00:00Z and reported five items, _"all modified before the
watermark"_. The file was missed or mis-triaged there. It is recorded here as a
defect in that run, not as an edit made tonight.

**The document was read in full. Nothing in it moved.**

- Its closing section still lists the **same five points for the two teams to
  agree** — the URL parameter name, the ID format, price handling, the direction
  of the integration, and whether the opportunity id travels in clear or as a
  signed token. The record has tracked those five since the external sweep of
  14 August. **None is resolved.**
- It still specifies the **mu-plugin `sf-opportunity-tracker.php` v1.0.0**, which
  the session of 27 August superseded: the client-side component is Sabatino
  Rinaldi's own plugin, v1.3, which he wrote and maintains.
- It still specifies the **long URL** — comma-concatenated product ids with a
  per-id quantity — which the same session superseded when the link shrank to
  **the opportunity id alone**, because the Funnel Kit carts already contain the
  product.
- **Neither of the two answers owed by Sabatino Rinaldi since 16 September is in
  it:** whether the product id in the Salesforce-generated link is always a
  bundle id, and what becomes of multi-product offers not wrapped in a single
  bundle.

⚠ **The document is not an answer to those two questions.** Its _Esempio 2_ is
exactly a multi-product offer, three product ids concatenated with commas plus a
per-id quantity — the mechanism 27 August replaced. What the file records is the
design the build moved away from.

⚠ **One visible corruption.** The sample REST response now reads
`"line_items": [ciao`, a stray word inside a JSON code sample. It **cannot be
dated from this repository** — no note quotes that block verbatim — and Drive
returns the file's owner but **no last-modifying user**. **Who made this
morning's edit is unknown, and is not inferred here.**

### 🔴 Two cited sources now describe superseded mechanisms

This is the defect found in
[the design diagram](../notes/The%20newest%20design%20diagram.md) that same
morning, occurring
a second time in a second client-owned document. Both
`Integrazione_Salesforce_WooCommerce.docx` and the `Flows & Objects.drawio`
known as `DGM-2` are cited as `source:` — the first in `REQUIREMENTS.md`, in
`REQUISITI.it.md` and on tracker row 49, the second on several register rows —
and both document mechanisms the build has left behind.

The difference matters: **the diagram has absorbed nothing in three weeks, while
this document is still being touched.** It is live rather than abandoned, and a
reader who follows the citation is handed the retired design.

**Reconciling a client's own document is not a sweep's to do**, but the citation
practice is now a question for sign-off rather than a filing detail.

### ⚠ Everything else was quiet, and one meeting was still running

Across the window, Slack workspace-wide returned twenty results and **none was
Pienissimo**; Gmail returned no client mail; Fathom's only meeting belongs to
another client; and the build produced **one commit, the interactive run's own**.
**#47 is still open and untouched**, and 🔴 **`4132dab` — the `Incassato`
removal — still has no pull request**, so the guest-reachable write to order
payment state remains on `DevMain` and in UAT for a second day.

⚠ **`[PIENISSIMO] - Follow-up Interno`, 17/09 14:15–15:15 CEST, began twelve
minutes before this sweep started.** Drive holds no notes, no recording and no
document for it and Fathom holds no meeting — **which is the expected state for a
session in progress, not evidence that it produced nothing.** It is the venue for
the two WooCommerce points, and the next run is the first able to see an artifact
from it.

Standing negatives, each a day worse: the client is silent by mail an **eighth**
day with four artifacts owed; `#tproj-pienissimo` has had no status post for
**fourteen** days and still states a go-live of 6 October; and order lines still
have **no booking** with Parte 6 tomorrow and UAT on 23 September.

## 42. Update 2026-09-17 (evening) — six rulings from an internal session, and five merges in one afternoon

The largest single day of build movement on the project, and the session that
drove most of it was **ROMI-internal with no client in the room.**

### The session

[`[PIENISSIMO] - Follow-up Interno`](../notes/meetings/2026-09-17%20Follow-up%20Interno.md),
17 September 14:15 CEST, booked for one hour and running at least 1h22m.
**Aurel Mrruku** (388 turns), **Elena Spini** (381) and **Fabrizio Mastracci**
(83); **Andrea Di Cicco was invited and declined.** No Pienissimo attendee.

Six rulings, from the notes' own `Concordato` block:

1. **Data Cloud is bypassed** for the ticket flows — flows are fed directly from
   the `event invitation` object, because Data Cloud duplicates records for
   unified persons and slows the path (`00:12:10`).
2. **Rinuncia is blocked once an asset has been filled in.** Selecting rinuncia
   otherwise cancels every associated event (`00:14:41`).
3. **Three Opportunity record types**, chosen at creation (`00:25:26`) — §42.1.
4. **A bundle product locks the rest of the order** (`00:28:26`, `00:33:19`);
   WooCommerce orders must transmit their type via API (`00:29:31`).
   ⚠ Explicitly held for client validation on Friday's call (`00:31:21`).
5. **Fractional product records** for instalment-paying high-value courses
   (`00:34:58`, approved `00:38:21`) — OI-142.
6. **A Contract record created automatically** for Performance Plus and
   attivazione/rinnovo orders, at the moment the order reaches Mexal
   (`00:40:30`, `00:47:16`) — OI-141.

⚠ **All six are ROMI positions.** None has been put to Pienissimo.

### 42.1 What was built and merged

Five commits reached `DevMain` between 14:29Z and 15:01Z.

| PR  | Merged    | What it carries                                                       |
| --- | --------- | --------------------------------------------------------------------- |
| #48 | 14:29:39Z | `4132dab` — **the `Incassato` removal**, with five unrelated commits  |
| #47 | 15:01:32Z | `af8a42b` — **the WooCommerce link generator and three record types** |

🟢 **OI-136 is closed on the build side.** `4132dab` is an ancestor of
`DevMain`; `markOrderIncassato`, `canMarkOrderIncassato` and the "Segna ordine
incassato" button are absent from `force-app/` entirely. 🔴 **The question is
not closed** — nobody ruled, and Elisa Migliano still has not been asked.
🔴 `QuoteAcceptanceController` remains `public without sharing` on a bare
`quoteId`.

🟢 **The three record types exist**: `Recall_Tutor`, `Standart` (_Vendita
Standart_) and `Plus_Attivazione_Rinnovo`, on a new `Sales_Process` business
process. 🔴 **`Standart` is misspelt in both the API name and the label**, and
the API name is effectively permanent once records carry it. The same commit
adds `QuoteLineItemTriggerHandler`, enforcing one Bundle **or** Item products on
a quote — ⚠ the meeting decided that for the _order_.

### 42.2 🔴 The link generator contradicts the recorded design

`wooGenerateLink` emits
`https://www.pienissimo.it/checkout?add-to-cart=<woo id>&sf_opportunity_id=<Opportunity id>`,
and the WooCommerce product id is **typed by hand** into a free-text input.

The record holds the opposite on both counts. The 27 August design session
shrank the link to **the opportunity id alone** — carts are built with Funnel
Kit, so no `add-to-cart`, no `quantity` — and drew the explicit conclusion that
the button needed no product picker. Sabatino Rinaldi's own explanation, as
restated on 16/09, is that the tutor must never know or type a WooCommerce id,
and depends on a catalogue-sync cron that **does not exist**.

🔑 **And it closes Sabatino Rinaldi's two open questions by implementation.** One
product id, no concatenation: it behaves as if every link carried a bundle
without enforcing it, and has no answer for a multi-product offer. **This is the
second time this workstream has had a decision made by code rather than by its
owner** — the failure the five-point table in OI-49 exists to prevent.

### 42.3 The calendar

🟢 **Monday 21/09 16:00–18:00 — `[ROMI-PIENISSIMO] - Test Interni Pre-UAT`**,
with Aurel Mrruku, Rexhina Hysi and Anita Aga. The first internal pre-UAT test
session on the record, **two days before UAT opens**. It displaced the recurring
`Follow-up Interno`, cancelled with the note _"Annullo per altro meeting"_.

🟢 **Friday 18/09 is not double-booked.** `[PIENISSIMO] - Temi Mexal`
10:00–11:00 with **Andrea Di Cicco** — the Mexal API session OI-141 needs and
the first booking to put OI-139's counterpart back in a room — then **Parte 6**
11:00–13:00 on Campagne/Lead. 🔴 **Order lines still have no booking.**

### 42.4 What did not move

🔴 The client has now been **silent by mail for eight days**; the Mexal
credentials, the event list, the article codes and the catalogue prices are all
still owed. 🔴 `#tproj-pienissimo` has had no status post since 4 September and
still states go-live 6 October. ⚠ `Flows & Objects.drawio` was edited a tenth
time at 17:20:06Z and **was not re-read**. The register was not changed: nothing
in it became false.

## 43. Update 2026-09-21 — the client came back, UAT is booked, and the tranche-to-Mexal link turns out to be impossible

Four days swept (18–21/09) and **six meetings drilled** — the busiest window on this
project. Sources: [Data Model Parte 6](../notes/meetings/2026-09-18%20Data%20Model%20Parte%206.md),
[Flusso Recall Tutor SFDC-WooCommerce](../notes/meetings/2026-09-18%20Flusso%20Recall%20Tutor%20SFDC-WooCommerce.md),
[the 18/09 internal](../notes/meetings/2026-09-18%20Interna%20Temi%20Mexal.md),
[the 21/09 Mexal internal](../notes/meetings/2026-09-21%20Interna%20Temi%20Mexal.md),
[Test WooCommerce e Temi Mexal](../notes/meetings/2026-09-21%20Test%20WooCommerce%20e%20Temi%20Mexal.md),
[Test Interni Pre-UAT](../notes/meetings/2026-09-21%20Test%20Interni%20Pre-UAT.md).

### 🔑🔴 Mexal cannot receive a tranche invoice date, and the client has not been told

**The finding of the window.** Mexal exposes **no field through which Salesforce can
set an invoice due date.** `data scadenza riga` (order line, sent by Salesforce) and
**`Data scadenza PG`** (scadenziario/invoice) are **not related one-to-one**: `Scad
PG` is computed by Mexal from the payment method. Aurel Mrruku proved the field named
in the shared `scoperto clienti` Excel does not exist; Andrea Di Cicco confirmed.

**Only two outbound APIs exist** — customer and order. An `evasione riga` API would
create per-line invoices, but **Fabrizio Paganelli ruled invoices are created by hand
on Mexal**, so it is not used. Consequently **the invoice due date does not exist
until a person types it**, and an administration user must **read the tranche dates in
Salesforce and re-key them into every Mexal invoice**, on every bundle and Performance
Plus order. **That date is the only key joining invoice to tranche.**

🔴 **It was put to Fabrizio Paganelli at 16:00 on 21/09 and cut off after two minutes**
when Daniela Morgese pulled him into another meeting. The client has confirmed manual
invoicing and **has not been told what it costs them.** →
[OI-143](../notes/items/OI-143%20The%20tranche%20invoice%20date%20must%20be%20re-keyed%20by%20hand%20into%20Mexal.md)

🔴 And **a bundle cannot carry n tranche dates as one line**, so bundles must be split
into n order lines — changing the bundle total calculation and contradicting the
standing single-element ruling. →
[OI-144](../notes/items/OI-144%20Bundles%20must%20be%20split%20into%20order%20lines%20for%20Mexal.md)

⚠ **Both mechanisms previously on the table are now ruled out by someone**: Elisa
Migliano objected to fractional products on 18/09, and her own counter-proposal is
defeated by this finding on 21/09. The 22/09 `Logiche Spacchettamento Righe` session
opens with no surviving proposal.

### 🟢🔑 The checkout link is resolved, and the 17/09 finding is superseded

On **18/09** Sabatino Rinaldi rejected the merged `add-to-cart` link — the shop builds
carts with **Funnel Kit** — and gave the real anatomy: **the funnel name, not a product
id**. He also **answered both questions he had been owing since 16/09 by removing their
premise**: one product or bundle per link, multi-product deferred.

Rebuilt two hours later (`479d076`, merged in PR #50) as
`https://shop.pienissimo.com/checkouts/<funnel>/?sf_opp_id=<id>`, and **proved end to
end with the client on 21/09**: order transmitted, order id returned, Opportunity
linked. 🔴 The failures on the way are the finding — **products with no SKU and SKUs
absent from Salesforce** — and the green path ran on a **zero-price gift article**.
🔴 The recall list has no owner, and the order type still does not travel. →
[OI-49](../notes/items/OI-49%20WooCommerce%20checkout-link%20flow.md)

### 🔑 UAT is booked and confirmed — with one topic missing

Proposal 18/09, client confirmation 21/09, **six invitations sent**: 24/09 Lead e
Opportunità · 25/09 Preventivi · 30/09 Biglietti, Campagne ed Eventi · 02/10 Flussi MKT
· 05/10 Performance Plus + date pagamento · 06/10 Integrazione Mexal. **Approval by
13/10, go-live 21/10.** 1 October was rejected as a San Marino holiday and 3–4 October
as a weekend; ⚠ the client asked in writing for 3 or 4 October and **received no
written answer**.

🔴 **The seventh proposed topic — WooCommerce and the checkout link — was never
booked.** →
[OI-158](../notes/items/OI-158%20No%20UAT%20session%20is%20booked%20for%20the%20checkout-link%20flow.md)

🔴 **There is no full UAT sandbox.** Aurel Mrruku, 18/09: _"non abbiamo una full"_ —
everything called UAT is a **Partial Copy**, and the order-to-Mexal chain is switched
off in every sandbox. →
[OI-153](../notes/items/OI-153%20There%20is%20no%20full%20UAT%20sandbox.md)

### 🟢🔴 The client delivered the migration data, unclassified

Eight tables on 21/09 including **Lead** and **Locali**, the gaps six sessions had left
open — and **`ARTICOLI` has no ticket flag and no bundle flag**. Aurel Mrruku:
_"Non ha fatto niente, praticamente."_ 40 of 43 ticket products stay unmapped with
ticket UAT on 30/09. →
[OI-154](../notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)

### Data Model Parte 6 — the last session

Discounts **only on article lines**, header discounting removed
([OI-145](../notes/items/OI-145%20Order%20header%20discounts%20are%20removed.md)) ·
**parent/child campaigns** with competenza dating and an overlap check · a new
**`ingressi`** entity for multi-day events, **suspended by Elena Spini the same
evening** ([OI-146](../notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md)) ·
**unscanned tickets close three days after the event**
([OI-147](../notes/items/OI-147%20Unused%20tickets%20close%20three%20days%20after%20the%20event.md)) ·
**`tipologia evento` mandatory at creation**
([OI-148](../notes/items/OI-148%20Tipologia%20evento%20is%20mandatory%20at%20event%20creation.md)) ·
the **San Marino revenue split**
([OI-155](../notes/items/OI-155%20San%20Marino%20revenue%20split%20and%20warehouse%20causale.md)).

### The internal pre-UAT session

**Two Lead record types** ([OI-149](../notes/items/OI-149%20Two%20Lead%20record%20types.md)) ·
**Opportunity type from a Lead picklist**, the mechanism OI-140 lacked
([OI-150](../notes/items/OI-150%20Opportunity%20type%20comes%20from%20a%20Lead%20picklist.md)) ·
**a quote signature step** before order generation, with the document set finally known
([OI-151](../notes/items/OI-151%20Quote%20signature%20step%20before%20the%20order%20is%20generated.md)).
🔴 A permissions gap was worked around by **sharing Aurel Mrruku's own login**, which
cannot be done in UAT. The two `QuoteTrigger` exception mails from the partial sandbox
are explained by this session: a **trigger deployed without its handler method**, fixed
in-session.

### 🔴 Security and governance

- **`QuoteTriggerHandler` is now `public without sharing` on `DevMain`** — one line
  inside a 1,068-line commit about something else, no requirement, no description, and
  adjacent to a guest-user permission failure nobody connected to it.
  → [OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md)
- 🟢 **DocuSign metadata reached source** (PR #54, open) with **no secret** — against
  the demo environment, so a production swap is owed. The client's DocuSign contract
  arrived 21/09; credentials still owed.
- 🔑 **The project referent moved from Sabatino Rinaldi to Fabrizio Paganelli**, per
  Elena Spini's 21/09 status post — the first in seventeen days, and the first to carry
  `21.10`.
- 🟢 **The client confirmed interest in a Fase 2 quotation**, first movement on
  [OI-83](../notes/items/OI-83%20No%20phase%202%20estimate.md) in weeks.
- 🔴 **`Standart` is still misspelt** in six places on `DevMain`. **UAT opens in three
  days.**
- 🔴 **A customer-facing RID mandate form is promised in the contract email copy and
  does not exist.**
  → [OI-152](../notes/items/OI-152%20The%20RID%20mandate%20form%20promised%20to%20customers%20does%20not%20exist.md)
- 🔴 **Credit notes and storni left the plan without a decision.**
  → [OI-157](../notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md)

## 44. Update 2026-09-22 — five sessions in one day, and §43's headline was wrong

One day swept and **five meetings drilled**. Sources:
[Temi QR Code Biglietti](../notes/meetings/2026-09-22%20Temi%20QR%20Code%20Biglietti.md),
[Logiche Spacchettamento Righe](../notes/meetings/2026-09-22%20Logiche%20Spacchettamento%20Righe.md),
[Update Interno Aurel Elena](../notes/meetings/2026-09-22%20Update%20Interno%20Aurel%20Elena.md),
[Test Mexal](../notes/meetings/2026-09-22%20Test%20Mexal.md),
[Test Interni Pre-UAT Parte 2](../notes/meetings/2026-09-22%20Test%20Interni%20Pre-UAT%20Parte%202.md).

### 🟢🔑 The correction: no tranche date has to be re-keyed by hand

**§43 said an administration user must read the tranche dates in Salesforce and re-key
them into every Mexal invoice, and that the date is the only join key. Both claims are
wrong.** Two client sessions on 22/09 established why.

1. 🟢 **The dates already travel.** A Performance Plus sale is **n order lines carrying
   the same article code**, each with its own `data scadenza`, and the order
   _"passa paro paro su Mexal"_ — Fabrizio Paganelli demonstrated it live on Mexal, and
   this is how the client has worked for years.
2. 🟢 **Invoice date and due date are not meant to coincide.** The 21/09 reading that
   they must was the error. The line date is **commercial** — when the customer must pay
   — and administration **translates** it: a line due 30/06 is invoiced **01/06**.
   _"ai tutor non li possiamo far ragionare con la testa amministrativa."_
3. 🟢 **The join key is structural.** Fabrizio Paganelli: _"lavorare sulla data di
   scadenza ci creerà dei casini in futuro. Noi dobbiamo lavorare su elementi
   strutturali delle tabelle."_ Mirko Merendi named the fields: the invoice carries the
   order's **sigla + numero ordine**, and the scadenziario carries **codice cliente,
   serie documento, numero documento, data documento**.
4. 🔴 **Matching on the date would have been actively wrong.** Scadenziario due dates
   move: a Ri.Ba. returned unpaid **regenerates** the due date, and recovery plans are
   agreed case by case. _"sulle date di scadenza è bene non fare nessun tipo di
   automatismo di programma perché è un casino."_

Aurel Mrruku, three hours later: _"tutte le complicazioni che avevo previsto non
succedono più… Non so perché l'hanno complicato all'inizio."_ →
[OI-143](../notes/items/OI-143%20The%20tranche%20invoice%20date%20must%20be%20re-keyed%20by%20hand%20into%20Mexal.md)
(superseded, kept as the 21/09 record)

🟢 **`ORD-02` is no longer contradicted by the date argument.** _"the whole order then
goes to Mexal with both values at line level"_ is precisely what the client does. The
register text is still not rewritten here, because one mechanical hop is open:

🔴 **What survives is the identifier.** Salesforce's 18-character id cannot travel;
Fabrizio Paganelli asked for a **`numero riga ordine`** field on the order, and the
afternoon session settled on **Mexal's own order number** instead. Mexal's invoice
references the _order_, the scadenziario references the _invoice_ — so **which
Salesforce order _line_ a payment settles is still not established from either end**,
and that is exactly the case that matters for n lines of one article code. →
[OI-166](../notes/items/OI-166%20The%20order%20line%20needs%20a%20shared%20identifier%20for%20Mexal.md)

### 🟢 The agreed tranche mechanism, built the same day

A **numeric field on the product** holds the tranche count; the product entered once
generates **n order lines** with a date grid, named `1 di n`, `2 di n`. Cadences in use
are **5, 10 and 12**, and the mechanism is dynamic. Agreed at 11:22, confirmed with the
vendor at 15:00, **demonstrated working at 17:00**. →
[OI-167](../notes/items/OI-167%20Plus%20orders%20explode%20from%20a%20tranche%20count%20on%20the%20product.md)

⚠ It supersedes the _shape_ of
[OI-142](../notes/items/OI-142%20Fractional%20product%20records%20for%20tranche%20payment.md):
the fractional records exist, but as one code repeated n times. **Elisa Migliano's 18/09
objection is moot and she has not been told.**

### 🟢 Bundles were never a problem

Fabrizio Paganelli demonstrated a bundle order reaching Mexal as its **component
articles**, each with its own due date. The total is spread over the components
**weighted by listino value and quantity**, with a **manual per-line override** — his
case is zeroing a free event inside the bundle. He declined anything cleverer; bundles
are built _"8-10 volte all'anno"_. →
[OI-144](../notes/items/OI-144%20Bundles%20must%20be%20split%20into%20order%20lines%20for%20Mexal.md)
(resolved)

🔴 **Residual build work**: no `PricebookEntry` is created for a bundle product
(_"I have missed this one"_), the header needs `totale bundle` and `totale listino
prodotti`, and selecting a second bundle silently replaces the first.

### 🔴 Line-level payment conditions are impossible, and the business will change instead

Mirko Merendi: the payment condition exists **only on the order header**, **the only
field available on a line is the due date**, and Mexal has **no hidden fields**. The
group decided **unanimously** not to force the system and to **adapt commercial
behaviour**; Fabrizio Paganelli will clean the obsolete payment-condition codes and
create new structured ones for Salesforce. 🔴 **Nobody has defined what the behaviour
change is**, and no tutor was in either session. 🔴 **The Mastery has no mechanism at
all**: one high-value ticket, no split into lines, no per-line condition. →
[OI-160](../notes/items/OI-160%20Payment%20conditions%20cannot%20vary%20by%20order%20line.md)

### 🔑 A whole integration surfaced: the event check-in app

Everything held about QR codes concerns _generating_ them. Nothing established what
_reads_ them. Andrea Parmeggiani runs a **custom Android application** over REST to
Zoho, distributed via TestFlight and APK packages, refreshed about every ninety days.

🟢 Agreed for Fase 1: the app calls Salesforce, the asset moves to **`utilizzato`**,
**validity is checked against the child campaign's dates**, **one check-in per event**
not per day, and the campaign member state follows from the asset by formula. →
[OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)

🟢 **Infopoint is deferred to Fase 2** by Elena Spini and Elisa Migliano — it creates
tickets with no order, which Aurel Mrruku showed corrupts the statistics, and would need
four endpoints. ⚠ **The deferral removes the integration, not the situation**: walk-ins
and on-site payments happen in Fase 1 too. →
[OI-162](../notes/items/OI-162%20Infopoint%20and%20orphan%20tickets%20are%20deferred%20to%20Fase%202.md)

⚠ Elena Spini named how it was missed: _"di questa app non ne hanno mai parlato"_, and
she had read _"QR code fatto"_ as including the scan and the asset update.

🔴 It is the **second Fase 1 deliverable owned by Pienissimo Software Srl**, alongside
the Anticipay middleware — the entity ROMI argues is not this project's client.

### 🟢 The article classification was there all along

`natura articolo` carries the whole classification as a **four-way code** — genera
biglietto / solo bundle and their negations — not as two separately populated flags.
Fabrizio Paganelli stated it in the session, and Aurel Mrruku confirmed it on the same
file. 🔴 **The legend arrived as two screenshot-only mails** (14:21Z and 14:23Z) that no
tool available to this job can read, and `Articoli Salesforce.xlsx` was updated at
14:36Z. →
[OI-154](../notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)

Also settled on the registry: `categoria statistica` **stored and shown combined**
(`C10 Performance Plus` style), `tipo articolo` dropped as Mexal-only, article `livelli`
as a picklist on the exact level-zero text including the `A`/`B`/`C`/`D` sort prefixes.

### 🔴 Two days before Lead UAT, the Lead path has three open problems

- **Leads land with no record type.** Elena Spini's Web-to-Lead test at 18:18 CEST: the
  parameter is sent and not applied. →
  [OI-164](../notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
- **Conversion has no duplicate rule.** Raised by the developers; the direction is
  dedupe on P.IVA alone, undecided, never put to the client. →
  [OI-163](../notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)
- **A conversion-blocking `agente` rule is being built while the client thinks about
  it** — _"he said he's going to think about it, but I'm putting it right now"_. The
  agreement was only that the agent belongs to the customer. →
  [OI-169](../notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)

And the spelling is now inconsistent with itself: the new Lead record type is
**`Standard`**, the Opportunity one is still **`Standart`**, in six places on `DevMain`.
→ [OI-140](../notes/items/OI-140%20Three%20Opportunity%20record%20types.md)

### 🟢 The quote-to-order chain ran end to end

Quote → PDF → DocuSign → signed document → quote `Accettato` → **order created
automatically**, verified in the integration log. ⚠ The mail arrives from the
developer's own user on the demo DocuSign account, both a signed and an unsigned
preventivo survive (the unsigned one is to be deleted), and **the contract body has not
been touched**. 🔴 **Anticipay is built and switched off**, with the P.IVA check still to
be made mandatory on account creation.

### 🔴 Contract logic has not been started, and it is on the 5 October UAT

Aurel Mrruku: _"we haven't even started with it… I haven't even started thinking about
it."_ `Contratto` is on the client-validated agenda for **5 October**, approval is due
13 October, and the questions he needs answered are not written down anywhere. →
[OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)

### 🔴 Data migration was never planned or estimated

_"non avevo calcolato il tempo per la migrazione dei dati. Non sarà una cosa che si farà
in un giorno."_ Go-live is 21 October, Zoho expires 31 October, the client data is not
clean, and production means moving structures, migrating data and then granting access,
in that order, with no slot for it. 🟢 `Check Data Import` is booked 23/09 10:00–12:00.
→ [OI-165](../notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md)

### The build

- 🟢 **PR #54 merged at 07:38Z** — the DocuSign metadata is on `DevMain` (`cf9b6b6`).
- 🔴 **`ab47b42` flips three more classes to `without sharing`** and creates a fourth
  that way, in a commit whose subject says so. Five in the quote stack now; **eleven on
  `DevMain` already.** Open in PR #55. →
  [OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md)
- 🟢 **The same commit automates the 5-day quote ageing** (`QuoteNegotiationAgingBatch`,
  cron `0 0 3 * * ?`, new `In_Trattativa_Dal__c`), implementing the register's agreed
  _"Validity 5 days"_ rule — the first movement on the quote state machine in fifteen
  days. ⚠ The register's day-2 and expiry alerts are still not built.
- 🟢 **Both open PRs target `DevMain`**, so the `main`-as-target pattern did not recur.
- ⚠ **`54e0be1` also edits two notes** (OI-149, OI-150) on `DEV_leadDiagnose`. The
  edits are clean, with proper frontmatter and bumped `updated:` — **the second time
  developers have maintained `notes/` themselves.** This sweep deliberately left both
  notes alone on `DevMain` so PR #55 does not land on a conflict.

### 🔴 The `ingressi` suspension is five days old and the client extended it

Fabrizio Paganelli asked by mail at 15:05Z for **a conversion factor on the product to
determine the number of ingressi**. Aurel Mrruku deferred to the next day without
mentioning that the structure is suspended. 🔴 And the check-in app's agreed scope is
**one check-in per event**, where `ingressi` was designed to record each entry — a
direct collision nobody discussed. Ticket UAT is 30 September. →
[OI-146](../notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md)

### 🟢 UAT is re-validated, and the missing session was an oversight

The WooCommerce topic was **lost when the dates were rewritten**, not dropped. It is now
folded into **Fri 25/09 `UAT: Recall Tutor + Bundle`** with Marco Montesi, invitations
updated at 16:34–16:35Z, and Elena Spini posted the **client-validated calendar** at
18:37 CEST. **1 October is gone** (San Marino holiday), 6 October now also covers
**Anticipay** and runs 10:00–13:00. ⚠ Fabrizio Paganelli's written request for 3 or 4
October still has no written answer. →
[OI-158](../notes/items/OI-158%20No%20UAT%20session%20is%20booked%20for%20the%20checkout-link%20flow.md)
(resolved)

## 45. Update 2026-09-23 — org check the day before UAT: what the client will test is not what `DevMain` holds

> ⚠ **This section records BUILD STATE only.** It supersedes earlier sections'
> claims about what **exists** in the org. It does **not** supersede any earlier
> section's record of what was **agreed** — a decision stays decided even where
> the implementation contradicts it.

Read-only check of **Pienissimo UAT** (`00DMA000004nMMr2AM`, partial sandbox,
API 68.0) on **2026-09-23, 08:01–08:40Z**, against `force-app/` on `DevMain` at
`61f2a53`, clean worktree. **442** repository component keys compared with
**1,382** org components, with no unavailable types. Every unmanaged Apex class,
trigger and LWC body was compared token by token, and each mismatching body was
matched against every commit on every remote branch. No test was run, nothing
was deployed and no org data was modified.

### 45.1 🔑 Why Web-to-Lead leads have no record type (OI-164)

All **four** leads that arrived through the web form on 22/09 have no record type.
They are created by the default lead creator, **`Amministratore Pienissimo`**, on
the **System Administrator** profile. A reference retrieve shows that profile with
**`Lead.Diretta` and `Lead.Standard` both `visible=false` and no default**. The only
grant of either record type is the `Full_Permission` permission set, and **that
user is not assigned it**. The form sends a record type the creating user cannot
use, and the lead lands on Master.

**The fix is configuration, not code**, and it has to be made before the 24/09
session. It was not applied: the check is read-only.

### 45.2 🔴 Merged work that never reached UAT (OI-170)

| Component                                              | UAT runs                    | `DevMain` has      | Effect in UAT                                                                  |
| ------------------------------------------------------ | --------------------------- | ------------------ | ------------------------------------------------------------------------------ |
| `LeadConversionQueueable`                              | `08b97cc` (21/09)           | `54e0be1` (PR #55) | **Every converted Opportunity becomes `Standart`**; the Lead's type is ignored |
| `QuoteLineItemTrigger` + `QuoteLineItemTriggerHandler` | `2d31ebe` (18/09)           | `ab47b42`          | No reopen to `Bozza` when a line is added                                      |
| `QuoteLineItemsController`                             | `e992e6a` (17/09)           | `ab47b42`          | Still `with sharing`                                                           |
| `QuoteNegotiationAgingBatch`                           | a 21/09 version, same logic | `ab47b42`          | Still `with sharing`; the daily schedule is live                               |

[OI-150](../notes/items/OI-150%20Opportunity%20type%20comes%20from%20a%20Lead%20picklist.md)
records a _"check-only deploy"_ of the mapping on 22/09. **A check-only deploy
changes nothing in the org.** The field and both record types are deployed, so the
picklist appears to work in UAT and does nothing at conversion.

### 45.3 🔴 Work deployed that no commit holds (OI-171)

At **07:59–08:00 UTC today**, the shared `ROMI COMPANY` admin user changed
`QuoteManageProductsController` and the `quoteManageProducts` LWC in UAT. The change
adds a **bundle-only percentage discount or manual price** to Manage Products. **The
content matches no commit on any branch.** This is the fifth time work has been
found in the org and not in source control.

**Order matters:** a `DevMain` deploy to fix §45.2 would overwrite this, so it must
be committed first. That deploy would also bring the four `without sharing`
changes of
[OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md)
into UAT: 19 such classes on `DevMain`, 15 in the org.

### 45.4 What has changed since §36

| Since 14/09                                    | 23/09                                                                                         |
| ---------------------------------------------- | --------------------------------------------------------------------------------------------- |
| Mexal chain org-only (9 classes)               | 🟢 **In source control and deployed**; org equals `DevMain` except for formatting             |
| Credentials org-only, clean deploy fails twice | 🟢 3 named + 3 external credentials in `force-app/`                                           |
| Edition mapping 3 of 43                        | 🟢 **13 of 51**, with 38 still unmapped                                                       |
| `Happy Team` missing from `Evento__c`          | 🟢 Present                                                                                    |
| Quote ageing unbuilt                           | 🟢 Scheduled daily at 01:00 UTC, three completed runs                                         |
| DocuSign                                       | 🟢 15 envelope jobs in seven days; log shows 11 ok and 4 errors                               |
| Tranche on order lines 3 of 36                 | 🟢 **15 of 60**; 58 of 76 quote lines                                                         |
| Nightly Mexal sync unscheduled                 | 🔴 Still unscheduled                                                                          |
| Mexal chain never ran                          | 🔴 **0 of 45** orders with a Mexal status; the `isSandbox()` guard is still in place (OI-137) |
| Coverage 0 of 4,737                            | 🔴 **0 of 7,756**, 79 entries; last test run 04/08                                            |

### 45.5 Not built, with a UAT date

- **Contract** — `Contract` has zero custom fields and nothing writes it. **UAT 5/10.**
  [OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)
- **Check-in** — 0 of 31 Assets carry a QR id and there is no check-in endpoint.
  **Ticket UAT 30/09.**
  [OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)
- **Agent from the customer record** — no field on any of the four objects.
  **Correction:** the conversion-blocking validation recorded on 22/09 as built was
  announced, not built.
  [OI-169](../notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)
- **Lead duplicate rule** — only the five stock rules.
  [OI-163](../notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md)
- **Declarative automation** — zero project Flows, unchanged.

⚠ The org has **three active human users, all System Administrators**, one of them
the shared `ROMI COMPANY` login. No client tester account exists yet (promised for
6–13 October).

## 46. Update 2026-09-23 — migration gets a perimeter, the ingressi suspension is discharged, and the Lead record type is still blank

External sweep, watermark **2026-09-22T22:00Z**. Two meetings drilled:
[Check Data Import](../notes/meetings/2026-09-23%20Check%20Data%20Import.md) (client,
2h29m — the longest session of the project) and
[Test Pre Demo](../notes/meetings/2026-09-23%20Test%20Pre%20Demo.md) (internal, 1h33m,
⚠ transcript machine-garbled and not usable as evidence).

### 🟢 The ingressi suspension is discharged — by the client being told

[OI-146](../notes/items/OI-146%20Ingressi%20structure%20for%20multi-day%20events.md) is
**resolved**. Fabrizio Paganelli put his own 22/09 written request — a conversion factor
on the product registry — to the group in person. Aurel Mrruku answered _"di anagrafica
articolo, no. Di anagrafica campagna"_: entry records live on the **campaign edition**,
as blocks of dates copied onto the ticket at generation. Elena Spini ruled the whole
mechanism **Fase 2**. Fabrizio Paganelli restated it back twice and accepted.

🟢 **Fase 1 behaviour, stated by the client himself:** _"Oggi facciamo che un biglietto è
un ingresso, anche se viene 6 giorni diversi."_ **One ticket, one entry — six-day Mastery
included.** See
[the decision](../notes/decisions/Decision%20-%20ingressi%20live%20on%20the%20campaign%20edition%20and%20are%20Fase%202.md).

🔑 **And the check-in integration gets its purpose.** The scan is an **inbound API call to
Salesforce** that must return a _speaking error_ when the previous block's entries are
incomplete — not the one-way asset update this record has carried since 22/09. That is
Fase 2 as well, **although the session's own auto-summary lists it as an action item**;
the transcript does not support that reading
([OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)).

### 🟢 Migration has a perimeter for the first time

> **Elena Spini** (`02:04:53`): _"Una cosa super importante. Tutto ciò che è preventivi
> non verrà \[portato\] su Salesforce […] Verrà portato su Salesforce tutto ciò che deve
> finire su Mexal, che è già su Mexal per storico."_

**Only historic orders migrate.** Quotes, offers and opportunities start **ex novo** →
[OI-172](../notes/items/OI-172%20Historical%20quotes%20and%20offers%20are%20not%20migrated.md).
🔴 **The tutors therefore re-key every pending quote by hand, and Marco Montesi was not in
the room.**

Also settled at the same session and folded into
[OI-165](../notes/items/OI-165%20Data%20migration%20was%20never%20planned%20or%20estimated.md):
the account join key is `codice cliente esterno`; only contacts with a company name
import, the rest awaiting the direzione **from 1 October**; test data is hand-filtered to
records with P.IVA. 🟢 **1,010 articles were loaded by Bulk API the same day with zero
failures**, with Standard Price Book entries for all of them — recorded by the developers
themselves on `DEV_LeadAgenteBundle`. 🔴 **No estimate, no production sequence and no
cut-over owner still.**

### Data model changes agreed with the client

`IBAN` is **removed** from the locali model and replaced by a free-text
**`Categoria statistica Mexal`**; `tipologia attività` becomes a **multi-select** and
lives on the locale, not the account; the complex customer-state fields are **deleted**
rather than hidden for a future phase; ATECO activity state becomes a **restricted
picklist**; `codice fiscale`, `codice SDI` and ATECO all come from the **Anticipay call**,
with codice fiscale set equal to the P.IVA **only** when Anticipay returns nothing.
`classificatore rete` is renamed **`categoria provvigioni cliente`** and **`zona` moves
off the tutor user onto the account**.

### 🟢 OI-159 answered in twenty hours

Fabrizio Paganelli annotated Mirko Merendi's field list line by line on **23/09
12:16:50Z**. **Salesforce owes `Tipologia pagamento` and `Agente`**; five fields belong to
the Mexal procedure; **`Gestione ratei di riga`** — the one item this record could not
account for — is **design headroom with no current case**. One line was held back on
purpose, the Italian e-invoicing branch, and became
[OI-173](../notes/items/OI-173%20San%20Marino%20fiscal%20transcoding%20table.md), due at the
**24/09 10:00 call with Mirko Merendi** — the slot vacated when the orders/migration
session was postponed.

### 🔴 The Lead path, the night before it is tested

- **[OI-164](../notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
  is still live.** The cause was published to the dev group at 10:26 CEST; Elena Spini
  chased at 12:51; at **18:28:13** she wrote **_"il rt è sempre blank"_**. The fix is now
  scheduled for **the morning of the UAT day**. She added a second expectation in the same
  message: the `Diretta` record type should show **only `New` and `Qualificato`**.
- 🔴 **NEW —
  [OI-174](../notes/items/OI-174%20ROMI%20mail%20blocks%20DocuSign%20envelopes%20to%20the%20dev%20team.md):
  ROMI's mail gateway blocks DocuSign envelopes** to Aurel Mrruku and Rexhina Hysi. DocuSign
  is the **second half of the 24/09 session**, and **nobody has tested whether a
  client-domain recipient is affected.**
- 🟢 **[OI-169](../notes/items/OI-169%20Agent%20code%20and%20commissions%20come%20from%20the%20customer%20record.md)
  is built after all**, superseding that morning's correction: `7eab757` at 18:47 CEST
  creates `Agente__c` on Account, Lead, Quote and User plus the conversion-blocking
  validation rule. ⚠ **On a branch with no pull request**, without `zona` or `categoria
provvigioni cliente`, **and the rule still blocks conversion while the client considers
  it.**

### The build

Two merges to `DevMain` at 09:41 CEST (PR #55 `DEV_leadDiagnose`, PR #56
`DevAnitaDocuSign`), then two evening pushes that are **not** on `DevMain`: Anita Aga's
`7d0f990` (**PR #57, open** — Pienissimo branding set and theme, pricebook-entry
automation, `Quote.Is_Primary__c`, `Opportunity.Preventivo_Primario__c`,
`ProductCodeTrigger`, +212 lines on `QuoteTriggerHandler`) and Rexhina Hysi's `7eab757`
(**no PR**). 🔴 **`Standart` is unchanged**, five runs on;
[OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md) is
unchanged; coverage is **0 of 7,756**.

## 24 September 2026 — Account_NEW UAT data update

The client Account workbook now lists three commercial ATECO fields. `Codice
ATECO` and `Descrizione ATECO` were already present on UAT Account and carried
1,141 and 1,134 imported values. `Ateco Stato Attivita` was added as an
unrestricted picklist following the current workbook and filled on 377 of the
8,140 VAT-bearing Accounts from `Account_NEW`. The field and its access were
deployed to UAT; full read-back found no mismatches.

`Categoria Provvigioni Cliente` was already present on Account and User.
The User field was blank on all nine inactive Agent users. It is now filled
on eight, using the category selected for each agent from the source. Elisa
has no source category; for Nicol the user selected `19` from the two source
values. The original per-Account categories were preserved. These data jobs
created no Mexal customer-update queueable. This is UAT data, not the
production migration; the Mexal order mapping remains open.

## 47. Update 2026-09-24 — the client accepted the whole commercial chain on the first day of UAT, and a Business Blueprint appeared out of nowhere

External sweep, watermark **2026-09-23T22:00Z**. Two meetings drilled:
[UAT: Lead e Opportunità](../notes/meetings/2026-09-24%20UAT%20Lead%20e%20Opportunita.md)
(client, ~2h08m — **the first acceptance session of the project**) and
[Temi Mexal Anagrafiche/Indirizzi](../notes/meetings/2026-09-24%20Temi%20Mexal%20Anagrafiche%20Indirizzi.md)
(Kreosoft, 22m45s — the shortest and one of the most productive).

### 🟢 The first acceptance session, and nothing in it was rejected

Lead in by form, conversion, opportunity, quote, tranche, PDF, acceptance on the
Community, DocuSign signature, order — the chain ran end to end in front of Marco
Montesi, Fabrizio Paganelli and Sabatino Rinaldi. **Twelve rulings were agreed**, among
them: the agent is **mandatory to reach `Qualificato`** (and Fabrizio Paganelli settled
that _"agente"_ and _"tutor"_ are the same thing); leads are assigned to **one named
person**, not a queue; a **primary quote** carries its value onto the opportunity; the
opportunity closes won **only at incasso**; and 🔑 **a new quote state `Firmato`**,
distinct from `Accettato`, at which **the order is generated**
([OI-151](../notes/items/OI-151%20Quote%20signature%20step%20before%20the%20order%20is%20generated.md)).

🟢 Three long-standing unknowns were closed by the session rather than by a decision:
**a duplicate rule exists and the client approved it** — name and email across Leads,
Contacts and Accounts, merge-or-create
([OI-163](../notes/items/OI-163%20Lead%20conversion%20has%20no%20agreed%20duplicate%20rule.md));
**the leads now carry a record type**
([OI-164](../notes/items/OI-164%20Web%20to%20Lead%20leads%20arrive%20without%20a%20record%20type.md)
**resolved**, and Elena Spini's two-state `Diretta` path delivered exactly as asked); and
**a DocuSign envelope reached a client-domain recipient**, so
[OI-174](../notes/items/OI-174%20ROMI%20mail%20blocks%20DocuSign%20envelopes%20to%20the%20dev%20team.md)
is a developer nuisance, not a demo blocker.

⚠ One thing was reopened: **the word `rifiutato`**. The mechanism — accepting one quote
rejects the others — is agreed; both Fabrizio Paganelli and Marco Montesi objected to the
label, because those quotes are work done, not a customer's refusal. No alternative was
chosen.

### 🔴 Two defects, live in front of the client

**Every lead the form creates is typed `Diretta`**, including those that should be
`Standard` — Elena Spini, mid-session: _"nulla mette solo rt diretta"_. The blank-record-type
defect is closed and a wrong-record-type defect replaces it
([OI-176](../notes/items/OI-176%20Web%20to%20Lead%20assigns%20every%20lead%20the%20Diretta%20record%20type.md)).

**The first DocuSign send never left**, because the products on it were not in the
edition mapping — the same fault that raised a sandbox Apex exception at 11:13Z
(`Nessuna mappatura edizione trovata per il prodotto ACADEMY`). 🔑 The matching code
**throws rather than degrading**, so an unmapped product aborts the order-item insert and
the whole chain with it. Anita Aga began rewriting the handler the same afternoon
(`bfd0fd3`, **PR #60, open**) — but the mapping stood at **13 of 51** and a rewritten
handler does not add rows, with ticket UAT on **30 September**
([OI-96](../notes/items/OI-96%20Edition%20mapping%20table%20on%20Salesforce.md)).

### 🟢 The Mexal call settled the fiscal table, and the attachments arrived the same morning

[OI-173](../notes/items/OI-173%20San%20Marino%20fiscal%20transcoding%20table.md) is
**resolved** in 22 minutes. The rule keys on **`residenza fiscale` derived from the
two-letter ISO code on the `ragione sociale`, not the billing address**; three Mexal
fields (`gest_fatt_el`, `serie_fatt_el` = 3, `cod_modu_allega` = `FT`) are filled for
Italian customers and, in future, San Marino; extra-EU rows stay blank. It lives as a
Salesforce table the administration maintains, with a trigger populating the rest.
**`Nazioni e Residenza Fiscale.xlsx` and `Codici Pagamento.xlsx` arrived by 10:08:51Z.**

🟢 Mirko Merendi supplied the **Mexal API field names** the integration needs, including
🔑 **two mandatory-on-create constraints new to the record — `valuta` and `cod_listino`,
both fixed to `1`**
([OI-159](../notes/items/OI-159%20Mexal%20order%20fields%20Salesforce%20does%20not%20populate.md)).
🟢 And the client confirmed the **natura article codes in writing**, so the 1,010-article
import rests on an endorsed mapping — though the legend itself arrived as a screenshot
for the third time
([OI-154](../notes/items/OI-154%20The%20client%20import%20extraction%20is%20missing%20the%20article%20classification.md)).

### 🔑 A Business Blueprint appeared, and goes to the client tomorrow

`Business_Blueprint_Pienissimo.docx`, created 24/09 18:10:03Z, ten chapters, **with a
signature block for ROMI Srl and Pienissimo Srl**. Elena Spini: _"Habemus BPP signori"_,
and she wants it with the client on 25/09
([OI-179](../notes/items/OI-179%20The%20Business%20Blueprint%20goes%20to%20the%20client%20with%20unchecked%20points.md)).

🔴 **It carries seven `● Check con Aurel` markers and three `[Open Points]`.** It brings
material new to the record — **two WooCommerce instances**, **legacy QR codes dying with
Zoho** at the client's cost, **signed PDFs on external storage**, **20 hours of training**,
**one month of post-go-live support**. It **omits `Firmato`** from its own quote-state
table, the state agreed hours earlier. And it states as settled two things the record
holds open: the **tranche-to-Mexal join on the order line number**
([OI-166](../notes/items/OI-166%20The%20order%20line%20needs%20a%20shared%20identifier%20for%20Mexal.md))
and the whole **Contratto** specification
([OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)),
which remains unbuilt eleven days before its UAT.

### 🔴 Three new structural findings

**The client has no UAT logins**, and will not until Daniela Morgese reviews the product —
indicatively **6 October**, the day the UAT window closes
([OI-180](../notes/items/OI-180%20Client%20UAT%20users%20are%20withheld%20until%20a%20director%20review.md)).

**The marketing UAT needs production.** Elena Spini, 20:18 CEST: _"per fare gli UAT a
Fabrizio servono le cose in PROD"_ — and a hand-off between Aurel Mrruku and Fabrizio
Mastracci is stalled with each waiting on the other, eight days before the session
([OI-177](../notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).

**Two agent fields now exist on two branches** — `Codice_Agente_Esterno__c` on `DevMain`
with 8,140 accounts already carrying it, and `Agente__c` on `DEV_LeadAgenteBundle`, which
is what the client was shown and accepted
([OI-178](../notes/items/OI-178%20Two%20agent%20field%20implementations%20exist%20on%20two%20branches.md)).

### The build

PRs **#57 and #58 merged** at 07:12 and 07:15Z; `64b2843` (**"Inserted accounts"**, Aurel
Mrruku 13:03 CEST) is `DevMain`'s head and carries the Account import metadata and script.
🟢 **`DEV_LeadAgenteBundle` now has a pull request — #59, open** — discharging the 23/09
flag; **PR #60** (`DevAnita`) opened at 13:49Z with the Mappatura Edizione rewrite and the
bundle logic. 🔴 **`Standart` is unchanged**, sixth run, in seven places across six files —
and UAT records are being created now.
[OI-156](../notes/items/OI-156%20QuoteTriggerHandler%20runs%20without%20sharing.md) is
unchanged at 19 classes; coverage is **0 of 7,756**.

## 48. Update 2026-09-25 — the recall flow works, but the stage-sale bundle rests on a premise nobody built

On-demand sweep, watermark **2026-09-24T22:00Z**. One meeting drilled:
[UAT: Recall Tutor + Bundle](../notes/meetings/2026-09-25%20UAT%20Recall%20Tutor%20e%20Bundle.md) (client, 2h13m50s — the second acceptance session).

### 🟢 What worked

The Recall Tutor opportunity, the checkout link, the checkout email and a WooCommerce order
landing under the opportunity were all demonstrated. Agreed on the spot: a **button**
instead of the raw link; the **primary contact's email** prefilled; the **customer's
name** and **tutor's name** instead of _"gentile cliente"_ / _"team Pienissimo"_. 🟢
**Configura Bundle** blocks saving when the lines do not add up to the bundle price, which
is the check Fabrizio Paganelli asked for. 🟢 **Single products come only from Mexal;
only Fabrizio Paganelli creates bundles in Salesforce** ([decision](../notes/decisions/Decision%20-%20single%20products%20come%20only%20from%20Mexal%20and%20only%20bundles%20are%20built%20in%20Salesforce.md), confirming
`BUN-06`).

### 🔴 The finding: tranches must exist on the bundle, not only on the quote

A stage sale works like this: Fabrizio Paganelli builds the bundle **with a due date on
every line**, and Sabatino Rinaldi puts the bundle code and the first-tranche amount on
WooCommerce. **Salesforce must then receive the whole bundle order.** ROMI built tranches
only on the Quote, and **a stage sale has no quote**. Aurel Mrruku: _"questo peso proprio
mi mancava"_. Agreed: tranches can also be defined at bundle creation and are inherited,
editable, by quotes. **About one week of work, re-tested live on 2 October**
([OI-181](../notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md)). ⚠ Register `ORD-02` still says Quote only; not amended.

### Also decided

- **Four kinds of sale**: stage direct (no opportunity), Recall Tutor, Pack Tutor (both
  WooCommerce), and tailored quotes, which **never** go through WooCommerce.
- **The `Recall Tutor` type becomes `WooCommerce`**, with a mandatory Recall Tutor / Pack
  Tutor origin ([OI-182](../notes/items/OI-182%20A%20WooCommerce%20opportunity%20record%20type%20replaces%20Recall%20Tutor.md)).
- 🔑 **The bundle's year is the `Anno accademico`**, reversing the 23/07 anno-solare rule;
  `Evento` → `Evento di origine`; new flag `Presenza piattaforma` ([OI-46](../notes/items/OI-46%20Bundle%20classification%20picklists.md)).
- The email template (code vs admin-editable) is **the client's call**, after review with
  the direction ([OI-183](../notes/items/OI-183%20The%20checkout%20email%20template%20choice%20is%20with%20the%20client.md)).

### 🔴 Calendar

**02/10 becomes the WooCommerce re-test; marketing moves to 07/10**, a day after the UAT
window closes, because marketing can only be tested in production. The 28–29/09 partial
production deploy Elena Spini proposed was left open ([OI-177](../notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)). Marco Montesi:
_"una parte di questa riunione… la dobbiamo rifare"_. The client does not consider the
recall flow accepted.

### The build

PRs **#59, #60 and #61 merged** on 25/09. 🔴 **#59 put `Account.Agente__c` onto `DevMain`
beside `Codice_Agente_Esterno__c`**, so the two-field conflict is now on the main line
([OI-178](../notes/items/OI-178%20Two%20agent%20field%20implementations%20exist%20on%20two%20branches.md)). 🔴 `Firmato` is still not in `force-app`, and `Standart` is unchanged
(seventh run).

### ✅ Decided via drill-me (2026-09-25)

- **The week of 28/09 goes to bundle-level tranches**; the partial production deploy moves
  to the week of 5/10 (Elena Spini to be asked) (drill-me 2026-09-25).
- **The register is amended now, as v1.6**, in the YAML and both prose documents
  (`Firmato`; `ORD-01/02`, `DM-17`; `BUN-08`; `SAL-21`), and **sent to the client as one
  change set at UAT close** ([OI-184](../notes/items/OI-184%20Register%20v1.6%20goes%20to%20the%20client%20as%20one%20change%20set%20at%20UAT%20close.md)).
- **Both agent fields stay**, with a sync: the lookup for people and validation, the code
  for Mexal (drill-me 2026-09-25).
- **New clean `Standard` and `WooCommerce` record types**; `Standart` and `Recall_Tutor`
  are retired after the UAT records are remapped (drill-me 2026-09-25).

## 49. Update 2026-09-25 (evening) — the gating gap was built the same day, and the Contratto was narrowed to one product family

Nightly sweep, watermark **2026-09-25T13:00Z**. Two internal sessions and one merged PR.

### 🟢🔑 The build: `Bundle_Tranch__c` exists, eight hours after the gap was found

**PR [#62](https://github.com/Calm-Coders/pienissimo/pull/62) merged to `DevMain` at
18:07 CEST** (`a5f9370`), from Anita Aga's `DevAnita25/09`. Commit `04696bd` at 17:03
CEST: _"Created an object for Bundle Tranch, created a new component for tranch
creation, edited the existing logic for quotes that contain an bundle."_

The new object is a **tranche template on the bundle product**, which is the shape the
client asked for that morning:

| Field              | Type   | Metadata description                                                        |
| ------------------ | ------ | --------------------------------------------------------------------------- |
| `Bundle__c`        | Lookup | To `Product2`, **filtered to the `Bundle` record type**                     |
| `Data_Scadenza__c` | Date   | _"Due date copied to the quote tranche created from this bundle template."_ |
| `Sequenza__c`      | Number | _"Order of this tranche in the bundle payment plan."_                       |

With **`Tranche__c.Bundle_Tranch__c`** — _"The bundle tranche template that generated
this quote tranche"_ — so an inherited tranche can be told from a hand-made one, and
**`BundleComponent__c.Bundle_Tranch__c`** for the line. Also
`BundleTranchController.cls`, the `bundleCreateTranch` LWC (532 lines of JS), a layout,
a record page, a `Full_Permission` permission set, and a large rework of
`bundleProductAssignment` — the component the client saw fail in the morning.

🔴 **Still gating.** The **WooCommerce order side is not in the diff**: an order taking
its tranches from the bundle and ignoring the WooCommerce price has no file behind it,
and 02/10 is the WooCommerce re-test. `Data_Scadenza__c`, `Sequenza__c` and `Bundle__c`
are all optional, so nothing enforces a coherent plan. One evening produced the object
and the quote side — **the "at least one week" estimate should not be read as beaten**
([OI-181](../notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md)).

🟢 The same PR carried the **Campaign fields** — `Anno_Accademico__c`,
`Data_Inizio_Evento__c`, `Data_Fine_Evento__c`, `Data_Avvio_Bruciatura__c`,
`Tipologia_Evento__c`, `Luogo__c`, `Indirizzo__c`, `Parcheggio__c`, `Orario_Inizio__c`,
`Zoom_Meeting_Id__c`, `Link_Iscrizione_Infopoint__c`, `Prodotto__c` — and the
**`Campagna_Figlio` record type** onto `DevMain`, for the 30/09 session.

### 🔑 Contratto: `Performance Plus` only, created at `Firmato`, and its builder objects

[Interna post UAT Contratto e Fase Due](../notes/meetings/2026-09-25%20Interna%20post%20UAT%20Contratto%20e%20Fase%20Due.md)
(17:00 CEST, 1h05m05s, Aurel Mrruku and Elena Spini) walked the Business Blueprint
section by section.

- 🔑 **The Salesforce `Contract` object is for `Performance Plus` and nothing else.**
  Elena Spini, twice: _"Oggetto contratto su salesforce è solo performance plus."_ The
  `attivazione/rinnovo` breadth narrows to the Plus family.
- 🔑 **It is created at `Firmato`**, superseding the 17/09 placement at Mexal
  transmission — so the trigger is
  [OI-151](../notes/items/OI-151%20Quote%20signature%20step%20before%20the%20order%20is%20generated.md),
  **which is still absent from `force-app`.**
- 🟢 `stato` is **`nuovo` / `rinnovo`**; the third value `in corso` was deleted as
  unsourceable, and the value is read off the **opportunity record type**, since `Plus`
  and `Rinnovo Plus` both exist. `valore totale` is the order value.
- 🔴 **Its builder argues it should not exist.** The Mexal nightly returns update the
  tranches, which already hold the financial state: _"contratto non vedo nessun
  legame… che senso ha."_ Agreed action: **put it to Fabrizio Paganelli Monday 28/09
  10:00 and ask for the Zoho structure to replicate**
  ([OI-141](../notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md),
  [OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md)).

### 🔑 The tranche states, read live out of the org

The Blueprint said `creato` / `chiuso` / `acquisito`. Aurel Mrruku opened the org during
the call and read **`aperto` · `parzialmente pagato` · `pagato`** — wrong in all three.
`parzialmente pagato` means only some of that tranche's items are paid. And the order
reaches **`Incassato` only when every tranche is `pagato`**, not at the last one:
_"perché l'ultima trance non è corretta."_ A tranche **may** coincide with a single
order line ([OI-50](../notes/items/OI-50%20Tranche%20object.md)).

### 🟢 The Business Blueprint was not sent to the client

Elena Spini: _"non glielo darò mai oggi perché non se lo merita"_; Aurel Mrruku agreed
on the substance — the morning had changed the quote state machine and the bundle logic.
A document omitting `Firmato` would have gone out wrong; **it did not go out**
([OI-179](../notes/items/OI-179%20The%20Business%20Blueprint%20goes%20to%20the%20client%20with%20unchecked%20points.md)).
The client got the **UAT testbook** instead
([OI-187](../notes/items/OI-187%20The%20UAT%20testbook%20is%20with%20the%20client%20for%20comment.md)).

### 🔴 Calendar: marketing moves past the approval deadline

`UAT: Flussi MKT Biglietti` was rescheduled **twice in nineteen minutes** — 16:34Z to
Thu 15 October, 16:52Z to **Fri 16 October**. The note to the client states the reason
and settles the question: _"la nostra priorità attuale è stabilizzare e validare la
piattaforma in ambiente di test, così da arrivare nelle migliori condizioni al passaggio
in produzione, dove verranno poi condotti i test per i flussi Marketing."_ 🔴 **16
October is past the 13 October approval deadline** — marketing is now the one module
whose acceptance test falls outside the acceptance period, after moving 02/10 → 07/10 →
16/10 in two days
([OI-177](../notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md)).
Also booked: **Test WooCommerce** Fri 02/10 12:00–13:00, and the weekly internal
follow-up moved from Monday to **Tuesday 17:00**.

### New items

- 🔴 **[OI-185](../notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md)**
  (gating) — the cambio nominativo **regenerates the ticket as a new Asset with a new QR
  code**, deliberately, so the historic record survives. A button on the Account lists
  every ticket that account holds. 🔴 Aurel Mrruku: _"Io non ce l'ho pronta questa
  roba"_ — and the ticket UAT is **30/09**. The re-send has to cover **every ticket on
  the account**, because marketing cannot tell which one is new.
- 🔴 **[OI-186](../notes/items/OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md)**
  — roles, profiles and permissions were **never discussed with the client**. Four
  profiles are inferred from the org chart, and **no user list exists** — only ~18 agent
  codes. Go-live is 21 October.
- **[OI-187](../notes/items/OI-187%20The%20UAT%20testbook%20is%20with%20the%20client%20for%20comment.md)**
  — `Testbook_UAT_Lead_Opportunita` went to the client at 17:27Z with a request for
  comments and **no date**, while the client still cannot log in.

### Also decided

- **Fase 2, by ROMI decision and not yet confirmed by the client:** note di credito,
  storni and payment correction
  ([OI-157](../notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md)).
  🔑 The reason the asset-level button was abandoned is now on the record: **tranches sit
  at product level and may contain no tickets at all.** The check-in app is also Fase 2.
- **QR code generation at ticket creation has an owner for the first time** — Rexhina
  Hysi, assigned at
  [the 15:31 alignment call](../notes/meetings/2026-09-25%20Alignment%20Interno%20Prodotti%20e%20Bundle.md),
  with the QR linked to the standard document.
- **Product and bundle field cleanup:** `product family`, `bundle selling price` and
  `product price` to be removed, `is active` kept. 🔴 The price set on a bundle does not
  match the price computed from its lines, and discounts have to be set line by line.

### Not done

- The org was **not** opened, so `STATUS.md` was not regenerated; the tranche picklist
  above is a person reading a screen share, not a query.
- No transcript was copied into `meetings/` and no per-meeting recap was written in
  `meetings/results/`, as on every run since 27/08.
- ⚠ **§47 (24/09) is still missing from the Italian recap.** Third run flagging it.

## 50. Update 2026-09-28 — the client gave the Contratto a purpose, and the gating bundle order gap was built

Nightly sweep, watermark **2026-09-25T22:00Z → 2026-09-28T22:00Z**. Three days, one
client session, sixteen commits.

### The Contratto question was answered by reversing it

ROMI went into
[Tema Contratti e Open Point](../notes/meetings/2026-09-28%20Tema%20Contratti%20e%20Open%20Point.md)
(28/09 10:02 CEST, 1h03m02s, Aurel Mrruku · Elena Spini · **Fabrizio Paganelli**)
intending to ask whether the Contract object could be dropped. Aurel Mrruku's 25/09
objection was that the Mexal returns update the tranches, which already hold the
financial state, and he put the alternative to the client directly: the five fields
can live on the order.

🔑 **The object survives, and for a reason nobody had recorded.** Fabrizio Paganelli
did not defend it per order — he reframed it as **the customer's contractual
history**:

> _"l'importante è che noi da qualche parte abbiamo un contenitore dove per ogni
> cliente io posso vedere quando è stato attivato da data a data, qual era l'importo
> complessivo, si è pagato tutto."_

🟢 Aurel Mrruku accepted it on that basis and restated it himself — _"è collegato al
cliente, quindi serve un'entità"_. **The objection is discharged, not overruled.**

What the session settled:

- 🔑 **One Contract per order.** The multi-year view is read off the Account's several
  Contracts, not by pointing many orders at one Contract.
- 🟢 **Three financial fields, each with a stated use:** `ordinato` from the order,
  `fatturato` and `incassato` from the nightly Mexal reads. `ordinato − fatturato` is
  what remains to invoice; **`fatturato − incassato` is how punctual the customer
  is.**
- 🔑 **`data di attivazione` is a separate manual field, and the twelve months run
  from it** — not from signature and not from the order — because customers buy and
  defer activation.
- 🔑 **Two new plain-text fields, `strategist` and `digital`**, for the roughly fifteen
  people who follow a contract. Deliberately not lookups: they have **no Salesforce
  licence and will not get one**.
- **Three reporting uses**, at three levels: active customers (direction), contracts
  expiring next month (commercial), who to invoice this month (administration).

🔴 **The Zoho structure asked for on 25/09 was never produced** — he answered from
first principles and nobody pressed. 🔴 **Nothing is built, and `Firmato` is still
absent from `force-app`.** Contract UAT is **5 October**.
([OI-141](../notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md),
[OI-168](../notes/items/OI-168%20Contract%20logic%20is%20not%20started%20and%20is%20on%20the%205%20October%20UAT.md))

### 🟢 The gating WooCommerce gap is closed in the repository

`0086681` (Anita Aga, 15:25 CEST, merged to `DevMain` in PR
[#64](https://github.com/Calm-Coders/pienissimo/pull/64) at 16:09) rewrites
**`WoocommerceOrderService.cls` (+525/−187 lines)**. Read at `DevMain` `55101d2`,
not taken from the commit message:

- 🟢 Bundle orders create one `Tranche__c` per `Bundle_Tranch__c` template, copying
  the due date and sequence and joining back through `Tranche__c.Bundle_Tranch__c`.
- 🟢🔑 **The WooCommerce price is ignored for bundle lines** — each component line
  takes its amount from `BundleComponent__c.Unit_Spread__c`. The payload price is
  used only for non-bundle lines. That is the 25/09 agreement exactly.
- 🟢🔑 **The order no longer goes straight to `Incassato`** — only a tranche-less
  order does. A bundle order stays at the initial status with `Aperta` tranches.
- 🟢 Misconfiguration throws named Italian errors before the order is taken.

🔴 **Nothing was run, and no UAT bundle has its components mapped to a tranche — the
code now refuses such an order by design.** Only Fabrizio Paganelli creates bundles
and nobody has asked him to map them. **02/10 is the re-test.**
([OI-181](../notes/items/OI-181%20Stage-sale%20bundles%20need%20their%20tranches%20defined%20at%20bundle%20creation.md))

### 🟢 `Standart` → `Standard`, seven runs later

`3bd0801` deletes the `Standart` and `Recall_Tutor` opportunity record types and adds
**`Vendita_Standard`**, **`WooCommerce`** and **`Plus_Attivazione_Rinnovo`**, plus
`Opportunity.Origine_WooCommerce__c`. The rename reached the Apex, the LWCs, both
`Tipo_Opportunita__c` fields, the layouts and the record pages. ⚠ Two references
survive **in test code** (`TestDataFactory.cls:257` and a comment at 260), which will
fail against the new types. 🔴 **UAT opportunities still point at the deleted record
types; nothing remapped them.**
([OI-182](../notes/items/OI-182%20A%20WooCommerce%20opportunity%20record%20type%20replaces%20Recall%20Tutor.md))

### 🔑 Performance Plus is identified by the Mexal article category

New item
[OI-188](../notes/items/OI-188%20Performance%20Plus%20products%20are%20identified%20by%20the%20Mexal%20article%20category.md),
gating. The product code that
[OI-141](../notes/items/OI-141%20Contract%20object%20for%20Performance%20Plus%20orders.md)
said did not exist turned out to exist: the Mexal **`categoria articolo`** — **`C10`
attivazione, `C11` rinnovo**, with **`C20` (spot services, including Google) an
ordinary sale** that generates no order and no contract. 🟢 Aurel Mrruku withdrew his
own mapping-table proposal once the category proved sufficient.

🔴 **Fabrizio Paganelli owes new Plus article codes each carrying a tranche count**,
and intends to retire the ~20 current `C10` codes to `annullato`. **He could not
produce them on 28/09 and gave no date**; the Performance Plus UAT is **5 October**.
⚠ **Google services were classified both ways in one session**, and the
reconciliation he offered — recoding them as `C10`/`C11` — **he did not decide.**

### 🟢 Credit notes and the payment correction are now client-confirmed Fase 2

The 25/09 record had them as **ROMI's decision, unconfirmed**. Fabrizio Paganelli
confirmed both himself: _"rimandiamo sia al tema della nota di credito che questo qui
alla fase due."_ His reasons are new — low volume, and 🔑 **Mexal has no order behind
a credit note**, so a credit note is dual manual entry on both systems. ⚠ **He asked
for that to be verified and nobody was assigned.** 🟢 Fase 2 will ship incrementally,
prioritised within itself; Fase 1 cannot, because the structures must all exist for
the migration to map onto. 🔴 **He asked which months Fase 2 covers and got no
answer.**
([OI-157](../notes/items/OI-157%20Credit%20notes%20and%20storni%20are%20unbuilt%20and%20undefined.md))

### 🔑 Permissions: the client's first statement

**`tutti vedono tutto` at record level**, confirmed as the client's own working model
— _"facciamo che al momento tutti vedono tutto e poi l'importante è che non tutti
possano modificare tutto."_ **Read access open, edit access restricted.** 🔑 His
reason is a Zoho incident in which an unannounced configuration change **stopped his
invoicing for days**, and he wants configuration locked to named people. 🟢 Agreed
shape: **one profile plus permission sets, no role hierarchy** — superseding the four
profiles ROMI had inferred from the org chart. 🔴 **Which functions get an ad-hoc
permission is deferred to after UAT**, i.e. after the 13/10 approval. 🔴 **The user
list was the session's other purpose and never came up.**
([OI-186](../notes/items/OI-186%20The%20Salesforce%20user%20list%20and%20profiles%20were%20never%20agreed%20with%20the%20client.md))

### Other movements

- 🟢 **`rifiutato` is settled:** the state stays `Rifiutato`, the reason becomes
  **`sostituito da altro preventivo`**. Also confirmed: quotes can be worked in
  parallel, and one can be edited and made primary rather than superseded.
  ([OI-59](../notes/items/OI-59%20Quote%20workflow%20configuration.md))
- 🟢 **The DocuSign credentials arrived at 10:27Z**, chased by Fabrizio Paganelli
  himself within the hour. 🔴 Sent in the clear in a mail body — **the values are
  recorded nowhere here**. 🔴 The Prod Named Credential still points at
  `demo.docusign.net`.
  ([OI-111](../notes/items/OI-111%20DocuSign%20licences%20are%20not%20confirmed%20with%20the%20client.md))
- 🟢 **QR generation was built** (`AssetQrService`, `BarcodeGenerator`,
  `TicketQrImage`, Rexhina Hysi) and reached `DevMain` via PR #63. 🔴 **The
  cambio-nominativo regeneration was not**, and ticket UAT is **30/09**.
  ([OI-185](../notes/items/OI-185%20The%20participant%20name%20change%20regenerates%20the%20ticket%20as%20a%20new%20asset.md))
- 🔑 **Infopoint is confirmed Fase 2** and named for the first time; the scan-updates-
  Salesforce-by-API design stands. `TicketQrLookupService.cls` (317 lines) exists on
  `DevMain_exposeEndpoint`, **not on `DevMain`, with no PR**.
  ([OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md))
- 🔑 **A PROD date now backs the marketing UAT: 12/10.** ⚠ And PROD already happened
  — `DevMain` was deployed to Production on **28/09 at 11:28Z** — but the org is
  unusable as delivered (no permission-set assignments, no integration config rows,
  DocuSign still on the demo host). ⚠ **Elena Spini was not told**, and is planning
  against 12/10.
  ([OI-177](../notes/items/OI-177%20The%20marketing%20flow%20UAT%20needs%20production.md))
- 🟢🔑 **`#tproj-pienissimo` exists** — `C0B5T3RB4FM`. Three previous runs reported it
  missing because `slack_search_channels` cannot find it; message search and a direct
  read can. See
  [the channel note](../notes/The%20Pienissimo%20Slack%20channel%20and%20its%20id.md).

### Dates

**30/09** tickets, campaigns and events UAT · **02/10** WooCommerce and Bundle, then a
technical WooCommerce test · **05/10** Performance Plus and payment dates · **06/10**
Mexal ↔ Salesforce integration · **16/10** marketing flows, targeting PROD by 12/10 ·
approval due **13/10** · go-live **21/10** · Zoho off **31/10**. Elena Spini's own
estimate: **about 27 days to finish**.

🔴 **Pienissimo is unreachable on 29/09** — their biggest company event of the year.
⚠ A Slack DM at 13:01 says _"Fabrizio ha confermato per domani mattina"_,
**contradicting what he said in the recorded call**. Unresolved.

### Caveats

The org was **not opened**: every build claim here is repository arithmetic against
`DevMain` at `55101d2`, and `STATUS.md` was not regenerated, so the Notion mirror
stays stale. **No Apex test was written, proposed or scaffolded.**
⚠ **`DEVELOPMENT-RECAP.it.md` §47 (24/09) is still missing — fourth flag.**

---

## 51. Update 2026-09-29 — a forgotten requirement surfaced the day before its UAT, and `Firmato` finally shipped

Nightly sweep, watermark **2026-09-28T22:00Z**. The client was unreachable all day
— their biggest company event of the year — so everything below is ROMI-internal.
One internal session drilled, 56m06s.

### 🔴 The ticket is a document, and the record had forgotten it

At **[the 29/09 pre-UAT marketing session](../notes/meetings/2026-09-29%20Pre%20UAT%20Check%20giro%20MKT.md)**
(09:31 CEST, Aurel Mrruku · Elena Spini · Fabrizio Mastracci) the artifact the
participant actually receives was opened on screen:
`Pienissimo_Scheda di Partecipazione ai corsi_da firmare.pdf`, **handed over by the
client on 26 June 2026** — a multi-page document carrying the QR code, dynamic
event and participant fields, and _"i Documenti di Iscrizione al corso che sono 7
pagine da consegnare al personale al check-in"_.

The record had carried the artifact as a QR code throughout, and so had its
technical lead: _"Serviva solo il QR Code per scaneggiare col palmare."_ Elena Spini
corrected him and took the omission herself — _"Questa è la base di tutto questo
progetto, va fatto, non è una scelta, purtroppo, perché noi l'abbiamo dimenticato."_
The file had been seen once, in the 14 August sweep, and never written into a note.
🟢 The DocuSign signature on it is dropped; the document is not.
🔴 **Ticket UAT is 30/09.** Aurel Mrruku's own forecast: _"col cavolo che riusciamo
domani. Andrà male anche domani."_
([#194](open-items.md))

### 🔴 WhatsApp implies a mobile community that was never designed

Reading the client's WhatsApp template, Aurel Mrruku drew the consequence: _"Di
WhatsApp vuol dire che devono aprire la community da mobile. Noi non abbiamo mai
parlato di mobile fino adesso."_ The community's custom components have **no mobile
mockup and no responsive specification**, and the rinuncia button, the confirm
button and the participant form have never been opened on a phone. The channel was
documented in the client's own 20 August recap; **the mobile consequence was never
drawn.** ⚠ The WhatsApp templates are also still unbuilt.
([#195](open-items.md))

### 🔴 The send rule now contradicts the client's own funnel document

Internally agreed: tickets go **only** when every participant is named. The client's
`SEGMENTI FUNNEL BIGLIETTI.docx` says a buyer who names one of three **leaves the
funnel** and stops being chased. So that buyer is never chased and never sent
anything. Neither builder raised the document. Elena Spini logged it for the **30/09**
client session. ([#196](open-items.md))

### 🟢 What shipped

- 🔑 **`Firmato` is in `force-app`**, five flags after it was agreed. `f53016d`
  (Anita Aga) adds it to `QuoteStatus` and rewires `QuoteTriggerHandler`,
  `DocuSignQuoteEnvelopeService` and `QuoteAcceptanceController`; on `DevMain` at
  17:49 CEST via PR #68. Verified as source, not as behaviour.
- 🔑 **The participant-document stack was built and a live bug diagnosed.** A
  sandbox job failed at 11:20Z rendering 789-byte PDFs; the cause was the **site
  guest user**, which cannot render a Visualforce page. Rebuilt as a platform event
  handled by an internal run-as user, reported as 10 Assets → 10 PDFs in ~13 s.
  🔴 **Three of the four commits are on `DevMain_exposeEndpoint` with no PR**, the
  night before the UAT that needs them.
- 🟢 **A dated way out of the marketing test blocker.** Marketing Cloud cannot be
  installed in the UAT sandbox at all — the mechanism behind a five-week-old row.
  Aurel Mrruku will load objects and clean test records into **production by
  Monday 5 October**, with a session booked to verify it there.

### 🔴 Unchanged and live

The **edition mapping still throws**: a sandbox exception at 08:59Z,
`Nessuna mappatura edizione trovata per il prodotto PIENISSIMO LIVE LIVE`. Third
occurrence, mapping last read at **13 of 51**, ticket UAT tomorrow.

### Caveats

The org was **not opened**; every build claim is repository arithmetic against
`DevMain` at `4c9b121`. `STATUS.md` was not regenerated, so the Notion mirror stays
stale. **No Apex test was written, proposed or scaffolded** — a confirmed failure in
`TestDataFactory.cls:257` is recorded only.
⚠ **`DEVELOPMENT-RECAP.it.md` §47 (24/09) is still missing — fifth flag.**

## 52. Update 2026-09-30 — the ticket UAT ran, and the client reversed two decisions ROMI had already taken

Nightly requirements-check, watermark 2026-09-29T22:00Z. **Client contact resumed**
after the 29/09 blackout. Two sessions, both drilled in full from their Drive
transcripts.

### 🔑 The ticket UAT, 14:00 CEST, ~1h55m

Aurel Mrruku, Elena Spini and Fabrizio Mastracci for ROMI; **Fabrizio Paganelli,
Rebecca Marmo, Sabatino Rinaldi and Elisa Migliano** for Pienissimo. Scoped to the
backend upstream of the marketing flow — the marketing flow proper was postponed
again.

**Five rulings came out of it.**

1. 🔑 **The payment gate became a client directive, at tranche granularity.** No
   ticket, QR code or nomination request may leave unless the invoice for **that
   tranche** is paid and collected in full. Fabrizio Paganelli drew the bundle
   consequence himself: the tickets inside a bundle order release per tranche, not
   on the whole order, _"sennò agli eventi non viene nessuno."_ Marketing processes
   only assets in `Disponibile`, which is the tranche-level paid invoice.
2. 🟢 **The all-or-nothing send rule is dead.** ROMI agreed internally on 29/09
   that tickets go only when every participant is named. The client ruled the
   opposite: a buyer who names three of five **gets the three**, and the unnamed
   two stay `Disponibile` until burned near the event. **The premise of the ROMI
   design was also false** — the indiscriminate daily reminder it was built against
   does not exist; Rebecca Marmo runs the ladder with configured delays and already
   checks partial registrations. The client's own written funnel exit rule, which
   the 29/09 room never raised, is vindicated.
3. 🔴 **The mapping window becomes the competenza dates** — and with it, one order
   can no longer span two editions. Aurel Mrruku named that cost out loud and
   Fabrizio Paganelli accepted it: _"Ma infatti deve essere così."_ **That reverses
   the per-order-line property he himself confirmed on 26 August**, and neither man
   acknowledged the reversal. Costed at half a day; unbuilt; the mapping is still
   at **13 of 51**.
4. 🟢 **Campaign hierarchy confirmed as built** — event-type campaign parent,
   edition-type child, exercised live with competenza dates, event dates, anno
   accademico, venue and the marketing communication start date.
5. 🟢 **The rinuncia button disappears after the first nomination.** A UI rule, not
   a picklist ruling — whether `Rinuncia` is an Asset state is still the question
   it has been since 19 August, and it went unasked in a room containing both the
   people who can answer it.

Also: **signed-but-unpaid quotes** get a procedure (invoice issued on signature
regardless of collection; on agreed withdrawal a credit note plus a dedicated
cancelled asset state), and **last-minute payments** get a proposed mechanism
(Salesforce tags maintained by nightly jobs, with a manual override) that nobody
was assigned to build.

### 🔑 The Post UAT, 16:09 CEST, ~1h23m, ROMI-internal

Called ten minutes after the client left, in Elena Spini's words because _"è
esploso il mondo su sto flusso che coinvolge anche MKT."_ It specified the whole
Salesforce-to-Marketing-Cloud send contract:

- a **boolean flag** set to `true` on confirmation of **at least one** participant;
- a **Marketing Cloud query** on that flag;
- a **per-participant transactional send**, each to their own address, immediate
  rather than nightly — the batch was explicitly dropped;
- a **post-send write-back** on the asset to stop re-sends;
- an eighth asset state, **`Inviato`**, written as soon as the record changes;
- and a participant page showing **all paid tranches at once**, not one.

🔴 **None of it exists.** At `DevMain` `0b6b828`, `AssetStatus` carries seven
values and `Inviato` is not among them; `Asset` has no send flag, no sent
timestamp, and **no field naming its tranche** — `Fattura_Pagata__c` is a bare
checkbox, so a bundle asset cannot tell its own instalment from another's. Aurel
Mrruku owes Fabrizio Mastracci the field specification and **neither action item
carries a date**, against a **production release committed for Monday 5 October**
and marketing UAT on **16 October**. The read side is deferred by name: the
filtering criteria for paid tickets is the one item the session files under _Da
approfondire_, pending a written flow document Elena Spini owes.

### 🟢 What moved in the repository

`DevMain` advanced `4c9b121` → **`0b6b828`** on PRs #69, #70 and #71. **The
participant-document stack reached `DevMain`** — `e2bdb1f`, `1e1ab6d` and `963e582`
are now ancestors of the head, verified by ancestry rather than commit message,
closing the 🔴 the 29/09 recap raised. 🔴 **The cambio nominativo is still
unbuilt, and was not discussed at either session.**

### 🟢 One long-standing provenance gap closed

**The ~60-days-before send figure is Sabatino Rinaldi's, from the 27 May kickoff** —
read back from Aurel Mrruku's own notes. The standing warning that ROMI had chosen
that figure for the client is withdrawn.

### 🔴 Unchanged and live

- **Multi-day events are still undecided, and the first is now dated.** Pienissimo
  Live runs **24–26 November** on a single check-in; Mastery splits across April
  and May and its ticket needs multiple entries. Deferred with no date.
- ⚠ **The two gating items raised the night before — the seven-page participation
  document and the mobile community — were not discussed at either session.** The
  participation document was the reason the 29/09 sweep called this UAT at risk,
  and the UAT came and went without it.
- The **edition mapping exception** of 29/09 was never mentioned in the room.

### Caveats

The org was **not opened**; every build claim is repository arithmetic against
`DevMain` at `0b6b828`. `STATUS.md` was not regenerated, so the Notion mirror stays
stale. **No Apex test was written, proposed or scaffolded.** Aurel Mrruku's own
admission is worth keeping with the rest: the UAT tests ran _"troppo tardi rispetto
ai test con i clienti"_, and he finished ticket generation at **04:00** the previous
morning. ⚠ **`DEVELOPMENT-RECAP.it.md` §47 (24/09) is still missing — sixth flag.**

---

## 53. Update 2026-10-01 — the agreed logic went to the client in writing, and the send flag was built on the wrong object

Nightly sweep, watermark **2026-09-30T22:00Z**. **Three ROMI-internal sessions and no client meeting**; the client's only involvement was receiving a mail at 18:25Z. Sources: Gmail, Drive, Slack (three conversations), Fathom, git. Build claims are repository arithmetic against `DevMain` **`618e646`**.

### 53.1 ✅ The written specification exists, and it is the one §52 was waiting for

Elena Spini wrote the ticket logic up overnight, reviewed it line by line with Aurel Mrruku at the [01/10 Interna](../notes/meetings/2026-10-01%20Interna.md) (10:01 CEST, 40m29s) and mailed it to Fabrizio Paganelli, Rebecca Marmo, Sabatino Rinaldi, Marco Montesi and `amministrazione@` at **18:25Z**, copying Aurel Mrruku. §52 recorded the paid-ticket filter as _deferred pending Elena Spini's written flow document_; **that deferral is discharged**. See [the document note](../notes/The%20agreed%20Asset%20and%20ticket%20send%20logic%20document.md).

The flow as written: asset generated in `Ordinato` on quote signature → `Disponibile` only when **that tranche's** invoice is paid (or, with no tranches, when the order reaches **`Incassato`**) → the `Event_Invitation__c` link goes out **once at least one asset is `Disponibile`** → confirmation of **one or some** participants sets `Ready_for_Ticket_Dispatch__c` → Marketing Cloud selects on `Ready_for_Ticket_Dispatch__c = TRUE AND Ticket_Sent__c = FALSE` and mails each participant → write-back sets `Ticket_Sent__c` and `Ticket_Sent_Date__c`.

🔴 **The mail asks for written confirmation of the logics and there is no next client meeting booked** — the mail says so itself: _"nel prossimo incontro utile (ancora da concordare, non in programma)."_

### 53.2 🔴 The eighth asset state agreed in §52 was withdrawn the next day

§52 recorded `Inviato` as a new asset state. At the 01/10 Interna Aurel Mrruku re-offered it and Elena Spini declined — _"più che assegnato. Va bene, chi se ne frega. Assegnati."_ It appears in neither version of the document. `AssetStatus` therefore stays at **seven** values and no picklist change is pending; send tracking lives on the two fields instead.

⚠ **Neither person named this as a reversal**, one day later, in the same pair who agreed it. Recorded as one — §52's `Inviato` row is superseded, not outstanding. ([#74](open-items.md), [#197](open-items.md))

### 53.3 🔴 The three send fields were built across two objects

`5b19caa` (Rexhina Hysi, 01/10 18:43 CEST), merged via PR **#73**. At `DevMain` `618e646`:

| Field                          | Object                                                                       |
| ------------------------------ | ---------------------------------------------------------------------------- |
| `Ready_for_Ticket_Dispatch__c` | ✅ `Asset` — and `ParticipantRegistrationController.cls:524` already sets it |
| `Ticket_Sent__c`               | 🔴 **`Order`**                                                               |
| `Ticket_Sent_Date__c`          | 🔴 **`Order`**                                                               |

**The agreed query cannot be written**, because its two predicates sit on different objects. Worse, **an order-level boolean cannot record that three of five tickets were sent** — and after §52's ruling that naming three of five sends three, partial sending is the normal case, not the exception. The de-duplication guarantee the write-back exists for is lost for exactly those orders.

⚠ **The document left the object open** — _"Oggetto per il Flag: Asset ? da confermare con Aurel"_ — and the internal review warned against the split **in writing at 12:17 CEST, six hours before the commit**. 🟢 Nothing reads the fields yet, so the correction is cheap **before** the weekend production deploy. New item [#199](open-items.md), gating.

### 53.4 🔴 The client was asked to confirm logics whose open points had been removed

The document exists in two versions with identical operative text. The client's copy drops two sections: `POSSIBILI PROBLEMI` (✅ correct — it is ROMI's internal risk review and says so) and **`Open point da confermare con il cliente`** (🔴 not — by its own heading it is what the client is supposed to decide). Three of the seven are live blockers: **when the link goes out**, whose current wording would open nomination up to eleven months early — a case Fabrizio Paganelli explicitly excluded at the 30/09 UAT; **who manually unlocks a late-arriving payment**, an unassigned operational duty; and **which asset state a credit note produces** ([#157](open-items.md)).

⚠ Nothing suggests concealment; Elena Spini's own Slack line collapses both sections into _"op e possibili problemi"_. The effect is the problem. New item [#200](open-items.md).

### 53.5 ✅ The Performance Plus categorisation is built

`4f672a2` merged via PR **#72** at 10:03 CEST — the diff §52 flagged as worth reading. It is `Product_Category_Rule__mdt`, a public custom metadata type with two text fields and two records mapping the Plus activation and renewal categories to their opportunity types, plus `Product2.Categoria_Articolo__c`. `QuoteManageProductsController` queries the metadata and filters the product picker from it, so **categories are configuration, not code** — which is the shape Aurel Mrruku wanted when he withdrew the hand-maintained table on 28/09. `Product2.Numero_Tranche__c` has existed since 22/09.

🔴 **Fabrizio Paganelli's new Plus article codes carrying tranche counts are still owed and still have no date.** Performance Plus UAT is **05/10**. ⚠ This serves [#188](open-items.md), **not** the edition mapping of [#96](open-items.md).

### 53.6 ✅ Two dated commitments, and one of them lands after go-live

The [01/10 Pre UAT](../notes/meetings/2026-10-01%20Pre%20UAT.md) (17:10 CEST, ~1h33m, Aurel Mrruku · Elena Spini · Anita Aga · Rexhina Hysi) drove a bundle end to end in the sandbox and produced:

- **Production over the weekend 03–04/10**, with records created in production from Monday 05/10. The PROD check was re-invited and moved to **05/10 10:00–11:00**.
- **A four-hour end-to-end check, whole team, Thursday 08/10 10:00–13:00.** ⚠ **Two days after go-live on 06/10.**
- Aurel Mrruku's field specification for Fabrizio Mastracci is now **due 02/10** — §52 recorded it as undated.

### 53.7 🔴 What the sandbox run exposed

- **Competenza ranges may not overlap between sibling editions.** A bundle product mapped to a 2027 campaign threw a live error; Aurel Mrruku ruled the overlap out and Rexhina Hysi remapped. Association is by the order date falling inside the edition's competenza range. ⚠ Aurel Mrruku's year-boundary objection was answered with _widening_ the ranges — which collides with the no-overlap rule and is enforced by nothing. ([#96](open-items.md))
- **A third asset silently failed to generate** on a clean test bundle. No cause established, no item raised in the room.
- **The negative-discount restriction was removed**, so any price can be entered. No compensating check was discussed.
- ⚠ **The asset transition to `Disponibile` was forced by hand** so the demonstration could continue. The tranche's own partially→fully paid move did work when its order lines were marked paid. ([#198](open-items.md))

### 53.8 🔴 Still unaddressed, and newly complicated

[#194](open-items.md) (the seven-page signed participation document) and [#195](open-items.md) (the mobile community implied by WhatsApp) went undiscussed for a **third consecutive day**, both gating. ⚠ And the Interna added a **filename-prefix contract**: the send picks the ticket off the asset by a filename beginning `biglietto`, on an asset that will also carry #194's document.

**Chronological tranche sequencing** is new in writing — an unpaid September tranche blocks November's tickets even if November is paid. ⚠ Attributed to Pienissimo with **no meeting or date cited**, and [#198](open-items.md) still has no tranche field with which to evaluate it.

### 53.9 ⚠ Delivery health, stated by both leads

Aurel Mrruku worked to 00:24, has _"quattro progetti in rilascio … e nessuno sta andando bene"_, says he must rebuild the participant component outright and answered _"Mai."_ when asked when it would be ready. Elena Spini intends to escalate that the project is _"fuori controllo"_. **Go-live is 06/10.** Recorded because it is the second consecutive night the record carries it from the technical lead directly.

**Register not amended. Version stays 1.6** — the 01/10 changes are ROMI-internal or awaiting the client's written confirmation, and [#184](open-items.md) is the mechanism that carries the change set at UAT close.

## 54. Update 2026-10-02 — the ERP vendor defined the payment states and the code counts only one of them, and the client rejected the logics it was asked to confirm

Nightly sweep, watermark **2026-10-01T22:00Z**. **One client UAT, two ROMI-internal sessions, four client mails** — the busiest day with the client in a week. Sources: Gmail, Drive, Slack (three conversations), Fathom, git, `force-app`. Build claims are repository arithmetic against `DevMain` **`6778b58`**.

### 54.1 🔴 Ri.Ba. payments are read as unpaid, and the whole availability chain stalls behind it

Mirko Merendi of Kreosoft stated the value domain of the Mexal scadenziario field `stato_pagamento` for the first time, in writing, at 15:11Z: exactly three values — empty, `P` and `E` — and **`E`, the issue of a Ri.Ba., is to be counted as paid, the same as `P`**. Aurel Mrruku had asked at 14:55Z because the live Scadenziario call returned `"E"`.

`MexalScadenzarioSearchService.cls:205` tests only `deadline.paymentStatus == 'P'`. The flag it sets runs the length of the project: `OrderItem.Mexal_Payment_Status__c` → `Tranche__c.Completamente_Pagata__c` → Asset `Disponibile` → Order `Incassato` → Opportunity Closed Won → the Performance Plus contract's `importo incassato`. So for any customer who settles by Ri.Ba. — an ordinary Italian collection method — **the tranche never goes `Pagata`, the tickets never become available, the order never reaches `Incassato`, and the contract under-reports what has been collected**, permanently, because nothing else ever sets the flag.

`Scadenziario / Scoperto Cliente (GET)` is on the agenda of the client integration UAT on **Wednesday 07/10**, and the production deploy is over the weekend **03–04/10**. Aurel Mrruku named the risk himself, hours before the answer arrived: _"if we start testing and the values are not defined, it's going to be a mess."_ 🟢 `Mexal_Payment_Status__c` already carries an `Invoiced` value that is defined and never written, so the fatturata-non-incassata case has somewhere to live and the fix is a value test. See #201.

### 54.2 🔴 The confirmation the project was waiting for arrived as a rejection

Fabrizio Paganelli and Sabatino Rinaldi replied at 14:19:31Z: _"Non ci torna il paragrafo Regole di Business Aggiuntive, sia il punto 1 che il punto 2"_, with a request for a separate call on Wednesday 7 October. Elena Spini identified the contested rules as the **multi-event aggregation per order**, and reported that they objected to the `Rinuncia` part as well.

🟢 Which document they meant is settled rather than guessed: the reply landed on the Business Blueprint thread, and the Blueprint — read in full — has no `Regole di Business Aggiuntive` paragraph. The objection belongs to the 01/10 logic document, answered on the wrong thread.

⚠ **These are the logics the 30/09 UAT confirmed with the same two people in the room.** 🔴 ROMI's answer is not to revisit them but to demonstrate them live at Monday's existing meeting instead of the Wednesday call the client asked for — _"I really want to make them change their mind"_ — and the client has not yet agreed to the substitution. #184 cannot carry a rejected text into the register, and the seven open points #200 records as cut from the client's copy have still never been put to them. See #203.

### 54.3 🔑 The Business Blueprint was delivered, and it carries signature lines

`Business_Blueprint_Pienissimo.docx` went to Pienissimo at 13:55:56Z, dated 02/10, ending with signature lines for **ROMI Srl and Pienissimo Srl**. It had been on the unreachable list since 24/09 and was read in full for the first time. It is a second signature-bearing document beside `REQUISITI.it.md`, and the repository does not hold it.

What it settles: Fase 2 is enumerated (GLS, Teachable, Pienissimo Pro, multi-edition automations, Info Point, credit notes); two profiles only; post-go-live support of one month per released feature and training of up to 20 hours; bundles at most two levels, one per order, and **permitted to contain a single product**, which already covers the request the client made the same day; the asset life cycle at **seven states**, independently confirming that `Inviato` is gone.

🔴 Six divergences travelled with it: the WooCommerce sync trigger reverts to COMPLETATO-only, a rule superseded on 27/08 by live verification against the delivered plugin; §7.1 and the deliverable list name **two different marketing subdomains**; `Rinuncia` is stated at **header** level one day after the logic document said per edition; `Firmato` appears in the acceptance flow but not in the Quote state table; the edition mapping is described as a manual **association**, the wording Aurel Mrruku had corrected 95 minutes earlier; and **Data Cloud** is named as the dedup engine while Fase 1 names only Sales and Marketing Cloud. It also states **no go-live date**.

### 54.4 ✅ The client drove WooCommerce orders through, and six things were agreed

At the 02/10 `UAT: WooCommerce + Bundle` Sabatino Rinaldi completed checkouts through the Salesforce-generated link and **four assets generated**, confirmed from the integration logs. A second, autonomous order failed first because the new `pienissimo lab` code was not in Salesforce; Aurel Mrruku mapped `ST054` live and the retry with `Pack 1009` landed.

Agreed: **every article code and bundle must be mapped in the edition mapping table** against the competenza range; `unità di misura` is added to bundle configuration; **the Anticipay call runs before the account and order go to Mexal** on the inbound path; a **mapping table converts WooCommerce payment codes to Mexal's** (#204); checkout billing data and the paying subject populate the Account, both addresses and the primary Contact; and sync failures **mail Amministrazione and raise dedicated flags**. **Partita IVA is the external key**, confirmed by both client leads.

Formal approval of the integration logics was made conditional on **Daniela's verification on Monday**. ⚠ The sources say only "Daniela"; Daniela Morgese is the only one in the records and the role fits, but no source states the surname.

### 54.5 🔴 Fabrizio Paganelli raised a gap and the room dropped it

A `ditta individuale` can hold a perfectly valid Italian VAT number, be absent from the registro delle imprese, and go unrecognised by Anticipay. No resolution, no owner, no action item. The Blueprint treats a negative outcome as `non applicabile` and does not block the order, so nothing breaks — but a sole trader is neither foreign nor invalid, and restaurant owners are the primary target. ⚠ Nobody has estimated the volume. See #202.

### 54.6 🔴 OI-199 did not move, and the window closed

The three send fields are exactly where they were: `Ready_for_Ticket_Dispatch__c` on `Asset`, `Ticket_Sent__c` and `Ticket_Sent_Date__c` on `Order`. No decision was recorded anywhere. **The field spec Fabrizio Mastracci was owed on 02/10 has not appeared**, the deploy weekend begins tomorrow, and the internal PROD check that exists to let him finish the Marketing flows is Monday 05/10.

🟢 One standing hypothesis is closed: `Campi Oggetti, Flussi e Utenti Salesforce - Pienissimo.xlsx`, carried by the last two traces as possibly holding the answer, was read in full and **does not** — its `Asset` block lists four fields and none is a send flag. 🔑 But the same workbook names `Data invio automatico biglietti` on `Campagna Figlia`: a send date has had a documented home on the edition since July, and the design that was built ignores it.

### 54.7 🔴 Three more gaps the Performance Plus rehearsal exposed

A five-tranche Plus quote was driven to signed order and contract at the 02/10 Pre-UAT. 🟢 The Contract matched the Blueprint clause by clause and the fiscal-residence table computed correctly live. What it exposed: **the tranche carries no value**, on every tranche and not only on Plus, and must follow order amendments (#205); **`unità di misura` is missing on every preventivo and at bundle level**, settled as `NR` and shipped the same evening; and **`Insoluto` has nowhere to stand** — no persisted invoice due date, no settled invoice record, and the contract reports built then removed on request (#206).

🔴 **The Plus products still have no real names or codes.** Aurel Mrruku, on asking the client: _"he said I can't give you those products. Put whatever you want."_ The Performance Plus UAT is Monday 05/10 and `Articoli Salesforce.xlsx` has not moved since 30/09.

### 54.8 ⬛ Correction: go-live is 21 October, not 6 October

The register has carried `go_live: 2026-10-21` since #124 — ROMI moved it in writing on 08/09 and Fabrizio Paganelli acknowledged on 09/09. **6 October is the date the UAT window closes.** The 01/10 recap and `AGENTS.md` both stated 6 October as go-live; both are corrected. Elena Spini's 02/10 status post independently states 21/10.

### 54.9 ⚠ Two merged branches short of the deploy, and a revised estimate

Anita Aga's `73fe1bc` (the sync-error mail, the `Mexal_Customer_Error_Notification` template and `Account.Creato_su_Mexal__c` — the flag Elena Spini asked for at the Pre-UAT) and `49b5401` (the vendita-da-palco logic, ~300 lines of `WoocommerceOrderService`) are on `origin/DevAnita02/10` and **not in `DevMain`**. A weekend deploy from `DevMain` ships neither, including the error mail agreed with the client that morning.

Elena Spini's status post revises the estimate to **25 days to finish**, states go-live 21/10 and Zoho decommission 31/10, and lists new dates: **12/10 everything in PROD**, **16/10 Marketing ticket UAT**, client autonomous testing from next week, and a phase-2 estimate to follow. Her own red flags: _"i requisiti continuano a cambiare"_ and _"sforiamo con i giorni a disposizione"_.

## 55. Update 2026-10-05 — the article registry arrived and contradicts the model agreed the same day, and the rule the client rejected was rebuilt before they were consulted

Nightly `requirements-check`, watermark **2026-10-02T22:00Z**, three days —
the production deploy weekend plus Monday. **Three sessions on 05/10, two of
them with the client**, four Pienissimo-side people in the room. Build claims
are repository arithmetic against `DevMain` **`d526189`**.

### The long-awaited file landed

`Articoli Salesforce.xlsx` was modified **05/10 at 09:24:17Z** — hours before
the UAT that needed it — and came off the unreachable list after four
consecutive nightly runs. Read in full. It holds real catalogue prices; **none
is recorded anywhere in this repository.**

It is the first authoritative statement of what the client's articles are:
**1,010 articles, 197 active.** Its own pivot gives the category table, and
three entries are new to the record — `C20` is specifically **Servizi
Google**, with a renewal twin **`C21`**, and there are two further consultancy
categories, **`C40` Manuale Operativo** and **`C41` Menù Engineering**. §50
recorded `C20` as "additional / spot services, incl. Google"; it is narrower
than that, and `C21` was not known at all.

Three findings change open items:

- **`NR_Tranche` is in the header and empty on every row.** The tranche count
  is the one thing #188 recorded Fabrizio Paganelli as owing, and the file that
  was supposed to carry it does not. Worse, it contradicts a ruling taken the
  same afternoon: the UAT agreed Performance Plus is _one article with a
  tranche-count field_, and the registry is built the other way — one article
  per tranche, the number written into the description as free text. Three
  incompatible statements of one model, and **#210** is the new item.
- **`E10` names two different events** — Golden Numbers and Pienissimo
  Intensive. A category code is the natural key for an article→edition rule and
  it is not unique, so #96's mapping cannot be built on the category alone.
  That mapping's real scope is also now measurable: **42 active event
  articles**, across nine categories, not 51.
- **Not one active `E99` blocco.** All 469 are cancelled, so #48 has nothing to
  map rather than a partial set — consistent with #98 re-creating the registry.

And one long-standing defect is closed. **`E08` is Happy Team, with three
active articles**, which confirms the correction §40 made to the "Happy Team
sells nothing" reading — and `Product2.Evento__c` now carries `Happy Team`.

### The Ri.Ba. fix is still one character away

`MexalScadenzarioSearchService.cls:205` still tests only `'P'`. Three days
after Mirko Merendi answered in writing, through a production deploy weekend,
fourteen commits and five merged PRs, **nothing touches the predicate**, and
no source in the window records a decision on it.

Meanwhile the 05/10 UAT assigned **Fabrizio Paganelli** to produce
_"tutti i possibili stati e codici presenti nello scadenziario di Mexal"_ —
the same list the vendor has already given, on a thread Fabrizio Paganelli is
himself on, which nobody in the room mentioned. And it has acquired a second
dependant: **#208**, the client's new request to split unsettled amounts into
`scaduto` and `a scadere`, which while `E` reads as unpaid would report every
Ri.Ba. payer as overdue.

### DocuSign: the free plan was the wrong account

The 05/10 journal recorded the production DocuSign account as a free plan
capped at three envelopes. The client UAT corrected it. There are **two**
accounts; the integration must use the Pienissimo user rather than
`amministrazione`, which is the free tenant; and Sabatino Rinaldi states a
signed contract for **2,500 envelopes a year**. Quotes 00000002 and 00000003
were sent and completed from production the same afternoon, live in the
session. ⚠ Still only his spoken word — no plan name or document has been
seen — and the morning had begun with the account unreachable, costing Aurel
Mrruku a clean end-to-end run after a night that ended at 04:00.

### The quote is not yet a commercial document

Testing a renewal, Fabrizio Paganelli found the unit list price, quantity,
unit of measure, line discount and net price **all absent** from the quote
screen and from the quote. The client requires them per line on every layout,
community page and document, plus the logo — **#207**. Aurel Mrruku accepted
it and explained the omission himself: the build had concentrated on process
logic rather than pagination.

The pattern matters more than the item. All of those fields are specified in
the client's own Campi Oggetti workbook, and so is the nightly Mexal anagrafica
refresh the same session decided to go and ask the vendor about — it is `F-2`,
written down since July (**#209**). With `Data invio automatico biglietti` on
02/10, that is **three documented client designs in four days that the build
overlooked**.

### The contested rule was rebuilt before the conversation

At the 17:15 Lead session Elena Spini previewed moving participant links from
per-order to per-edition, as a proposal for the client on 06/10. Commit
`4a6fe3f` landed at **17:39 CEST**: one Event Link per Order-Campaign pair,
391 lines of `EventInvitationService`, two new triggers.

The client's objection (#203) was correct on the merits. At 10:01 Aurel Mrruku
had conceded that `Event_Invitation__c.Campaign__c` was taking _"la prima
campagna che ha trovato"_ — undefined on a multi-edition order — and that a
many-to-many entity was needed: _"Posso fare, però non l'abbiamo pensata."_
So the change the client is to be consulted on tomorrow was in the repository
before the consultation, and the paragraph they rejected no longer describes
the build. ⚠ Internally the view is still that they have not understood it.

### Two things went right without being asked for

**Marco Montesi accepted the Business Blueprint in writing** at 13:20:02Z —
_"direi che torna tutto, giusto tre precisazioni"_ — the first written client
acceptance this project has had. His three points are questions, one of which
the Performance Plus UAT answered hours later in another room. **Nobody has
replied to him.**

And **Fabrizio Mastracci wrote the send specification himself**, the one Aurel
Mrruku has owed since 30/09 and which was due on 02/10. His query reads all
three flags off `Asset` — so #199 is discharged from the consumer's side — and
he added `Status = 'Assegnato'` of his own accord, closing problem #4 of the
logic document's own risk table. **Four of that table's ten problems are now
closed**, three of them by build rather than by decision.

⏸ The first marketing mail is nonetheless **stopped**, by Elena Spini at
18:28:50 CEST, pending the 06/10 client call on the link.

### Also

- The Lead object was reviewed field by field for the first time: `Settore`
  becomes `Tipologia di attività` with the **21-value list now delivered**
  (#115), deduplication runs on email and phone with **Partita IVA mandatory at
  conversion**, consents reduce to two flags, UTM parameters stay hidden.
- Matteo Distaso owes the hidden-field mapping for the two prioritised forms
  **by tomorrow morning** — the first dated step on #14 in nine weeks.
- Strategists will **share one user account** to save licences, and will fill
  the contract activation date; the `digital` field is hidden but kept. ⚠ The
  workbook's `Utenti` and `Profili` sheets are still empty headers (#186).
- Anita Aga's `73fe1bc`, `49b5401` and `eee1788` are now all in `DevMain`.
- ⚠ **07/10 double-books the client**: the WooCommerce and Mexal UAT runs
  10:00–13:00 and the Kreosoft call 12:15–13:00.

**Register not amended; stays v1.6.** The day's client agreements are
operational and layout rulings, and the one item of real client input — Marco
Montesi's acceptance — covers the Blueprint, not `REQUISITI.it.md`. #184
remains the mechanism.

## 56. Update 2026-10-06 — the rule the client rejected was adopted in the direction it had already been rebuilt, and three gating items closed in code

Nightly `requirements-check`, watermark **2026-10-05T22:00Z**, one day. **One
client session**, six rulings. Build claims are repository arithmetic against
`DevMain` **`59d4264`**.

### The contested paragraph is settled, and settled the client's way

[The 06/10 session](../notes/meetings/2026-10-06%20Form%20Link%20per%20partecipanti.md)
ran 10:02 CEST for about an hour and a half — Fabrizio Paganelli, Sabatino
Rinaldi, Elisa Migliano and **Rebecca Marmo** (present in the notes though not
on the invitation), with Elena Spini and Aurel Mrruku. It is the consultation
the link change was deferred to the previous evening, and the first session to
take up the paragraph the client rejected on 02/10.

The room **adopted one nomination link per edizione, not per order**, and
settled the `Rinuncia` rule per edition: the button is visible until the first
participant is confirmed for that edition, then hidden and permanently
disabled, with later renunciations handled offline through the Tutor aziendale
or Assistenza. **Both contested points of row 203 are closed.** The corrected
document went back out at 12:47:00Z with `per Ordine` struck through.

So the rebuild that landed at 17:39 the evening before the consultation is
**not sunk work**. That vindicates the direction, not the sequence: the outcome
was decided by the client agreeing the next morning, and had they asked for
something else the 391 lines would have been wasted.

### Three gating items closed in code on one day

- **Row 201 is fixed on both paths.** `MexalScadenzarioSearchService` now tests
  `'P' || 'E'`. The fix is Anita Aga's `b74c8c4`, committed **05/10 at 18:46 on
  an unmerged branch** — which is why four consecutive nights read it as
  unchanged on `DevMain` and were right to. It merged today through **PR #81**.
  The new nightly rate records set `Pagata__c` from `P` or `E` as well.
- **Rows 206 and 208 are built.** `731c7ac` adds **`Fattura__c`** with
  `Insoluto__c` and **`Scadenza_Fattura__c`** with a persisted `Data_Scadenza__c`
  per rate, `Stato_Scadenza__c` = `Pagata` / `Scaduta` / `A scadere`,
  `Giorni_Ritardo__c` and two list views. Both formulas cite their own item
  number in the metadata. 🔴 **Row 206's reports are still absent** — fields are
  not the Blueprint's reporting promise.
- **Nothing is in production.** The classes went to Pienissimo UAT with the job
  unscheduled; Prod has no Mexal integration configuration rows and no Mexal
  job. No Ri.Ba.-settled invoice has been checked end to end, and
  `Scadenziario (GET)` is on the **07/10** client agenda.

### Row 209 got its design a day before the call it was deferred to

Mexal-managed registry fields are **locked in the Salesforce UI**, corrections
are made **in Mexal**, and a **nightly sync runs through a dedicated user that
bypasses the lock**; commercial fields stay editable. So Mexal wins on conflict
and the overwrite question falls away. That is `F-2` of the client's own
workbook, agreed three months after it was written down. 🔴 Nothing is built —
no lock, no job, no user — and the exception-queue owner is still unassigned.

### Two long-owed deliveries arrived, and one cannot be read

- **All four Lead picklists** — categoria, sottocategoria, origine lead,
  tipologia attività — were mailed by Elisa Migliano at 06:54:07Z, twice, to
  different recipient sets. 🔴 The workbook exists **only as a mail
  attachment**: it is not in Drive and this sweep has no tool that downloads
  one, so the values are unread and the 21-value list is unreconciled.
- **Row 14 moved for the first time in nine weeks.** Matteo Distaso delivered
  the hidden-field mapping on the morning it was due and documented **two
  different UTM capture mechanisms** — the two prioritised forms read the UTMs
  from the address, store them in a cookie and re-append them to the iframe
  URL, rather than using hidden inputs. 🔴 **The `pienissimolive.it` form "non
  risulta raggiungibile"**: one of the two, unreachable, no cause and no owner.
  🔑 The forms must now require **Partita IVA**, so the Anticipay check can run
  before Mexal.

### The marketing funnel is written out for the first time

**11 email plus 11 WhatsApp**, variable waits of 2 to 8 days taken from the
event setting, with the exit check repeated at every step. Entry is unchanged
from 05/10. 🔴 Two questions put to Rebecca Marmo are unanswered: whether
WhatsApp goes in parallel or only as a backup, and which event date stops the
sending.

🔴 **One nomination of five ends the funnel.** The session dropped follow-up
flows for partial nominations for go-live — Sabatino Rinaldi proposed dynamic
follow-ups and was declined on time grounds. Elena Spini read the exit rule,
accepted it, rejected it on the merits thirty-seven seconds later and accepted
it anyway: _"per me è no sense e rischiano di aver i biglietti nominati a metà
ma se va bene a loro."_ The deferral is marked `temporaneamente` and **no Fase 2
row carries it forward.**

### Go-live was used to refuse everything structural

Stated in the room as **two weeks away**, and given as the reason to defer
cambio nominativo, dynamic follow-ups, per-ticket renunciation and the
notification mail on a full renunciation — all to Fase 2.

### What did not move

🔴 **Row 200, on a second version.** The document was amended and re-sent asking
again for written confirmation, and the **seven `Open point da confermare con il
cliente` are still absent**. Two blanks went out with it: the Marketing Cloud
query condition is empty, and it still prints _"Oggetto per il Flag: Asset ? da
confermare con Aurel"_ — a question answered and deployed on 05/10. No reply at
this watermark.

🔴 **New row 211** — Mexal refuses the `N` the client supplied for `Codice
Fatturazione Elettronica`; Aurel Mrruku reads the admitted values as `P` or `S`,
explicitly hedged, and has asked Kreosoft. On the order-send path, due at the
07/10 Mexal call.

🟡 **Row 207 partly landed** via PR #82 — the line discount now has a field, and
the quote PDF, quote screen, acceptance community page and a new quote-line
record page were all reworked. ⚠ Unit of measure and the logo are untouched, and
the other three fields were not verified on the seven surfaces.

## 57. Update 2026-10-07 — the order path ran end to end for the first time, and a ruling the same day made the payment code wrong as committed

Nightly `requirements-check`, watermark **2026-10-06T22:00Z**, one day. **Two
sessions, both with the client** — a 2h18m WooCommerce/Mexal UAT and the 48m
Kreosoft call, with the ERP vendor in the room. Build claims are repository
arithmetic against `DevMain` **`391b401`**.

### The whole chain completed, and a real collection drove it

[The WooCommerce UAT](../notes/meetings/2026-10-07%20UAT%20Integrazione%20WooCommerce%20e%20Mexal.md)
ran from 10:00 CEST for about two and a quarter hours — Fabrizio Paganelli,
Sabatino Rinaldi and Elisa Migliano, with Elena Spini and Aurel Mrruku. For the
first time the standard cycle completed in one sitting: offer created, quote
sent, signed through DocuSign, customer and order synchronised to Mexal,
invoices and scadenzari retrieved by the scheduled jobs, order lines and payment
links updated, opportunity set to closed-won.

The part that matters most is the last leg. Aurel Mrruku showed the structure
linking invoices to customers, orders and scadenzari — keyed on the year, the
document type and the progressive line identifier, tracking residual amount,
payment state and days late. Fabrizio Paganelli then registered a **real
collection in Mexal**, and after the sync ran the order's state on Salesforce
moved to **paid on its own**, updating the history and the individual order
lines. That is the first verification of the rows 206 and 208 build against live
ERP data, four days after the objects were created, and Fabrizio Paganelli gave
a favourable opinion on the integrated structure.

### And the same day's ruling made the payment code wrong

An hour later, [the Kreosoft call](../notes/meetings/2026-10-07%20Temi%20Integrazione%20Mexal.md)
agreed as `Concordato` that a scadenzario rate in state `E` counts as paid
**only if its due date is in the past**, and is otherwise _"da pagare"_.
Fabrizio Paganelli's reason was concrete: generating the bank flow on the
twentieth of the month moves a rate to `E` — _emesso/presentato_ — **without the
money arriving** — and he said plainly he feared tickets being released on
Salesforce before payment. Mirko Merendi confirmed Mexal treats such a rate as
theoretically paid on days of exposure.

The committed code does not test the date, on either path:

- `MexalScadenzarioSearchService.cls:205-207` sets
  `paid = paymentStatus == 'P' || paymentStatus == 'E'`, with no reference to the
  `dueDate` parsed a dozen lines above it from `dt_sca_pg`.
- `Scadenza_Fattura__c.Pagata__c` is
  `OR(ISPICKVAL(Stato_Pagamento_Mexal__c, "P"), ISPICKVAL(Stato_Pagamento_Mexal__c, "E"))`.

And because `Stato_Scadenza__c` evaluates `IF(Pagata__c, "Pagata", …)` first, an
`E` rate that is not yet due resolves to **`Pagata`**, so the `Scaduta` /
`A scadere` arithmetic that row 208 delivered — and row 206's `Insoluto__c`
concept — never runs for a Ri.Ba. at all. **New row 212, gating.**

This is a qualification, not a reversal. Row 201's defect — only `P` counted, so
every Ri.Ba. read as unpaid — was real and is fixed. Kreosoft's 02/10 answer was
simply unqualified, and the client qualified it five days later. Row 201 stays
resolved and row 212 carries the new defect, with both dates cited. ⚠ One caveat
on the source: the Gemini _next steps_ line drops the `E` qualifier and would
mark an unpaid past-due rate as paid. The `Concordato` wording governs.

### Four failures stopped an order reaching Mexal

Each is now its own row, and three have a named fix:

- **Row 213 — lines arrive suspended.** Order lines land in state `S` (sospeso)
  rather than `E`, and a suspended order will not convert to an invoice.
  Fabrizio Paganelli corrected two test orders by hand. Mirko Merendi named the
  parameter — `Tipo_B_Stato_Bigga`, ⚠ transcribed from speech — and committed to
  a customisation covering line state, causale, contropartita, goods type and
  IVA rate together.
- **Row 214 — the agent code is mandatory.** About 80% of WooCommerce orders
  inherit an agent from the customer registry; the rest have **no default and no
  queue**, and the assignment falls to the commercial office. Aurel Mrruku found
  the agent user he tried was inactive. Elisa Migliano must ask Marco Montesi
  which code to use. ⚠ The failure is only visible in `Integration_Log__c`, and
  Aurel Mrruku asked for it on the order screen.
- **Row 217 — the article codes.** A bundle code the shop sells does not exist in
  Mexal. Fabrizio Paganelli wants direction's approval to revise roughly 20–30
  codes and then clean the Mexal database. ⚠ No date, against a confirmation due
  on the 13th. **It is not a decision on row 210** — the tranche-count
  contradiction went unraised for a third day.
- **The document `causale`** came through unvalued, which matters for San Marino
  electronic invoicing. Fabrizio Paganelli owes Aurel Mrruku the correct code.

### Two findings about the data, not the code

**Row 215 — Anticipay does not cover San Marino.** Aurel Mrruku established it
resolves Italian addresses only, which led the room to prefer the Italy state for
compatible addresses. Foreign customers bypass it, going straight from Salesforce
to Mexal, and must carry a partita IVA. The pull is in the opposite direction an
hour later: Fabrizio Paganelli's routine correction is to fix country,
electronic-invoicing type and fiscal residence **in Mexal** when Italy was
entered by mistake. ⚠ Anita Aga's unmerged `577fc5c` adds
`accountRecord.BillingCountry = 'IT'` unconditionally — consistent with
Italy-only, and recorded as a fact of the diff rather than a defect, because
whether it is meant to apply to genuinely San Marino accounts was not
established.

**Row 216 — the shop flushed its backlog.** Enabling the send to Salesforce by
hand forwarded **every order never sent**, so past orders for real named
customers arrived in Salesforce mid-test. Sabatino Rinaldi will fix it in the
plugin. 🟢 This answers the question Aurel Mrruku put to him at 10:34:40Z the
previous day and never got a mail reply to: they were **not** client tests. ⚠ It
also makes the agreed deletion of ten days of test accounts riskier than a
prefix filter, since real orders are mixed into that set.

### The release calendar is finally explicit

| Date                        | What                                                                                 |
| --------------------------- | ------------------------------------------------------------------------------------ |
| **12 October**, 16:00–18:00 | e2e session on the untested paths — bundle, recall tutor, performance plus, renewals |
| **13 October**              | confirmation for the production release, later changes still possible                |
| **16 October**              | marketing's ticket tests **in production**                                           |
| **21 October**              | go-live, Fase 1                                                                      |

⚠ **The Gemini notes date every one of these in August.** The months are a
transcription error: the go-live of record is 21 October, and Elena Spini's own
calendar invitation of the same day places the e2e session at Mon 12 Oct 2026
16:00–18:00, matching the notes' own "dalle 16:00 alle 18:00".

Against that calendar, **new row 218, gating**: Fabrizio Paganelli told the room
that **direction — Daniela Morgese — has still not read the Business
Blueprint**, and doubted the timeline on exactly that ground. The Blueprint is
the only project document a client representative has accepted in writing, and
it was delivered on 2 October. Sabatino Rinaldi undertook to forward it to her
before the meeting ended. An objection raised after the 13th lands between the
production confirmation and marketing testing in production.

### What was agreed, and what was deferred

Five `Concordato` rulings came out of the WooCommerce session: the payment-method
codes (card and PayPal → Mexal `2`, transfer → `12`), the agent frozen at order
creation, books funnelled onto the single shop, **UAT credentials to Fabrizio
Paganelli and Elisa Migliano only** with commercial staff excluded, and the 13
October confirmation. The vendor call added four more: the date-qualified payment
state, the IVA rate taken from the article registry, the cost/revenue field left
as it is, and the registry field lock.

That lock is **row 209 with vendor assent**, the day after the design was agreed
internally, and it names four fields for the first time — billing address,
partita IVA, fiscal residence, agents. The field list now has two owners,
Fabrizio Paganelli and Elena Spini. ⚠ The Gemini summary compresses the sync
into _"l'anagrafica cliente debba originare da Salesforce"_, which reads as a
reversal of the 06/10 design; the transcript shows it is not — corrections are
made in Mexal and return nightly, exactly as recorded. ⚠ Aurel Mrruku named the
remaining hole himself: an address changed in Salesforce is still pushed up on
the next order send, and the lock is what closes that. 🔴 Nothing is built.

**New row 219** carries what was deferred: the default payment method for
bundles is `Da approfondire` pending proposals from Aurel Mrruku and Elisa
Migliano, the mapping table is unwritten, and Palco has no default agent or
method.

### Row 211 moved without closing

The call row 211 was due at took place. `N` is confirmed rejected — Aurel Mrruku
tried it and Mexal refused it — and he has switched the value to `P`. But
Fabrizio Paganelli, reading a live customer record, reports _"fattura elettronica
B2B S non gestita"_ and says he had told Aurel Mrruku **`M`**; Mirko Merendi's
only word on the exchange is _"Giusto"_. Four values appear in one conversation
and **no transcoding table was produced**, so `P` is in use on the strength of
one failed attempt rather than a vendor statement. Mirko Merendi owes the
country-code / fiscal-residence answer.

### Marco Montesi was answered at last, and one question bounced back

Elena Spini replied on the Blueprint thread at 14:57:40Z, two days after his
message — the sweep's standing "nobody has replied to Marco Montesi" is
discharged. Mass Opportunity creation for Recall Tutor was declined for now,
_"si potrebbe pensare di includere questo nuovo requisito in una fase
successiva"_ — ⚠ **a Fase 2 candidate created in mail, with no Fase 2 row**, the
same pattern as row 196. The Perso/Errato picklist values are admin-editable by
Fabrizio Paganelli and Elisa Migliano.

🔴 **Question 3 was bounced back** — _"Non ho capito cosa intendi"_ — though the
record already held the answer from 05/10, that email templates are editable
directly in production. It matters more now than it did then, because the flows
he was asking about are the 11 email + 11 WhatsApp funnel written out on 06/10,
whose governance is not written anywhere.

### Of record, and a credential to rotate

The **QR check-in contract was delivered by mail** (Rexhina Hysi, 12:35:28Z): the
QR payload is **the Asset id, not the `CampaignMember.Id`** the merged note still
describes, `CAMPAIGN_MEMBER_NOT_FOUND` is gone, repeated scans are accepted
without replacing the original timestamp, and a dedicated integration user's
required access is enumerated. ⚠ **The mail carries a live signed JWT assertion
and the integration username.** Neither is reproduced in the records; that the
credential was circulated by mail on 07/10 is recorded so it can be rotated and
moved into configuration. The matching `b08c9a8` is **not in `DevMain`**.

Also of record: **San Marino electronic invoicing is optional until year end and
mandatory from the new year** (Mirko Merendi); commission categories are not
native on the Mexal order and sit on the customer registry; and showcase events
(Tour, Food) admit participants with unknown registry data or fictitious partite
IVA, raised and not resolved.

### What did not move

Row 200's seven open points, row 194, row 202, row 204, row 205 and row 210 — on
which, a third night, nothing was found in any source. The org was not opened, so
`STATUS.md` and the Notion mirror stay stale, and every build claim here is
repository arithmetic. No Apex test was written, proposed or scaffolded.

**Register not amended; stays v1.6.** The day's rulings are integration and
operational rulings — which ERP code a payment method maps to, when a line state
is set, when a rate counts as paid. The date-qualified payment rule is the one
with contractual reach, because it governs when a ticket becomes available, and
it is a **candidate for v1.6** alongside the per-edizione link scope and the
others. ⚠ The carrier is still blocked: the amended logic document's written
confirmation has been requested and not received, and #184 cannot use an
unconfirmed text.

## 58. Update 2026-10-08 — the Business Blueprint went to signature, and the client reopened two of its precisazioni the same hour

Swept from watermark **2026-10-07T22:00Z**, one day. **No client session** — one
ROMI-internal working session of about two hours — and **22 commits**, the
heaviest build day of the project. Every build claim below is repository
arithmetic against `DevMain` **`8879f08`**; the org was not opened.

### The Blueprint cleared, and did not clear

🟢 **[#218](open-items.md) is resolved.** Elena Spini, in the marketing group DM
at 17:26:28 CEST: _"BBP confermato, lo stanno mandando in firma"_ — the first
project document to reach a signature process, with
`Business_Blueprint_Pienissimo.docx` modified the same afternoon at 15:50:44Z.
Sabatino Rinaldi's forwarding commitment of 07/10 was met.

⚠ The confirmation is **second-hand**, reported in an internal chat, and nothing
establishes that Daniela Morgese read the document rather than the approval
simply clearing. ⚠ Elena Spini's own next line is the finding's afterlife:
_"a 10 gg del go-live ma va bene"_. Confirmed ten days before go-live is what
Fabrizio Paganelli's objection was about, so the timeline risk is realised
rather than retired.

🔴 **Twenty-nine minutes earlier, Marco Montesi reopened two of his three
precisazioni** in the same thread.

**#222, gating — the commercial notification flows.** Answering the question
Elena Spini bounced back on 07/10, he enumerated the automated mail and WhatsApp
sends Zoho runs **today** on the commercial funnel: a welcome plus a tutor
taking the request in hand **within 48 hours** on a form Opportunity; a
no-answer message carrying the tutor's own contact details; a message when an
Opportunity goes to `Perso` with reason `NON RISPONDE`; and messages to **both
customer and tutor** across the **5 days** of quote validity and at expiry. ⚠ He
qualified the list himself as possibly incomplete and deferred to Elisa
Migliano. None of it is in the Blueprint, the register or the build, 13 days
before go-live, and it is **not** the marketing ticket funnel — the 11+11
sequence fires on event participation, these fire on opportunity and quote
lifecycle events. 🔴 **His original question — whether these are editable
without going through support — is unanswered a third day**, though the record
held the answer for templates from 05/10.

**#224 — mass Opportunity creation is contested.** Elena Spini had declined it
to _"una fase successiva"_; he escalated to Sabatino Rinaldi, _"visto che ne
abbiamo fatte alcune di recente"_. That is a statement of current practice, not
a wish: deferring it removes a working process at go-live. The Fase 2 candidate
the 07/10 sweep flagged as having no Fase 2 row is **not accepted**.

### The gating payment defect did not move, a second night

🔴 **[#212](open-items.md) is unchanged at `8879f08`.** Both predicates still
test `P || E` with no date condition — `MexalScadenzarioSearchService` and
`Scadenza_Fattura__c.Pagata__c` — and `dt_sca_pg` is still parsed into
`deadline.dueDate` a dozen lines above the predicate that ignores it. ⚠ Aurel
Mrruku was in these files today, and the internal session worked through _"la
logica complessa legata alla data di scadenza e allo stato di pagamento"_ for
the flows **without qualifying the paid test by due date**. Five days to the
13/10 production confirmation, and this rule decides when a ticket unlocks.

### What the internal session produced

The 08/10 session (10:00 CEST, ~2h — Elena Spini · Aurel Mrruku · Rexhina Hysi ·
Anita Aga) carried **six `Concordato`**: form fields map at **Opportunity
level** in a colour-marked marketing section; **Italy is the Anticipay default**;
about twenty products are used for campaign tests; the UAT user gets every
permission; **the IVA rate code travels from the article to the order and quote
line**; and **any change to a quote field must regenerate the PDF**.

🟢🔑 **It found the root cause of the failed order send — #223.** The integration
classes ran `with sharing`, so the executing user had no visibility on the
order-send class. Two sandbox exception mails carry it, at 09:33:59Z and
09:44:48Z, both ending in `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at
`OrderMexalIntegrationService.markOrdersQueued` line 376. ⚠ Elena Spini had read
the same failure as DocuSign missing from order creation. Aurel Mrruku fixed it
in four commits across **roughly forty classes** — 🔴 a broad sharing-model
change made in one morning with no test run, five days before the Prod deploy,
widening what the community controllers can reach.

### Three records closed in code

🟢 **#214's invisible error is built**, exactly as the session agreed: Anita
Aga's `12959b7` adds `Order.Mexal_Integration_Error__c`, places it on the order
page and highlights it through a `uiFormatSpecificationSet` — the agreed
background colour rather than elaborate formatting. 🔴 The gating half of #214
stands: **which agent code to use for an agentless WooCommerce order** is still
unanswered, and Marco Montesi wrote twice today without it appearing.

🟢 **#119 is resolved.** `ff3e4d4` replaces the hardcoded developer address with
a new `Integration_Notification_Config__c` custom setting, read through a
validating, de-duplicating service, and converts the Mexal notification service
the same way. That is also the **dedicated notification mailbox** owed to Aurel
Mrruku on 07/10. ⚠ An unconfigured org now sends **nothing at all** — both
services return early after a `System.debug` — and a custom setting's record is
data, not metadata, so it must be set by hand in UAT and in Prod.

🟡 **#215 moved both ways.** Italy as the Anticipay default is now `Concordato`,
and Anita Aga's `577fc5c` hardcoding `BillingCountry = 'IT'` merged into
`DevMain`, so the hardcode implements a ruling. 🔴 But the ruling was taken with
no client present, and #209's nightly return flow is still not built.

### Two new defects, and an inventory named at last

🔴 **#220** — Aurel Mrruku reported an empty tranche could be saved. ⚠ Both LWCs
already disabled Save for that case before today's commit, so the path he
exercised is unidentified and no server-side rule enforces it; Anita Aga's
`1468961` added the missing explanation plus duplicate- and past-due-date blocks.

🔴 **#221** — the `Concordato` that any quote-field change must regenerate the
PDF is **not built**. Rexhina Hysi's `090d9e2` is titled _"refresh on pdf
generation"_ and fixes the page reload after a manual generation instead.

🟢 **[#14](open-items.md) has its inventory named after fifteen weeks.** The
"100+ form Excel" is `Mappatura_Zoho_Forms_Pienissimo.xlsx`, modified 08:05:35Z:
**106 active forms, 1,588 fields**, extracted 16/07 from the Zoho account
`segreteria5`, with the destination-CRM columns **ROMI's to fill**. 🔴 Still no
date for Pienissimo's review, and which of the 1,588 fields are in scope is
unstated.

🟡 **#207 was reviewed internally** — unit of measure included, the gap the
06/10 entry recorded — but not with the client; that is the 12/10 e2e session,
and the logo went unmentioned.

### Of record

⚠ **The QR credential left ROMI.** Rexhina Hysi re-sent the live JWT assertion
and the integration username to Elena Spini at 15:55:45Z, and **Elena Spini
forwarded it to a mailbox on the client's own domain at 16:31:15Z**, cc a shared
administration mailbox. Recorded, never copied — and the rotation asked for on
07/10 has not happened, so the credential is now outside ROMI's control.
⚠ A UAT password was posted in the dev group at 09:26:56 CEST; ⚠ Proton Mail is
being adopted for credential sharing.

Also: **Elena Spini owes a post-launch support estimate**, weekly or monthly,
because both she and Aurel Mrruku expect clients not to read the documentation;
the **community quote-acceptance test still fails** with _"Non è stato possibile
completare la richiesta"_ and the cause was not settled in the session; Aurel
Mrruku states **95% of the core flows are complete**; **80% of recipients open
the mail on mobile**, so the acceptance page needs mobile work with no owner and
no date; and the old un-updated Mexal products still need a clean-up and
re-mapping.

**The register is not amended; it stays v1.6.** The day's rulings are internal
and operational — where a field sits, which country Anticipay defaults to, when
a PDF regenerates. The one item with contractual reach is **#222**, because the
48-hour and 5-day commitments are promises to a customer; it joins the v1.6
candidates rather than forcing an amendment, since the carrier remains blocked on
the amended logic document's unreceived written confirmation (#184).

**Item ids OI-189–OI-193 remain reserved. The next free id is 225.**

## 59. Update 2026-10-09 — the client came back to the table, the status channel broke a week of silence, and a customer-facing send is failing in an org nobody has identified

Swept from watermark **2026-10-08T22:00Z**, one day. **One client session** — a
31-minute call with Fabrizio Paganelli — **13 commits**, and the first
`#tproj-pienissimo` status post in seven days. Every build claim below is
repository arithmetic against `DevMain` **`edc063b`**; the org was not opened.

### A ruling taken with the client, and built the same afternoon

🟢 **[#96](open-items.md)'s population rule is settled and delivered.** At
[the 09/10 call](../notes/meetings/2026-10-09%20Accesso%20e%20Tema%20Prodotti.md)
Fabrizio Paganelli proposed populating the edition mapping **by categoria
merceologica instead of by article code**, because the category groups every
article code belonging to one event: _"anziché scrivere 1 2 3 4 5 6 righe… faccio
solo una riga con la categoria merciologica 02."_ Aurel Mrruku accepted it, stated
the consequence he wanted confirmed — every article sharing that category,
**active or not**, is attached automatically — and got _"Va bene così."_ Six rows
a year instead of about fifty.

`c5e4a1e` (19:09 CEST, PR #92) builds it: `MappaturaEdizioneProductSearch`,
`MappaturaEdizioneTriggerHandler`, the `mappaturaEdizioneNew` LWCs and a New-button
override. 🔑 **This is one of the few rulings on this project agreed with the
client present and implemented the same day** — and a corrective to §58's closing
observation that none of the previous day's six `Concordato` had a client in the
room.

🔴 **The `E10` collision still applies**: mapping any `E10` product also maps the
Golden Numbers articles to that edition.

### The workaround that needs a decision nobody has taken

🆕 **[#226](open-items.md).** Fabrizio Paganelli cannot touch `flag annullato` —
the field the article sync should read — because Zoho still depends on it:
_"sennò viene fuori casino con Zoo."_ He set Mexal's **gruppo merceologico** to
`S` on the articles that should be active instead, _"un escamotage solo in questo
momento"_, leaving **just over 30 active codes** for the tests, and confirmed it
by mail at 10:41:49Z as _"in sostituzione provvisoria del flag annullato"_.
`c147aa0` (16:56 CEST, PR #91) makes `cod_grp_merc` drive `Product2.IsActive`.

🔴 **The warning Aurel Mrruku attached is the finding**, in his words:
_"nel momento in cui decidiamo di non usare più il gruppo merciologico, ma il Fleg
annullato, io devo fare un cambiamento a codici in produzione, sappialo"_ — and
_"se dopo 2-3 mesi decidete di non usare più questo flag e io non sono più su sul
progetto, lì è un casino. Quindi decidiamo un momento anche con la parte di
business."_ The answer was _"ce lo ricordiamo"_: **a shared memory, not a
decision, an owner or a date.** The business conversation he asked for has not
happened; the natural deadline is the **Zoho dismissal on 31/10**.

⚠ **Both keys moved by hand in the client's live ERP on the day the code reading
them was written.** In the same call Fabrizio Paganelli found the article
**categories** on Mexal wrong — the same code used for consulenze and for
Pienissimo Intensive, _"su Maxal adesso ce l'ho un attimo invertito"_ — and
hand-corrected them. Those categories are the key the new category-wide mapping
keys on. Neither the flag nor the categories has been re-verified from Salesforce.

### The invoice cannot show a discount, and the client raised it

🔴 **[#145](open-items.md)'s open check is answered in the negative.** Fabrizio
Paganelli restated his commercial requirement — _"quando escono le fatture io ho
bisogno che ci sia prezzo di listino, lo sconto e il netto evidenziato nelle
fatture"_ — and Aurel Mrruku answered that the Mexal order tracciato carries no
such fields: _"noi abbiamo solo un prezzo nel tracciato, non ci sono i campi per
prezzo di listino… sui campi che ha fornito Mirko."_ Inspecting a live test order
together, they confirmed the single value Salesforce sends **is the net price**.

Of the five values required on 18/09 — quantity, list price, total value,
discount, net — Mexal receives the net amount and **not the list price or the
discount**. The quote PDF still derives all five; the invoice, which is the
document the customer receives, cannot.

⚠ **This was known once and parked.** Mirko Merendi had named **another Mexal
interface** that accepts the breakdown and **advised against it over rounding
errors** — in direct conflict with the 18/09 preference for fixed prices, which
was itself adopted because of rounding. Two possibilities were left open rather
than answered: that Mexal derives the breakdown itself from the article listino,
and that the field exists and was missed. **Action, with a date at last:** a call
with Mirko Merendi **next week**, slipped from Friday because he does not work
Friday afternoons. ⚠ Not booked.

### A customer-facing ticket send is failing, in an org that is not identified

🆕🔴 **[#225](open-items.md).** A flow error mail at **05:53:21Z**, unread at this
watermark, reports `Automazione: Invio Biglietto assegnato Flow` failing at
`Aggiorna_Asset_Ticket_Sent`. The interview trace carries **three distinct
defects**: `Get Ticket PDF` returned _"Impossibile trovare i record"_ and the
following decision still reported **`Esito eseguito: Si_PDF`**, so the no-records
branch is unreachable; the email element reports **`Invio Biglietto inviato/a a
null`**, with click and open tracking on; and the asset write-back **failed**,
leaving the re-send guard of [#199](open-items.md) unwritten. `$Record` is
reported null at interview start.

🔴 **`force-app/main/default/flows/` is empty** — this project keeps **no flow
metadata under source control at all**. The flow exists only in the org, cannot
be reviewed in a diff, and will not travel with a metadata deploy. ⚠ That also
qualifies **[#197](open-items.md)**, which lists the whole Salesforce-to-Marketing
Cloud send contract as unbuilt: it was written from `force-app`, and on two of its
five rows the org is ahead of the repository — and failing. **The contract's build
state is now unknown rather than "none".**

⚠ **Which org is not established, and it matters.** The mail names
`Pienissimo srl (00Dbl000005BSMH)`, links to the **base My Domain host without the
`--partial` suffix**, and its subject is **not** prefixed `Sandbox:` as the 08/10
Apex exception mails were. That org id appears nowhere in the project records and
the partial sandbox is `00DMA000004nMMr`, so this is not the sandbox and
production is the natural reading — **but no record establishes the production org
id, so no claim is made.** A mail of the same shape and org id arrived 08/10 at
06:45:34Z for a different flow and was logged without identifying the org either.
**If it is Prod, a customer-facing send is broken there twelve days from go-live**,
and the **16/10 Marketing UAT** is the session that exists to test it.

### Two forms are commissioned, and their fields are not in production

🔑 **[#14](open-items.md) has its first scoped work in fifteen weeks.** Fabrizio
Mastracci, marketing DM 11:51:54 CEST: _"Mi hanno commissionato due form…
(camerierivenditori.com e pienissimo.live/). tutti i campi che vedi in questi form
mi servono sui lead poiche atterreranno li"_, plus hidden `utm_campaign`,
`utm_content`, `utm_medium`, `utm_source`, `utm_term`, **`Interessato a`,
`Categoria`, `Sottocategoria`, `Origine Lead`**. Elena Spini's status post
specifies them as **Web-to-Lead in HTML with `Partita IVA` mandatory, hidden UTMs
and a verification pop-up**.

🔴 **The fields are not in Prod.** Aurel Mrruku: _"questo requisitoo ci è arrivato
ieri anche a noi, non ci sono in prod sti campi, li stiamo creando in uat"_, and
the status post's next step — _"Creazione in PROD dei campi Lead necessari ai form
di Fabrizio M."_ — has **no owner and no date**.

🔑 **Four of the hidden fields are [#115](open-items.md)'s picklists**, still
reachable only as a mail attachment after four sweeps. **A Web-to-Lead post cannot
write a picklist value the org does not have**, so the unreachable workbook now
blocks a committed deliverable rather than a future one.

🔴 **The schedule is unsettled in the same thread.** He asked _"i form sono post
live giusto?"_; Elena Spini hoped to show them at the UAT but ruled _"priorità al
giro dei flussi"_ and asked for an internal dry run Tuesday or Wednesday. His
answer: _"Non appena matteo mi da il numero per whatsapp"_, then **_"Inizio
prossima settimana"_** — gated on **Matteo Distaso supplying a WhatsApp number**,
a dependency that appears in no other record. ⚠ `pienissimo.live` is the form
reported _"non risulta raggiungibile"_ on three prior runs and is now a
commissioned build; ⚠ `camerierivenditori.com` is a **new domain** here, with no
stated owner and no sender authentication.

### The gating payment defect did not move, a third night

🔴 **[#212](open-items.md) is unchanged at `edc063b`.**
`MexalScadenzarioSearchService.cls:205-207` and `Scadenza_Fattura__c.Pagata__c`
are byte-for-byte as they were, both testing `P || E` with **no date condition**,
and `dt_sca_pg` is still parsed into `deadline.dueDate` **ten lines above the test
that ignores it**. The field's own `description` still documents the unqualified
rule as intended behaviour. ⚠ Aurel Mrruku was in the Mexal classes again today
and neither commit touched the predicate. **Nothing in any source tonight
mentioned it. Four days to the 13/10 confirmation.**

### Of record

🟢 **The status channel broke a seven-day silence.** Elena Spini posted to
`#tproj-pienissimo` at 18:45 CEST, the first since 02/10. It revises the estimate
**from 25 to 20 days to finish**, confirms the WooCommerce payment mapping (card
and PayPal → code 2, bonifico → code 12), records that **the agent stays the one
present at order creation**, and states that **books move to the new WooCommerce
shop and are therefore not handled in Salesforce for now**, pending a change
Sabatino Rinaldi has not scheduled. Next steps: **12/10 end-to-end UAT**,
**client confirmation for Prod by 13/10**, the Mirko Merendi discount call next
week, Lead fields in Prod, **16/10 Marketing UAT**, training calendar and the
Fase 2 proposal.

⚠ **It also overstates one thing.** It reports the Business Blueprint as
_"confermato e firmato"_ — confirmed **and signed**. The evidence on the record is
Elena Spini's own 08/10 message that it was _being sent_ for signature
(_"lo stanno mandando in firma"_). **No signed artifact has been seen by any
sweep**, and §58 recorded the signature as the thing to look for next. Recorded as
a discrepancy, not resolved.

🆕 **A manual-steps tracker exists**, created by Rexhina Hysi at 09:21:27Z and
shared the same morning — see
[the reference note](../notes/Manual%20Steps%20Pienissimo%20tracker.md). It is the
first artifact on this project collecting the org configuration no metadata deploy
carries: Lead record-type settings, and the **running user and batch size of the
platform-event subscriber behind `ParticipantDocumentRequestTrigger`**, which is
the participant-document run-as user. 🔴 **Both rows are `Done` in UAT and blank
for Prod**, with no owner and no date, nine days from the production deploy. ⚠ Two
rows is almost certainly not the full inventory.

⚠ **UAT activity now writes to the client's live ERP.** Aurel Mrruku warned,
unprompted, that he had left order creation and customer anagrafica open on Mexal,
so any order Fabrizio Paganelli creates in testing goes through: _"se crei un
ordine, fai tutti i step, l'ordine andrà in Mexal."_

⚠ **`Flows & Objects.drawio` moved at 13:37:28Z**, after six consecutive sweeps
reporting it untouched. It is still an `mxfile` the Drive reader cannot parse, so
**what changed is not established** — and it remains the only picture of the
flows. A PNG or PDF export is still the ask.

⚠ Also of record: the `Natura` decode was restated in the room — **first letter
biglietto, second letter bundle** — ⚠ after one false start in the same exchange,
so it is worth a code check rather than treating it as settled; **about ten
minutes of a client call went on recovering Salesforce access** through Proton
Pass, during which the `amministrazione@pienissimo.com` user hit _"privilegi
sufficienti"_ and Aurel Mrruku said he did not know what access Elena Spini had
granted it; and **Fathom returned no Pienissimo meeting for a fourteenth
consecutive run** — the 09/10 session exists only as a Google Meet artifact.

🔴 **Twenty-one consecutive nightly reports with no human reply.** The dev group
carried one message since the last watermark: this procedure's own 08/10 report.

## 60. Update 2026-10-12 — a signable requirement was rewritten to match the build, and the client's own end-to-end test left no record

Nightly `requirements-check`, watermark **2026-10-09T22:00Z**, covering three days
— Friday night to Monday night, a weekend inside them. **One client session that
produced nothing**, **four commits**, the project channel silent again. Build
claims below are repository arithmetic against `DevMain` **`a061f55`**; the org
was not opened.

### 🔴 The register and the signed text moved without a client ruling

`96d77de` (Rexhina Hysi, 12:22 CEST), merged as **PR #94** at 14:41, rewrote
**`SAL-20`** in `requirements/pienissimo-requirements.yaml`, in
`REQUIREMENTS.md` and in **`REQUISITI.it.md`** — the text Pienissimo signs:

|                | Before                          | After                                |
| -------------- | ------------------------------- | ------------------------------------ |
| Mechanism      | two **tasks** "da ricontattare" | two Opportunity **parking stages**   |
| Second trigger | after the **first contact**     | after a **quote**                    |
| The date       | **settable** by the user        | **populated automatically** on entry |
| The reason     | not mentioned                   | **mandatory**, one per stage         |

The register's `opportunity` state machine also gained the state
`"Da ricontattare"` and three rules, one of which is **not in `SAL-20` at all** —
_"Moving to Chiusa/Persa automatically moves every related Quote to Rifiutato"_ —
written into the `Opportunity` row of the state table in both documents.

🟢 **The build is sound and fully recorded** by its author in OI-59, which names
the instruction behind it. 🔴 **What is missing is a ruling behind the words.**
`status` is still `to_confirm`, `version` is still **1.6**, and no client ruling
for the new wording exists in any source. #184 exists so that v1.6 reaches the
client as **one** reviewable change set at UAT close; this edit now sits inside
the signable text and outside that change set. Tracked as **#227**.

### 🟢 What PR #94 actually delivers

The generic `Da ricontattare` stage beside the existing `Da ricontattare - Prev.
inviato`, each with a mandatory reason and an automatic, read-only date; a
`Preventivo Inviato` task due the next day; a configurable reminder email
processed **48 hours after the successful acceptance-email send** and only while
the Quote is neither `Accettato` nor `Rifiutato`; send-cycle management that
preserves the last-send timestamp when a Quote returns to `Bozza`; and a bulk
cascade moving every related Quote to `Rifiutato` on `Chiusa/Persa`. The
`opportunityCustomPath` LWC, which hardcoded five stages, now renders six.
Deployed to Pienissimo UAT over several deployments, all `NoTestRun`; **nothing
in Prod**. Marco Montesi's reminder copy is still owed, so the template is
deliberately editable.

### 🔴 The end-to-end UAT ran and left 59 seconds of greeting

The client tested alone over the weekend and the screens did not match. Fabrizio
Paganelli, 2026-10-12 06:27:47Z: _"abbiamo fatto delle prove ma non ci ritroviamo
su alcune schermate. Ci aggiorniamo nella call di oggi alle 16."_

The call ran at **16:01 CEST**. Its Gemini transcript stopped at **`00:00:59`** —
Elena Spini, before the guests arrived: _"Aspetta, facciamo stop"_ — and was
never restarted; no summary, no details, nothing in Fathom. ⚠ It reads as an
ordinary courtesy rather than a decision to go off the record, and the
consequence is the same: **which screens, and against what expectation, is not
recoverable.**

🔴 Two hours later the e2e was **postponed to Wednesday 14 October, 09:00–11:00**
(_"Posticipo come richiesto"_) and a new **Feedback Test UAT** inserted for
**Tuesday 13 October, 12:00**. ⚠ The moved invitation states the e2e scope for
the first time in writing — standard products, bundles, recall tutor/pack tutor,
Performance Plus and **`libro/videocorsi`** — and that last item is what Elena
Spini's own 09/10 status post said had moved to the new WooCommerce shop and left
Salesforce "for now". **Both statements are hers, three days apart.**

### 🔴 The gating payment defect is untouched a fourth night

**#212** re-verified byte-for-byte at `a061f55`: the predicate still tests only
the payment state, the due date is still parsed eleven lines above it, the
formula field and its own `description` still document the unqualified rule as
intended. No commit touched either file, and no source mentioned it. **The 13
October production confirmation is tomorrow, and the test that would have
exercised the payment path is now on the 14th.**

### 🔴 A new manual step whose clock is hours

The manual-steps tracker grew a **third row** at 10:20:03Z: the four nightly jobs
— `MexalArticleSyncScheduler`, `MexalCustomerSyncScheduler`,
`MexalInvoiceSyncScheduler`, `QuoteNegotiationAgingBatch` — must be scheduled
**as the Pienissimo administrator**. It is the first row blank in `Status Uat` as
well as `Status Prod`. OI-59's own text records
`QuoteNegotiationAgingBatch.scheduleDaily()` creating job `08eMA00000YU7OfYAL`
today, `WAITING`, **first run 13 October at 03:00 CEST**. Scheduled Apex runs as
whoever scheduled it; the row exists because that is usually the wrong user.
⚠ Same class of failure as **#223**, which cost a UAT order send. Tracked as
**#228**.

### 🔑 The ticket-send flows are described as built, and one description is a clue

Fabrizio Mastracci posted both flows into the marketing DM at 09:15:18 CEST, in
the present tense of something that runs — the first written description of them
as built, which matters because this project keeps **no flow metadata in source
control**.

**`Invio Richiesta conferma biglietto`** triggers on the event invitation when the
registration link is populated, the link state is `Pronto` and the send date is
filled; it sends **up to 11 emails**, the first immediately and the rest spaced by
a new `Wait Interval` field on the event edition; it stops if any ticket of the
same order and edition carries an esito, or the event date has passed.

**`Invio Biglietto assegnato`** fires when a ticket reaches `Assegnato`, waits
**one minute**, fetches the ticket PDF, creates a public link and emails it, then
stamps the send date.

🔑 **That one-minute wait is a candidate root cause for #225.** The PDF is
rendered asynchronously by the platform-event subscriber of manual-step row 2; a
flow that waits a fixed minute and then queries for its output is a race, and
`"Impossibile trovare i record"` is what losing it looks like — which also
explains why the failure is intermittent enough to have gone unnoticed.
⚠ **Candidate only**: nobody has opened the flow, nothing measures the render
time, and it explains the first of three defects.

🔴 Three changes from the 06/10 contract pass unremarked: the eleven-step wait is
now in **minutes, not days**; the ticket goes as a **public link, not the Asset
attachment** — the same Asset carries **#194**'s signed participation document,
unassessed; and **WhatsApp has disappeared from the description** while Rebecca
Marmo's parallel-or-backup question is still unanswered. Together they narrow
**#197** again: the `Inviato` stamp is described as working, and the error mail
says it failed.

### 🔑 The client's article-coding rule entered the record

`Regole Codifica Codici Articolo.xlsx` has sat in the registry Drive folder since
21 September, **never opened by a sweep**, and moved on **12 October at
09:11:19Z**. It is a single fixed-width scheme: event prefix · ticket tier ·
**bundle flag** · numeric block, with a complete ten-event prefix table.

🟢 It **confirms the `Natura` decode** the 09/10 call restated after a false start
and MAP flagged for a code check. 🔑 It **delivers the event list** owed by mail
since the first sweeps. 🔑 It makes **#48**'s twin bundle code **positional**
rather than a `"(B)"` suffix, and it is the convention **#98** anticipated.
🔴 Codes exist for **two of the ten events**, so it is a convention and not a
registry; **#217**'s direction approval is still unrecorded, and the new scheme
has **no position for a tranche count**, so **#210** is untouched by it.

Alongside it, `Product2.Evento__c` ("Evento di origine") was built on a developer
branch — a restricted picklist of the same ten events controlled by
`Anno_Solare__c` — which is **#47/#76**'s "put the meaning in a field" finally
landing. 🔴 Not in `DevMain`, and nothing populates it.

### 🟡 The agent code now travels through the Quote

`27304d7` adds `Quote.Codice_Agente_Esterno__c`, stamped from the Account's agent
at quote creation, and the order trigger now prefers the Quote over the Account.
🟢 That implements the 03/09 ruling that the code freezes on the order for
commission attribution. 🔴 **#214**'s gating question — which code an agentless
WooCommerce order uses — is untouched. ⚠ One path for a human: an order with a
Quote takes the quote's value and `continue`s, so a blank there yields null and
skips the Account fallback; recorded as a path, not a confirmed regression, with
no test run attached. 🔴 Not in `DevMain`.

### Of record

🟢 **#14 has its first artifact** — Aurel Mrruku sent Elena Spini a
`lead-web-to-lead (1).html` at 17:59:37 CEST. 🔴 The Lead fields it posts into
are still not in Prod and four are **#115**'s picklists, attachment-only a fifth
run. 🆕 **#229** — Elena Spini created Jira project `PIEN` on 10 October and the
invitation mail was still unread; `OI-NN` ids map 1:1 onto this tracker's row
numbers and nothing states how the two relate. ⚠ Elena Spini's _"ho anche una
notizia bella"_ went into a voice huddle and is unreadable. ⚠
`Flows & Objects.drawio` moved again and is still an unparseable `mxfile`. 🔴 The
**30/07 marketing notes 404'd**, with a precise Drive id to ask for.
**Fathom returned nothing for a fifteenth consecutive run.** The register stays
at **v1.6** — see **#227** — and the next free item id is **230**.

## 62. Update 2026-10-14 — the administration drove the whole commercial chain, and ROMI's own project manager asked whether a signed-text requirement exists

**Nightly `requirements-check`, watermark `2026-10-13T22:00Z`, one day. One client
session of about two hours — [the end-to-end test](../notes/meetings/2026-10-14%20UAT%20Test%20e2e.md)
postponed from 12 October — four commits, no pull requests merged, and the first
session the record shows Elisa Migliano, rather than Fabrizio Paganelli, driving.
Build claims are repository arithmetic against `DevMain` `29d1002`.**

### 🔑 The money leg of the integration ran end to end for the first time

One order, `OC 1023`, €20,000, became four deferred invoices in Mexal through
_emissione differita documenti_; invoice 10 for €5,000 was posted against customer
50171 with bonifico payment; the scadenzario came back into Salesforce carrying
amount, tranche and the payment state `non pagato`; a €5,000 collection was
registered; and the order roll-up reconciled at **ordinato €20,000 · fatturato
€5,000 · incassato €0 · da fatturare €15,000**. Then the same chain ran again for
a renewal, on product `N07 / plus-06` in four tranches.

🔴 **Twice in one session the data was only current because somebody pasted Apex
into a developer console.** Aurel Mrruku supplied two scripts, Elisa Migliano ran
one and wrote down the procedure. See §62.3.

### 🔴 62.1 — `SAL-20` is answered, and the answer is the opposite of a ruling

[OI-227](../notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)
has asked for two days whether the rewritten `SAL-20` was agreed with the client.
Two sources on 14 October, both Elena Spini's, settle it against the rewrite.

At **17:14:01Z** she set out the **as-is** to Marco Montesi — _"la sintesi del
flusso as-is per come è stato condiviso e tracciato nei diagrammi di processo"_ —
in the shape of the **task** model: an automatic TASK two days after the
Opportunity reaches `In Trattativa`, subject _Preventivo Inviato_, **Task Subtype
`Da Ricontattare`**, due the next day, plus a reminder mail to the customer.
**That is the wording `96d77de` deleted from `REQUISITI.it.md`.**

Then at **18:52:58 CEST**, by DM to Aurel Mrruku, she quoted the same
specification and asked whether it exists at all — _"questa parte ce l'abbiamo?
c'è la creazione di task + invio email?"_ — and followed it with _"è presente sul
grafico di Drawio ma non ne abbiamo mai parlato perchè non è stata fatta o perchè
non ne abbiamo avuto modo?"_ **No reply from Aurel Mrruku is in the record.**

🔑 **So the project manager does not know the build state of a requirement that
was rewritten into the signable text nine days ago, and is representing the
pre-rewrite version to the client.** ⚠ Her own uncertainty cuts both ways:
_"non ne abbiamo mai parlato"_ means the task model may never have been agreed
with the client either, so **neither version has a client ruling behind it** —
worse than the row first recorded. 🔑 And the rewrite dropped a **client-facing
email** that ROMI is still waiting on the client to write: _"Verrà fornito copy da
MM"_, _"di questo siamo tuttora in attesa"_.

⚠ **The register was again deliberately not amended**, a third night. Reverting
contract-bound text on the strength of two internal messages is not a sweep's
call; [OI-184](../notes/items/OI-184%20Register%20v1.6%20goes%20to%20the%20client%20as%20one%20change%20set%20at%20UAT%20close.md)
exists so v1.6 reaches the client as one reviewable change set. What has changed
is that the decision is now informed.

### 🟢 62.2 — the commercial notification flows are answered, in the negative

[OI-222](../notes/items/OI-222%20The%20commercial%20mail%20and%20WhatsApp%20notification%20flows%20are%20unspecified.md),
open since 8 October, was answered in the same 17:14:01Z mail:

> _"**E-mail incluse:** Sono incluse esclusivamente le e-mail di invio,
> accettazione e firma del preventivo."_
>
> _"**Altre e-mail e integrazione WhatsApp:** Ulteriori tipologie di e-mail o
> l'invio di messaggi WhatsApp all'interno del flusso Sales non sono stati
> previsti né mai definiti nelle specifiche concordate."_

Offered as _"extra-perimetro/evolutiva in una fase successiva"_. **All five of
Marco Montesi's triggers, and WhatsApp, are out of scope.** 🔑 One survives with
a dependency on the client: the reminder mail is in the as-is and its **copy is
owed by Marco Montesi**.

⚠ Three cautions. The scope ruling is **ROMI's, not the client's**, and he has
not accepted it. It is scoped to _"all'interno del flusso Sales"_ and therefore
**does not touch the 11 email + 11 WhatsApp marketing ticket funnel** — Rebecca
Marmo's parallel-or-backup question and
[OI-195](../notes/items/OI-195%20WhatsApp%20sends%20imply%20a%20mobile%20community%20that%20was%20never%20designed.md)
stand. And 🔴 **his original governance question — administrator-editable or
support-only — is unanswered a tenth day.**

### 62.3 — three rulings, one built the same evening, and a sync nobody schedules

Three `Concordato`:

1. **The quote must show totale di listino, totale degli sconti and totale
   netto** — on the PDF **and** the portal, on all quote types, placed
   consistently in desktop and mobile. 🟢 **Built the same evening**: `8186816`
   adds `Quote.Totale_Listino__c` and `Quote.Sconto_Totale__c` and carries them
   into the PDF, the community acceptance page and the Quote layout. ⚠ **Not in
   `DevMain`**, and
   [OI-145](../notes/items/OI-145%20Order%20header%20discounts%20are%20removed.md)'s
   invoice half is untouched: the Mexal order tracciato still carries the net
   price and nothing else.
2. **A renewal quote cannot be edited** — for bundle and Plus products, which
   generate their tranches automatically, a change means deleting and recreating
   the quote. The group weighed the error margin for a tutor on the phone and
   kept the behaviour.
3. **Renewals carry no system contract**, only the quote PDF.

And the session's only `Da approfondire`, now
[OI-238](../notes/items/OI-238%20The%20tacit%20renewal%20path%20skips%20client%20acceptance%20and%20its%20approval%20workflow%20is%20undecided.md):
the **approval workflow for tacit renewals** was deferred to Marco Montesi. The
behaviour itself was confirmed and driven live — for a Performance Plus tacit
renewal the tutor **confirms and accepts the quote internally, turning it into a
billable order without the customer's approval**. 🔴 So the system has a path from
a tutor's click to a Mexal invoice with no customer artefact and no approval step
between them, and the man who must rule on it now owes three answers.

[OI-239](../notes/items/OI-239%20The%20Mexal%20scadenzario%20sync%20must%20run%20every%20half%20hour%20and%20nothing%20schedules%20it.md)
is the operational counterpart. API limits were read **in production** —
3,360,000 requests a month, 112,000 a day, two calls per sync cycle — and it was
agreed to run the script **every half hour or hour**. The owner is `[Il gruppo]`,
nothing schedules it, and it inherits
[OI-228](../notes/items/OI-228%20The%20nightly%20schedulers%20have%20no%20run-as%20user%20and%20the%20first%20run%20is%20imminent.md)'s
unresolved run-as user **48 times a day**. ⚠ Prod has no Mexal sync jobs at all.

### 62.4 — seven more rows, and one that reconciles a month-old contradiction

🔴 **[OI-241](../notes/items/OI-241%20Books%20and%20video%20courses%20wait%20on%20a%20WooCommerce%20instance%20move.md)**
— books and video courses were excluded _"temporaneamente poiché Sabatino non ha
ancora trasferito tali ordini nell'istanza corretta di WooCommerce"_. 🔑 **That
reconciles three statements that looked incompatible all month**: the 09/10 post
saying books had left Salesforce, the 12/10 scope line naming `libro/videocorsi`,
and the 13/10 test list naming `vendita libro`. The orders are in WooCommerce,
they are in Salesforce scope, and they are untested because they sit in the wrong
instance. ⚠ A reconciliation, not a ruling.

🔴 **Three WooCommerce order paths are unexercised at once** — books and video
courses, the pacchetti tutor, and stage sales
([OI-101](../notes/items/OI-101%20Stage%20sales%20must%20be%20in%20the%20WooCommerce%20test%20set.md)),
named as still missing in the session's closing minute. 🔑 **All three are the
agentless path of
[OI-214](../notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md)**,
whose gating question — which code an order without an agent uses — has therefore
still never been run, seven days from go-live. OI-214's other half did move: the
inheritance rule was stated to the client for the first time.

The rest: **[OI-234](../notes/items/OI-234%20Tranche%20invoicing%20when%20the%20customer%20changes%20legal%20entity%20mid-order.md)**
(tranches part-invoiced to company A must continue on company B — Elena Spini
proposes Fase 2 and the client has not accepted) ·
**[OI-235](../notes/items/OI-235%20A%20contract%20is%20linked%20to%20the%20account%20but%20hidden%20in%20the%20tab.md)**
(a contract correctly linked and invisible in the tab, blamed on earlier-order
volume — ⚠ a hypothesis stated once, and migration is next week's agenda) ·
**[OI-236](../notes/items/OI-236%20The%20Mexal%20order%20carries%20no%20tipo%20merce%20and%20no%20provvigioni%20percentage.md)**
and **[OI-237](../notes/items/OI-237%20Mexal%20invoices%20cite%20the%20preventivo%20instead%20of%20the%20order%20number.md)**
(⚠ **three separate asks now point at Mirko Merendi about the same tracciato**,
from two people, with no coordination recorded — and the 13/10 contact Fabrizio
Paganelli took on is unrecorded) ·
**[OI-240](../notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md)**
(⚠ **two access requests in two days, neither mapping onto a defined profile**) ·
**[OI-242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md)**
(the RINUNCIA static text, deferred to the production rollout; ⚠ **a huddle at
15:35:52 may have settled it and voice is unreadable**).

### 62.5 — the category cause was bigger than the symptom

The e2e hit the failure predicted the night before — a code mismatch on category
**`C10`**, one of the fifteen categories with no active product. ⚠ Not established
as the same fault: the record says _"disallineamento nei codici"_, not that a save
failed, and nobody in the room named the active-only rule.

🔑 **The cause it did expose is larger.** The article sync had **never written
`Product2.Categoria_Articolo__c` at all**: every category in UAT came from the
July workbook import, so every article Mexal created afterwards had none. Aurel
Mrruku found it, mapped Mexal's `sigla_cat_sta` + `nr_cat_sta` with the number
zero-padded to two digits, re-synced 1,078 and then 1,079 articles with no
failures, and **recorded the whole thing himself** in
[the article sync note](../notes/objects/The%20Mexal%20article%20sync%20to%20Product2.md).

🟢 **Two of OI-96's fifteen empty categories recovered** — `PLUS-N05` as `C10`
and `PLUS-N06` as `C11`, both active. 🔴 **Thirteen still cannot be saved**, the
active-only rule was not revisited, and it still has no owner and no row. 🆕 `E12`
joins `E11` as a new category value, and ⚠ Mexal overwrote two workbook values.

🔑 **[OI-210](../notes/items/OI-210%20The%20delivered%20article%20registry%20carries%20no%20tranche%20count.md)
moved after seven silent nights.** The session used the **tranche-count-field**
model, so the 05/10 `Concordato` is the operative one. 🔴 But the count was typed
in by a developer, per product, live in a client session; `NR_Tranche` is still
blank on all 1,010 rows, and the sync does not write it.

### 62.6 — Anticipay, and the defect two sessions have now failed to trigger

🔑 **The San Marino limitation was demonstrated to the client** for the first time,
and the call's trigger is of record at last: it runs **once per account, at the
first order**, when the Mexal code is generated, to avoid needless cost. ⚠ Nobody
drew the consequence — a customer whose registry data changes later is never
re-enriched. A **404 `"Azienda non trovata"`** fired in UAT at 08:11Z and went
only to the hardcoded ROMI address.

🔴 **[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
did not move, a sixth night**, byte-for-byte at `29d1002`. ⚠ **And two consecutive
sessions have now set the defect up without triggering it**: on 13 October the
client built four future-dated tranches on Ri.Ba.-family terms and the return leg
never ran; on 14 October the return leg ran and the payment was a **bonifico**,
which read `non pagato` correctly. The one failing combination has still never
been exercised, its confirmation date passed two days ago, and OI-239 would read
the predicate 48 times a day into the `incassato` figure shown to the client.

### 62.7 — what is waiting on people

🔴 **[OI-231](../notes/items/OI-231%20DocuSign%20closed%20the%20Pienissimo%20onboarding%20for%20non-response.md)**
— Elena Spini raised the DocuSign closure internally at 08:31Z, _"tutto ok no? non
dobbiamo far nulla?"_, **nobody answered her**, and the client's question of
13 October is unanswered a second day.
🔴 **[OI-161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md)**
— ROMI chased Andrea Parmeggiani at 12:35Z after six days of silence; **the
production move waits on his test results**. The QR credential rotation: eighth
day.
🆕 **A `Migrazione e Go-Live` meeting is booked for Thursday 15 October,
14:30–15:30** — Migrazione · Go-Live · Utenza per Marco · cambi di ragione sociale
per fatturazione tranche. ⚠ In the room the next session had been set for **Friday
09:30/10:00–12:00**; whether the Friday session also stands is not established.

### 62.8 — of record

⚠ The e2e's _"Segnalare bug"_ next step **names no bug** — the second session
running in which a client-side defect is referred to and not described ·
`dbef4f4` **removed WooCommerce from the lead logic** with no stated reason, and a
new web-to-lead was circulated for testing the same hour · **Fathom returned zero
meetings for a seventeenth consecutive run** · `#tproj-pienissimo` was **silent a
fifth day** · the Slack canvas is **static at eight weeks** · `Campi Oggetti…xlsx`,
`Flows & Objects.drawio` and the **manual-steps sheet** all **did not move** ·
item ids OI-189–OI-193 remain reserved and the next free id is **243** ·
🔴 **twenty-four consecutive nightly reports with no human reply**.

**No Apex test was written, proposed or scaffolded**, per the standing
instruction. The org was not opened; `STATUS.md` and its Notion mirror stay
stale.

## 61. Update 2026-10-13 — the client completed a sale end to end for the first time, and reversed on Tuesday what he had agreed on Friday

Nightly `requirements-check`, watermark **2026-10-12T22:00Z**. **One client
session of ~1h34m that produced a full record**, **13 commits**, **5 PRs merged**.
Build claims are repository arithmetic against `DevMain` **`21d6686`**; the org
was not opened.

### 🟢🔑 An end-to-end sale, with the client at the keyboard

The `Feedback Test UAT` inserted after 12 October's silence is its mirror image:
a complete Gemini record, three `Concordato` rulings and thirteen next steps.
**Fabrizio Paganelli, not ROMI, performed the run** — he built a bundle, added
its components, set quantities and per-line discounts so the lines summed to the
agreed total, configured **four payment tranches due 31 October, 30 November,
31 December and 31 January**, created an Opportunity and a Quote on
administrative payment terms, generated the PDF, sent it for acceptance,
**signed it on DocuSign**, and got a completed Quote and an Order. Aurel Mrruku
then **confirmed the order reached Mexal with status `inviato`**, with Assets
generated to match the order quantities.

🔑 **This is the first time any source records an order reaching Mexal from a
quote.** The order-to-Mexal chain has carried _"never run in UAT — 0 of 45 orders
with a Mexal status"_ since 14 September. ⚠ Which org it ran in is not stated in
the notes, and the Gemini record writes the ERP as _"Bexal"_ throughout.

### 🔴🔑 The population rule of #96 was reversed by the client who agreed it

On 9 October Fabrizio Paganelli accepted, with the consequence read out to him,
that selecting a categoria merceologica attaches **every** article in it, active
or not — _"Va bene così."_ On 13 October he met the volume that produces
(_"l'enorme mole di dati … inclusi quelli vecchi o inattivi"_) and asked for the
opposite: **category selection adds active products only, and selecting a product
adds that product alone.** Built the same afternoon, `0816bf7`.

🔴 **The cost lands before the 14 October e2e.** Because `cod_grp_merc` drives
`IsActive` and leaves roughly 30 active articles, **15 of UAT's 23 categories now
have no active product at all, and a category save on any of them fails.**
Nobody owns that. ⚠ It also makes the `E10` collision moot without fixing it.

⚠ Both rulings were taken with the client in the room and built the same day —
which was offered as a strength on 9 October. **Four days is how long the first
one lasted.**

### 🔴🔑 A second production flow is failing, and has been since 8 October

**#230.** `Invio Richiesta conferma biglietto Flow` asks `Event_Invitation__c`
for `Recipient_Contact__r` — the relationship name, not a field — so the query is
invalid and the element **can never succeed**. The field itself is in source
control. ⚠ **The same flow errored on 8 October at version 1 and again on
13 October at version 7**: six revisions in five days removed a `Loop` and added
a second `Get`, moving the visible failure downstream **while `Get Campaign`, the
first element, returned nothing in both**. That is the root cause and nobody has
chased it. ⚠ The 8 October mail was swept and logged as a footnote to **#225**,
and **no row was raised.** 🟢 Aurel Mrruku forwarded the new one to Fabrizio
Mastracci and Elena Spini — the first recorded reaction to this flow.

### 🟢🔑 #225's org is identified: it is production

By instance key. The partial sandbox and every UAT artefact recorded on
13 October carry **MA**; the flow error mails carry **SW**, and so does the record
id Elena Spini posted in the marketing DM inside Aurel Mrruku's own report of the
second TEST MKT batch **in Pienissimo Prod**. 🔴 **A customer-facing send has
therefore been failing in production since 9 October**, eight days from go-live.
⚠ One soft link remains, and one person with org access could remove it in a
minute.

### 🔴 DocuSign closed the onboarding, and the client asked whether it mattered

**#231.** DocuSign's onboarding consultant closed the project on 13 October for
non-response and passed the account to the Account Team. 🟢 The notice confirms a
**production DocuSign account exists** for PIENISSIMO SRL — the licences were
bought, settling a question open since June. 🔑 And the signature path works
without the onboarding, as the same day's session shows. 🔴 What the closure costs
is vendor-side support, at the worst moment: envelope allowance, templates and
production configuration are what an onboarding covers, **#194**'s ~2,500-envelope
figure still has no document behind it, and the client's own question —
_"Vi è necessaria per la configurazione di Docusign?"_ — is unanswered.

### 🔴 Two more from the same session

**#232** — Fabrizio Paganelli completed the DocuSign signature and **noticed he
had signed with Aurel Mrruku's name**. The envelope completed and the Order went
to Mexal on it. ⚠ Whether the signer identity comes from the Quote contact or the
running user is not established; equally it may be ordinary test-account
confusion. Recorded unresolved. The same path signs **#194**'s participation
document.

**#233** — tutors must not quote or order bundles; defining which profile gets
what was deferred to _"the group"_. ⚠ **"Tutor" is not a profile in any project
record**, so the ask cannot be built as stated, and `recall tutor/pack tutor` is
in the 14 October e2e scope.

### 🔴 #212 did not move, a fifth night, and its confirmation date has passed

Byte-for-byte at `21d6686` after thirteen commits: `paid = P || E`, no date
condition, eleven lines below the `dueDate` the same method parses. ⚠ **The
session walked straight past it** — four tranches, all with future due dates, on
Ri.Ba.-family terms, and the scadenzario return leg never ran. **The defect was
set up and not triggered.** The e2e is the next morning.

### 🔴 #228: the 03:00 run happened and the row is still blank

The manual-steps sheet was edited at 09:29:13Z, grew a **fourth** row, and the
row requiring the nightly jobs to run as the Pienissimo administrator **was not
ticked** — six and a half hours after the job it governs first fired. ⚠ What it
did is not established. 🔴 `Status Prod` is now blank on **all four** rows.
🔑 A named instance of the same class turned up in a flow: **#230** runs as
`Tech Romi`, a ROMI user, in production.

### 🟢 What closed and what was built

🟢 **Both of 12 October's "not in `DevMain`" flags are closed** —
`Product2.Evento__c` via PR #95, `Quote.Codice_Agente_Esterno__c` via PR #96.
🟢 **Three of the thirteen next steps were built and committed the same
afternoon** — `49b49e5` (the standard price book follows `Price_1__c`, which was
the root cause of the zero-priced bundle components), `0816bf7` (the mapping
logic) and `9e97f46` (list-view buttons) — and **the developer recorded each in
`JOURNAL.md` and in the object notes as he went.** For once the record kept pace
with the build.

🔑 **Rulings of record:** `Price_1__c` is the reference price for Mexal invoicing
and both Mexal price fields stay on the product · the product description is the
concatenation of `descrizione estesa` and `descrizione aggiuntiva`, because the
name has an 80-character limit · prices to two decimals. 🔑 **And the
annual-duplication worry is answered**: articles are not duplicated per year, the
campaign's competence window carries it, and **the campaign must exist before the
mapping.**

### 🔴 #145 reopened, with the owner on the client's side

Fabrizio Paganelli raised the invoice gap a third time, from an invoice produced
by the order he had just created, and **he** will now contact Mirko Merendi about
mapping list price, discount and net onto the order. 🔑 That partly answers an
item carried for days — the call has an owner and a defined ask. 🔴 Still no date,
and **Mirko Merendi's own rounding objection went unmentioned**. 🔑 One new fact
makes it smaller: the list price is already in Salesforce on the product; what is
missing is a field for it on the order tracciato.

### Of record

🆕 A `Pienissimo lab` / `Pienissimo lab 2026` campaign pair was created live
(1 October 2026 → 30 September 2027, event type live, data invio biglietto
1 December 2026) and mapped to category **`E11`** — ⚠ a category key new to these
records. ⚠ Meanwhile both **production** TEST MKT editions still carry a ticket
send date of **5 October, already past**, which Aurel Mrruku flagged himself.
🔴 **`vendita libro` is in the 13 October test list** — a _third_ statement
putting books in Salesforce scope against the 9 October status post, which nothing
has formally reversed. ⚠ The order record would not open for Fabrizio Paganelli;
the record reads it both as a browser problem and as an access problem. ⚠ Empty
`tipo merce` fields in the Mexal order-fix procedure, no owner. **Fathom returned
no Pienissimo meeting for a sixteenth consecutive run**, `#tproj-pienissimo` was
silent a fourth day, the canvas is static at seven weeks, and
`Flows & Objects.drawio` and `Campi Oggetti…xlsx` did not move. The register
stays at **v1.6** — see **#227** — and the next free item id is **234**.

## 63. Update 2026-10-15 — the go-live moved to 2 November, past the day Zoho dies, and the client had already said the date cannot be met

Source: [the 15/10 Migrazione e Go-Live session](../notes/meetings/2026-10-15%20Migrazione%20e%20Go-Live.md)
(full raw transcript, 01:17:40 — the first preserved transcript since August) and
Elena Spini's mail of 17:35:47Z. Build claims are repository arithmetic against
`DevMain` **`544cbfd`**, which **did not move in twenty-four hours**: two commits
landed, both outside `DevMain`, and no PR was merged.

### 🔴 The date moved again, and the register did not

**Go/No-Go _"entro e non oltre il 27/10"_, Go-Live _"in data 02/11"_** — sent into
the same thread that carried the 6 → 21 October move, with
`Pienissimo_Project Plan v3.pptx` matching. It carries a **scope freeze**: only
_"affinamenti minori o piccole correzioni puntuali"_, everything else to Fase 2,
🟢 for which ROMI committed in writing to send an offer and plan in a separate
thread — the first such commitment since the Fase 2 perimeter was raised in
August. See **#243**.

🔴 **Two hours earlier Fabrizio Paganelli said twice that 02/11 cannot be met**,
and the reason is training rather than build: _"non ce la facciamo a formare 7-8
persone che ci sono di là nel commerciale … entro il 2 di novembre"_. He can sign
off **only** orders and invoicing — _"te lo dico solo lato ordini e fatturazione
che è un po' limitativo"_ — so the 27 October Go/No-Go would be given by two
people for one third of the system, while Rebecca Marmo, Marco Montesi and
Sabatino Rinaldi have no login. **None of that is in the mail.** See **#246**.

🔴 **The register stays at 21 October**, on the rule **#124** established and the
client then validated: `REQUISITI.it.md` is the signable text and does not move
on a proposal awaiting reply. The mail was four hours old and unanswered. This
time there is a second reason to wait — the date is already disputed on the
record by the client.

### 🔴 Zoho expires before the system goes live

**Zoho CRM expires 31 October. Go-live is 2 November.** The dual-run overlap was
twenty-five days under the signed date, ten after the first move, and is now
**minus two**. The register still records the assumption as _"~3 weeks"_. The
pending pipeline is re-keyed **out of Zoho by hand** (**#172**), and the real
migration load runs **on go-live day**. **Zoho is named nowhere in the session
and nowhere in the mail.**

### 🟢 Migration has a method, and a new source

The Zoho quote extractions are the stated problem — _"lì c'è da mettere mani"_ —
so historical **orders now come out of Mexal** as a spreadsheet. Aurel Mrruku
owes the Order + OrderLine field specification **by the evening of 16 October**;
the client maps and populates it; state is **derived** by running the existing
nightly reconciliation against the Mexal id rather than imported; and it loads
**twice** — UAT now, production on go-live day. ~51,000 order **lines** since
01/01/2023, thinning to ~10,000 a year. 🟢 Accounts and contacts are **already
imported in UAT** from Mexal and refresh nightly. See **#244**.

🔴 It rests on a disputed fact (**#245**): whether Mexal retains an order once
invoiced. Aurel Mrruku, citing Mirko Merendi and an observed API symptom, says it
is _"rasato via"_; Fabrizio Paganelli says the archive persists and only the
front end loses it. Both can be true — API surface versus database archive — but
nobody said so, and the extraction depends on it. **Row states are unmapped**,
and deriving `incassato` for ~10,000 orders a year runs it through **#212**'s
broken predicate at volume.

### Permissions, and three requirements waiting on profiles that do not exist

🟢 **Marco Montesi gets System Admin** as an interim, with Elena Spini walking
him through the lead flow from Monday 19 October (**#240**). 🔴 The profile
question is deferred with a sound engineering reason — permission sets are bound
to fields and layouts that still change — but eighteen days out **everyone who
touches the system is a System Admin** (**#186**), and three requirements now
depend on undefined profiles: **#247**, **#233** and the training itself.

**New:** **#247** — `Mexal dati per provvigioni` editable by the commercial lead
**alone**, because the control is customer ownership rather than commission
values; **#248** — the Account's `codice agente`, `categoria provvigioni` and
`zona` keep the **old** agent's values after a change, found on screen by the
client (orders are unaffected: the build reads the User); **#249** — an agent
reassignment reaches Mexal **only at the next order**, with a create action and
no update action, against the routine case of bulk reassignment.

### 🔴 #227 got worse: the client has been told it is built

Elena Spini, DM at 18:33:14 CEST: _"domani mi fai sapere se questa cosa c'è in
UAT please? e se non c'è se la possiamo mettere domani **dato che me la sono
venuta come fatta**"_. Yesterday the project manager did not know the build state
of a requirement rewritten into the signable text; tonight she has **sold it as
done** and asked for it to be built tomorrow — under the freeze announced the
same evening. **Three messages in two days with no reply**, and in a
seventy-seven-minute session with both of them present `SAL-20` was never
mentioned. The register stays **v1.6** and the YAML was left alone a **fourth**
night — and that reasoning expires tomorrow.

### Answered

🟢 **#222 has a client-side ruling at last** — **Sabatino Rinaldi**, speaking for
Marco Montesi: _"Rispondo io per Marco, questa non è una priorità"_, after
confirming only that the automation is **possible**. ⚠ Marco Montesi had not read
the mail and was not in the room; the texts remain the client's to write; and the
in-scope reminder mail **is still waiting on his copy**, a fortnight on.
🟢 **#234 accepted into Fase 2 by the client** — _"Va bene, va bene"_ — ⚠ which
Elena Spini undercut herself seconds later: _"Anche Fabrizio mi dice va bene a
tutto quello che gli dico. Anche lui stanco."_

### Carried

🔴 **#207**'s three-totals build is still **outside `DevMain`**, a third night;
tonight's merge went the wrong way, `DevMain` into `DevMainOpportunityWork`.
🔴 **#161**: Andrea Parmeggiani silent a seventh day, now to be chased in person.
🔴 **#226**'s revert window has closed, and the Zoho objection behind the
workaround expires two days before go-live. ⚠ The duplicate-agent-code problem
resurfaced and dissolved without a decision (**#169**). ⚠ Fathom is healthy and
returned no Pienissimo meeting for an eighteenth run; `#tproj-pienissimo` is
silent a sixth day; the canvas is static at nine weeks; `Campi Oggetti…xlsx`,
`Flows & Objects.drawio`, the manual-steps sheet and `Testbook…v2_1.xlsx` did not
move. The register stays at **v1.6** and the next free item id is **250**.

## 64. Update 2026-10-16 — the marketing ticket chain ran end to end in production, the client approved the check-in API, and new build scope was agreed the morning after the freeze

**Source:** the nightly `requirements-check` of 2026-10-16, watermark
2026-10-15T22:00Z. One client session of **02:26:15** —
[UAT Flussi MKT Biglietti](../notes/meetings/2026-10-16%20UAT%20Flussi%20MKT%20Biglietti.md),
full raw transcript — plus Gmail, Slack, Drive, Fathom and the repository.
**3 commits, all outside `DevMain`; 0 PRs merged; `DevMain` unmoved for 48
hours** at `73a9d59`. Every build claim below is repository arithmetic against
that head; no org was opened.

### 🟢 The check-in integration is unblocked

**Andrea Parmeggiani replied after seven days** — 16/10 07:37:42Z: _"Si ho
fatto un test e confermo che potete portare in produzione."_ Aurel Mrruku found
**two** successful calls in the logs, one from Postman and one from the real
application, the second correctly reporting the ticket as already checked in.
Fabrizio Paganelli's undertaking to chase him in person is what moved it.

🔴 **The production move is undone and unowned**, campaign-date validity
checking is still unbuilt, and the **QR credential rotation is in its tenth
day** — now with production credentials due to travel the same path. See
[#161](../notes/items/OI-161%20The%20event%20check-in%20app%20must%20integrate%20with%20Salesforce.md).

### 🟢 The marketing flow works

Invitation → nomination → **PDF with QR**, demonstrated in **production with
fake data**, because Marketing Cloud is only testable there. Two Marketing Cloud
campaigns: the invitation journey (up to 11 sends, exiting on renunciation,
completion or event date) and the assigned-ticket journey (order line, PDF with
QR and liberatoria, download mail). Sabatino Rinaldi received the invitation,
nominated two participants and had the ticket inside a minute.

### 🔴 The client reopened two closed logics, and won one

**Renunciation buttons** ([#242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md)):
both `accetta` and `rifiuta` go in the invitation mail, **pointing at the same
landing page** — which is what ROMI advised against, three times. Matteo
Distaso's business reason is on the record (_"sono pigri … ci troviamo le sale
vuote"_); so is Aurel Mrruku's objection (_"per sbaglio hai fatto rinuncia, hai
già spaccato tutto"_). Elena Spini conceded: _"alziamo le mani"_. 🟢 The
concession back is a **double-confirm pop-up**, which Matteo Distaso asked for
himself, plus a larger button and a mobile check.

🔴 **The recovery path went to Fase 2 in the same session**
([#253](../notes/items/OI-253%20Restoring%20a%20ticket%20after%20an%20accidental%20rinuncia%20is%20Fase%202.md)).
So a one-click, irreversible, customer-facing action ships in Fase 1 while the
undo does not, the only guard is a pop-up that is itself unbuilt, and **nobody
in the room connected the two decisions**. ⚠ An existing rule also limits the
concession: once the first name is entered the first ticket is issued and
renunciation is no longer possible, so a `rifiuta` button will sometimes land on
a page with no renunciation control. Elena Spini said so aloud; nobody ruled.

### 🔴 New build scope, one day after the freeze

[#250](../notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md).
The flow has **one** wait interval for all 11 reminders; Rebecca Marmo
calculates a different gap before each one by hand against the calendar.
**Agreed: up to 11 interval fields on the Edizione, in days, a blank field
stopping the sequence.** That is an 11-field schema change plus a journey
rebuild plus an unresolved permission question — **and the 15/10 freeze limiting
Fase 1 to _"affinamenti minori"_ was named by nobody.** Elena Spini made the
process objection without invoking it: _"questa cosa dei weight è uscita al 16
di ottobre"_. ⚠ Not decided — it waits on the client's own 15:00 internal
meeting, whose outcome is in no source. ⚠ Both sides believe they specified it
in writing; neither mail is in this repository.

### 🟢 Streaming events leave the ticket flow

[#251](../notes/items/OI-251%20ODB%20Live%20streaming%20must%20not%20generate%20a%20ticket.md):
ODB Live is streaming-only, so its Mexal article code is flagged **no ticket** —
the existing _"genera biglietto sì/no"_ design already covers it and **Fabrizio
Paganelli took the registry change**. 🔑 He also raised the only real objection:
no ticket means no QR, no scan and **no attendance record**, so 2028 would be
indistinguishable from 2027. The answer is **Zoom**, which rests entirely on
[#255](../notes/items/OI-255%20The%20Salesforce%20to%20Zoom%20connector%20is%20unverified.md)
— no connector named, subscription tier unknown, no owner, no phase, and a
**pre-contract claim attributed to Andrea Galotto** doing the load-bearing.
⚠ Sabatino Rinaldi described Zoom pulling contacts **out** of the CRM, the
opposite direction from the one the attendance answer needs; nobody separated
the two.

[#252](../notes/items/OI-252%20The%20Food%20Marketing%20Festival%20needs%20its%20own%20journey%20template.md):
the Food Marketing Festival is the one event the standard flow does not fit —
free and paid tickets, three types, funnels launched reactively _"oggi per
domani"_. It gets a duplicable template **whose entry criteria must never
change**. Phase unruled; the tour was explicitly cleared as fitting.

### 🔴 The client failed to create records on its own

[#254](../notes/items/OI-254%20Creating%20a%20Referente%20and%20an%20Account%20failed%20for%20the%20client.md).
Fabrizio Paganelli, 15:07:59Z: _"Abbiamo provato a creare Referente e Account.
Abbiamo avuto qualche problema"_, with four screenshots and the detail deferred
to a call. **The first recorded attempt by the client unaided, and it failed** —
three days before the key-user test week and the 19/10 walkthrough, unanswered.
The screenshots were deliberately not opened: inline client images that may
carry customer data.

### 🟡 The WooCommerce default agent was built, and it is a slot rather than an answer

[#214](../notes/items/OI-214%20The%20Mexal%20order%20send%20requires%20an%20agent%20code%20WooCommerce%20orders%20lack.md).
`4eadae8` (Anita Aga, `DevAnita15`) adds
`Integration_Notification_Config__c.Default_Agent_Username__c`, resolves it to
an active User and stamps `Codice_Agente__c` on WooCommerce orders with no
Opportunity, preserving Quote/Account inheritance when unset. 🔴 **Which code
goes in it is still unnamed** — Marco Montesi, nine days. 🔴 And
`WoocommerceOrderService.createAccount` **throws** when it is unset, while the
`Manual Steps Pienissimo` sheet's Prod column is blank on **all five** rows and
has been since 09/10 — so in production a WooCommerce order for a new customer
would fail outright.

### Dates, and what they imply

Elena Spini's `#tproj-pienissimo` status (16/10 19:20 CEST) broke six days of
channel silence and dated the end of the project for the first time: key-user
tests **19–23/10**, training **26–30/10**, Go/No-Go **by 27/10**, go-live
**02/11**, with **18 days to finish** estimated.

🔑 **So Go/No-Go falls on day two of a five-day training week**
([#246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)),
and the same post records the objection the client-facing mail did not:
_"Fabrizio P. in call si è preso il ritardo, ma è il primo a dire che forse per
il 2 non ce la fanno."_ ⚠ Still not in anything the client has received.

🟢 **Fase 2 moved for the first time since August**
([#83](../notes/items/OI-83%20No%20phase%202%20estimate.md)) — estimate aligned
with Andrea Galotto on 15/10, offer **per single activity**, 🔴 still unsent
while the freeze keeps routing work into a phase with no commercial terms.

🟢 **The Marco Montesi walkthrough is booked** —
_"Test UAT Commerciali"_, Mon 19/10 15:00, to `marco.m@` alone
([#240](../notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md)).
⚠ Nothing confirms the user exists, and _"primo accesso"_ falls on the first day
of the week he would be training people for.

### 🔴 Unmoved, and the register

- **The go-live is read but not accepted.** Sabatino Rinaldi, in session: _"l'ho
  vista prima di entrare in call"_ — receipt, from someone who is not the
  objector. **Fabrizio Paganelli was in the same call and said nothing about the
  date**, and the mail thread is unanswered. **The register was deliberately not
  moved a second night**: version stays 1.6, `go_live:` stays `2026-10-21`.
- **`SAL-20`**: the answer Elena Spini asked for by today did not come. The DM
  carried 14 messages on 16/10, all about LIFE365. **Four messages in three
  days, none answered**
  ([#227](../notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)).
  The YAML was left alone a fifth night — this time because there is nothing new
  to write, not because the dependency still holds.
- **[#212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  unchanged an eighth night**, and the #244 field spec due from Aurel Mrruku
  yesterday evening is in no source — so the migration rehearsal has not started
  and the broken predicate is still what it will run on.
- **[#207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  outside `DevMain` a fourth night** — 🟢 though the client accepted the three
  totals into Fase 1 in writing, so it is not at risk of deferral.
- **[#241](../notes/items/OI-241%20Books%20and%20video%20courses%20wait%20on%20a%20WooCommerce%20instance%20move.md)**:
  Sabatino Rinaldi sat through 02:26 and it was never raised. The instance move
  now blocks three rows.

### 🔴 A knowledge-layer contradiction on a feature branch

`05cdd3b` (Rexhina Hysi, `Devmain_LeadFix`) rewrites **OI-100** and **OI-163**
with Aurel Mrruku's lead-conversion rulings and four sandbox deployment ids.
**The two notes disagree about where the duplicate rules ended up**: OI-100's
last sections say `Alert` was re-enabled and that local metadata matches the
org, OI-163's say the rules are report-only — and the **committed metadata is
`Allow`/`Report` on all three rules**, i.e. report-only. OI-163 is **gating**,
a blocked Lead conversion is a go-live path, and **none of it is in the vault**
because the branch is unmerged. **This sweep deliberately did not edit those two
notes** — writing them in `DevMain` would collide with the authored text on her
branch. A human must say which state is intended.

## 65. Update 2026-10-19 — the commercial lead finally got in, found ten defects, and the client sent ROMI away for the rest of the test week

**Source:** the nightly `requirements-check` of 2026-10-19, watermark
2026-10-16T22:00Z — a three-day window covering the weekend. One client session
of **01:45:49** —
[Test UAT Commerciali](../notes/meetings/2026-10-19%20Test%20UAT%20Commerciali.md),
full raw transcript — plus Gmail, Slack, Drive, Fathom and the repository.
🟢 **`DevMain` moved for the first time in four days: 6 commits, 4 PRs merged**,
`73a9d59` → `926195c`. Every build claim below is repository arithmetic against
that head; no org was opened.

### 🟢 The walkthrough happened, and the access question is closed

**[OI-240](../notes/items/OI-240%20Marco%20Montesi%20needs%20a%20Salesforce%20user%20before%20go-live.md)
is answered.** Elena Spini created Marco Montesi's user before the call, and he
was inside Salesforce by `00:23:10` after the password-reset mail failed to
arrive twice and she re-sent it directly. He was then taken through the whole
commercial path in 01:45 — lead creation, the Anticipay P.IVA check, stage
transitions, tasks, non-qualified reasons, conversion into Account + Referente +
Opportunity, quote, products, tranches and the quote-expiry automation.

🔴 **But he holds System Administrator**, not the profile he will have — _"per
questa prima fase di test hai un'utenza da super admin"_ — and used it in session
to force a stage transition the commercial path refuses. **The interim-profile
question deferred on 15/10 is still open and now blocks from four directions**
(OI-233, OI-240, OI-247, OI-250).

🔴 **And the org is wired to Mexal production.** Elena Spini, with the Account's
Mexal fields editable on screen: _"siamo collegati con l'ambiente di M[ex]al di
produzione, quindi attenzione a tutto ciò che è M[ex]al."_ That warning is the
only control in place, it was given once, verbally, and the person warned was
simultaneously on another call. Recorded as
[a risk](../notes/risks/Risk%20-%20client%20key%20users%20test%20with%20admin%20rights%20against%20Mexal%20production.md).
Sabatino Rinaldi then asked for and was promised the same admin profile
([OI-262](../notes/items/OI-262%20Sabatino%20Rinaldi%20needs%20a%20Salesforce%20user.md)).

### 🟢 Three lead-qualification changes were agreed in the room

- **[OI-257](../notes/items/OI-257%20Standard%20sector%20picklist%20values%20must%20be%20removed.md)**
  — Salesforce's stock sector values are deleted. Unanimous; Sabatino Rinaldi:
  _"van tolti senza dubbio. Van tolti tutti."_
- **[OI-258](../notes/items/OI-258%20Leads%20from%20a%20communication%20agency%20must%20be%20blacklisted%20automatically.md)**
  — leads whose activity type is `Agenzia di comunicazione` are auto-set to non
  qualificato with a blacklist exit reason. The value is left in the public forms
  deliberately: _"noi quella lì la teniamo come trappola … chi lo mette viene
  bannato."_ 🔑 **The exit reason may already exist** as the register's
  `"SW House, Ag. Marketing, Web Agency"`; nobody compared them.
- **[OI-259](../notes/items/OI-259%20A%20lost%20lead%20marked%20non%20interessato%20must%20carry%20a%20mandatory%20free%20text%20reason.md)**
  — a free-text `Motivazione` becomes mandatory when a lead is lost as `non
interessato`. Field name settled; **scope was not** — Sabatino Rinaldi wants it
  on that reason only, Elisa Migliano on all of them.

🔴 **One of those carries a conflict with signable text.** Marco Montesi asked for
a competitor dropdown behind `Sceglie concorrenza`, which is exactly what `DM-07`
already specifies — `Sceglie concorrenza (lista competitor da selezionare)` — and
**Elena Spini advised free text instead.** ROMI argued against its own signable
register in front of the client and nobody noticed.

### 🔴 Seven defects, no developer in the room

🔑 **Aurel Mrruku was invited and did not attend**, which shaped the whole
session: every finding reached the build through Elena Spini's screenshots, and
the one diagnostic that mattered was unreadable to her. When the quote PDF failed
she said so plainly: _"purtroppo arrivano tutte le mail ad Aurel, quindi io non
non posso neanche vedere cosa è successo."_

| Finding                                                                      | Row                                                                                                                                       |
| ---------------------------------------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------- |
| `Genera PDF` returned _"si è verificato un errore di server interno"_, live  | [OI-260](../notes/items/OI-260%20Generating%20the%20quote%20PDF%20failed%20with%20an%20internal%20server%20error.md)                      |
| Quote lines show no sconto, unità di misura, listino, netto or row total     | [OI-207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)     |
| Test article codes pollute the registry; bundle-only articles are selectable | [OI-261](../notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md)                                          |
| `Categoria`/`Sottocategoria` values do not match the client's own            | [OI-265](../notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md) |
| System labels still in English                                               | [OI-263](../notes/items/OI-263%20Salesforce%20system%20labels%20are%20still%20in%20English.md)                                            |
| The quote-expiry reminder mail carries a placeholder copy                    | [OI-264](../notes/items/OI-264%20The%20quote%20expiry%20reminder%20email%20copy%20is%20a%20placeholder.md)                                |
| The product grid does not refresh after adding a line                        | [OI-266](../notes/items/OI-266%20The%20quote%20product%20grid%20does%20not%20refresh%20after%20adding%20a%20line.md)                      |

🔴 **And the client is out of patience about one of them.** Fabrizio Paganelli, on
the open line after the goodbyes: _"a me mi fanno incazzare perché vi dico le
cose, no? Però anche quella roba degli sconti, quelle robe lì l'avevamo già
affrontata, l'avevamo già vista, doveva essere a posto."_ **First recorded client
frustration at re-raising a build item**, and it is about the row the same client
accepted into the frozen Fase 1 perimeter in writing three days earlier.

### 🟢 `DevMain` moved, and it moved the right things

Four PRs merged between 12:34 and 12:52 CEST:

| PR     | Branch                   | What it brought                                                                                                                                    |
| ------ | ------------------------ | -------------------------------------------------------------------------------------------------------------------------------------------------- |
| `#101` | `DevAnita14`             | Azienda flexipage, Lead/Opportunity record pages, `quoteCreateTranche` LWC                                                                         |
| `#102` | `DevMainOpportunityWork` | 🟢 **OI-207's `Totale_Listino__c` and `Sconto_Totale__c`**, `QuoteLineItemTriggerHandler` (+79), `QuotePdf`, the Quote layout, the acceptance page |
| `#103` | `DevAnita15`             | 🟡 **OI-214's `Default_Agent_Username__c`** and its order-side fallback                                                                            |
| `#104` | `Devmain_LeadFix`        | 🟢 **OI-163's duplicate rules and conversion Apex** — gating since September, in the integration branch for the first time                         |

🟢 **The contradiction this procedure reported on 16/10 is withdrawn.** OI-100 and
OI-163 ended that night in opposite states on an unmerged branch. Rexhina Hysi
resolved it herself before the merge: both notes now carry a `2026-10-19` section
stating a fresh metadata retrieve and naming the paragraph it supersedes, and
`origin/DevMain` confirms **`Allow` + `Report` on insert and update on all three
Lead/Contact rules** — report-only, in the notes, the source and the retrieve.
**No human ruling is needed; there is one state.**

🔴 **But four conversion rulings have now been made by one person in four days**,
each superseding the last, and **none of them is in the register or either prose
document.** The merge-or-create behaviour the client accepted on 24 September was
reversed, restored and reversed again without being told.

### 🟡 The migration meeting is booked and the spec it needs does not exist

🟢 **Wednesday 21 October, agreed by both sides** — Fabrizio Paganelli raised it in
session, Elena Spini sized it at an hour, and he confirmed by mail: _"si, lo slot
per mercoledì lo fisserei in ogni caso."_

🔴 **[OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)'s
field spec is four days late and was re-promised to the client in writing for 20
October.** Elena Spini told Fabrizio Paganelli _"domani Aurel ti manderà il file
Excel"_, then quoted the original undertaking back at Aurel Mrruku in DM; his
answer: _"ciao, si me lo sono dimenticato."_ 🟢 He carried it to the dev group the
same evening — **the first time this deliverable has been assigned to more than
one person**.

⚠ **He also scoped the ask down, usefully**: invoiced orders only, as sales
history — _"le opportunità, tutte quelle pugnette lì non le possiamo caricare, ma
almeno le vendite"_ — which is narrower than the record assumed.

🔴 **And the predicate it would run on is still wrong.**
[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
is byte-for-byte unchanged a **ninth** night — `DevMain` moved, this file was in
none of it. Deriving `incassato` across roughly ten thousand historical orders
through a predicate that reads an unpaid Ri.Ba. rate as paid would put wrong
payment states on the client's own sales history, at volume, two days before
their Friday review.

### 🔴 The key-user week runs without ROMI

Sabatino Rinaldi declined a session for the rest of the week: _"non ce lo diamo il
meeting questa settimana perché vogliamo testarla. Venerdì ci riuniamo tutti e la
testiamo da noi e dacci il tempo di usarla."_ So **20–23 October is
client-internal with no ROMI person present**, their own review is **Friday
23/10**, and anything found then has the weekend before training opens on 26/10
([OI-246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)).

🔑 **Train-the-trainer changed hands without being assigned.** The record assumed
Marco Montesi; in session **Fabrizio Paganelli takes it himself** — _"io voglio
che vedano il giro"_, showing the sale flow to his team on the morning of 20/10.
⚠ And he has not tested the hard half: _"dopo la vendita dei pacchetti, quelli
tranche eccetera … ancora non ho neanche testato."_ ⚠ Elisa Migliano is still
working through his login; her own access is unverified.

### 🔴 What four client people did not say in 01:45

- ⚠ **The go-live date.** Neither 2 November nor 21 October was mentioned by
  anyone, including the person who disputed it
  ([OI-243](../notes/items/OI-243%20Go-live%20moved%20from%2021%20October%20to%202%20November.md)).
  🔑 **The register was deliberately not moved a fourth night** — but the signed
  date is 21 October, so **from 22 October it will state a go-live that
  demonstrably has not happened.**
- ⚠ **Nothing about Zoho after 31 October**, in a session that spent fifteen
  minutes on extracting historical orders from Mexal.
- ⚠ **`SAL-20`** — not mentioned, in a commercial-flow session, on the sixth day
  it has gone unanswered
  ([OI-227](../notes/items/OI-227%20SAL-20%20was%20rewritten%20in%20the%20signable%20requirements%20with%20no%20client%20ruling.md)).
- ⚠ **OI-214's agent code** — Marco Montesi, who has owed it for twelve days, was
  in the room and was not asked.

### The register

**Not amended. Version stays 1.6, `go_live:` stays `2026-10-21`, `SAL-20` stays
`to_confirm`.** Only traceability pointers were added: `tracked_by` on `DM-07`,
`SAL-09` and `BUN-06`, wiring the three new rows that cite them.

Two findings tonight touch signable text and **both are conflicts rather than
decisions** — `SAL-12` against the tutor discount ask, and `DM-07`'s competitor
list against Elena Spini's free-text advice. Recording either as settled would
write one side of an argument into a contract-bound document. They are reported
instead.

## 66. Update 2026-10-20 — the client sent their own go-live calendar, and it invoices on Zoho after the contract ends

**Source:** the nightly `requirements-check` of 2026-10-20, watermark
2026-10-19T22:00Z — one day. One ROMI-internal session of **00:29:47** —
[Follow-up Interno](../notes/meetings/2026-10-20%20Follow-up%20Interno.md), full
raw transcript — plus Gmail, Slack, Drive, Fathom and the repository.
🟢 **`DevMain` moved to `25629af`, but only in the knowledge layer**, and
🔑 **a human wrote it**: Aurel Mrruku committed OI-244, a new OI-267 and a
`JOURNAL.md` entry himself at 18:29 CEST. **Anita Aga's seven commits are all
unmerged; 0 PRs merged.** Every build claim below is repository arithmetic
against that head and the named branches; no org was opened.

### 🔴 The client proposed 16 November, and put invoicing on Zoho until the 13th

**[OI-268](../notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md)
is the third date on this project and the first one the client proposed.**
Sabatino Rinaldi to Elena Spini at 11:31 CEST, forwarded to Aurel Mrruku with
one word — _"FYI"_:

- migration across the **13–15 November weekend** — _"siete disponibili anche nel
  week end?"_;
- production released **16 November**, with ROMI's project activities closed;
- internal training and the Pienissimo Live and LAB events _"fino al 13
  novembre"_, and in that period _"**la fatturazione resta su Zoho e Mexal**"_.

🔴 **Zoho expires 31 October.** The overlap goes from −2 days to **−16**, thirteen
of them with invoicing explicitly assigned to Zoho —
[the risk](../notes/risks/Risk%20-%20go-live%20now%20falls%20after%20the%20Zoho%20contract%20expires.md).
🔑 **This is the first time Zoho appears in a go-live plan from either side**, and
the client wrote it there. **The expiry is named neither in their mail nor
anywhere in ROMI's 29-minute internal call about that mail.** The shape of the
risk has changed, not only its size: the client has now **scheduled work inside
the gap**, which means either they hold a contract ROMI does not know about, or
their calendar invoices on an expired system for a fortnight. **Nothing in any
source distinguishes those two readings**, four runs after the question was first
asked.

⚠ Two internal inconsistencies in the client's own text: the rationale argues for
arriving at **1 December** with trained staff while proposing operational start
on **16 November**, and **Pienissimo Live runs 24–26 November** — after the date
they propose, inside the period the rationale says to protect.

### 🔴 ROMI's answer was agreed internally and not sent

- **Counter with a 9 November release.** Elena Spini: _"io gli vorrei dire di fare
  la settimana prima … che facciamo il 9 rilascio, il 16 se vogliono possono avere
  la produzione pronta, ma noi il rilascio lo facciamo prima."_ Aurel Mrruku:
  _"siamo costretti a farlo prima … perché si deve fare anche la migrazione dei
  dati"_, plus connected apps and the WooCommerce integration.
- 🟢 **The release is not the constraint**: _"il rilascio in produzione si può fare
  molto prima. Basta che loro ci diano la conferma che le cose stanno bene, io lo
  faccio anche domani."_
- 🔴 **All three refused the weekend inside nine minutes** — _"io non ci sono nei
  weekend"_ · _"per 2 dati del cavolo mo il weekend?"_ · _"io non voglio
  esserci"_ — on the advice of a colleague the transcript renders as **Giampaolo**:
  accept the postponement as the client's own request, refuse the weekend.
- 🔴 **The project manager declined the proposed go-live day itself**: _"io non ci
  sono il 16"_, unavailable 16–18 November.

⚠ She said _"entro sera manderò una risposta"_ and then at 19:33:53 asked the
team for feedback first — _"vorrei mandare una risposta asap domani mattina"_ —
so **the client's proposal is unanswered.** 🔑 Her reaction to the manner is on
the record: _"non mi è mai capitato MAI che fosse il cliente a mandarmi il
calendario delle azioni e delle cose da fare per il golive"_.

### 🟢 Six build items settled in twenty-nine minutes

The most productive half hour in the recent record, with no client present:

- 🟢 **[#207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)
  has a design at last** — the line discount is built _"come abbiamo fatto per la
  parte bundle e performance plus. Stessa logica"_, the unit price carrying the
  discounted price. 🔴 **But `SAL-12` still reads _"no discretionary discounts"_,
  `status: agreed`, and nobody cited it — the third session running.** Unità di
  misura and net price remain unaddressed, and nothing was built for the discount
  today.
- 🟢 **[#263](../notes/items/OI-263%20Salesforce%20system%20labels%20are%20still%20in%20English.md)
  decided and built in 62 minutes** — `Mark Current Stage` becomes a custom
  `Cambia stato` on both the lead and the opportunity path (`750978a`).
- 🟢 **[#266](../notes/items/OI-266%20The%20quote%20product%20grid%20does%20not%20refresh%20after%20adding%20a%20line.md)
  was never a regression** — the auto-refresh only ever covered PDF generation,
  and the expectation was the PM's own: _"l'ho pensato io."_ Fixed in `bac9f6f`
  via a new Lightning message channel **with a 143-line jest suite**.
- 🟢 **[#242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md)
  confirmed in writing**, and 🔑 **the client took post-event reconciliation
  themselves.**
- 🟡 **[#259](../notes/items/OI-259%20A%20lost%20lead%20marked%20non%20interessato%20must%20carry%20a%20mandatory%20free%20text%20reason.md)'s
  scope settled at four values**, and Aurel Mrruku called it a change request —
  _"digli che è una CR."_
- 🔴 **[#250](../notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md)
  grew from 11 interval fields to 15.**

### 🔴 Two pieces of scope grew and neither was called a change request

**#250** went to **15 fields** with templates now _"completamente
personalizzabili"_, and its unresolved permission question is answered by **a
manual edit in production that is then overwritten** — the same pattern two
standing risks already describe. New
**[#269](../notes/items/OI-269%20Event%20communications%20must%20be%20differentiated%20by%20ticket%20type.md)**
asks for communications per ticket type, _"sappiamo che è previsto più avanti, ma
per noi è un requisito"_ — 🔴 **and the Asset carries no ticket type**: the
article has a restricted `tipo biglietto` picklist that ticket generation does not
copy across, _"che nessuno l'ha detto"_. 🔑 **Neither ROMI person could establish
what the requirement contains**: _"cioè che requisito è?"_ Both landed five days
after the Fase 1 freeze, and **neither has been costed or put to the client as a
CR.** #259 **was** called one internally and the client was not told.

### 🟡 #259's scope is four values and the build covers one

The decision is mandatory detail on **four** values, blocking the save. ⚠ **Which
four is never stated** — `Lead.Dettaglio_Motivazione_Uscita__c` carries ten, so
four is a subset somebody chose, and the likeliest reading is the four debated on
19/10. **Marked uncertain.** 🔴 `baa8597`, committed four and a half hours _before_
the decision, gates the field on `Perso` + `Non interessato` alone, with the
mandatory behaviour in the LWC rather than the metadata — so it binds the custom
path and not an API write. 🔑 **And if `Sceglie concorrenza` is one of the four,
this now builds free text over `DM-07`'s signable dropdown.**

### 🟢 The migration spec was sent, and nothing can still be loaded

**[#244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)'s
field spec went out at 16:28:41Z** — `Tracciato migrazione ordini Mexal -
Salesforce.xlsx`, 164.6 KB — on the day re-promised, four days late against the
original undertaking. 🔴 **But
[#267](../notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md)
is gating and unchanged** — an inserted order is queued to Mexal from any org and
its lines generate tickets — and 🔴 **[#212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
is unchanged a tenth night.** 🔑 **And the client has now put the derived-state
plan in writing**: _"Lo storico ORDINI viene caricato tramite il tracciato
concordato con Aurel. Poi in base al numero ordine saranno aggiornati anche i dati
di Fatturazione e Scadenzario."_ **Both parties are now on the record deriving
scadenzario through a predicate the records say is wrong — with the rehearsal at
10:00 tomorrow**, which Elena Spini warns is wider than migration: _"ci vuole
parlare di diversi open point che ha e problemi."_

### 🟢 The 10:20Z error mails are test traffic, not a failure

Two automated mails arrived from the partial sandbox — `Errore controllo
Anticipay`, `404`, `TEST - Azienda non trovata`, and `Errore creazione cliente
Mexal`, `400` — on the same Account. 🟢 **The internal call establishes they are
Aurel Mrruku's own tests**: _"stiamo facendo dei test … perché sto ricevendo 404.
Testa azienda non trovata"_ — and 🟢 **the notification path is confirmed
working**, which the PM did not know: _"non sapevo se effettivamente
funzionava."_ 🔑 **Worth recording because anyone sweeping Gmail and stopping at
the subject lines would record a live Anticipay and Mexal failure the day before a
migration rehearsal.** ⚠ He is refusing the error-mail layout work without
mockups.

### 🔴 Four more client asks, one of them a blocker

- **[#270](../notes/items/OI-270%20The%20client%20wants%20a%20test%20company%20created%20in%20production.md)**
  — a test company **in production** with their own emails, because Automation is
  only testable there (🟢 which is true, and how the 16/10 chain was proved). ROMI's
  unstated addition is that it needs **fake collected orders** behind it. ⚠ **Nobody
  has asked whether a test order created in production would reach live Mexal** —
  exactly what #267 documents for any inserted order.
- **[#271](../notes/items/OI-271%20WhatsApp%20cannot%20be%20connected%20to%20Salesforce.md)**
  — 🔴 **WhatsApp will not connect**: the number sits on a _"utente metà
  bloccato"_, so it cannot be registered or linked. 🔑 **Reported on the same
  morning the client's mail took ownership of configuring the WhatsApp messages**,
  and ⚠ **no register row covers WhatsApp at all.**
- **[#272](../notes/items/OI-272%20A%20standard%20contract%20expiry%20alert%20rule%20is%20requested.md)**
  — contract-expiry alerts 15–30 days out, to the tutor and the salesperson.
  🟢 **It arrives with a clean client pass on Performance Plus**: activation,
  contract and renewal _"sono andati bene"_.
- **[#273](../notes/items/OI-273%20How%20the%20event%20date%20fields%20must%20be%20filled%20for%20multi-day%20events%20is%20unanswered.md)**
  — the multi-day date fields. 🟡 ROMI has the answer (`data evento` is the start
  date, and exists in that shape because the client asked for the label) **and has
  not sent it.**

### 🟡 The client asked ROMI back in for Friday

**[#246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md)**:
thirty hours after sending ROMI away, §8 asks for support at the first training
session on **23 October**, the same day as their internal review — and 🟢 **they
undertook to send ROMI a written summary of the outcomes, the first time the
client has promised to report test results back.** ⚠ Unanswered, and no hour was
given. 🔴 **The training window moved with the date**: _"fino al 13 novembre:
formazione interna"_, three and a half weeks against this row's ten days —
🟢 **the client acting on exactly the constraint it records.**

### 🔑 A Fase 2 draft exists, unshared, still dated 21 October

Elena Spini showed a _"super mega bozza"_ authored by a **Claudio** — themes
already shared, points raised, go-live, **four releases with day estimates** — and
her own assessment: _"praticamente gli costerà come lo stesso progetto che non
vorranno mai."_ 🔴 **It still carries 21 October as the go-live**, two moves out of
date, and it is **not in Drive and not shared.** ⚠ Aurel Mrruku's two unanswered
points on it: **45 days is far too little** for a four-or-five-person team
including marketing, and **a maintenance phase for what is already built is
unscoped.**

🔴 **He also put the marketing failure on the record**, first-hand: _"L'abbiamo
gestito malissimo la parte di marketing … abbiamo fatto lo stesso errore
sull'API. È iniziato con Andrea … abbiamo buttato via del tempo prezioso."_
⚠ An internal flow review with Elena Spini, Anita Aga and Rexhina Hysi was
**proposed and not scheduled.**

### The register

**Not amended in substance. Version stays 1.6, `go_live:` stays `2026-10-21`.**
The only edits are traceability pointers: `tracked_by` on `CTX-02` and `DM-19`.

🔴 **The go-live was not moved, and the reasoning has changed.** The OI-124 rule —
signable text does not follow a proposal awaiting a reply — **holds tonight with
the proposer reversed**: 16 November is the client's proposal, ROMI has not
accepted it, and internally refuses two of its three load-bearing elements.
**Three dates are on the table and none is agreed**, and the only one inside the
Zoho contract is the register's own 21 October, which is tomorrow.

🔑 **The 22 October trigger now has client-side written proof behind it** — their
mail schedules internal training _"fino al 13 novembre"_, which is documentary
evidence they are not going live on the 21st. **From 22 October the register
states a go-live that demonstrably did not happen.** This run did not move it
because the decision is a human's and the replacement date is contested; it is
nine places plus the dual-run assumption, in both languages, in one session.
🔴 **And the 27 October Go/No-Go has lapsed unmentioned by both sides.**

⚠ One finding touches signable text and it is a conflict, not a decision:
**`SAL-12` against the discount design agreed on 20/10.** `DM-07`'s competitor
list is unchanged and sharper. Both reported for a human.

---

## 67. Update 2026-10-21 — the go-live was agreed at 16 November, the migration was designed end to end, and the blocker nobody had raised surfaced in the same room

**Sources:** two client sessions, both drilled from full raw transcripts —
[Check Dati Migrazione e OP](../notes/meetings/2026-10-21%20Check%20Dati%20Migrazione%20e%20OP.md)
(10:01 CEST, **02:46:16**, the longest session in the project record) and
[Tema Migrazione](../notes/meetings/2026-10-21%20Tema%20Migrazione.md)
(14:31 CEST, **01:57:34**). **4 hours 43 minutes of client call in one day.**
Transcripts preserved at
[meetings/2026-10-21-check-dati-migrazione-e-op-transcript.it.md](../meetings/2026-10-21-check-dati-migrazione-e-op-transcript.it.md)
and
[meetings/2026-10-21-tema-migrazione-transcript.it.md](../meetings/2026-10-21-tema-migrazione-transcript.it.md).
Plus Gmail (the Kreosoft `Mandato RID` thread, the client's first migration
draft, the `Opportunity` thread), Slack and the repository at `origin/DevMain`
`228be1d`. No org was opened.

### 🟢🔑 The date

**16 November 2026 is the agreed go-live.** Both sides confirmed it in the
morning session and the two elements ROMI had internally refused were resolved
in ROMI's favour.

| When                      | What                                                                        |
| ------------------------- | --------------------------------------------------------------------------- |
| ~**9 November**           | Technical release to production, plus the manual configuration steps        |
| 9–12 November             | 🟢 Client keeps invoicing on Zoho; first historical import runs in parallel |
| Thu **12 November**       | Last invoicing day on Zoho                                                  |
| Fri **13 November** 09:00 | Client hands over the second extract; second import runs                    |
| Mon **16 November** 09:00 | 🔴 Invoicing live on Salesforce, all four principals on duty                |

🟢 **The weekend migration is gone** — _"cerchiamo di non lasciare mai le
immigrazioni e i deploy in weekend"_ — and nobody defended it.
🟢 **The operational freeze the client refused is gone**, which is what unblocked
the date: _"Dividiamo le tematiche … e così siamo tranquilli e non ci fermiamo
manco un giorno, manco un secondo."_ Fabrizio Paganelli: _"Se è così va bene.
Per me va bene."_
⚠ **There is no contingency day.** Aurel Mrruku asked for Friday 13 **and**
Monday 16 as freeze days and did not get them; the 16th is both go-live and a
live invoicing day.
⚠ **ROMI's written reply exists and is not in the swept mailbox** — sent from
`e.spini@romicompany.com` — so the acceptance in evidence here is verbal.

### 🔴 The blocker

**[OI-274](../notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md):
about a thousand paid, unused tickets have no path into Salesforce.** A bulk
import creates no Asset, no asset state and no marketing link, because all three
come from the quote-acceptance automation; and the edizione binding derives from
the order creation date, which in a bulk load is the load date.

🔑 **It was never in scope and both sides said so** — Aurel Mrruku: _"portare i
biglietti da Zo[ho] in Sales Force? Mai"_; Elena Spini: _"c'è tanto di documento,
di email, di qualsiasi cosa in cui si è parlato di migrazione solo di queste
cose"_; the client did not contest it.
🔴 **Sabatino Rinaldi was called in mid-call and put it on ROMI** — the sharpest
client escalation on record: _"non è possibile arriva a sto punto dove non ci
siam posti prima sto problema … mi aspetto da parte vostra dovete portarci una
soluzione."_ ⚠ **No ruling on whose omission it was, and nobody called it a change
request.**
🔑 He also offered `Pienissimo 360`, a client platform that **appears in no
project record**, as an API route into Salesforce.

### 🟢 The migration design, which did not exist this morning

The afternoon session produced the first end-to-end design this project has had:

- **Import key** — `sigla` + `serie` + `numero documento` + **`data ordine`**
  ([OI-275](../notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md)).
  Mexal restarts numbering each year, so the triple repeats; Kreosoft confirmed
  the order date is on the invoice side of the API, mid-call, in 9 minutes.
- **Mexal transmission blocked for the import**, with the Mexal key stored for
  later invoice matching — 🟢 **the bypass
  [OI-267](../notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md)
  was waiting for.**
- **Editions matched on invoice date**, not order date, for the import only.
- **Dummy "Pippo"/"Import" editions** carry the history, and their tickets are
  mass-deleted afterwards
  ([OI-276](../notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md)).
  ⚠ Two candidate names, no convention fixed — and the name is what the deletion
  keys on.
- **Performance Plus contract automation bypassed**
  ([OI-280](../notes/items/OI-280%20Performance%20Plus%20contract%20generation%20must%20be%20bypassed%20for%20migrated%20orders.md)).
- **Order and line fields cut down to the minimum**, net price only, no payment
  status — the scadenzario supplies it
  ([OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md)).

🟢 **Pienissimo Live 2026 is taken out of Salesforce entirely** — the edizione
will not be created and the 23–26 November event runs on Zoho. ⚠ Whether its
tickets have already been sent was answered **both ways inside one call**.

🔴 **Nothing of this is built.** Aurel Mrruku estimates 2–4 days in UAT alone,
against a first import on ~9 November.

### 🔴 What the design rests on

**[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
is unchanged an eleventh night, and the migration now runs through it.** The
payment status was deliberately removed from the client's extract because the
scadenzario supplies it — _"lo stato io ce l'ho nello scadenziario"_ — so
Salesforce will derive the collection state of **~15,000–30,000 historical
article lines** through the predicate this record reports as wrong. ⚠ **The `P`
convention was restated unchanged, to the client, with nobody contradicting it.**
And the Asset state — whether a customer is handed a ticket — derives from the
same chain.

### 🟢 What was settled and built

- **[OI-261](../notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md)**
  — the four `natura` values are on the record in the client's own words: only
  `BO` and `NO` on a standard sale, `BB` and `NB` bundle-only. 🔑 Aurel Mrruku had
  it backwards in the room and was corrected, which **independently confirms the
  already-deployed `Solo_Bundle__c` filter is the right rule.** Merged to
  `DevMain` in **PR #107**.
- **[OI-207](../notes/items/OI-207%20The%20quote%20and%20order%20layouts%20omit%20the%20commercial%20fields%20the%20client%20requires.md)**
  — the full column set stated verbatim, bundles included, and **editability
  settled**: nothing editable inside a bundle, quantity/discount/net editable on
  a standard sale, **list price locked**. `4a5a4a0` shipped the discount with
  **370 lines of LWC jest**.
- **[OI-260](../notes/items/OI-260%20Generating%20the%20quote%20PDF%20failed%20with%20an%20internal%20server%20error.md)
  is resolved** — it was missing field-level permissions, not the `QuotePdfController`
  redeploy the 19/10 record suspected, and not the bad products
  [OI-261](../notes/items/OI-261%20Test%20article%20codes%20pollute%20the%20product%20registry.md)
  suspected. ⚠ Nobody told the client, which is why he re-raised it.
- 🟢 **The Anticipay 404 mails are expected UAT behaviour, not a defect** — the
  call is redirected at the client's own database to avoid burning credits, so any
  VAT number not already held returns 404. Four such mails have now arrived over
  two days and **anyone reading only the subject lines would log a live
  integration outage.**

### New scope

[OI-277](../notes/items/OI-277%20A%20read-only%20Mandato%20RID%20field%20is%20required%20on%20the%20account.md)
(read-only `Mandato RID`, Mexal field names supplied by Kreosoft) ·
[OI-278](../notes/items/OI-278%20The%20account%20layout%20omits%20the%20legal%20representative%20data.md)
(the legal-representative section — fields exist, are not on the page, and the
client suspended it pending their lawyer) ·
[OI-279](../notes/items/OI-279%20The%20tutor%20account%20creation%20screen%20must%20be%20simplified.md)
(nine layout changes) ·
[OI-281](../notes/items/OI-281%20Tutors%20must%20use%20Aggiorna%20Anticipay%20when%20creating%20an%20account.md)
(a tutor can send a contract carrying a made-up company name — 🔴 **three
technical controls considered, all three dropped, control delivered by training
alone**) ·
[OI-282](../notes/items/OI-282%20The%20client%20is%20owed%20a%20technical%20integration%20document.md)
(a technical document, undertaken with no date or scope).

⚠ **Row #267 was missing from both trackers entirely** — the note was written by
a human commit outside the nightly run on 20/10 and no row was ever added, while
rows #268–#273 cite it. Backfilled this run.

### The register

🟢 **`go_live` moved from 2026-10-21 to 2026-11-16**, in
`requirements/pienissimo-requirements.yaml` (header and `CTX-02`) and in **both**
prose documents — the priority definition, the `CTX-02` row, the milestone table
and the change-control rule. The milestone table now carries the full agreed
calendar with the superseded 21 October line kept visible.

**Why it moved tonight when eight previous runs held it:** the OI-124 rule is
that signable text does not follow a _proposal awaiting a reply_. That condition
is now met — the client proposed 16 November in writing on 20 October and ROMI
accepted it in a recorded client session on 21 October, with the delivery plan
built around it. 🔑 **The Italian wording needs a human's eye**, because
`REQUISITI.it.md` is the text presented for signature, and ROMI's own written
reply is not in evidence in this mailbox.

🔴 **`SAL-12` is unchanged and uncited for a fourth session** — _"no discretionary
discounts"_, `status: agreed`, against a shipped tutor-editable line discount, and
**neither party mentioned it in either 21/10 client call.** `DM-07`'s competitor
list is unchanged. Both still need a human's ruling.
🔴 **The 27 October Go/No-Go has lapsed and neither 21/10 session mentioned a
Go/No-Go at all.**

---

## 68. Update 2026-10-22 — the migration moved from design to data, and the import key turned out not to be unique on its own

Nightly `requirements-check`, watermark **2026-10-21T22:00Z**. **One new client
call**: [Check Excel Migrazione](../notes/meetings/2026-10-22%20Check%20Excel%20Migrazione.md),
15:00 CEST, **00:40:19**, Fabrizio Paganelli alone for Pienissimo with Elena
Spini and Aurel Mrruku. Drilled from the full raw transcript, preserved at
`meetings/2026-10-22-check-excel-migrazione-transcript.it.md`. He walked his
populated migration spreadsheet line by line — the first time this project has
had migration **data** rather than migration design.

### 🟢 The exclusion rules, agreed

The scope question open since 15/10 is answered: **the extract starts 1 January
2024** — ~30,000 order lines from 2024, ~9,000 from 2025.

| Rule                                                                   | Status    |
| ---------------------------------------------------------------------- | --------- |
| Rows whose order key fields are empty are **excluded**                 | ✅ agreed |
| All invoices and scadenzario entries import **regardless** of an order | ✅ agreed |
| Tranche date = **invoice date**                                        | ✅ agreed |
| Payment condition **forced to `12`** on all history                    | ✅ agreed |
| Missing agent code → **existing code `610`**, never invented           | ✅ agreed |
| **Credit notes excluded** to a later phase, kept in a separate file    | ✅ agreed |
| **~1,000 `SW` platform-sale lines deleted**                            | ✅ agreed |
| Orders load **before** lines                                           | ✅ agreed |

⚠ **The costs were not priced.** 2024 credit notes are _"parecchie"_ by the
client's own account, so the migrated history overstates net sales for that
year; `12` and `610` are fabricated values on every row that lacked one, and
commission reporting over history will attribute those sales to the secretariat.
See [OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md).

### 🔴 The import key is not unique on its own

Fabrizio Paganelli showed on screen that `sigla` + `serie` + `numero` +
`data ordine` **repeats across different customers**, because invoices issued
with no preliminary order leave all four fields empty. Two repairs were refused
— adding the customer code (the line-level structure will not carry it) and
inventing the missing numbers (the key must match what Mexal later sends) — and
it is fixed by **excluding the rows**.

🔑 **So the key's uniqueness is now a property of the client's spreadsheet, not
of the design.** Nothing in Salesforce enforces or detects it, and a later
extract produced without that filter — by another person, or for the second
import on 13 November — re-opens it silently. See
[OI-275](../notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md).

### 🔴 Two new rows

- **[OI-283](../notes/items/OI-283%20Discounts%20cannot%20be%20edited%20on%20an%20existing%20order.md)
  — discounts cannot be edited on an existing order.** `Gestisci Prodotti`
  implements add and delete; edit was never built. Confirmed in the room. ⚠ The
  client **declined to say what the right behaviour is**, so the requirement is
  still unstated, and the quote path was not tested.
- **[OI-284](../notes/items/OI-284%20The%20listino%20sconto%20and%20netto%20mapping%20for%20Mexal%20orders%20is%20undefined.md)
  — the listino / sconto / netto mapping for Mexal orders is undefined**, and
  blocks go-live. Salesforce has the fields; the Mexal fields are unnamed. 🔴 The
  two sides **disagree in the open**: Aurel Mrruku wants net + list with the
  discount derived, on ERP rounding; Fabrizio Paganelli wants percentages. 🟢 A
  client call is requested for **Monday 26 October**, accepted, ⚠ **no hour
  fixed**.

### 🟢 The picklist workbook arrived, and ROMI cannot use it

After thirteen sweeps, Elisa Migliano sent
`Mappatura_Categorie_Sottocategorie_Origine Lead_Tipologiattività.xlsx` at
07:42:18Z — resent, not corrected. 🔴 Elena Spini's reading, in DM the same
morning: _"quel file fa cagare quindi capire che vogliono"_, with the question to
the client assigned to Aurel Mrruku and ⚠ unanswered. 🔑 **The problem has
changed**: not whose list is current, but that the client's own source file does
not say. See [OI-265](../notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md).

### 🟡 A competing edizione mechanism, and a precondition

Aurel Mrruku offered an `old` flag on the real edizione instead of the dummy
editions agreed on 21/10. The client did not engage and **neither was
withdrawn**. A new precondition was stated twice and accepted: **every product
must be active before the load**, with ⚠ nobody saying who reverses it — the
fourth migration-only condition with no owner for its removal. See
[OI-276](../notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md).

### 🔴 What did not move

- **[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  is unchanged a twelfth night** — and the call restated the collection chain
  through it end to end, with the client working it out aloud and agreeing it.
  ~30,000 historical lines will acquire their state that way.
- **[OI-267](../notes/items/OI-267%20Loading%20historical%20orders%20would%20push%20them%20to%20Mexal%20and%20generate%20tickets.md)
  is unbuilt** — `AUTOMATIC_MEXAL_CREATION_ENABLED` is still `true`.
- ⚠ **[OI-274](../notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md),
  escalated to ROMI by the client's project lead the previous day, was not
  mentioned once.**
- ⚠ **Zoho was not named**, a sixth consecutive run.

🔴 **`SAL-12` is uncited for a fifth session** — _"no discretionary discounts"_,
`status: agreed`, now against two rows (OI-283, OI-284) built on the contrary
assumption and a client call booked to define how discounts reach the ERP.
**No requirement was amended by this run.** `DM-07`'s competitor list is
unchanged. Both still need a human's ruling.

## 69. Update 2026-10-23 — the go-live calendar is agreed in writing by both sides, the migration data arrived unopened, and ROMI put the scope question to the client for the first time

**Source:** nightly `requirements-check`, watermark `2026-10-22T22:00Z`. One new
client call, **00:06:29** —
[Import Ordini Migrazione](../notes/meetings/2026-10-23%20Import%20Ordini%20Migrazione.md),
16:00 CEST, Fabrizio Paganelli and Aurel Mrruku, drilled from the full raw
transcript preserved at
[meetings/2026-10-23-import-ordini-migrazione-transcript.it.md](2026-10-23-import-ordini-migrazione-transcript.it.md).
⚠ Elena Spini booked it and did not attend. Also four messages on the go-live
thread, the `Import Ordini` thread, the `Richiesta Call` thread, a Salesforce
error mail, the marketing DM and six commits.

### 🟢🔑 The calendar is now written, mutual and signed off

Four messages on Gmail `1a158b6e3e4cee81` close the evidential gap §67 flagged.

- 🟢 **ROMI's own reply is in the swept mailbox at last** — Elena Spini forwarded
  her 21/10 09:53 mail at 10:06:07Z, ⚠ with the reason: _"avendo fatto rispondi
  a tutti purtroppo non eravate in copia (comunque NON hanno risposto e ora sto
  sollecitando e vi metto in cc)."_ The client had sat on it for two days.
- 🟢 **ROMI accepted 16 November in writing**, 10:09:04Z: _"riteniamo che la
  data del 16/11 rimanga per noi un target del tutto raggiungibile."_
- 🟢🔑 **The client wrote the plan back and accepted it**, 10:41:34Z, signed
  _"Sabatino/Fabrizio"_ — i.e. including the project lead who escalated on
  21 October: _"Dal 9 al 11 novembre i commerciali e l'amministrazione
  continuano a lavorare su Zoho · Il 12 – 13 novembre interrompiamo la
  fatturazione e procediamo con la migrazione degli ordini non fatturati da
  Mexal a Salesforce … · Il 16 novembre lavoriamo tutti su Salesforce … Se il
  giro è questo procediamo come da voi indicato."_
- 🔑 **ROMI added two commitments**, 13:14:42Z: _"il 9/11 noi procederemo con il
  deploy in Produzione"_ and _"entro il 13/11 mattina ore 9 noi dobbiamo
  ricevere il file con gli ordini da caricare in Produzione."_

⚠ **One day drifted** from §67's table — Zoho to the 11th, invoicing stopping on
the 12th. The later written version governs. **The register is unchanged**:
`go_live: 2026-11-16`, version 1.6. See
[OI-268](../notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md).

### 🔴🔑 ROMI asked for a change-request regime, and the client ignored the request

The same 10:09:04Z mail carries two things that are new to this project —
[OI-285](../notes/items/OI-285%20ROMI%20asked%20the%20client%20to%20route%20future%20out%20of%20scope%20requirements%20through%20change%20requests.md).

1. **The ticket migration is recorded as out of scope while being accepted**:
   _"stiamo facendo il possibile per includere anche i requisiti per la
   migrazione dei biglietti arrivati in settimana, sebbene non fossero previsti
   nella pianificazione iniziale né nel BBP approvato."_ 🔑 It is the first
   written ROMI answer to Sabatino Rinaldi's escalation and it cites a document
   rather than a recollection — but ⚠ **it answers none of what he asked**: no
   mechanism, no date, no owner, nothing built.
2. **The regime itself**: _"vorremmo concordare che in futuro eventuali
   requisiti fuori ambito non definiti a monte dovranno essere gestiti
   formalmente tramite Change Request (CR)."_ 🔑 **The first time the CR
   mechanism is put to the client at all** — OI-259's _"digli che è una CR"_
   never left the room.

🔴 **The client replied to the calendar paragraph of the same mail and said
nothing about either of these.** Selective agreement is the finding. ⚠ And no
CR process exists in this record: no form, approver, price basis or turnaround.

### 🟢🔑 The migration has data, and nobody here has looked at it

`Import Ordini (versione del 23.10.26).xlsx`, **1,103,461 bytes**, 09:27:39Z —
_"si tratta di dati provvisori in quanto poi l'importazione dovremo ripeterla
quando passeremo in produzione."_ ⚠ **Not opened**: live customer orders,
amounts and article codes. 🔑 **So nothing here states whether the eight
exclusion rules agreed on 22/10 were applied to it**, including the one
[OI-275](../notes/items/OI-275%20The%20Mexal%20order%20key%20is%20not%20unique%20without%20the%20order%20date.md)'s
uniqueness now depends on. **A human has to check that.** See
[OI-244](../notes/items/OI-244%20Historical%20orders%20will%20be%20migrated%20from%20Mexal%20by%20spreadsheet.md).

### 🔴🔑 The product synchronisation flows are switched off

Four mails in forty minutes failed to establish what the client was actually
blocked on, which is why the call happened — _"facci fare una call che con
questo non se ne esce."_ His blocker: the old article codes carry no
`categoria statistica`, and _"la categoria statistica individua l'evento"_, so
the edizione mapping cannot be built without it.

**Agreed chain:** the client extracts and edits the Mexal registry (expects
Monday) → Mirko Merendi runs the mass update on Mexal → the client mails Aurel
Mrruku → Aurel Mrruku re-imports into Salesforce.

🔴 **And the sync is off.** Aurel Mrruku: _"li ho disabilit[ati] ci sto
lavorando per quello."_ The client's written assumption was the opposite —
_"poi, in notte, viene aggiornato Salesforce?"_ — and **it is false**, so **a
mail from the client is the only thing linking Kreosoft's update to ROMI's
re-import.** Miss it and the mapping is built on stale categories, which is
[OI-276](../notes/items/OI-276%20Dummy%20import%20editions%20are%20needed%20to%20load%20historical%20orders.md)'s
single point of failure. It is the **fifth** migration-only condition, and 🟢
the first with an owner by his own statement. ⚠ No reversal date.

🟢 The whole-catalogue activation is confirmed done and the edizione mapping is
formally unblocked: _"puoi procedere con la configurazione di edizione e
mappatura-edizione."_

### 🟢 The discount mapping is narrower than §68 said, and the call has an hour

[OI-284](../notes/items/OI-284%20The%20listino%20sconto%20and%20netto%20mapping%20for%20Mexal%20orders%20is%20undefined.md):

- 🟢 **`netto` already reaches Mexal** — _"il netto lo passiamo già."_ The
  missing field is the **list price**.
- 🔑 It is on the order **line**, not the header — _"sulla riga dell'ordine più
  che sull'ordine."_
- 🟢 **ROMI's only dependency is Kreosoft** — _"aspetto a sto punto solo Mirco
  [Mirko] di indicarmi qual è il campo."_
- 🟢 **The call is fixed**: `[ROMI-PIENISSIMO] - Tema Ordini Mexal`, **Monday 26
  October 11:00–12:00 (GMT+1, i.e. 11:00 CET — summer time ends 25/10)**, and
  🔑 **`mirko@kreosoft.com` is invited — the first meeting in the record that
  includes Kreosoft.**
- 🟢 The client sent **`Esempio SCONTI.pdf`** for it, one invoice showing both
  discount forms on two lines. ⚠ **Not opened — a real customer invoice.**
  🔴 A human must read it before Monday; it is the agenda document.

⚠ The percentage-versus-amount disagreement was not reopened. ⚠ **Three
sources now refer to what Mirko Merendi said on 22/10 and none contains it.**

### 🟡 The discount edit path: question answered, build unmerged

[OI-283](../notes/items/OI-283%20Discounts%20cannot%20be%20edited%20on%20an%20existing%20order.md)
asked whether the quote shares the gap. **It does** — the client tested a new
Opportunity and the typed 20% did not recalculate: _"Se io qui ci metto il 20%,
vedi, non si non si aggiornava sta cosa."_ 🟢 An edit path via the pencil in
`Gestisci Prodotti` was demonstrated and accepted. 🔴 It does not close the row:
it was shown on the **quote**, not on an existing order after a generated PDF;
it is work in progress by his own account; and **the build is unmerged** — Anita
Aga's `3c66b27`, 25 minutes after the call, on `DevAnita22`, no PR, no jest.

### 🔑 The Rinuncia button was reversed without being called a reversal

[OI-242](../notes/items/OI-242%20The%20community%20Rinuncia%20button%20must%20show%20the%20public%20refusal%20text.md):
Elena Spini to marketing, 15:06:49 CEST — _"RINUNCIA bottone che rimanda alla
community (come il bottone di ACCETTA) - se rinuncia deve uscire dal journey
fine."_ 🔴 **The published `pienissimo.com/rifiuta-evento` text is gone from the
ask**, and the word used is _"confermati"_. ⚠ Aurel Mrruku's four 14/10
consequences are unaddressed, not withdrawn. 🔑 Fabrizio Mastracci, unanswered:
_"ok quindi un bottone rosso e un bottone verde che fanno esattamente la stessa
cosa. TOP."_ 🔴 **Marketing is blocked on Campaign fields owed by Aurel Mrruku
with no date** — also
[OI-250](../notes/items/OI-250%20The%20reminder%20wait%20intervals%20must%20be%20configurable%20per%20edizione.md),
where _"gli 11-15 reminder per edizione"_ are confirmed but ⚠ still a range,
not a number.

### 🔴 New defect: lead conversion dies on a Task it cannot create

[OI-286](../notes/items/OI-286%20Lead%20conversion%20throws%20in%20UAT%20when%20the%20user%20cannot%20create%20a%20Task.md).
A Lead update threw in the partial sandbox at 14:43:05Z:
`LeadConversionTriggerHandler.afterUpdate:33` is the unguarded
`insert followUpTasks;` for the `Non Risponde` follow-up, so a user without Task
access **has the whole Lead edit rolled back**. 🟢 Rexhina Hysi's `42602a8` adds
exactly those Task permissions 1 h 21 min later — ⚠ **correlation, not confirmed
cause**, and **unmerged with no PR**. 🔴 Only `Agente` is touched; no other
profile has been checked, and the code stays brittle regardless of permissions.

### 🔴 What did not move

- **[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
  is unchanged a thirteenth night** — and 🔑 **the suspect predicate spread.**
  Anita Aga's `9512ee0` makes an Order read `Incassato` when it has no tranches
  and every line is `Mexal_Payment_Status__c = PAID`, so the conclusion of the
  chain this row calls wrong now sets an **order-level** state — and the
  ~15,000–30,000 historical article lines loaded from ~9 November will get
  theirs from it. Nothing in the commit cites the row; no Apex test.
- **[OI-274](../notes/items/OI-274%20The%20historical%20ticket%20balance%20has%20no%20migration%20path.md)
  was not mentioned in the day's client call** — a second consecutive one, on
  the day ROMI answered it in writing.
- **[OI-265](../notes/items/OI-265%20Opportunity%20Categoria%20and%20Sottocategoria%20values%20do%20not%20match%20the%20client%20registry.md)
  is unmoved a second day** — nobody replied to Elisa Migliano and the question
  to the client is unasked. 🔑 The call spent six minutes on `categoria` values
  **in the Mexal registry, not the Opportunity picklists**, and nobody
  connected the two.
- ⚠ **Zoho was not named**, a seventh consecutive run — now against a plan both
  sides have put in writing.
- 🔴 **`DevMain` did not move**: still `ebc2c5b`, last night's own nightly
  commit. Six commits today, all on personal branches, **no pull requests**.

🔴 **`SAL-12` is uncited for a sixth session** — _"no discretionary discounts"_,
`status: agreed`, while a client call with the ERP vendor is booked to define
how discounts travel. **No requirement was amended by this run.** `DM-07`'s
competitor list is unchanged. Both still need a human's ruling.

## 70. Update 2026-10-26 — all of DevMain went to production, and the release left three live faults behind it

**Source:** nightly `requirements-check`, watermark 2026-10-23T22:00Z, three
days (24–25/10 were the weekend and no sweep ran). One client call drilled from
its full raw transcript, plus the repository at `origin/DevMain` `428f42b`.

### The release

🟢🔑 **`DevMain` is in production.** 751 components, 168/168 tests, **77.9%
coverage** (validation `0AfSW000001K5Ft0AK`, quick deploy
`0AfSW000001K5Kj0AK`), then promoted `DevMain` → `UAT` → `Prod` by PRs #113 and
#114. The Apex coverage risk that had gated this since August is **resolved**;
the `Quote Negotiation Aging - Daily` job was aborted for the deploy and
rescheduled identically. Excluded as planned: DocuSign credentials,
community/network/site metadata, the guest profile and the `Agente` profile.
`DevMain` moved `ebc2c5b` → `428f42b` — **14 commits, 4 PRs merged** (#108,
#109, #111, #112).

### What the release took with it

🔴🔑 **The Mexal line discount is sent as a line total where Kreosoft said it is
per unit** (§[#287](open-items.md)). Mirko Merendi, twice in the 11:00 call:
_"lo sconto a valore va sulla quantità, quindi se ci sono due quantità e c'è lo
sconto di €400 **devi mettere -200, devi dividere per le quantità**"_. Fabrizio
Paganelli restated it and named the consequence: _"**Altrimenti dopo sbagliamo
veramente a fatturare** se non è così."_ `MexalOrderSendService` ships
`-(Prezzo_Listino__c - UnitPrice) × Quantity` with a comment asserting that
Mexal divides — **a claim nothing in this record supports**. Both operands are
per-unit by the repository's own definitions, so the code sends the line total
into a field applied per unit: on Kreosoft's own example (list 2,000, net 1,500,
quantity 2) the discount applied is 2,000 instead of 1,000. **Quantity 1 agrees,
which is why it passes a casual test** — and the client says quantity 2 occurs
often, against Kreosoft's guess of _"al 95% quantità uno"_. **No discounted
order has ever been sent to Mexal end to end.**

🔴 **Editing a Contact fails in production when the Account has no Agente**
(§#288). At **16:28:17Z**, 90 minutes after the release,
`ContactTriggerHandler.cls:203` — a bare `update` on the Account — tripped the
active rule `Agente_required_for_Azienda_and_Locale` and **rolled a user's
Contact edit back**. Both halves of the cause are in source. 🔑 It is the exact
defect shape §#286 predicted four days earlier, and **permissions cannot fix
it**: the blocker is data, not access.

🔴 **The production ticket dispatch flow references a field that does not
exist** (§#289). The **active** autolaunched flow _Automazione: Invio Biglietto
assegnato_ failed at **17:01:19Z and 17:25:19Z** on _"Schema field not found.
Entity: Asset, Field: `QR_Id__c`"_. That field is in **no** metadata file and in
**no** Asset field directory, and **the flow itself is not in source** — it is
org-only. Ticket delivery is the outcome the whole Biglietto chain exists to
produce, and the client's Academy tickets start from Salesforce in January.

### What was settled

🟢🔑 **The Mexal price breakdown is defined** (§#284). Kreosoft attended a
meeting for the first time in this project's record: `prezzo` carries the list
price, `sconto` the discount, **leading minus for an amount, bare number for a
percentage**, **comma separator and at most two decimals** (by mail, 14:27Z).
The 22/10 percentage-versus-amount disagreement **resolved itself** — Aurel
Mrruku took the amount form and Fabrizio Paganelli did not reopen it. Mexal
rounding is **not configurable** and both sides **waived the one-cent exposure
aloud**: _"se c'è un centesimo non me ne frega niente. L'importante è che non si
fermino gli ordini."_ ⚠ The Mexal field name was pasted into the meeting chat,
which the transcript does not capture — a fourth source referring to it without
containing it.

🟢🔑 **The real rule behind the dummy import editions is on the record at last**
(§#276). The mechanism drifted to a third variant — a past-dated _"edizione
bidone"_, Fabrizio Paganelli having forgotten the `old` flag entirely — but
Aurel Mrruku stated the constraint that makes any of them work: _"l'importante è
che **la data non sia nel futuro**, perché altrimenti marketing prenderà il
link."_ ⚠ Nothing was chosen and none of the three variants was withdrawn. 🟢 Its
precondition cleared: all products are active, confirmed in the call and by mail.

🟢 **§#286's permission fix merged** through PR #109 — and 🔑 it rode a
**permission set**, not the `Agente` profile the production deploy excluded.

### New scope, and a boundary

🔴🔑 **Lead and Referenti migration is scope nobody had written down** (§#290).
Until this call the record covered orders, invoices and tickets only. The
client's own project manager **refused to own the extract** — _"io su questi
aspetti qua non so nulla. Bisogna che parliate con Sabatino"_ — and Sabatino
Rinaldi, the person it was pushed to, was absent. Elena Spini mailed him at
13:33Z; ⚠ unanswered, no date, against the **13 November 09:00** file deadline.
🔴 Zoho **cannot fill the agreed field set**, and 🔑 **consents ride on the Lead**,
which nothing addresses.

🟢🔑 **ROMI set its own scope boundary.** Gianpaolo Motta, who signs off this
project's staffing, in `#tproj-pienissimo`: _"su questo progetto non abbiamo più
margine per assorbire cose in più, **spostagliele alla fase 2**"_. 🔴 **Twenty
minutes later §#290 went to the client as a plain request**, not a Change
Request — so §#285's mechanism now exists in two places and **has still never
been applied to anything.** The client remains silent on the CR paragraph a
third day, and Fase 2 planning is itself _"slittato alla settimana prossima"_.

### Unchanged

🔴 **§#212 is unchanged a fourteenth night — and it is now in production**,
inside the 751-component release, together with `9512ee0`'s order-level
`Incassato` state that the ~15,000–30,000 historical lines will inherit on load.
🔴 **Nobody has asked whether Pienissimo hold a Zoho contract past 31 October** —
an eighth run, against a plan both sides have signed off in writing.

**No requirement was amended by this run.** 🔴 **`SAL-12` is uncited for a
seventh session** — _"no discretionary discounts"_, `status: agreed`, while a
defined discount mechanism is now built into production. `DM-07`'s competitor
list is unchanged. Both still need a human's ruling. 🔑 And two absences remain
findings in themselves: no register row covers the **order-to-Mexal price
breakdown**, and none covers **Lead or Contact migration**.

---

## 71. Update 2026-10-27 — the client answered the ticketing questions, ROMI priced Fase 2, and the production load was given a date of tomorrow

Nightly sweep, watermark **2026-10-26T22:00Z**. **Two Pienissimo meetings, both
drilled from full raw transcripts**, plus the busiest mail day in weeks and three
Slack surfaces that had been silent.

### The client finally answered — on three of the open ticketing questions

🔑 **Sabatino Rinaldi's reply exists and this mailbox does not hold it.** It is
known only through Elena Spini's verbatim quotation in the ROMI marketing group
DM at **09:18:10 CET**, and **its date is unknown**. A 14-day Gmail sweep on his
address returns only mail _to_ him. The thread is the one Elena Spini noted on
23/10 that Aurel Mrruku and Fabrizio Mastracci were not copied on.

- 🟢🔑 **§#250 is answered: a set of 11–15 communications with the delays set on
  the edizione**, accepted for the paid events, now named — Camerieri Venditori,
  Academy, Pienissimo Live, Mastery, Happy Team. ROMI is asked to proceed with
  configuration and template work. 🆕 **And a requirement rides in: templates
  _"completamente personalizzabili"_**, which appears in no row, no register
  entry and no recap. ⚠ The client wrote _"ritardi orari"_ a second time against
  fields agreed as days.
- 🟢🔑 **§#242 is confirmed**: _"il tasto traccia la rinuncia senza cancellare il
  biglietto dal CRM; la riconciliazione la facciamo noi dopo l'evento."_ The
  asset is not deleted, so the write is a state change — ⚠ where it lives is
  still unestablished.
- 🔴🔑 **§#269 was restated as a requirement, not specified** — _"sappiamo che è
  previsto più avanti, ma **per noi è un requisito**"_ — and ROMI decided the
  same morning to block it: Elena Spini _"sarà per forza fase 2 … **ma come deve
  essere gestita?**"_, Fabrizio Mastracci _"la 2 bloccala, la 1 e la 3 ok."_
  **Points 1 and 3 accepted, point 2 refused for Fase 1, and the client has not
  been told.**
- 🟢🔑 **The client itself moved scope to Fase 2**: Food Marketing Festival and
  Tour, _"anche perché dobbiamo ancora definire il modello di biglietteria."_

### Fase 2 has a man-day estimate for the first time

[The Fase 2 estimate](../notes/The%20Fase%202%20estimate.md), reviewed line by
line in the 17:03 internal follow-up. 🟢🔑 **Authorship is on the record at last**
— Elena Spini: _"io e **Claudio** abbiamo partorito questo documento."_ Figures,
approximate and not yet recounted: **20** days for the first package, **13–15**
for credit notes / wrong collections / scadenzario, **10** for edition moves
(🔴 Aurel Mrruku wanted 15–20 and recorded dissent — _"Non sono per niente
d'accordo, però va bene"_), **10** for multi-edition events, **3–5** for Ordini
Pienissimo Pro, **3–5** (possibly 5–7) for GLS and Teachable, **5–10** for
analysis.

🔴🔑 **The finding is not the arithmetic. It is that the estimate absorbs open
Fase 1 rows** — §#269, §#272, the Ri.Ba./scadenzario territory of §#212, and the
credit notes excluded from the 2024 history on 22/10. **This is Gianpaolo Motta's
26/10 ruling being executed internally**, and ⚠ **nothing says the client has
been told which items moved.** The deck routes to _"Andrea"_, then Daniela
Morgese; ⚠ which Andrea is unestablished.

🔑 Elena Spini's own condition for Fase 2 is a signed blueprint before any build
— _"questa volta l'analisi mi devono dire subito che cacchio vogliono … e glielo
faccio subito confermare"_ — a direct response to this project's experience. She
expects the client to cut the whole thing.

### The production load is being finished tomorrow

Aurel Mrruku, to the client at 12:00 CET and internally at 17:03: _"da ieri che
mi sto occupando di quello … **entro domani sera finisco il rilascio in
produzione**"_, then _"domani, dopodomani produzione, **import degli ordini**."_
**15 fields are in production**, an `Agente` permission set exists and has been
narrowed, and seven commercial users were created and granted it the same
evening. 🔴 **WooCommerce production endpoints are needed and had not been
requested.** ⚠ **Whether the order import is the migration proper or a rehearsal
is not stated**, and the agreed calendar puts the second extract at 13/11 09:00
with go-live on the 16th.

### New rows

- 🔴 **§#291 — changing an edizione date does not update its product mappings.**
  The date range is copied into each mapping at creation and an order binds to
  the **mapping's** range, so a confirmed event date means hand-editing ~20
  records. Conceded in the room as _"è un casino"_ and handed to the client.
  🔑 **The agreed workaround guarantees the work**: an unscheduled event gets a
  deliberately far-future date so the ticket-send automation does not fire
  (§#276), which means every such edizione will need this repair later. Both
  rules were agreed in the same conversation and the compounding was not raised.
- 🔴 **§#293 — the agent registry for the production load may be incomplete.**
  One agent code carries two different agent names in the client's history, which
  is why a clean list was asked for — _"**anche quelli che non ci sono più**"_,
  twice. What arrived 22 minutes later is seven rows of current commercial staff.
  🔑 **The codes are `610.000NN`, so the 22/10 import default recorded as "code
  610" names a prefix**, and which code it resolves to is unstated.
- 🟢 **§#292 — the Notes related lists are promised to the client and not built.**
  ROMI refused a free-text note field on orders and quotes (Elena Spini:
  _"aiutatemi a fare muro"_, because payment arrangements end up typed into
  prose) and granted the standard Notes related list on Lead, Account and
  Opportunity instead, in writing at 17:27:02Z with the caveat that it triggers
  no automation. ⚠ The meeting agreed two objects; the client-facing mail names
  three, and the later text governs.
- 🟢 **The Zoho tutor calendar will not be migrated** — _"non è prevista
  un'importazione o sincronizzazione automatica"_; existing commitments must be
  re-entered by hand as Events. 🟢 **The first new client request declined
  outright** since the 26/10 scope ruling. ⚠ Declined, not routed as a Change
  Request, and the manual re-entry is unowned.

### Also settled or learned

🟢 **The order import file is not missing fields** — a sorting artefact; the
leading rows are zero-value. 🔑 **`importo netto` is price × quantity and ROMI
will divide** — _"Basta che divido per la quantità"_ — which is 🔴 **the same
per-unit question §#287 gets backwards on the outbound side, asked and answered
correctly on the same day by the same engineer.** ⚠ Neither meeting mentioned
§#287. 🔑 **Zero-price complimentary lines exist in volume** and nothing covers
what the Mexal send does with them.

🟢 **§#290 has a deadline — Monday 2 November** — and the Account join is
identified as the **`codice cliente esterno`**, proven on one test company,
⚠ awaiting client confirmation. ⚠ The follow-up mail had not been sent. 🔑
Sabatino Rinaldi answered the ticketing thread and not this one: **the silence is
selective.**

🟢 **The parent-campaign filter was raised at 10:28 CET and fixed at 12:00** —
Anita Aga's `5faac77`, merged as PR #115. 🔑 **`Gruppo Merceologico = S` means
"moved since 1 January 2024", not "sellable"** — Aurel Mrruku: _"Non lo sapevo."_
🔑 **A client administrator was walked through Setup to add picklist values** for
anno accademico; no note or runbook covers that path. ⚠ **Test mapping records
were deleted live while ROMI colleagues were testing against them.**

🔴 **Aurel Mrruku confirmed the nightly Mexal alignment to the client** —
_"corretto, corretto"_ — which **contradicts the 23/10 record** that the product
sync flows were switched off and never said to be back on. A verbal assurance is
not evidence; the org was not opened.

🔴🔑 **The delivery team shrinks**: _"Regina [Rexhina Hysi] andrà su un altro
progetto … se c'è una fase due a breve saremo solo in due, non in tre"_ — said
the same evening she was doing production permission work — and Fabrizio
Mastracci's afternoons are committed elsewhere. **The Fase 2 estimate states no
staffing assumption.**

### Unchanged

🔴 **§#212 is unchanged a fifteenth night**, in production. 🔴 **§#287 is
unchanged in code a second night in production**; `DevMain` moved
`428f42b` → `c3002a3` and the two commits are a Campaign filter and its merge.
🔴 **§#265 unmoved a sixth day.** 🔴 **§#285's Change Request mechanism has still
never been applied to anything**, and the client has been silent on it for four
days. 🔴 **Nobody has asked whether Pienissimo hold a Zoho contract past 31
October** — a ninth run, four days before it expires.

**No requirement was amended by this run.** 🔴 **`SAL-12` is uncited for an
eighth session** — _"no discretionary discounts"_, `status: agreed`, while the
discount mechanism runs in production. `DM-07`'s competitor list is unchanged.
🔑 And three absences remain findings in themselves: no register row covers the
**order-to-Mexal price breakdown**, none covers **Lead or Contact migration**,
and 🆕 none covers **note capture** or **template editability**.

---

## 72. Update 2026-10-28 — the historical load ran end to end in UAT, not in production; the client delivered the Referenti file; and the day's one client call was lost to a broken transcript

Nightly sweep, watermark **2026-10-27T22:00Z**. One day. **One client meeting,
which could not be drilled**, a dense mail day, two Slack surfaces live, and
three commits on `DevMain`.

### The load ran, and it was a rehearsal

🟢🔑 **The whole order-to-invoice cycle loaded cleanly in UAT**, reported to the
client as it ran (§#244):

|                                    |                                                                              |
| ---------------------------------- | ---------------------------------------------------------------------------- |
| Orders · tranche · lines           | **7,721 · 7,761 · 17,299**                                                   |
| Tickets · invitations              | **19,871 · 9,715**                                                           |
| Invoices                           | **10,806** — 2024: 6,161 · 2025: 2,292 · 2026: 2,353, all with their Account |
| Scadenze · invoice lines           | **15,492 · 32,294**                                                          |
| Order lines linked to an invoice   | **17,299 / 17,299**                                                          |
| Orders with an invoice             | **7,721 / 7,721**                                                            |
| Orders `Incassato` / `Ordinato`    | 6,407 / 1,314                                                                |
| Tickets `Disponibile` / `Ordinato` | 16,970 / 2,901                                                               |

Fabrizio Paganelli: _"Bene! Ottimo lavoro."_

🔑 **This answers the question the 27/10 sweep could not: it was a rehearsal.**
Aurel Mrruku's own wording — _"concludo tutto il ciclo **in UAT**"_ — against his
11:27Z framing of the day to the client as _"il deploy in produzione e il
caricamento degli ordini"_. 🔴 **The `Prod` and `UAT` branches have not moved
since 26 October**, and the production target slipped the same afternoon from
_"entro domani sera"_ (27/10) to **_"spero entro venerdì"_** — 30 October.

### Three things the mail settles, and one it does not

🔑 **The 2024 cut-off is on the invoice, not on the order.** _"sono partito dalle
fatture emesse a partire dal 01.01.2024. Queste possono fare riferimento a ordini
antecedenti il 01.01.2024 (questo il motivo per cui nella data ordine trovi anche
gli anni 2022 e 2023)."_ **This corrects the scope rule this record has carried
since 20/10**: the pre-2024 orders are not stragglers to exclude, they are the
shape of an invoice-driven extract.

🟢🔑 **The missing-agent default is named — `610.00001`** (§#293) — and 🔑 **the
client will apply the transformation in the production file himself**, so the
ROMI-side fallback must not fire twice, and nothing says which is authoritative
on 13 November. 🔴 It routes around the one-code-two-names problem rather than
resolving it: **16 codes in use against 7 rows delivered.**

🔴 **The `ID riga Mexal` challenge is unresolved in writing.** It was raised at
11:52Z, disputed at 12:11Z (_"In che senso non è valorizzato correttamente? Non
vedo righe nulle"_), taken to a call — and the call's transcript captured
nothing. The load ran afterwards.

### The client's data arrived, and the Lead half grew a requirement

🟢🔑 **§#290 moved twice in one day.** Elena Spini sent the follow-up mail at last
(09:18:11Z) and the client answered **in ninety seconds** — Elisa Migliano,
_"ci stiamo lavorando io e Sabatino, **entro domani** provvederemo a passarvi la
lista"_. **That is a written client commitment for 29 October**, three days ahead
of the Monday ROMI had set itself internally and never sent. 🟢 **`Referenti
Salesforce_V2.xlsx` landed at 15:30Z**, 14.2 MB, in the client's own folder,
described by Elena Spini as _"file referenti che hanno dato Fabrizio e
Sabatino"_ — the first evidence in this record of Sabatino Rinaldi acting on the
request. ⚠ **Not opened** (real contact records) and ⚠ **not yet checked**, so
the `codice cliente esterno` join remains unverified.

🆕🔴 **New §#295 — migrated Leads must be distinguishable from post-16/11 ones.**
Sabatino Rinaldi asked **privately**, relayed by Elena Spini: _"per lui è ok se
stanno a NEW but devono essere diversi dai new che entreranno dopo il 16/11."_
ROMI settled internally on a **`Lead from Zoho` checkbox** plus list-view
filters, with cleanup handed back to the client. 🔴 **Nothing is built** — and the
field has to exist before the Lead load — 🔴 **and the client has not been told
what was decided.**

### The call that cannot be read

🔴🔑 **A 57-minute client call is effectively unrecorded.** _Import Ordini_,
14:07 CET, the week's longest, and 🔑 **Sabatino Rinaldi is labelled as speaking
in it** — the first call in this record he takes part in. ⚠ **Gemini transcribed
an Italian meeting as English and produced nothing usable**, and its auto-summary
asserts content the transcript does not support. **Nothing from it has been
written into any item.** 🟢 The **meeting chat survived** and shows the data-model
workbook opened at the half-hour mark, so the Lead/Referenti mapping was walked —
a fact about the chat log, not about the words. **Somebody has to watch the
380 MB recording.**

### Two switches moved, one accounted for

🆕 **New §#294 — the client asked to launch the invoice and incassi update jobs
itself**, so a test shows its result immediately. **The reply answered a
different question** (the Mexal block for the load) and the thread closed on
_"Ok, grazie, attendiamo vostre."_ No register row covers a client-side trigger.

🆕🔴 **New §#296 — a Mexal customer create failed HTTP 400 in UAT at 15:12Z**
while the client was testing, and **account sending was switched off** twelve
minutes later rather than diagnosed. The order API was explicitly reopened at
16:19:55Z; **account send was not mentioned.** 🔑 The sandbox calls the **live**
Mexal company.

🆕🔴 **New §#297 — the OLD edizione links are left live**, with _delete_ and
_change state_ both on the table and the decision deferred to "domani". 🔑 In the
exchange "link" is never defined; it is not guessed here.

### New domain knowledge, from code rather than from anybody

🔑 **Mexal archives documents by accounting year.** A WEBAPI call reads only the
year in its `Coordinate-Gestionale` header, so **every Mexal read this project
made before 28 October was silently scoped to the current year**. The backfill
had to switch year per batch because the invoices span 2024–2026. ⚠ **Never
confirmed with Kreosoft**, and the constraint applies again at the 13 November
extract.

### Unchanged

🔴 **§#287 is unchanged a third night in production** — and **the test that would
settle it was blocked**: the client asked to run exactly that E2E cycle and the
Mexal integrations were closed for the day so the load could run. ⚠ Nothing
records a discounted, quantity-above-one order being sent after they reopened.
🔴 **§#212 is unchanged a sixteenth night**, in production. 🔴 **§#265 unmoved a
seventh day.** 🔴 **§#285's Change Request mechanism has still never been applied
to anything**, a fifth day. 🔴 **Nobody has asked whether Pienissimo hold a Zoho
contract past 31 October** — a tenth run, three days out.

⚠ **§#292: the client may not want it after all** — _"l'ho trovata, poi vedremo
se lasciarla o no"_ — but the written promise stands and nothing is configured.
🟢 The Zoho calendar decision is accepted and owned: _"faranno il trasferimento a
mano"_, ⚠ unowned and unsized.

🔑 **The migration has cost more than ten man-days and no line covers it.** Aurel
Mrruku internally: _"solo di migrazione abbiamo speso una 10 di gg"_, with
_"tutti"_ on it; Elena Spini: _"10gg e chi ci ha lavorato? perché poi Gianpaolo
chiede a me…."_ It sits outside the Fase 2 estimate and outside any Fase 1 line.

**No requirement was amended by this run.** 🔴 **`SAL-12` is uncited for a ninth
session.** `DM-07`'s competitor list is unchanged. 🔑 The standing absences hold —
no register row covers the **order-to-Mexal price breakdown**, **Lead or Contact
migration**, **note capture** or **template editability** — and 🆕 **none covers
a client-side run of the invoice and incassi jobs** either.

## 73. Update 2026-10-29 — the release reached production, production now talks to Mexal for real, the client delivered the Lead file on the day he promised it, and three new faults opened

Nightly sweep, watermark **2026-10-28T22:00Z**. One day. **No client meeting**,
a busy mail day, three Slack surfaces live, and five commits that moved every
branch that matters.

### The release landed

🟢🔑 **`UAT` and `Prod` both moved, for the first time since 26 October.**

| Commit    | Time (CET) | What                                                                                                |
| --------- | ---------- | --------------------------------------------------------------------------------------------------- |
| `882f53c` | 12:30      | _"fix match fattura con id righa"_ — the invoice/rate match moved off the date and onto the line id |
| `cd8dc4c` | 14:30      | _"deploy on prod"_                                                                                  |
| `8f039ce` | 16:50      | **PR #118**, `DevMain` → `UAT`                                                                      |
| `7905945` | 16:51      | **PR #119**, `UAT` → `Prod`                                                                         |
| `7f648a8` | 18:03      | _"abbilitato le integrazioni mexal"_ — documentation only; the enabling happened in the org         |

🔑 **The date-versus-id bug is the one Aurel Mrruku described as he found it**,
Slack 12:27–12:29 CET: _"avevo un bel bug su pienissimo … il problame di prima
non era legato al contatto ma alla data fattura … si faceva il check sulla data
di scadenza non con l id --- ed ero sicuro di averlo cambiato --- **ma a quanto
pare no**."_

🟢🔑 **And production reaches Mexal.** The `MexalToken` was entered on the Prod
principal and a read-only article search returned HTTP 200 with data (§#267).
🔑 **The consequence is not administrative**: from now on a customer or order
created in production sends to Mexal for real, so **a test order in production
is a real Mexal document** — and nobody has said who cleans those up.

### The client met his commitment, with his own voice

🟢🔑 **`lead-da-importare.csv` arrived at 09:27:06Z**, from **Sabatino Rinaldi
himself** (§#290). Elisa Migliano's written _"entro domani"_ of 28 October meant
Thursday 29 October, and the file came that Thursday morning. **Both halves of
the migration data are now delivered** — Referenti V2 on 28/10, Lead on 29/10.

🔑 **It is the first message in his own words to reach this mailbox.** Every
earlier reference to him was a relay: Elena Spini's report of a DM, Fabrizio
Paganelli pointing at him, a name on an invitation.

🟢🔑 **And it settles a problem the 28/10 record had opened.** He states the
`Lead from Zoho = TRUE` decision unprompted, attributes it to a phone call with
Elena Spini, and gives the operational reason himself — _"i commerciali sanno
che non sono da lavorare (per il momento)"_ — so §#295's _"the client has not
been told"_ no longer holds. 🔴 **The field still does not exist, and the file it
must mark is now in hand.** It has to be built before the load.

⚠ **Two rounds of correction and no verification.** Aurel Mrruku asked for the
special characters to be stripped and the file as Excel; the reply at 13:08:02Z
was _"Credo che adesso sia corretto"_. **"Credo" is not a check**, and neither
file was opened — they hold real Lead records.

### Three new faults, and one of them answers an old question

🔴 **§#298 — a WooCommerce bundle order from a new customer never reaches
Salesforce.** The client reported it without a symptom (_"c'è qualcosa che non mi
torna"_) and asked for a call; the diagnosis came from Elena Spini after she took
it, with integration log `a05MA00000GsbhJYAR` in the **UAT** sandbox. 🔴 **The log
is unread.** 🟢 The 30 October WooCommerce session was widened to cover it.

🔴🔑 **§#289 failed a third time, after the release — and that is the finding.**
Same flow, same error, same production org, 07:29 org time. 🔑 **So
`Asset.QR_Id__c` does not exist in production** — a question these records have
carried as unreachable since 26 October, now answered. 🔑 **And it is not
release-induced**: a second release landed the same day and the flow fails
identically, because the flow lives only in the org and no deploy touches it.
⚠ **Three notifications in three days have produced no recorded action.**

🔴 **§#301 — a ROMI checklist new to these records leaves three production steps
unticked.** `Manual Steps Pienissimo`, last modified 15:06:07Z: the
`ParticipantDocumentRequestTrigger` subscriber has no production user, the
WooCommerce default agent is not set in Prod, and **the nightly Mexal jobs are
unticked for both environments** — corroborated by a production inspection the
same day that found no Mexal job scheduled at all. ⚠ **A blank cell is not proof
a step was skipped**, and the org was not opened.

### The client is testing, and asking

🟢 **An end-to-end production test is booked for Tuesday 3 November, 09:30–11:30
CET**, with Elisa Migliano, Fabrizio Paganelli and Sabatino Rinaldi invited
(§#268) — the first test of the production org with the client in the room. 🟢
**He authorized unlimited test orders and waved away the DocuSign cost**,
⚠ with a joke ceiling of _"fino a 10€"_ that is not a budget.

🟡 **§#299 — bundle creation still offers calendar years in `Anno Accademico`**,
`Bundle Type` holds only two values, and the client asked for a 16:9 screen.
⚠ **He did not say what should replace either picklist.**

🟡 **§#300 — tutor training has no plan, and the client asked whether all tutors
should test under his own account.** 🔴 **A shared-credentials proposal, from the
client, unanswered either way.**

🔑 **And a ruling that reached the client the same day it was made**: UI changes
are no longer taken one at a time. The client collects them into a single file —
Marco Montesi's — for one ad hoc release. ⚠ **The release has no date, and this
is not a Change Request ruling**; the client's answer on that regime is now six
days outstanding.

**No requirement was amended by this run.** 🔴 **`SAL-12` is uncited for a tenth
session.** `DM-07`'s competitor list is unchanged. 🔑 The standing absences hold,
and the two new client asks of today — bundle picklist content and tutor
training — **land in the same gap**: no register row covers either.

## 75. Update 2026-11-02 — the stage-sale contract flow became release R0 of a Fase 2 that now has an offer, a calendar and no maintenance line

**Nightly `requirements-check`, watermark 2026-10-30T22:00Z — three days, with no run on 31 October or 1 November.** One Pienissimo meeting, drilled from its full transcript; two new mail messages; three Slack conversations, two of which had been silent; two commits.

### The meeting that was deferred to today delivered

🟢🔑 **[`[ROMI-PIENISSIMO]` - Tema Contratti WooCommerce](../notes/meetings/2026-11-02%20Tema%20Contratti%20WooCommerce.md)**, 09:32 CET, **00:49:50**, with Aurel Mrruku, Elena Spini, Elisa Migliano and Fabrizio Paganelli. 🔴 **Sabatino Rinaldi absent.** It is the meeting [#304](open-items.md) was deferred to on 30 October, and it answers most of what that row left open.

**The flow, designed on the call.** WooCommerce order → Salesforce → Mexal; **when Mexal returns the order id**, Salesforce generates the contract PDF and an automation sends it through DocuSign; the signed copy comes back and is tracked. Order statuses are untouched, because they move on the scadenzario. The build is **a second PDF template pointing at the Order instead of the Quote** — today all generation reads the Quote — plus 🆕 **a resend button visible only after a failed send**. Aurel Mrruku sized it at _"2 3 4 giorni"_ plus testing and a separate production release, _"stiamo parlando di una settimana"_.

🟢 **The payment-timing question is settled.** Elisa Migliano closed it: WooCommerce only forwards orders in state `completato`, so _"Se ti passa [a Mexal] vuol dire che il cliente ha già pagato"_.

🟢🔑 **The Performance Plus tranche problem was routed around rather than solved.** The bundle component does not explode `numero di tranche` and will not be changed. Fabrizio Paganelli offered twelve bundle-only Plus codes instead — **one per tranche, none carrying a tranche count** — and Aurel Mrruku took it: _"funziona. Non devo fare nessun intervento a livello di bundle."_ He then verified on screen, against the client's existing `PLUS_B01`, that a bundle-true product is already excluded from the standard Plus offer. **So no Salesforce change is needed for this part at all**, and 🟢 **the twelve codes were created the same morning** ([#48](open-items.md)) — Fabrizio Paganelli at 09:31:40Z: _"ho creato i 12 codici prodotto per PPLUS da utilizzare solo nei bundle. Se vuoi puoi già importare. **Non dovremmo creare nuovi codici prodotto.**"_

🔑 **A domain rule stated for the first time: there are no mixed bundles.** _"in un bundle c'è solo la P+ … oppure ci sono solo i corsi, non facciamo bundle misti."_

### It is chargeable work now, and it is the first application of the margin ruling

🔴 **Elena Spini declared it Fase 2 on the call, with the client in the room** — _"questo però deve passare come primo rilascio della fase due, perché io queste giornate poi le devo mettere da qualche parte. Noi abbiamo già finito tutte le giornate possibili immaginabili."_ Fabrizio Paganelli accepted. See [the decision](../notes/decisions/Decision%20-%20stage%20sale%20contracts%20are%20release%20R0%20of%20Fase%202.md).

🟢 **It is the first time Gianpaolo Motta's 26 October ruling has been applied to anything, and the first time it has been said to the client.** It had been applied to nothing for a week.

⚠ **The scope the client agreed to may be narrower than the scope priced.** His full sentence was _"Sono d'accordo che lo devi aggiungere **solo per la parte della Plus corsi**"_; both Fase 2 documents price R0 for standard courses **and** Performance Plus. Nobody raised the difference.

🔴 **Nothing is confirmed in writing.** A solution document or blueprint addendum is owed to the client **Wednesday 4 November** — Aurel Mrruku's reason being _"non vogliamo cadere gli stessi errori di prima"_.

🔴 **And the two mechanisms the 30 October decision rested on were never mentioned.** The signature gate was replaced by a status flag and a chasing report; fifty minutes of design discussion did not come back to either. **Still no field name, no report owner, no cadence.**

### Fase 2 has an offer, a calendar, and a contradiction

🟢🔑 **`Pienissimo Offerta Fase 2` exists** — created by **Andrea Galotto** at 09:21Z on 2 November, last touched 14:45Z, beside Elena Spini's `Pienissimo_Project_Plan_Fase2` updated 09:40Z. Read in full: [the Fase 2 offer](../notes/The%20Fase%202%20offer.md).

**Six releases to 26 March 2027**: Analisi (Dec), **R0 Contratti da palco (Nov, before Pienissimo Live 24-26/11)**, R1 Info Point e biglietti (15/01), R2 Note di credito e Ri.Ba. (12/02), R3 Eventi multi-edizione (26/02), R4 Pienissimo Pro → Zoho (12/03), R5 Integrazioni e notifiche (26/03). Every release carries one free month of post-go-live support.

🆕🔑 **Fase 1's dates are in a client-facing document for the first time**: _"go-live tecnico **09/11**, migrazione dati **12-13/11**, avvio operativo su Salesforce **16/11**"_. 🆕🔑 **And a deadline nobody here had: _"Approvazione Fase 2 entro il 13/11"_** — the same morning as the data handover. 🆕 **Event dates**: Pienissimo Live **24-26/11**, Academy **19-21/01**, Camerieri e Venditori **06/04**.

🔴 **The two decks disagree on the day count by a factor of two** — the offer says `150 giornate`, the project plan totals `58 - 78`. Both were touched on 2 November, both are client-facing, and nothing reconciles them.

🔑 **Items ROMI had ruled on internally are now written into a client document.** [#269](open-items.md), blocked internally on 27 October and never communicated, is R1's _"Comunicazioni mirate"_ at 15 January 2027. [#272](open-items.md) gains its first specification — _"notifica al tutor e al commerciale di riferimento 15-30 giorni prima della scadenza"_ — in R5 at 26 March. The edition-move work of [#291](open-items.md) is in R1. 🔴 **And the Ri.Ba. territory is R2 at 12 February 2027, while [#212](open-items.md) is still an unfixed defect in production** — twenty-first night.

🔴🔑 **Neither document prices maintenance, and the client was told on the same day that one does.** Elena Spini on the call: _"C'è anche la parte di maintenance nella proposta"_. Aurel Mrruku sized it to the client as _"quei **8 ora al mese**"_ — against the **three to four days a month** he had written on 30 October. ⚠ Nobody reconciled the two, and the client has heard the lower figure. [#308](open-items.md).

### The discount defect is fixed, deployed and committed

🟢🔑 **[#287](open-items.md) is closed on the facts.** Aurel Mrruku read UAT integration log `a05MA00000GwEO4YAN`: order `00016059` at quantity 4 was **rejected by Mexal** with _"6001 - Il valore dello sconto supera il prezzo unitario"_, because `sconto` carried the per-unit discount multiplied by the quantity. **Mexal itself settled the question the record had carried as gating for six nights.** `resolveLineDiscount` no longer multiplies; deployed to **UAT** and **production** (`MexalIntegrationTest` 59/59) and **committed to `DevMain` as `d4c2082`** at 17:48:57 CET. 🟢 **No production order was affected** — no line with quantity above 1 and a list price had been through the integration.

🔴 **Order `00016059` has not been resent.** It is still `Failed` with no Mexal number; a successful Mexal document is the only end-to-end proof. ⚠ **And a latent failure travels with the fix**: `MexalIntegrationTest.schedulerRegistersTheNightlyJob` fails wherever a job named _"Mexal Sync - Nightly"_ exists — true in UAT today, and true in production the moment [#301](open-items.md)'s nightly jobs are scheduled.

### Two migration changes, and the Referenti gap a fourth time

🆕 **The production load gains a pre-load.** A full load costs _"3-4 ore"_, so Aurel Mrruku asked to bring the product registry, accounts and contacts forward and make 12-13 November a delta only — _"così io ho un buffer di qualche giorno"_. Fabrizio Paganelli will deposit a refreshed _"versione produzione"_ interface file; ⚠ **the window is "Wednesday, Thursday or Monday" and no date was agreed.** [#310](open-items.md). 🟢 The product registry is **stable**; 🔴 accounts are not. 🟢 Confidence in the order load is high — the stated risk is **duration, not correctness**.

🔴 **The Referenti tracciato missed its 2 November date**, and Aurel Mrruku believed it had arrived until Elena Spini corrected him on the call: _"I lead li ha mandati, i referenti mancano."_ **Fourth consecutive record.** 🔑 **And the Lead file delivered on 29 October is still not loaded into production** — _"però gli devo caricare in produzione adesso"_. 🆕 New date: **Wednesday 4 November 09:00-09:30**, promised by **Fabrizio Paganelli for an absent Sabatino Rinaldi**. 🆕🔑 **A second, later extract is now expected** on top of it. [#290](open-items.md).

### A criterion nobody had written down

🆕🔑 **Salesforce decides whether a Mexal article is active from `gruppo merceologico`, not from Mexal's `annullato` flag** — in both UAT and production, as a first-load arrangement. Switching to the flag is **a production release, not a setting**: _"in ambiente [U]AT si fa in un minuto, in produzione quel minuto diventa 2 ore"_. 🔴 **Fabrizio Paganelli owes the date**, accepted the action, and offered **1 February 2027** while disclaiming it as _"una data a caso"_. [#309](open-items.md). 🟢 His worry that cancelling products in Mexal would block invoicing the open Mexal orders is answered: he touches nothing in Mexal.

### Licences, answered

🟢🔑 **Twelve Salesforce licences in total**, with the allocation walked on screen: **7 commerciale/tutor · 1 amministrazione · 1 marketing · 1 PL/digital = 11**, and of the two left **one is ROMI's own** working licence. 🔴 **Demand already exceeds supply** — Rebecca and Giordano both want one — **and the answer was to share accounts**, which is the pattern [#300](open-items.md) refused in substance five days ago. ⚠ **Elisa Migliano objected and was not answered.**

### The build moved on a branch nobody has merged

🟢 **`DevAnita30` gained `b0e69c5`** (Anita Aga, 14:21 CET): the Mexal customer create is now wrapped in error handling that **logs the failure and returns it instead of rethrowing** — the diagnostic that was missing on 28 October ([#296](open-items.md)) — plus an `Azienda_Precedente__c` lookup filter restricting the reference to record type `Azienda`.

🔴 **And the `Agente` permission set changed in both directions**: it **gains** Apex access to `MexalCustomerCreateService` and `AnticipayAccountService`, both external credential principals, and read on `UserExternalCredential` — so a salesperson's own click can now reach Mexal and Anticipay, which **no meeting, mail or message asked for**. It **loses** editability on `Account.Agente__c`, `Opportunity.Categoria__c`, `Sottocategoria__c` and the five UTM fields. ⚠ Locking `Categoria__c` points the opposite way from [#265](open-items.md), unmoved an eleventh day. [Detail](../notes/objects/The%20Agente%20permission%20set%20gained%20Mexal%20and%20Anticipay%20access.md).

🔴 **All of it is on a branch with no PR**, with `Lead_from_Zoho__c` ([#295](open-items.md)) still stranded there, **the day before the client's permissions walk**.

### The marketing flow, and what is still silent

🟢 **The marketing group DM broke its silence.** Fabrizio Mastracci has _"quasi terminato"_ his flow update and promises **a written recap of the logic it handles** — the first anyone has offered. 🔴 **He is blocked on test data**: _"Mi servono dei record puliti, anche 4-5 vanno bene"_, and the only offer on the table is the **3 November client test orders, in production against a live Mexal**. [#311](open-items.md). ⚠ Which flow this is was not stated, and is marked uncertain rather than guessed.

🔴 **`#tproj-pienissimo` is silent again.** 🔴 **The dev group has still not replied to any nightly report** — the 30 October post stands unanswered and no human has written in the channel since. ⚠ **Fathom returned nothing a thirtieth run.** The canvas is **unchanged since 20.08.2026, 74 days**.

🔴 **Zoho CRM expired on 31 October and no source in this window mentions it** — a thirteenth run with the question unasked, two days after the fact. 🔴 **[#285](open-items.md)'s change-request mechanism is still applied to nothing**, although R0 is the first scope decision that could have used it. ⚠ **`SAL-12` uncited a twelfth session.**

---

## 74. Update 2026-10-30 — the fault behind yesterday's report did not exist, go-live is confirmed with the whole import collapsed into one pass, and the project has been told its margin is gone

Nightly `requirements-check`, watermark **2026-10-29T22:00Z**, one day. **Two
meetings drilled, one gating item withdrawn, seven opened.**

### The withdrawal

🟢🔑 **[#298](open-items.md) was never a fault.** Aurel Mrruku opened integration
log `a05MA00000GsbhJYAR` on screen in the 10:01 internal call: _"**Ha già fatto
tutto, ha già creato l'ordine**"_ … _"ordine Wcommerce ordinato. **Fatto il 29.**"_ Elena Spini, who had reported it, accepted the correction at once —
_"Response non era 200, non era l'errore … **Che scema.**"_

🔑 **Three premises of the 29/10 record were wrong.** The order reached Salesforce
on 29 October with its number and status `Ordinato`. The customer was **not new**:
the account and contact were **created on 20 October** by `amministrazione`,
against Fabrizio Paganelli's account of entering all-new data — _"non è vero perché
[Salesforce] non ti lascia mentire"_. And there were **four** test orders, not one.

🔴 **The real problem is findability.** The client could not locate his own orders;
Elena Spini had spent ten minutes on the phone trying to get him to sort the list.
The remedy named — **a WooCommerce list view on Orders** — ⚠ **is not built and has
no owner.**

🔑 **A populated response body was read as an error, escalated as a client-facing
fault, and carried in these records as gating for a day. The cost was one unread
field**, and the org was not opened on 29/10 to check it. The #296 pairing that
rested on it falls away; `a05MA00000GqqcPYAR` is still unread.

### The plan, published

🟢🔑 **`#tproj-pienissimo` broke a long silence with a full status report at 15:30
CET**, and it is the densest source of the sweep.

|                   |                                                                                                                           |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------- |
| Go-live for users | **16 November**, confirmed, as the client proposed                                                                        |
| Final data import | 🆕 **13 November, a single pass** — _"non più in due momenti, perché le prove in UAT sono andate bene"_                   |
| Days to finish    | **15**, down from 26 — the 10 migration days absorbed                                                                     |
| Red flag          | 🔴 **_"Margine finito"_** — Gianpaolo Motta, 26/10: the project can absorb nothing more, so everything new goes to Fase 2 |
| Positive news     | _"Nulla questa settimana."_                                                                                               |

🆕🔑 **The single-pass import is the consequential line.** A two-stage plan existed
to de-risk the load; the risk has been retired on the strength of **one** successful
sandbox rehearsal, three days before go-live, with ⚠ **no rollback recorded** —
7,721 orders and their chain, 10,806 invoices with 15,492 scadenze and 32,294
lines, the Lead file and a Referenti tracciato that has not arrived.

### The discount, reported closed

🔴🔑 **[#287](open-items.md) is now worse than unfixed.** The same recap: _"Il 26/10
con Fabrizio P. e Mirko **abbiamo chiuso la logica degli sconti verso Mexal:
passano a valore sulla riga, divisi per la quantità**."_

🔑 **That ruling is exactly what this record has said the requirement is** — and
**the inverse of what the code does**. `resolveLineDiscount` still multiplies by
`Quantity`, fifth night, after two production releases. 🔴 **Reported as _closed_ to
the whole project group, the status reporting now conceals the defect.** ⚠ _"Closed"_
may mean the specification rather than the implementation, and that reading is
available; a reading in which the shipped arithmetic is right is not.

### The client data, corrected

🔴🔑 **The Referenti tracciato is NOT delivered, and the 29/10 record was wrong.**
Three sources on one day: Elena Spini's 08:16Z mail (_"rimaniamo in attesa del
tracciato dei referenti/contatti"_), the internal call (_"**Io ho chiesto i
contatti, lui ha mandato i lead**"_), and the recap (_"il tracciato dei Referenti
non è ancora arrivato. Lead ok"_).

🔑 So `Referenti Salesforce_V2.xlsx` is **not** the deliverable, and the Lead file
met a commitment ROMI had not made. **Now promised for 2 November.**

### Built, on a branch nobody merged

🟢🔑 **`Lead_from_Zoho__c` exists** — Anita Aga, `0717486`, 15:10 CET, on
`DevAnita30`: a checkbox labelled _"Lead from Zoho"_, on the Lead page and granted
on the `Agente` and `Full_Permission` sets. Three of [#295](open-items.md)'s open
points close. 🔴 **It is on that branch and nowhere else**, and ⚠ **nothing sets
it** — a field that defaults false and is never written is indistinguishable from
no field.

🟡 **[#299](open-items.md) got labels, not values.** `Anno_Solare__c`'s value labels
became `Anno Accademico 2026/2027/2028`; the API values are still `Anno Solare
NNNN` and still single calendar years. ⚠ **Nobody has shown the client.**

### Seven new items, five from one client call

The 30 October `Connessione WooCommerce` session placed live orders and watched
them through to Mexal.

- 🔴 **[#302](open-items.md)** — WooCommerce binds orders to the wrong company **by
  email**; one customer can hold several premises with different VAT numbers on one
  address. Agreed to key on **partita IVA**; ⚠ no code change in the repository.
- 🟢 **[#303](open-items.md)** — the plugin kept the opportunity id in cookies and
  sessions for **30 days** across completed purchases. Sabatino Rinaldi shipped the
  fix during the call; ⚠ thirty days of possibly mis-attributed orders were not
  swept.
- 🔴 **[#304](open-items.md)** — **no contract is generated for stage sales**, and
  ~**€20,000** impulse purchases cannot be held for a signature, so **no prior
  digital signature is required**: a status flag and a chasing report replace it.
  🔴 **Neither exists.** Own meeting 2 November 09:30.
- 🔴 **[#305](open-items.md)** — **Anticipay does not answer in UAT** for test data
  or for **San Marino**, the client's own jurisdiction, so no full new-customer test
  cycle is possible there. The workaround removes the very path the client reports
  faults on.
- 🔑 **[#306](open-items.md)** — the Woo order number must print on the Mexal
  document for invoice matching. **Kreosoft named the field in four minutes: `nota`
  lato API.** Client-sized at half an hour; not built.
- 🔴 **[#307](open-items.md)** — the Lead file's masked `XXXXXXXXXXX` VAT values will
  trip the duplicate rules, so they will be switched off **for the import**. 🔴 **No
  re-enable step exists anywhere.** ⚠ The consent flags also arrive uniformly
  `true`, by the client's own instruction.
- 🔴 **[#308](open-items.md)** — **maintenance was omitted from the Fase 2 estimate
  already sent.** Aurel Mrruku expects 3–4 days a month and warns a retained day is
  not priced like scattered hours. 🔑 **The Andrea is Andrea Galotto.**

### People and answers

🟢🔑 **[#300](open-items.md) is answered on both counts and the shared account is
refused in substance** — _"Anche gli altri tutor avranno un'utenza dedicata e
profilata"_. Permissions walk 3/11 14:30, Marco Montesi off admin 4/11, training
5/11 or the week after. 🔴 Licences unconfirmed, 🔴 nobody knows how many tutors
there are, 🔴 and a question is back with the client.

🔴🔑 **Rexhina Hysi is off the project full time** — _"Regina ormai è su un altro
progetto full time"_ — leaving **Anita Aga as the only developer**, seventeen days
from go-live. 🔑 A reassignment, not the departure earlier runs read. Her two
branches remain unmerged and unowned.

### Unchanged

🔴 **[#212](open-items.md)** an eighteenth night, in production · 🔴 **[#265](open-items.md)**
an eighth day · 🔴 **[#289](open-items.md)** — no fourth failure notification arrived
today · 🔴 **Zoho expires tomorrow** and nobody has asked whether a contract exists
past it, a twelfth run, with go-live seventeen days after · 🔴 **[#285](open-items.md)**'s
CR mechanism applied to nothing, a sixth day · 🔴 **`DevMain` did not move**; all of
today's work sits on `DevAnita30` with no PR · 🔴 **the dev group has not replied to
a nightly report in forty nights**.

**No requirement was amended by this run.** 🔴 **`SAL-12` is uncited for an eleventh
session.** `DM-07`'s competitor list is unchanged. 🔑 The standing absences hold, and
**five new ones join**: no register row covers WooCommerce customer identity,
contract generation for WooCommerce orders, the Mexal order header note,
duplicate-rule handling for migration, or Fase 2 maintenance.

## 76. Update 2026-11-03 — the whole chain ran end to end in production, and everything around it broke

**Nightly `requirements-check`, watermark 2026-11-02T22:00Z — one day, the densest in the project record.** Two meetings, both drilled from their full transcripts: a **02:49:39** end-to-end production test with the client, the longest session the project has, and a 00:36:20 ROMI-internal drafting session. Nine mail threads moved, three Slack conversations, and the R0 specification went to the client a day early. **Seventeen new items, #312 to #328.**

### 🟢 The chain works in production

🟢🔑 **[`[ROMI-PIENISSIMO]` - Test e2e PROD](../notes/meetings/2026-11-03%20Test%20e2e%20PROD.md)**, 09:31 CET, **02:49:39**, Aurel Mrruku, Elena Spini and Fabrizio Paganelli — who **joined 25 minutes late having forgotten it**. 🔴 Sabatino Rinaldi absent again, Elisa Migliano unable to join.

**Fabrizio Paganelli drove it himself from his own user**, and the whole path completed: account → opportunity → quote with two tranche → PDF → sent for acceptance → **DocuSign, the real connector, signed** → quote `Firmato` asynchronously → **Salesforce order 113** → `Mexal Integration Status = inviato` → **Mexal order `OC155` with the discounts applied correctly** → invoice issued, payment condition code 20 → **new Mexal customer created, fiscal residence RSM** → invoice synced back into Salesforce unpaid, with its due date.

🟢🔑 **This is the first demonstration of the full Salesforce → Mexal → invoice path in production**, and Aurel Mrruku had never tested a discounted order before — _"incrociamo le dita che va tutto su Mexal perché non avevo mai fatto un test con lo sconto"_. It reconciled.

### 🔴 And almost everything around the chain did not

🔴🔑 **Anticipay times out in production** — the P.IVA call waits 120 seconds and gets nothing ([#312](open-items.md)). **Anticipay had confirmed production in writing**: _"ha detto confermo, tutto ok, portate direttamente in produzione"_. The pointings are theirs, not ROMI's — _"Sono loro che danno i puntamenti"_. Fabrizio Paganelli phoned Andrea live; no deadline, no update by end of day. The session continued without it. 🔑 **This answers a question carried as unreachable for weeks, the wrong way.** 🔑 **And what Anticipay is was stated plainly for the first time**: not a validation but a lookup — a result only for an Italian P.IVA it can find, _"fallisce sempre"_ otherwise, **only on an account's first order**, and a failure never blocks the order.

🔴 **Production could not be cleaned.** Aurel Mrruku cleared about twenty records but **orders would not delete** — _"non hai i permessi perché abbiamo fatto in modo che non puoi cancellare gli ordini"_ — and the accounts are held by the orders ([#315](open-items.md)). Fabrizio Paganelli asked again by mail at 14:04Z, because he will not start the real configuration until the test rows are gone.

🔴 **The UAT mappings cannot be moved, and it cost the client a day's work.** Sending the quote failed on _"mappatura mancante"_ — 🟢 the guard worked. But the mappings cannot be migrated: production events and editions have different ids and **there is no external id to join on** — _"Se avessi un ID esterno l'avrei fatto in 10 minuti"_ ([#320](open-items.md)). Fabrizio Paganelli: _"Però è un lavoro cinese. Io l'avevo detto che era una cosa che non dovevamo rifare"_, and twice, half in jest, that he would invoice ROMI for the hours.

🔴 **Twelve minutes after the call ended, production emailed the client to say his tickets were ready** — for an order whose assets were still `ordinato` and whose tickets do not exist ([#313](open-items.md)). Elena Spini diagnosed it the same hour: **the event link had reached `pronto`**. Clicking the buttons lands on the community showing _"Non ci sono biglietti disponibili per questo account."_ She promised the client an answer; none was sent.

### 🔑 The product registry, counted from the org

**1093 products** are loaded in production, about **500** carrying the value that activates them. 🔑 **The activation criterion of [#309](open-items.md) is now confirmed from a live inspection** — Aurel Mrruku: _"sul campo, non su `annullato`, ma sull'altro"_; Fabrizio Paganelli supplied the name, **`gruppo merceologico`**.

🔴🔑 **And that item's risk has already materialised.** Fabrizio Paganelli had set the whole `blow` code family to the wrong value, activating it by accident: _"Ho sbagliato io. Li ho messi a S, invece dovevo metterli a N"_ ([#327](open-items.md)). Correcting Mexal is not enough — Aurel Mrruku must delete and re-insert, because **the nightly refresh and the API integrations are deliberately switched off in production**: _"non voglio spaccare qualcosa adesso perché dobbiamo fare dei giri completi, poi alla fine devo abilitare gli API."_ Elena Spini pushed to enable them and was overruled. 🔑 **So the product synchronisation flows are off by decision, not oversight** — another standing question answered.

### 🆕 Four layout and field changes, and one real requirements dispute

🆕 **`importo netto`** — a line total, quantity × net price, because a tutor on the phone cannot see one and computes it _"con la macchinetta"_; `nuovo prezzo` becomes `prezzo netto` ([#316](open-items.md)). 🆕 **The payment-condition description is obscured and becomes `note preventivo`, enlarged** ([#317](open-items.md)) — Fabrizio Paganelli demonstrated tutors writing bespoke instalment plans into it, and Aurel Mrruku's verdict was _"E buona fortuna poi con le fatture"_. 🆕 **`data competenza` → `da data ordine` / `a data ordine`**, asked _"74 volte"_, agreed once and reversed ([#318](open-items.md)). 🔴 **`data invio biglietto` is missing from the campaign page in production and Aurel Mrruku has no field permission on it himself** — _"Devo fare per forza un rilascio"_ ([#319](open-items.md)).

🔴🔑 **The substantive dispute was the asset states.** Fabrizio Paganelli: _"noi abbiamo tre step. Arriva l'ordine, è ordinato. Poi dopo l'ordine io lo fatturo, diventa fatturato"_ — against a build in which an asset is `ordinato` until the invoice is **collected**, with no `fatturato` at all. 🔑 **His concern was reporting, not accounting**: whoever pulls a list of available assets cannot tell an invoiced-not-collected one from an untouched one. 🔑 **The technical obstacle is real** — an asset is not an invoice line, several assets hang off one order line, so no one-to-one link exists.

🟢 **It was closed by mail the same afternoon, in ROMI's favour.** Aurel Mrruku left for another call, Fabrizio Paganelli phoned Rebecca, and at 12:37 CET wrote: _"mi sono confrontato con Rebecca per gli stati dell'asset. **Va bene così come impostato ad oggi.**"_ **The label stays and nothing is built on the asset** ([the decision](../notes/decisions/Decision%20-%20asset%20states%20stay%20as%20built%20and%20the%20ordinato%20label%20is%20not%20renamed.md)). 🆕 **What survives is an order-level `fatturato` status driven from Mexal, independent of payment** ([#314](open-items.md)) — ⚠ **agreed knowing it is imperfect**: it keys on all order lines, so a partially invoiced order shows nothing, and Fabrizio Paganelli said so — _"E dopo diamo un'informazione distorta lo stesso"_ — and it was adopted anyway.

### 🟢 Users, licences and two closed questions

🟢 **Seven agent users were provisioned in production** and four had verified by the end of the call; links expire after 72 hours ([#300](open-items.md)). 🔴 **Note where: production, not a test environment**, against the 30 October undertaking, and nobody reconciled the two.

🟢🔑 **Marco Montesi is off System Administrator a day early** — Elena Spini told him at 17:20Z that his user now carries the **Agente** profile and that _"i campi sincronizzati con Mexal non sono più editabili manualmente da layout per preservare la coerenza dell'integrazione"_. 🔑 **That is the first evidence the `Agente` field-level changes are in a live org**, and the first documented rationale for them. ⚠ **It says nothing about the Apex half** — the new access to `MexalCustomerCreateService` and `AnticipayAccountService` that no meeting ever requested.

🟢🔑 **The shared-account pattern was proposed again and died within hours.** Because Marco Montesi has no agent code, the call's answer was that he use the `segreteria` user, readable only by Martina and Elisa Migliano; Fabrizio Paganelli's own comment was _"Che casino, che casinisti che siamo"_. **Elena Spini objected and prevailed.** 🔴 One of the seven agents ceases his engagement on **31 December** and the licence must be reassigned ([#324](open-items.md)).

🆕 **Training has dates**: **Monday 9 and Wednesday 11 November, 11:30-13:00**, 1.5-hour sessions, awaiting Marco Montesi's confirmation with the tutors. ⚠🔑 **Monday 9 November is the technical go-live and Wednesday 11 is the eve of the data migration. Nobody noted the collision.**

🟢 **Two standing unknowns closed.** The **Salesforce My Domain stays unchanged** — Fabrizio Paganelli refused the customisation because tutors who have configured their key would have to regenerate it ([the decision](../notes/decisions/Decision%20-%20the%20Salesforce%20My%20Domain%20stays%20unchanged.md)). ⚠ **But a different domain is still owed by the client and nobody could say what it is for** ([#323](open-items.md)).

### 🔑 R0 is specified in writing, a day early — and the document is narrower than the work

🟢🔑 **[The stage-sale contract functional analysis](../notes/The%20stage%20sale%20contract%20functional%20analysis.md)** went to Fabrizio Paganelli, amministrazione and Sabatino Rinaldi at **18:00:14Z**, against the Wednesday 4 November deadline [#304](open-items.md) carried. **Seven functional requirements, four open points, release 18 or 19 November, confirmation due 5 November**, and 🆕 **a new meeting Thursday 5 November 12:00-12:30** to close the open points.

🟢 **Paper and electronic are separated at last**: `contratto informatico` is **the Salesforce Contract record**, and it applies **to Performance Plus only** — **RF7**. 🟢🔑 **And the scope worry of 2 November is retired.** In **[the internal follow-up](../notes/meetings/2026-11-03%20Follow-up%20Interno.md)** Aurel Mrruku opened believing only Plus generates a contract, Elena Spini challenged him, and **he checked the 2 November transcript himself**: _"il contratto lo vuole per tutte le vendite da palco, quindi sia per i corsi sia per la plus."_ **So pricing courses and Plus in R0 matches what was agreed.**

🟢 **The status flag finally has an owner and a date** — **OP-2**, owner **Fabrizio Paganelli**, due **5 November** — and it was pushed to the client deliberately: _"cacchio ce ne dobbiamo fare noi, ce lo dobbiamo dire loro."_

🔴🔑 **But the chasing report was deleted, not forgotten.** It stood in the draft as Open Point 5 — _"Cliente che non firma … solleciti senza blocchi"_ — and **Aurel Mrruku had it struck**: _"toglili pure di tutto che poi là non finiamo mai."_ **So the report half of the 30 October decision is now out of scope, and the client has never been told it was ever in.**

🔴 **Three further pieces of scope were discussed and left out of the document.** The **product check in RF1** — _"non tutti i prodotti che arrivano da WooCommerce devono generare un contratto"_, whose absence Elena Spini noted before sending. **Two PDF templates rather than one** ([#326](open-items.md)), confirmed by Aurel Mrruku and then deleted because it had never been raised with the client. And the **DocuSign return-trigger rewiring** ([#322](open-items.md)) with the **bundle Plus classification** it needs ([#328](open-items.md)).

🔴🔑 **R0 is sized at 6-7 days for all of it, and Aurel Mrruku does not believe it.** _"Ho la paura che abbiamo messo davvero poche giornate … Sai quanto mettevo per un template? **da 10 a 15 giorni**"_, _"2-3 giorni"_ with AI. Elena Spini: _"**E non posso chiedere più i giorni, mi sa che già m'ammazzano.**"_ 🔴 **And he has nobody to share it with** — _"c'ho un sacco di progetti che sono partiti adesso … e il lavoro lo devo fare io. Amen."_ ⚠ The colleagues he names are transcribed as "Regina", "Ana" and "Sara" and the attribution is **uncertain**.

🔑 **The DocuSign problem is the sharpest of them.** Today a trigger resolves the signed document to an Opportunity and a Quote and sets the quote to `Firmata`; **an order has no Quote**. _"Ogni volta che ci arriva un documento da DocuSign dobbiamo capire se quel documento fa parte a un ordine oppure fa parte di una quota. E qua sarà un bagno di sangue perché non l'ho mai fatto."_ 🟢 **One piece of luck**: _"meno male che non abbiamo usato il preventivo standard"_ — the custom quote object is what makes the order path possible at all.

⚠ **And the payment-timing claim of 2 November was withdrawn.** Aurel Mrruku struck Elisa Migliano's sentence from the draft: _"Non è detto … **Noi non ce l'abbiamo l'informazione** … lo sappiamo a mezzanotte."_ The order-state rule stands — card completes immediately, **transfer sits in `Sospeso` until amministrazione confirms** — but ROMI does not hold the payment fact.

### ⚠ Fase 2, and the governance that will settle it

⚠ **The 150 vs 58-78 discrepancy is known to ROMI and unresolved.** Aurel Mrruku: _"Sai cosa faranno qua? Metteranno una media o il 58?"_ Elena Spini: _"lo scopriremo."_ **Not an oversight nobody noticed.**

🆕🔑 **The route was fixed on the e2e call.** **Andrea Galotto** — ROMI, sales side — told Elena Spini to do a pass with the project's owner before a direct call with **Daniela**. Agreed: **Elena Spini and Fabrizio Paganelli review the activity list first**, which Elena Spini says is already defined, then **Andrea Galotto and Daniela take the quote and the numbers**. ⚠ Daniela appears to be Pienissimo-side, since Fabrizio Paganelli undertook to brief her — **inferred, not established**.

🔴 **The maintenance line is unchanged.** Nothing on 3 November added one, mentioned one or revisited the figure. **Ten days to the 13 November approval deadline**, and the client has heard _"quei 8 ore al mese"_ against three to four days a month.

### 🔴 What the client said about the state of it

> _"rifacciamole queste test perché, come hai visto, anche oggi **mancava la metà delle robe**"_

> _"Dobbiamo secondo me **rivedere la Performance Plus, i pacchetti**, cioè sono cose importanti queste."_

🔴 **Performance Plus and the bundles have not been tested at all**, and a further session with **Rebecca** is owed on the asset labels and the invoicing logic. 🆕 **The continuation is Wednesday 4 November 14:30-16:00**, capped at 90 minutes on Aurel Mrruku's insistence; Elena Spini is unavailable, so **Aurel Mrruku and Fabrizio Paganelli continue alone**. 🔑 **Fabrizio Paganelli also owes the data tracciati tomorrow morning** — _"Vi devo dare tutti i tracciati dati"_ — which corroborates the 4 November 09:00-09:30 Referenti slot.

🔴 **Still owed to production by Aurel Mrruku, in his own words**: _"Mi mancano la community, le note, alcuni layout."_ 🟢 **He brought the community up during the day**; the Notes object and the layouts are not released. 🔴 **The full order synchronisation to Mexal has never been run** — only the last five days ever have, and the whole set takes about five hours ([#321](open-items.md)). 🔴 **And the Mexal order header note of [#306](open-items.md) is still not built**, four days after Kreosoft named the field, though its purpose is now specified: the invoice must carry the quote reference and the Mexal order number.

**No requirement was amended by this run.** 🔴 **`SAL-12` is uncited for a thirteenth session.** `DM-07`'s competitor list is unchanged. 🔑 The standing absences hold, and **seventeen new rows join them** — no register row covers Anticipay availability in production, ticket-send gating, order line states, production test data, quote line layout, quote notes, field labels, the campaign ticket-send date, cross-org mapping migration, the order sync, the DocuSign document routing, the production domain, licence handover, order line due dates, contract templates, registry classification errors, or bundle Plus classification.

## 77. Update 2026-11-04 — the chain ran further than ever and proved it has no reverse gear

Sources: [the 4 November Continuazione Test e2e PROD session](../notes/meetings/2026-11-04%20Continuazione%20Test%20e2e%20PROD.md) (14:28 CET, 01:49:12, drilled from the full transcript), nine mail threads, three Slack conversations, and a production inspection of the Mexal scheduled jobs. Watermark 2026-11-03T22:00Z.

### 🟢🔑 The production chain, divisible

On 3 November the chain was proved whole. On 4 November it was proved **divisible**, which is the result the Performance Plus model actually depends on.

Fabrizio Paganelli drove it again from his own production user, with Elisa Migliano beside him: opportunity → quote (`bonifico fine mese data fattura`) → Academy 2 and Mastery at 10% → **two tranche**, one due 31/12/2026 → quote PDF → sent → **signed through the real DocuSign connector** → Salesforce order `Ordinato` → **Mexal order `OC157`** → **one tranche invoiced, 4.830 €**, discount correct and the e-invoice reference present → invoice back in Salesforce → **manual cash collection registered in Mexal** → `Scadenza Fattura` `pagato` → **only that tranche's asset reached `Disponibile`**, the rest left `ordinato`.

> _"Gli asset sono disponibili perché ho fatturato prima la maschera."_ — Fabrizio Paganelli
>
> _"Ah, è fatturato solo una tranche. Perfetto, perfetto. **Sta funzionando.**"_ — Aurel Mrruku

A second, larger order (five Mastery, ~34.000 €) was then invoiced and collected in full, with the same outcome: _"vai sugli asset per vedere se sono diventati disponibili"_ → _"Disponibili."_ → _"Una meraviglia."_

### 🟢🔑 [#306](open-items.md) is finished — the quote number is on the Mexal document

The array fix went to production before the call: _"Ho avuto tanti problemi su quella nota perché la struttura che ci ha dato lui non andava bene, ma finalmente ho trovato serviva un array … prima di pranzo sono andato in produzione."_ Then it was read off the Mexal screen — _"E hai anche nota. **Vedi nota 07?**"_ → _"Ah, perfetto, perfetto"_ — and off the invoice printed from that order, _"Qui c'è la nota riferimento al preventivo numero del …"_, which is the matching-at-invoicing purpose the client asked for on 30 October. ⚠ The `nota` maximum length is still unrecorded.

### 🔴🔑 And then the reverse, which does not exist

Fabrizio Paganelli asked the question any administrator asks — _"se io mi accorgo che questo incasso l'ho registrato male, cosa facciamo noi? Eliminiamo l'incasso. Questa rata qui che l'avevo chiusa, la riapro"_ — and then did it on screen. The due date reopened. **The asset stayed `Disponibile`.**

> _"se sei andato in incassato noi abbiamo fatto in modo che tu non puoi tornare mai più dietro indietro … è tutto il meccanismo che era con un path, quindi con una via sola in avanti. **Adesso dobbiamo fare in modo che anche se sei incassato tu devi poter tornare indietro se aggiorni lo scadenzario.**"_ — Aurel Mrruku

🔑 **This is the client's monthly banking cycle, not a corner case.** Ri.Ba. goes out on the 20th and closes the rate _"salvo buon fine"_; on the 1st the bank returns which ones were never collected, and the rate is reopened — _"Facciamo in modo automatico quello che hai visto fare manualmente a me adesso."_ So the behaviour demonstrated once by hand arrives **in bulk, automatically, every month**.

🔴 **And the ticket may already be gone**: _"Tu pensi di aver aggiustato la fattura, ma è già partito il biglietto."_ The evening-batch remedy was rejected for the normal case — _"i biglietti non possono essere mandati via ogni sera"_ — and nothing replaced it. 🟢 The exposure is bounded to collections reversed inside the ticket-send window, which is near the event. Routed to **Fase 2** by agreement, with a meeting owed to Elena Spini, Fabrizio Mastracci and Rebecca and **no date** — [#331](open-items.md).

### 🔴 The ticket email fired again, and the diagnosis moved

Mid-test, assets still `ordinato`: _"Qui mi sono arrivati i biglietti. **Sono già arrivati.**"_ So [#313](open-items.md) is **reproducible**, two days running, in production.

🔑 Aurel Mrruku moved the diagnosis off the event-link state and onto **the marketing flow's own filter** — _"Molto probabilmente sta facendo il filtro in modo sbagliato marketing e che non è disponibile"_ — on a version _"fatto un mese e mezzo fa, penso che non l'ha aggiornato"_. ⚠ And a confound that strengthens the case: the mapping's ticket-send date had been set deliberately to **31/12/27**, so the send happened outside any plausible window.

🔴 **ROMI has still told the client nothing, thirty hours after promising to.** Elena Spini asked Aurel Mrruku to write to the client; he declined — _"oggi no, domani faccio dei controlli"_ — and she escalated internally to Fabrizio Mastracci at 18:26 instead, with details owed on 5 November. 🟢 The clean test records [#311](open-items.md) was blocked on **now exist**, created deliberately during this very session, with a marketing test set for 5 November.

### 🆕 Four build requests, all accepted on the call

1. 🔑 **Tranches become mandatory** — [#329](open-items.md). A reversal: _"avevamo detto che puoi fare anche preventivi senza tranche."_ The client's reason is the tutors, _"degli smanettoni \[che\] si dimenticano di metterci le tranche"_, and the enforcement point is **`Genera PDF` refusing when any line lacks a due date**. Aurel Mrruku flagged it as severe and deferred — _"è un po' forte … Ok, siete voi il cliente"_ — then undertook it, and was building it that evening.
2. **The product selection screen** — [#330](open-items.md): horizontal or split layout, a delete icon present on one screen only, wider columns to kill the inner scroll, **a line-total discount in value**, and a quick action to create a Locale from its parent Account. None built.
3. 🟢 **[#205](open-items.md)'s attribution is confirmed.** The client asked for the tranche amount on the order himself; Aurel Mrruku agreed the shape — _"devo fare un collegamento degli item con le tranche, devo fare una formula"_ — and deprioritised it _"se me lo ricordi poi"_, ⚠ with nobody named to remind him.
4. 🆕 **The quote PDF's `allegato B` has no signature field** — [#336](open-items.md). Aurel Mrruku said one was never specified there, then that every test had carried two; the contradiction was left standing. A line-by-line review is owed by Fabrizio Paganelli and Elisa Migliano with **no date**, and `prezzo neto` is misspelled on the client-facing document.

### 🔑 The migration moved, and the Referenti answer reversed five days of record

Three files arrived by mail within fifty minutes of the call, against Aurel Mrruku's closing list (_"account, ordini, contatti"_): `Account Salesforce (rev Agente).xlsx` 15:39Z, `Locali Salesforce.xlsx` 15:50Z (_"Anche questa è provvisoria"_), and `Import Ordini (versione del 2026.11.04).xlsx` 16:30Z with **TESTATA and RIGA** sheets. ⚠ **All three hold real customer records; their existence is recorded and none was opened.**

🔑 **The Referenti answer**: _"Per i Referenti considerate il file che vi abbiamo inviato l'ultima volta. La settimana prossima con Sabatino vi invieremo l'aggiornamento."_ So `Referenti_V2` **is** the deliverable, against five consecutive records saying the half was outstanding — and 🔴 Aurel Mrruku answered that it carries no Mexal code, _"Non li posso collegare in produzione senza quel valore"_, to which the client replied **_"Potete verificare?"_**, still unanswered. 🔑 The file is dated for the first time: **27 or 28 October**, roughly a week stale — [#290](open-items.md).

🔑 **And the account import rule is finally on the record** — [#332](open-items.md). The script reads `codice agente` only, ignores the owner-name column, resolves duplicates to the most recent Salesforce user and **falls back to `01`**; the client's Zoho export carries shared and wrong codes, so **a mis-assignment is silent, not an error**. He took the correction; ⚠ the corrected file was not opened, so nothing verifies it.

🆕 **Locali with no Mexal code will not be loaded** — [#333](open-items.md), decided by mail in thirty-one minutes: _"per non rischiare di avere record zombi in produzione"_ → **_"Caricate allora solo quelli che hanno codice mexal"_**. ⚠ Nobody knows how many rows that excludes or what becomes of them.

🔑 **The window is fixed**: _"è il 12 e il 13 che noi stacchiamo tutti i bottoni e loro fanno le importazioni."_ ⚠ The client's own man is absent on Monday 9, _"full"_ on the 10th and 11th, carries the Pienissimo 360 migration in the same window, and said plainly: _"**Non posso fare tutto da solo.**"_ 🆕 **The invoice numerators must change before go-live** — no owner, no date, in no other record.

### 🔴🔑 Nothing in production is scheduled to keep itself current

Aurel Mrruku told the client the Mexal sync _"li ho lasciati solo alle 3:00 di mattina"_ and asked how often it should run. Shapes were canvassed — every six hours, 07:00 for the tutors, 20:00 to close the day, every two hours — the load was sized and dismissed as a risk (_"500 ordini al giorno non succederà mai"_), and **no frequency was chosen**: _"adesso ci penseremo."_

🔴 **A production inspection the same morning found no `Mexal%` CronTrigger in Prod at all.** The invoice and scadenzario sync completed only because it was enqueued by hand. 🔑 **So every result of 3 and 4 November came from a hand-run sync**, twelve days from the 16 November user go-live, and nothing keeps invoices, due dates, asset availability or the order `Fatturato`/`Incassato` states current on its own — [#334](open-items.md).

### 🔴 Anticipay, a second day

_"Oggi, domani abbiamo un evento, quindi Andrea non c'è e ieri doveva preparare la cosa e non ce l'ha fatta."_ Nothing done, nothing scheduled, **still no date** — [#312](open-items.md). 🟡 And the workaround is now the operating assumption: the whole production chain of 4 November ran on it, so **the production path is being validated on a configuration that is not the intended one**.

### 🟢 Training, and a question nobody answered

Marco Montesi confirmed **Monday 9 and Wednesday 11 November, 11:30-13:00**, and Elena Spini sent the invitations. 🆕 In the same message she asked **_"Le utenze dei tutor le creo dopo il training o procedo già adesso?"_** — 🔴 unanswered, and the tutor-access half of [#300](open-items.md) reaching the client in writing for the first time. ⚠ **The collision is now committed, not proposed**: the 9th is the technical go-live and the 11th the eve of the migration, and nobody has named it to anybody.

### 🔴 A test page showed the client's management 280.000 € of insoluti

Said on the open line after Aurel Mrruku left, between Pienissimo staff; ROMI was not party to it. Daniela Morgese photographed an unreleased insoluto-chasing page showing ~280.000 € and phoned to ask whether it was real. It is not — _"non è assolutamente vero quel numero lì"_ — and its own builder could not trace the figure. Agreed: Fabrizio Paganelli explains it is a test and Sabatino Rinaldi hides the section; ⚠ neither action is confirmed done — [#335](open-items.md).

### Process and record

⚠ **Third consecutive session with no recording and no separate transcript document.** The Drive meeting folder holds one shortcut, to a Gemini notes document that carries the transcript on a second tab. ⚠ Four of the auto-notes' claims are wrong and are listed in the meeting note, including a non-existent "FileMaker" produced by a mis-transcription inside a sentence about the Mexal `nota` field.

🔴 **`#tproj-pienissimo` silent a third consecutive sweep.** 🟢 The dev group received its first human post in days — Aurel Mrruku's pre-deploy warning at 10:42 CET, one acknowledgement and no reply — but **no nightly report has ever been answered**. ⚠ **Fathom returned nothing for a thirty-second run**, on a day with a recorded client call. The canvas is unchanged since 20.08.2026, **76 days**.

**No requirement was amended by this run — the register stays v1.6.** The tranche obligation of [#329](open-items.md) changes agreed behaviour and is recorded as a **v1.7 candidate, deliberately not written into the register**, which is contract-bound and is not restructured from a note. 🔴 **`SAL-12` is uncited for a fourteenth session.** 🔑 **Eight new rows join the standing absences** — no register row covers tranche obligation, quote line entry ergonomics, state reversibility after a reversed collection, owner assignment on import, Locale parent resolution, integration scheduling frequency, client-side reporting screens, or quote document signature placement.

## 78. Update 2026-11-05 — the migration answered the client in numbers, and then shut him out of the org

Sources: nine mail threads (all bodies read in full), four Slack conversations and their threads, the Slack canvas, three Drive searches with two document reads, and the repository. Watermark 2026-11-04T22:00Z, **one day**. No meeting was recorded or transcribed on this day; **no org was opened**.

### 🟢🔑 Both exception lists went back to Pienissimo, with a reason per row

The production pre-load of 8,262 Aziende, 3,918 Locali and 17,652 Referenti was reported in [JOURNAL.md](../JOURNAL.md) earlier the same day. In the evening both exclusion lists were mailed to the client:

| Referenti, mailed 18:18 CET                                  | Rows    |
| ------------------------------------------------------------ | ------- |
| Inserted, linked to the Azienda with that Mexal code         | 17,652  |
| Not inserted — Mexal code missing                            | 49,788  |
| Not inserted — **the Mexal code matches no Azienda in Prod** | **107** |

🆕 **The 107 are new to the record.** They carry a code that resolves to nothing in production, which is a different defect from an absent code, and it has no owner. The Locali list went out at 16:46Z as `Locali non inseriti in Salesforce.xlsx`, _"con la loro mottivazione nella prima colona"_. ⚠ Neither attachment was opened — real customer records — and neither mail states a count in its body.

🔑 **The client's own question of 4 November is answered, internally.** Fabrizio Paganelli had insisted _"vi avevamo già inviato un file con il codice mexal dell'account"_. Aurel Mrruku checked: _"ieri ha detto che ha passato i contatti con id mexal dei account / **A me non risulta**"_, and on being shown a screenshot, **_"no quello e id zohe"_** — the identifier in the file is the Zoho id. 🔴 **That answer has not been sent to him.** The file is finally identified: `Referenti Salesforce_V2.xlsx`, created 28 October, **modified 5 November 15:28Z**; ⚠ what changed in it today is unknown.

🆕🔑 **Elena Spini escalated the remainder to Pienissimo's marketing team**, 17:29Z, to Sabatino Rinaldi and Matteo Distaso: _"per poter procedere con l'import finale effettivo, dobbiamo definire insieme come preferite gestire i contatti restanti"_ — a stated blocker on the final import, seven days before the migration window.

### 🔴🔑 And the client was locked out of production until Monday

While the load ran and the Mexal API calls were being switched off around it, Aurel Mrruku stopped the client working in Prod — _"non deve fare test in prod oggi"_, _"produzione non e per fare test a tapetto"_, _"poi devo cancellare tutto …"_ — and Elena Spini telephoned him: **_"Fabrizio bloccato in PROD fino a lunedì"_**. 🔴 **Nothing was sent in writing**, and the data ROMI needs back from him is due on **6 November** — _"ci devono fornire i datti entro venerdì"_ — a deadline that is also in no mail. Her own objection stands unanswered: _"comunque prima di andare live ovviamente deve fare tutto il giro"_, _"non è testa tutto il 16"_. See [#339](open-items.md).

⚠ Whose work the _"porcherie diretamente in prod"_ were is **not established**; the phrasing fits both Fabrizios and no attribution is made.

### 🔴 Lead conversion threw in production

At 08:38:04Z, in the live org: `LeadConversionTrigger: execution of AfterUpdate caused by: System.DmlException: Operation failed due to fields being inaccessible on Sobject Opportunity`, at `LeadConversionTriggerHandler.copyConvertedFields: line 95` — the unguarded `update` of `Categoria__c`, `Sottocategoria__c` and the five `UTM_*` fields on the converted Opportunity, run in the user's own context. 🔑 **It is the same defect class as #286, whose fix has sat on an unmerged branch since 23 October.** ⚠ Which field and which user: unestablished. See [#337](open-items.md).

### 🟡🔑 The ticket-nomination fault reversed direction

A production flow **entry rule** was changed on 4 November — _"prima era un campo status url … e ora `status__c`"_ — Fabrizio Mastracci retested and it behaved exactly as specified, and he then offered a third explanation against the second: _"Possiamo affermare al 99% che **non hanno fatto i test**"_, _"loro non si sono mai mandati biglietti"_. 🔴 **That is not reconciled with the 4 November reproduction in the room**, and 🔴 **the client has still been told nothing — third day**. ⚠ The Prod edit is not known to be in source. See [#313](open-items.md).

### 🆕🔴 Two live website forms discard the marketing consent

Fabrizio Mastracci built the Camerieri Venditori and Pienissimo Live forms and they deliver leads into Salesforce. The consent tick has nowhere to land: _"in Salesforce manca il campo dove salvarla … altrimenti quella spunta non viene registrata"_. 🟢 **The fields offered do exist** — `Consenso_Profilazione__c` and `Informativa_Privacy__c`, on Lead and Account, already carried across on conversion — so the gap is the undecided mapping, _"quindi profilazione = marketing?"_, unanswered. ⚠ Two contradictory ROMI answers on `Interessato a` were given in the same hour, neither to the person building the form. See [#340](open-items.md).

🔑 In the same conversation the `Update_Contact_Consent` flow was **deliberately deactivated for the bulk load** with its owner's agreement — _"sisi, non cancellarlo"_ / _"lo disattivo perche sto facendo caricamento massivo"_ — and restored as version 2 with its two configuration concerns unchanged.

### 🟢🔑 The tutor users exist — before the training, in UAT, and only just

Marco Montesi chose (_"direi di attivare adesso le utenze"_) and the six UAT users were confirmed active at 18:13:22Z, with a 24-hour password link and **mandatory MFA/passkey setup at first login**. 🔴 **UAT only; the tutors have no production users**, with the operational start on 16 November. 🔴 Creating them hit `LICENSE_LIMIT_EXCEEDED` and other UAT users were deactivated to make room on a blanket _"lascia la mia utenza, per il resto procedi pure"_, **with no list kept**; 🔑 **production has never been counted**. See [#300](open-items.md), [#341](open-items.md).

### 🔴 Fase 2: a second offer that disagrees with itself, and four open points that fell due unanswered

`Pienissimo Offerta Fase 2_V.2` was created at 11:52Z, **five minutes before the 12:00-12:30 recap call**, and states three release orderings at once — R1 as Info Point on its summary band, R1 as Scadenziario on its detail slides and timeline, with the superseded slides left in as `RILASCIO X`. 🔑 **The content that moved is the Ri.Ba., insoluti and scadenziario work**, dated December 2026, 15 January 2027 and 12 February 2027 in the same deck, with [#331](open-items.md) named in neither document. **Approval is due 13 November.** See [#342](open-items.md).

🔴 **R0's four open points all carried a due date of 5 November and none was answered**: Elena Spini had to chase — _"nel documento ci sono OP con scadenza oggi ancora da chiarire"_ — including OP-3, the written confirmation that R0 is the first release of Fase 2 that development starting the week of 9 November was to rest on. ⚠ **The recap call happened and left no record at all** — no minutes, no recording, no Drive folder. 🟡 A verbal OK on _"il deploy del 18"_ is promised for the morning of 6 November.

### 🆕 And the client cannot maintain his own product registry

`Tipo Biglietto` is not editable by him in Prod. Escalated twice, a Prod permission change reported done at 14:24 CET, and 🔴 **Elena Spini still asking at 15:44**, refused on priority. ⚠ Another undocumented direct Prod edit, not known to be in source. See [#338](open-items.md).

### Unchanged

🔴 `#tproj-pienissimo` silent a fourth consecutive sweep · ⚠ Fathom returned nothing a thirty-third consecutive run · the Slack canvas is unchanged since 20.08.2026, **77 days** · 🔴 [#212](open-items.md) unchanged a twenty-third night, in production · 🔴 [#312](open-items.md) Anticipay was not mentioned by any source in this window — a third day with no date · 🔴 Zoho CRM expired on 31 October and no source has mentioned it, a fifteenth run · **the requirement register is untouched and stays v1.6**; the tranche obligation remains the v1.7 candidate.

## 79. Update 2026-11-06 — the client approved the Fase 2 R0 specification and rejected the sentence that makes it Fase 2

Sources: nine mail threads (the four that moved read in full), four Slack conversations plus one thread, the Slack canvas, three Drive searches, three metadata checks and one document read, and the repository. Watermark 2026-11-05T22:00Z, **one day**. No meeting was recorded or transcribed on this day; **no org was opened**.

### 🟢🔑 The OK arrived, and it approves the specification while denying the premise

Fabrizio Paganelli, Gmail `1a1b03ba790c53c6`, **09:41:00Z**, to Elena Spini, `amministrazione@pienissimo.com` and Sabatino Rinaldi, cc Aurel Mrruku:

> _"L'unico punto sul quale non sono d'accordo è che "La richiesta è emersa nella call del 02/11/2026 e **non era prevista nel Blueprint di Fase 1**", ma questo è un altro tema_
>
> _Per il resto, **per me va bene quanto indicato nelle specifiche del documento**"_

🟢 **This is the first client approval of any Fase 2 content** — the seven functional requirements of the stage-sale contract analysis, accepted in writing, on the morning it was promised.

🔴 **And the one sentence he rejects is the premise of the whole R0 classification.** If the request was in the Fase 1 Blueprint it is work already paid for; if it was not, it is the first release of a Fase 2 the client must still approve by 13 November. `OP-3` exists precisely to secure that in writing, so it is **half answered**. `OP-1` (Aurel Mrruku, the Order fields), `OP-2` (**his own** — the signature status and where the signed PDF lives) and `OP-4` (release date, testing availability) are **unanswered**.

🔑 **ROMI read the mail as a confirmation and has not replied to him.** Elena Spini, DM 11:02:26 CET: _"Fabrizio ha confermato (a modo suo -.-)"_ → Aurel Mrruku 11:04:42 _"mi preoccupa "a modo suo""_ → she pasted the disputed sentence back → 11:08:00 _"che trovi la call dove lha detto..."_. ⚠ **ROMI believes the attribution is evidenced on a recording; which call is not identified and no transcript was opened.**

🔴 **Development was authorised in the same exchange, on an emoji.** 11:04:55 CET: _"posso iniziare coi sviluppi?"_ — answered with a ✅ and no words. ⚠ The document itself is unchanged since 03/11 17:58Z and carries no client comment: the approval lives in the mail. See [#343](open-items.md).

### 🆕🔴 Sixteen Sales flow changes arrived from the client, and none is triaged

`Modifiche flussi Sales`, Drive `1y4DeVJEjd3g5vPo-LqYyczQbc0BRp9jVfVw9RJA7Yh8`, owner `marco.m@pienissimo.com`. **Created 28 October 16:27Z**, 🔑 **shared with ROMI only on 6 November at 10:03Z**, and **modified again at 16:55Z** the same day. Sheet `Romi`, sixteen rows of `Macro` / `Attività` / `Lavorato` — and 🔴 **`Lavorato` is empty on every row**, with no mail, message or meeting in this window mentioning the file.

🔑 **Its first two rows are the client's first written answer to [#265](open-items.md)**, open since 19 October: _"Lista voci incompleta → **lista completa già inviata** + compilazione da rendere obbligatoria"_ for both `Categorie` and `Sottocategorie`. ⚠ He does not say when or to whom it was sent, and the picklist workbook is now fifteen days owed. 🆕 **The mandatory-field demand collides head-on with `b0e69c5` of 2 November**, which made both picklists read-only for `Agente`: a mandatory field the sales team cannot edit cannot be filled.

The rest: the Lead `Fonte` list to be revised and translated — the same list that forced `Website` instead of `Sito` on the public forms ([#340](open-items.md)); a quote preview that does not generate the PDF; money made visible in five places where quote lines and tranches are entered and listed; the acceptance mail's text, subject and a cc field, plus the preview mail and its popup; and three usability questions, one of which asks for exactly the indicator Elena Spini told him on 27 October that Notes would **not** give.

⚠ **At least three rows are requirement changes, not defects**, so they are v1.7 candidates; ⚠ no catalogue figures appear in the sheet and none is transcribed. ⚠ Whether the list is Fase 1 remediation or Fase 2 scope is **stated nowhere** — the same unanswered question as #343, ten days before the 16 November user start. See [#344](open-items.md).

### 🔴 The six tutors used the org for the first time, and the first thing they touched failed

Marco Montesi, Gmail `1a1b0134c558b416`, 08:56:56Z: _"sia da loro ma anche da me, che al momento della **qualifica del lead non mi fa inserire l'agente**, bloccando il proseguimento delle azioni dato che è obbligatorio"_. 🟢 Elena Spini named the cause as her own and fixed it in eighty minutes: _"**Errore mio**, avevo creato le utenze senza i codici agenti ieri sera"_.

🟢 **Not a build defect** — the agent is mandatory at qualification by design and the lookup was empty. 🔑 **The user-creation procedure omitted the code**, on users created the previous night against a licence ceiling ([#341](open-items.md)) with other UAT users deactivated to make room. 🔴 **Production users do not exist yet**, the same field must be set for the 16 November start, and the seven-agent code list has never been supplied ([#332](open-items.md)); ⚠ which codes were used on 6 November is recorded nowhere. See [#345](open-items.md).

### 🟢 The order load was reported to the client, with the invoice jobs gated on the 12-13 November delta

Aurel Mrruku, Gmail `1a1b1c5d7e2462cb`, **16:51:35Z**, attaching `Ordini non inseriti in Salesforce.xlsx` (⚠ not opened): 8,162 orders of 8,193, 18,006 lines, **nothing sent to Mexal**, the 31 orders of 7 missing customers, the 141 forced to payment code `12`, the one duplicate line.

🔑 **And a sequencing commitment the record did not hold**: the nightly invoice and scadenzario jobs will be activated _"solo dopo aver caricato tutti gli ordini, quindi **dopo il delta del 12-13 novembre**"_, the two marketing flows stay off until then — _"non partono email nemmeno sugli ordini nuovi"_ — and the historical orders stay `Ordinato`. 🔴 **That is three days before the 16 November user start.**

⚠ **Who switched the flows off is recorded two ways**: the owner Fabrizio Mastracci agreed (_"sisi assolutamente, li spengo"_) and Aurel Mrruku did it manually (_"da cloude no ma provo manualmente"_ → _"Done"_), while the journal attributes it to the agent session. 🔴 **The 01/01/2021 tranche dates are the client's own data** and he was told by telephone — _"ha messo delle tranche del 1/1/2021 sui ordini dek 2026"_ — ⚠ with no written record and no correction promised. See [#244](open-items.md).

### ⚠ And the client edited his Locali file the day after getting the exception list

`Locali Salesforce.xlsx` was **modified at 10:33:36Z**, one day after the list of unloadable rows went back to him. ⚠ What changed is unknown — customer records, **not opened** — and no source announces a revised list, so the exception report may already be computed against a superseded file. See [#333](open-items.md).

### Unchanged

🔴 `#tproj-pienissimo` silent a fifth consecutive sweep · ⚠ Fathom returned nothing a thirty-fourth consecutive run · the Slack canvas is unchanged since 20.08.2026, **78 days** · 🔴 the dev group's own 5 November report is **unanswered a second day** · 🔴 [#337](open-items.md) lead conversion in Prod has no owner and the #286 fix on `Devmain_LeadChecks` is unmerged a fourteenth day · 🔴 [#313](open-items.md) the client has still been told nothing, a fourth day · 🔴 [#312](open-items.md) Anticipay unmentioned by any source, a fourth day with no date · 🔴 Zoho CRM expired on 31 October and no source has mentioned it, a sixteenth run · 🔴 `lead-web-to-lead (2).html` still unopened and unexplained · **the requirement register is untouched and stays v1.6**; the tranche obligation and now the two mandatory picklists are the v1.7 candidates.

## 89. Update 2026-11-25 — Gmail came back, the consent exists, the training has dates, and a new migration is on the client's calendar

**Nightly `requirements-check`, watermark 2026-11-24T22:00Z, one day — but Gmail was restored after four blind nights, so the mail window 20/11 22:00Z → 25/11 21:45Z was swept retroactively.**

### 🔑 The written consent exists, and it was hiding in a thread

Angelo Pastorelli answered Elena Spini's question of 24 November — _"ci dai tu il consenso a fare questo deploy?"_ — on **25 November at 10:47:33 CET**:

> _"**per me puoi procedere**"_

one ✅ reaction, preceded at 10:47:28 by _"Scusa ho letto adesso, si eravamo rimasti cosi con Daniele e le ho inviato un vocale ieri"_.

🔑 **It is a thread reply, so no channel read could see it** — the channel itself has had no new top-level message since 24/11. 🟢 The _"abbiamo toccato PROD senza consenso"_ exposure is answered. 🔴 **Gianpaolo Motta's ok has never been recorded, at any point** (**OI-381**).

### 🔴 The release went out six hours past its own deadline

| | |
| --- | --- |
| Consent | 25/11 **10:47:33 CET** |
| Committed deadline | _"domani entro le 12"_ |
| PR #132 merged (`56a7020`) | **18:10:26 CET** |
| Deployment `0AfSW000001NQPR0A4` complete | **18:19:59 CET** |
| Commit `006e830` "Deploy Production" (Anita Aga) | **18:26 CET** |
| Reported internally | **19:40:25 CET** — _"oggi ho rilasciato in prod dashboard e report"_ |

🟢 **The repository now has no open pull request** and the merge-before-production practice was honoured. 🔴 **Everything the item said was owed is still owed**: no client acceptance test, no visibility decision, and **the tranche report is still not scheduled with five days to month end** (**OI-377**, **OI-381**).

### 🟢🔑 The marketing training is scheduled, and the client answered in writing

Elena Spini mailed the proposals on **24/11 at 19:27 CET**, ~4 hours after being told to. **Sabatino Rinaldi answered on 25/11 at 11:14** — 🔑 **the client's first written, cooperative reply since the PEC of 17 November** — asking to move off 2 December because the whole marketing staff is at an intensive. ROMI accepted as asked and fixed the calendar at **19:21 CET**:

| When | Session |
| --- | --- |
| **Mon 30/11 10:00-11:00** | Clarifications and next steps — what is missing, **and the planning of a new migration** |
| **Tue 1/12 10:00-11:00** | Final marketing check post-changes, including reminder timings — **run in production** |
| **Thu 3/12 10:30-12:00** | Formazione Marketing **Modulo 1** — segments and newsletters |
| **Fri 4/12 10:30-12:00** | Formazione Marketing **Modulo 2** — forms and landing pages |

⚠ **The 1 December session carries a client-side prerequisite with no owner**: _"Dato che useremo l'ambiente di produzione, vi chiediamo di configurare prima una campagna di test con le date corrette, con la mappatura dell'edizione e i relativi prodotti associati"_, so as not to alter real data. 🔴 The nominal 24/11 and 26/11 dates both lapsed undelivered, and the scaletta, the 19/11 test pack, the no-show explanation and **the training record itself** are all still missing (**OI-378**).

### 🆕🔴 OI-385 — a scope perimeter call, and an undefined new migration

The client has been told the 30 November call covers _"pianificazione della nuova migrazione"_. 🔴 **"La nuova migrazione" appears with the definite article and no antecedent**: nothing says what it covers, what data it moves, who asked for it, or whether it is Fase 1 or Fase 2 — and the 24/11 instruction authorises training contact only.

🔑 **The calendar invitation names the real subject** — **`PH: Pienissimo PERIMETRO`** — and the internal purpose is stated in the marketing group DM at 19:27 CET: _"dobbiamo capire tutto il perimetro delle cose che mancano"_, because _"se poi si sveglia il giorno X a dire aaaa ma c'era anche questo ora e veramente NO"_. 🔴 **Aurel Mrruku will not attend 30/11 or 1/12** — _"io non ci sono il 30 e l 1"_ — the two sessions Elena Spini says concern him, with no substitute named.

### 🔴 What a working Gmail now proves absent

- 🔴 **The PEC is not in this mailbox**, and neither is ROMI's reply of 19 November. Searches across 18–25 November on `romiagency@pec.it`, `pec.it`, `raccomandata`, `legale`, `avvocato`, `art. 1454` and `messa in mora` return nothing. **The term under art. 1454 c.c. is still unknown — a fifth day** (**OI-375**).
- 🔴 **The scadenziario and the credit notes: a fifth day of silence**, now a verified negative across Slack (0 hits), Drive (no Pienissimo document activity), Fathom (0) and a restored Gmail (**OI-380**).
- 🔴 **No Mexal WEBAPI credentials, no event list, no bundle-only article codes, no catalogue prices** — all four still owed by mail.

### 🟢 Two names, and one new ambiguity

🟢 **Daniela Morgese's surname is attested from a primary source at last** — her entry in the client mail directory on the live training thread — after four days on the unreachable list; the same thread attests **Matteo Distaso**. 🔴 Rebecca's reads only _"rebecca m"_.

⚠ **Angelo Pastorelli's 24 November client contact was a voice message, not a call** — _"le ho inviato un vocale ieri"_ — content unrecorded. ⚠ And _"eravamo rimasti cosi con **Daniele**"_ is a masculine name matching nobody in the records against a feminine pronoun; **recorded as uncertain, not resolved**.

### Unchanged

🟡 The 20/11 internal report meeting turns out to have **a second, independent record** — the Gemini notes mailed for it, which attest _"senza pero fornire spiegazioni agli utenti"_ verbatim · 🔴 Fathom returned nothing a **forty-fourth** consecutive run · 🔴 Drive: 19 files in the window, **not one Pienissimo**, a fifth day · 🔴 The `Link utili Pienissimo` canvas is unchanged, newest entry **20.08.2026 — 97 days** · 🔴 No human has ever replied to a nightly report in `C0BQD34LLF4` · **The requirement register stays v1.6** · **No Apex test class was written or proposed.**

## 88. Update 2026-11-24 — the freeze lifted in two places, and the release waits on one consent

**Nightly `requirements-check`, watermark 2026-11-23T22:00Z, one day.**

🔑 **`#tproj-pienissimo` broke five days of silence, and direction ordered two
things live.** Angelo Pastorelli, **15:35:51 CET**:

> _"[Elena Spini] io direi **manda al cliente le proposte per le call di
> formazione e mettiamo live le dashboard**"_ — one 👍 reaction

and at **15:36:00**, _"**oggi la sento per i punti aperti**"_.

🟢 **Two things moved, and only two** →
[#376](../notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md):

| What moved                 | From                                           | To                                                                                                                                                                                                                                                                                                                            |
| -------------------------- | ---------------------------------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| The reports and dashboards | **UAT only** — _"confermo niente PROD"_, 19/11 | 🟢 **Production**, planned **25/11 by 12:00** → [#381](../notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md)                                                                                                                              |
| Client contact on training | 🔴 nobody named since the PM was stood down    | 🟢 **Elena Spini**, by name and in writing → [#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md), [#375](../notes/items/OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md) |

🔑 **This is the first withdrawal of the 19 November UAT-only instruction**, and
it comes from one of the two gatekeepers rather than from the person who gave it.
⚠ It is one line in a chat channel — no release note, no scope statement, no
mention of the PEC or of what the client is told.

### 🔴 The deploy is set for tomorrow midday, and its written consent does not exist

| Time (CET) | Who          | What                                                                                                                                                  |
| ---------- | ------------ | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| 16:05:56   | Elena Spini  | _"[Aurel mrruku] **quando possiamo portare report/dashboard in PROD?**"_                                                                              |
| 16:14:32   | Aurel Mrruku | _"**domani entro le 12 va bene ?**"_                                                                                                                  |
| 16:15:45   | Aurel Mrruku | _"**ma non facciamo dei test con loro ? devono decidere chi deve vedere sti report ?**"_                                                              |
| 16:35:05   | Elena Spini  | _"ma penso che **per ora nessuno sta usando nulla**... ma e per portarci avanti questa cosa 'che avevamo pending'"_                                   |
| 17:18:41   | Elena Spini  | _"[Angelo Pastorelli] **ci dai tu il consenso a fare questo deploy? non vorremmo mai che qualcuno dicesse che abbiamo toccato PROD senza consenso**"_ |

🔴 **Angelo Pastorelli has not answered.** Checked at **21:45Z / 22:45 CET**: no
reply in the channel, in the thread, or in any conversation this account can
reach. **Gianpaolo Motta's ok has never been recorded at any point.** 🔑 The
project manager is asking for consent in writing _because_ the client is
contesting the implementation in a formal notice — _"non vorremmo mai che
qualcuno dicesse che abbiamo toccato PROD senza consenso"_.

🔴 **And the release still lacks two things it lacked on 20 November:**

- **A merge.** `origin/DevAnita19` is unchanged at `a25d4b3` — 27 files, +1,132 /
  -71. **PR #132** _"Reports, Dashboards and Home Page Layout edits"_ is **open
  and untouched since 20/11 10:46**, base `46d3847`, two nightly commits behind
  `DevMain` (`47c2d33`). **0 commits on any branch in the window.**
- **A client test and a visibility model.** Both asked at 16:15:45, neither
  answered → [#377](../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md).
  Five dashboards and nine reports are to reach production with no written client
  requirement, no acceptance test and no agreed audience, while
  `Agente.permissionset` ships with them. 🟡 The tranche report schedule is **six
  days** from its month-end deadline and is still not scheduled.

### 🔑 The briefing promised for 24 November arrived — as an unrecorded call

In the marketing group DM: Aurel Mrruku at **17:09:41**, _"non si fa la call vero
?"_ / _"il nostro follow up intendo"_; Elena Spini at **17:11:06**, _"**ho appena
finito una call, ci colleghiamo al volo tutti?**"_; **17:11:17**, _"5 min"_.

🔴 **No recording, no transcript, no Gemini notes, no minute.** Fathom returned
nothing for a forty-third consecutive run and no Pienissimo document was touched
in Drive all day. ⚠ **Three chat lines agreeing to get on a call are the whole
record of the briefing the project waited four days for** →
[#380](../notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md).
Angelo Pastorelli's _"oggi la sento per i punti aperti"_ is **a third
direction-to-direction contact in five days**, content unrecorded.

🔴 **A fourth day with no word on the scadenziario or the credit notes** — the
two things the client actually asked for on 20 November. Neither is estimated,
ruled Fase 1 or Fase 2, or started. What moved instead was the dashboards and the
training calendar.

### 🆕🔴 #384 — the freeze has started to cost the project its team

**Aurel Mrruku offered Anita Aga to another ROMI project**, in a direct message
at **15:06:00 CET**, on the express premise that this one will not restart:

> _"**Ho anita che in teoria se non parte pienissimo fase 2 e libera**"_

The receiving lead accepted in principle. ⚠ The departure being covered is on
another project and the person is deliberately not named in the record. 🔴 **She
is the only person who has built anything on Pienissimo since 19 November** — the
five dashboards and nine reports are hers, and **PR #132 is hers and still open**,
the merge the 25/11 release depends on. 🔴 **Not agreed with her in any source,
not approved above Aurel Mrruku, no start date, no share of her time** — and
Fase 2's fate belongs to Angelo Pastorelli and Gianpaolo Motta, neither of whom
appears in the exchange. 🔑 **This is the first source in which ROMI plans as
though Fase 2 will not happen** →
[#384](../notes/items/OI-384%20Anita%20Aga%20is%20being%20reallocated%20off%20Pienissimo%20while%20Fase%202%20is%20stopped.md).

### 🔴 24 November was also the marketing training date, and nothing was delivered

No session, no calendar, no mail recorded. The instruction given at 15:35 the
same day is to **propose** dates — so the 24/11 and 26/11 dates are gone and no
new ones exist in any source. ⚠ **The 26/11 session covers the forms and landing
pages Pienissimo Live depends on**, and is two days away with nothing agreed →
[#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md).

### Not reachable this run

🔴 **Gmail refused for a second consecutive night** — three attempts, including a
reconnect through a server-named tool search which brought the server back and
then refused the query anyway. **The mail window is now four days blind**
(20/11 22:00Z → 24/11 21:45Z), and with it whether Elena Spini's training
proposals were actually sent, the PEC itself, and ROMI's reply as despatched.
⚠ **A human must re-authorise the connector.**

### Unchanged

⚠ **Fathom nothing a forty-third consecutive run** · the Slack canvas unchanged
since 20.08.2026, **96 days** · the dev group **0 messages**, no human has ever
answered a nightly report · **no Pienissimo file touched in Drive, a fourth day**
· 🔴 Zoho expired on 31 October, a **twenty-fourth** sweep with no mention · **the
register stays v1.6** — reports and dashboards, credit notes and WhatsApp are all
treated as owed and none has a requirement · **OI-384 opened; next free id is
385**.

## 87. Update 2026-11-23 — the holiday release did not happen, and the decision was taken in a private call

**Nightly `requirements-check`, watermark 2026-11-20T22:00Z, three days** — no run
on 21/11 or 22/11.

🔴 **The 23 November production release did not happen.** The reports and
dashboards accepted on 20 November were to go to production on Monday 23
November if a stakeholder asked and Angelo Pastorelli and Gianpaolo Motta
approved →
[#381](../notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md).
Checked at 21:45Z on 23 November:

| Check                                      | Result                                                                  |
| ------------------------------------------ | ----------------------------------------------------------------------- |
| Commits on any branch since the watermark  | **None**, apart from this procedure's own 20/11 report commit `9e989b0` |
| `origin/DevAnita19`                        | **Unchanged** at `a25d4b3` — 27 files, +1,132 / -71, still unmerged     |
| `origin/DevMain`                           | **Unchanged** at `9e989b0`; holds none of it                            |
| The stakeholder request                    | 🔴 **Not recorded**                                                     |
| The Angelo Pastorelli / Gianpaolo Motta ok | 🔴 **Not recorded**                                                     |

The developer stood himself down instead — _"ciao, in teoria oggi sono off"_, to
Elena Spini at **11:39 CET**. ⚠ **The org was not opened**, so this is a
source-control answer and not a production one.

🔑 **The one Pienissimo-relevant message in three days** is Elena Spini's, in
the marketing group DM at **18:44:29 CET**:

> _"ciao ragazzi, stasera **Angelo sentiva Daniela** quindi credo che **domani vi
> daro aggiornamenti** sul da farsi"_

That is **a second direction-to-direction call**, on the evening of Monday 23
November, after the private one that followed the 20/11 client meeting — again
outside the project team, again leaving no record →
[#380](../notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md).
The plan for the week is promised for **24 November**.

🔴 **The freeze has now held four days with no lift date** →
[#376](../notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md),
and 24 November is both the opening day of **Pienissimo Live** and the nominal
date of the marketing training that is unconfirmed with the client and has
nobody named to send it →
[#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md).
⚠ **Neither the scadenziario nor the credit notes was mentioned at all** in
three days.

### Not reachable this run

🔴 **Gmail could not be swept.** The connector's authorisation expired and two
reconnect attempts were refused, so the four standing mail queries did not run
for the first time in this procedure's history. Any mail-borne traffic in the
window is unknown — the PEC of 17 November and ROMI's reply as sent included.

### Unchanged

🔴 `#tproj-pienissimo` **0 messages**, silence resumed after the 19/11 weekly post
· 🔴 the dev group **0 new messages**, no human has ever answered a nightly
report · ⚠ **Fathom returned nothing a forty-second consecutive run** · the Slack
canvas is unchanged since 20.08.2026, **95 days** · **no Pienissimo file changed
in Drive in three days** — the only new transcript is a ROMI all-hands on AI
strategy with no Pienissimo content · 🔴 Zoho expired on 31 October, a
twenty-third sweep with no mention · **the register stays v1.6** and **no new
item ids were allocated; the next free is still 384**.

## 86. Update 2026-11-20 — ROMI contested the notice in full, and the client came back asking for the scadenziario

**Nightly `requirements-check`, watermark 2026-11-19T22:00Z, one day.**

🟢🔑 **ROMI answered the PEC on 19 November.** **Angelo Pastorelli**, signing as
_il Legale Rappresentante_ of ROMI S.r.l., wrote to Pienissimo S.r.l. for the
attention of its legal representative, **Sig. Giuliano Lanzetti** →
[#379](../notes/items/OI-379%20ROMI%20replied%20to%20the%20PEC%20and%20contested%20it%20in%20full.md).

The reply, as quoted:

> _"riscontriamo la Vostra comunicazione del 17 novembre 2026, che **non
> condividiamo né nella ricostruzione dei fatti né nelle qualificazioni
> giuridiche** e che pertanto contestiamo. **Ci riserviamo di replicare nel
> dettaglio con separata comunicazione.** […] Il presente riscontro, la
> partecipazione all'incontro e **la prosecuzione delle attività non costituiscono
> acquiescenza né riconoscimento** delle contestazioni formulate. **ROMI si riserva
> ogni diritto, azione ed eccezione, anche in relazione ai corrispettivi
> contrattuali.**"_

🔑 **The posture is contest-and-perform, not suspend.** ⚠ It was read as text
pasted into the marketing group DM by Elena Spini at 09:11:03 CET on 20/11; **the
sent document was not seen** and is not in the mailbox searched, as the PEC it
answers is not.

### 🔑 Three names are settled by that one document

| Was                 | Is                                                                                                                                                                                                                                                                                                                                                           |
| ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| "Angelo"            | **Angelo Pastorelli**, ROMI's legal representative, `a.pastorelli@romicompany.com` → [the person note](../notes/people/Angelo%20Pastorelli%20-%20ROMI%20legal%20representative.md)                                                                                                                                                                           |
| "Giancarlo"         | **Gianpaolo Motta** — the 19/11 record mis-heard it; Giancarlo Spadini is Life365, another project                                                                                                                                                                                                                                                           |
| the PEC's addressee | **Sig. Giuliano Lanzetti**, Pienissimo's legal representative — which **confirms the first name** that had carried `uncertain:` since August, from a formal legal notice rather than a Gemini transcription. [The note is renamed](../notes/people/Giuliano%20Lanzetti%20-%20CEO%20of%20both%20Pienissimo%20companies.md) and its seven link targets updated |

### 🔴 The 14:30 meeting happened, and settled nothing

The meeting ROMI confirmed its attendance at took place on **20 November at
14:30 CET**, 🔑 **with Salesforce in the room** — which is new on this project →
[#380](../notes/items/OI-380%20The%20client%20wants%20the%20scadenziario%20and%20the%20credit%20notes%20as%20soon%20as%20possible.md).

Elena Spini's account: _"call iniziata malissimo (**Daniela NERA per aver
ricevuto la pec di risposta**) alla fine andata un po meglio"_.

🔑 **The outcome is a demand, not a settlement:**

> _"cosa è uscito: **vogliono ASAP lo scadenziario e le note credito**"_

**Both are Fase 2 scope demanded under Fase 1** — the scadenziario's reverse gear
was release **R1 on 14 December** in the Fase 2 roadmap, and no credit-note
requirement exists in the register. That is the PEC's third ground made concrete
for the first time: not an argument about an annex, but two named deliverables
with "ASAP" attached.

🔴 **And nothing was decided.** _"per ora tutti fermi perché poi **Angelo ha
chiamato in privato Daniela** e non ho più saputo nulla"_ — a private call
followed whose content the project team does not know, the freeze holds over both
new items, and next week has no plan: _"finché non arriva il feedback di Angelo e
Gianpaolo non so come muovermi"_. ⚠ **That week contains Pienissimo Live, 24-26
November.**

🔴 **The meeting was not recorded.** No Fathom, no Meet transcript, no Gemini
notes, no minute in Drive — on a project whose stated defence is _"abbiamo tutto
registrato"_.

### 🟢 The reports and dashboards exist

Anita Aga built them **by hand** in a day. They were demonstrated and accepted at
[the 09:30 internal review](../notes/meetings/2026-11-20%20INTERNA%20Check%20Report.md)
→ [#377](../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md).

On `origin/DevAnita19`, **three commits, 27 files, +1,132 / -71**:

- **Five dashboards** — `Lead_per_Stato`, `Pipeline_Opportunita`,
  `Valori_Ordini_per_Mese` in `Pienissimo_Dashboards`;
  `Fatture_Incassi_e_Insoluti`, `Tranche_in_Scadenza` in
  `Pienissimo_Admin_Dashboards`.
- **Six reports** in `Pienissimo_Dashboard_Reports` — the _"sei report"_ counted
  exactly — plus three more reports, a custom report type, the Home surface
  (`Getting_Started_Home.flexipage`, `salesHomeTemplate`,
  `standard__LightningSales.app`) and `Agente.permissionset`.

🔑 **This closes the question the 19/11 sweep could not answer**: `026cc33` **is**
the OI-377 work, and two more commits followed.

🔴 **The release plan is the problem** →
[#381](../notes/items/OI-381%20The%20report%20and%20dashboard%20remediation%20is%20unmerged%20and%20due%20in%20production%20on%20a%20holiday.md).
The branch is **unmerged** and `DevMain` holds none of it; the deployment is
planned for **Monday 23 November, a public holiday**, by one developer working
unannounced; and it is explicitly unaccompanied — _"senza però fornire
spiegazioni agli utenti"_, and on the call _"I can do it, but I'm not going to
explain them. Nothing"_. ⚠ It also plans past the **un-withdrawn UAT-only
instruction** of 19/11, and is gated on Angelo Pastorelli and Gianpaolo Motta.

⚠ **There is still no requirement.** Both of them said so on the record: _"we
have **invented** six of them"_ and _"we can invent … report"_. 🟢 One line is
traceable to a client ask — Fabrizio Paganelli on outstanding invoices, matched
to the insoluti report — as a recollection, not a document.

🟡 **One real commitment rides on it**: the tranche report must be **scheduled to
administration before the end of the month** for the following month's expiring
tranches. Standard scheduling suffices; nothing is scheduled; November ends in
ten days.

### 🟢 The production circuit was verified on 16 November

> _"**Primo lunedì in PROD (16/11):** con Fabrizio P. ed Elisa abbiamo rifatto il
> giro **preventivo >> DocuSign >> ordine >> Mexal >> fattura >> incasso** e
> **funziona**."_

🔑 **So DocuSign does work in production**, inside a complete quote-to-cash
circuit walked with the client — which answers four windows of asking →
[#373](../notes/items/OI-373%20DocuSign%20is%20not%20configured%20in%20production%20for%20the%20order%20PDF%20attachment.md).
⚠ **Not completely**: the circuit tested was quote → DocuSign, while the open row
is the **order** PDF attachment released two days later, and the order return
trigger is still unbuilt.

🔑 **And a new fact from the same test**: _"**Dai dati migrati non è partito nessun
biglietto**."_ ⚠ Whether that is correct behaviour — no qualifying migrated order,
or the event end dates still unrestored — or a defect, **no source says**, and
nobody is recorded as investigating it.

### 🔴 Two more things the client owns, and one ROMI forgot

- 🔴 **WhatsApp is dead and it is client-side**: _"WhatsApp resta fermo: il numero
  è bloccato da Meta, lato cliente."_ ROMI counts it as one of **three Fase 1
  closure items**, and ⚠ **no WhatsApp requirement exists in the register** →
  [#382](../notes/items/OI-382%20WhatsApp%20is%20blocked%20because%20Meta%20blocked%20the%20client%20number.md).
- 🟡 **Marketing training has dates**: **24/11** segments and newsletter, **26/11**
  forms and landing pages — ⚠ both _"da confermare con il cliente"_, both inside
  Pienissimo Live, and **nobody is allowed to send them** →
  [#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md).
- 🆕 **The landing-page domain.** The client declined to customise it — but that
  was agreed **only with its administration**, and the uncustomised domain shows
  on the **public landing pages and the community**. Fabrizio Paganelli asks that
  marketing be told, so they can change the **landing-page domain alone**, not the
  Salesforce one. 🟢 The **email sending domain is separate, mandatory and was done
  in July** on the client's own instruction →
  [#383](../notes/items/OI-383%20The%20landing%20page%20domain%20must%20be%20re-raised%20with%20the%20marketing%20team.md).

### 🆕 A V.4.1 of the contested offer

`Pienissimo_Offerta_Fase_2_V_4.1.pptx` appeared in Drive, created **08:13:19Z**
and last modified **12:36:20Z by Angelo Pastorelli** — two hours before the
client meeting, by the man who signed the PEC reply. V.4 itself was touched at
12:35:07Z by Andrea Galotto. ⚠ **Neither was read and no figure is transcribed**
→ [#342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md).

### 🔑 ROMI's position, in writing for the first time

> _"Per noi **tutto quello concordato per la Fase 1 è in PROD dal 16/11**."_

⚠ With her own red flag against it: _"**Fase 1 senza data di chiusura**"_, because
reports and dashboards, marketing training and WhatsApp remain — and **two of the
three depend on the client**. Her perimeter red flag is the PEC's third ground in
one line: _"il cliente si aspetta che i punti della Fase 2 siano compresi nel
contratto di fase1."_

### 🔴 What is still unknown

🔴 **The PEC itself is still unread and its art. 1454 term is still unknown — a
second day.** Four more mail formulations and two Drive searches found no copy.
**ROMI has answered a notice to perform whose deadline this record cannot state.**
The detailed rebuttal ROMI reserved is not written. 🔴 **Fathom returned nothing
for the forty-first consecutive run**, on a day with a recorded Pienissimo call.

---

## 85. Update 2026-11-19 — the client went legal, and the project stopped

**Nightly `requirements-check`, watermark 2026-11-18T22:00Z, one day.**

🔴🔑 **Pienissimo has sent ROMI a PEC — a legally registered Italian notice —
dated 17 November 2026.** Its subject, verbatim: _"Formale contestazione delle
attività di implementazione Salesforce – **Sospensione del golive del 16 novembre
2026** – Messa in mora e diffida ad adempiere ai sensi degli artt. 1454 e 1662
c.c. – **Contestazione della cosiddetta «fase 2»**"_ →
[#375](../notes/items/OI-375%20Pienissimo%20sent%20a%20PEC%20contesting%20the%20implementation%20and%20suspending%20the%20go-live.md).

It reached ROMI on **18 November by telephone** — Gianpaolo Motta called Elena
Spini during her last day of leave for an urgent call with Angelo and Andrea G. —
and the project team on **19 November at 08:00 CET**, in the marketing group DM.

⚠ **The document was not found.** It is not in the mailbox searched and no copy
is in Drive, so everything known of its contents is Elena Spini's account on
[the 19/11 internal call](../notes/meetings/2026-11-19%20INTERNA%20Check%20temi%20PEC.md),
which she deliberately held on Meet so it would be recorded. She declined to read
the PEC out. 🔴 **Art. 1454 c.c. works by a fixed term, and no deadline is
recorded anywhere.**

### The grounds, as ROMI understands them

1. 🔴 **Reports and dashboards are missing** — and conceded as contractual:
   _"le dashboard che mancano, che sono nel contratto e mancano, ok?"_ The client
   never gave a requirement for them, _"non c'hanno dato nessun requisito"_, and
   the requirements meeting planned for them never happened. The only requirement
   in existence is one sentence from **Marco Montesi, who has resigned** →
   [#377](../notes/items/OI-377%20Reports%20and%20dashboards%20were%20never%20built%20and%20have%20no%20requirements.md).
2. 🔴 **Training is missing**, specifically the **marketing** half. ROMI's answer
   is a calendar, not a denial. The commercial half is asserted as _"più di 5
   giorni da 8 ore di formazione col cliente … è tutto registrato"_ against a
   contractual 20 hours — ⚠ and **this repository holds no training record at
   all** → [#378](../notes/items/OI-378%20Marketing%20training%20is%20undelivered%20and%20the%20client%20did%20not%20attend%20the%20final%20test.md),
   [#246](../notes/items/OI-246%20Key%20User%20training%20cannot%20be%20completed%20before%20the%20new%20go-live.md).
3. 🔴 **«Fase 2» is contested in full**, with its additional cost, on the claim
   that _"tutti i punti della fase due sono inclusi nel contratto"_ →
   [#342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md),
   [#343](../notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md).
   ⚠ No euro figure transcribed.
4. ⚠ **The 16 November go-live is itself contested**, which ROMI disputes because
   the client proposed that date ([#268](../notes/items/OI-268%20The%20client%20proposed%20a%20go-live%20calendar%20of%2016%20November.md)) —
   _"non puoi contestare il 16 quando io ti ho fatto il favore che il 16 andava bene?"_

### What stopped

🔴 **Fase 2 is stopped** — _"Quindi per ora fase due, stop."_ The seven-release
roadmap to April 2027, the R1 reverse gear of 14 December and the maintenance
pricing are suspended, not re-planned ([#349](../notes/items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md)).

🔴 **Everything else is frozen.** Aurel Mrruku had already told Anita Aga _"di
non toccare più niente su pianissimo"_; Elena Spini confirmed _"il resto fermi
tutti"_. He had asked at 09:12:30 CET _"devo fermarmi su questo progetto?"_ and
got the answer four hours later through a call and a DM, never in writing →
[#376](../notes/items/OI-376%20All%20Pienissimo%20work%20is%20frozen%20except%20reports%20and%20dashboards.md).

🟡 **R0 stays in production** _"per ora"_, after Elena Spini wrote to Angelo —
so the only Fase 2 code in the org remains there while Fase 2 is disputed.

🔴 **ROMI's project manager may no longer speak to the client** — _"ormai non
posso più parlare con il cliente"_; approvals go via Giancarlo and Angelo, ⚠
neither surname established → [#348](../notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md).

### The one thing authorised

Lead and Opportunity reports plus one Home-page dashboard for the agents, with
two further reports on orders and invoices, built by **Anita Aga in UAT only** —
_"confermo niente PROD per i report/dashboard"_, _"facciamo solo UAT"_ — for an
**internal** review on **20/11 at 09:30**. 🔑 Its purpose is stated plainly:
_"così almeno nella risposta noi diciamo che abbiamo tutto."_

⚠ An unresolved process disagreement sits inside it: Elena Spini holds reports
are configuration that could be made straight in production; Aurel Mrruku that
_"anche un campo, anche una label deve passare sempre"_ through UAT and git. The
work went to UAT, but her closing position was _"fai come vuoi"_, so the rule
rests on practice rather than decision.

### 🔴 And the client did not come to the marketing test

`[ROMI-PIENISSIMO] - Test Finale Flusso MKT`, 19/11 **09:31 CET**: five
Pienissimo addresses invited, **only Elena Spini and Fabrizio Mastracci
attended**, 00:14:29, closed after a two-minute wait →
[the meeting](../notes/meetings/2026-11-19%20Test%20Finale%20Flusso%20MKT.md).

🟢 **What went unseen:** both marketing flows **complete** with landing pages
shared, test records re-blanked, and mini-campaigns needing only a date change so
the client could test unaided. 🔴 **The offer to mail that test pack was left
unassigned.** ⚠ Pienissimo Live is **25 November**.

### What moved anyway

🟢 **Two rows closed on the client's change sheet** — `Categorie` and
`Sottocategorie`, `IN LAVORAZIONE` → `SI`, **seven of nineteen now done** —
edited at 07:30:07Z **by Elena Spini, not the client**, the first ROMI-hand edit
of that file. ⚠ The client has not confirmed it, and the mandatory-field half of
those rows is still an unruled v1.7 candidate. 🆕 Column A is `Priorità` with `1`
on four rows, and row 5 now adds _"+ rinominare fonte in origine"_ — ⚠ neither
dated → [#344](../notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md).
🔴 **The four `IN LAVORAZIONE` rows are now halted mid-work**, and Elena Spini's
own 13/11 workbook — **due Friday 20 November** — has still never been found, a
fourth window.

🟡 **The date format has an account at last.** Aurel Mrruku: announced to the
client on Monday 16/11, _"li porto col rilascio del 18, quindi c'è traccia del
18"_, contract due _"prima del 24"_. An **org-level Locale change is not
metadata**, which is exactly why the 60-file delta could never show it. ⚠ Still
an account, not a verification → [#358](../notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md).

🟢 **The Mexal panel's provenance is established** against a direct challenge:
it is a **button panel, not a dashboard**; **Fabrizio Paganelli asked for it**
verbally on 16/11 and in writing the same day; and it went **UAT → Prod** →
[#370](../notes/items/OI-370%20The%20client%20cannot%20run%20the%20Mexal%20syncs%20by%20hand.md).
🔴 Its two commitments are unmet a third day and now have nobody to send them.

⚠ **ROMI's own project manager would not have made the 18/11 release** — _"non
avrei fatto un rilascio così … hanno l'ennesima cosa in più"_, and _"e contestano
pure"_. Her testing objection was never answered →
[#374](../notes/items/OI-374%20The%2018%20November%20release%20mail%20tells%20the%20client%20the%20order%20contract%20flow%20is%20live.md).

### Unchanged

**One commit in the window** — `026cc33`, `Reports, Dashboards and Home Page
Layout edits`, Anita Aga, 17:52:37+01:00, on **`DevAnita19`** and **unmerged**;
`DevMain` stays at `1a46bf2`, tree clean. 🔴 `#tproj-pienissimo` silent a
**seventh** day · 🔴 the dev group has **never** answered a nightly report ·
⚠ **Fathom returned nothing a fortieth consecutive run**, on a day with two
recorded calls · the Slack canvas unchanged since 20.08.2026, **91 days** ·
⚠ the register stays **v1.6** · **the org was not opened**, so `STATUS.md` and
its Notion mirror are **stale** · 🔴 Zoho expired on 31 October, unmentioned for
an eighteenth sweep · no Apex test class was written or proposed.

## 84. Update 2026-11-18 — the release went to production, and the client was told more than the delta can show

**The 18 November release is live. The whole `DevMain` delta went into Pienissimo Prod in three quick deploys, the Mexal sync buttons and the agent home page with it, and Pienissimo received the first written release note of this project. Two of the things that note tells the client are not supported by anything in the delta.**

### What went in

|                      |                                                                                                                                                                                                                                                                                                                             |
| -------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Delta                | `4478915..4d18d57`, **60 `force-app` files**                                                                                                                                                                                                                                                                                |
| `0AfSW000001Malp0AC` | **13:43:49Z** — 33 non-Apex components: Lead/Opportunity `Categoria__c` and `Sottocategoria__c` with their record types, `LeadSource` with Italian labels, `Asset.Ordine__c`, the Quote list views, the Opportunity compact layout, 3 flexipages, 4 layouts, 6 LWCs, and the `Agente` and `Full_Permission` permission sets |
| `0AfSW000001Map30AC` | **13:45:39Z** — a permission-set restore, see below                                                                                                                                                                                                                                                                         |
| `0AfSW000001MbQ90AK` | **14:23:28Z** — the Mexal home-page bundle: `MexalSyncController` and its new test, `mexalSyncPanel`, `Getting_Started_Home`, `salesHomeTemplate`, 3 donut reports, the Sales app with the Admin home assignment                                                                                                            |

Everything except two standing exclusions — the `Agente` profile, and the community locale, which production already carries as `it` — is now live. Each deploy was verified by re-retrieval from the org.

🟢 **PR #131 merged `DevAnita17`** at 14:25:29 CET, taking `DevMain` from `92899c3` to `1a46bf2`. The Asset `Ordine__c` field and the Italian price formats that were stranded unmerged yesterday are no longer stranded.

### 🔴 A two-minute production regression, caused and fixed in the same session

The branch's `Agente` permission set carries the Event and Task grants **read-only** and `standard-Event` as `Available`; production had them **editable** and `DefaultOn`. Those entries were left out of the deploy on the assumption that omitted permission-set entries survive. They do not. Production lost **15 Event/Task field grants and the Event tab**, three days into live use, and had them back at 13:45:39Z, verified by SOQL.

🟢 The source was then aligned to production — `Agente` and `Full_Permission` retrieved from Prod into `force-app` and committed in `1a46bf2` — so redeploying either file no longer revokes anything.

### 🟢 The Mexal buttons were promised by today, and they are live

The bundle missed the first deploy: validation `0AfSW000001MafN0AS` passed 40/40 components and 176/176 tests but returned **74.55%** org coverage, **65 lines short of the floor**, because `MexalSyncController` had 211 lines at 0%. A test class was then written on Aurel Mrruku's explicit request — eleven tests, 11/11 in UAT, the controller at 92% — and validation `0AfSW000001MbMv0AK` passed **186/186 at 76.36%**. ⚠ Recorded here as state, per the standing instruction; the developer updated [the deploy-risk record](../notes/risks/Risk%20-%20production%20deploy%20is%20blocked%20by%20Apex%20coverage.md) himself.

🔴 **Two commitments around it are still unmet, a second day**: the documentation promised on the 16/11 call, and the mail to Sabatino Rinaldi with the exact job times so the client's own nightly procedures do not collide with the 05:00 round.

### 🔑 The first client release note — and what it claims

`Rilascio 18/11/2026`, **14:40:26Z**, from Aurel Mrruku to `amministrazione@pienissimo.com`, Fabrizio Paganelli and Sabatino Rinaldi, with Elena Spini. Its headline is not on the change list at all:

> _"abbiamo rilasciato in produzione la Change Request (CR) per la generazione automatica dei contratti a seguito degli ordini ricevuti da WooCommerce … L'invio tramite DocuSign, come richiesto, dopo la conferma di ricezione dell'ordine da Mexal."_

🔴 **Three things the mail does not say** → [OI-374](../notes/items/OI-374%20The%2018%20November%20release%20mail%20tells%20the%20client%20the%20order%20contract%20flow%20is%20live.md):

1. The manual-steps row _"Configure DocuSign in Prod for the attachment of the pdf in orders"_ was edited **fourteen minutes later** and is **still blank for production** (OI-373).
2. **The return path does not exist.** `force-app` holds the order send classes and no order-side return handling, unchanged since 3 November (OI-322). The contract goes out and the signed document has nowhere to come back to.
3. The code is **six days old** — it went to production on 12 November at 16:19Z — and **no smoke test on a real order has ever been recorded**.

⚠ A blank tracker cell is not proof the step is undone, and the author of the mail is the person who would have done the configuration. ⚠ ROMI's project manager was **out of office**: Elena Spini's auto-reply to this very mail, forty seconds later, states leave _"fino al 18/11 compreso"_.

### 🔴 The date format is declared done, and nothing in the delta changes a date

Row 1 of the client-facing change recap was moved to **`Già fatto`** at 10:37:52Z, and the release mail lists _"Formato date: aggiornato al formato italiano"_.

The 60-file delta contains **no Visualforce page, no PDF or email template, and no date-format edit of any kind**. What shipped is `Intl.NumberFormat("it-IT", EUR)` in six LWC bundles, and the community locale was excluded from the deploy because production already has `it`. 🔑 The only mechanism by which the claim can be true is the **org-level Locale** — not metadata, no trace in the repository, and the developer's own stated fix. ⚠ **The org was not opened in this run**, and the date in question is on the signed quote PDF that reaches Pienissimo's own customers. Nobody has reported looking at one since. → [OI-358](../notes/items/OI-358%20The%20org%20is%20not%20set%20to%20Italian%20date%20and%20number%20formats.md)

### 🟢 The paperwork moved with the code

- **Seven of the twelve rows** of [the change recap](../notes/The%20Pienissimo%20recap%20of%20open%20changes.md) now read `Già fatto` — rows 1, 2, 3, 5, 6, 7 and 8 — edited by Anita Aga at 10:37:52Z. Only the status column changed; every note and date cell is as it was on 12 November.
- [The manual-steps tracker](../notes/Manual%20Steps%20Pienissimo%20tracker.md) has **five of seven production cells filled**, the most it has ever shown: the Lead Source translation closed today. 🟡 Its scheduled-jobs cell is unchanged a third reading, but the deployment session verified in production that the six Mexal jobs and `Quote Negotiation Aging - Daily` are `WAITING` — so the jobs exist, and only the question the row actually asks, **whose identity they run as**, is still open.
- ⚠ One wording difference worth keeping: the mail says _"eliminato il valore «Altri servizi»"_, while the metadata **deactivated** it rather than deleting it — which is the correct treatment, and not what the client has been told.

### 🔴 The client said nothing, for a third day

No mail from anyone at Pienissimo, no `#tproj-pienissimo` message since 13 November, no Drive change by the client, no meeting — Fathom returned nothing for the **thirty-ninth** consecutive run — and nothing from Kreosoft, DocuSign or Anticipay.

🟡 **The Fase 2 deck was reopened by Andrea Galotto** at 11:42:03Z, nine days after its last edit; Drive keeps one revision, so what changed cannot be established, and the deck read in full today is unchanged on every element the record holds. **Eight days** after Andrea Galotto's mail of 10 November there is still no answer → [OI-342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md).

🔑 The only account of the silence comes from ROMI's own side — Aurel Mrruku to Elena Spini in the ROMI DM at 10:38:22 CET, as she flew home: _"si Lunedì abbiamo fatto dei test in prod ed è andato tutto bene. poi e arrivato **la loro direzione in ufficio** e non si sono più fatti sentire."_ ⚠ _"la loro direzione"_ is not named, and nothing connects it to Daniela Morgese. Elena Spini returns **19 November**.

## 83. Update 2026-11-17 — the 18 November release took shape in a day, and the one change the client escalated is not in it

**One day after the users went live, eleven commits and three merged pull requests assembled the 18 November release on `DevMain`. Six rows of the client-facing change recap moved into source. The quote PDF date format — the row the client escalated because it reaches his own customers — is not among them. The client, for its part, said nothing at all.**

### What was built

`DevMain` moved from `18a106a` to `92899c3`: **52 files, +4,250 / -198 lines**, through **PR #128** from `DevAnita16` (10:15 CET), **PR #129** from `DevAnita_Modifications` (15:37) and **PR #130** from `DevMain_ExperienceCloud` (15:58).

| Recap row | Request                                           | What landed                                                                                                                                             | State                          |
| --------- | ------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------- | ------------------------------ |
| 1         | Italian formats everywhere                        | Community site locale `en_US` → `it`; `Intl.NumberFormat("it-IT", EUR, 2 decimals, grouping always)` in `quoteAcceptancePage` and `quoteManageProducts` | 🟡 currency and language only  |
| 2         | Categoria/sottocategoria values                   | Lead and Opportunity `Categoria__c` / `Sottocategoria__c` and five record types                                                                         | 🟢 done as asked               |
| 3         | Primary quote in the list view and compact layout | `Is_Primary__c` into four Quote list views, a new `mine` view, `Opportunity_Awesome_Companct_Layout`                                                    | 🟢 done as asked               |
| 5         | Italian lead-source values                        | `LeadSource.standardValueSet`, 124 lines                                                                                                                | 🟢 on `DevMain`                |
| 6         | Note object linked to Account                     | `RelatedContentNoteList` on two layouts, `AttachedContentNotes` on the Azienda and Locale record pages                                                  | 🟢 done as asked               |
| 7         | Reference order in the Account's Asset view       | a new Order formula field on Asset                                                                                                                      | 🟡 `DevAnita17` only, unmerged |
| 8         | Home page and calendar for agents                 | `Getting_Started_Home` flexipage, `salesHomeTemplate`, three donut reports, `standard-Event` `DefaultOn` on the `Agente` profile                        | 🟢 both halves built           |

🔑 **Row 2 was verified rather than assumed.** `Altri Servizi` and `Generica` are still present in the value set but carry `isActive: false` — the correct way to retire a picklist value without orphaning the records that hold it. So _"drop `Altri servizi`"_ is met and _"check `Generica`"_ is answered the same way. `Cassa Zucchetti` is kept, `Libro` added, along with `Corso`, `Pacchetti`, `Servizi Mktg`, `Piattaforma` and `Servizi Revenue`.

🟢 **The Mexal sync buttons the client was promised by 18 November are merged**, a day early: `mexalSyncPanel` with a 169-line controller, 164 lines of CSS and **two Jest specs, one of them for the unauthorized path** — so who may press the buttons appears to be answered in code rather than assumed, which is how it was left on the call. ⚠ `MexalSyncController.cls` is 400 lines of new Apex **with no Apex test class**; recorded as state, not acted on.

### 🔴 The date format is nowhere in the release

Fabrizio Paganelli asked for it by priority on 16 November, looking at a quote PDF signed on the go-live call: _"visto che questi documenti hanno una rilevanza verso i nostri clienti, dagli la priorita, se riesci a sistemarlo anche in giornata."_ He accepted _"facciamolo domani mattina"_ — which was today.

The 52-file delta contains **no Visualforce page, no PDF template, no email template, and no date-format change of any kind**. What shipped is money and language. The release is tomorrow, and the org-level locale — the developer's own stated fix — is still untouched.

### 🔴 Two new production gaps, and one that was never re-checked

[The manual-steps tracker](../notes/Manual%20Steps%20Pienissimo%20tracker.md) grew from five rows to seven at 10:46:26Z, edited by Anita Aga rather than its owner. Both new rows are blank for production:

- 🆕 **Configure DocuSign in Prod for the attachment of the pdf in orders** — opened as [OI-373](../notes/items/OI-373%20DocuSign%20is%20not%20configured%20in%20production%20for%20the%20order%20PDF%20attachment.md). 🔑 The **order** path, not the quote path: `DocuSignOrderEnvelopeService` and `DocuSignOrderEnvelopeQueueable` have been on `DevMain` since `54adb2e` on 9 November, so the send is written, the production configuration is unticked, and the return trigger is still unbuilt (§ OI-322). The stage sale contract is due in production before Pienissimo Live on 24-26 November.
- 🆕 **Change the Translation of Lead Source in Italian** — whose metadata had merged **31 minutes earlier**. A standard value set is deployable, so what remains to be clicked here is undefined; the two records may be tracking one piece of work twice.

⚠ **Row 3's scheduled-jobs cell is unchanged since 12 November**, word for word, although the three Mexal schedulers were rescheduled in production on the 16th and the new times were approved by the client in writing. The cell was not re-verified, and it leaves one question genuinely open: the row asks for the jobs to run **as `amministratore pienissimo`**, scheduled Apex runs as whoever scheduled it, and nothing establishes whose identity the reschedule carries. That would not show up as a failed sync, only as one running with the wrong permissions.

### 🔴 The client was silent, and a promised answer lapsed

Nothing arrived from Pienissimo in the whole window — no mail, no `#tproj-pienissimo` message (none since 13 November), no Drive change, and nothing from Kreosoft, DocuSign or Anticipay. Fathom returned nothing for the thirty-eighth consecutive run.

**Daniela Morgese's Fase 2 answer was expected today** — Elena Spini's own guess, _"sparo martedi"_ — and did not come. Nobody is chasing it: she declined a written chaser on the 13th and has been on leave since the 16th, back on the 19th. Seven days after Andrea Galotto's mail of 10 November, ROMI is still building against a document the client has not approved.

Also still unanswered: Sabatino Rinaldi's request for the Mexal integration APIs (16/11 15:54Z), Fabrizio Mastracci's go-ahead on the Pienissimo Live forms, and any report of the deferred WooCommerce retest.

### 🟡 Quote acceptance was retested, and something went to production unexplained

The Landing Page site was published to the partial sandbox **seven times between 13:51:16Z and 14:24:26Z**, and a quote-acceptance mail for quote `00000322`, labelled _"Preventivo - test 11/17 2"_, went out at 15:29:41Z — the second test of the day by its own name.

⚠ **The same site was published to production at 14:40:33Z**, by `Tech Romi` — **ten minutes before** the Italian-locale commit and eighteen before PR #130 merged. On a project with an established habit of changing production first and retrieving afterwards that is suggestive, but **nothing in this sweep establishes what the production publish contained**. It is recorded as a timestamp, not as a deployment.

Two further Salesforce confirmations arrived unattributed — an org-wide sharing-defaults change completed at 13:46:32Z and an organization-wide email address verification at 16:41:26Z. **Neither names the org**, and nothing connects them to Pienissimo.

## 82. Update 2026-11-16 — the users went live, the Opportunity rule was rewritten mid-release, and the first real shop order failed

Nightly `requirements-check`, watermark **2026-11-12T22:00Z**, four days — the go-live
window. **Two Pienissimo meetings were drilled, both from full transcripts**: the 13/11
**Richiesta call urgente** (14:03 CET, 00:27:14, called by the client that lunchtime) and
the 16/11 **Ultimi Check PROD** (09:14 CET, **02:17:59**, six people, the first morning of
real use). Items **#365 → #372** opened; **#338, #355 and #360 closed**; #352 retitled
because its premise turned out to be false.

### The Opportunity is now won at the first collected invoice, and it cannot go back

The client called an urgent meeting at 13:05 on Friday 13 November, in the middle of the
final production release, and opened it by taking the blame: Sabatino Rinaldi — _"nostra
culpa perché c'è stato tra di noi non ci siamo capiti e sta roba non va bene."_ The rule as
built was the rule as specified: an Opportunity closed won when the order was paid in full.

Elisa Migliano gave the business reason — a Performance Plus sold over twelve monthly
tranches only closes at the twelfth, and _"questo è lato commerciale sbagliato … non è
proprio un dato corretto a livello statistico, a livello commerciale, a livello
marketing."_ The new rule: **Vinta at the first collected invoice**, explicitly the first
_invoice_ and not the first tranche, because one invoice can carry several tranches.
WooCommerce included. It was built the same evening.

ROMI put it in writing within the hour. Elena Spini's mail of 13/11 14:46:20Z calls it
_"**in deroga a quanto previsto nel Blueprint**"_ and closes _"altrimenti procediamo con il
rilascio come descritto."_ 🔑 That is ROMI's formal position on the record — and it sits
awkwardly beside the client's own live claim that the stage sale contract _was_ inside the
Blueprint, which ROMI has still not answered.

🟢 **It was proved end to end in production on 16 November**, on a real order: a
Performance Plus quote with four tranches, signed through DocuSign, the order into Mexal,
part-invoiced, the first invoice paid. The invoice and its scadenza went paid, the order
correctly stayed out of `Fatturato` because not everything was invoiced, and the
Opportunity went `Vinta`. Fabrizio Paganelli — absent from the call that decided it —
restated the general rule himself and had it confirmed.

🔴 **What it costs.** The Opportunity never comes back. Aurel Mrruku said so three times:
_"non c'è nessuna casistica che mi fa portare indietro l'opportunity."_ Worse, a manual
rollback is unrecoverable, because the later payments do not re-fire a rule that triggers
only on the first. The case that needs it — a payment registered by mistake and reversed in
Mexal — is the client's own example, quoted second-hand while its author was elsewhere.
The agreed answer is a System Admin editing by hand, with _"dei dati che non matciano con le
logiche che avete implementato."_ To allow even that, **the editing lock on a won
Opportunity's order, lines and assets was relaxed**. The invoice-date rule that would fix it
properly is parked on a Fase 2 that is still unapproved. No admin runbook exists.

### Three things broke on the first morning

**The nightly Mexal syncs had failed**, and the cause is new and not ROMI's: Mexal runs its
own nightly procedures that eject users. Fabrizio Paganelli — _"ci sono delle procedure che
girano in notte su Mexal che **buttano fuori gli utenti** … quindi qualsiasi procedura non
funziona."_ The 01:00 and 02:00 runs returned HTTP 500; the 03:00 quote reminder, which does
not call Mexal, succeeded. Re-run on the call, 109 articles came through. The jobs then
moved to two rounds a day, which the client approved in writing the same morning as
`PUNTO 5` — ⚠ asking for the afternoon round to end at **14:00**, where what was deployed
runs 13:00 to 13:30, and nobody has told him.

**Lead conversion threw again in production, at 09:16:51Z**, with a different and broader
error than on 5 November — insufficient access on the Opportunity record itself, not merely
its fields. The cause is audible in the room: a named user was converting leads before
anyone had told the team how to work. Marco Montesi — _"li ho già avvisati tutti stamattina
… **anche perché non sappiamo come muoverci**."_ The only mitigation applied was asking
people to stop.

🔴 **The first real WooCommerce order never reached Salesforce.** Sabatino Rinaldi revealed
that the plugin flag had **never been switched on** — five days after the connection was
reported live — switched it on during the call, placed a real order, and it died on a
product code match. Three substitute article codes were tried and every one was inactive,
because Fabrizio Paganelli had spent Sunday changing the Mexal gruppo merceologico on the
Performance Plus articles so the tutors would not see them, and the sync turns that into
inactive products. Nobody had compared the deactivated set against what the shop sells. The
retest was deferred to the afternoon and this sweep found no record of it. **The shop is
live with a mismatched catalogue.**

### The migration is done, and the fake VAT values were never used

8,307 Aziende, 4,873 Locali, 17,775 Contacts, **49,811 Leads**, 63 orders in and 32
deleted, 10,969 invoices, 15,670 scadenze, **19,574 tickets available and not one ticket
mail sent**. 🟢 Every open end of the order load closed: the 28 orders of six unknown
customers stay permanently out by the client's own choice, order 77241's date is confirmed,
and the 33 invoices with no customer are explained — their 2022-23 orders were never
imported, and an invoice reaches its customer through its order.

🔑 **The invented company and VAT values promised to the client on 11 November were never
written.** `Partita IVA` is not mandatory on Lead; only `Company` is. Aurel Mrruku caught it
opening the 13/11 call, Elena Spini conceded it on the record — _"mi ha ripreso, ha detto
che si può mettere anche blank, quindi è ancora meglio"_ — and the three of them chose
`Referente Importato` as the placeholder instead. ⚠ The mail the client formally approved
still describes a cleanup of values that will never exist.

🔴 **The marketing consent on those 49,811 leads was settled in two lines of a call.** Aurel
Mrruku: _"sì, li metto tutti a true"_; Sabatino Rinaldi: _"chiaro, per forza tutti."_ No
written basis was asked for or given, and 41,880 of those rows carried no consent in the
source file at all.

### Metadata typed into production, while the users worked

Four Product2 picklists were edited inside Production Setup during the call, with the
developer dictating the click path: `Anno accademico`, which existed only on Campaign;
`Tipo bundle`, which gained a value one of the client's own people argued against;
`Evento di origine`, which **had no values at all** and whose dependency had to be rebuilt
by hand; and the Bundle record-type permission, granted live. None of it is in `force-app`,
and the suspicion that the slash in `2026/27` breaks the dependency was raised and dropped
without a verdict.

### What is owed, and when

The **18 November release** carries the quote creation on WooCommerce orders, the Italian
date format on the client-facing quote PDF — which Fabrizio Paganelli asked be prioritised
because _"questi documenti hanno una rilevanza verso i nostri clienti"_ — and the manual
Mexal sync buttons the client asked for in writing. **Elena Spini's change list is due
Friday 20 November**, and ⚠ a second, newer workbook of changes from the tutor tests was
sent on 13 November and is not in the repository.

🟢 Two commits exist on `DevAnita16` and nowhere else: a home-page Mexal sync panel with
`MexalSyncController.cls` (`f2a3294`) and Italian `LeadSource` labels (`13b16da`), both
unmerged and undeployed as of this sweep.

### Still unanswered, and now urgent

Fase 2 was not approved on 13 November despite the reminders. 🔑 Sabatino Rinaldi named who
decides — **Daniela Morgese** — and Elena Spini set the expectation herself:
_"vediamo risposta entro … sparo martedì"_, i.e. 17 November. Meanwhile 🟢 the stage sale
contract analysis **is approved** and is being built as the first Fase 2 release, due in
production **before Pienissimo Live on 24-26 November**, with no developer committed for
December.

And new business is still being keyed into Zoho: the commercial team was told to re-enter
its Zoho opportunities by hand, the Pienissimo Live registration forms are built and tested
and waiting on one word from Fabrizio Mastracci, and the consent field those forms should
write has gone unnamed for a fourth window. 🔴 **The project manager is on leave from 16 to
18 November**, so for the first three days of real use the only ROMI presence on this
project is the developer.

## 81. Update 2026-11-12 — the migration is loaded tomorrow, and the client's commercial lead has resigned

Nightly `requirements-check`, watermark **2026-11-09T22:00Z**, three days. ⚠ **A run did
execute on 10 November and its work never reached the repository**: commit `17b3bc1` was
blocked twice by the environment's publication classifier, so items **#351 → #356 were
announced to the ROMI dev group on Slack and never existed here.** They are rebuilt in this
section and in the tracker from the original sources, not from that report.

**Four Pienissimo meetings were drilled, all from full transcripts**: the 10/11 Referenti
call (14:35 CET, 00:12:27), the 10/11 internal follow-up (16:02 CET, 00:41:42), the 12/11
**Check Pre-Import** with the client (11:03 CET, **02:06:02**, five people — the longest
client session since 3 November) and the 12/11 Modifiche Marco call (17:44 CET, 00:46:31).

### The client's commercial lead and web counterpart are both leaving

**Marco Montesi has resigned** and **Sabatino Rinaldi is also leaving**, both said by
Fabrizio Paganelli on the 12/11 call — _"Marco è di[missio]nario. **Marco Montesi**"_ and
_"**Sabatino va via**"_. ROMI learned it in the room; Elena Spini's recorded reaction is one
word. Marco Montesi owns every one of the twenty Sales change requests, the home-page work
queue and the lead-source list; Sabatino Rinaldi holds the WooCommerce plugin, the shop
credentials, the two public lead forms and the Lead migration file. **No leaving date,
successor or handover exists for either** (#357).

### The migration

Final plan, loading **Friday 13 November** with the weekend as contingency and everything
ready for **Monday 16 November 09:00**. The client stopped working in Zoho on 12-13 November
and must re-key those two days by hand on Monday; those orders do not reach Mexal. Four files
arrived on 12 November — Account, **Referenti (67,154 rows)**, Locali with Mexal codes, and
the orders workbook — and none was opened, because all four carry real customer records.

Two changes of substance. **Thirteen real orders cancelled in Mexal must be deleted from
production first**, in an org deliberately built so that orders cannot be deleted: each one
takes its assets, event links and tickets down with it, by script, in production, on the eve
of go-live (#360). And **the delta is no longer insert-only** — the client required updates
to the 19 modified orders, and Aurel Mrruku agreed: _"Ok, vado in modifica"_ (#310).

### The referenti decision, and the price of it

The answer #290 had been waiting for since 4 November arrived in writing on 10 November and
was confirmed by the client on 11 November: the uncoded referenti become standard Leads with
`Lead from Zoho` and `Referenti Marketing` set, surfaced through one list view, with cleanup
on the client (#351). **#290 closes.**

What it cost is #352. `Company` and `Partita IVA` are mandatory on Lead, which nobody had
checked before the commitment was sent — the doubt arrived 33 minutes after the mail. The
resolution is to write invented progressive values into both fields for roughly 50,000
production records. Aurel Mrruku's first answer was _"nop"_; it was put to the client in
writing on 11 November and **approved**. Neither cleanup option has been chosen, visibility
has no design, and the 107 mis-coded rows went unmentioned.

### What went right

**Anticipay works in production and #312 closes.** A live WooCommerce order on the 12/11
call ran the whole chain — shop → Salesforce → Anticipay (verified 11:40, ATECO returned) →
Mexal — the first complete run in production, confirmed to the supplier the same morning.
Nothing says what changed: the supplier had denied any problem, and the failure description
asked of ROMI was never written, so the item closes on a working result rather than a
diagnosis. **WooCommerce itself is live**, connected by the client on 11 November (#354),
though the shop still accepts an invalid province that breaks Mexal silently, twice now.

**The ticket flow got its two missing rules** — a send date in the future never fired, and
the exit on event end date had been written and forgotten. #230, gating since 13 October,
went unnamed for a second consecutive hour of work on that same flow.

### Two holes with no mechanism at all

**An interrupted contract cannot be unwound** (#359). A customer who stops a twelve-tranche
service at six leaves tranches, released assets and sent event links with nothing to cancel
them, and a credit note requires tickets to be annulled rather than merely unavailable:
_"Per il momento non l'abbiamo previsto."_ It is the same missing reverse gear as #331 but
wider, and it was parked on a Fase 2 shopping list it appears in no Fase 2 document of.

**Pienissimo Live attendance cannot reach Salesforce** (#361). The 24-26 November event's
tickets and QR codes are all Zoho's, the supplier has built nothing, and ~450 attendances
will be back-filled by hand-matched record ids with Campaign Member abandoned for that
edition.

### Four days to go-live, and production is not ready

The org **was never set to Italian** — dates in American order, separators inverted, no space
before the euro sign — found by the tutors at training rather than by any test (#358). The
**marketing and Performance Plus profiles do not exist** and are scheduled for the week after
the users start, with the marketing walkthrough booked for 19 November, before the profile it
needs (#363). **Three of four scheduled jobs are unscheduled** in production, confirmed in
ROMI's own tracker and named as Aurel Mrruku's (#334, #301). **There is no logo.** **Agents
can see neither the calendar nor any home page**, and the home page was never designed (#364).
Licences, at least, are not the constraint: twelve, nine in use, three free (#341).

All of the post-training change requests were deferred to next week and the client was told so
the same evening, in [a twelve-row recap](../notes/The%20Pienissimo%20recap%20of%20open%20changes.md)
that is ROMI's first formal answer to #344 — whose sheet now carries a verdict on most of its
twenty rows.

## 80. Update 2026-11-09 — the Fase 2 roadmap grew a release, a reverse gear and a month, and the only developer said he cannot do December

Nightly `requirements-check`, watermark **2026-11-06T22:00Z**, **three days** — no
run on 07/11 or 08/11. **Two Pienissimo sessions were recorded and both were
drilled**, the first in days:
[the internal review](../notes/meetings/2026-11-09%20INTERNA%20Review%20temi%20Fase%202.md)
(10:01 CET, 00:26:39, Aurel Mrruku and Elena Spini alone, **full transcript**) and
[the client review](../notes/meetings/2026-11-09%20Review%20temi%20Fase%202.md)
(10:29 CET, 00:56:14). 🔴 **The client session's transcript exists only from
`00:30:41`**; its first half hour is held on the Gemini auto-summary alone, which
this project's records have caught contradicting transcripts before, and is marked
as such throughout.

### 🟢🔑 Seven releases, accepted, to 12 April 2027

| Release | Content                                                         | Go-live                                       |
| ------- | --------------------------------------------------------------- | --------------------------------------------- |
| R0      | Contratti post-vendita da palco                                 | **Nov 2026**, before Pienissimo Live 24-26/11 |
| **R1**  | **Aggiornamento scadenziario**                                  | **14/12/2026**                                |
| R2      | Annullamento e cambio nome, plus the provisional contact import | **14/01/2027**, before the Academy 19/01      |
| R3      | Info Point ⇆ Salesforce                                         | **15/02/2027**                                |
| R4      | Eventi multi-edizione e multi-giorno (Mastery)                  | **08/03/2027**                                |
| R5      | Integrazioni e notifiche (Zoho, GLS, Teachable, WhatsApp)       | **22/03/2027**                                |
| R6      | Note di credito                                                 | **12/04/2027**                                |

**`Pienissimo Offerta Fase 2_V.4`** appeared at **20:34:39Z** that evening, created
by Andrea Galotto and still being edited at 21:43:06Z. 🟢 **It fixes everything
[OI-342](../notes/items/OI-342%20The%20Fase%202%20offer%20V2%20reorders%20the%20releases%20and%20contradicts%20itself.md)
was opened for** — one ordering across the summary band, the detail slides and the
timeline; the duplicate `RILASCIO X` slides gone; the scadenziario dated once.

🔴 **And the project plan, modified six hours earlier, still describes six releases
ending 26/03**, with a different meaning for every release number and
`60 - 80 + 10` gg against the offer's `150 giornate`. 🔴 **It also now carries two
estimate slides that disagree with each other**, the superseded one not removed —
the same failure mode as V.2. ⚠ **Which document the client approves on 13 November
is not established.**

🔴 **`150 giornate` did not move**, although Elena Spini told the client on the call
that the estimate _"aumenterà, non può diminuire"_ after going from five releases to
seven.

### 🟢🔑 R1 is the reverse gear, priced and specified

[OI-331](../notes/items/OI-331%20A%20reversed%20collection%20cannot%20move%20the%20order%20and%20asset%20states%20back.md),
the largest unsolved thing in the 4 November production session, is now R1's scope
in writing: a nightly Mexal rate check, and 🔑 _"**Rata non più pagata: l'asset
torna da Disponibile a Ordinato**. Nessun ingresso senza incasso registrato"_, with
_"**Incassi registrati per errore**"_ — this item verbatim — among the covered
cases, and _"**Nessuna email**: aggiornamento dello stato del record"_.

🟢 **The client pulled the detailed technical analysis forward to before Thursday
12 November** and Aurel Mrruku asked to start at once. 🔴 **But the email question
is unanswered**: his objection — _"se sono inviate le comunicazioni come faremo?"_ —
went to Rebecca Marmo, who was on neither call
([OI-350](../notes/items/OI-350%20The%20R2%20date%20and%20the%20ticket%20email%20timing%20conditions%20need%20Rebecca.md)).
⚠ The client believes the work is _"super facile"_.

### 🔴🔑 Nobody is committed to building it

Aurel Mrruku, internally, four days before the client is asked to sign:

> _"**Ti dico già che non lo posso fare dicembre.**"_ · _"devo iniziare per forza su
> **un altro progetto che è enorme** … non ho le risorse a disposizione"_ · Rexhina
> Hysi, Sara Aga and Anita Aga all committed elsewhere · away **17-22 December** ·
> _"**Non facciamo la fase due, Elena, basta, consegniamo fase uno.**"_

Elena Spini's answer was _"dovrò capire con Giampaolo"_ and ⚠ **nothing records her
doing so**; the ROMI weekly tech planning of the same afternoon was checked and
carries no Pienissimo staffing discussion →
[OI-349](../notes/items/OI-349%20Fase%202%20has%20no%20developer%20committed%20for%20December.md).

### 🟢🔑 Maintenance is priced, and Fase 1 support is not

🟢 **Both documents now carry a maintenance line** — the offer a whole slide,
_"COPERTURA **10 giornate, da R0 a R6**"_, reported at each SAL with work beyond ten
days quoted separately; the plan a `Maintenance` row, _"2 giorni al mese (fino ad
aprile)"_, `10` gg, with the per-release transversal line raised from `7 - 9` to
`9 - 11`. 🔑 **Both figures were agreed in the internal half-hour that morning.**
[OI-308](../notes/items/OI-308%20Fase%202%20maintenance%20was%20left%20out%20of%20the%20estimate.md)
closes as an omission.

🔴 **It is still below Aurel Mrruku's stated floor, it stops in April, and it is
still not what the client heard** (_"8 ore al mese"_, uncorrected). ⚠ **Whether the
ten days sit inside or outside the `150` is never stated.**

🆕🔴 **And Fase 1 support after the 16 November user start is in no document with a
figure against it** — Elena Spini: _"qua non l'aveva più messo … E lo dobbiamo
mettere. **Non gliel'ho detto, alla fine non l'ha promesso**"_ →
[OI-348](../notes/items/OI-348%20Fase%201%20post%20go-live%20support%20is%20unassigned%20and%20unpriced.md).
🔑 Aurel Mrruku told the client the same day that production maintenance takes
priority over Fase 2 development.

### 🆕🔑 The contract must be signed by the legal representative

New scope on R0, which is already in development: _"il contratto lo deve firmare
**il legale rappresentante dell'account** … **mi informo anche meglio con
l'avvocato**"_. The identifying fields may never have been built; Aurel Mrruku
offered the existing primary-contact mechanism and both left it at a check to be
done together →
[OI-346](../notes/items/OI-346%20The%20contract%20must%20be%20signed%20by%20the%20account%20legal%20representative.md).
🟢 **The ragione-sociale half is already solved** by the Account's previous-company
code, confirmed on screen. 🔑 It overlaps the open `OP-2`.

### 🔑 ROMI's own paperwork contradicts ROMI's position on the Blueprint

🟢 **`#tproj-pienissimo` broke a five-sweep silence** with a full status post at
09:00:06 CET: go-live **16/11 unchanged**, final data delta **12-13/11**, **12 days
to finish**, and a red flag that the stage contract must be in production before
Pienissimo Live or stage sales have no automatic contract.

🔴 **And it dates the stage-contract requirement to 30 October** — _"Contratti da
palco: nuovo requisito emerso il 30/10"_ — while the functional analysis the client
objected to says the request _"è emersa nella call del 02/11/2026"_. ⚠ That does not
settle whether it was in the Fase 1 Blueprint, **but it removes the easy version of
ROMI's answer**, the recording Aurel Mrruku proposed to find
([OI-343](../notes/items/OI-343%20The%20client%20disputes%20that%20the%20stage%20sale%20contract%20was%20outside%20the%20Fase%201%20Blueprint.md)).
🔴 **A fourth day with no reply to the client**, while R0 is being built and has
just grown a signature requirement.

### 🟡 The Sales change list moved, and so did ROMI's position

🔑 **The same status post carries the first triage rule**: _"**le modifiche di layout
e di campi le facciamo in Fase 1, il resto va in una Fase 2 successiva**"_. 🟡 **And
the sheet itself grew** — range now `A1:D19`, **seventeen rows**, the empty `Task`
row filled, a new per-line quote value request, a fourth column carrying **`CR`**,
and **four rows marked** (`SI`, `SI`, `SI`, `TBD`). 🔴 **Thirteen of seventeen are
still blank**, no row is assigned to a side of the rule, and ⚠ **who marked them is
not established** →
[OI-344](../notes/items/OI-344%20The%20client%20sent%20sixteen%20Sales%20flow%20changes%20and%20none%20is%20triaged.md).

### 🔴 Anticipay moved, and got worse

Andrea Parmeggiani, chased by Fabrizio Paganelli: 🔴 _"**Avevo già verificato che non
avevo rilevato problemi**"_ — so Fabrizio Paganelli asked **Aurel Mrruku** to
specify what fails, and ⚠ nothing shows him answering. 🆕 **Two sandbox alerts fired
the same day with HTTP 404**, a different failure mode from the production timeout.
🔑 **The QR-scanner timeout Elena Spini remembered was Anticipay's**, and both
systems belong to the same supplier. 🟢 Fabrizio Paganelli went to him in person
after the call; ⚠ no outcome appears anywhere. 🔴 **Seventh day, still no date**
([OI-312](../notes/items/OI-312%20Anticipay%20times%20out%20in%20production.md)).

### 🔴 The Referenti answer exists and cannot be reached

Sabatino Rinaldi told Elena Spini **by WhatsApp on Friday** that a solution was
decided with Daniela Morgese — _"la mail che gli ho chiesto di inviarmi non è
arrivata, quindi **non so ancora cosa vogliano**"_. **49,788 rows without a Mexal
code and 107 unmatched** are waiting, the delta is **12-13/11**, and this is the
third consecutive record of a written answer owed
([OI-290](../notes/items/OI-290%20Lead%20and%20Referenti%20migration%20data%20is%20owed%20by%20the%20client.md)).

### 🆕 Two smaller things

- **Salesforce flagged an unsupported SOAP API `login()`** on the production org,
  settled in 73 seconds on recollection rather than inspection, with the notice's
  own deadline never captured →
  [OI-347](../notes/items/OI-347%20Salesforce%20flagged%20an%20unsupported%20SOAP%20API%20login%20in%20the%20production%20org.md).
- 🟢 **The ticket confirmation request flow is documented by its author** — three
  start conditions, five stop conditions and a fifteen-mail ceiling, with the
  cadence held in per-campaign Wait Interval fields →
  [the flow](../notes/flows/The%20ticket%20confirmation%20request%20flow.md). ⚠🔴 **It is
  also the flow [OI-230](../notes/items/OI-230%20The%20ticket%20confirmation%20request%20flow%20queries%20a%20relationship%20name%20as%20a%20field.md)
  has carried as gating since 13 October**, on a query that cannot succeed — the
  description mentions no defect and **is not evidence of a fix**, and the flows come
  back on at the 12-13/11 delta. ⚠ The landing pages promised the same morning did
  not appear.

### Unchanged

🔴 The dev group carried **no human message for a third day** and no nightly report
has ever been answered · ⚠ **Fathom returned nothing a thirty-fifth consecutive
run**, on a day with two recorded calls · the Slack canvas is unchanged since
20.08.2026, **81 days** · 🔴
[OI-212](../notes/items/OI-212%20A%20Ri.Ba.%20rate%20reads%20as%20paid%20before%20its%20due%20date.md)
**unchanged a twenty-sixth night**, now with a remedy dated 14/12 and no developer
behind it · 🔴 **Zoho expired on 31 October and no source has mentioned it for a
seventeenth sweep**, while offer R5 commits to integrating with Zoho in March 2027 ·
⚠ the register stays **v1.6** · ⚠ **no recording or transcript exists for the
11:30-13:00 commercial training** of the same day.

## 2026-11-13 - Production Lead consent checkboxes

**13/11 final verified production scope, following the user correction:** both Lead consent checkboxes are true on all **49,818 unconverted Leads**, with **5,917 net updates** and zero remaining false in that population. All **4 converted Leads retain their original checkbox values**; the 3 initially changed were restored from the backup. All **4,617 email opt-outs** remain; email/fax opt-out fields were unchanged. The Lead consent flow remained active; downstream Marketing Opt-In creation was not checked.

[OI-351 source](../notes/items/OI-351%20Referenti%20without%20a%20Mexal%20code%20are%20imported%20as%20marketing%20leads.md).

## Update 2026-11-25 - reporting release validated and blocked by dynamic-dashboard capacity

PR #132 is merged into DevMain at `56a7020` (verified locally on 25 November). The user explicitly requested the production deployment in this session and selected Amministrazione Pienissimo as the running user for the two administrative dashboards. The reporting package contains five dashboards, ten reports (nine from the branch plus the missing lead dependency), three custom report types, four folders, the Home page/template, reporting navigation and agent reporting access. The three existing Home donut reports already match production and are excluded. Two report types and the lead dependency were retrieved from UAT because they are absent from Git. Production baseline application/permission metadata was preserved and only the reporting changes were added; unrelated Plus-profile assignments and Mexal LWC changes are excluded. Folder shares were mapped to verified active production accounts; two UAT recipients have no active matching production identity and are omitted from the candidate, not granted substitute access. The Lead report record-type filter retrieved as blank/Master plus both existing record types fails deployment; the candidate omits that redundant all-types predicate, retaining the seven production Leads without a record type. Final check-only validation `0AfSW000001NQE90AO` failed solely on the dynamic-dashboard limit and the resulting missing dashboard reference on Home. It reports 24/26 components valid, two component errors; this is validation, not a partial deployment. Production has four existing dynamic dashboards; the three new dynamic dashboards would require at least seven slots. Existing dashboards: Einstein Trust Layer, Activities Dashboard, Sales Engagement Sample Dashboard, Digital Wallet Consumption Insights by Tags. The user instructed that the new dashboards must behave exactly as in UAT, so they remain dynamic. Additional capacity or an explicit decision about existing dashboards is required. No actual deployment or production metadata/data change was made. No report delivery subscription was created. Evidence and the candidate ZIP are in the ignored local `.org-status-cache/report-release-2026-11-25/` directory; retrieve or rebuild them on another machine. Client acceptance and any broader access decision remain unverified.

## Update 2026-11-25 - reporting release completed with the requested fixed running user

The user explicitly changed the running-user decision: all five new dashboards must run as Amministrazione Pienissimo, rather than preserving the three viewer-based dashboards from UAT. The active production account was verified. Check-only validation `0AfSW000001NQMD0A4` succeeded for all 26 components; actual production deployment `0AfSW000001NQPR0A4` succeeded on 25 November 2026 at 17:19:59Z (18:19:59 Europe/Tirane). Deployed: five dashboards, ten reports (the nine branch reports plus the missing Lead dependency), three custom report types, four folders, the Home page/template, Sales app reporting navigation and agent reporting access. Production was retrieved again: all five dashboards are SpecifiedUser with the selected running user; all ten reports and three report types are present; the agent Home assignment, Reports/Dashboards navigation and RunReports permission are verified. All ten reports executed successfully through the Analytics REST API with allData=true. The four pre-existing dynamic dashboards were not changed. Source now includes the five running-user changes and the missing Lead report, commercial report folder and two report types. These source changes are local and uncommitted. The deployment preserves existing production application/permission settings and excludes unrelated Plus-profile assignments and Mexal LWC changes. Folder access follows the UAT shares mapped to verified active production users; two UAT recipients have no active production match and receive no substitute grant. Fixed-user dashboards display data using the selected administrator account access, as requested. The redundant all-record-types Lead filter was omitted in the deployable dependency, preserving the seven production Leads without a record type. The three existing Home donut reports were already identical and were not redeployed. No client acceptance session or scheduled tranche report subscription was performed; those remain outstanding, so this item remains in progress despite the completed technical release. Evidence is in the ignored local `.org-status-cache/report-release-2026-11-25/` directory, including completed-deployment.json and post-deploy-checks.json. No commit or push was made.
## Update 2026-11-26 - the residual Fase 1 perimeter is drafted inside the contested Fase 2 offer

Nightly `requirements-check`, watermark **2026-11-25T22:00Z**, one day. No code
changed, no commit existed in the window and no pull request is open; this entry
records a documentary change and two process gaps.

**The list of what remains open on Fase 1 now exists in writing.** Elena Spini
edited `Pienissimo_Offerta_Fase_2_V_4.1.pptx` at **2026-11-26 11:43:11Z** — its
only recorded revision since creation on 20 November — adding a `CRONOPROGRAMMA`
slide titled *"Cronoprogramma attivita residue · Le attivita ancora aperte per la
fase 1 e i tempi previsti per completarle"*. It carries three items: report and
dashboard (*"In produzione lunedi"*), formazione marketing (*"settimana
prossima"*, with the final marketing test at *"data da concordare"*), and
configurazione WhatsApp (*"Non dipende da ROMI … Lo sblocco e in carico a
Pienissimo"*).

**The scadenziario and the note di credito are not on that list**, although the
client's direction demanded both *ASAP* on 20 November, and the same deck still
prices them as Fase 2 — `R1 · Scadenziario` at 14 December 2026 and `R6 · Note di
credito` at 12 April 2027, the latter described as *"collocata ad aprile in
accordo con voi"*, an agreement no source records. Also absent: the sixteen Sales
flow changes, the *"nuova migrazione"* ROMI itself put on the client's calendar
for 30 November, the order-PDF DocuSign configuration, the backdated production
event end dates, the inactive products failing the WooCommerce code match, and the
referenti imported as marketing leads. A Fase 1 closure list placed inside the
Fase 2 offer the PEC of 17 November contests in its entirety invites the client to
read the two as one package. See item #386.

**V.4.1 was read for the first time**, resolving a standing unknown. Seven
releases, `150 giornate` and completion on 12 April 2027 are unchanged from V.4,
and the ten maintenance days R0-R6 stand; what is new is the residual slide, a
per-release price breakdown, a separately priced maintenance line and a revised
total investment. No figures are transcribed, per the standing rule.

**The pre-call check for 30 November produced no record.** `PIENISSIMO - Rapido
Allineamento` was booked for 26/11 11:30-12:00 CET expressly to prepare that
meeting. The two participants missed each other by about fifteen minutes, the
Google Meet transcript contains no project content at all, and the substance moved
to a Slack huddle at 12:02:47 CET that leaves no transcript. Aurel Mrruku's
absence on 30 November and 1 December was acknowledged the same morning and no
substitute has been named; the 1 December session runs in production.

**The client sent nothing.** No `@pienissimo.com` mail exists in the window, so
the 30/11-4/12 calendar is unconfirmed by the client. The PEC remains absent from
the mailbox for a sixth day and the art. 1454 c.c. term is still unknown.

## Update 2026-11-27 - the client never started using the platform, and the perimeter reversed itself in a day

**Pienissimo is not using Salesforce.** ROMI's first weekly status on
`#tproj-pienissimo` since the PEC, posted 27 November at 17:00 CET, says it
plainly: _"Avvio sulla piattaforma: Pienissimo non la usa ancora."_ The client has
gone on working in Zoho, and on 25 November Fabrizio Paganelli asked for a fresh
data import and a new start date on Salesforce. That request is the antecedent the
phrase _"la nuova migrazione"_ has lacked since it appeared on the client's
calendar; the request itself was found in no source - not Gmail, Slack, Drive or
Fathom - so its wording, channel and recipient are unknown, and the import has no
scope: which objects, whether it replaces or supplements the 13 November load, and
how records already created in Salesforce are reconciled. This is the first
explicit statement in the record that the go-live of 16 November did not take, and
it sits beside ROMI's standing position that everything agreed for Fase 1 has been
in production since that date. Both can be true at once, and together they are the
dispute.

**The residual perimeter reversed itself within thirty hours.** The same status
says _"Per noi mancano solo scadenziario e note di credito"_ and puts both on the
30 November agenda. Those are precisely the two items the `CRONOPROGRAMMA` slide
written into the Fase 2 offer the previous morning leaves out, while the slide's
three items are reported done or scheduled. Later evidence wins, so ROMI's working
position is that the scadenziario and the credit notes are residual Fase 1 work and
not Fase 2 - the classification the client has demanded since 20 November. The deck
was not corrected: it shows no revision on 26 or 27 November after 11:43:11Z, so the
only written perimeter still omits them and still prices them as R1 and R6, and
nothing records which of the two versions ROMI will put to the client.

**From 1 December the project loses both the people who have worked on it.** Anita
Aga's reallocation now has a date: time booking on the receiving project was
enabled on 27 November and Aurel Mrruku approved it - nothing until 30 November,
then she starts there on the 1st. It is still not agreed with her in any source,
still not approved above him, and the share of her time is unstated. The same day
he confirmed that move, ROMI published a plan containing a new migration and a new
start date. Aurel Mrruku has twice said he is absent on 30 November and 1 December
and no substitute has been named, so the perimeter call runs without the build and
the marketing check of 1 December runs in production without either of them.

**The training sessions have an explanation and new dates.** The 24 and 26 November
sessions were lost to Pienissimo Live, which is ROMI's account and unconfirmed by
any client source. Module 1 moves to 3 December and Module 2 to 4 December, with
1 December the final marketing-flow check in production including reminder timings,
conditional on the client preparing a test campaign that still has no owner. The
client has not replied to the calendar: the thread holds one message and is still
unread, a second day.

**The project has no forecast.** The status leaves both the estimated close date and
the days to finish as _"da definire dopo la call del 30/11"_. The client sent
nothing in the window, a seventh day, and the PEC of 17 November remains absent from
the mailbox with its art. 1454 c.c. term still unknown.

---

## Update 2026-11-30 - the perimeter call happened, both residual scenarios are specified, and the client said adoption can start

Nightly sweep, watermark **2026-11-27T22:00Z**, **three days** (Friday evening to
Monday). **Two meetings drilled from full transcripts** - the client call
`[ROMI-PIENISSIMO] - Next step` (30/11 10:00 CET, **01:29:18**, 103 KB) and the
ROMI-internal follow-up (11:31 CET, **00:27:57**, 24 KB), both preserved in
`meetings/`. ROMI put the outcome to the client in writing the same evening.

**✅ DECIDED - the two residual scenarios do not block adoption.** Asked directly
by Angelo Pastorelli whether the scadenziario and the credit notes gate using the
platform, Daniela Morgese answered _"assolutamente si ... io andrei avanti anche
perche noi cominciamo, dobbiamo riprendere la migrazione, dobbiamo cominciare a
usare lo strumento"_, and the recap mail repeats it: _"i due scenari non bloccano
l'utilizzo della piattaforma nel frattempo"_. **This reverses the premise §carried
since 20 November** - they are residual work, not a gate. The sequence is now
**go live after the migration → these two as the first release → then Fase 2**
(_"ancora da capire cosa"_).

**✅ DECIDED - the scadenziario reverse flow** (#388). Scoped to the rate: when an
invoice payment state moves from paid to **any** earlier state, blank included,
the asset returns from **Disponibile** to **Ordinato**. **The opportunity does not
move** - it stays Chiusa Vinta, closing on the first paid instalment. In its place
a **task and a notification to the commercial who handled the opportunity**, plus
an _"in sospeso"_ indicator visible in the order header that clears when the
correct payment arrives. Build: a **trigger on the invoice/scadenza**, not the
instalment; **asset → order line → order**; the indicator a new **value on the
existing `stato mexal` field**.

**🔴 OUT OF SCOPE, by the client** - two designs ROMI raised were refused.
Tickets already named and sent are not controlled, because Daniela Morgese ruled
the case a non-event (_"non succede proprio"_: under-date payments are transfers
or cards, and RiBa blocks carry 10-15 days of margin, so reconciliation catches it
first), with Angelo Pastorelli agreeing on cost. And **check-in does not verify
asset state** - the flow stays monodirectional; making it bidirectional would
require the check-in app to call Salesforce, _"oggi e fuori perimetro"_.

**✅ DECIDED - the credit note** (#389). Issuance stays **manual on both Mexal and
Salesforce**, with no integration on issuance. On Salesforce the credit note is
created from the reference order and **order LINES** are selected to reverse, so
partial and total reversals are both handled; the tickets on reversed lines go to
**Annullato** and the ticket warehouse realigns, behind a **confirmation pop-up**;
emails already sent cannot be recalled; the **order goes Annullato only on a total
reversal**. The requirement is the warehouse and nothing else - Daniela Morgese:
_"quando c'e una nota credito questa cosa crea un aggiornamento nel sistema
magazzino biglietti"_; Angelo Pastorelli: _"basta che gli aggiorni il magazzino,
basta"_.

**✅ DECIDED - the new sale comes before the credit note.** ROMI's preferred flow,
generating the opportunity from the credit-note record, was **rejected** for a
commercial reason: the note is often _postuma_, and handing the customer a credit
note before closing the upgrade weakens the sale. The upgrade therefore starts
from a **new opportunity opened by sales**, carrying a flag and a lookup of the
originating order, with the new order linked to the old one for upgrade
statistics.

**🔴 An integration trap, stated by the client.** Credit notes arrive in the
invoice archive and in the scadenziario carrying a **paid flag**, so Salesforce
keeps receiving paid-invoice updates on credit-noted lines. **No ticket may ever
be Disponibile on a credit-noted order line.**

**🟡 CONDITIONAL - the release has an estimate and a date, from the internal call
only.** **15 working days** for both scenarios, including migration, client
testing and deploy, **"entro il 10 di gennaio"** (Aurel Mrruku; the 10th is a
Sunday, so the working day is the 11th). Work to start 1-2 December. Before
Christmas was asked for and refused: _"ho altri quattro progetti in cui sto
lavorando"_. 🔴 **Whether Angelo Pastorelli accepted the number is not recorded.**

**✅ DECIDED - the migration is a repeat of the order load** (#392). Tickets for
already-held events are **created** as a side effect, not migrated - Aurel Mrruku
insisted the distinction reach the client mail. 🔴 **Participants and check-ins
cannot come across**, because identifiers differ between the systems and the
contact data is unreliable; this was told to the client in writing and **corrects
an assumption Fabrizio Paganelli had been working on** (#361). The client owes the
windows in which it may run, and 🟢 **ROMI may create a test edition and a test
bundle in production** (_"Createla voi"_).

**🔴 NOT settled.** No **new start date** - Angelo Pastorelli asked for one and
the call ended without it (#387). No decision on whether the **January Academy's
tickets** go out from Salesforce or Zoho, with the 60-day dispatch window already
closed and Zoho dispatch implying Zoho check-in (#391). Whether the **Annullato
transition is automatic**. The **tracking field's name and shape**, described
three different ways. **Who issues credit notes** - never decided on the call, and
filled in internally by inference. And `fatturato` versus `incassato`, asked twice
and never answered.

**🔴 A production defect, found the same afternoon** (#390). Elena Spini, 16:46
CET: migrated assets pointing at past editions sit _"erroneamente in
DISPONIBILE"_ - the state the ticket flow reacts to. Unanswered, uncounted, and
**the next migration will create more**.

**🔴 The resourcing collision is now explicit.** Costing the agreed work, Aurel
Mrruku assigned Anita Aga _"la maggior parte del lavoro"_ - on the morning before
she starts on another project - while saying in the same breath that she is
already committed elsewhere (#384). His escalation path, his words: _"parlate con
gli altri PM, con Alessandro e con Davide Losco"_.

**🟡 The training calendar moved again** (#378). The 1 December flow check is
cancelled: Fabrizio Paganelli refused to let Rebecca Marmo carry the ticket flow
alone and asked for a slot with sales, marketing and administration present. New
shape: **2/12 12:00 ROMI-internal pre-flow; 3/12 morning two calls back to back;
4/12 10:30 forms and landing pages**. 🔴 The updated invitations were promised and
none was found. 🟢 **Rebecca Marmo attended her first call in the whole record,
and her surname is attested at last.**

**⚠ The requirement register is untouched and stays v1.6.** Both scenarios are now
agreed with the client and confirmed in writing, and **neither has a requirement
id or acceptance criteria**. The `CRONOPROGRAMMA` slide of the Fase 2 deck was
**not** corrected either, so it still omits both items and still prices them `R1`
14/12/2026 and `R6` 12/04/2027 - dates now inconsistent with the 10 January
estimate (#386).

## Update 2026-12-01 - the first of the fifteen estimated days produced no record of itself

Nightly `requirements-check`, watermark **2026-11-30T22:00Z**, **one day**. The
thinnest window since the PEC of 17 November.

**The 30 November call dated the agreed work at 15 working days, _"entro il 10 di
gennaio"_, starting _"1-2 dicembre"_. 1 December is the first of them, and it left
no trace in any source this account can reach**: **0 commits** on any branch, **0
pull requests**, **0 Pienissimo files touched in Drive**, **0 messages** in
`#tproj-pienissimo`, and **no inbound client mail — an eleventh day**. ⚠ That is
the absence of a record, not proof that no work was done; nothing here reports on
anyone's actual activity.

**The one finding.** Elena Spini cancelled the recurring ROMI-internal
`[PIENISSIMO] - Follow-up Interno` slot of **1/12 17:00-18:00 CET** at
**10:13:03Z**, with the note _"Ci allineiamo al meeting di domani mattina"_ (Gmail
`1a23117f9d142931`). Its guests — Elena Spini, Aurel Mrruku, Fabrizio Mastracci —
are the same three as the `PIENISSIMO - Interna Pre-Flusso MKT` session of **2/12
12:00-13:00**, so that is most probably the meeting meant. ⚠ **Inferred from the
guest list, not stated**: 12:00 is not morning, and no earlier 2 December
Pienissimo meeting exists in any source read. → **#378**

**What did not move.**

| | |
| --- | --- |
| The **3/12 and 4/12 training invitations** Elena Spini undertook to send on the 30/11 call | 🔴 **Still unsent, a second day** — the sessions are two and three days away, and the 3/12 ticket-flow review that must precede the training is in the same position (**#378**) |
| A **reply to the 30/11 recap mail**, which asked the client for corrections and for the migration windows | 🔴 **None.** The thread still holds one message (**#392**) |
| A **new start date** | 🔴 **Still absent**, a fourth day since the call convened to produce it (**#387**) |
| **#390**, the production assets left `Disponibile` by the migration | 🔴 **Unanswered a second day** — no cause, no count, and the re-migration that reproduces them waits only on a client window |
| The **test edition and bundle** ROMI was authorised to create in production | 🔴 **No record of being created** (**#392**) |
| The **Fase 2 deck** | 🔴 **Untouched since 26/11 11:43:11Z** — **#386**'s contradiction with the agreed perimeter stands a fifth day |

**Standing absences, restated as absences.** Fathom returned nothing for a
**fiftieth** consecutive run — every meeting on this project is recorded by Google
Meet now. The Slack canvas `Link utili Pienissimo` is unchanged since
**20.08.2026 — 103 days**. No human has ever replied to a nightly report in the
ROMI dev group.

**Record state.** **No new item ids were allocated; the next free is still 393.**
Four notes updated (**#378**, **#387**, **#390**, **#392**). The requirement
register is **untouched and still v1.6** — both scenarios agreed with the client on
30 November still have no requirement id and no acceptance criteria, which remains
the largest single gap in this record. The org was not opened, so `STATUS.md` and
its Notion mirror stay stale; nothing in this window was a metadata change, so the
org-vs-record gap did not widen.

## Update 2026-12-02 - the rehearsal failed usefully, and the client side confirmed mid-January

Nightly `requirements-check`, watermark **2026-12-01T22:00Z**, **one day**. One
meeting drilled: **`PIENISSIMO - Interna Pre-Flusso MKT`**, 2/12 12:15-13:00 CET,
00:56:36, ROMI-internal (Elena Spini, Aurel Mrruku, Fabrizio Mastracci), from the
Google Meet transcript. ⚠ It produced **no Gemini notes** — uniquely among the
four ROMI calls recorded that day — and Fathom returned nothing for a fifty-first
consecutive run.

**🟢 January has a client-side acceptance.** Reported by Elena Spini in the last
six minutes: _"mi ha scritto **Angelo**, ha parlato con **Daniela** Aurel. Abbiamo
l'ok per fare quello che abbiamo detto, quindi scadenziario … per **metà
gennaio**, idealmente"_ · _"è **confermato anche da Daniela**"_. This is the first
client-side acceptance of a date since the PEC, and it closes the question of
whether Angelo Pastorelli ever accepted the estimate. 🟡 **It also loosens it**:
the 30 November internal call said _"entro il **10** di gennaio"_. Later evidence
wins, so **mid-January is the current date** — but the 15-day estimate and the
Fase 2 deck were both built against the 10th, and nothing says who moved it.
⚠ Entirely second-hand: neither the message nor the Morgese conversation is in any
source this account can reach.

**🔑 The migration has a window, and the client asked for the meeting.** Fabrizio
Paganelli requested a 3 December meeting on the migration. ROMI's proposal, agreed
between Elena Spini and Aurel Mrruku in the DM: **data ready 8 December, client
freeze 9-10, live from the 11th**, delta preferred and a full reload as fallback.
Elena Spini goes alone. The sequence is fixed — _"Facciamo i test di marketing.
Dopo i test di marketing definiamo queste date"_. ⚠ **8 December is a public
holiday on both sides** and it is the day the client data is due. 🔴 Aurel Mrruku
is **on leave 15-18 December** (corrected on this call from "the week before
Christmas"), leaving 12-14 December as the only buffer, and this is **the third
migration run** — _"È la terza volta che spendo 2-3 giorni sulla migrazione"_.

**🔑 A production constraint nobody had documented.** A product cannot be mapped to
two editions whose date ranges overlap, because the order resolves its edition
from the product and the date. It refused the test edition three times and cost
roughly 40 minutes of the call, with the technical lead present. The workaround
required **changes to production data**: one active product unmapped from the live
edition and the test edition re-dated to start 25/26 November. 🔴 **The restore is
outstanding** — assigned to Anita Aga for 3 December in two Slack messages, with
no verification step asked for, and the overlap rule will refuse the re-add until
the test edition is retired or re-dated first, which nobody said. An _edizione_
campaign must always be created and linked to a parent _evento_ campaign.

**🔑 The first evidence of why the client never adopted the platform.** Elena
Spini, mid-failure: _"**Perché non lo potevo fare da sola? Cioè, come potevo fare
sta roba da sola?**"_ — and the call opened on the client having asked ROMI to
build the campaign, the edition and the mapping on their behalf. ⚠ Evidence, not
an explanation: nobody has asked the client, a sixth day.

**🟢 The Disponibile defect is answered.** The remedy was always a script setting
past-edition assets to **`Utilizzato`**, to be run **after the event**; it never
ran because go-live was blocked — _"non siamo andati live … hanno deciso di
bloccare tutto"_. Both participants recalled it identically and independently.
⚠ From memory, with Aurel Mrruku's own caveat that he must check the meeting
records. 🔴 There is still no script, no count and no date, and 🔴 it has to run
**before** the 8-11 December load, not after — a point neither participant made,
twenty minutes after discussing the migration dates in the same conversation.

**🔴 3 December is a live, unobserved end-to-end flow in production.** 10:30-11:30
CET with the client: Elena Spini drives account → standard-sale opportunity →
DocuSign → order → Mexal → invoice and scadenziario buttons → asset, then Fabrizio
Mastracci takes the marketing leg and the training. Elena Spini leaves before the
training; Aurel Mrruku is unavailable throughout. Fabrizio Mastracci asked for
pre-built fallback records and could not have them, because the chain is mandatory
end to end — and said the thing worth recording: _"**noi stiamo di fatto andando a
far vedere un giro completo che sappiamo che funziona, ma non l'abbiamo mai
visto**"_. 🟢 Email dispatch in production is gated by an allow-list of named
addresses, so a failed demo cannot reach the client's customers. 🔴 **The 3/12 and
4/12 training invitations are still unsent, a third day**, and the campaign record
type Fabrizio Mastracci needs was asked at 17:17, deferred at 17:35 and never
answered.

**🔴 Production layouts are shared between the two apps** and are edited
unannounced; `data evento` and `data invio biglietto` are not mandatory on the
marketing layout, and `data invio biglietto` is the field the whole dispatch hangs
off. Four remedies were offered and none chosen. ⚠ This does **not** answer the 13
November question of who created fields and changed a layout in production without
telling anyone.

**🟡 Development is cleared and has not started.** Aurel Mrruku asked twice on the
call whether he could begin and was deferred twice, then said he can start with
Anita Aga on the mid-January work. 🟡 Anita Aga worked both projects on 2 December.
🔴 The internal planning pass he asked for first — dates, testers, reminders, and
no testing directly in production — is not scheduled.

🔴 Otherwise: **0 commits, 0 pull requests, 0 messages in `#tproj-pienissimo`, no
inbound client mail — a twelfth day** — and no reply to the 30 November recap mail.
The requirement register stays **v1.6** for a third consecutive run: both
client-agreed scenarios now carry a client-confirmed delivery date and still have
no requirement id and no acceptance criteria, which remains the largest single gap
in this record. The org was not opened, so `STATUS.md` and its Notion mirror stay
stale.

## Update 2026-12-04 - the migration plan was rejected, and go-live is 14 December in writing

Nightly `requirements-check`, watermark **2026-12-02T22:00Z**, **two days**.

⚠ **First, a gap in this record.** A nightly run executed on 3 December and its
output never reached the repository: it committed locally as `b6158f5`, the push to
`DevMain` was refused, and the container was reclaimed. No 03/12 trace note exists
and `DevMain` stood at `72641fa` when this run opened. **This run's window covers 3
December in full**, so its findings have been re-swept from the sources and folded
in here, and its two item-id allocations — `OI-397` and `OI-398` — have been
honoured rather than reused, because both facts are still live and both numbers had
already been quoted to the development group.

**ROMI's migration proposal lasted seventeen hours.** Elena Spini, 3 December
09:46:35 CET: _"bocciato, il nostro piano di migrazione"_. ⚠ Who rejected it, and in
what forum, is not stated anywhere — Fabrizio Paganelli's 3 December migration
meeting is the obvious occasion, but no invitation, recording or notes document for
it exists in any reachable source. The reason given dissolves the public-holiday
clash that had dogged the 8-11 December plan: _"hanno bisogno del 9 per chiudere"_ —
the client needs 9 December for its own month-end close.

**The replacement reached the client in writing the next morning.** Elena Spini's
mail `[ROMI-PIENISSIMO] - Pianificazione migrazione e next step`, 4 December
09:02:41Z, to five Pienissimo recipients with Angelo Pastorelli, Aurel Mrruku and
Fabrizio Mastracci in copy: the client sends its exports on **Thursday 10 December**,
ideally by 11:00 and at the latest by 12:00, in batches with accounts and anagrafiche
first and orders last; ROMI completes the import and fixes problems on **Friday 11
December** and says that afternoon whether the tutors can work in Salesforce from
Monday; **Monday 14 December** is _"obiettivo go-live, tutti operativi su
Salesforce"_; if something fails, the 14th is used to close and go-live moves to
**Tuesday 15 December**; invoicing is frozen on the 10th and 11th, and on the 14th
under the fallback; and the data is a **full** export, _"come fatto in
precedenza"_ — so not a delta. This is the first migration plan the client has ever
been given in writing, and it supplies the new start date that OI-387 has recorded
as missing for five consecutive sweeps.

**The fallback is void, and both participants said so before the mail went out.**
In the same 3 December exchange: Aurel Mrruku, _"il 15 non ci sono"_ and _"fino il
18"_; Elena Spini, _"dioooo è vero"_, then _"alle brutte sistemiamo il 14/12, che ci
sei"_. So the contingency for the 14th failing is the 14th, and 15 December went to
the client regardless with no mitigation recorded. The only slack anyone offered was
withdrawn in the same breath — _"posso lavorare anche nel weekend se la vedo male ma
non dirlo per adesso"_, answered _"nono mai sia !!"_ — and is recorded as a staffing
fact rather than a plan. Four working days remain, two of them not ROMI's: 7
December lost to the ROMI ponte, 8 December Immacolata, 9 December the client's close.
A Life365 internal review was also moved onto Monday 14 December 17:00-18:00.

**The asset-state defect became a written commitment.** The same mail discloses it to
the client and assigns it: _"con la migrazione di ordini e fatture, i biglietti
pagati risulteranno 'Disponibile'. Dopo la migrazione faremo un aggiornamento
massivo per portarli a 'Utilizzato', anche per avere una reportistica corretta"_,
with ROMI named as owner in the next steps and the point placed first on a client
meeting agenda for 9 December. ⚠ **This corrects the 2 December entry in this
record**, which held that the cleanup had to run *before* the load: the migration is
itself what creates the `Disponibile` assets, so _"dopo"_ is the correct order and
the earlier concern was a mistaken inference. What survives is that the script still
does not exist, there is still no count, and no day has been named for it between
the 11th and Aurel Mrruku's leave on the 15th.

**A new scenario arrived, worth about fifty tickets.** Customers who paid for an
edition and then did not attend: _"la gestione è da definire, tra le ipotesi c'è il
biglietto omaggio"_. ROMI promised a dedicated meeting and sent the invitation the
same day — `[ROMI-PIENISSIMO] - Temi aperti biglietti`, Wednesday 9 December
11:00-12:00 CET. The placement is awkward: a decision about fifty paying customers
falls one day before the data freeze and three days before go-live, and the only
ticket-creation mechanism in this system is an order load. The count has no stated
derivation, and the credit-note object that might have served the remedy is unbuilt
until mid-January.

**Mid-January is now client-facing text** rather than a second-hand report —
_"Iniziamo a lavorare su quanto concordato … Idealmente avrete questa parte da metà
gennaio come condiviso"_ — though _"idealmente"_ survives into the client's copy and
the internal _"entro il 10 di gennaio"_ has never been formally superseded.

**The campaign record type was settled by the client and built the same day.** Aurel
Mrruku declined to decide it on 3 December — _"non tocca noi a decidere. Si deve
chiedere al cliente cosa vuole"_ — and it worked: the client confirmed record type
`Marketing` that day, and on 4 December Anita Aga opened PR #133 adding
`Campaign/recordTypes/Marketing.recordType-meta.xml`, the first commit by a person
on this project since 27 November. It is unreviewed, unmerged and not deployed, and
the client's confirmation reached the record only through Elena Spini.

**Three findings concern production access and public pages.** The client's marketing
team was discovered to have no Salesforce user at all, three days before adoption,
and the gap was closed by granting admin — over Aurel Mrruku's written objection
that _"admin ha i superpoteri ed è rischioso"_ and without answering either of the
two questions he asked, the scope and the email address. Separately, a complete
public lead-capture stack — a brand, two forms, two landing pages and a favicon — was
published to the Pienissimo production org on 3 and 4 December, with nothing in any
source requesting it and the marketing-consent defect of 5 November still open. And
both of that stack's flows are active and failing: `Signup Form Training Flow` and
`Form Richiesta Informazioni Pienissimo Flow` each fail at `Create_Lead` with
`DUPLICATES_DETECTED`, so neither public form can create a Lead whose address
already exists. Both failing interviews were started by the Tech Romi user, so they
are most probably ROMI's own tests; the flows are live, so the defect is not
theoretical.

**The session that was supposed to de-risk all of this left no trace.** The 3
December production demo and the 3 and 4 December training sessions produced no
invitation — a fifth day — no Meet records mail, no Gemini notes, no Drive artefact,
no training material, no message in the project channel and nothing in Fabrizio
Mastracci's own DM, while the same recording pipeline worked for four other projects
on the same two days and he had said he would record the session. This is absence of
evidence rather than proof of cancellation, and two indirect traces suggest client
contact did occur on the 3rd. But the first end-to-end run of the ticket lifecycle
that anyone would ever have watched is unaccounted for, four working days before the
client is expected to start using the platform.

The requirement register stays at **v1.6** for a fourth consecutive run, and the gap
has widened: a client-committed go-live now sits in front of six items with no
requirement id and no acceptance criteria. The org was not opened, so `STATUS.md` and
its Notion mirror stay stale, and five production facts in this window went
unverified.

## Update 2026-12-07 - the lifecycle ran end to end in production and passed

**Nightly `requirements-check`, watermark 2026-12-04T22:00Z, three days.**

**The headline reverses the last one.** On 4 December this record concluded that the
3 December production demo and both marketing training sessions had left no trace of
any kind. They had. One mail on **7 December 17:18:05Z** — Fabrizio Mastracci's
`Pienissimo: Recap check Flusso Marketing e Formazione MKT 03-04/12`, to six
Pienissimo recipients, cc Elena Spini and Aurel Mrruku — documents all three, and
the sessions ran on the dates last proposed. **The 4 December finding was an
artefact of the reporting pipeline, not a project failure.**

### The ticket chain ran end to end, in production

> _"Sessione "Flusso Finale MKT": **test end-to-end in produzione** del flusso
> biglietti (opportunità, preventivo firmato con DocuSign, ordine, pagamento della
> fattura, asset da "Ordinato" a "Disponibile", invio email di registrazione
> all'evento), **con esito positivo**."_

That is the exact chain the record has tracked as unproven since **3 August**, and
the specific thing Fabrizio Mastracci said on 2 December nobody had ever watched:
the marketing leg joined to the sales leg in one unbroken run. It was watched, by
the client, in production, and it worked. Elena Spini's weekly status corroborates
it from the other side of the room, and the reminder contract documented on
9 November — up to 15 mails, an empty next interval drops the contact, `Rinuncia`
stops the chase — was confirmed by observation rather than by its author.

**The lifecycle risk drops from high to medium. It is not closed**, because the one
recording that would prove it returns _"Requested entity was not found"_ for this
account while both *training* recordings are shared, there is no transcript or
Gemini notes for any of the three sessions, it was a single run, the org was not
opened, and check-in remains unobserved.

**And the run left residue.** Every stage it named is a record written into the
client's live org — an opportunity, a signed quote, an order, a paid invoice, an
asset, an event invitation. Nothing inventories them and nobody owns removing them,
three days before the client's **full** export loads into the same org on 10-11
December. That is **#403**, new, and it is a consequence of the flow having no test
seam: a successful rehearsal and a set of fake production records are the same
event.

### The marketing training was delivered

Two modules — **3/12** segments on the unified contact base, promotional and
transactional email, sends by campaign and by flow, performance; **4/12** forms
linked to the Lead, landing pages, automatic confirmation by flow, lead
consultation and reports — followed by a Q&A on building custom flows
autonomously, with `ROMI_Guida-Marketing-Cloud-Next_2026-12.pdf` attached. **The
first training artefact this record has ever been able to point to.** #378 is
**resolved**; attendance is still unstated by any source, the 19 November client
no-show is unchanged, and ROMI's training record against the 20 contractual hours
still does not exist.

### The migration plan has its missing names, and the fallback has a cover

Elena Spini's weekly status — the first message in `#tproj-pienissimo` in ten days —
closes three gaps at once. **The 3 December migration meeting happened and is
named**: _"piano deciso il 3/12 con Fabrizio P. ed Elisa"_, so the _"bocciato"_ was
ROMI's 8-11/12 plan being replaced in a working session with Fabrizio Paganelli and
Elisa Migliano — the question five consecutive runs have carried. **The full export
is a client capability limit**, not a preference: _"il delta non riescono a farlo"_,
which makes the 10-11/12 invoicing freeze a consequence rather than a choice. And
**the 15 December fallback has a mitigation at last** — _"se slitta si va al 15 e
Aurel non c'è per qualche giorno, ci sarei io"_ — though that is presence cover, not
capability cover: the import is Aurel Mrruku's named task in her own next-step list
and no second engineer is named.

**The client has still not answered.** Neither the 4 December migration plan, which
explicitly invited corrections, nor the 7 December recap has a reply, and no inbound
client mail of any kind has arrived for **seventeen days**. Every date in the plan
remains ROMI's assertion, including the ones the client's own people helped set.

### Build and configuration

- **PR #133 merged** 7/12 11:09:07Z as `0376c61` — **with zero reviews and zero
  comments**. The `Marketing` Campaign record type now has a purpose stated to the
  client (_"separata da Evento ed Edizione, per gli invii non legati ai
  biglietti"_), and **two constraints arrived after the merge** — no required
  fields, visible only from the Marketing app — unchecked against the metadata,
  which also modifies `Full_Permission`. Still no deployment record and no
  requirement id.
- **The ticket flow sender changed in production** from the client's resigned
  commercial lead to _Pienissimo Eventi_ in two live flows. Right in substance;
  **`force-app/` holds no Flow metadata at all**, so there is no diff, reviewer or
  rollback, and nothing records which org (**#402**, new).
- **`Nome Form Origine`** is now a written client commitment with a purpose (form
  attribution) and a mechanism (a hidden field per form, client-set preset value) —
  **still unbuilt**, owned by Aurel Mrruku with no date, in migration week and
  before his leave.
- **WhatsApp** is restated as a pending **Meta Business Manager verification** with
  **Matteo Distaso** sourcing a new number — which undercuts the reason the
  marketing admin grant was given.
- **The Academy send** _"può partire da Salesforce se ci confermano quanto fatto
  finora"_ — the first time anyone has said Salesforce, against a condition nobody
  has defined.
- **The remaining estimate rose from 15 days to 20**, the first upward revision
  since the PEC, with the mid-January date to the client unchanged.
- **#394 is unconfirmed a fifth day**, with only 9 December left before a load that
  resolves editions by product and date, and a fix that takes two steps while one
  was instructed.

The requirement register stays at **v1.6** for a fifth consecutive run, now with
eight items in front of a client-committed go-live that carry no requirement id and
no acceptance criteria. The org was not opened, so `STATUS.md` and its Notion mirror
stay stale, and the production facts in this window — the test records, the sender
change, the merged record type, the edition mapping and the two failing lead flows —
went unverified.

## Update 2026-12-09 - a statutory change went into production off-book, and the complimentary ticket has no path through the system

**Nightly `requirements-check`, watermark 2026-12-07T22:00Z, two days** (8 December
was the Immacolata holiday and produced nothing).

**The richest client window since the PEC.** `[ROMI-PIENISSIMO] - Temi aperti
biglietti`, 9 December 11:01 CET, ran **70 minutes** with **Elena Spini, Aurel
Mrruku, Fabrizio Paganelli and Rebecca Marmo**, and left **Gemini notes and a full
transcript** — the first text artefact from any Pienissimo session since 2 December,
and the first from a *client* session since 19 November. It is preserved at
[meetings/2026-12-09-temi-aperti-biglietti-transcript.it.md](2026-12-09-temi-aperti-biglietti-transcript.it.md)
and drilled in
[the recap](results/2026-12-09-temi-aperti-biglietti.md).

### 🔴 San Marino e-invoicing was configured in production, mid-call, and the repository still disagrees

Fabrizio Paganelli brought ROMI an obligation it had no record of: from **1 January
2027** electronic invoicing becomes mandatory for San Marino-to-San Marino business,
and Mexal had been switched on for it on **4 December**. The `Residenza_Fiscale` row
for San Marino was then edited live, in production — `Sezionale_IVA__c` **1 → 5**,
`Fatturazione_Elettronica__c` **P → S** — after _"non si può fare il deploy in ogni
caso"_ and _"allora la facciamo direttamente in produzione"_. Italy was inspected and
correctly left alone.

🔴 **At `52f9b95` the repository's `Residenza_Fiscale.SM` still holds `P` and `1`.**
This is the first change in this record where source and production are **known** to
disagree on a field with a statutory deadline: unlike the Flow metadata, the file is
in the repository, and the next deploy that includes it reverts the setting. Nobody
mentioned the source file. No commit, no deployment record, no requirement id, no
test → **[#404](open-items.md)**, new.

### 🔴 The complimentary ticket was decided, and then found to be unbuildable

🟢 **The ~50 Academy case is settled and its number is finally derived.** It is one
edition — the **Academy 2026** — and customers who paid and did not attend; the
client's decision is **complimentary tickets for Academy 2027**, which drops the
dependency on the unbuilt credit note and is **not** part of the 10-11 December load.

🔴 **But there is no zero-value path.** Elena Spini tested the assumed shortcut and
_"obiettivamente non si crea sto cavolo di ordine"_: DocuSign is the order trigger
and there is no manual way to fire it, while a zero invoice _"non è contemplata nei
sistemi contabili come Mexal"_. What the client received at **18:20:15Z** is a
**seven-step manual procedure** whose step 5 has their administrative team forcing
order lines to `pagato` by hand on ~50 live records; the automation is proposed as
_"primo passaggio della Fase 2"_, which has no developer → **#405**, new. 🔴 A stopgap
in the same mail tells the client to **temporarily swap the main referente** to
suppress the customer-facing quote mail, with _"il rischio è lasciare il database
sporco"_ stated and no control attached → **#406**, new.

🔑 **ROMI's own scope position is now in writing** — _"elena è un flusso nuovo"_,
_"altrimenti questo progetto non finisce mai"_, _"prima voglio un documento dove
verrà definito cosa si deve fare"_ — and the boundary held: only the scadenziario and
the credit note remain inside Fase 1.

### 🟢 Go-live has a date from the client, and 🔴 the fallback still lands in the leave

Fabrizio Paganelli, on the recording: _"se riusciamo **lunedì 14 siamo live, sennò
martedì 15**"_, with a group check-in on **Friday 11 December** first. 🔑 The first
time since the PEC that a date comes from the client side. 🔴 Aurel Mrruku said
_"io dal 15 al 18 non c'[i sono]"_ on the same call and the group accepted cover to
the 14th. 🔴 The export due on the 10th is being chased by **telephone**. 🔴 **No
inbound client mail for a nineteenth day.**

⚠ **Gemini dates the whole call in January.** The transcript names no month, 14
December 2026 is a Monday, and the 15-18 December leave is already on record — the
month is an auto-summary inference and is **not** evidence of a slip.

### 🟢 Resolved, and 🔴 claimed-but-absent

🟢 **#394 is resolved.** The edition mapping was restored by **Aurel Mrruku** at
14:22 CET on 9 December — seven days late, and not by Anita Aga, who was assigned it
in a two-line DM on 2 December and never acknowledged it across five sweeps. Elena
Spini asked directly and it took six minutes.

🔴 **The marketing record type and field are not in the repository.** Aurel Mrruku
reports _"la struttura l'ho fatto in uat e l'ho portato sul branch per il deploy in
prod"_, and there are **zero commits on any branch** since `52f9b95`, no new pull
requests, and `DevAnita09/12` carries no commits of its own. The _senza campi
obbligatori_ constraint was addressed; the _visibile solo da app Marketing_ one is
**not implementable as stated** (_"ma rt se non mi sbaglio non centra con l'app"_) and
the interim rule is its opposite. A production deploy is planned for **10 December**
behind a project-manager check rather than a code review → **#395, #401**.

### 🔴 And the public lead stack grew again

Salesforce CMS published _"Copia di Pienissimo Pro - Form Home"_ at **18:51:35Z** —
the stack extended by **duplication** while both existing lead flows still fail on
`DUPLICATES_DETECTED`. 🟡 Eight minutes later Elena Spini asked the root-cause
question for the first time — how the check should behave for a lead that is really a
contact of an existing company — and Aurel Mrruku deferred it to the next day →
**#398, #399**.

### 🔑 Two facts that close migration questions rather than opening them

🟢 **Past-edition tickets carry no participants** — only the order and the company
referente, because the client's representatives never completed the name entry — so
bulk close-out is the only option even in principle, and 🟢 **past-event attendance
will be looked up in the old system**, which the client will keep alive on a single
paid master licence with no stated end date. 🔴 The mass update to `Utilizzato` that
depends on this went into the action list **unassigned**, and Aurel Mrruku named its
failure mode for the first time: on 1 January the send would reach every customer who
ever bought an Academy ticket → **#390**.

🔴 **Six of the fourteen actions this meeting produced have no owner, and they are all
the engineering ones.** The requirement register is untouched at **v1.6** for a sixth
consecutive run, now with **eleven** unregistered items in front of a client-committed
go-live.

---

## Update 2026-12-10 - the data went in, and the public forms turned out to be blocked by our own code

**The export the project had been chasing by telephone arrived on 10 December and was
loaded into production the same day. In the same window, the client's marketing team
escalated that nobody can show them how a public form becomes a Lead, the real cause
of the form failures was found in this repository, and two production controls were
switched off to make the load possible with nobody owning their return.**

### 🟢 The migration leg the client promised was delivered

Four inbound client mails before 09:00 — accounts, articoli, referenti and the locali
list — then the orders, a rejected file, a correction, and **five answered questions
in writing by 16:29:00Z**. This ends **nineteen days with no inbound client mail**.

**Loaded into production the same day** (→ **#407**), keyed on the Mexal customer
code:

- **48 new companies**, **10 updated** (ragione sociale, addresses, email, ATECO, Zoho
  id), **nothing sent to Mexal**, the agent unchanged on existing companies;
- **177 new orders** with their lines, tranches and **tickets**, **no order sent to
  Mexal and no mail to customers**;
- the November rules reapplied — agent from the file, **payment code 4 → 12 on 29
  orders**, **tranche date 01/01/2021 left as-is on 75**;
- **22 agent changes** then applied after the client confirmed them: _"Ho aggiornato
  tutto in prod"_.

🔴 **The first order file was rejected with numbers**: 188 rows with no tranche date at
all, and on the rest the order amount written into the tranche-date column. `rev_01`
arrived 25 minutes later.

🔑 **The rest happens by itself.** _"Le fatture di questi ordini verranno collegate
dalla sincronizzazione notturna con Mexal. Gli ordini pagati passeranno quindi a
Incassato e i loro biglietti a Disponibile"_ — at **05:00**. ⚠ The analysis of which
loaded orders are already paid is **owed and unassigned**, and switching the dispatch
flows off was raised and left undecided.

### 🟢 Three client decisions in writing

- **The twenty production test companies may be deleted**, with their orders,
  referenti, opportunities and locali — _"Ok, cancellate pure tutto per le aziende di
  test"_ (→ **#409**). The first written cleanup authorisation this project has had,
  and **not yet executed**.
- **The 457 companies with no VAT number will not be imported** — _"Potete non
  importarle anche perché non ci sono ordini collegati"_ (→ **#410**, resolved).
- **Duplicate history is not to be moved** — _"No lo storico non va spostato"_.

### 🔴 Six customers now exist twice, deliberately

Six companies arrived with a **new Mexal code for a VAT number already in Salesforce**.
The code is system-generated, so an edit cannot mint a new one; the reading on the
internal call is that the records were deleted and re-created in Mexal. 🔴 **The old
Salesforce records carry the invoices, the scadenziario and the orders** — 13 orders,
20 referenti and 4 locali across the six — and the client has ruled the history stays
there. 🔴 **Which Mexal code is valid was asked and not answered** → **#408**.

### 🔴 Two of the four registries did not land

`Anagrafica REFERENTI` says _"vi giro i referenti"_ and **carries no attachment**; the
locali list arrived and **nothing was done with it**; the article registry was declared
in sync **from memory** — _"se non ricordo male"_ — and never verified → **#416**. The
freeze is **11 December**, and **177 orders with their tickets are now loaded ahead of
their referenti**.

### 🔴 The form failures are caused by our own Apex

A Salesforce flow error at **14:51:57Z** on a **fourth** public form,
`Richiesta Info Diretta 15/12/2026`, failed at `Create_Lead` with
`FIELD_CUSTOM_VALIDATION_EXCEPTION: Esiste gia un Lead aperto con la stessa Partita
IVA oppure con la stessa email e lo stesso telefono.`

🔑 **That string is in this repository**, in `LeadConversionTriggerHandler`, raised by
`addError`. It blocks on **open unconverted Leads** matching on normalised VAT, or on
email **and** phone together. 🔴 So the failure is **Lead-versus-Lead**, not
Lead-versus-Contact; _"la validation rule e standard, non abbiamo creato noi nada"_ is
wrong; and **lowering the standard duplicate rules does not clear it** → **#412**,
correcting **#399**.

### 🔑 The form-to-Lead design, agreed seventy-nine days after it was first asked

Sabatino Rinaldi escalated that his marketing team _"non hanno idea"_ how a form
submission becomes a Lead or an Opportunity, and _"lo vuole vedere ora"_. 🔴 Neither
ROMI participant could say either — _"non lo sapevamo neanche noi"_ — and the work was
done by a developer who was not on the call.

🔑 **Elena Spini then found the commitment in the Blueprint**, §6.1.1: _"Se invece un
cliente già esistente manifesta una nuova richiesta, questa entra direttamente come
opportunità senza passare da nuovo lead"_, with _"matching su email + partita IVA"_ —
after Aurel Mrruku had said _"Non ce l'hai per scritto"_.

**Agreed:** let every form Lead in; a trigger checks for an Account with that Partita
IVA and a Contact with that email; if both match, convert to **Opportunity only**,
record type `Standard`, owner and agent from the Account; no VAT match leaves it a
Lead. This answers **#163** and reverses **#100**.

⚠ **Checked against source**: the Account path is built, but the Contact match requires
**account + email + phone**, so a form without a phone creates a second Contact — not
the email match the Blueprint promises. 🔴 **It is to be built and tested directly in
production on 11 December** for a **16:00 CET** client demo → **#414**.

### 🔴 Two production controls are off with nobody owning their return

To run the load, the **Account, Lead and Contact creation flows were switched off** and
the **standard duplicate rules were ordered lowered**. 🔴 This is the realised form of
the risk **#307** has carried since 30 October — _"solo per l'import"_, with no
re-enable step — four days before go-live and five before the technical lead's leave.
🔴 The public forms are live while the creation flows are off, and the client's
marketing team is testing against them → **#413**.

### 🟢 The scadenziario reverse flow is built, and unmerged

**PR #134**, opened 16:47:56Z, carries the first human commits since 7 December: the
marketing record-type layout, **`Nome_Form_Origine__c`** on Lead (Text(255), populated
through a hidden form field — closing the API-name question in **#401**), and the whole
**payment-reversal automation** for **#388** — a reversal flag on the order line, a
roll-up suspension flag on the Order under a `FOR UPDATE` lock, a custom notification,
and **tickets moved backwards across the whole tranche**. 🔑 **The first code in this
project that reverses a ticket**, which **#331** records as impossible. 🔴 One
unreviewed PR, two unrelated changes, **no requirement id** → **#415**.

### 🟢 The ticket send will not fire tonight

The dispatch condition was stated out loud and is now on the record: the mail fires
only while **`Data invio biglietto` is earlier than `Inizio evento`**. Academy 2027
carries **31/12/2027**, so nothing sends. 🔴 **The safety is accidental** — the client
is expected to move that date, and when it moves every paid ticket on the edition
sends at once (**#390**). 🔴 Three further 2027 editions have **no dates at all** and
Sold Out 2027 sends ten months after its event → **#411**.

🔴 **The requirement register is untouched at v1.6 for a seventh consecutive run**, now
with **eighteen** unregistered items in front of a client-committed go-live — the
reverse-payment state machine among them.

---

## Update 2026-12-11 - the migration closed, go-live was declared, and three things the demo was not booked for

**The day the project got a go-live date it did not qualify.** Elena Spini to the
client at 17:18:35Z: _"tutta la migrazione e stata conclusa … **da lunedi 14/12 i tutor
potranno utilizzare la piattaforma**"_ — the first unconditional go-live statement this
project has produced, with no fallback date → **#417**. It rests on work that was
actually done and verified: the 177 orders of 10 December had their invoices and due
dates linked, **18,582** past-edition tickets were closed to `Utilizzato` with their
9,076 invitations `Completed`, 22 unpaid orders moved to the 2027 editions, the Lead
automation and the marketing metadata reached production, and the client answered every
outstanding question on the load in writing.

### What closed

🟢 **The order load is closed** → **#407**. Aurel Mrruku, 16:29:05Z: _"Per noi la parte
ordini e biglietti delle edizioni passate e chiusa."_ 🔑 **And it disclosed a standing
property of the integration:** _"la sincronizzazione notturna non torna sulle fatture
gia importate"_ — so an order loaded after its invoice never reconciles by itself. Mexal
was re-read from **1 October** and the invoices relinked by hand; the same condition had
stranded **99** orders from the November migration, now linked (72 `Incassato`, 27
`Fatturato`). **Reads only on Mexal, no writes.** Reported to the client: 102 orders with
an invoice, 122 due dates, 78 `Incassato`, 24 `Fatturato`, 75 still `Ordinato`, 160
tickets `Disponibile`, **no customer mail**.

🟢 **The past-edition close-out ran** → **#390**. Eleven editions, 18,582 tickets to
`Utilizzato`, `Data_CheckIn__c` left empty so a bulk close-out cannot be mistaken for a
real check-in. 🔑 **Two gaps in the record were closed by the client call:** the
confirmation on the four invoice-less orders came **on the call**, not by mail; and the
`01/01/2021` due date on 645 Mexal lines is a **client convention for orders not yet
invoiced** — _"per gli ordini che devono essere ancora fatturati abbiamo messo a 1121"_ —
not dirty data.

🟢 **The scadenziario reverse flow is in production** → **#415**. PR #134 merged at
15:01:47+01:00. 🟢 **The credit notes are built** → **#425**, **#389**: `Nota Credito`
and `Riga Nota Credito`, two LWCs and an action that cancels the tickets linked to
selected order products, in PR #136. 🔑 **Both halves of the client's 20 November demand
now exist in code.** 🟢 **WhatsApp is unblocked** and a template is with Meta → **#426**,
**#382**.

### What the demo produced

🟢 **The form-to-Lead path was demonstrated** to six Pienissimo people, 01:07:17 →
**#414**. A submission whose VAT matches a known company attaches to that company, with a
Contact created if the person is new; an unknown VAT becomes a Lead; and _"vince sempre
l'account perche l'account e gia stato consolidato"_. **Acceptance criteria exist in
writing for the first time.** ⚠ Sabatino Rinaldi, who escalated for the session, did not
attend.

🔴 **And three findings nobody booked it for.**

1. 🔴 **ROMI told the client to defeat the match key** → **#419**. To allow short forms,
   hide `Azienda` and `Partita IVA` and auto-fill them — the VAT with a **dynamic** value,
   _"perche noi facciamo un check su partita IVA quando si genera un lead"_. 🔴 **That
   guard was removed from production twenty-five minutes earlier** by ROMI's own release
   → **#412**. A generated VAT guarantees the match never succeeds, which Elena Spini said
   on the call and which is the opposite of the requirement the design exists to satisfy.
2. 🔴 **The client's own form test produced nothing** → **#421**. The `Diretta` form,
   rebuilt and submitted live with an invented VAT, created no record where a Lead was
   expected; a `Standard` Lead arrived in the same window. _"Non so che dirti io qua,
   sinceramente."_ Parked on Monday — go-live day. 🔴 **And it cannot be diagnosed from
   outside, because a refused submission leaves no trace at all** → **#420**.
3. 🔴 **Marketing have been hand-editing a paid ticket's edition in production** with the
   admin user → **#424**, **#397**. They disclosed it and asked whether it was sound. The
   edition is chosen once at creation; ROMI had to delete and recreate 37 orders to move
   tickets between editions.

### What arrived after it

🔑 **A new requirement, ninety minutes after go-live was announced** → **#418**. Rebecca
Marmo, in writing: a parallel dispatch funnel for the previous academic year with its own
email and WhatsApp copy, an `EDIZIONE SALTATA` tag on assets not in `PARTECIPATO`, and
`NON PARTECIPATO` if they skip again. Origin named on the call as Daniela Morgese. ⚠ **It
adds asset states the machine does not have, and the close-out that ran hours earlier
removed the distinction the tag would key on.** The 14 December call exists to decide
whether it is an extra.

🔴 **A production flow error at 20:27:05Z** → **#423**. `Update_Lead_Consent`, version 6,
active, failing on `Opt_In` with _"L'indirizzo non e valido"_, run as the integration
user with a null record. **It arrived after everyone had gone and has not been triaged.**

### What goes live unresolved

🔴 **The only developer who knows the migration is in on Monday only** — _"io settimana
prossima ci soono solo lunedi"_. 🔴 **Two of the four registries never landed**: the
referenti mail still carries no attachment and nobody has asked for it, a second day, and
the locali list is unloaded → **#416**. 🔴 **The 2027 ticket-send dates are all wrong and
the client has chosen to leave them** — _"le date invio biglietto sono tutte da
aggiornare"_ — so the only thing stopping a mass send is a condition they intend to change
→ **#411**. 🔴 **The `Categoria` picklists are short, and two values the generated forms
offer do not exist in either org**, which silently loses the enquiry → **#422**. 🔴 **The
~50 Academy 2026 tickets were closed with the rest and are now indistinguishable** →
**#400**.

🔴 **The requirement register is untouched at v1.6 for an eighth consecutive run**, now
with **nineteen** unregistered items — a reverse-payment state machine live in production
and a credit-note engine in review among them. 🔴 **Three pull requests have now merged
without a review**, one of them 26 minutes after it was opened.

## Update 2026-12-14 - go-live day: the client started using it, the client withdrew a requirement, and three things broke

**The platform opened to the tutors as declared, and the first day produced its own
record.** Three separate things happened, none of which was planned: the client
confirmed in a meeting that they have actually started using Salesforce, the client
withdrew the new requirement it had raised three days earlier, and production produced
its first client-visible defect — with the only developer unavailable from that morning.

### 🟢 Adoption, stated for the first time

Rebecca Marmo, on the 11:00 session, asked outright whether they were using Salesforce:
_"la domanda e pericolosa, non ti rispondo neanche si **per scaramanzia**, pero si,
**hanno iniziato a utilizzarlo**"_ — Elena Spini: _"Mi devo aspettare un'altra PEC?"_ →
**#417 resolved**, and the question **#387** has carried since 30 November is answered.
⚠ It is second-hand: marketing reporting on the commercial office. 🔴 **The client's
written acknowledgement of the go-live was never given, for any date.**

### 🟢 The differentiated-send request was withdrawn, not granted

→ **#418**. The meeting booked to settle it ran at 11:01 **without Aurel Mrruku**. Elena
Spini argued the timing rather than the merit — a month before the send, against a flow
already built — and Rebecca Marmo agreed: _"facciamo **un invio unico. Amen.** E poi
dopo sistemeremo la cosa"_. **A single send for the ~50 Academy tickets now; the
parallel funnel deferred to "the next events", with a further send already planned for
early February.**

🔑 **ROMI conceded two things in exchange:**

- **A skipped-edition boolean on the ticket** → **#429**. _"lato nostro sara
  semplicemente vi aggiungiamo un flag true e poi voi fate tutte le regole che volete"_.
  ⚠ Four candidate names, none chosen; when it is raised, deferred; a second skip has no
  representation, because a boolean cannot carry a count.
- **`data inizio evento` and `data fine evento` in the ticket mail** → **#430**. The
  single `data evento` field resolves to day one and customers reply asking about the
  other days. ROMI modifies the first template, the client propagates to the other ten.
  ⚠ Whether the end-date field exists to merge was not established, and the four 2027
  editions have no dates at all (**#411**).

🔑 **The ticket is reissued, never edited** — _"non dite biglietto vecchio perche il
biglietto e sempre nuovo"_ — which settles **#418**'s second point in ROMI's favour and
restates the correct path after **#424**.

### 🔴 What broke, in order

| Time | What | Item |
| --- | --- | --- |
| 09:12:12 CET | The technical lead became unavailable, unplanned, with no stated return | **#428** |
| 15:43-15:52Z | **Eleven** production consent-flow notifications, one submission retried ten times | **#423** |
| 16:01:21Z | The first client bug report: a named user refused permission to create a calendar event | **#427** |

🔑 **#423 is now diagnosed.** The notifications carry a `consent_import_errors.csv`
naming the failing value — and the 11 December one carried one too, unopened by the
previous sweep. 🔒 Values are personal data and are not copied. Both failures are a
**telephone number**, not an email: on 11/12 an international-prefixed number with too
many digits to be real, on 14/12 an ordinary Italian mobile in national format with no
prefix. **So the consent action is refusing malformed phones, most likely because
nothing normalises the number before it is called** — ⚠ inferred from the two value
shapes, **not verified in the org**. The ten 14/12 reports carry the same value: **one
submission retried ten times in nine minutes, not ten people.**

🔴 **#427 is an object-level or record-type create permission**, raised on save. It is
the mirror image of **#397** and **#363** — the marketing user holds admin because the
scoping requirements never arrived, while these users cannot create a record at all, and
neither population was ever specified. 🔴 **Four of the five copied client mailboxes are
new to this project**, which is the first evidence of who is actually in the org
(**#356**).

🔴 **Nothing was answered.** Every notification and the client's mail were still unread
when this sweep ran at ~21:40Z, because the one recipient is away (**#428**).

### 🔑 What closes Fase 1, stated by the project manager

Elena Spini, unprompted: _"il nostro obiettivo adesso e lavorare su **scadenziario e
nota di credito**. Questi, detti da Daniela, sono **i punti che mancavano per chiudere la
fase uno**"_ → **#386**. That matches what is in flight — the scadenziario reverse flow
merged in PR #134, the credit-note objects unreviewed in PR #136 (**#425**). **Named as
Fase 2 in the same breath:** the infopoint / check-in theme, _"multiedizione,
multiingresso"_, and the differentiated-send funnel. ⚠ The Fase 2 perimeter was being
revised internally the same day — `Pienissimo_Offerta_Fase_2_V_4.1.pptx` modified
14:14:35Z — and then goes to Daniela Morgese with Angelo Pastorelli.

### Also on the record

- 🔴 **The marketing user can edit asset status, edition and campaign** → **#397**,
  **#424**. _"si puo fare sia con marketing che con amministrazione"_, and the cost was
  finally stated: _"se tu mi modifichi un record esistente **perdi lo storico**"_, with
  no ticket generated.
- 🔴 **The WhatsApp ticket templates are eleven, not one, and their approval state is
  unknown to both ROMI people on the call** → **#426**. The owner, Matteo Distaso, was
  not there. The Academy send depends on it this week.
- 🔴 **The DocuSign-bypass omaggio round runs this week** — about five client people
  creating ten manual orders each, substituting an internal contact as quote signatory →
  **#400**, **#405**, and a new risk note. 🔑 It also established that a `prodotto
  omaggio` **does** exist in the catalogue and is in ordinary commercial use.
- ⚠ **The omaggio product and campaign design is unresolved** — four proposals, all
  objected to, closing on doing both _"per estrema sicurezza"_ with nothing written
  down, owned or dated.

🔴 **No git or GitHub activity in three days.** PR #136, which holds half of what closes
Fase 1, has sat open and unreviewed since 11 December 16:50:23Z. 🔴 **The requirement
register is untouched at v1.6 for a ninth consecutive run**, now with **twenty-three**
unregistered items.

---

## Update 2026-12-16 - the client asked for twelve things, ROMI fixed three others and told them none of it

**The third working day broke the five-day silence in both directions at once.** The
client sent **twelve separate requests in three and a half hours**, all of them from
tutors using the platform on real work. ROMI, for the first time since 11 December,
wrote code: seven commits, two pull requests merged, and three of the week's open
defects closed in source. 🔴 **And not one word went back to Pienissimo.**

### The twelve requests, and the decision not to answer them

Fabrizio Paganelli asked for a call at **11:35:32Z** — _"in questi primi giorni di
utilizzo di Salesforce, stiamo raccogliendo da parte dei Tutor varie segnalazioni"_.
Elena Spini booked **Monday 21 December, 12:00-13:00 CET** sixteen minutes later. Then
the requests arrived anyway, between 13:13:30Z and 16:48:57Z, each its own subject:
notes and tags across Lead, Account and Opportunity
([OI-435](../notes/items/OI-435%20Notes%20and%20tags%20are%20wanted%20on%20Lead%20Account%20and%20Opportunity.md)),
repeated product lines for tranche management
([OI-436](../notes/items/OI-436%20A%20quote%20cannot%20carry%20two%20lines%20with%20the%20same%20product%20code.md)),
a per-user home page
([OI-437](../notes/items/OI-437%20The%20tutor%20home%20page%20shows%20company-wide%20data%20and%20cannot%20be%20filtered%20by%20user.md)),
the RID mandate on the Account
([OI-438](../notes/items/OI-438%20The%20RID%20mandate%20is%20not%20synchronised%20onto%20the%20Account.md)),
a handling for changes of company name
([OI-439](../notes/items/OI-439%20There%20is%20no%20agreed%20handling%20for%20a%20change%20of%20ragione%20sociale.md)),
the referente name on the quote
([OI-440](../notes/items/OI-440%20The%20quote%20carries%20the%20contact%20email%20but%20not%20the%20referente%20name.md)),
a new Opportunity record type
([OI-441](../notes/items/OI-441%20A%20Vendita%20Standard%20Da%20Cliente%20Opportunity%20record%20type%20was%20requested.md)),
a blocked Lead save
([OI-442](../notes/items/OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)),
a product window that hides its own rows
([OI-443](../notes/items/OI-443%20The%20product%20management%20window%20is%20too%20small%20for%20more%20than%20two%20product%20lines.md)),
two figures on the bundle related list
([OI-444](../notes/items/OI-444%20The%20bundle%20related%20list%20needs%20component%20net%20price%20and%20tranche%20total.md)),
a wording change
([OI-445](../notes/items/OI-445%20The%20send%20for%20acceptance%20message%20text%20needs%20changing.md))
and an order error with a request for an anomaly report
([OI-446](../notes/items/OI-446%20An%20order%20went%20into%20error%20during%20a%20client%20test%20and%20there%20is%20no%20anomaly%20report.md)).

🔴 **Internally the batch was held.** Elena Spini to Aurel Mrruku, 15:32:51 CET:
_"per ora per le cose di Fabrizio **prendiamo tempo** gli ho detto che le vediamo e **ne
parliamo lunedi**"_, with only _"quelle 4"_ on her own tracker to be done meanwhile.
🔴 **No triage classifies any of the twelve** as Fase 1, maintenance or chargeable
change — and the Fase 1 perimeter closed on 14 December. See
[OI-434](../notes/items/OI-434%20The%20twelve%20tutor%20requests%20were%20deferred%20to%20a%2021%20December%20call.md).

### 🟢 What was built

🟢 **PR #136 merged** at 13:43:05Z after five days open, and **PR #137 opened and merged
in four minutes** at 13:56:06Z. Five commits by Anita Aga, both merges by Aurel Mrruku.

- 🟢 **`8b425b2` closes two of the week's permission refusals at once**, adding
  `EditEvent` and `CreateCustomizeFilters` to the **`Agente` permission set**. 🔑 That
  names the permission behind the go-live calendar failure
  ([OI-427](../notes/items/OI-427%20Client%20users%20cannot%20create%20Calendar%20events%20in%20production.md))
  and is **exactly the permission and exactly the population** that
  [OI-432](../notes/items/OI-432%20Tutors%20cannot%20use%20list%20filters%20on%20the%20quotes%20list.md)
  had named as a hypothesis the day before. The scope was narrowed deliberately: list
  views for the tutors, **not** management of the public ones.
- 🟢 **`2b83aff` fixes all three CORSI contract defects** — the dates on pages 4 and 8
  through a new `documentDate` attribute, the bank coordinates under the payment method,
  and the missing signature through a **`/sig1/` DocuSign anchor**, which is the answer
  to where that fault lay
  ([OI-431](../notes/items/OI-431%20The%20CORSI%20contract%20PDF%20is%20missing%20dates%20a%20signature%20and%20the%20bank%20coordinates.md)).
  🔒 The bank identifiers are not reproduced in this record.
- 🟢 **`940143d`** puts a Notes related list on the Lead and Opportunity record pages,
  37 minutes after the client asked.
- 🟢 **`3ba0ee0`** withdraws tutor read access to the credit-note objects and the
  reverse-payment flags — 🔑 **so credit notes are deliberately not tutor-facing**
  ([OI-425](../notes/items/OI-425%20The%20credit%20note%20objects%20and%20the%20confirmation%20LWC%20sit%20in%20PR%20136.md)).
- 🟢 **The technical lead returned** a day earlier than stated, read the client's mail,
  spoke to Anita Aga and did both merges
  ([OI-428](../notes/items/OI-428%20The%20technical%20lead%20is%20unavailable%20from%20go-live%20day.md),
  resolved). ⚠ The 15-18 December leave he had announced remains unexplained.

### 🔴 What it cost that nobody was watching production

- 🔴 **`LeadConversionTrigger` failed twice**, 10:57:21Z and 15:49:02Z, both
  `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` on the Opportunity the conversion had
  just created. Unhandled, no catch, no log, into one unread inbox
  ([OI-447](../notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)).
- 🔴 **The consent flow sent roughly a hundred notifications in five minutes** from
  16:20:11Z, one of them reporting `Errori: 29`. 🔑 That is a **bulk operation, not form
  traffic**, and nothing in any source says what ran
  ([OI-423](../notes/items/OI-423%20The%20Update%20Lead%20Consent%20flow%20fails%20in%20production%20on%20an%20invalid%20address.md)).
  🟢🔑 It did settle one long-running uncertainty: two independent samples put the
  running user's display timezone **exactly eight hours behind UTC**, confirming US
  Pacific.
- 🔴 **The client asked for the missing error surface by name** — _"c'e la possibilita di
  avere un report anomalie?"_ — which is the gap
  [OI-420](../notes/items/OI-420%20A%20rejected%20form%20submission%20is%20discarded%20with%20no%20error%20path.md)
  recorded on the forms, now reported on orders by the client's own project lead.

### 🔴 San Marino went backwards

The day's one deployment-shaped commit, **`931528f`** _"Deployment to prod
modification"_, rewrote `MexalIntegrationTest.cls` to assert against the
`Residenza_Fiscale__mdt` record rather than the literals `P` and `1` — **and did not
back-port the production values**. The custom metadata record in source still holds the
pre-statutory settings, `customMetadata` is deployable, and the literals were the only
thing in the repository that stated what San Marino is supposed to send. **Sixteen days
to the 1 January obligation**
([OI-404](../notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)).

---

## Update 2026-12-15 - the first ordinary day of a live platform: the client reports, ROMI answers two of three, and the one that needs the org waits

**The second working day produced no meeting, no commit and no document — and the
richest set of client-reported defects this record holds.** Fabrizio Paganelli sent
three mails in four hours, each from real use of the platform. ROMI answered two of
them inside ninety minutes. The third is still unanswered, and the difference between
them is whether answering required opening the org.

### 🟢 The go-live calendar refusal is diagnosed, and it is every user

Elena Spini to Fabrizio Paganelli, **15 December 09:02:10Z**, copying the same five
client mailboxes as the original report:

> _"si **e un problema del profilo Agente, quindi comune per tutti**. Vi aggiorno non
> appena avremo risolto."_

🟢 **This answers the question actually asked on 14 December** — not one user but the
**Agente profile**, so every tutor carrying it. 🔑 It also confirms the class of fault
read off the screenshot: a **profile-level create permission**, not a validation rule
and not a flow. ⏱ Seventeen hours from report to answer, which is the first working
hour after it was raised.

⚠ **It is ROMI's own diagnosis, stated to the client and not verified against the
org**, and neither the specific permission nor the object is named. 🔴 **It is not
fixed**: _"Vi aggiorno non appena avremo risolto"_ carries no date and no named owner.

### 🔴 A second refusal on the same population, and this one went unanswered

Fabrizio Paganelli, **11:35:58Z**, subject `Filtri in Preventivi`:

> _"ci segnalano i tutor che **vedono tutti i clienti** (anche quelli che non sono
> clienti loro) e **questo non sarebbe un problema**. Per facilitare la visualizzazione
> potrebbero utilizzare dei filtri ma ci segnalano che **i filtri sono bloccati**."_

🟢🔑 **Two findings, and the smaller one is the one that matters.** That parenthesis is
the **first written client acceptance of the org-wide record visibility**. The sharing
model was never agreed with the client, and this closes half of that gap by consent
rather than by design — ⚠ in one clause of a mail about something else, covering
seeing and saying nothing about editing.

🔴 **The remedy for that design is blocked.** With org-wide visibility and no filters, a
tutor has no way to narrow a list to their own customers, so an accepted behaviour
becomes a daily obstruction. ⚠ **Plausibly the Agente profile again** — _"Create and
Customize List Views"_ is a profile permission like the Event create right — but
**nothing in this sweep read the profile**, and the subject says `Preventivi` while the
body says `clienti`, which are not the same object.

🔴 **Unanswered after ten hours**, while the day's other two client mails were answered
within ninety minutes each. The difference is that this one needs the org.

### 🔴 A real signed-contract test produced three defects on three pages

Fabrizio Paganelli, **13:14:45Z**, subject `Contratto CORSI`, attaching
`Preventivo_00000056_-_firma_digitale.pdf` from _"un test che abbiamo fatto questa
mattina"_:

| Page | Defect |
| --- | --- |
| **4** | the date is missing |
| **8** | the date is missing **and a signature is missing** |
| **9** | the bank coordinates must be added under the payment method |

🔒 **The client supplied the bank and account identifiers in the message body. They are
deliberately not reproduced in this repository** — the mail is the source for them.

🔑 **This is the signed contract, not a preview.** The attachment name says
`firma digitale`, so the document in the test is the one that reaches a customer
through DocuSign. 🟢 **ROMI accepted all three in ninety minutes**, Elena Spini at
14:26:34Z: _"procediamo ad aggiornare il contratto inserendo la data, la firma mancante
e le coordinate bancarie"_ — 🔴 **with no date, no named owner, and the only developer
away**.

⚠ **The client says _"di cui avevamo gia parlato"_** and nothing in this record carries
an earlier report of these three points. 🔴 **A second set of corrections, for the PPLUS
contract, was promised at 14:31:34Z _"se riesco in giornata"_ and had not arrived when
this sweep ran.**

### 🔑 The quote state machine was restated from the BBP, and none of it is verifiable

Fabrizio Paganelli, **12:07:23Z**: when the tutor sends the quote for acceptance, the
Opportunity moves to _"In trattativa (prev.inviato)"_ but the Quote **stays** _"In
Trattativa"_ and does not move to _"In Attesa Accettazione"_ — _"E corretto?"_ 🟢 An
observation from real use on day two.

Elena Spini, **14:30:14Z**: _"e il flusso richiesto"_, then the BBP verbatim —

- **5 days of validity** by default, **counted from the moment the _Opportunity_ enters
  _In Trattativa_** (⚠ not from when the quote is sent);
- changing that deadline **deliberately left to the tutor** as a manual matter, so that
  free configurability does not empty the five-day rule of meaning;
- **on expiry the quote moves automatically to _In Attesa di Accettazione_**;
- **an automatic task notifies the tutor 2 days after sending** if it is not accepted,
  with a reminder email to the customer.

🔑 **So the state the client expected on send is the state the design uses for expiry.**
_In Attesa di Accettazione_ does not mean _awaiting the customer_; it means _the five
days ran out_.

🔴 **Nothing in this project can confirm any of it is built.** There is **no
`force-app/main/default/flows` directory at all**, the string `In Attesa di
Accettazione` appears **nowhere** in `force-app/`, and the requirement register carries
**no Quote state machine** and still stands at **v1.6**. ⚠ The Business Blueprint note
already records that the same state table omits `Firmato`, which shipped on 29
September — **the document just quoted to the client as authoritative is known to be
incomplete.**

### 🔴 The consent flow failed a third day, and that changes what it means

Flow error at **10:24:41Z** with one consent error report at 10:24:12Z — `Opt_In`,
version 6 Active, run as **Tech Romi**, `$Record` null, 33 seconds, identical in shape
to 11 and 14 December. 🔑 The report was downloaded and **its shape inspected; 🔒 the
value was not copied**: the failing contact point is **ten digits, no international
prefix, no separators, no `@`**, `OptIn` / `SUBSCRIPTION`, captured 10:24:11.071Z —
**the same shape as 14 December**.

🔑 **One fresh submission carrying a well-formed ordinary Italian mobile is the finding.**
Eleven retries of one bad value could be read as a migration artefact; this cannot.
**The public form is losing real consents in ordinary use**, on both working days the
platform has been open.

🔴 **All thirteen notifications across the three dates were still unread** when this
sweep ran. The second recipient asked for on 11 December has still not been added.

⚠ The start-time discrepancy carried since 11 December resolves: the reported _"2:23
AM"_ against a 10:24Z capture is an **eight-hour offset consistent with a US Pacific
display timezone** on the running user. Inferred from the offset, not verified — and a
separate concern of its own, since the org was never set to Italian.

### 🟡 The technical lead states a return

Aurel Mrruku on the internal DM, **20:10:16 CET**: _"ciao, **da domani sera sono
operativo**"_ — the evening of **16 December**. 🔒 The reason for the absence is personal
and stays out of this record.

⚠ **A statement of intent on an internal DM, not a confirmed return**, not communicated
to the project or to the client, and silent on what became of the 15-18 December leave
already announced on 2 December.

### 🔴 Nothing was built, a fourth day

🔴 **No commit anywhere in the repository since 11 December** — four days. 🔴 **PR #136
is four days open, unreviewed and uncommented**, `updated_at` still 2026-12-11T16:50:23Z,
against the credit note the project manager named on 14 December as one of the two
things that close Fase 1. 🔴 **The requirement register is untouched at v1.6 for a tenth
consecutive run**, now with **twenty-six** unregistered items — and OI-433 is the
sharpest case yet, a state machine ROMI has now quoted to the client as authoritative
that the register does not contain.

## Update 2026-12-17 - the client was finally told, and the day's worst news came from inside

**Watermark 2026-12-16T22:00Z, one day.** The first day of this go-live week in which
ROMI sent Pienissimo anything at all — and the same day on which the ticket sends broke,
the client's marketing lead resigned, and a production order failure that has been sitting
in a screenshot since 15 December turned out to point straight at the San Marino
obligation.

### 🟢🔑 The silence broke

Elena Spini to Fabrizio Paganelli and `amministrazione@pienissimo.com`, **15:35:32Z**,
subject `[ROMI-PIENISSIMO] - Modifiche disponibili in produzione`: the Agente list views,
the Calendar events, the three CORSI contract defects and the Notes related list on Lead,
Account and Opportunity, all stated as **in produzione** — and the deferral in writing for
the first time: _"**Le successive richieste le discuteremo nella call di lunedi 21
dicembre con Fabrizio.**"_

That closes **OI-427**, **OI-432** and **OI-431**, resolves the standing question on
**OI-434** of whether the client knew the rest was deferred, and ships half of
**OI-435**. ⏱ Two to four days each, from report to the client being told. ⚠ None of it
was verified against the org, which this procedure does not open.

Two more got individual replies: the RID mandate (**OI-438**) and the blocked Lead save
(**OI-442**). 🔴 **The tutor who reported the empty `Account Personali` list got an answer
to her other point only** (**OI-451**).

### 🔴🔑 The Mexal failure has a name, and it is San Marino shaped

Fabrizio Paganelli, **09:44:20Z**: _"Si tratta dello stesso errore che vi ho gia segnalato.
**Forse la cosa dipende che il codice Account (anche se di test) e un cliente di San
Marino**"_.

Both screenshots — the 16 December one this record has been carrying as unopened, and the
new one — were opened. They carry the identical banner:

> _"Creazione ordine Mexal fallita (HTTP 400): **6001 - errore gestionale [Codice di
> esenzione con Natura differente da quella prevista N4 (riga 1)]**"_

🔑 `N4` is the e-invoicing _Natura_ code for exempt operations. Order `00009377` of
15/12 18:00 was created by the **Landing Page Site Guest User** — the public path, not a
manual test — and order `00009396` of 17/12 is a WooCommerce order. Both sit at `Ordinato`
with `Mexal Integration Status = Fallito` and no Mexal id. → **OI-448**.

🔴 **If the client is right, this is [OI-404](../notes/items/OI-404%20San%20Marino%20e-invoicing%20was%20set%20in%20production%20and%20the%20repository%20still%20holds%20the%20old%20values.md)
producing its first live failure.** The repository still holds `P` and `1` against the `S`
and `5` reportedly set in production on 9 December, `customMetadata` is still not in
`.forceignore`, and there are **fifteen days to the obligation**. ⚠ Nobody at ROMI has
answered him.

🟢 Opening the screenshots also answered half of **OI-446**: a `Mexal Integration Status`
field, an `Errore integrazione Mexal` banner and a `Reinvia a Mexal` button already exist
on the Order. 🔴 What does not exist is anything that tells anyone.

### 🔴 The ticket sends broke, and two causes were found

Elisa Migliano, relayed at **11:50:30 CET**: _"**Abbiamo una grossa urgenza**, abbiamo
provato a fare dei test per **l'invio biglietti ma non partono**"_. Three hours of ROMI's
internal marketing channel produced two causes:

1. _"**Non e entrato nulla nel flow**, stanno sbagliando il giro per l'assegnazione"_;
2. 🔑 _"i nostri contatti **non hanno tutti +39**"_ — and Elena Spini confirmed the origin:
   _"**confermo che loro su Zoho li avevano cosi e noi quello abbiamo importato**"_.

The division of labour was explicit: _"Io posso permettere che i contatti entrino nel flow,
**sui prefissi non posso fare niente**"_. 🔴 **So the prefix problem has no owner.**
→ **OI-449**, **OI-450**.

🟢🔑 **Corrected on 18 December: the sends recovered the same afternoon.** This section
read _"at the end of the day email arrives and WhatsApp does not"_ because the 17/12 sweep
stopped at 14:23:22 CET. The channel continues five messages further: **14:31:22
_"email+whatspp arrivano"_** → 14:34:46 _"Se il test e ok fai attivare la V 58"_ → 14:40:06
_"siamo al flusso 2 ora"_ → **14:46:30 _"arrivato tutto"_**. 🟢 **Failure to fix in two
hours fifty-six minutes**, the fastest remedy in this record this month. 🔴 But the flow
was still left with **V57 _"di test"_ active in production and V58 _"definitiva per i
clienti finali"_ in draft**, to be activated by the client pasting a URL (**OI-456**), and
🔴 **the missing dialling prefixes (OI-450) were never addressed** — the sends recovered
around them, so that defect is now invisible rather than fixed. 🔴 None of this reached any client-facing record; the client
was handled by telephone and in an unminuted 14:30 meeting.

⚠🔑 **And it may be the same fault as the consent failures.** Enumerating the day before's
notifications shows the 16 December burst was **253 messages across four threads**, not the
hundred recorded — and a consent record on a number with no country code is exactly the
shape of _"L'indirizzo non e valido"_. **Nothing states the connection**; the two problems
are being handled by people who have not spoken (**OI-423**).

### 🔴 Sabatino Rinaldi has resigned

Elena Spini, **13:04:22 CET**, as a postscript to a 1h30 meeting with Daniela Morgese,
Angelo Pastorelli and Andrea Galotto: _"**P.S. Sabatino che era quello che doveva far tutto
da solo lato MKT si e licenziato**"_.

🔴 He wrote and maintains the **WooCommerce → Salesforce plugin** that is pushing live
orders into production — one of the two failing Mexal orders came in through it — and
Pienissimo has no WooCommerce equivalent of Kreosoft's Mirko Merendi. He still owes the
Zoho form-links list, the key-user list and the 3CX status report, all since the May
kickoff. ⚠ Second-hand, one line, no date, no successor, nothing from Pienissimo.
→ **OI-455**.

### 🔴 A third class of production failure

`ContactTrigger` `AfterDelete` at **12:40:06Z**: deleting a Contact makes
`syncAccountPrincipalEmails` update the Account, and a validation rule rejects it with
_"Agente e obbligatorio"_. 🔑 **Two pieces of this project's own configuration in direct
conflict**, and the third production fault in four days to touch the agent concept, after
the blocked Lead save and the `Codice Agente` on both failing orders. → **OI-452**.

### 🔴🔑 What ROMI actually decided to build

Aurel Mrruku asked outright at **13:02:20 CET**: _"ciao, **io devo procedere con le
implementazioni richieste da pienissimo?**"_ The answer, four minutes later:

> _"devo ancora vedere tutto e te ne vorrei parlare prima … **per ora andiamo avanti con
> Scadenziario e Nota di credito** se vuoi fare qualcosa di Pienissimo + mi serve dare ad
> Angelo **un idea di flusso per il cambio edizione senza Docusign** (perche Daniela si e
> pianta anche quel flusso)"_

🔑 **The scadenziario is Fase 2 R1, dated 14 December and three days overdue. The credit
notes are Fase 2 R6, dated 12 April 2027. The edition change is Fase 2 R2.** All three are
the week's work, while twelve Fase 1 requests from live tutors wait for Monday. PR **#138**
merged the second credit-note tranche at 17:44:05Z, eighteen minutes after it opened, with
no review (**OI-425**), and it adds **two picklist values the register does not contain** —
`OrderStatus.Annullato`, and `Tranche__c.Stato__c.Stornata` carrying the label `Annullata`.

🟢 A new request was accepted the same evening: a **configuration guide for the whole ticket
cycle** (**OI-454**), _"ok lo facciamo"_, unbudgeted and unscoped.

### 🔴 The triage surface, in its author's words

The `New Requests 16.12` sheet grew from **six rows to nineteen**. Aurel Mrruku asked for it
at 18:12:26 _"cosi facciamo una pipeline con ana"_; Elena Spini sent it at 18:37:29 with:

> 🔴 _"ma e una **lista brutta che dovrei rivedere pre-call** e **le priorita a parte quella
> della community non le so**"_

Four rows `Deployed`, all Anita Aga's and all from yesterday; **fifteen rows owned by the
technical lead, none finished**; two duplicate pairs; **one `Priorita` value in nineteen**;
and still no column saying Fase 1, maintenance or chargeable change.

### 🔴 The register, a twelfth time

**Untouched at v1.6.** Forty-nine items now sit in front of it, and this run adds two
picklist values and an order state to the list of things the build has that the register
does not.

## Update 2026-12-18 - a quiet Friday with one production failure and one defect the client closed without explaining

Nightly sweep, watermark **2026-12-17T22:00Z**, one day. **A near-silent day**: no commit,
no pull request, no ROMI mail to the client, nothing in `#tproj-pienissimo`, no Pienissimo
file touched in Drive, no meeting. Two things happened, and a third was found by re-reading
a channel this record had already quoted.

### 🔴 LeadConversionTrigger failed a third time, two days after the second

`ApexApplication`, **18 December 10:58:41Z**, user **`005SW00000R9lJV`** — the same user as
both 16 December failures — Opportunity **`006SW00000esYLpYAM`**, the same
`INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at
`LeadConversionTriggerHandler.copyConvertedFields` line 108
([OI-447](../notes/items/OI-447%20LeadConversionTrigger%20fails%20in%20production%20with%20insufficient%20access%20on%20a%20cross%20reference.md)).

🔴 **Nothing changed between the second failure and the third.** The handler was not opened,
the user was not resolved, and the one query that would name `005SW00000R9lJV` has now been
owed for two days. ⚠ No client mail mentions a conversion failure, so whoever hit it either
did not report it or reported it by telephone.

🔑 **Three failures, three days, three records, one user, one line of code, and no action.**
It is the only recurring production fault in this record where the class, the line and the
user are all known.

### 🟡 The client closed the blocked Lead save themselves, and nobody knows how

`amministrazione@pienissimo.com` to Elena Spini and Fabrizio Paganelli, **18 December
11:42:42Z**, replying to her two questions of the day before, in full:

> _"**Dovremmo aver risolto**"_

🟢 **No tutor is stopped today**, one day and twenty-three hours after the report
([OI-442](../notes/items/OI-442%20Lead%20creation%20demands%20a%20codice%20agente%20the%20tutor%20cannot%20see.md)).

🔴 **Neither question was answered.** Elena Spini had asked which tutor and which Lead record
type; the reply names neither, gives no cause and no remedy, and _"dovremmo"_ is
conditional. ⚠ **ROMI did not fix it** — no commit, deployment or permission change stands
between the report and the claim, and a client administrator cannot alter a validation rule,
a layout or field-level security in that org without a ROMI deploy. 🔴 **So either the
demand was configuration the client could reach, or a tutor was simply handed the agent code
and the defect is still there for the next one.** The item stays open and unexplained, and
the cause that would separate the three agent-shaped faults of this week — the blocked Lead
save, the `Codice Agente` on both orders failing to reach Mexal (**OI-448**) and the
_"Agente e obbligatorio"_ rule that breaks a Contact delete (**OI-452**) — is still unknown.

### 🟢 A correction to the 17 December record: the ticket sends did recover

🔑 **The 17/12 section's headline on the ticket sends was wrong, and the evidence was in the
same channel.** That sweep read the ROMI marketing group DM to 14:23:22 CET — a message that
reads like a closing line — and recorded _"at the end of the day email arrives and WhatsApp
does not"_. The five newest messages in the channel reverse it: **14:31:22 _"email+whatspp
arrivano"_**, 14:34:46 _"Se il test e ok fai attivare la V 58"_, 14:40:06 _"siamo al flusso
2 ora"_, **14:46:30 _"arrivato tutto"_**. The channel has said nothing on it since.

🟢 So [OI-449](../notes/items/OI-449%20Ticket%20sending%20failed%20in%20production%20and%20the%20WhatsApp%20messages%20do%20not%20arrive.md)
was **fixed inside one working day** and no regression is reported. ⚠ Its note title still
records the 14:22 state; the title is kept because the id and its links are cited across the
record, and the body carries the correction with both dates.

🔴 **Three things survive the correction.** _"perche esce spam mo?"_ at 14:31:11 is the only
mention of deliverability anywhere in this record and nobody followed it up. **The missing
dialling prefixes were never addressed** (**OI-450**) — the sends recovered around them, so
the defect is invisible rather than fixed, and still unowned. And **nothing was ever sent to
the client** saying the sends work: a _"grossa urgenza"_ was resolved and the resolution
exists only in a ROMI internal DM.

🔑 **The activation instruction for V58 was also given**, at 14:34:46 CET, with its condition
met — and **nothing anywhere says it was carried out**
([OI-456](../notes/items/OI-456%20The%20definitive%20ticket%20confirmation%20flow%20version%20is%20left%20in%20draft%20for%20the%20client%20to%20activate.md)),
so the version labelled _"di test"_ may still be the one serving real customers. That is now
a one-question item, answerable in the org in seconds.

### What this day did not produce

🔴 **No outbound ROMI mail to the client**, the day after the first release note in eleven
days, so the three fixes announced on 17/12 have had no follow-up and the **anomaly report
question is unanswered for a third day**. 🔴 **No commit and no pull request** — the
repository has been still since the PR #138 merge of 17/12 18:44 CET. 🔴 `#tproj-pienissimo`
**silent for a seventh day**, with still no weekly status. 🔴 **No human has ever replied to
a nightly report.** ⚠ **Twelve tutor requests and the whole triage sheet still wait for the
21 December call**, now the next working day.

---

## Update 2026-12-21 - the triage call happened, the sheet got priorities, and one item shipped the same night

**Scope:** `requirements-check` nightly sweep from watermark **2026-12-18T22:00Z**, three
days (Sat 19, Sun 20, Mon 21 December). Gmail, Slack, Drive, Fathom, git and GitHub.
Full sources in [the trace](../notes/traces/Source%20trace%202026-12-21%20nightly.md).

**🟢 The 21 December call was held and it worked.** `[ROMI-PIENISSIMO] - Richieste
Tutor/Fabrizio`, 12:01 CET, **01:33:03** — Elena Spini and Aurel Mrruku for ROMI, Fabrizio
Paganelli and Elisa Migliano for Pienissimo. Both **Gemini notes and a full transcript**
exist, the first session since 14/12 with both; the transcript is preserved at
[meetings/2026-12-21-richieste-tutor-fabrizio-transcript.it.md](2026-12-21-richieste-tutor-fabrizio-transcript.it.md)
and drilled in
[the meeting note](../notes/meetings/2026-12-21%20Richieste%20Tutor%20Fabrizio.md) and
[the recap](results/2026-12-21-richieste-tutor-fabrizio.md). **#434 resolved.**

**🟢 The requests sheet now carries priorities**, against one in nineteen on 17/12: **seven
High, three Low, two TBD** across twenty rows, and Elena Spini shared it afterwards
(17:51:06Z) as she had promised. The duplicate pairs are mostly cleaned, row 7 is split
into 7.1/7.2, and rows 19 and 20 are new.

**🔑 Contract autonomy has a definitive answer and the client accepted it.** The contract
PDFs are generated from **Apex plus HTML**, so one comma needs AT/UAT → **75%** coverage →
validation → release. Fabrizio Paganelli: _"e molto limitante, pero e chiarissimo"_. Elena
Spini then committed ROMI to **training the client's internal IT at project close** —
**new #457** — over Aurel Mrruku's objection, stated twice, that the platform cannot be
taught in two sessions. 🔑 **The 75% rule is now a client-facing justification for ROMI's
lead times**, and it rests on the suite #64 and #66 record as broken and partly absent.

**🔑 Bundles can be sold on a Vendita Standard, and the client did not know.** Approving
two quote lines with the same product code (#436, **High**, half a day) therefore also lets
a tutor pick the same **bundle** twice. Aurel Mrruku flagged it before approval; Fabrizio
Paganelli shipped it anyway and owes a later decision on blocking bundles outright.

**🔑 A record type was dropped for a checkbox.** #441's `Vendita Standard Da Cliente` is
now a non-mandatory `Iniziativa cliente` **checkbox** on the New Opportunity screen,
default false meaning marketing. Elena Spini refused the record type because the sales
process is identical; a picklist was proposed by both ROMI people and **rejected by the
client**. Data quality rests on the tutor remembering, as Elena Spini said in the room.

**🟢 One item shipped the same day.** #438 — RID mandate and Mexal statistical category
mapped, loaded across the whole customer base, nightly sync for both deployed to Prod, and
**575 Accounts with a mandate / 251 with a category reported to the client by mail at
17:32:52Z**. Kreosoft named the Mexal field `cod_cat_sta` at 17:15:29Z, **seven minutes**
after Fabrizio Paganelli asked. 🔑 Aurel Mrruku read his own code comment aloud in the
call — _"campo libero in attesa della sincronizzazione con il gestionale"_ — so the
category had been left unsynced deliberately, and the call is what changed that.

**🟢 `#tproj-pienissimo` broke a ten-day silence.** Elena Spini posted the weekly status at
10:00:04 CET: go-live 14/12, Academy funnel live since 18/12, WhatsApp prefixes cleaned and
sends working, scadenziario and note di credito in development with Anita Aga, **16 days to
finish**, and the red flag _"Richieste che continuano ad arrivare"_.

**🔴 Three production faults, one of them new.**
- **New #459** — `OrderItemTrigger` failed at **14:10:02Z**: _"Nessuna mappatura edizione
  trovata per il prodotto **PIENISSIMO LAB (2GG-2PAX)** alla data ordine 2026-12-21"_. A
  live order line could not be saved, by ROMI's own guard, with no fallback. The edition
  mapping table has been rowless and unowned since August (#121, #96); this is the first
  **named product on a dated production order** failing on it. 🔴 **Nobody was told.**
- **#423** — the consent flow failed again at **17:12:33Z** after three clear days. The
  18/12 reading of the silence as absence rather than remedy is confirmed. **Ten days
  open, nobody has looked at it.**
- **#447** — no fourth `LeadConversionTrigger` failure, but nothing changed either; the one
  query that names `005SW00000R9lJV` is **five days owed**.

**🔴 What the call did not do.** It never separated Fase 1 from maintenance from chargeable
change — the gap #434 exists for. It **deleted the sheet's `Owner` column**, so fifteen
rows explicitly Aurel Mrruku's are now unowned. It gave the batch's highest-priority defect
(#440, the missing `Nome referente` lookup) **38 seconds** and no owner. It deferred cambio
ragione sociale a **third** time, for time, with no next occasion named and now marked
`Low`. And it never mentioned two of the twenty rows, including the **High** one that is now
**new #458**.

**🔴 And outside the call:** customer WhatsApp replies have nowhere to go —
**new #462**. ROMI's own marketing lead built a report, says a chat view _"non era previsto
all'inizio"_ and that the licences look absent, and cannot build it before the holidays;
Elena Spini reads the licence page as showing Agentforce Contact Center Digital present.
Neither is an expert, the suggested next step is to ask the client what Salesforce sold
them, and nobody did. The client has not been told it is out of scope.

**🟢 Also new and cheap:** the Performance Plus department's Salesforce user **already
exists in production** and has never been logged into — **new #461**. It needs email
verification, a password and a profile check, and is blocked only on Fabrizio Paganelli
finding out which of his staff are on leave.

**Repository:** five commits since the watermark — three by Anita Aga on
`DevMain21/12` (credit-note modifications, asset-status block on credit-note creation, and
🔑 **`Stato`/`Stato_Scadenza__c` picklist value changed from `Stornata` to `Annullata`** on
`Tranche__c`), two by Aurel Mrruku on `DevMain` (the RID and categoria statistica work).
⚠ The `Stornata` → `Annullata` rename is **exactly the register divergence this record has
carried since 17/12** — the build held a tranche state the register's state machines do not
contain, and it has now been renamed again without the register moving. **The requirement
register stays v1.6, a fourteenth consecutive run.**

**🔴 Calendar:** ROMI is off **24, 30 and 31 December**; every High row is unstarted; the
Academy edition is **19 January**.

---

## Update 2026-12-22 - a channel was fixed by a stranger, a rule the client wrote is broken in production, and a form has been losing leads for four days

**Scope:** `requirements-check` nightly sweep from watermark **2026-12-21T22:00Z**, one day
(Tuesday 22 December). Gmail, Slack, Drive, Fathom, git and GitHub.
Full sources in [the trace](../notes/traces/Source%20trace%202026-12-22%20nightly.md).

**🟢🔑 The WhatsApp question that nobody would answer took one afternoon.** #462 was raised
on 21 December with two ROMI people disagreeing about whether the org even had the licence,
and ROMI's own marketing lead calling a chat view _"uno sviluppo a parte che non era
previsto all'inizio"_ that he could not build before the holidays. Elena Spini took it to
`#team-romi-tech` at 18:45:59 that evening. **Davide Bocchieri** — ROMI, not on this project,
who asked _"che progetto?"_ after agreeing to help — answered at 08:46:27 that Digital
Engagement does exactly this, and by **13:05** had configured it: Omni-Channel and Messaging
on, two presence statuses, the `Operatori WhatsApp` permission set on **Messaging Unlimited**,
the `WhatsApp Assistenza` and `WhatsApp Fallback` queues, the `WhatsApp - Instradamento` flow
bound to the number, and the Service Console prepared, with an operating procedure written
out. 🔑 **The licence dispute is settled and the capability was there all along.** It was
configuration, not development. **#462 is resolved.**

**🔴 But all of it is in production only, and the mitigation is a chat message.** Elena Spini
to Aurel Mrruku, 14:17:20: _"ricordiamoci di **non sovrascrivere con i prossimi deploy**
questi setting che ha fatto Davide **direttamente in PROD** ok?"_ — **new #465**. Nothing is
in the repository, the channel is **untested** (_"Manca ancora il test con un messaggio
reale"_), the client has been told neither that it was out of scope nor that it now works,
and the agent-capacity question Aurel Mrruku raised at 14:02:13 was closed on schedule
grounds — _"dobbiamo chiudere sto progetto indipendentemente da tutto ora"_ — rather than
answered. 🔑 The finding under the finding is Elena Spini's own line at 08:53:41: **the client
had already been using the channel and could not see the replies.**

**🔴🔑 A rule the client's own administration wrote is broken in production, and a tutor found
it.** Barbara Giordani, a Pienissimo tutor, to the administration mailbox at 14:29 CET:
_"come mai i biglietti mastery del cliente in oggetto sono **disponibili anche se la rata non
e stata saldata totalmente ma solo parzialmente pagata**"_. Administration forwarded it with
the case — the invoice is open because one instalment came back **insoluto** — and that is the
exact inverse of **#75**, _"paid in full; partial payment releases nothing"_, settled with
Elisa Migliano on 6 August and **never once verified against the build in the four and a half
months since**. **New #463.** Elena Spini answered at 17:18:44Z that the **scadenziario**
deploy will correct it and that ROMI is working in UAT to the 30/11 specifications. 🔴 No date
was given, the cause is not established, and **no source states that the scadenziario scope
contains this rule.**

**🔴🔑 The Academy form has been losing leads silently since 18 December.** Marketing submitted
it in production with a VAT number already on file; a Lead was created and nothing else.
Aurel Mrruku diagnosed it in a DM at 16:28:17: _"il form non ha inviato il campo nascosto
**Nome Form Origine** … la conversione automatica non e mai partita. **Non e andata in
errore**"_ — the gate opens only on `Nome_Form_Origine__c` or `LeadSource` in `Web`/`Website`,
both were empty, and `Web` arrived only in `UTM_Source__c`, **which the code does not read**.
🟢 Verified against this repository: `LeadConversionTriggerHandler.cls` lines 12-14 are
exactly that gate. **New #464.** 🔴 It raises no error of any kind, so the project's alerting
cannot see it; the funnel has been live four days; **nothing counts how many leads were lost**;
and nobody chose between fixing the form and widening the gate before both people left for
another project's call.

**🔴 The consent flow failed a second consecutive day** — 14:23:02Z and 14:23:11Z, **#423**,
eleven days open, nobody has looked at it. 🔑 Two failures of the public-form chain in one
afternoon, one loud and one silent.

**🟢 One more client request, and a correction.** Fabrizio Paganelli asked at 14:42:02Z why
`Chiusa/Persa` does not appear in the kanban view — **new #466**, probably one sentence of an
answer, unanswered on the day, and the second request this week to arrive **outside** the
triage sheet that was priced on 21 December. 🔴 **And the 21 December record was wrong about
the repository:** PR **#139** _"Modifications for the Credit Note"_ (`anitaaga`,
`DevMain21/12` → `DevMain`) was **opened 21/12 13:26:45Z**, about eight hours before that
sweep ran, which reported _"0 new pull requests and none open"_. It is now a full day open
with **0 reviews and 0 comments**, carrying the `Stornata` → `Annullata` tranche-state rename
the register still does not reflect — see **#425**.

**Repository:** one commit since the watermark — Anita Aga's `33875f1` on `DevMain21/12`,
22/12 10:17:56+01:00, narrowing `PaymentReversalService` so that only **available** tickets
roll back on a payment reversal. ⚠ Recorded as **adjacent** to #463, not as its remedy: that
rule governs reversal, #463 is about availability before settlement. **The requirement
register stays v1.6, a fifteenth consecutive run.**

**🔴 Silence:** `#tproj-pienissimo` silent again the day after its weekly status; **no human
has ever replied to a nightly report**, twelve consecutive reports; Fathom empty for a
**sixty-fifth** run; the Slack canvas unchanged for **124 days**.

---

## Update 2026-12-23 - the triage call produced delivered work, and a fourth failure proved it is the code and not the user

**Scope:** `requirements-check` nightly sweep from watermark **2026-12-22T22:00Z**, one day
(Wednesday 23 December). Gmail, Slack, Drive, Fathom, git and GitHub.
Full sources in [the trace](../notes/traces/Source%20trace%202026-12-23%20nightly.md).

**🟢🔑 The 21 December triage call turned into delivered work, and the repository proves it.**
Against the 21/12 reading — _"four `Deployed` out of twenty, and they are the same four as on
16 December"_ — **four rows of the requests sheet moved to `In UAT` in a single day**, and
every one of them has a commit behind it:

| Row | Request | What landed | #  |
| --- | --- | --- | --- |
| 6 | Community page event start and end dates | `participantRegistrationPage` LWC + `ParticipantRegistrationController` (+21/-1), commit `25d39f1` | **#430** |
| 7.1 | Bundle component net price (p×q) | `BundleComponent__c.Spread_Price__c` + **`BundleComponentTriggerHandler` +75/-0** | **#444** |
| 7.2 | Tranche row net total | new `Bundle_Tranch__c.Totale_Netto__c` | **#444** |
| 11 | `Iniziativa Cliente` checkbox on Vendita Standard | new `Opportunity.Iniziativa_Cliente__c`, flexipage, `accountNewOpportunity` LWC, `Agente` + `Full_Permission` | **#441** |

all merged to `DevMain` in **PR #140** at **16:57:14Z**, nineteen minutes after Anita Aga
updated the sheet. 🟢 **Three of the four are High**, so the priorities were actually used.
🔴 **The three Highs that did not move are the three with an unanswered question in front of
them** — #440 (_"qui forse bug"_, never diagnosed), #436 (a knowingly-opened duplicate hole)
and #458 (never discussed). 🔑 **What moved is what was already understood.** 🔴 And still no
Fase 1 / maintenance / chargeable column, a third read without one.

**🔴🔑 Academy 2027 referenti with two orders are getting duplicate ticket messages, and the
client has not been told.** The administration mailbox reported doubled email and WhatsApp
through Elena Spini at **11:14:36 CET**; **Fabrizio Mastracci** answered in **fifty minutes**
with the cleanest analysis in this record for weeks: the flow `Invio Richiesta conferma
biglietto` works on **event invitations, not contacts**, one invitation per order per
edition, so a company with two Academy 2027 orders has two live invitations, both satisfying
the entry conditions. _"Non sono due copie dello stesso messaggio"_ — each `Genera i
biglietti` button points at its own order — and each invitation leaves the sequence on its
own when its tickets are assigned. **70 WhatsApp to 64 numbers on 23/12, six doubled;
fifteen referenti hold more than one invitation.** 🟢 **No defect.** **New #467.** 🔑 The cause
is a product-data decision — Elena Spini: _"non hanno voluto creare un prodotto dedicato per
sti … omaggio"_ — ⚠ which **no source in this record minutes**, and nothing says the client
was warned of the consequence. 🔴 **No remedy was chosen** and **no mail was written**:
_"dopo preparo una mail e capisco come dirgli sta roba….."_, and the thread ends on _"non so
che dire"_. The edition is **19 January** and the campaign is sending now.

**🔴🔑 LeadConversionTrigger failed a fourth time, under a second user.** 23/12 **14:25:29Z**,
user **`005SW00000R9XWh`** — not the `005SW00000R9lJV` of the first three — Opportunity
`006SW00000f46aHYAQ`, the same `INSUFFICIENT_ACCESS_ON_CROSS_REFERENCE_ENTITY` at
`copyConvertedFields` **line 108**. 🔑 **This overturns what #447 has said for a week.** Three
failures as one user could be one person's missing access; a fourth under a second user
cannot be. It is the code path: the handler does not run `without sharing`, and at least two
production users cannot update the Opportunity their own conversion creates. 🔴 **Five days
passed between the third failure and the fourth with nothing done**, and the one query that
would name either user is **seven days owed**. ⚠ It is not **#464**, which is a conversion
that never starts and throws nothing; this is one that starts and dies.

**🟢 Two items closed, one of them for free.** Elena Spini answered the kanban question at
**11:03:57Z**, the next working morning — _"e il comportamento standard di Salesforce: la
vista Kanban non mostra le opportunita in Chiusa/Persa"_, with three workarounds — so
**#466 is resolved**, the object is confirmed as Opportunity, and the screenshot never needed
opening. 🟢 And **#456 is resolved as a side effect of #467's investigation**: _"nel flow e
attiva solo la versione 58"_. The version left in draft on 17 December for the client to
activate is live and is the only live version. ⚠ Who activated it and when is still recorded
nowhere.

**🟢 The client closed the Blu srl thread and still has no date.** The administration mailbox,
**14:46:16Z**: _"Sisi avevo capito, era solo per farvi vedere concretamente a cosa portava
questa situazione"_. 🟢 They are not pressing — and 🔴 that is exactly why the date matters
more, not less, with ROMI off on 24, 30 and 31 December. 🟢 One thing was added: Elena Spini's
22/12 reply states ROMI is _"gia lavorando **in UAT** su questi temi seguendo le specifiche
condivise nel meeting del 30/11"_ — **the first statement in this record that the scadenziario
work is in UAT**. ⚠ Still no source saying that scope contains #75's availability rule.
🔒 The invoice number and open amount are in the thread and are not recorded. See **#463**.

**Repository:** five commits and **two merged pull requests**. **PR #139** _"Modifications for
the Credit Note"_ merged **14:10:59Z** after two days open — 6 commits, 27 files, **+879/-82**
— and **PR #140** _"Requestsa after prod go live"_ opened 16:55:48Z and merged **16:57:14Z**,
**86 seconds later**, 17 files, +453/-26. 🔴 **0 reviews and 0 comments between them**: 44
files and +1,332 lines into `DevMain` in one day, unread. 🔴🔑 **And #139 carries the
`Stornata` → `Annullata` tranche-state rename onto `DevMain`** — the register divergence this
record has carried since 17 December has stopped being a branch artefact and is now the
integration branch's truth. **The requirement register stays v1.6, a sixteenth consecutive
run.** ⚠ Merged is not deployed, and the scadenziario deploy the client is waiting for still
has no date.

**🟢 Quiet where it matters:** no `Update_Lead_Consent` failure (**#423**, first clear day
after two), no `OrderItemTrigger` failure (**#459**, third clear day).

**🔴 Silence:** `#tproj-pienissimo` silent a second day; **not one outbound Pienissimo mail
from this account all day**, a second consecutive day, the day's two client mails being Elena
Spini's; **no human has ever replied to a nightly report**, thirteen consecutive reports;
Fathom empty for a **sixty-sixth** run; the Slack canvas unchanged for **125 days**.

## Update 2026-12-25 - the night's work was lost, the sheet ran ahead of the branch, and production said nothing for two days

**Scope:** `requirements-check` nightly sweep from watermark **2026-12-23T22:00Z**, **two
days** (Thursday 24 and Friday 25 December). Gmail, Slack, Drive, Fathom, git and GitHub.
Full sources in [the trace](../notes/traces/Source%20trace%202026-12-25%20nightly.md).

**🔴🔑 The 24 December run executed and never reached the repository.** It swept correctly
and posted its report, which states the outcome in its own words: commit **`fd141d7` was
made on `DevMain` and the push was refused**, after which the container was reclaimed.
`fd141d7` is not a valid object in this clone, `origin/DevMain` stands at the **23/12**
nightly commit, and the newest trace note was 23/12. **It allocated no item ids, so nothing
is renumbered.** This run therefore **re-swept 24 December from the sources and re-did the
write-back**, and swept 25 December as well. 🔑 **Second occurrence of this failure mode** —
the 3 December run was lost the same way.

**🟢🔑 Five more requests-sheet rows moved to `In UAT`, and all three blocked Highs are among
them.** Sheet modified **24/12 16:33:39Z** by Anita Aga, against five commits written the
same day:

| Row | Request | What landed | #  |
| --- | --- | --- | --- |
| 12 | `Preventivi - Nome Referente` | `Account.Nome_Contatto_Principale__c` + `ContactTriggerHandler` (+72) + a Quote **formula**, commit `4311e40` | **#440** |
| 20 | `Pienissimo Lab` in the Corsi subcategory | `Sottocategoria__c` on **Lead and Opportunity** + five record types, `917efb5` | **#458** |
| 15 | Tutor home page filtered by user | owner `dashboardFilters` on **five** dashboards + `Fatture_per_Agente` report type, `a94b9f9` | **#437** |
| 10 | `Finestre Gestione Prodotti` | `quoteManageProducts` LWC rebuilt, CSS **+137/-27**, `5cca29a` | **#443** |
| 19 | Two lines with the same product code (Mastery) | `QuoteManageProductsController` rewritten to iterate the request, `5cca29a` | **#436** |

The sheet now reads **4 `Deployed` + 9 `In UAT`** of nineteen request rows. 🔑 **Rows 12, 19
and 20 are exactly the three Highs the 23/12 recap called stuck behind unanswered
questions** — so that was a **one-day lag, not a triage rule**.

**🔴🔑 But `In UAT` is further from true than it was yesterday.** The four rows of 23
December at least sat on `DevMain`, merged in PR #140. These five sit on a developer branch:
**PR #141** _"Modifications required by client2"_ was opened at **16:59:32Z** and is **still
open** — 32 files, **+885/-79**, **0 reviews, 0 comments, no description**. **Nothing of 24
December reached `DevMain`.** The order of the day was code (last commit 16:09:58Z), then
sheet (16:33:39Z), then pull request (16:59:32Z): the rows were declared `In UAT` **before
the work had even been offered for review**, by the person who wrote it. 🔑 With #139 and
#140 that is **76 changed files and +2,217 lines across three pull requests with zero reviews
and zero comments between them** — see **#425**.

**🔑 #436 is diagnosed, and the cause was none of the three things anyone guessed.** The
one-line-per-product-code rule was not a validation rule, not a flow and not standard
`QuoteLineItem` behaviour. `QuoteManageProductsController.addProducts` collected the
submitted rows into `Map<Id, ProductSelection> selectionByEntryId` keyed on
`PricebookEntryId`, so **a second row carrying the same product overwrote the first and was
gone before any line was inserted**; three later loops then iterated the catalogue map rather
than the request. The fix replaces it with a `Set<Id>` used only for the catalogue query and
iterates the submitted list, with the comment _"it must not collapse separate payment
lines"_. 🟢 **The scope is exactly row 19's** — repeats only when
`context.isStandardOpportunity`. 🔴 **The duplicate-bundle hole Aurel Mrruku predicted on 21
December is open, as predicted**, since a Vendita Standard includes bundles and the guard
turns on that flag alone; Fabrizio Paganelli's decision on blocking them is still owed, with
no date. 🔴 **Whether this breaks the bundle component logic or the tranche rollups is still
unassessed by anyone.**

**🟡 #440 was built as a formula, where the call said lookup.** Elena Spini's words on 21/12
were _"mancava la lookup sul preventivo del nome referente"_. What shipped is a derived
field: `Account.Nome_Contatto_Principale__c` maintained by Apex on the
`Contatto_Principale__c = TRUE` Contact — mirroring the existing primary-contact **email**
pattern exactly — and a **formula** on the Quote. Four gaps: a formula is not overridable per
quote and resolves blank wherever there is no Opportunity; **the quote PDF was not touched**,
so the record/PDF/mail question stands; **`Record.ContactId` was removed from the quote record
page** rather than supplemented, which nobody asked for; and **a backfill of existing Accounts
is required with no owner and no date** — the method is deliberately `public` so it can be run
after deployment.

**🟢 #458 is located, and it is not the production failure.** `Pienissimo Lab` went onto
`Sottocategoria__c` of **Lead and Opportunity**, under the controlling values `Cassa
Zucchetti` and `Corso`, with five record types — **not** onto a product picklist, as the item
had inferred. ⚠ The commit subject claims a `Categoria` change the diff does not contain.
🔴 **It is not #459's missing edition mapping**, which is untouched; `OrderItemTrigger` has
simply not failed again since 21 December.

**🟡 #437 was answered with a dashboard filter, which is a view control and not a sharing
control.** Five home-page dashboards gained an owner filter. The tutor still lands on
company-wide figures and must select themselves from a dropdown; nothing is restricted.
Elena Spini's 21/12 mechanism was duplicated, pre-filtered dashboards. 🔴 The filter options
are **eleven individuals hard-coded into the metadata**, so the list goes stale on every
staffing change — and **Sabatino Rinaldi is on it**, whom **#455** records as having
resigned. 🔒 The names are not reproduced in these records.

**🔴 A Notes related list landed on a page nobody asked for.** Commit `54833ea` is titled
_"added note related list on account"_ and the **only** file it changes is
`Contact_Record_Page_Three_Column.flexipage`, with `parentFieldApiName = Contact.Id`.
⚠ Which object was intended is **not established**. 🔑 ROMI told the client on 17 December
that Lead, Account and Opportunity all had the list and the client confirmed it on 21
December — so either this is redundant on Account and unrequested on Contact, or that
statement was not true. Sheet row 17 is still blank — see **#435**.

**🟢🔑 Production said nothing for two days.** **Zero** Salesforce exception notifications of
any kind across 24 and 25 December: no `LeadConversionTrigger` failure (**#447**, the first
clear day since its fourth), no `Update_Lead_Consent` failure (**#423**, second), no
`OrderItemTrigger` failure (**#459**, fourth). **Recorded as absence, not as a fix** —
nothing was changed in any of the three.

**🔴 Silence, and then nothing at all.** 25 December produced **no mail, no message, no Drive
change, no commit, no pull-request activity and no meeting**. `#tproj-pienissimo` silent a
**fourth** day with no weekly status; the marketing group silent since 23/12 13:16 CET, so
**#467**'s Academy mail still does not exist with **25 days to the 19 January edition**; **no
outbound mail of any kind from this account in two days**; Fathom empty for a **sixty-eighth**
run; the Slack canvas unchanged for **127 days**; **no human has ever replied to a nightly
report**, now fourteen of them. The requirement register stays **v1.6**, a **seventeenth**
consecutive run.

## Update 2026-12-28 - a dead weekend, one working Monday, and the fastest client answer of the month

Three days swept — Saturday 26, Sunday 27 and Monday 28 December — from the 25/12
watermark. **26 and 27 December produced nothing at all**: no mail, no message, no Drive
change, no commit, no pull-request activity, no meeting. Everything below happened on the
Monday.

**🟡🔑 A new client defect report, and it was answered in four hours — see #468.** Fabrizio
Paganelli, **28/12 10:33:53Z** (11:33 CET), to Aurel Mrruku and Elena Spini, cc
`amministrazione@pienissimo.com`, subject _"Anomalia Aggiornamento Codice Agente"_:

> _"ho notato una anomalia aggiornando l'agente. Mentre la **Categoria provvigioni cliente
> si aggiorna subito** al cambiamento dell'agente, il **codice agente invece non si
> aggiorna subito**, ma devo andare nuovamente in modifica dell'agente"_

🟢 **ROMI's answer is the fastest this record carries in December.** Aurel Mrruku forwarded
the mail to Anita Aga at 13:55:08Z and replied to the client at **14:35:21Z** — four hours
and two minutes — having checked **both orgs with the client's own user**: _"ho effettuato
delle verifiche sia in ambiente di test che in produzione utilizzando la tua utenza, ma non
riscontro l'anomalia che hai segnalato. Ti chiedo la cortesia di provare a pulire la cache
del browser e riprovare."_ It is also **the first outbound Pienissimo mail from this account
since 21 December**.

**🔑 The source agrees with him, and cannot explain the report.** The two field labels in the
mail are exactly `Account.Codice_Agente_Esterno__c` (`Codice Agente`) and
`Account.Categoria_Provvigioni_Cliente__c` (`Categoria Provvigioni Cliente`); both are plain
`Text`, and **both are assigned in one loop, in one before-save pass, from one `User`
query** in `AccountTriggerHandler.copySelectedAgentFields()`. There is no branch and no
ordering between them: if one refreshes on an agent change, the other must. ⚠ **But the
repository holds no Flow metadata at all**, so an org-only write path touching one field and
not the other is the one explanation source cannot rule out — and `requirements-check` does
not open the org.

**🔑 It is the second life of #248, whose remedy shipped on 19 October and was never
recorded.** Same person, same two fields, raised **15 October**. The agreed remedy —
_"Te li metto aggiornati di la"_ — was built four days later in **`10fa31e`** (Anita Aga,
_"Logic to populate the agent related fields on account"_), and **#248 stood at 15/10 for
seventy-four days without saying so**. 🔴 **Two of its three fields are covered and the third
cannot be**: the 15/10 complaint named `zona` as well, `Account.Zona__c` exists, and **there
is no `User.Zona__c` in source** to refresh it from. 🔑 Fabrizio Paganelli's 15/10 words were
_"se io cambio l'agente mi deve cambiare anche la categoria provvigioni cliente"_ — **the
half that now works is the half he named**, and he is reporting the other half.

**🟡 Two requests-sheet rows moved, and the sheet was read back to the technical lead.**
Anita Aga's edit of **28/12 14:30:09Z** moved row **14** (the RID mandate, **#438**) from
blank to **`Deployed`** and row **16** from `TBD` to **`In UAT`**; the sheet now reads **5
`Deployed` + 10 `In UAT`** of nineteen rows, with `Owner` still absent on a **fifth**
consecutive read. 🟢 Row 14's work was delivered on **21 December** — seven days and five
reads for the record to catch up. 🔴 **Row 16 has no item mapping and no commit, pull
request or message anywhere in this sweep names it**; if it moved because `5cca29a` removed
the duplicate-code guard, that is the same work as row 19 counted twice and nobody has said
so. 🔑 Fifty minutes before the edit, at **13:40:20Z**, Anita Aga summarised the sheet to
Aurel Mrruku — _"most are in UAT except 4, 8, 13, 14 and 17"_ — **naming row 14 as one she
had no information on**. The state of a delivered item was known to its author and to nobody
else.

**🔴 PR #141 is four days open with not one event on it, and nothing was built at all.**
Created 24/12 16:59:32Z, `updated_at` still **one second after creation**: no review, no
comment, no push, no label, 0 reviews and 0 comments on 32 files and +885/-79. 🔴 **No
commit reached any branch of this repository on 26, 27 or 28 December** — `origin/DevMain`
still stands at the 25/12 nightly knowledge commit. 🔴🔑 **So the gap is widening**: the
sheet now claims **ten** `In UAT` rows against an integration branch to which nothing has
been added since Christmas Eve. See **#425**.

**🟢🔑 Production has been completely silent for five consecutive days.** **Zero** Salesforce
exception notifications of any kind across 24–28 December, confirmed by two differently
shaped queries: no `LeadConversionTrigger` failure (**#447**), no `Update_Lead_Consent`
failure (**#423**), no `OrderItemTrigger` failure (**#459**). **Recorded as absence, not as
a fix** — nothing was changed in any of the three, and the two user ids **#447** needs are
now **twelve days** owed.

**🔑 One register divergence was found and deliberately left.** Under `not_built` against
`INT-01` the register still reads _"no agent, zona or provvigione field on User, Account,
Lead or Order in the org or in force-app"_. **Source now carries ten such fields** plus the
handler maintaining two of them, so the `force-app` half is false. ⚠ The entry also asserts
_"in the org"_, which only `org-status-check` can settle, and rewriting half a claim would
leave the other half standing — so it is flagged against **#169** for that procedure instead.
The register stays **v1.6**, an **eighteenth** consecutive run.

**🔴 What else the three days did not produce.** `#tproj-pienissimo` silent a **seventh**
consecutive day with no Monday weekly status; the marketing group silent since 23/12 13:16
CET, so **#467**'s Academy mail still does not exist with **22 days to the 19 January
edition**; nothing on the San Marino exemption with **four days to the 1 January
obligation** (**#448**) — while a different mail from the same person was answered in four
hours; Fathom empty for a **sixty-ninth** run; the Slack canvas unchanged for **130 days**;
no reply to any nightly report, now fifteen of them.

## Update 2026-12-31 - three orders cannot reach Mexal, and the setting behind one of them is wrong for every foreign country

Three days swept — Tuesday 29, Wednesday 30 and Thursday 31 December — from the 28/12
watermark. 🔴 **Two of those days are re-swept**: the 29 and 30 December runs both
committed their write-back, both failed to push, and both are gone from every branch.
Their findings survive only as the reports posted to the dev group, and are folded in
below. ROMI was off on 30 and 31 December; the window's project activity is **one merge
on the Tuesday and one mail exchange on the Thursday**.

**🔴🔑 A production order could not be invoiced, and the cause is a value Mexal does not
accept — see #470.** The administration mailbox, **31/12 09:56:10Z**, to Elena Spini and
Aurel Mrruku, cc Fabrizio Paganelli, subject _"Errore su Ordini"_:

> _"dovremmo fatturare questo ordine, ma non è passato su mexal / potreste verificare il
> motivo ?"_

Aurel Mrruku answered at **11:54:03Z — one hour and fifty-eight minutes later**:

> _"l'ordine 00009387 (COSENZA GASTRO GMBH) non è passato perché **Mexal ha rifiutato
> l'aggiornamento dell'anagrafica del cliente, che avviene subito prima dell'invio
> dell'ordine**. Per i clienti tedeschi Salesforce invia il campo "Fatturazione
> elettronica" con valore N, mentre **Mexal accetta solo P (PDF) o S (B2B)**. La stessa
> impostazione vale per tutti i Paesi esteri tranne San Marino, quindi da capire se va
> corretta anche per i prossimi ordini."_

🔑 **The anagrafica update is a precondition of the order send**, so a refused update
means the order never leaves Salesforce. This is order-blocking, not a data-quality
defect.

🔑 **Source settles what the mail left open.** The table is `Residenza_Fiscale__mdt`, read
by `FiscalResidenceResolver` and sent by `MexalCustomerCreateService`
(`MexalCustomerCreateService.cls:174-217`). All **29** records were read on `DevMain` at
`38ff03b`:

| `Fatturazione_Elettronica__c` | Rows |
| --- | --- |
| `S` | `IT` only |
| `P` | `SM` only |
| **`N`** | **the other 27** — every EU and extra-EU country, plus the `Altri_Paesi` catch-all |

🔴 **So this is not a German problem.** Every foreign customer carries a value Mexal
rejects; Germany is simply the first one to have been invoiced. ⚠ The org was not opened,
and **#404 records that this same table was edited live in production on 9 December and
never brought back into the repository**, so source and production are already known to
disagree on the San Marino row. Which value to use is the question put to the client, and
**it has not been answered**.

**🔴 Two more orders were found stuck, for a different reason — see #471.** In the same
mail: `00009366` of **15/12** and `00009423` of **22/12**, both rejected with _"Codice di
pagamento errato o non codificato"_. Salesforce does not send that field with the
anagrafica, so ROMI believes — _"pensiamo"_, explicitly unverified — the code to correct
is on the customer's Mexal card, and asked the client to check it. 🔴 **Both failed
silently and stayed failed for sixteen and nine days**, found only because an unrelated
third order was chased. **Nothing detects the condition**, so three is the number someone
happened to look for, not the number that exists. The anomaly report that would surface
them (#446) is **fifteen days** owed.

**🔴 Nobody has said whether the 2027 accounting year is open on Mexal — see #472.** The
second of the two confirmations Aurel Mrruku asked for:

> _"**L'anno contabile 2027 è già aperto su Mexal?** Da domani gli invii da Salesforce
> useranno il 2027: se non è ancora aperto, l'ordine potrebbe essere rifiutato di nuovo."_

🔑 Mexal keeps documents in **a separate table per calendar year** — established from the
client himself on 16 November — and the invoice **read** was designed around the boundary
by querying both years. **Nothing in this record covers the order send side.** Asked with
under twelve hours to go, unanswered, and it **gates the re-send of all three stuck
orders**.

**🟢🔑 PR #141 was merged on its fifth day — see #425.** `38ff03b`, **29/12 14:05:18Z**,
by `aureliii`, 32 files, **+885/-79**. It puts requests-sheet rows **10** (#443), **12**
(#440), **15** (#437), **19** (#436) and **20** (#458) onto `DevMain`, plus the Contact
change of #435. **The 28 December reading — the sheet running ahead of the branch — is
discharged.** 🔴 But it is the **fourth consecutive unreviewed merge**: #138, #139, #140
(merged in 86 seconds) and #141, all opened by Anita Aga, all merged by Aurel Mrruku,
**0 reviews, 0 comments and no description on any of them**. 🔴 And **merged is not
deployed** — no run has ever verified that `DevMain` reached a UAT org. **No commit
reached any branch on 30 or 31 December** and no new pull request exists.

**🔴 The client has still not been shown UAT, and nobody set a date — see #469.** Elena
Spini to Aurel Mrruku, Slack DM, **29/12 17:05:20 CET**, three hours after the merge:
_"mi dici solo quando vogliamo far vedere a Fabrizio il tutto in UAT?"_ All six replies in
the next four minutes are about the meeting rather than the date, and it closed with
_"appena torniamo dalle vacanze abbiamo detto"_. The `[PIENISSIMO] - Follow-up Interno`
slot booked that afternoon **did not convene** and produced no invitation, notes, folder
or recording — while the same day's LIFE365 and VISION calls each produced all three.
⚠ Attribution to Fabrizio Paganelli is **inferred, not stated**.

**🟢🔑 Production has been silent for eight consecutive days.** Zero Salesforce exception
notifications of any kind across 24–31 December, confirmed each night by two
differently-shaped queries. **Recorded as absence, not as a fix**: #447, #423 and #459 are
unchanged, and the two user ids #447 needs are now fifteen days owed.

**⚠ Three timesheet screenshots arrived with no text.** Anita Aga to Aurel Mrruku,
31/12 16:18–16:22 CET: Clockify week views for 1–9 December across three project codes,
one of which is Pienissimo's. The work described in the Pienissimo-tagged entry of
9 December matches nothing in this project's vocabulary. **No item was opened and no
conclusion is drawn** — the messages carry no text, and only the two people in that
conversation can say what it is.

The requirements sheet is **unchanged since 28/12 14:30:09Z**, row 16 is still
unexplained on a third asking, `#tproj-pienissimo` is silent a tenth day, the canvas is
133 days stale, and the requirement register is untouched at **v1.6** for a twenty-first
consecutive run.
