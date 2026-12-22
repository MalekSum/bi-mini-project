let
    Source = Prep_Paiements,
    ProblemRows = Table.SelectRows(Source, each [motif] <> null)
in
    ProblemRows
