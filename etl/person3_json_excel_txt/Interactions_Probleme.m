let
    Source = Prep_Interactions,
    ProblemRows = Table.SelectRows(Source, each [motif] <> null)
in
    ProblemRows
