{ config, lib, ... }:
let
  cfg = config.services.komga;
in
lib.mkMerge [
  {
    services.komga = {
      settings = {
      };
    };
  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."komga" = {
      extraConfig = ''
        reverse_proxy http://localhost:${toString cfg.settings.server.port}
      '';
    };

    custom.services.backup.paths = [
      cfg.stateDir
    ];

    custom.services.backup.exclude = [
      "${cfg.stateDir}/logs"
      "${cfg.stateDir}/lucene"
      "${cfg.stateDir}/application.yml"
    ];
  })
]
