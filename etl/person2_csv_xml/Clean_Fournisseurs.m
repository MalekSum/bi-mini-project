let
    Source = Xml.Tables(
        File.Contents(RawFolder & "Fournisseurs.xml")
    ),
  Navigation = Source{0}[Table]
in
    Navigation
