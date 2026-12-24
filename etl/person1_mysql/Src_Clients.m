let
    Source = MySQL.Database("localhost", "mini_bi", [ReturnSingleDatabase=true]),
    mini_bi_clients = Source{[Schema="mini_bi",Item="clients"]}[Data]
in
    mini_bi_clients
