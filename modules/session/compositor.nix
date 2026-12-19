{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [ ./wayland.nix ];

  options.compositor = lib.mkOption {
    type = lib.types.enum [
      "hyprland"
      "umbriel"
    ];
    default = "hyprland";
    description = "Window compositor for this host";
  };

  config = lib.mkMerge [
    (lib.mkIf (config.compositor == "hyprland") {
      programs.hyprland.enable = true;

      xdg.portal.extraPortals = lib.mkForce [
        pkgs.xdg-desktop-portal-hyprland
        pkgs.xdg-desktop-portal-gtk
      ];

      xdg.portal.config.common.default = [
        "hyprland"
        "gnome-keyring"
      ];
    })

    (lib.mkIf (config.compositor == "umbriel") {
      programs.umbriel.enable = true;
    })
  ];
}
