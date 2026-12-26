{
  flake.modules.homeManager.vpn =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        (proton-vpn.overridePythonAttrs {
          dontCheckPythonMetadata = true;
        })
        wireguard-tools
      ];
    };
}
