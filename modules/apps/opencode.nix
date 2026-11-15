{
  config,
  lib,
  pkgs,
  ...
}:
lib.module config "opencode" false {
  homeManager = _: {
    programs.opencode = {
      enable = true;
      extraPackages = [
        pkgs.snip
        pkgs.mcp-nixos
      ];
      validateFiles.config = true;
      settings = {
        snapshots = false;
        plugins = [
          "@dietrichgebert/ponytail"
          "opencode-snip@3.0.0"
        ];
        default_agent = "plan";
        mcp.servers = {
          nixos = {
            type = "local";
            command = [ "${pkgs.mcp-nixos}/bin/mcp-nixos" ];
          };
        };
      };
    };

    home.packages = [
      pkgs.opencode-desktop
      (pkgs.callPackage ../../pkgs/openchamber.nix { })
    ];
  };
}
