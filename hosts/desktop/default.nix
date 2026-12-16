{ ... }:
{
  imports = [
    ./hardware-configuration.nix

    ../../modules/hardware/radeon.nix
    ../../modules/hardware/monitors.nix
    ../../modules/hardware/logitech.nix
    ../../modules/hardware/wooting.nix

    ../../modules/session/hyprland.nix

    ../../modules/apps/zed.nix
    ../../modules/apps/firefox.nix
    ../../modules/apps/helium.nix
    ../../modules/apps/flatpak.nix
    ../../modules/apps/gaming.nix
    ../../modules/apps/git.nix
    ../../modules/apps/gnome.nix
    ../../modules/apps/harbor.nix
    ../../modules/apps/kitty.nix
    ../../modules/apps/localsend.nix
    ../../modules/apps/nixcord.nix
    ../../modules/apps/nvf.nix
    ../../modules/apps/obsidian.nix
    ../../modules/apps/opencode.nix
    ../../modules/apps/herdr.nix
    ../../modules/apps/craft.nix
    ../../modules/apps/sonora.nix
    ../../modules/apps/starship.nix
  ];

  networking.hostName = "desktop";

  fileSystems."/mnt/rocket" = {
    device = "/dev/disk/by-uuid/f6e17653-e430-487b-ac24-0c509fba3968";
    fsType = "ext4";
    options = [
      "defaults"
      "nofail"
      "x-gvfs-show"
    ];
  };

  nix.settings = {
    max-jobs = 10;
    cores = 10;
  };
}
