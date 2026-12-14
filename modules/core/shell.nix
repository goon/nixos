{
  pkgs,
  username,
  globals,
  ...
}:
{
  programs.zsh.enable = true;

  users.users.${username}.shell = pkgs.zsh;

  environment.sessionVariables = {
    TERMINAL = globals.userTerminal;
  };
  home-manager.sharedModules = [
    (
      {
        config,
        globals,
        pkgs,
        lib,
        ...
      }:
      let
        zshInits = pkgs.runCommand "zsh-init-scripts" { } ''
          mkdir -p $out
          ${lib.getExe pkgs.zoxide} init zsh > $out/zoxide.zsh
          ${lib.getExe pkgs.starship} init zsh > $out/starship.zsh
          ${lib.getExe pkgs.direnv} hook zsh > $out/direnv.zsh
        '';
      in
      {
        home.packages = with pkgs; [
          bat
          btop
          curl
          duf
          eza
          fd
          jq
          ripgrep
          unzip
        ];
        programs = {
          fzf.enable = true;
          zoxide = {
            enable = true;
            enableZshIntegration = false;
          };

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
            plugins = [
              {
                name = "zsh-defer";
                src = pkgs.zsh-defer;
                file = "share/zsh-defer/zsh-defer.plugin.zsh";
              }
            ];
            initContent = lib.mkMerge [
              (lib.mkOrder 600 ''
                setopt prompt_sp
                source /etc/zinputrc
                eval "$(${pkgs.coreutils}/bin/dircolors -b)"
                command_not_found_handler() { /run/current-system/sw/bin/command-not-found "$@"; }
              '')
              (lib.mkOrder 1000 ''
                _clear_typed_ahead_echo() {
                  precmd_functions=(''${precmd_functions:#_clear_typed_ahead_echo})
                  print -rn $'\e[H\e[J'
                }
                precmd_functions+=(_clear_typed_ahead_echo)

                source ${zshInits}/zoxide.zsh
                source ${zshInits}/starship.zsh
                source ${zshInits}/direnv.zsh
                ZSH_AUTOSUGGEST_STRATEGY=(history)
                ZSH_HIGHLIGHT_HIGHLIGHTERS=(main)
                zsh-defer source ${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions/zsh-autosuggestions.zsh
                zsh-defer source ${pkgs.zsh-syntax-highlighting}/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
              '')
            ];
          };
        };

        home = {
          shellAliases = {
            ".." = "cd ..";
            "..." = "cd ../..";
            cd = "z";
            cdi = "zi";
            cat = "bat";
            df = "duf";
            find = "fd";
            grep = "rg";
            ls = "eza --git";
            tree = "eza --tree";
            rm = "rm -i";
          };

          sessionVariables = {
            BROWSER = lib.removeSuffix ".desktop" globals.apps.browser;
          };

          sessionPath = [
            "$HOME/.local/bin"
          ];
        };
      }
    )
  ];
}
