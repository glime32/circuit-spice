{ lib, stdenvNoCC, fetchurl, python3 }:

stdenvNoCC.mkDerivation rec {
  pname = "circuit-spice";
  version = "1.1.0";

  src = fetchurl {
    url = "https://github.com/glime32/circuit-spice/releases/download/v${version}/circuit-spice-${version}.tar.gz";
    sha256 = "d58a1ef586bc949bf009024f3a01c4210df77da5a51b8ccd62a634f93f6d36f5";
  };

  buildInputs = [ python3 ];
  doCheck = true;
  checkPhase = "python3 tests.py";

  installPhase = ''
    install -Dm755 circuit.py $out/bin/circuit-spice
    install -Dm644 -t $out/share/circuit-spice/exemples exemples/*.cir
  '';

  meta = {
    description = "A small SPICE-like circuit simulator in pure Python";
    homepage = "https://github.com/glime32/circuit-spice";
    license = lib.licenses.mit;
    mainProgram = "circuit-spice";
    platforms = lib.platforms.unix;
  };
}
