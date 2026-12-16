{ username, ... }: {
  home-manager.users.${username} = { globals, ... }: {
    programs.kitty = {
      enable = true;
      settings = {
        allow_remote_control = "yes";
        listen_on = "unix:/tmp/kitty";
        font_family = globals.userFonts.monospace;
        font_size = "12";
        cursor_trail = 10;
        cursor_trail_start_threshold = 0;
        cursor_trail_decay = "0.01 0.05";
        custom_shaders = "cursor-trail-motion-blur";
        window_padding_width = "16";
        enabled_layouts = "tall";
        active_border_color = "none";
        remember_window_size = "no";
      };

      extraConfig = ''
        include ~/.cache/ruhe/themes/kitty.conf
      '';
    };
  };
}
