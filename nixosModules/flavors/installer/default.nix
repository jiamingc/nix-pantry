{ inputs }:
{
  config,
  pkgs,
  lib,
  ...
}:
{
  imports = [
    inputs.public.nixosModules.flavors.basic
    "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
  ];

  services.getty.helpLine = lib.mkForce "";

  networking.hostName = "nixos-installer";

  users.users.nixos.enable = false;

  users.users.primary = {
    initialPassword = "bootstrap";
  };

  services.getty.autologinUser = lib.mkForce config.users.users.primary.name;
  services.openssh.settings.PermitRootLogin = lib.mkForce "prohibit-password";

  i18n.defaultLocale = "en_US.UTF-8";
  console = {
    font = "lat0-12";
    useXkbConfig = true;
  };
  services.xserver.xkb.options = "ctrl:nocaps";

  environment.systemPackages = with pkgs; [
    foot.terminfo
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  isoImage.contents = [
  ];
}
