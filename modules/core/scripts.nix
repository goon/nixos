{
  inputs,
  pkgs,
  username,
  ...
}:
{
  home-manager.users.${username} = {
    home.packages = [
      inputs.scripts.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
  };
}
