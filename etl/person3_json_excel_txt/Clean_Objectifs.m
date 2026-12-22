let
    Source = Src_Objectifs,

    // 1. Remove entirely empty rows
    RemoveEmptyRows = Table.SelectRows(Source, each List.NonNullCount(Record.FieldValues(_)) > 0),

    // 2. "M-04" -> "M06": M04 already has its January target, M06 has none,
    //    and the row sits between M05 and M07
    CorrectMagasin = Table.TransformColumns(
        RemoveEmptyRows,
        {
            {"mois", Text.Trim, type text},
            {"id_magasin", each if Text.Trim(_) = "M-04" then "M06" else Text.Trim(_), type text}
        }
    ),

    // 3. Remove the repeated row (2026-01, M01). The null target (2026-01, M03) stays null.
    RemoveDuplicates = Table.Distinct(CorrectMagasin)
in
    RemoveDuplicates
