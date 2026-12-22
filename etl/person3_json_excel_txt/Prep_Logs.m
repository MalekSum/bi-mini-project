let
    Source = Src_Logs,

    // 1. Remove entirely empty rows
    RemoveEmptyRows = Table.SelectRows(
        Source,
        each List.AnyTrue(List.Transform(Record.FieldValues(_), (v) => v <> null and Text.Trim(v) <> ""))
    ),

    // 2. Trim every field, upper-case status ("success " -> "SUCCESS"), invalid date (2026-02-31) -> null
    Normalize = Table.TransformColumns(
        RemoveEmptyRows,
        {
            {"date_heure", each try DateTime.FromText(Text.Trim(_), [Format = "yyyy-MM-dd HH:mm:ss", Culture = "en-US"]) otherwise null, type nullable datetime},
            {"id_commande", Text.Trim, type text},
            {"operation", each Text.Upper(Text.Trim(_)), type text},
            {"statut", each Text.Upper(Text.Trim(_)), type text}
        }
    ),

    // 3. Remove the repeated line (CMD0005 REFUND PENDING)
    RemoveDuplicates = Table.Distinct(Normalize),

    // 4. Look up the order in Clean_Commandes
    LeftJoinCommandes = Table.NestedJoin(
        RemoveDuplicates, {"id_commande"},
        Clean_Commandes, {"id_commande"},
        "CommandeMatch", JoinKind.LeftOuter
    ),

    ExpandMatch = Table.ExpandTableColumn(LeftJoinCommandes, "CommandeMatch", {"id_commande"}, {"commande_trouvee"}),

    // 5. Reason why a log line cannot be used (null = valid)
    AddMotif = Table.AddColumn(
        ExpandMatch,
        "motif",
        each if [date_heure] = null then "Date invalide (2026-02-31)"
            else if [commande_trouvee] = null then "Commande absente de Clean_Commandes"
            else null,
        type nullable text
    ),

    RemoveMatch = Table.RemoveColumns(AddMotif, {"commande_trouvee"})
in
    RemoveMatch
