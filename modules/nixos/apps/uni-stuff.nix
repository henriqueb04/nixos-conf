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
      adc-pkgs = [
        pkgs.rars
        (pkgs.makeDesktopItem {
          name = "rars";
          exec = "${pkgs.rars}/bin/rars";
          icon = "terminal";
          desktopName = "Rars RISC-V Simulator";
          genericName = "Tool";
          categories = [
            "Utility"
            "Development"
          ];
        })
      ];
      bd-pkgs = [
        pkgs.lazarus-qt6
      ];
      compex-pkgs = [
        pkgs.docker-compose
        pkgs.podman-compose
      ];
    in
    {
      options = {
        myNixos.uni-stuff = {
          bd.enable = mkopt "BD";
          adc.enable = mkopt "AdC";
          compex.enable = mkopt "Compex";
        };
      };
      config = {
        environment.systemPackages =
          [ ]
          ++ lib.optionals config.myNixos.uni-stuff.bd.enable bd-pkgs
          ++ lib.optionals config.myNixos.uni-stuff.adc.enable adc-pkgs
          ++ lib.optionals config.myNixos.uni-stuff.compex.enable compex-pkgs;

        services.mysql = lib.mkIf config.myNixos.uni-stuff.bd.enable {
          enable = true;
          package = pkgs.mysql84;
        };

        # services.postgresql = {
        #   enable = true;
        #   enableTCPIP = true;
        #   ensureDatabases = [ "compex-clinica" ];
        #   ensureUsers = [
        #     {
        #       name = "compex-clinica";
        #       ensureDBOwnership = true;
        #     }
        #   ];
        #   authentication = pkgs.lib.mkOverride 10 ''
        #     #type database  DBuser       auth-method
        #     local all       all          trust
        #     host  all       all          127.0.0.1/32   trust
        #     host  all       all          ::1/128        trust
        #   '';
        # };

        virtualisation.containers.enable = config.myNixos.uni-stuff.compex.enable;
        virtualisation.podman = lib.mkIf config.myNixos.uni-stuff.compex.enable {
          enable = true;
          dockerCompat = true;
          dockerSocket.enable = true;
          defaultNetwork.settings.dns_enabled = true;
        };

      };
    };
}
