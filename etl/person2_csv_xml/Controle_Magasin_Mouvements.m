Table.NestedJoin(Clean_Mouvements_Stock, {"id_magasin"}, Clean_Magasins, {"id_magasin"}, "Match", JoinKind.LeftAnti)
