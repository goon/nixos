{ globals, lib, ... }: {
  xdg = {
    enable = true;
    portal.enable = lib.mkForce false;
    terminal-exec = {
      enable = true;
      settings.default = [ "${globals.userTerminal}.desktop" ];
    };
    userDirs = {
      enable = true;
      createDirectories = true;
      setSessionVariables = false;
      desktop = null;
      documents = "${globals.paths.home}/documents";
      download = "${globals.paths.home}/downloads";
      music = null;
      pictures = "${globals.paths.home}/pictures";
      projects = null;
      publicShare = null;
      templates = null;
      videos = "${globals.paths.home}/videos";
    };
  };
}
