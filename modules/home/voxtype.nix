{ pkgs, ... }: {
  services.voxtype = {
    enable = true;
    package = pkgs.voxtype-vulkan;
    loadModels = [ "small.en" ];
    settings = {
      state_file = "auto";
      audio.max_duration_secs = 300;
      hotkey.enabled = false;
      whisper = {
        model = "small.en";
        language = "en";
      };
    };
  };
}
