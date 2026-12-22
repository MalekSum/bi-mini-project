let
    Source = Prep_Logs,
    ProblemRows = Table.SelectRows(Source, each [motif] <> null)
in
    ProblemRows
