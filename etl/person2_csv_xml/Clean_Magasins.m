let
  Source = Csv.Document(File.Contents("C:\Users\pc\Downloads\Mouvements_Stock.csv"), [Delimiter = ",", Columns = 7, Encoding = 65001, QuoteStyle = QuoteStyle.None]),
  #"Promoted headers" = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
  #"Replaced errors" = Table.ReplaceErrorValues(#"Promoted headers", {{"date_mouvement", null}}),
  #"Changed column type" = Table.TransformColumnTypes(#"Replaced errors", {{"date_mouvement", type date}}),
  #"Added custom" = Table.AddColumn(#"Changed column type", "anomalie_date", each if [date_mouvement] = null
then "Date invalide"
else "Date valide"),
  #"Replaced errors 1" = Table.ReplaceErrorValues(#"Added custom", {{"anomalie_date", null}}),
  #"Removed columns" = Table.RemoveColumns(#"Replaced errors 1", {"anomalie_date"}),
  #"Added custom 1" = Table.AddColumn(#"Removed columns", "anomalie_date", each if [date_mouvement] = null then "Date invalide"
else "Date valide"),
  #"Replaced errors 2" = Table.ReplaceErrorValues(#"Added custom 1", {{"anomalie_date", null}}),
  #"Renamed columns" = Table.RenameColumns(#"Replaced errors 2", {{"anomalie_date", "statut_date"}}),
  #"Added custom 2" = Table.AddColumn(#"Renamed columns", "controle_quantite", each if [quantite] < 0 then "Quantité négative"
else "Quantité valide"),
  #"Changed column type 1" = Table.TransformColumnTypes(#"Added custom 2", {{"id_mouvement", type text}, {"id_produit", type text}, {"id_magasin", type text}, {"type_mouvement", type text}, {"quantite", Int64.Type}, {"stock_declare_apres", Int64.Type}}, "en-US"),
  #"Removed columns 1" = Table.RemoveColumns(#"Changed column type 1", {"controle_quantite"}),
  #"Added custom 3" = Table.AddColumn(#"Removed columns 1", "controle_quantite", each if Number.From([quantite]) < 0
then "Quantité négative"
else "Quantité valide"),
  #"Trimmed text" = Table.TransformColumns(#"Added custom 3", {{"type_mouvement", each Text.Trim(_), type nullable text}}),
  #"Uppercased text" = Table.TransformColumns(#"Trimmed text", {{"type_mouvement", each Text.Upper(_), type nullable text}})
in
  #"Uppercased text"
