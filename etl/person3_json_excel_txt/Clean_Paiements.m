let
    Source = Prep_Paiements,
    ValidRows = Table.SelectRows(Source, each [motif] = null),
    RemoveMotif = Table.RemoveColumns(ValidRows, {"motif"}),

    // Same period flag as Clean_Commandes: row kept, only flagged
    AddHorsPeriode = Table.AddColumn(
        RemoveMotif,
        "Hors_Periode",
        each [date_paiement] < #date(2026, 1, 1) or [date_paiement] > #date(2026, 3, 31),
        type logical
    )
in
    AddHorsPeriode
