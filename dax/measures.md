# DAX measures (Parts 4 and 5)

Read from the final file `pbix/BI_Master.pbix`. Amounts are in DA.

**Valid order = status "Payée".** The professor confirmed the rule: paid orders count, pending orders are excluded from the indicators but can be analysed separately, cancelled orders are excluded.

## Table 4.2

| N° | Measure | Type | Why |
|---|---|---|---|
| M1 | CA brut | Additive | Sum of line amounts; can be added over every dimension |
| M2 | CA net | Additive | The discount is applied line by line, so net amounts can still be added |
| M3 | Quantité vendue | Additive | Can be added over every dimension |
| M4 | Commandes valides | Semi-additive | Can be added over date, store and client, not over product: an order with two categories is counted in both |
| M5 | Panier moyen | Non-additive | Ratio: recompute at each level |
| M6 | Taux de réalisation | Non-additive | Ratio: recompute at each level |

Proof for M4: the categories give 49 + 38 + 48 = 135 orders, but there are only 82.

### M1 CA brut

```dax
CA brut =
CALCULATE(SUM(Fact_Ventes[montant_ligne]), KEEPFILTERS(Fact_Ventes[statut] = "Payée"))
```

### M2 CA net

```dax
CA net =
CALCULATE(
    SUMX(Fact_Ventes, Fact_Ventes[montant_ligne] * (1 - RELATED(Dim_Produit[taux_applique]))),
    KEEPFILTERS(Fact_Ventes[statut] = "Payée")
)
```

### M3 Quantité vendue

```dax
Quantité vendue =
CALCULATE(SUM(Fact_Ventes[quantite]), KEEPFILTERS(Fact_Ventes[statut] = "Payée"))
```

### M4 Commandes valides

```dax
Commandes valides =
CALCULATE(DISTINCTCOUNT(Fact_Ventes[id_commande]), KEEPFILTERS(Fact_Ventes[statut] = "Payée"))
```

### M5 Panier moyen

```dax
Panier moyen =
DIVIDE([CA net], [Commandes valides])
```

### M6 Taux de réalisation

```dax
Taux de réalisation =
VAR MagasinMois =
    ADDCOLUMNS(
        SUMMARIZE(Fact_Objectifs, Dim_Magasin[id_magasin], Dim_Date[AnneeMois]),
        "@Objectif", CALCULATE(SUM(Fact_Objectifs[objectif_DA])),
        "@CA", CALCULATE([CA net], REMOVEFILTERS(Dim_Produit), REMOVEFILTERS(Dim_Client))
    )
VAR AvecObjectif = FILTER(MagasinMois, [@Objectif] > 0)
RETURN
    DIVIDE(SUMX(AvecObjectif, [@CA]), SUMX(AvecObjectif, [@Objectif]))
```

## Notes on M6

- Sales and target are compared for the same store and the same month, then summed.
- Oran (M03) has no target in January, so its January sales are left out of the rate.
- Targets have no category: the category slicer does not change M6.
- Use M6 by month or longer, never by day.

## Reference values

Recomputed outside Power BI from the loaded tables and from the raw files. They match the dashboard.

| | CA brut | CA net | Quantité | Commandes | Panier moyen | Taux |
|---|--:|--:|--:|--:|--:|--:|
| **Total** | 16 784 861 | 14 760 614 | 490 | 82 | 180 007 | 56.6% |
| Janvier | 7 664 879 | 6 693 505 | 198 | 34 | 196 868 | 87.5% |
| Février | 3 794 563 | 3 343 319 | 131 | 22 | 151 969 | 33.1% |
| Mars | 5 325 418 | 4 723 790 | 161 | 26 | 181 684 | 61.6% |
| Alger Centre | 3 191 878 | 2 827 816 | 75 | 13 | 217 524 | 87.4% |
| Blida | 1 542 698 | 1 308 300 | 50 | 9 | 145 367 | 46.7% |
| Oran | 2 212 410 | 1 947 101 | 65 | 9 | 216 345 | 80.2% |
| Constantine | 3 376 271 | 3 031 707 | 109 | 18 | 168 428 | 76.8% |
| Tizi Ouzou | 1 021 046 | 914 672 | 32 | 7 | 130 667 | 26.7% |
| Setif | 2 150 083 | 1 913 716 | 55 | 10 | 191 372 | 60.4% |
| Bejaia | 2 526 041 | 2 166 915 | 69 | 10 | 216 691 | 57.0% |
| Annaba | 764 434 | 650 388 | 35 | 6 | 108 398 | 23.9% |
| Accessoires | 5 243 770 | 5 243 770 | 168 | 49 | 107 016 | - |
| Bureautique | 5 679 419 | 4 827 506 | 150 | 38 | 127 040 | - |
| Informatique | 5 861 672 | 4 689 338 | 172 | 48 | 97 695 | - |

