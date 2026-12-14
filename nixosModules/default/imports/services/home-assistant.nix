{ config, lib, ... }:
let
  cfg = config.services.home-assistant;
  dbName = "hass";
in
lib.mkMerge [
  {
    services.home-assistant = {
      extraPackages = ps: with ps; [ psycopg2 ];

      extraComponents = [
        # Components required to complete the onboarding
        "analytics"
        "google_translate"
        "met"
        "radio_browser"
        "shopping_list"

        # Recommended for fast zlib compression
        # https://www.home-assistant.io/integrations/isal
        "isal"
      ];

      config = {
        # Includes dependencies for a basic setup
        # https://www.home-assistant.io/integrations/default_config/
        default_config = { };
        homeassistant = {
          media_dirs = {
            media = "${cfg.configDir}/media";
          };
        };
        http = {
          server_host = "127.0.0.1";
          trusted_proxies = [
            "127.0.0.1"
          ];
          use_x_forwarded_for = true;
        };
        recorder = {
          db_url = "postgresql://@/${dbName}";
        };
        "automation ui" = "!include automations.yaml";
        "scene ui" = "!include scenes.yaml";
        "script ui" = "!include scripts.yaml";
      };
    };
  }
  (lib.mkIf cfg.enable (
    lib.mkMerge [
      {
        services.postgresql = {
          enable = true;
          ensureDatabases = [ dbName ];
          ensureUsers = [
            {
              name = dbName;
              ensureDBOwnership = true;
            }
          ];
        };

        systemd.tmpfiles.settings.home-assistant = {
          "${cfg.configDir}/automations.yaml".f = {
            mode = "0644";
            user = "hass";
            group = "hass";
            argument = "[]";
          };
          "${cfg.configDir}/scenes.yaml".f = {
            mode = "0644";
            user = "hass";
            group = "hass";
            argument = "[]";
          };
          "${cfg.configDir}/scripts.yaml".f = {
            mode = "0644";
            user = "hass";
            group = "hass";
            argument = "[]";
          };
          "${cfg.configDir}/media".d = {
            mode = "0755";
            user = "hass";
            group = "hass";
          };
        };

        custom.services.webserver.virtualHosts."home-assistant" = {
          extraConfig = ''
            reverse_proxy http://${cfg.config.http.server_host}:${toString cfg.config.http.server_port}
          '';
        };

        custom.services.backup.paths = [
          "${cfg.configDir}/backups"
        ];
      }
      (lib.mkIf (builtins.elem "sonos" cfg.extraComponents) {
        networking.firewall.allowedTCPPorts = [
          1400
        ];
      })
    ]
  ))
]
