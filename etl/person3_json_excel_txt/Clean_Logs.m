let
    Source = Prep_Logs,
    ValidRows = Table.SelectRows(Source, each [motif] = null),
    RemoveMotif = Table.RemoveColumns(ValidRows, {"motif"})
in
    RemoveMotif
