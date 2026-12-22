// Section 2.3: each valid payment next to its order (status, recomputed total, gap)
let
    Source = Clean_Paiements,

    // 1. Order status
    JoinCommandes = Table.NestedJoin(
        Source, {"id_commande"},
        Clean_Commandes, {"id_commande"},
        "Commande", JoinKind.LeftOuter
    ),
    AddStatut = Table.ExpandTableColumn(JoinCommandes, "Commande", {"statut"}, {"statut_commande"}),

    // 2. Order total from the cleaned lines
    Totaux = Table.Group(
        Clean_Details,
        {"id_commande"},
        {{"montant_commande", each List.Sum([montant_ligne]), type number}}
    ),
    JoinTotaux = Table.NestedJoin(
        AddStatut, {"id_commande"},
        Totaux, {"id_commande"},
        "Total", JoinKind.LeftOuter
    ),
    AddTotal = Table.ExpandTableColumn(JoinTotaux, "Total", {"montant_commande"}),

    // 3. Gap between payment and order total
    AddEcart = Table.AddColumn(AddTotal, "ecart", each [montant] - [montant_commande], type number),

    // 4. Successful payment on a cancelled order
    AddAlerte = Table.AddColumn(
        AddEcart,
        "succes_sur_annulee",
        each [statut] = "SUCCESS" and [statut_commande] = "Annulée",
        type logical
    )
in
    AddAlerte
