_: {
  imports = [
    ./hardware-configuration.nix

    ../../modules/hardware/monitors.nix
    ../../modules/hardware/virtualisation.nix

    ../../modules/session/compositor.nix
  ];

  home-manager.sharedModules = [
    ../../modules/home/btop.nix
    ../../modules/home/git.nix
    ../../modules/home/hyprland
    ../../modules/home/kitty.nix
    ../../modules/home/nvf.nix
    ../../modules/home/ohmyposh.nix
    ../../modules/home/style.nix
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
