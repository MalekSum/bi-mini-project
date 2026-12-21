let
    Source = Src_Commandes,

    // 1. Normalize order status
    NormalizeStatut = Table.TransformColumns(
        Source,
        {
            {"statut", each
                if _ = null then null
                else if Text.Lower(Text.Trim(_)) = "annulee"
                then "Annulée"
                else Text.Trim(_),
                type text
            }
        }
    ),

    // 2. Left Outer Join with Clean_Clients
    LeftJoinClients = Table.NestedJoin(
        NormalizeStatut,
        {"id_client"},
        Clean_Clients,
        {"id_client"},
        "ClientMatch",
        JoinKind.LeftOuter
    ),

    // 3. Keep only orders with matching clients
    ValidOrders = Table.SelectRows(
        LeftJoinClients,
        each not Table.IsEmpty([ClientMatch])
    ),

    // 4. Remove temporary nested table
    RemoveClientMatch = Table.RemoveColumns(
        ValidOrders,
        {"ClientMatch"}
    ),

    // 5. Add date-period indicator
    AddHorsPeriode = Table.AddColumn(
        RemoveClientMatch,
        "Hors_Periode",
        each Date.From([date_commande]) < #date(2026, 1, 1)
          or Date.From([date_commande]) > #date(2026, 3, 31),
        type logical
    )

in
    AddHorsPeriode