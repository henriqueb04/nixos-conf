{
  flake.modules.nixos.kdeConnect =
    { pkgs, lib, ... }:
    let
      package = pkgs.kdePackages.kdeconnect-kde;
    in
    {
      programs.kdeconnect.enable = true;
      programs.kdeconnect.package = lib.mkDefault package;
      systemd.user.services.kdeconnect = {
        unitConfig = {
          Description = "Adds communication between your desktop and your smartphone";
          After = [ "graphical-session.target" ];
          PartOf = [ "graphical-session.target" ];
        };
        wantedBy = [ "graphical-session.target" ];
        serviceConfig = {
          ExecStart = "${package}/bin/kdeconnectd";
          Restart = "on-abort";
        };
      };
      systemd.user.services.kdeconnect-indicator = {
        unitConfig = {
          Description = "kdeconnect-indicator";
          After = [
            "graphical-session.target"
            "tray.target"
          ];
          PartOf = [ "graphical-session.target" ];
          Requires = [ "tray.target" ];
        };
        wantedBy = [ "graphical-session.target" ];
        serviceConfig = {
          ExecStart = "${package}/bin/kdeconnect-indicator";
          Restart = "on-abort";
        };
      };
    };
}
