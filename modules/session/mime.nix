{ globals, ... }: {
  xdg.mime.defaultApplications = {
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
}
