{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.services.radicale;
in
lib.mkMerge [
  {
    services.radicale = {
      settings = {
        auth = {
          type = "htpasswd";
        };
        storage = {
          filesystem_folder = "/var/lib/radicale/collections";
        };
      };
    };
  }
  (lib.mkIf cfg.enable {
    custom.services.webserver.virtualHosts."radicale" = {
      extraConfig = ''
        reverse_proxy http://localhost:5232
      '';
    };

    custom.services.backup.paths = [
      config.services.radicale.settings.storage.filesystem_folder
    ];
  })
]
