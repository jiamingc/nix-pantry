{ inputs }:
{ ... }:
{
  imports = [
    inputs.self.nixosModules.flavors.workstation
  ];

  # Let me manually manage the timezone through timedatectl
  time.timeZone = null;

  # Enable connectivity check
  networking.networkmanager.settings.connectivity.enabled = true;
}
