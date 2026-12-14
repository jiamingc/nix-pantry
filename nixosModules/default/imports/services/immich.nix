{ config, lib, ... }:
let
  cfg = config.services.immich;
in
lib.mkMerge [
  {
    services.immich = {
      settings = {
        backup.database.keepLastAmount = 1;
      };
    };
  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."immich" = {
      extraConfig = ''
        reverse_proxy http://${cfg.host}:${toString cfg.port}
      '';
    };

    custom.services.backup.paths = [
      cfg.mediaLocation
    ];
  })
]
