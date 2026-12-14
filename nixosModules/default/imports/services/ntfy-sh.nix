{ config, lib, ... }:
let
  cfg = config.services.ntfy-sh;
in
lib.mkMerge [
  {
    services.ntfy-sh = {
      settings = {
        base-url = "https://ntfy.${config.custom.services.webserver.domainSuffix}";
        listen-unix = "/run/ntfy-sh/server.sock";
        listen-unix-mode = 438; # 0666
        listen-http = "";
        behind-proxy = true;
        database-url = "postgres:///ntfy-sh";
        auth-file = "";
        cache-file = "";
        require-login = true;
        enable-login = true;
        auth-default-access = "deny-all";
        log-level = "warn";
        auth-access = [
          "everyone:up*:write-only"
        ];
      };
    };
  }
  (lib.mkIf cfg.enable {
    services.postgresql = {
      enable = true;
      ensureDatabases = [ "ntfy-sh" ];
      ensureUsers = [
        {
          name = "ntfy-sh";
          ensureDBOwnership = true;
        }
      ];
    };

    systemd.services.ntfy-sh.unitConfig.After = [ config.systemd.services.postgresql.name ];

    custom.services.webserver.virtualHosts."ntfy" = {
      extraConfig = ''
        reverse_proxy unix/${cfg.settings.listen-unix}

        # Redirect HTTP to HTTPS, but only for GET topic addresses, since we want
        # it to work with curl without the annoying https:// prefix
        @httpget {
          protocol http
          method GET
          path_regexp ^/([-_a-z0-9]{0,64}$|docs/|static/)
        }
        redir @httpget https://{host}{uri}
      '';
    };
  })
]
