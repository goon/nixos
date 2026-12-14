# Host builder: { username, stateVersion, host } -> nixosSystem.
# Always-on core modules plus the host file, which selects modules.* by name.
{
  inputs,
  nixpkgs,
}:
let
  modules = import ./recursive.nix ../modules;
  coreNames = builtins.filter (
    n: builtins.stringLength n > 4 && builtins.substring (builtins.stringLength n - 4) 4 n == ".nix"
  ) (builtins.attrNames (builtins.readDir ../modules/core));
  corePaths = map (n: ../modules/core + "/${n}") coreNames;
in
{
  username,
  stateVersion,
  host,
}:
let
  repo = "/home/${username}/.nixos";
  globals = import ../modules/globals.nix { inherit username repo; };
in
nixpkgs.lib.nixosSystem {
  system = "x86_64-linux";
  specialArgs = {
    inherit
      inputs
      username
      repo
      globals
      modules
      ;
    inherit (nixpkgs) lib;
  };
  modules = [
    inputs.home-manager.nixosModules.default
    inputs.nix-flatpak.nixosModules.nix-flatpak
    {
      nixpkgs.overlays = [ (import ../pkgs) ];
      system.stateVersion = stateVersion;
      home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        backupFileExtension = "backup";
        extraSpecialArgs = {
          inherit
            inputs
            username
            repo
            globals
            modules
            ;
        };
        users.${username} = {
          home = {
            inherit username stateVersion;
            homeDirectory = globals.paths.home;
          };
        };
      };
    }
  ]
  ++ corePaths
  ++ [ (../hosts + "/${host}") ];
}
