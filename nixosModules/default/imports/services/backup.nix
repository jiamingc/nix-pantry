{
  config,
  options,
  lib,
  ...
}:
let
  cfg = config.custom.services.backup;
in
{
  options.custom.services.backup = {
    enable = lib.mkEnableOption "Enable data backups via Restic";
    paths = lib.mkOption {
      type = lib.types.listOf lib.types.path;
      default = [ ];
      description = "Filesystem paths to back up";
    };
    exclude = lib.mkOption {
      type = lib.types.listOf lib.types.path;
      default = [ ];
      description = "Filesystem paths to exclude from backup, applied after `paths`";
    };
    repositories = lib.mkOption {
      type = options.services.restic.backups.type;
      description = "Restic repositories to back up to";
    };
    # IDEA create an option for services.mysqlBackup.databases
  };

  config = lib.mkIf cfg.enable {
    services.postgresqlBackup = {
      enable = config.services.postgresql.enable;
      startAt = "Sat 01:00";
    };

    services.mysqlBackup = {
      enable = config.services.mysql.enable;
      calendar = "Sat 01:00";
      singleTransaction = true;
    };

    services.restic.backups = builtins.mapAttrs (
      name: repoConfig:
      repoConfig
      // {
        initialize = true;
        paths = lib.concatLists [
          repoConfig.paths
          (lib.optionals config.services.postgresqlBackup.enable [
            config.services.postgresqlBackup.location
          ])
          (lib.optionals config.services.mysqlBackup.enable [
            config.services.mysqlBackup.location
          ])
          cfg.paths
        ];
        exclude = repoConfig.exclude ++ cfg.exclude;
        timerConfig = {
          OnCalendar = "Sat 02:00";
          Persistent = true;
        };
      }
    ) cfg.repositories;
  };
}
