Table.NestedJoin(Clean_Livraisons, {"Attribute:id_fournisseur"}, Clean_Fournisseurs, {"Attribute:id"}, "Match", JoinKind.LeftAnti)
