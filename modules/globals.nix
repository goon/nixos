{ username, repo }:
{
  userTerminal = "kitty";

  userFonts = {
    sansSerif = "Inter";
    monospace = "JetBrains Mono";
  };

  apps = {
    browser = "helium.desktop";
    editor = "nvim.desktop";
    imageViewer = "ruhepl.desktop";
    mediaPlayer = "ruhepl.desktop";
    fileManager = "ruhefi.desktop";
  };

  paths.home = "/home/${username}";
  inherit repo;
}
