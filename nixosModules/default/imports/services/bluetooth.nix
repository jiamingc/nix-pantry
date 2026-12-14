{ config, lib, ... }:
let
  cfg = config.custom.services.bluetooth;
in
{
  options.custom.services.bluetooth = {
    enable = lib.mkEnableOption "Enable Bluetooth";
  };

  config = lib.mkIf cfg.enable {
    hardware.bluetooth.enable = true;
    services.blueman.enable = true;
  };
}
