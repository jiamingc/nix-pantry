{ inputs }:
{ pkgs, ... }:
{
  programs = {
    jujutsu.enable = true;
    direnv.enable = true;
  };

  home.packages = with pkgs; [
    xh
    (python3.withPackages (
      ps: with ps; [
        requests
      ]
    ))
    eternal-terminal
  ];
}
