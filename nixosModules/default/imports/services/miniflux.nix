{ config, lib, ... }:
let
  cfg = config.services.miniflux;
  domain = "miniflux.${config.custom.services.webserver.domainSuffix}";
in
lib.mkMerge [
  {
    services.miniflux = {
      config = {
        LISTEN_ADDR = "/run/miniflux/miniflux.sock";
        BASE_URL = "https://${domain}/";
        HTTPS = 1;
        LOG_LEVEL = "warning";
        RUN_MIGRATIONS = 1;
        FETCH_BILIBILI_WATCH_TIME = 1;
        FETCH_NEBULA_WATCH_TIME = 1;
        FETCH_ODYSEE_WATCH_TIME = 1;
        FETCH_YOUTUBE_WATCH_TIME = 1;
        FETCHER_ALLOW_PRIVATE_NETWORKS = 1;
        POLLING_SCHEDULER = "entry_frequency";
        YOUTUBE_EMBED_URL_OVERRIDE = "https://www.youtube.com/embed/";
        CREATE_ADMIN = cfg.adminCredentialsFile != null;
        INTEGRATION_ALLOW_PRIVATE_NETWORKS = 1;
      };
    };
  }

  (lib.mkIf cfg.enable {

    users.users.miniflux = {
      isSystemUser = true;
      group = "miniflux";
    };
    users.groups.miniflux = { };

    users.users.caddy.extraGroups = [ "miniflux" ];

    custom.services.webserver.virtualHosts."miniflux" = {
      extraConfig = ''
        reverse_proxy unix/${cfg.config.LISTEN_ADDR}
      '';
    };
  })

]
