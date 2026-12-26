{ inputs }:
{ pkgs, ... }:
{
  services.tailscale.enable = true;
  environment.systemPackages = with pkgs; [ ssh-to-age ];

  users.users.primary.initialPassword = "bootstrap";
}
