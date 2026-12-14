{ inputs }:
{
  ...
}:
{
  imports = [
    inputs.stylix.homeModules.stylix
  ];

  targets.genericLinux.enable = true;
}
