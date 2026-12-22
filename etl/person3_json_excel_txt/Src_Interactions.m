let
    Source = Json.Document(File.Contents(RawFolder & "Interactions_Web.json"), 65001),
    ToTable = Table.FromRecords(
        Source,
        type table [
            event_id = text, client_id = text, event_time = text,
            event_type = text, product_id = text, campaign = nullable text
        ]
    )
in
    ToTable
