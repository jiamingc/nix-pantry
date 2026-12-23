{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.custom.services.claude-remote-control;
in
{
  options.custom.services.claude-remote-control = {
    enable = lib.mkEnableOption "Claude Code Remote Control";

    package = lib.mkPackageOption pkgs "claude-code" { };

    projectsDir = lib.mkOption {
      type = lib.types.str;
      default = config.xdg.userDirs.projects;
      description = "Parent directory for projects";
    };

    autoStartInstances = lib.mkOption {
      type = lib.types.listOf (lib.types.strMatching "[[:alnum:]:_.\\@-]+");
      default = [ ];
      description = "Instances to autostart";
    };
  };

  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];

    systemd.user.services."claude-remote-control@" = {
      Unit = {
        Description = "Claude Code Remote Control (%i)";
        PartOf = [ "claude-remote-control.target" ];
        StartLimitIntervalSec = 900;
        StartLimitBurst = 10;
      };
      Service = {
        Type = "exec";
        WorkingDirectory = "${cfg.projectsDir}/%i";
        Environment = [
          "PATH=${config.home.profileDirectory}/bin:/run/wrappers/bin:/run/current-system/sw/bin:/usr/local/bin:/usr/bin:/bin"
        ];
        ExecStartPre =
          let
            claudeJsonPath = "${lib.removeSuffix "/.claude" config.programs.claude-code.configDir}/.claude.json";
            checkTrust = pkgs.writeShellScript "claude-remote-control-check-trust" ''
              project=$(${pkgs.coreutils}/bin/realpath -e -- "$1") || exit 1

              if ! ${lib.getExe pkgs.jq} -e --arg project "$project" \
                  '.projects[$project].hasTrustDialogAccepted == true' "${claudeJsonPath}" >/dev/null; then
                echo "Not trusted: $project (run 'claude' there once and accept the prompt)" >&2
                exit 1
              fi
            '';
          in
          ''${checkTrust} "${cfg.projectsDir}/%i"'';
        ExecStart = "${lib.getExe cfg.package} remote-control --name=%H-%i --spawn=same-dir";
        KillMode = "mixed";
        Restart = "always";
        RestartSec = 30;
      };
    };

    systemd.user.targets.claude-remote-control = {
      Unit = {
        Description = "Claude Code Remote Control instances";
        Wants = map (name: "claude-remote-control@${name}.service") cfg.autoStartInstances;
      };
      Install.WantedBy = [ "default.target" ];
    };
  };
}
