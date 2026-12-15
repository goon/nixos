{
  pkgs,
  inputs,
  ...
}:
let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  home-manager.sharedModules = [
    (
      { ... }:
      {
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
      }
    )
  ];
}
