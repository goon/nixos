{
  pkgs,
  inputs,
  username,
  ...
}:
let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  home-manager.users.${username} = {
    imports = [
      inputs.spicetify-nix.homeManagerModules.default
    ];

    programs.spicetify = {
      enable = true;
      theme = spicePkgs.themes.comfy;
      colorScheme = "Mono";
      enabledExtensions = with spicePkgs.extensions; [
        hidePodcasts
        adblockify
      ];
    };
  };
}
