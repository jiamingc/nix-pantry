{ config, lib, ... }:
let
  cfg = config.services.eternal-terminal;
in
lib.mkMerge [
  {
  }
  (lib.mkIf cfg.enable {
    networking.firewall.allowedTCPPorts = [ cfg.port ];
  })
]
