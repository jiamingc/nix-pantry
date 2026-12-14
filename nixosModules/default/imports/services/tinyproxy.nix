{ config, lib, ... }:
let
  cfg = config.services.tinyproxy;
in
lib.mkMerge [
  {
    services.tinyproxy = {
      settings = {
        Listen = "0.0.0.0";
        Syslog = "On";
        LogLevel = "Warning";
        DisableViaHeader = true;
      };
    };
  }
  (lib.mkIf cfg.enable {
    networking.firewall.allowedTCPPorts = [ cfg.settings.Port ];
  })
]
