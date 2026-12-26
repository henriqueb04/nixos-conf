{
  perSystem =
    { pkgs, ... }:
    {
      packages.usagi = (pkgs.callPackage ./_usagi.nix { });
    };
}
