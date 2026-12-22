let
  Source = Table.NestedJoin(Livraisons, {"Attribute:id_fournisseur"}, Fournisseur, {"Attribute:id"}, "Fournisseur", JoinKind.LeftAnti)
in
  Source
