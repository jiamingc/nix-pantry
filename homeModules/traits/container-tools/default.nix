{ inputs }:
{ ... }:
{
  services = {
    podman.enable = true;
  };

  custom.programs = {
    dive.enable = true;
  };
}
