let
    Source = MySQL.Database("localhost", "mini_bi", [ReturnSingleDatabase=true]),
    mini_bi_details_commandes = Source{[Schema="mini_bi",Item="details_commandes"]}[Data]
in
    mini_bi_details_commandes
