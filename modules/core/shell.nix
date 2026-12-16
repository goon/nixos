{
  pkgs,
  globals,
  ...
}:
{
  programs.zsh.enable = true;

  users.defaultUserShell = pkgs.zsh;

  environment.sessionVariables = {
    TERMINAL = globals.userTerminal;
  };

  environment.systemPackages = with pkgs; [
    bat
    curl
    duf
    eza
    fd
    jq
    ripgrep
    unzip
  ];
}
