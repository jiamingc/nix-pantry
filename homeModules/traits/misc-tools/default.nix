{ inputs }:
{ pkgs, ... }:
{
  custom.programs = {
    android-tools.enable = true;
  };

  home.packages = with pkgs; [
    sqlite
    jwt-cli
    curlconverter
    libgourou
  ];
}
