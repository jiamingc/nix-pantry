{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.programs.opencloud-desktop;
in
{
  options.custom.programs.opencloud-desktop = {
    enable = lib.mkEnableOption "OpenCloud Desktop";
    package = lib.mkPackageOption pkgs "opencloud-desktop" { };
  };
  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];

    xdg.autostart.entries = [
      (
        pkgs.makeDesktopItem {
          name = "OpenCloud";
          destination = "/";
          desktopName = "OpenCloud Desktop";
          exec = lib.getExe' cfg.package "opencloud";
        }
        + /OpenCloud.desktop
      )
    ];
  };
}
