{
  flake.modules.homeManager.theming =
    { config, ... }:
    {
      stylix.targets = {
        qt.enable = true;
        qt.platform = "qtct";
        emacs.enable = false;
        neovim.enable = false;
      };
      xdg.configFile."stylix/palette.scss".source = config.lib.stylix.colors {
        template = ./_templates/palette.scss.mustache;
        extension = ".scss";
      };
    };
}
