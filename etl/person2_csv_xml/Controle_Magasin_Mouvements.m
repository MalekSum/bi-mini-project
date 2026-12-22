let
  Source = Table.NestedJoin(Fournisseur, {"Attribute:id"}, Livraisons, {"Attribute:id_fournisseur"}, "Livraisons", JoinKind.LeftAnti)
in
  Source
