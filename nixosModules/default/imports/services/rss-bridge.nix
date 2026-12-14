{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.services.rss-bridge;
in
{
  options.custom.services.rss-bridge = {
    enable = lib.mkEnableOption "rss-bridge";
    package = lib.mkPackageOption pkgs "rss-bridge" { };
    dataDir = lib.mkOption {
      type = lib.types.str;
      description = "Directory for rss-bridge to store mutable files";
      default = "/var/lib/rss-bridge";
    };
  };

  config = lib.mkIf cfg.enable {
    users.users.rss-bridge = {
      isSystemUser = true;
      group = "rss-bridge";
      home = cfg.dataDir;
      createHome = true;
    };

    users.groups.rss-bridge = { };

    systemd.tmpfiles.settings.rss-bridge = {
      "${cfg.dataDir}/cache".d = {
        mode = "0700";
        user = "rss-bridge";
        group = "rss-bridge";
      };
    };

    services.phpfpm.pools = {
      rss-bridge = {
        user = "rss-bridge";
        phpEnv = {
          RSSBRIDGE_FileCache_path = "${cfg.dataDir}/cache";
          RSSBRIDGE_SQLiteCache_file = "${cfg.dataDir}/cache.sqlite";
        };
        settings = {
          "listen.owner" = "caddy";
          "listen.group" = "caddy";
          "listen.mode" = "0600";
          "pm" = "dynamic";
          "pm.max_children" = 75;
          "pm.start_servers" = 10;
          "pm.min_spare_servers" = 5;
          "pm.max_spare_servers" = 20;
          "pm.max_requests" = 500;
          "catch_workers_output" = 1;
        };
      };
    };

    custom.services.webserver.virtualHosts."rss-bridge" = {
      extraConfig = ''
        root ${cfg.package}

        php_fastcgi unix/${config.services.phpfpm.pools.rss-bridge.socket}
        file_server
      '';
    };
  };
}
