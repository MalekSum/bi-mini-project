let
    Source = Src_Remises,

    // 1. Remove entirely empty rows
    RemoveEmptyRows = Table.SelectRows(Source, each List.NonNullCount(Record.FieldValues(_)) > 0),

    // 2. A discount above 100% is invalid (Accessoires = 1.2)
    AddValide = Table.AddColumn(
        RemoveEmptyRows,
        "remise_valide",
        each [taux_remise] >= 0 and [taux_remise] <= 1,
        type logical
    ),

    // 3. Rate to use in the net revenue measure: 0 when the discount is invalid
    AddTauxApplique = Table.AddColumn(
        AddValide,
        "taux_applique",
        each if [remise_valide] then [taux_remise] else 0,
        type number
    )
in
    AddTauxApplique
