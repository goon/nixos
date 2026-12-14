_: {
  services = {
    udisks2.enable = true;
    gvfs.enable = true;
    tumbler.enable = true;
    fstrim.enable = true;
    devmon.enable = true; # automount daemon
  };
}
