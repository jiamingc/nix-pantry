{ lib, ... }:
{
  programs.git = {
    settings = {
      user = {
        name = lib.mkDefault "_";
        email = lib.mkDefault "_";
      };
    };
  };
}
