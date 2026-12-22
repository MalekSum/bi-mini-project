let
    Source = Src_Commerciaux,

    // 1. Remove entirely empty rows
    RemoveEmptyRows = Table.SelectRows(Source, each List.NonNullCount(Record.FieldValues(_)) > 0),

    // 2. COM04: store M99 does not exist -> M04 (COM01..COM08 follow M01..M08)
    CorrectMagasin = Table.TransformColumns(
        RemoveEmptyRows,
        {
            {"id_commercial", Text.Trim, type text},
            {"nom_commercial", Text.Trim, type text},
            {"id_magasin", each if Text.Trim(_) = "M99" then "M04" else Text.Trim(_), type text}
        }
    ),

    // 3. Remove the repeated COM02 row
    RemoveDuplicates = Table.Distinct(CorrectMagasin, {"id_commercial"})
in
    RemoveDuplicates
