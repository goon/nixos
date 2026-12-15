_: {
  home-manager.sharedModules = [
    {
      programs.starship = {
        enable = true;
        enableZshIntegration = false;
        settings = {
          "$schema" = "https://starship.rs/config-schema.json";
          format = "$username$hostname$directory$nix_shell$git_branch$cmd_duration$line_break$character";
          add_newline = true;
          directory.style = "blue";
          character = {
            success_symbol = "[❯](green)";
            error_symbol = "[❯](red)";
            vimcmd_symbol = "[❮](green)";
          };
          git_branch = {
            format = "[$branch]($style)";
            style = "bright-black";
          };
          cmd_duration = {
            format = "[$duration]($style) ";
            style = "yellow";
          };
          nix_shell = {
            symbol = "❄️ ";
            style = "blue";
            format = "[$symbol$state]($style) ";
            pure_msg = "[pure](green)";
            impure_msg = "[impure](red)";
          };
        };
      };
    }
  ];
}
