_: {
  imports = [
    ./hardware-configuration.nix

    ../../modules/hardware/monitors.nix
    ../../modules/hardware/virtualisation.nix

    ../../modules/session/compositor.nix

    ../../modules/apps/xin.nix
  ];

  home-manager.sharedModules = [
    ../../modules/home/cli.nix
    ../../modules/home/git.nix
    ../../modules/home/hyprland
    ../../modules/home/kitty.nix
    ../../modules/home/nvim.nix
    ../../modules/home/ohmyposh.nix
    ../../modules/home/style.nix
    ../../modules/home/umbriel
    ../../modules/home/xdg.nix
    ../../modules/home/yazi.nix
    ../../modules/home/zsh.nix
  ];

  networking.hostName = "sandbox";

  nix.settings = {
    max-jobs = 2;
    cores = 2;
  };
}
