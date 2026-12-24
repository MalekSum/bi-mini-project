let
    Controle_Produit_Mouvements = Table.NestedJoin(Clean_Mouvements_Stock, {"id_produit"}, Clean_Produits, {"id_produit"}, "Match", JoinKind.LeftAnti)
in
    Controle_Produit_Mouvements
