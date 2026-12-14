{ config, lib, ... }:
let
  cfg = config.programs.yazi;
in
lib.mkMerge [
  {

  }
  (lib.mkIf cfg.enable {
    stylix.targets.yazi.enable = true;
    xdg.mimeApps.defaultApplications."inode/directory" = "yazi.desktop";
  })
]
