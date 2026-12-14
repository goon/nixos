{
  config,
  lib,
  pkgs,
  ...
}:
lib.module config "xdg" false {
  config = {
    environment.systemPackages = [
      pkgs.xdg-user-dirs
      pkgs.xdg-terminal-exec
    ];
    environment.pathsToLink = [ "/share/applications" ];
    xdg.portal = {
      enable = true;
      xdgOpenUsePortal = true;
      extraPortals = lib.mkForce [ pkgs.xdg-desktop-portal-hyprland ];
    };
  };

  homeManager = {
    xdg = {
      enable = true;
      userDirs = {
        enable = true;
        createDirectories = true;
        setSessionVariables = true;
      };
      mimeApps = {
        enable = true;
        defaultApplications =
          let
            inherit (config.globals) apps;
            assoc = app: map (m: lib.nameValuePair m app);
          in
          {
            "text/plain" = apps.editor;
            "inode/directory" = apps.fileManager;
          }
          // lib.listToAttrs (
            (assoc apps.imageViewer [
              "image/png"
              "image/jpeg"
              "image/gif"
              "image/webp"
            ])
            ++ (assoc apps.mediaPlayer [
              "audio/mpeg"
              "audio/flac"
              "audio/wav"
              "audio/aac"
              "audio/ogg"
              "video/mp4"
              "video/x-msvideo"
              "video/x-matroska"
              "video/webm"
              "video/mpeg"
              "video/ogg"
              "video/3gpp"
              "video/x-flv"
              "video/mp2t"
              "video/x-ms-wmv"
              "video/x-m4v"
            ])
            ++ (assoc apps.browser [
              "image/svg+xml"
              "text/html"
              "application/pdf"
              "application/json"
              "application/xhtml+xml"
              "x-scheme-handler/about"
              "x-scheme-handler/chrome"
              "x-scheme-handler/ftp"
              "x-scheme-handler/http"
              "x-scheme-handler/https"
            ])
          );
      };
    };
  };
}
