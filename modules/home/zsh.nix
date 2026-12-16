{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs = {
    zsh = {
      enable = true;
      dotDir = "${config.xdg.configHome}/zsh";
      envExtra = "setopt no_global_rcs";
      completionInit = ''
        autoload -Uz compinit
        if [[ -n ''${ZDOTDIR:-$HOME}/.zcompdump(#qNmh-24) ]]; then
          compinit -C
        else
          compinit
        fi
        zcompdump=''${ZDOTDIR:-$HOME}/.zcompdump
        [[ ! -s $zcompdump.zwc || $zcompdump -nt $zcompdump.zwc ]] && zcompile $zcompdump
      '';
      autosuggestion.enable = true;
      syntaxHighlighting.enable = true;
      setOptions = [ "prompt_sp" ];
      initContent = lib.mkOrder 600 ''
        source /etc/zinputrc
        eval "$(${pkgs.coreutils}/bin/dircolors -b)"
        command_not_found_handler() { /run/current-system/sw/bin/command-not-found "$@"; }
      '';
      shellAliases = {
        cd = "z";
        cdi = "zi";
      };
    };

    direnv = {
      enable = true;
      enableZshIntegration = true;
      nix-direnv.enable = true;
      silent = true;
    };

    fzf.enable = true;
    zoxide.enable = true;
  };

  home.sessionPath = [
    "$HOME/.local/bin"
  ];
}
