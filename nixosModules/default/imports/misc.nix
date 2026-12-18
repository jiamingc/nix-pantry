{ lib, ... }:
{
  console.useXkbConfig = true;
  services.xserver.xkb.options = "ctrl:nocaps";

  i18n = {
    defaultLocale = "en_US.UTF-8";
    extraLocaleSettings = {
      LC_TIME = "en_DK.UTF-8";
    };
  };

  # Remove default aliases and define them with Home Manger instead
  environment.shellAliases = {
    l = null;
    ll = null;
    ls = null;
  };

  services.logind = {
    settings = {
      Login = {
        HandleLidSwitch = "sleep";
        HandlePowerKey = "ignore";
        HandlePowerKeyLongPress = "poweroff";
      };
    };
  };

  systemd.sleep.settings.Sleep = {
    HibernateDelaySec = "24h";
    HibernateOnACPower = false;
  };

  # Let swaylock try password before fingerprint
  security.pam.services.swaylock.rules.auth.fprintd.order = 11800;

  # Require password for first login
  security.pam.services.login.rules.auth.fprintd.enable = lib.mkForce false;
}
