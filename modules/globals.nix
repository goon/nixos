{ username, repo }: {
  userTerminal = "kitty";

  userFonts = {
    sansSerif = "Inter";
    monospace = "Kode Mono";
  };

  apps = {
    browser = "helium.desktop";
    editor = "nvim.desktop";
    media = "ruhepl.desktop";
    filemgr = "ruhefi.desktop";
  };

  paths.home = "/home/${username}";
  inherit repo;
}
