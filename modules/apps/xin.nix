{ globals, ... }: {
  programs = {
    nh = {
      enable = true;
      flake = globals.repo;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep 5";
      };
    };

    xin = {
      enable = true;
      inherit (globals) repo;
      # Staging: nh's weekly clean timer stays in charge while native
      # xin commands prove themselves; run `xin clean` manually for now.
      clean.enable = false;
    };
  };
}
