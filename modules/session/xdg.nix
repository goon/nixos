{
  lib,
  pkgs,
  globals,
  ...
}:
{
  environment.systemPackages = [
    pkgs.xdg-user-dirs
    pkgs.xdg-terminal-exec
  ];
  environment.pathsToLink = [ "/share/applications" ];
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = lib.mkForce [ pkgs.xdg-desktop-portal-hyprland ];
    config.common.default = [
      "hyprland"
      "gnome-keyring"
    ];
  };
  home-manager.sharedModules = [
    ({ config, ... }: {
      xdg = {
        enable = true;
        portal.enable = lib.mkForce false;
        userDirs = {
          enable = true;
          createDirectories = true;
          setSessionVariables = true;
        };
        mimeApps = {
          enable = true;
          defaultApplications = {
            "text/plain" = globals.apps.editor;
            "inode/directory" = globals.apps.filemgr;
            "image/*" = globals.apps.media;
            "image/svg+xml" = globals.apps.browser;
            "audio/*" = globals.apps.media;
            "video/*" = globals.apps.media;
            "text/html" = globals.apps.browser;
            "application/pdf" = globals.apps.browser;
            "application/json" = globals.apps.browser;
            "application/xhtml+xml" = globals.apps.browser;
            "x-scheme-handler/about" = globals.apps.browser;
            "x-scheme-handler/chrome" = globals.apps.browser;
            "x-scheme-handler/ftp" = globals.apps.browser;
            "x-scheme-handler/http" = globals.apps.browser;
            "x-scheme-handler/https" = globals.apps.browser;
          };
        };
      };
      xdg.configFile."gtk-3.0/bookmarks" = {
        force = true;
        text = ''
          file://${globals.repo} Nix
          file://${globals.paths.home}/Downloads Downloads
          file://${globals.paths.home}/Pictures Pictures
          file://${globals.paths.home}/Videos Videos
          file://${config.xdg.configHome} Config
          file://${config.xdg.cacheHome} Cache
          file://${config.xdg.dataHome} Data
          file://${config.xdg.stateHome} State
        '';
      };
    })
  ];
}
