{ pkgs, username, ... }: {

  programs.zsh.enable = true;

  users = {
    defaultUserShell = pkgs.zsh;

    users.${username} = {
      isNormalUser = true;
      uid = 1000;
      description = username;
      extraGroups = [
        "networkmanager"
        "wheel"
        "audio"
        "video"
        "render"
        "i2c"
      ];
    };
  };

  services = {
    pipewire = {
      enable = true;
      alsa = {
        enable = true;
        support32Bit = true;
      };
      pulse.enable = true;
    };

    udisks2.enable = true;
    gvfs.enable = true;
    fstrim.enable = true;
    devmon.enable = true;
    fwupd.enable = true;
    upower.enable = true;
    gnome.gnome-keyring.enable = true;

    dbus = {
      enable = true;
      implementation = "broker";
    };

    xserver.xkb = {
      layout = "gb";
      variant = "";
    };
  };

  security = {
    rtkit.enable = true;
    polkit = {
      enable = true;
      # allows devmon to automount at boot;
      # herdr enables linger so the user manager
      # and devmon start before any login session exists
      extraConfig = ''
        polkit.addRule(function(action, subject) {
          if ((action.id == "org.freedesktop.udisks2.filesystem-mount" ||
               action.id == "org.freedesktop.udisks2.filesystem-mount-other-seat") &&
              subject.isInGroup("wheel"))
            return polkit.Result.YES;
        });
      '';
    };
    pam.services.login.enableGnomeKeyring = true;
  };

  networking = {
    networkmanager.enable = true;
    firewall.enable = true;
  };

  hardware.bluetooth.enable = true;

  time.timeZone = "Europe/London";
  i18n.defaultLocale = "en_GB.UTF-8";
  console.useXkbConfig = true;
}
