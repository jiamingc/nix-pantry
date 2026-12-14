{ pkgs, lib, ... }:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hmbackup";
  };

  users.users.primary = {
    isNormalUser = true;
    name = lib.mkOverride 900 "user";
    uid = 1000;
    shell = pkgs.zsh;
    extraGroups = [
      "wheel"
    ];
  };
}
