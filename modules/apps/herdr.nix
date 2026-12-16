{ pkgs, username, ... }: {
  home-manager.users.${username} = {
    programs.herdr.enable = true;
    home.packages = with pkgs; [
      herdr-desktop
      herdr-core
    ];
  };
}
