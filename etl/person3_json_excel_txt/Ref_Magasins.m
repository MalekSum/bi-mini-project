// Store list, only used to check store ids in Objectifs_Magasins_Probleme
let
    Source = Csv.Document(File.Contents(RawFolder & "Magasins.csv"), [Delimiter = ",", Encoding = 65001]),
    Headers = Table.PromoteHeaders(Source)
in
    Headers
