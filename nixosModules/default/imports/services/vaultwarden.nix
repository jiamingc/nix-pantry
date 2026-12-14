{ config, lib, ... }:
let
  cfg = config.services.vaultwarden;
in
lib.mkMerge [
  {
    services.vaultwarden = {
      dbBackend = "postgresql";
      configurePostgres = true;
      domain = "vaultwarden.${config.custom.services.webserver.domainSuffix}";
      config = {
        ROCKET_ADDRESS = "127.0.0.1";
        ROCKET_PORT = 8222;
        SIGNUPS_ALLOWED = false;
        TRASH_AUTO_DELETE_DAYS = 30;
        ORG_CREATION_USERS = "none";
        PASSWORD_HINTS_ALLOWED = false;
        SENDS_ALLOWED = false;
        LOG_LEVEL = "warn";
      };
    };

  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."vaultwarden" = {
      extraConfig = ''
        encode zstd gzip

        header / {
          Strict-Transport-Security "max-age=31536000;"
        }

        @admin_external {
          path /admin/*
          not remote_ip private_ranges
        }
        redir @admin_external /

        reverse_proxy ${cfg.config.ROCKET_ADDRESS}:${toString cfg.config.ROCKET_PORT} {
          header_up X-Real-IP {remote_host}
        }
      '';
    };

    custom.services.backup.paths = [
      "/var/lib/vaultwarden/attachments"
    ];
  })
]
