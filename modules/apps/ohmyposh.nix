{ pkgs, username, ... }: {
  home-manager.users.${username} = {
    programs.oh-my-posh = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        extends = "${pkgs.oh-my-posh}/share/oh-my-posh/themes/probua.minimal.omp.json";
        enable_cursor_positioning = true;
        blocks = [
          {
            index = 1;
            newline = true;
            segments = [
              {
                type = "session";
                template = "{{ if false }}{{ .UserName }}@{{ .HostName }} {{ end }}";
              }
              {
                type = "path";
                foreground = "blue";
              }
              {
                type = "git";
                foreground = "white";
                template = "git:{{ .HEAD }}{{ if .Staging.Changed }} <#98c379>{{ .Staging.String }}</>{{ end }}{{ if .Working.Changed }} <#d16971>{{ .Working.String }}</>{{ end }}";
              }
            ];
          }
          {
            index = 2;
            segments = [
              {
                index = 1;
                type = "text";
                style = "plain";
                foreground = "green";
                foreground_templates = [ "{{ if gt .Code 0 }}red{{ end }}" ];
                template = "> ";
              }
            ];
          }
        ];
      };
    };
  };
}
