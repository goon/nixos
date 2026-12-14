_: {
  nixos = {
    hardware.logitech.wireless.enable = true;
    boot.kernelModules = [ "hid-logitech-hidpp" ];
  };
}
