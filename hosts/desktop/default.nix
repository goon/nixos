_: {
  imports = [
    ./hardware-configuration.nix

    ../../modules/hardware/radeon.nix
    ../../modules/hardware/monitors.nix
    ../../modules/hardware/logitech.nix
    ../../modules/hardware/wooting.nix
    ../../modules/hardware/zram.nix

    ../../modules/session/compositor.nix

    ../../modules/apps/craft.nix
    ../../modules/apps/flatpak.nix
    ../../modules/apps/gaming.nix
    ../../modules/apps/gnome.nix
    ../../modules/apps/harbor.nix
    ../../modules/apps/helium.nix
    ../../modules/apps/herdr.nix
    ../../modules/apps/localsend.nix
    ../../modules/apps/obsidian.nix
    ../../modules/apps/proton.nix
    ../../modules/apps/vm.nix
    ../../modules/apps/xin.nix
  ];

  home-manager.sharedModules = [
    ../../modules/home/btop.nix
    ../../modules/home/cli.nix
    ../../modules/home/git.nix
    ../../modules/home/hyprland
    ../../modules/home/kitty.nix
    ../../modules/home/nixcord.nix
    ../../modules/home/nvim.nix
    ../../modules/home/ohmyposh.nix
    ../../modules/home/opencode.nix
    ../../modules/home/sonora.nix
    ../../modules/home/style.nix
    ../../modules/home/umbriel
    ../../modules/home/voxtype.nix
    ../../modules/home/xdg.nix
    ../../modules/home/yazi.nix
    ../../modules/home/zed.nix
    ../../modules/home/zsh.nix
  ];

  compositor = "umbriel";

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
