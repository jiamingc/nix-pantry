{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.programs.signal-desktop;
in
{
  options.custom.programs.signal-desktop = {
    enable = lib.mkEnableOption "Private messaging from your desktop";
    package = lib.mkPackageOption pkgs "signal-desktop" { };
  };
  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];

    systemd.user.services.signal = {
      Unit = {
        Description = "Signal desktop client";
        After = [ "graphical-session.target" ];
        PartOf = [ "graphical-session.target" ];
      };

      Service = {
        ExecStart = "${lib.getExe cfg.package} --start-in-tray";
      };

      Install = {
        WantedBy = [ "graphical-session.target" ];
      };
    };
  };
}
