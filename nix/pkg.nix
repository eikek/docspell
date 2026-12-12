{
  stdenv,
  bash,
  fetchzip,
  jdk,
}: let
  version = "0.44.0";
  server = {
    url = "https://github.com/eikek/docspell/releases/download/v${version}/docspell-restserver-${version}.zip";
    sha256 = "sha256-YS0Nsz93VibZsEiDHD3owW/UoQX90j/0Ey4LxgNoci8=";
  };
  joex = {
    url = "https://github.com/eikek/docspell/releases/download/v${version}/docspell-joex-${version}.zip";
    sha256 = "sha256-vhXhDw9bjKNfVRAyowPsFrFOul3IVc5vvQ22FYoAkZ0=";
  };
in {
  docspell-restserver = stdenv.mkDerivation {
    inherit version;
    pname = "docspell-restserver";

    src = fetchzip server;
    buildInputs = [jdk];
    buildPhase = "true";

    installPhase = ''
      mkdir -p $out/{bin,docspell-restserver-${version}}
      cp -R * $out/docspell-restserver-${version}/
      cat > $out/bin/docspell-restserver <<-EOF
      #!${bash}/bin/bash
      $out/docspell-restserver-${version}/bin/docspell-restserver -java-home ${jdk} "\$@"
      EOF
      chmod 755 $out/bin/docspell-restserver
    '';
  };

  docspell-joex = stdenv.mkDerivation rec {
    inherit version;
    pname = "docspell-joex";

    src = fetchzip joex;
    buildInputs = [jdk];
    buildPhase = "true";

    installPhase = ''
      mkdir -p $out/{bin,docspell-joex-${version}}
      cp -R * $out/docspell-joex-${version}/
      cat > $out/bin/docspell-joex <<-EOF
      #!${bash}/bin/bash
      $out/docspell-joex-${version}/bin/docspell-joex -java-home ${jdk} "\$@"
      EOF
      chmod 755 $out/bin/docspell-joex
    '';
  };
}
