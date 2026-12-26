{ pkgs, ... }:

{
  # Active la génération des configurations GTK.
  gtk.enable = true;

  # Configuration du curseur XCursor.
  home.pointerCursor = {
    enable = true;

    package = pkgs.bibata-cursors;
    name = "Bibata-Modern-Ice";
    size = 24;

    # Application aux environnements GTK.
    gtk.enable = true;

    # Compatibilité avec les applications utilisant ~/.icons.
    dotIcons.enable = true;

    # On utilise XCursor, pas le format Hyprcursor.
    hyprcursor.enable = false;
  };
}