{ inputs }:
{
  lib,
  ...
}:
{
  imports = [
    inputs.search-router.homeModules.default
  ]
  ++ lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./imports);

  programs.home-manager.enable = true;
}
