# Person 4 - Data model (Part 3)

Start designing on paper now; build once cleaned queries arrive.

- [✅] Dim_Date (Jan-Mar 2026, with Month, Quarter, Year, YearMonth), Dim_Produit, Dim_Magasin, Dim_Client
- [✅] Fact_Ventes (grain: one order line) and Fact_Objectifs (grain: store x month)
- [✅] Relationships one-to-many, single direction; Fact_Objectifs linked to Dim_Date by month key; NO link between facts
- [✅] Checks 3.1: unique order ids, key consistency, cancelled excluded, discount > 100% neutralized
- [✅] Answer 3.2: 2 facts, shared dimensions (Date, Magasin), constellation (galaxy) schema, grain table
- [✅] Deliver model/schema.png, screenshot of Power BI model view, model/dictionary.md (grain, keys, measures)
