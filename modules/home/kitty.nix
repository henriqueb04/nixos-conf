{
  flake.modules.homeManager.kitty =
    { ... }:
    {
      programs.kitty = {
        enable = true;
        settings = {
          window_padding_width = 7;
          cursor_trail = 800;
          enable_audio_bell = false;
          visual_bell_duration = 0.0;
        };
      };
    };
}
