let
  Source = Csv.Document(File.Contents(RawFolder & "Produits.csv"), [Delimiter = ",", Columns = 5, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Changed column type" = Table.TransformColumnTypes(#"Promoted headers", {{"id_produit", type text}, {"categorie", type text}, {"nom_produit", type text}, {"prix_vente_reference", type number}, {"prix_achat_reference", type number}}, "en-US"),
  #"Trimmed text" = Table.TransformColumns(#"Changed column type", {{"id_produit", each Text.Trim(Text.From(_)), type nullable text}, {"categorie", each Text.Trim(Text.From(_)), type nullable text}, {"nom_produit", each Text.Trim(Text.From(_)), type nullable text}, {"prix_vente_reference", each Text.Trim(Text.From(_)), type nullable text}, {"prix_achat_reference", each Text.Trim(Text.From(_)), type nullable text}}),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Trimmed text", {{"id_produit", type text}, {"prix_vente_reference", type number}, {"prix_achat_reference", type number}}),
  #"Changed column type with locale" = Table.TransformColumnTypes(#"Changed column type 1", {{"prix_vente_reference", type number}, {"prix_achat_reference", type number}}, "fr-FR"),
  #"Added custom" = Table.AddColumn(#"Changed column type with locale", "anomalie_marge", each if [prix_vente_reference] < [prix_achat_reference]
then "Marge négative"
else "Marge positive ou nulle"),
    #"Changed Type" = Table.TransformColumnTypes(#"Added custom",{{"anomalie_marge", type text}})
in
    #"Changed Type"
