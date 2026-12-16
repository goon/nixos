{ pkgs, ... }: {
  home.packages = with pkgs; [
    bat
    curl
    duf
    eza
    fd
    goonScripts
    jq
    ripgrep
    unzip
  ];

  home.shellAliases = {
    ".." = "cd ..";
    "..." = "cd ../..";
    cat = "bat";
    df = "duf";
    find = "fd";
    grep = "rg";
    ls = "eza --git";
    tree = "eza --tree";
    rm = "rm -i";
  };
}
