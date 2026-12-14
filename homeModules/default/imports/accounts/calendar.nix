{ config, lib, ... }:
{
  accounts.calendar = {
    basePath = "${config.xdg.dataHome}/calendar";
  };

  systemd.user.tmpfiles.rules = lib.mapAttrsToList (
    name: account: "d '${account.local.path}'"
  ) config.accounts.calendar.accounts;
}
