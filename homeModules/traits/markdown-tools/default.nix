{ inputs }:
{ pkgs, ... }:
{
  home.packages = with pkgs; [
    marked
    wkhtmltopdf
  ];
}
