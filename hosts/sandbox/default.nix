{ ... }:
{
  imports = [
    ./hardware-configuration.nix

    ../../modules/hardware/monitors.nix
    ../../modules/hardware/virtualisation.nix

    ../../modules/session/hyprland.nix

    ../../modules/apps/firefox.nix
    ../../modules/apps/git.nix
    ../../modules/apps/kitty.nix
    ../../modules/apps/nvf.nix
    ../../modules/apps/starship.nix
    ../../modules/apps/yazi.nix
  ];

  networking.hostName = "sandbox";

  nix.settings = {
    max-jobs = 2;
    cores = 2;
  };
}
