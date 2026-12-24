let
    Jours = List.Dates(#date(2026, 1, 1), 90, #duration(1, 0, 0, 0)),
    Base = Table.FromList(Jours, Splitter.SplitByNothing(), type table [Date = date]),
    NomsMois = {"Janvier", "Février", "Mars"},
    Annee = Table.AddColumn(Base, "Annee", each Date.Year([Date]), Int64.Type),
    Trimestre = Table.AddColumn(Annee, "Trimestre", each "T" & Text.From(Date.QuarterOfYear([Date])), type text),
    MoisNum = Table.AddColumn(Trimestre, "MoisNum", each Date.Month([Date]), Int64.Type),
    Mois = Table.AddColumn(MoisNum, "Mois", each NomsMois{[MoisNum] - 1}, type text),
    AnneeMois = Table.AddColumn(Mois, "AnneeMois", each Date.ToText([Date], [Format = "yyyy-MM", Culture = "en-US"]), type text)
in
    AnneeMois
