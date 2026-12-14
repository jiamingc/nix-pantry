{ inputs }:
{
  lib,
  modulesPath,
  ...
}:
{
  imports = [
    inputs.self.nixosModules.flavors.server
    "${modulesPath}/virtualisation/google-compute-image.nix"
  ];

  boot.loader.grub.enable = true;

  users.mutableUsers = false; # disables google guest agent accounts daemon
  security.googleOsLogin.enable = lib.mkForce false; # fixes PAM settings preventing ssh
}
