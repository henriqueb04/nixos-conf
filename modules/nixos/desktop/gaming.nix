{
  flake.modules.nixos.gaming =
    {
      pkgs,
      lib,
      config,
      ...
    }:
    {
      options = {
        myNixos.gaming.ntsync.enable = lib.mkOption {
          description = "Whether to enable the ntsync driver.";
          default = true;
        };
        myNixos.gaming.gamemode.enable = lib.mkOption {
          description = "Whether to enable gamemode.";
          default = true;
        };
        myNixos.gaming.mangohud.enable = lib.mkOption {
          description = "Whether to enable mangohud.";
          default = true;
        };
        myNixos.gaming.gamescope.enable = lib.mkOption {
          description = "Whether to enable gamescope.";
          default = true;
        };
        myNixos.gaming.steam.enable = lib.mkOption {
          description = "Whether to enable steam.";
          default = true;
        };
        myNixos.gaming.heroic.enable = lib.mkOption {
          description = "Whether to enable heroic games launcher.";
          default = true;
        };
        myNixos.gaming.minecraft.enable = lib.mkOption {
          description = "Whether to enable Minecraft (Prism Launcher).";
          default = false;
        };
        myNixos.gaming.olympus.enable = lib.mkOption {
          description = "Whether to enable the Celeste mod loader installer.";
          default = false;
        };
      };

      config = {
        boot.kernelModules = [ "ntsync" ];
        programs.gamemode.enable = config.myNixos.gaming.gamemode.enable;
        programs.gamescope.enable = config.myNixos.gaming.gamescope.enable;
        programs.steam = {
          enable = config.myNixos.gaming.steam.enable;
          remotePlay.openFirewall = config.myNixos.gaming.steam.enable;
          gamescopeSession.enable =
            config.myNixos.gaming.steam.enable && config.myNixos.gaming.gamescope.enable;
          extraCompatPackages = [ pkgs.proton-ge-bin ];
        };
        environment = {
          sessionVariables = lib.mkIf config.myNixos.gaming.steam.enable {
            STEAM_EXTRA_COMPAT_TOOLS_PATHS = "/home/henrique/.steam/root/compatibilitytools.d/";
          };
          systemPackages =
            with pkgs;
            [ ]
            ++ lib.optional config.myNixos.gaming.mangohud.enable mangohud
            ++ lib.optional config.myNixos.gaming.heroic.enable heroic
            ++ lib.optionals config.myNixos.gaming.minecraft.enable [
              jdk25
              prismlauncher
            ]
            ++ lib.optional config.myNixos.gaming.olympus.enable olympus;
        };
      };
    };
}
