{ pkgs, ... }: {
  services = {
    #devmon.enable = true; # automount daemon (not gnome rel.)
    #    accounts-daemon.enable = true;
    gnome = {
      #  tinysparql.enable = true;
      #  localsearch.enable = true;
    };
  };
  environment.systemPackages = with pkgs; [
    # nautilus
    # sushi
    ffmpegthumbnailer
    mpv
    # totem
    # loupe
    fragments
  ];
}
