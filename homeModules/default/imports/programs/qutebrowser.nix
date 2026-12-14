{ config, lib, ... }:
let
  cfg = config.programs.qutebrowser;
in
lib.mkMerge [
  {
    programs.qutebrowser = {
    };
  }
  (lib.mkIf cfg.enable {
    stylix.targets.qutebrowser.enable = true;
  })
]
