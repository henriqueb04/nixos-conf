{
  flake.modules.nixos.image-editing =
    { pkgs, ... }:
    {
      config = {
        environment.systemPackages = with pkgs; [
          krita
          # aseprite
        ];
      };
    };
}
