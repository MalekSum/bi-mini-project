let
    Source = Xml.Tables(
        File.Contents("C:\Users\pc\Downloads\Fournisseurs.xml")
    ),
  Navigation = Source{0}[Table]
in
    Navigation
