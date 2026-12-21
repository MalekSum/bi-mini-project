let
    Source = Src_Details,

    RemoveEmptyRows = Table.SelectRows(
        Source,
        each not List.IsEmpty(
            List.RemoveMatchingItems(
                Record.FieldValues(_),
                {"", null}
            )
        )
    ),

    InvalidProducts = Table.SelectRows(
        RemoveEmptyRows,
        each [id_produit] = "P999"
    )

in
    InvalidProducts