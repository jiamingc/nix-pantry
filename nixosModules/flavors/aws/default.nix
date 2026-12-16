{ inputs }:
{
  lib,
  modulesPath,
  pkgs,
  ...
}:
{
  imports = [
    inputs.self.nixosModules.flavors.server
    "${modulesPath}/virtualisation/amazon-image.nix"
  ];

  boot.loader.grub.enable = true;
  boot.loader.efi.canTouchEfiVariables = false;

  services.openssh.settings.PermitRootLogin = lib.mkForce "no";
}
