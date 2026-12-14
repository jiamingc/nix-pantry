{ inputs }:
{ ... }:
{
  imports = [
    inputs.self.nixosModules.flavors.basic
  ];

  nix.optimise.automatic = true;
  nix.gc = {
    options = "--delete-old";
  };

  system.autoUpgrade = {
    dates = "Mon 02:00";
    allowReboot = true;
    runGarbageCollection = true;
  };

  systemd.network.enable = true;
}
