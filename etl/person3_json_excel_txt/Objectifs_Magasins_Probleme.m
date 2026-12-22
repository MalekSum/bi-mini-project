// Section 2.3: store ids used in the Excel file that do not exist in Magasins.csv (before correction)
let
    Refs = Table.Combine({
        Table.AddColumn(Table.SelectColumns(Src_Objectifs, {"id_magasin"}), "feuille", each "Objectifs_Mensuels", type text),
        Table.AddColumn(Table.SelectColumns(Src_Commerciaux, {"id_magasin"}), "feuille", each "Commerciaux", type text)
    }),
    Unmatched = Table.NestedJoin(Refs, {"id_magasin"}, Ref_Magasins, {"id_magasin"}, "Match", JoinKind.LeftAnti),
    RemoveMatch = Table.RemoveColumns(Unmatched, {"Match"})
in
    RemoveMatch
