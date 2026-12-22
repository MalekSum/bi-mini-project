let
  Source = Table.NestedJoin(Mouvements_Stock, {"id_produit"}, Produits, {"id_produit"}, "Produits", JoinKind.LeftAnti),
  #"Changed column type" = Table.TransformColumnTypes(Source, {{"id_mouvement", type text}, {"id_produit", type text}, {"id_magasin", type text}, {"type_mouvement", type text}, {"quantite", Int64.Type}, {"stock_declare_apres", Int64.Type}}, "en-US")
in
  #"Changed column type"
