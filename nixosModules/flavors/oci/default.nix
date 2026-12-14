{ inputs }:
{ modulesPath, ... }:
{
  imports = [
    inputs.self.nixosModules.flavors.server
    "${modulesPath}/virtualisation/oci-image.nix"
  ];

  boot.loader.grub.enable = true;
  boot.loader.grub.configurationLimit = 0; # Prevent storing old generations
}
