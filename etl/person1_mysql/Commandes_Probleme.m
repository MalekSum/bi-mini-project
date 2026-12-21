let
    Source = Src_Commandes,

    NormalizeStatut = Table.TransformColumns(
        Source,
        {
            {"statut", each if _ = null then null else if Text.Lower(Text.Trim(_)) = "annulee" then "Annulée" else Text.Trim(_), type text}
        }
    ),

    UnmatchedOrders = Table.NestedJoin(
        NormalizeStatut,
        {"id_client"},
        Clean_Clients,
        {"id_client"},
        "ClientMatch",
        JoinKind.LeftAnti
    )

in
    UnmatchedOrders