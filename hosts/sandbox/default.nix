{ modules, ... }:
{
  imports = [
    ./hardware-configuration.nix

    modules.monitors
    modules.virtualisation

    modules.hyprland

    modules.firefox
    modules.git
    modules.kitty
    modules.nvf
    modules.starship
    modules.yazi
  ];

  networking.hostName = "sandbox";

  nix.settings = {
    max-jobs = 2;
    cores = 2;
  };
}
