{ stdenv, fetchurl, cups, boost }:

stdenv.mkDerivation {
  pname = "dymo-lw550";
  version = "2.0.0.0";

  src = fetchurl {
    url = "https://codeload.github.com/dymosoftware/Drivers/tar.gz/9f2f15b3f1c2dddf4dcdfb64f380748120d249ba";
    name = "dymo-drivers.tar.gz";
    hash = "sha256-0HgQDDbFezTmTrTZVF0PCEI/FfQgJs4zyavgbgglGdk=";
  };

  buildInputs = [ cups boost ];

  # Build only the LabelWriter filter referenced by lw550.ppd.
  buildPhase = ''
    runHook preBuild
    $CXX -std=c++17 -pthread -include ctime -include cstdint -include cups/ppd.h \
      -ILW5xx_Linux/src/common LW5xx_Linux/src/{lw,common}/*.cpp \
      -lcups -o raster2dymolw_v2
    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall
    install -Dm755 raster2dymolw_v2 "$out/lib/cups/filter/raster2dymolw_v2"
    install -Dm644 LW5xx_Linux/ppd/lw550.ppd "$out/share/cups/model/lw550.ppd"
    runHook postInstall
  '';
}
