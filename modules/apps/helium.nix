{
  config,
  lib,
  pkgs,
  username,
  ...
}:
lib.module config "helium" false {
  config = {
    environment.etc."chromium/policies/managed/helium-theme.json" = {
      text = "{}";
      mode = "0664";
      user = username;
    };

    environment.etc."chromium/policies/managed/helium-prefs.json".text = builtins.toJSON {
      SystemTitleBarEnabled = true;
      HomepageLocation = "https://duckduckgo.com/";
      HomepageIsNewTabPage = false;
      ShowHomeButton = true;
      RestoreOnStartup = 4;
      RestoreOnStartupURLs = [ "https://duckduckgo.com/" ];
    };
  };

  homeManager = _: {
    home.packages = [ (pkgs.callPackage ../../pkgs/helium.nix { }) ];
  };
}
