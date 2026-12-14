{ config, lib, ... }:
let
  cfg = config.programs.fuzzel;
in
lib.mkMerge [
  {
    programs.fuzzel = {
      settings = {
        main = {
          terminal = "foot --";
          lines = 15;
          minimal-lines = true;
          width = 30;
          tabs = 4;
          horizontal-pad = 16;
          vertical-pad = 8;
          dpi-aware = false;
          use-bold = true;
          filter-desktop = true;
          cache = "/dev/null";
        };
        border = {
          radius = 0;
        };
      };
    };
  }
  (lib.mkIf cfg.enable {
    stylix.targets.fuzzel.enable = true;
  })
]
