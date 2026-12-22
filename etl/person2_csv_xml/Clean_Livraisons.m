let
    Source = Xml.Tables(
        File.Contents("C:\Users\pc\Downloads\Livraisons.xml")
    ),
  Navigation = Source{0}[Table],
  #"Changed column type" = Table.TransformColumnTypes(Navigation, {{"produit", type text}, {"quantite", Int64.Type}, {"delai_jours", Int64.Type}, {"Attribute:id", type text}, {"Attribute:id_fournisseur", type text}, {"Attribute:date", type date}}, "en-US"),
  #"Added custom" = Table.AddColumn(#"Changed column type", "controle_quantite", each if Number.From([quantite]) < 0
then "Quantité négative"
else "Quantité valide"),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Added custom", {{"Attribute:date", type date}}, "fr-FR")
in
    #"Changed column type 1"
