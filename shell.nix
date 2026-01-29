let
  pinnedPkgs = import (builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/3e3f3c7f9977dc123c23ee21e8085ed63daf8c37.tar.gz";
  }) {};

  godot = pinnedPkgs.stdenv.mkDerivation rec {
    pname = "godot";
    version = "4.6-stable";

    src = pinnedPkgs.fetchurl {
      url = "https://github.com/godotengine/godot/releases/download/4.6-stable/Godot_v4.6-stable_linux.x86_64.zip";
      sha256 = "sha256-a8xZ39HWcOkYx36uBugrncVpneE9NT3DpLO2swe23AY=";
    };

    nativeBuildInputs = [ pinnedPkgs.unzip ];

    unpackPhase = ''
      unzip $src
    '';

    installPhase = ''
      mkdir -p $out/bin
      cp Godot_v4.6-stable_linux.x86_64 $out/bin/godot
      chmod +x $out/bin/godot
    '';
  };
in
pinnedPkgs.mkShell {
  buildInputs = [ godot ];
}
