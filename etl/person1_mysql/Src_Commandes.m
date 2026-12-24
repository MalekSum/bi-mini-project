let
    Source = MySQL.Database("localhost", "mini_bi", [ReturnSingleDatabase=true]),
    mini_bi_commandes = Source{[Schema="mini_bi",Item="commandes"]}[Data]
in
    mini_bi_commandes
