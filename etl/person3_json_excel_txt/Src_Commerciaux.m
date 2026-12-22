let
    Source = Excel.Workbook(File.Contents(RawFolder & "Objectifs_Commerciaux.xlsx"), true, true),
    Sheet = Source{[Item = "Commerciaux", Kind = "Sheet"]}[Data],
    Typed = Table.TransformColumnTypes(Sheet, {{"id_commercial", type text}, {"nom_commercial", type text}, {"id_magasin", type text}})
in
    Typed
