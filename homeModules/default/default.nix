{ inputs }:
{
  lib,
  ...
}:
{
  imports = lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./imports);

  programs.home-manager.enable = true;
}
