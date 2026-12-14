{ lib, ... }:
{
  imports = lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./imports);

  viAlias = true;
  vimAlias = true;

  performance = {
    byteCompileLua = {
      enable = true;
      configs = true;
      initLua = true;
      nvimRuntime = true;
      plugins = true;
    };
  };
}
