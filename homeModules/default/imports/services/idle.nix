{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.services.idle;
in
{
  options.custom.services.idle = {
    enable = lib.mkEnableOption "Idle events";
  };

  config = lib.mkIf cfg.enable {
    services.swayidle = {
      enable = true;
      events = {
        before-sleep = "${pkgs.swaylock}/bin/swaylock && ${pkgs.niri}/bin/niri msg action power-off-monitors";
        after-resume = "${pkgs.niri}/bin/niri msg action power-on-monitors";
        lock = "${pkgs.swaylock}/bin/swaylock";
      };
      timeouts = [
        {
          timeout = 300;
          command = "${pkgs.niri}/bin/niri msg action power-off-monitors";
        }
        {
          timeout = 360;
          command = "${pkgs.systemd}/bin/systemctl suspend";
        }
      ];
    };

    programs.swaylock = {
      enable = true;
      settings = {
        ignore-empty-password = false;
        indicator-idle-visible = true;
        daemonize = true;
      };
    };

    stylix.targets.swaylock.enable = true;
  };
}
