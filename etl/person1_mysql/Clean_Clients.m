let
    Source = Src_Clients,

    // 1. Trim all text columns
    TrimmedText = Table.TransformColumns(
        Source,
        List.Transform(
            Table.ColumnsOfType(Source, {type text}),
            (columnName) => {
                columnName,
                (value) => if value = null then null else Text.Trim(value),
                type text
            }
        )
    ),

    // 2. Clean and standardize city names
    ProperCaseVille = Table.TransformColumns(
        TrimmedText,
        {
            {"ville",
                each if _ = null then null
                else Text.Proper(
                    Text.Lower(
                        Text.Trim(
                            Text.Clean(
                                Text.Replace(_, Character.FromNumber(160), " ")
                            )
                        )
                    )
                ),
                type text
            }
        }
    ),

    // 3. Normalize sexe
    NormalizeSexe = Table.TransformColumns(
        ProperCaseVille,
        {
            {"sexe", each if _ = null then null else if Text.Lower(_) = "femme" then "F" else _, type text}
        }
    ),

    // 4. Replace null emails
    ReplaceNullEmail = Table.ReplaceValue(
        NormalizeSexe,
        null,
        "Inconnu",
        Replacer.ReplaceValue,
        {"email"}
    ),

    // 5. Remove duplicate clients
    RemoveDuplicates = Table.Distinct(
        ReplaceNullEmail,
        {"id_client"}
    )

in
    RemoveDuplicates