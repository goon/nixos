{ globals, ... }: {
  programs = {
    nh = {
      enable = true;
      flake = globals.paths.flake;
      clean = {
        enable = true;
        dates = "weekly";
        extraArgs = "--keep 5";
      };
    };

    xin = {
      enable = true; # default: false
      flake = globals.paths.flake; # default: null
      dirtyWarning = false; # default: true
      clean = {
        enable = false; # default: false; true = weekly xin-clean systemd timer
        dates = "weekly"; # default: "weekly" (systemd.time clean time)
        keep = 5; # default: five generations kept (must be ≥ 1)
        keepSince = null; # default: null; e.g. "3d" also keeps younger generations
        extraArgs = ""; # default: null
      };
    };

  };
}
