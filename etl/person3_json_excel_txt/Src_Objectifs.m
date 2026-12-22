let
    Source = Excel.Workbook(File.Contents(RawFolder & "Objectifs_Commerciaux.xlsx"), true, true),
    Sheet = Source{[Item = "Objectifs_Mensuels", Kind = "Sheet"]}[Data],
    Typed = Table.TransformColumnTypes(Sheet, {{"mois", type text}, {"id_magasin", type text}, {"objectif_DA", type number}})
in
    Typed
