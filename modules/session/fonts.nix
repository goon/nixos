{
  pkgs,
  globals,
  ...
}:
{
  nixos = {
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
  };
}
