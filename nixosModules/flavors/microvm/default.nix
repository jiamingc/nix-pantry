{ inputs }:
{ config, ... }:
{
  imports = [
    inputs.self.nixosModules.flavors.basic
    inputs.microvm.nixosModules.microvm
  ];

  microvm = {
    writableStoreOverlay = "/nix/.rw-store";
    volumes = [
      {
        image = "home.img";
        label = "home";
        mountPoint = "/home";
        size = 16 * 1024; # 16GB
      }
      {
        image = "var-lib.img";
        label = "var-lib";
        mountPoint = "/var/lib";
        size = 1024; # 1GB
      }
      {
        image = "etc.img";
        label = "etc";
        mountPoint = "/etc";
        size = 1024; # 1GB
      }
    ];
  };

  fileSystems = {
    "/home".neededForBoot = true;
    "/var/lib".neededForBoot = true;
    "/etc".neededForBoot = true;
  };

  services.openssh.enable = true;

  services.getty.autologinUser = config.users.users.primary.name;

  systemd.network.enable = true;
}
