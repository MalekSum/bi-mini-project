# Person 2 - CSV and XML cleaning

Sources: Produits.csv, Magasins.csv, Mouvements_Stock.csv, Fournisseurs.xml, Livraisons.xml

- [✅ ] Import all 5 (UTF-8; XML via Get Data > XML, expand nested columns)
- [✅ ] Produits: check types, duplicates, negative margin (purchase > sale): decide and document
- [✅ ] Mouvements_Stock: duplicate STK0026; date 31/02/2026; type 'sortie ' (trim/upper); negative qty STK0003; P999 STK0009; check stock_declare_apres
- [ ✅] Livraisons: qty -35 (LIV002_07); P999 (LIV009_04); check dates and delai_jours
- [✅ ] Magasins and Fournisseurs: check blank rows, spaces, duplicates
- [✅ ] Fill table 2.1 and 2.2 rows for these 5 sources
- [✅ ] Save M code in etl/person2_csv_xml/ and log anomalies/steps in docs/audit/
