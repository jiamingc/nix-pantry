{
  lib,
  rustPlatform,
  fetchFromGitHub,
}:

rustPlatform.buildRustPackage (finalAttrs: {
  pname = "futo-notes-cli";
  version = "0.1.0-unstable-2026-11-02";

  src = fetchFromGitHub {
    owner = "futo-org";
    repo = "futo-notes";
    rev = "621e75d84b481f07be899422bd222a1bd1610816";
    hash = "sha256-r6+/w4Ja43qPsgBV6AgbkqXpHx3giLq0vRzmWiDjfzY=";
  };

  buildAndTestSubdir = "apps/cli";
  checkType = "debug";

  cargoHash = "sha256-w9/EV7ugppQPehha53Xw7frupBAkDNGvQUb1v7q3uno=";

  meta = {
    description = "FUTO Notes command-line client";
    homepage = "https://github.com/futo-org/futo-notes";
    license = lib.licenses.unfree; # FUTO source-first license, see LICENSE.md
    mainProgram = "futo-notes";
    platforms = lib.platforms.unix;
  };
})
