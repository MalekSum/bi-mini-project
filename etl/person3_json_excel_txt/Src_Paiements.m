let
    Source = Json.Document(File.Contents(RawFolder & "Paiements.json"), 65001),
    ToTable = Table.FromRecords(
        Source,
        type table [
            id_paiement = text, id_commande = text, date_paiement = text,
            montant = number, mode = text, statut = text
        ]
    )
in
    ToTable
