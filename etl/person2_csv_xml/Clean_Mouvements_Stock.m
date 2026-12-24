let
    Source = Csv.Document(File.Contents(RawFolder & "Mouvements_Stock.csv"), [Delimiter = ",", Columns = 7, Encoding = 65001]),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Dates = Table.TransformColumns(Headers, {{"date_mouvement", each try Date.FromText(_, [Format = "yyyy-MM-dd", Culture = "en-US"]) otherwise null, type nullable date}, {"type_mouvement", each Text.Upper(Text.Trim(_)), type text}}),
    Types = Table.TransformColumnTypes(Dates, {{"quantite", Int64.Type}, {"stock_declare_apres", Int64.Type}}, "en-US"),
    SansDoublon = Table.Distinct(Types, {"id_mouvement"}),
    StatutDate = Table.AddColumn(SansDoublon, "statut_date", each if [date_mouvement] = null then "Date invalide" else "Date valide", type text),
    Controle = Table.AddColumn(StatutDate, "controle_quantite", each if [quantite] < 0 then "Quantité négative" else "Quantité valide", type text)
in
    Controle
