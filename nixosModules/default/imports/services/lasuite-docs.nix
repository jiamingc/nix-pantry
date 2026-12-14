{ config, lib, ... }:
let
  cfg = config.services.lasuite-docs;
in
lib.mkMerge [
  {
    # WIP https://github.com/suitenumerique/docs/blob/main/docs/installation/compose.md
    services.lasuite-docs = {
      # bind = "unix:/run/lasuite-docs/server.sock";
      domain = "docs.${config.custom.services.webserver.domainSuffix}";
      enableNginx = false;
      postgresql.createLocally = true;
      redis.createLocally = true;
    };
  }
  (lib.mkIf cfg.enable {
    # TODO add oidc
    # TODO add minio for S3
    custom.services.webserver.virtualHosts."docs" = {
      # TODO https://github.com/suitenumerique/docs/blob/main/docker/files/etc/nginx/conf.d/default.conf
      extraConfig = ''

      '';
    };
  })
]
