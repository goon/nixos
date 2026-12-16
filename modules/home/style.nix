{
  config,
  globals,
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.walls.homeManagerModules.default ];
  walls.enable = true;
  walls.directory = "${globals.paths.home}/pictures/walls";

  gtk = {
    enable = true;

    theme = {
      name = "adw-gtk3";
      package = pkgs.adw-gtk3;
    };
    gtk4.theme = config.gtk.theme;

    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };

    font = {
      name = globals.userFonts.sansSerif;
      size = 11;
    };

    colorScheme = "dark";
  };

  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Ice";
    size = 28;
    package = pkgs.bibata-cursors;
    gtk.enable = true;
    x11.enable = true;
  };

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };
}
