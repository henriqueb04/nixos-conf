{
  flake.modules.homeManager.intellij =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [ jetbrains.idea jdk25 ];
      home.file.".local/lib/jvm/openjdk25".source = "${pkgs.jdk25}/lib/openjdk";
    };
}