## Manual check: Alger Centre, January

| Order | Line | Category | Quantity | Unit price | Gross | Discount | Net |
|---|---|---|--:|--:|--:|--:|--:|
| CMD0075 | L00141 | Bureautique | 2 | 15 236.52 | 30 473.04 | 15% | 25 902.08 |
| CMD0075 | L00142 | Bureautique | 2 | 75 771.63 | 151 543.26 | 15% | 128 811.77 |
| CMD0159 | L00312 | Accessoires | 1 | 59 093.25 | 59 093.25 | 0% | 59 093.25 |
| CMD0159 | L00313 | Informatique | 5 | 25 401.63 | 127 008.15 | 20% | 101 606.52 |

CA net = 315 413.62; panier moyen = 315 413.62 / 2 = 157 706.81; taux = 315 413.62 / 640 859.48 = 49.2%.

## Complementary analysis (not official indicators)

### CA net en attente

```dax
CA net en attente =
CALCULATE(
    SUMX(Fact_Ventes, Fact_Ventes[montant_ligne] * (1 - RELATED(Dim_Produit[taux_applique]))),
    KEEPFILTERS(Fact_Ventes[statut] = "En attente")
)
```

### Commandes en attente

```dax
Commandes en attente =
CALCULATE(DISTINCTCOUNT(Fact_Ventes[id_commande]), KEEPFILTERS(Fact_Ventes[statut] = "En attente"))
```

### CA net élargi

```dax
CA net élargi =
[CA net] + [CA net en attente]
```

### Commandes élargies

```dax
Commandes élargies =
[Commandes valides] + [Commandes en attente]
```

### Panier moyen élargi

```dax
Panier moyen élargi =
DIVIDE([CA net élargi], [Commandes élargies])
```

### Taux élargi

```dax
Taux élargi =
VAR MagasinMois =
    ADDCOLUMNS(
        SUMMARIZE(Fact_Objectifs, Dim_Magasin[id_magasin], Dim_Date[AnneeMois]),
        "@Objectif", CALCULATE(SUM(Fact_Objectifs[objectif_DA])),
        "@CA", CALCULATE([CA net élargi], REMOVEFILTERS(Dim_Produit), REMOVEFILTERS(Dim_Client))
    )
VAR AvecObjectif = FILTER(MagasinMois, [@Objectif] > 0)
RETURN
    DIVIDE(SUMX(AvecObjectif, [@CA]), SUMX(AvecObjectif, [@Objectif]))
```

### Payées sans paiement réussi

```dax
Payées sans paiement réussi =
CALCULATE(COUNTROWS(Rapprochement_Paiements_Commandes),
    Rapprochement_Paiements_Commandes[statut_commande] = "Payée",
    Rapprochement_Paiements_Commandes[statut] <> "SUCCESS")
```

### En attente avec paiement réussi

```dax
En attente avec paiement réussi =
CALCULATE(COUNTROWS(Rapprochement_Paiements_Commandes),
    Rapprochement_Paiements_Commandes[statut_commande] = "En attente",
    Rapprochement_Paiements_Commandes[statut] = "SUCCESS")
```

### Annulées avec paiement réussi

```dax
Annulées avec paiement réussi =
CALCULATE(COUNTROWS(Rapprochement_Paiements_Commandes),
    Rapprochement_Paiements_Commandes[statut_commande] = "Annulée",
    Rapprochement_Paiements_Commandes[statut] = "SUCCESS")
```

Expected: CA net en attente 19 929 397; commandes en attente 88; CA net élargi 34 690 011; commandes élargies 170; panier moyen élargi 204 059; taux élargi 138.4%; payment inconsistencies 55, 25 and 20.
