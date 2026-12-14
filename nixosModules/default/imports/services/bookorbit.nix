{ config, lib, ... }:
let
  cfg = config.services.bookorbit;
in
lib.mkMerge [
  {
    services.bookorbit = {
      environment = {
        APP_URL = "https://bookorbit.${config.custom.services.webserver.domainSuffix}";
        LOG_LEVEL = "warn";
      };
    };
  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."bookorbit" = {
      extraConfig = ''
        reverse_proxy localhost:${toString cfg.environment.PORT}
      '';
    };

    custom.services.backup.paths = [
      cfg.environment.APP_DATA_PATH
    ];

    custom.services.backup.exclude = [
      "${cfg.environment.APP_DATA_PATH}/tmp"
      "${cfg.environment.APP_DATA_PATH}/book-dock"
      "${cfg.environment.APP_DATA_PATH}/covers"
    ];
  })
]
