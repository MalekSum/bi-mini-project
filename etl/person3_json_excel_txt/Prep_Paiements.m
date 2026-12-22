let
    Source = Src_Paiements,

    // 1. Remove entirely empty rows
    RemoveEmptyRows = Table.SelectRows(Source, each List.NonNullCount(Record.FieldValues(_)) > 0),

    // 2. Trim text, normalize status ("success " -> "SUCCESS"), parse dates
    Normalize = Table.TransformColumns(
        RemoveEmptyRows,
        {
            {"id_paiement", Text.Trim, type text},
            {"id_commande", Text.Trim, type text},
            {"mode", Text.Trim, type text},
            {"statut", each Text.Upper(Text.Trim(_)), type text},
            {"date_paiement", each Date.FromText(_, [Format = "yyyy-MM-dd", Culture = "en-US"]), type date}
        }
    ),

    // 3. Remove PAY_DUP: same content as PAY0011 under another id (first one kept)
    RemoveDuplicates = Table.Distinct(
        Table.Buffer(Normalize),
        {"id_commande", "date_paiement", "montant", "mode", "statut"}
    ),

    // 4. Look up the order in Clean_Commandes
    LeftJoinCommandes = Table.NestedJoin(
        RemoveDuplicates, {"id_commande"},
        Clean_Commandes, {"id_commande"},
        "CommandeMatch", JoinKind.LeftOuter
    ),

    ExpandMatch = Table.ExpandTableColumn(LeftJoinCommandes, "CommandeMatch", {"id_commande"}, {"commande_trouvee"}),

    // 5. Reason why a payment cannot be used (null = valid)
    AddMotif = Table.AddColumn(
        ExpandMatch,
        "motif",
        each if [montant] <= 0 then "Montant négatif"
            else if [id_paiement] = "PAY_EXTRA" then "Montant aberrant (999999) sur commande annulée"
            else if [commande_trouvee] = null then "Commande absente de Clean_Commandes"
            else null,
        type nullable text
    ),

    RemoveMatch = Table.RemoveColumns(AddMotif, {"commande_trouvee"})
in
    RemoveMatch
