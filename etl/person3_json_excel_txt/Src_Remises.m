let
    Source = Excel.Workbook(File.Contents(RawFolder & "Objectifs_Commerciaux.xlsx"), true, true),
    Sheet = Source{[Item = "Remises", Kind = "Sheet"]}[Data],
    Typed = Table.TransformColumnTypes(Sheet, {{"categorie", type text}, {"taux_remise", type number}})
in
    Typed
