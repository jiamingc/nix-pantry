{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.services.forgejo;
  domain = "forgejo.${config.custom.services.webserver.domainSuffix}";
in
lib.mkMerge [
  {
    services.forgejo = {
      database.type = "postgres";
      settings = {
        server = {
          PROTOCOL = "fcgi+unix";
          DOMAIN = domain;
          ROOT_URL = "https://${domain}";
          LANDING_PAGE = "login";
        };
        service = {
          DISABLE_REGISTRATION = true;
          DEFAULT_ALLOW_CREATE_ORGANIZATION = false;
        };
        "service.explore" = {
          REQUIRE_SIGNIN_VIEW = true;
          DISABLE_ORGANIZATIONS_PAGE = true;
        };
        cache = {
          ADAPTER = "twoqueue";
          HOST = 100;
        };
        admin = {
          DISABLE_REGULAR_ORG_CREATION = true;
        };
      };
      dump = {
        enable = config.custom.services.backup.enable;
        file = "forgejo-dump.zip";
        interval = "Sat 01:00";
      };
    };
  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."forgejo" = {
      extraConfig = ''
        reverse_proxy unix//run/forgejo/forgejo.sock {
          transport fastcgi
        }
      '';
    };

    environment.systemPackages = [
      (pkgs.writeShellScriptBin "forgejo" ''
        exec ${config.security.wrapperDir}/sudo --user=${cfg.user} FORGEJO_WORK_DIR=${cfg.stateDir} FORGEJO_CUSTOM=${cfg.customDir} ${lib.getExe cfg.package} $@
      '')
    ];

    custom.services.backup.paths = [
      config.services.forgejo.dump.backupDir
    ];
  })
]
