{ lib, osConfig, ... }: {
  config = lib.mkIf (osConfig.compositor == "umbriel") {
    xdg.configFile."umbriel/config.toml".source = ./umbriel.toml;

    services.hyprpolkitagent.enable = true;
  };
}
