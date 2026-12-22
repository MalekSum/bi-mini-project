let
    // No header in the file, fields are separated by "|"
    Source = Lines.FromBinary(File.Contents(RawFolder & "Logs_Transactions.txt"), null, null, 65001),
    ToTable = Table.FromList(
        Source,
        Splitter.SplitTextByDelimiter("|"),
        type table [date_heure = text, id_commande = text, operation = text, statut = text]
    )
in
    ToTable
