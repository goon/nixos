{ pkgs, username, ... }: {
  services = {
    #devmon.enable = true; # automount daemon (not gnome rel.)
    #    accounts-daemon.enable = true;
    gnome = {
      #  tinysparql.enable = true;
      #  localsearch.enable = true;
    };
  };
  home-manager.users.${username} = {
    home.packages = with pkgs; [
      # nautilus
      # sushi
      ffmpegthumbnailer
      mpv
      # totem
      # loupe
      fragments
    ];

    #   dconf.settings = {
    #      "org/gnome/nautilus/preferences" = {
    #        show-hidden-files = true;
    #        default-folder-viewer = "list-view";
    #        show-delete-permanently = true;
    #      };
    #    };
  };
}
