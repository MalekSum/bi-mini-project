let
    Source = Src_Interactions,

    // 1. Remove entirely empty rows
    RemoveEmptyRows = Table.SelectRows(Source, each List.NonNullCount(Record.FieldValues(_)) > 0),

    // 2. "ADD TO CART" -> "add_to_cart"; "date_inconnue" -> null; null campaign -> "Unknown"
    Normalize = Table.TransformColumns(
        RemoveEmptyRows,
        {
            {"event_id", Text.Trim, type text},
            {"client_id", Text.Trim, type text},
            {"product_id", Text.Trim, type text},
            {"event_type", each Text.Replace(Text.Lower(Text.Trim(_)), " ", "_"), type text},
            {"event_time", each try DateTime.FromText(_, [Format = "yyyy-MM-dd'T'HH:mm:ss", Culture = "en-US"]) otherwise null, type nullable datetime},
            {"campaign", each if _ = null then "Unknown" else Text.Trim(_), type text}
        }
    ),

    // 3. Remove EV99999: same content as EV00021 under another id (first one kept)
    RemoveDuplicates = Table.Distinct(
        Table.Buffer(Normalize),
        {"client_id", "event_time", "event_type", "product_id", "campaign"}
    ),

    // 4. Look up the client in Clean_Clients
    LeftJoinClients = Table.NestedJoin(
        RemoveDuplicates, {"client_id"},
        Clean_Clients, {"id_client"},
        "ClientMatch", JoinKind.LeftOuter
    ),

    ExpandMatch = Table.ExpandTableColumn(LeftJoinClients, "ClientMatch", {"id_client"}, {"client_trouve"}),

    // 5. Reason why an event cannot be used (null = valid)
    AddMotif = Table.AddColumn(
        ExpandMatch,
        "motif",
        each if [event_time] = null then "Date inconnue"
            else if [client_trouve] = null then "Client absent de Clean_Clients"
            else null,
        type nullable text
    ),

    RemoveMatch = Table.RemoveColumns(AddMotif, {"client_trouve"})
in
    RemoveMatch
