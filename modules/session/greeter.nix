{
  config,
  lib,
  ...
}:
lib.module config "greeter" false {
  config = {
    security.pam.services.ly.enableGnomeKeyring = true;
    services.displayManager.ly = {
      enable = true;
      settings = {
        animate = true;
        animation = "colormix";
        bg = 0;
        fg = 7;
      };
    };
  };
}
