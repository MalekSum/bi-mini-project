let
  Source = Table.NestedJoin(Mouvements_Stock, {"id_magasin"}, Magasins, {"id_magasin"}, "Magasins", JoinKind.LeftAnti)
in
  Source
