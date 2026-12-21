let
    Source = Src_Details,

    // 1. Remove entirely empty rows
    RemoveEmptyRows = Table.SelectRows(
        Source,
        each List.AnyTrue(
            List.Transform(
                Record.FieldValues(_),
                (v) => if v = null then false
                       else if Value.Is(v, type text) then Text.Trim(v) <> ""
                       else true
            )
        )
    ),

    // 2. Exclude invalid product P999
    RemoveInvalidProducts = Table.SelectRows(
        RemoveEmptyRows,
        each [id_produit] <> "P999"
    ),

    // 3. Remove duplicate line L99999
    RemoveDuplicateLine = Table.SelectRows(
        RemoveInvalidProducts,
        each [id_ligne] <> "L99999"
    ),

    // 4. Correct quantity only for L00006
    CorrectQuantity = Table.ReplaceValue(
        RemoveDuplicateLine,
        each [quantite],
        each if [id_ligne] = "L00006" then 3 else [quantite],
        Replacer.ReplaceValue,
        {"quantite"}
    ),

    // 5. Correct unit price only for L00013
    CorrectUnitPrice = Table.ReplaceValue(
        CorrectQuantity,
        each [prix_unitaire],
        each if [id_ligne] = "L00013" then 1299.81 else [prix_unitaire],
        Replacer.ReplaceValue,
        {"prix_unitaire"}
    ),

    // 6. Remove old line amount
    RemoveOldAmount = Table.RemoveColumns(
        CorrectUnitPrice,
        {"montant_ligne"}
    ),

    // 7. Recalculate line amount
    RecalculateAmount = Table.AddColumn(
        RemoveOldAmount,
        "montant_ligne",
        each [quantite] * [prix_unitaire],
        type number
    )

in
    RecalculateAmount