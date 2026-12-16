{
  pkgs,
  globals,
  inputs,
  ...
}:
let
  style = {
    cursorName = "Bibata-Modern-Ice";
    cursorSize = 28;
    gtkTheme = "adw-gtk3";
    iconTheme = "Papirus";
  };
in
{
  fonts.packages = with pkgs; [
    corefonts
    google-fonts
    noto-fonts
    nerd-fonts.symbols-only
  ];

  fonts.fontconfig = {
    enable = true;
    antialias = true;
    hinting = {
      enable = true;
      style = "slight";
    };
    subpixel = {
      lcdfilter = "default";
      rgba = "rgb";
    };
    defaultFonts = {
      monospace = [ globals.userFonts.monospace ];
      sansSerif = [ globals.userFonts.sansSerif ];
    };
  };

  environment.sessionVariables = {
    XCURSOR_THEME = style.cursorName;
    XCURSOR_SIZE = toString style.cursorSize;
  };

  home-manager.sharedModules = [
    (
      {
        globals,
        ...
      }:
      {
        imports = [ inputs.walls.homeManagerModules.default ];
        walls.enable = true;
        walls.directory = "${globals.paths.home}/pictures/walls";

        home.packages = with pkgs; [
          gtk3
          adw-gtk3
          papirus-icon-theme
          bibata-cursors
        ];
        dconf.enable = true;

        home.pointerCursor = {
          enable = true;
          name = style.cursorName;
          package = pkgs.bibata-cursors;
          size = style.cursorSize;
          gtk.enable = true;
          x11.enable = true;
        };

        dconf.settings = {
          "org/gnome/desktop/interface" = {
            color-scheme = "prefer-dark";
            font-name = "${globals.userFonts.sansSerif} 11";
            document-font-name = "${globals.userFonts.sansSerif} 11";
            monospace-font-name = "${globals.userFonts.monospace} 11";
            gtk-theme = style.gtkTheme;
            icon-theme = style.iconTheme;
          };
        };

        qt = {
          enable = true;
          platformTheme.name = "gtk3";
        };
      }
    )
  ];
}
