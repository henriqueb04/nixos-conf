{
  flake.modules.nixos.niri =
    { pkgs, lib, ... }:
    {
      programs.niri.enable = true;
      services.displayManager.defaultSession = lib.mkForce "niri";
      environment.systemPackages = with pkgs; [
        nautilus
        xwayland-satellite
      ];
    };
}
