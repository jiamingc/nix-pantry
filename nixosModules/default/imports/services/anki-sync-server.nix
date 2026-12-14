{ config, lib, ... }:
let
  cfg = config.services.anki-sync-server;
in
lib.mkMerge [
  {
    services.anki-sync-server = {
      baseDirectory = "/var/lib/anki-sync-server";
      address = "127.0.0.1";
    };
  }
  (lib.mkIf cfg.enable {
    systemd.services.anki-sync-server.environment.PASSWORDS_HASHED = "1";

    custom.services.webserver.virtualHosts."anki-sync" = {
      extraConfig = ''
        reverse_proxy http://localhost:${toString cfg.port} {
          transport http {
            read_buffer 512k
          }
        }
      '';
    };

    custom.services.backup.paths = [
      cfg.baseDirectory
    ];
  })
]
