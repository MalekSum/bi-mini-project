# BI Mini-Project - M2 IA (UMBB) - Team of 6

Power BI solution for a retail company with 8 stores (Algeria). 6 source formats (MySQL, CSV, JSON, Excel, XML, TXT) with deliberate data-quality problems. We clean, model (constellation schema), measure (DAX), analyse (OLAP) and interpret.

Module: Business Intelligence - Dr. SENOUSSI N-H - Master 2 IA - 2026-2027
Brief: `docs/Enonce_MiniProjet_BI.pdf` - Answer template: `report/Reponse_Etudiants_TEMPLATE.docx`

## 1. Quick start (everyone)
1. Download the repo as a ZIP (GitHub: Code > Download ZIP) or `git clone`. Unzip it.
2. Install: Power BI Desktop (Windows), MySQL Server + Workbench.
3. Open MySQL Workbench, run `data/raw/Base_MySQL.sql` (creates database `mini_bi`; the brief says `mini_bi_v1`, use whichever name you actually have and tell the team).
4. In Power BI: Get Data > MySQL, then Text/CSV, JSON, Excel, XML, and Text for the log file. All files are in `data/raw/`.
5. Read your task file in `docs/tasks/` (person1.md ... person6.md).
6. Work on your own copy of the .pbix. Do NOT edit files in `data/raw/`.

## 2. Who does what
| # | Name | Role | Task file |
|---|------|------|-----------|
| 1 | HAMMACHE Abdelmalek | Lead data engineer: MySQL import, clean Clients/Commandes/Details, owns master .pbix | docs/tasks/person1.md |
| 2 | TAKHEROUBT Manel | Clean CSV + XML: Produits, Magasins, Mouvements_Stock, Fournisseurs, Livraisons | docs/tasks/person2.md |
| 3 | MERDAS Manel | Clean JSON + Excel + TXT: Paiements, Interactions_Web, Objectifs, Logs; section 2.3 | docs/tasks/person3.md |
| 4 | KHELFA Ahmed Toufik Rayane | Data model: dimensions, 2 fact tables, relationships, checks, dictionary (Part 3) | docs/tasks/person4.md |
| 5 | FERGUENE Sid Ahmed | DAX measures M1-M6 + KPI cards, charts, slicers (Parts 4-5) | docs/tasks/person5.md |
| 6 | BENSOULA Abdelbahi | OLAP, interpretation, final PDF report, audit table, ETL log, AI declaration (Parts 6-8) | docs/tasks/person6.md |


## 3. How we share work (important)
Power BI .pbix files cannot be merged. So:
- Each cleaner (1, 2, 3) works in their own .pbix and exports each query as **M code** (Power Query > Advanced Editor > copy) into `etl/<your folder>/<QueryName>.m`.
- Person 1 pastes everyone's M code into the **master** `pbix/BI_Master.pbix`. Only Person 1 commits the .pbix.
- Person 4 builds the model in the master; Person 5 builds measures and visuals in the master after the model is ready. To avoid overwriting each other, pass the master file in order (1 > 4 > 5 > 6) and say in the group chat who has it.
- Everyone documents anomalies in `docs/audit/anomalies.csv` (one row per anomaly) and transformations in `docs/audit/etl_log.csv`. Use the columns already in those files.
- Commit with a branch `person<N>/<topic>`, open a pull request, merge to `main`. Without Git: send a ZIP of your folder to the group.

Naming in Power Query: `Src_` raw query (disable load), `Clean_` cleaned, `Dim_` / `Fact_` model tables.

## 4. Business rules (graded)
- Cancelled orders (`Annulée`, `annulee`) are excluded from revenue, quantity, basket.
- Discount > 100% is invalid: do not apply it (Excel sheet `Remises`: Accessoires = 1.2).
- Negative or unreadable quantities are fixed or excluded before measures.
- Valid orders: DISTINCTCOUNT of order id (an order with several lines counts once).
- Average basket = revenue / number of valid orders, not / lines.
- Target achievement = net revenue / target, same month and same store, shown as %.
- The two fact tables are never related to each other, only via shared dimensions.

## 5. Anomalies already spotted (verify and complete)
**MySQL**: client `C0020` duplicated; client `C0005` email NULL; gender `femme`; city ` ALGER ` (spaces/case); order `CMD0020` has client `C9999` (missing); status `annulee` vs `Annulée`; order `CMD0030` dated 2026-04-15 (outside Jan-Mar); line `L00006` qty -2; line `L00013` price 0; lines `L00006`, `L00013`, `L00026` amount != qty x price; line `L00019` product `P999`; line `L99999` duplicates `L00031` (order CMD0015).
**Produits.csv**: many products with purchase price > sale price (negative margin).
**Mouvements_Stock.csv**: `STK0026` duplicated; date `31/02/2026`; type `sortie ` (space, lower case); negative quantity (`STK0003`); product `P999` (`STK0009`).
**Paiements.json**: `PAY_DUP` (copy of PAY0011); `PAY_EXTRA` amount 999999 on CMD0001 (cancelled); `PAY0006` amount -1500; `PAY0008` order `CMD9999` missing; `PAY0010` status `success ` ; several payment dates in April 2026 or Dec 2025; payment amounts rarely equal order totals; successful payments on cancelled orders.
**Interactions_Web.json**: event type `ADD TO CART`; time `date_inconnue`; client `C9999`; many null campaigns.
**Objectifs_Commerciaux.xlsx**: duplicate row (2026-01, M01); store `M-04`; null target (2026-01, M03); store M06 missing in January; `Remises` Accessoires = 1.2; `Commerciaux`: store `M99`, `COM02` duplicated.
**Livraisons.xml**: `LIV002_07` quantity -35; `LIV009_04` product `P999`.
**Logs_Transactions.txt**: duplicate line (CMD0005 REFUND PENDING); status `success ` lower case with space; date `2026-02-31`; order `CMD9999` missing.

## 6. Folder map
- `data/raw/` original sources (read-only)
- `etl/` M code per person (`person4_model/` holds the Dim_ and Fact_ queries)
- `model/` schema diagram + data dictionary
- `dax/` measures M1-M6
- `pbix/` master Power BI file
- `docs/` brief, `audit/` (anomalies, ETL log), `screenshots/`, `tasks/`
- `report/` final report + answer template

## 7. Deliverables checklist
- [x] .pbix with Power Query, model, DAX: `pbix/BI_Master.pbix`
- [x] DW schema + dictionary: `model/schema.png`, `model/dictionary.md`
- [x] PDF report: `report/Rapport_Final.pdf`
- [x] Anomaly audit table + ETL log: `docs/audit/`
- [x] OLAP screenshots + dashboard: `docs/screenshots/`
- [x] AI-tools usage declaration: annex of the report

## 8. Decisions
1. **Valid orders:** only `Payée` orders count (rule given by the professor). `En attente` orders are shown on a separate page, `Annulée` orders are excluded.
2. **Line amount:** recomputed as quantity x unit price for every line.
3. **Negative-margin products:** kept and flagged (`anomalie_marge`), prices not changed.
4. **Database name:** `mini_bi`.
5. **Period:** January to March 2026, the period covered by the targets. CMD0030 (2026-04-15) is excluded.
6. **CMD0020:** its client C9999 does not exist, so the order is isolated in `Commandes_Probleme`.
7. **Missing target (M03, January):** left empty; this store and month is not in the achievement rate.
