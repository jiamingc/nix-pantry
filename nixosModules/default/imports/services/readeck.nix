{ config, lib, ... }:
let
  cfg = config.services.readeck;
in
lib.mkMerge [
  {
    services.readeck = {
      settings = {
        main = {
          log_level = "warn";
          log_format = "text";
        };
        server = {
          host = "unix:/run/readeck/server.sock";
          base_url = "https://readeck.${config.custom.services.webserver.domainSuffix}";
          trusted_proxies = [ "127.0.0.1" ];
        };
        database = {
          source = "postgres://readeck@/readeck";
        };
      };
    };
  }
  (lib.mkIf cfg.enable {
    systemd.services.readeck.serviceConfig.RuntimeDirectory = "readeck";

    custom.services.webserver.virtualHosts."readeck" = {
      extraConfig = ''
        reverse_proxy unix//run/readeck/server.sock
      '';
    };

    services.postgresql = {
      enable = true;
      ensureDatabases = [ "readeck" ];
      ensureUsers = [
        {
          name = "readeck";
          ensureDBOwnership = true;
        }
      ];
    };

    custom.services.backup.paths = [
      "/var/lib/readeck"
    ];
  })
]
