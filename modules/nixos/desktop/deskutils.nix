{
  flake.modules.nixos.deskutils =
  { pkgs, ... }:
  {
    environment.systemPackages = with pkgs; [
      wl-clipboard
      kanata-with-cmd
      dunst
      rofi
      playerctl
      brightnessctl
      awww
      pavucontrol
      foot
      vlc
    ];
  };
}
