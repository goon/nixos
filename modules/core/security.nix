_: {
  security.polkit = {
    enable = true;
    # lets devmon automount at boot; herdr enables linger so the user manager
    # (and devmon) start before any login session exists
    extraConfig = ''
      polkit.addRule(function(action, subject) {
        if ((action.id == "org.freedesktop.udisks2.filesystem-mount" ||
             action.id == "org.freedesktop.udisks2.filesystem-mount-other-seat") &&
            subject.isInGroup("wheel"))
          return polkit.Result.YES;
      });
    '';
  };
  security.pam.services.login.enableGnomeKeyring = true;
  services.gnome.gnome-keyring.enable = true;
  services.dbus = {
    enable = true;
    implementation = "broker";
  };
}
