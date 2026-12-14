{ config, lib, ... }:
let
  cfg = config.services.megasync;
in
lib.mkMerge [
  {
    services.megasync = {
      forceWayland = true;
    };
  }
  (lib.mkIf cfg.enable {
    systemd.user.services.megasync.Unit.After = [ "waybar.service" ];
  })
]
