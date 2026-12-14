{ lib, ... }:
{
  boot.loader = {
    timeout = lib.mkDefault 3;
    efi.canTouchEfiVariables = lib.mkDefault true;
    grub = {
      enable = lib.mkDefault false;
    };
    systemd-boot = {
      editor = false;
    };
  };
}
