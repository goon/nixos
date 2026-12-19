{ pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    vm-curator
    qemu_kvm
  ];
}
