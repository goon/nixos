{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [ ./wayland.nix ];

  options.compositor = lib.mkOption {
    type = lib.types.enum [ "hyprland" ];
    default = "hyprland";
    description = "Window compositor for this host";
  };

  config = lib.mkIf (config.compositor == "hyprland") {
    programs.hyprland.enable = true;

    xdg.portal.extraPortals = lib.mkForce [ pkgs.xdg-desktop-portal-hyprland ];

    xdg.portal.config.common.default = [
      "hyprland"
      "gnome-keyring"
    ];
  };
}
