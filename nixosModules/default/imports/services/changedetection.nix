{ config, lib, ... }:
let
  cfg = config.services.changedetection-io;
in
lib.mkMerge [
  {
    services.changedetection-io = {
      baseURL = "https://changedetection.${config.custom.services.webserver.domainSuffix}";
      behindProxy = true;
    };
  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."changedetection" = {
      extraConfig = ''
        reverse_proxy http://localhost:5000
      '';
    };
  })
]
