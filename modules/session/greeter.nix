{
  config,
  lib,
  pkgs,
  ...
}:
let
  greeterConfig = pkgs.writeText "sddm-greeter.lua" ''
    hl.monitor({
        output = "DP-3",
        mode = "3440x1440@160",
        position = "0x0",
        scale = 1,
    })

    hl.config({
        input = {
            kb_layout = "gb",
        },
        misc = {
            disable_hyprland_logo = true,
            disable_splash_rendering = true,
            force_default_wallpaper = 0,
        },
        animations = {
            enabled = false,
        },
        ecosystem = {
            no_update_news = true,
        },
    })
  '';
in
lib.module config "greeter" false {
  config = {
    security.pam.services.sddm.enableGnomeKeyring = true;

    services.displayManager.sddm = {
      enable = true;
      wayland.enable = true;
      theme = "${pkgs.callPackage ../../pkgs/orbital.nix { }}/share/sddm/themes/orbital";
      extraPackages = with pkgs.kdePackages; [
        qt5compat
        qtmultimedia
      ];
      settings = {
        Wayland.CompositorCommand = "${lib.getExe' config.programs.hyprland.package "start-hyprland"} -- --config ${greeterConfig}";
        General.GreeterEnvironment = "PATH=/run/current-system/sw/bin,XCURSOR_PATH=${pkgs.bibata-cursors}/share/icons";
        Theme = {
          CursorTheme = "Bibata-Modern-Ice";
          CursorSize = 28;
        };
      };
    };
  };
}
