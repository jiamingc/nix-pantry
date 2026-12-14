{ config, lib, ... }:
{
  programs.jujutsu = {
    settings = {
      user = {
        name = lib.mkDefault config.programs.git.settings.user.name;
        email = lib.mkDefault config.programs.git.settings.user.email;
      };
      ui = {
        default-command = "status";
        movement = {
          edit = true;
        };
      };
    };
  };
}
