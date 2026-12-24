let
    DateMois = Table.AddColumn(Clean_Objectifs, "date_mois", each Date.FromText([mois] & "-01", [Format = "yyyy-MM-dd", Culture = "en-US"]), type date),
    Colonnes = Table.SelectColumns(DateMois, {"date_mois", "id_magasin", "objectif_DA"})
in
    Colonnes
