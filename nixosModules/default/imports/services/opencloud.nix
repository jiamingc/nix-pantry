{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.services.opencloud;
  domain = "opencloud.${config.custom.services.webserver.domainSuffix}";
in
lib.mkMerge [
  {
    services.opencloud = {
      package = pkgs.opencloud;
      settings = {
      };
      environment = {
        OC_DOMAIN = domain;
        PROXY_TLS = "false";
      };
      url = "https://${domain}";
    };
  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."opencloud" = {
      extraConfig = ''
        reverse_proxy http://${cfg.address}:${toString cfg.port}
      '';
    };

    custom.services.backup.paths = [
      cfg.stateDir
      "/etc/opencloud/opencloud.yaml"
    ];
  })
]
