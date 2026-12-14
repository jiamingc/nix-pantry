{ config, lib, ... }:
let
  cfg = config.services.displayManager.ly;
in
lib.mkMerge [
  {
    services.displayManager.ly = {
      settings = {
        session_log = ".local/state/ly-session.log";
      };
    };

  }
  (lib.mkIf cfg.enable {
    # Prevent nixos-fake-graphical-session.target from starting, which causes autostart programs to run early
    systemd.services.display-manager.environment.XDG_CURRENT_DESKTOP = "X-NIXOS-SYSTEMD-AWARE";
  })
]
