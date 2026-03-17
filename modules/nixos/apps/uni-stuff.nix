{
  flake.modules.nixos.uni-stuff =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    let
      mkopt = (
        discipline:
        lib.mkEnableOption {
          description = "Whether to enable ${discipline} discipline stuff";
          default = false;
        }
      );
    in
    {
      options = {
        myNixos.uni-stuff = {
          bd.enable = mkopt "BD";
          adc.enable = mkopt "AdC";
        };
      };
      config = {
        environment.systemPackages =
          [ ]
          ++ lib.optionals config.myNixos.uni-stuff.bd.enable [
            pkgs.lazarus-qt6
          ]
          ++ lib.optionals config.myNixos.uni-stuff.adc.enable [
            pkgs.rars
          ];

        # services.mysql = lib.mkIf config.myNixos.uni-stuff.bd.enable {
        #   enable = true;
        #   package = pkgs.mysql80;
        # };
      };
    };
}
