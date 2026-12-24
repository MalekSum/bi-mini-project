let
    Jointure = Table.NestedJoin(Clean_Produits, {"categorie"}, Clean_Remises, {"categorie"}, "Remise", JoinKind.LeftOuter),
    Etendue = Table.ExpandTableColumn(Jointure, "Remise", {"taux_remise", "remise_valide", "taux_applique"}),
    Types = Table.TransformColumnTypes(Etendue, {{"taux_remise", type number}, {"remise_valide", type logical}, {"taux_applique", type number}})
in
    Types
