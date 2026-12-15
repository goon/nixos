_: {
  home-manager.sharedModules = [
    {
      programs = {
        git = {
          enable = true;
          ignores = [
            "AGENTS.md"
            "result"
            ".direnv"
          ];
          settings = {
            user = {
              name = "goon";
              email = "just@michaelhayhurst.com";
            };
            init.defaultBranch = "main";
            push.autoSetupRemote = true;
            pull.rebase = true;
            fetch.prune = true;
          };
        };
        delta.enable = true;
        lazygit.enable = true;
      };

      home.shellAliases = {
        gs = "git status";
        ga = "git add";
        gc = "git commit -m";
        gp = "git push";
        lg = "lazygit";
      };
    }
  ];
}
