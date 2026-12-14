{ config, pkgs, lib, ... }: let
  cfg = config.custom.services.xwayland-satellite;
in {
  options.custom.services.xwayland-satellite = {
    enable = lib.mkEnableOption "Xwayland outside your Wayland";
  };

  config = lib.mkIf cfg.enable {
    systemd.user.services.xwayland-satellite = {
      Install = {
        WantedBy = [ config.wayland.systemd.target ];
      };
      Service = {
        Type = "notify";
        NotifyAccess = "all";
        ExecStart = "${pkgs.xwayland-satellite}/bin/xwayland-satellite";
      };
      Unit = {
        Description = "Xwayland outside your Wayland";
        After = config.wayland.systemd.target;
        PartOf = config.wayland.systemd.target;
        BindsTo = config.wayland.systemd.target;
        Requisite = config.wayland.systemd.target;
      };
    };
  };
}
