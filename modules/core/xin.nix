{ globals, ... }: {
  programs.xin = {
    enable = true;
    inherit (globals) repo;
    # Staging: nh's weekly clean timer stays in charge while native
    # xin commands prove themselves; run `xin clean` manually for now.
    clean.enable = false;
  };
}
