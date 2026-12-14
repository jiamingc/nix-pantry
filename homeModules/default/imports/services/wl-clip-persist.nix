{ config, pkgs, lib, ... }: let
  cfg = config.custom.services.wl-clip-persist;
in {
  options.custom.services.wl-clip-persist = {
    enable = lib.mkEnableOption "Keep Wayland clipboard even after programs close";
  };

  config = lib.mkIf cfg.enable {
    systemd.user.services.wl-clip-persist = {
      Install = {
        WantedBy = [ config.wayland.systemd.target ];
      };
      Service = {
        Type = "simple";
        ExecStart = "${pkgs.wl-clip-persist}/bin/wl-clip-persist --clipboard regular --disable-timestamps";
      };
      Unit = {
        Description = "Keep Wayland clipboard even after programs close";
        After = config.wayland.systemd.target;
        PartOf = config.wayland.systemd.target;
      };
    };
  };
}
