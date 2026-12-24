# Data dictionary

Constellation (galaxy) schema: 2 fact tables and 4 dimensions. Diagram: `schema.png`.

| Table | Kind | Grain | Rows |
|---|---|---|--:|
| Fact_Ventes | Fact | One order line | 498 |
| Fact_Objectifs | Fact | One store and one month | 24 |
| Dim_Date | Dimension, shared | One day | 90 |
| Dim_Magasin | Dimension, shared | One store | 8 |
| Dim_Produit | Dimension | One product | 60 |
| Dim_Client | Dimension | One client | 100 |

## Relationships

All are many-to-one, single direction. The two fact tables are not linked to each other.

| From (many) | To (one) |
|---|---|
| Fact_Ventes[date_commande] | Dim_Date[Date] |
| Fact_Ventes[id_magasin] | Dim_Magasin[id_magasin] |
| Fact_Ventes[id_produit] | Dim_Produit[id_produit] |
| Fact_Ventes[id_client] | Dim_Client[id_client] |
| Fact_Objectifs[date_mois] | Dim_Date[Date] |
| Fact_Objectifs[id_magasin] | Dim_Magasin[id_magasin] |

## Fact_Ventes

| Column | Type | Role | Description |
|---|---|---|---|
| id_ligne | Text | Line id | Unique id of the order line |
| id_commande | Text | Degenerate key | Order number, used to count orders |
| id_produit | Text | Foreign key | Dim_Produit |
| id_client | Text | Foreign key | Dim_Client |
| id_magasin | Text | Foreign key | Dim_Magasin |
| date_commande | Date | Foreign key | Dim_Date |
| statut | Text | Attribute | Payée, En attente or Annulée. The official measures keep Payée only |
| quantite | Whole number | Measure | Quantity sold |
| prix_unitaire | Decimal | Attribute | Unit price in DA |
| montant_ligne | Decimal | Measure | quantite x prix_unitaire, before discount |

## Fact_Objectifs

| Column | Type | Role | Description |
|---|---|---|---|
| date_mois | Date | Foreign key | First day of the month, linked to Dim_Date |
| id_magasin | Text | Foreign key | Dim_Magasin |
| objectif_DA | Decimal | Measure | Monthly sales target in DA. Empty for M03 in January 2026 |

## Dim_Date

| Column | Type | Role | Description |
|---|---|---|---|
| Date | Date | Primary key | From 2026-01-01 to 2026-03-31 |
| Annee | Whole number | Attribute | Year |
| Trimestre | Text | Attribute | Quarter (T1) |
| MoisNum | Whole number | Attribute | Month number, sorts Mois |
| Mois | Text | Attribute | Month name |
| AnneeMois | Text | Attribute | Year and month, for example 2026-01 |

Hierarchy: Annee > Trimestre > Mois > Date.

## Dim_Magasin

| Column | Type | Role | Description |
|---|---|---|---|
| id_magasin | Text | Primary key | M01 to M08 |
| nom_magasin | Text | Attribute | Store name |
| region | Text | Attribute | Centre, Est or Ouest |

Hierarchy: region > nom_magasin.

## Dim_Produit

| Column | Type | Role | Description |
|---|---|---|---|
| id_produit | Text | Primary key | P001 to P060 |
| categorie | Text | Attribute | Accessoires, Bureautique or Informatique |
| nom_produit | Text | Attribute | Product name |
| prix_vente_reference | Decimal | Attribute | Reference sale price in DA |
| prix_achat_reference | Decimal | Attribute | Reference purchase price in DA |
| anomalie_marge | Text | Quality flag | Marge négative for 24 products |
| taux_remise | Decimal | Attribute | Discount rate of the category, as in the source |
| remise_valide | True/False | Quality flag | False when the rate is above 100% |
| taux_applique | Decimal | Attribute | Rate used by CA net: 0 when the discount is invalid |

Hierarchy: categorie > nom_produit.

## Dim_Client

| Column | Type | Role | Description |
|---|---|---|---|
| id_client | Text | Primary key | Client id |
| nom_client | Text | Attribute | Client name |
| sexe | Text | Attribute | F or M |
| ville | Text | Attribute | City |

## Measures

| Measure | Type | Source |
|---|---|---|
| CA brut | Additive | Fact_Ventes |
| CA net | Additive | Fact_Ventes, Dim_Produit |
| Quantité vendue | Additive | Fact_Ventes |
| Commandes valides | Semi-additive | Fact_Ventes |
| Panier moyen | Non-additive | CA net / Commandes valides |
| Taux de réalisation | Non-additive | Fact_Ventes, Fact_Objectifs |

Formulas: `dax/measures.md`.
