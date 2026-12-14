{ config, lib, ... }:
let
  cfg = config.programs.foot;
in
lib.mkMerge [
  {
    programs.foot = {
      settings = {
        main = {
          pad = "0x0 center";
        };
        key-bindings = {
          font-increase = "Control+Shift+equal";
          font-decrease = "Control+Shift+minus";
        };
        environment = {
          SHLVL = 0;
        };
      };
    };
  }
  (lib.mkIf cfg.enable {
    stylix.targets.foot.enable = true;
  })
]
