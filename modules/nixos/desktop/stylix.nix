{ self, ... }:
{
  flake.modules.nixos.stylix =
    { pkgs, ... }:
    {
      config.stylix = {
        enable = true;
        polarity = "dark";
        base16Scheme = ./_themes/moonfly.yaml;
        opacity.terminal = 0.8;
        fonts = {
          sizes.applications = 10;
          sansSerif = {
            name = "Noto Sans";
            package = pkgs.nerd-fonts.roboto-mono;
          };
          serif = {
            name = "Noto Serif";
            package = pkgs.nerd-fonts.roboto-mono;
          };
          monospace = {
            name = "JetBrainsMono Nerd Font";
            package = pkgs.nerd-fonts.jetbrains-mono;
          };
        };
        icons = {
          enable = true;
          package = self.packages.${pkgs.system}.win10sur-icon-theme.override {
            themeVariants = [ "purple" ];
          };
          dark = "Win10Sur-purple-dark";
        };
      };
    };
}
