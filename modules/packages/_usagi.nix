{
  pkgs ? import <nixpkgs> { },
  ...
}:
let
  usagi-bin-unwrapped = pkgs.stdenv.mkDerivation {
    pname = "usagi-bin-unwrapped";
    version = "1.3.1";

    src = fetchTarball {
      url = "https://github.com/brettchalupa/usagi/releases/download/v1.3.1/usagi-1.3.1-linux-x86_64.tar.gz";
      sha256 = "sha256:10r8456rs3ndhka2wvlb3v2k7khs9fi9xjrrghmkx12i2bbcq42r";
    };

    installPhase = ''
      mkdir -p $out/opt/usagi
      cp -r * $out/opt/usagi
    '';
  };
in
pkgs.buildFHSEnv {
  name = "usagi";

  targetPkgs =
    pkgs: with pkgs; [
      zlib
      glibc

      libGL

      libx11
      libxrandr
      libxi
      libxcursor
      libxinerama
      wayland
      libxkbcommon

      alsa-lib
      libpulseaudio
    ];

  runScript = "${usagi-bin-unwrapped}/opt/usagi/usagi";

  meta = {
    description = "Unpatched usagi bin with FHS env";
    platforms = pkgs.lib.platforms.linux;
  };
}
