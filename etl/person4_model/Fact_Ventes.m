let
    Jointure = Table.NestedJoin(Clean_Details, {"id_commande"}, Clean_Commandes, {"id_commande"}, "Commande", JoinKind.Inner),
    Etendue = Table.ExpandTableColumn(Jointure, "Commande", {"id_client", "id_magasin", "date_commande", "statut", "Hors_Periode"}),
    DansPeriode = Table.SelectRows(Etendue, each [Hors_Periode] = false),
    Colonnes = Table.SelectColumns(DansPeriode, {"id_ligne", "id_commande", "id_produit", "id_client", "id_magasin", "date_commande", "statut", "quantite", "prix_unitaire", "montant_ligne"}),
    Types = Table.TransformColumnTypes(Colonnes, {{"date_commande", type date}, {"quantite", Int64.Type}, {"prix_unitaire", type number}, {"montant_ligne", type number}})
in
    Types
