{ inputs }:
{
  pkgs,
  lib,
  ...
}:
{
  imports = [
    inputs.self.nixosModules.default
  ];

  boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;

  programs = {
    git.enable = true;
    zsh.enable = true;
    nixvim.enable = true;
  };

  nix.extraOptions = ''
    !include access-tokens.conf
  '';

  environment.systemPackages = with pkgs; [
    foot.terminfo
  ];

  home-manager.users.primary.imports = [
    inputs.self.homeModules.traits.terminal
  ];
}
