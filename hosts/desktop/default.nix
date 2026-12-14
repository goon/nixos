{ modules, ... }:
{
  imports = [
    ./hardware-configuration.nix

    modules.radeon
    modules.monitors
    modules.logitech
    modules.wooting

    modules.hyprland

    modules.zed
    modules.firefox
    modules.helium
    modules.flatpak
    modules.gaming
    modules.git
    modules.gnome
    modules.harbor
    modules.kitty
    modules.localsend
    modules.nixcord
    modules.nvf
    modules.obsidian
    modules.opencode
    modules.herdr
    modules.craft
    modules.sonora
    modules.starship
  ];

  networking.hostName = "desktop";

  fileSystems."/mnt/Rocket" = {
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
