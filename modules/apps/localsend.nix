_: {
  nixos = {
    programs.localsend = {
      enable = true;
      openFirewall = true;
    };
  };
}
