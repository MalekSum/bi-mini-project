let
    Source = Prep_Interactions,
    ValidRows = Table.SelectRows(Source, each [motif] = null),
    RemoveMotif = Table.RemoveColumns(ValidRows, {"motif"})
in
    RemoveMotif
