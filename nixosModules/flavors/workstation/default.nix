{ inputs }:
{
  pkgs,
  ...
}:
{
  imports = [
    inputs.self.nixosModules.flavors.basic
  ];

  boot.loader.systemd-boot.enable = true;
  networking.networkmanager.enable = true;

  nix.gc = {
    options = "--delete-older-than 30d";
  };

  system.autoUpgrade = {
    enable = true;
    dates = "Mon 02:00";
    runGarbageCollection = true;
  };
  nix.optimise.automatic = true;

  security.polkit.enable = true;

  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };

  programs = {
    niri.enable = true;
    chromium.enable = true;
    nix-ld.enable = true;
  };

  services = {
    tailscale.enable = true;
    displayManager.ly.enable = true;
    pipewire.enable = true;
    printing.enable = true;
  };

  custom.services = {
    bluetooth.enable = true;
  };

  fonts = {
    packages = with pkgs; [
      nerd-fonts.symbols-only
    ];
    enableDefaultPackages = true;
  };

  stylix.targets = {
    fontconfig.enable = true;
    font-packages.enable = true;
    gtk.enable = true;
    # disable because this breaks OpenCloud
    # qt.enable = true;
  };

  home-manager.users.primary = {
    imports = [
      inputs.self.homeModules.traits.workstation
      inputs.self.homeModules.traits.dev-tools
    ];
  };
}
