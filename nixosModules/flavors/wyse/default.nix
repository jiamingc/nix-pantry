{ inputs }:
{
  ...
}:
{
  imports = [
    inputs.self.nixosModules.flavors.server
  ];

  boot.loader.systemd-boot.enable = true;
}
