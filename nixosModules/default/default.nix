{ inputs }:
{
  pkgs,
  lib,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
    inputs.stylix.nixosModules.stylix
    inputs.nixvim.nixosModules.nixvim
  ]
  ++ (lib.fileset.toList (lib.fileset.fileFilter (file: file.hasExt "nix") ./imports));

  nixpkgs.overlays = [
    inputs.search-router.overlays.default
  ]
  ++ lib.attrValues inputs.self.overlays;

  home-manager.sharedModules = [ inputs.self.homeModules.default ];
  programs.nixvim.imports = [ (import ../../nixvim) ];

  stylix.enable = true;

  networking.firewall.enable = true;
  services.resolved.enable = true;

  environment.systemPackages = with pkgs; [
    foot.terminfo
  ];
}
