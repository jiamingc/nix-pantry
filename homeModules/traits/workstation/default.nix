{ inputs }:
{
  pkgs,
  ...
}:
{
  programs = {
    foot.enable = true;
    fuzzel.enable = true;
    imv.enable = true;
    mpv.enable = true;
    waybar.enable = true;
    zathura.enable = true;
    firefox.enable = true;
    chromium.enable = true;
    yazi.enable = true;
  };

  custom.programs = {
    networkmanager-dmenu.enable = true;
  };

  services = {
    gnome-keyring.enable = true;
    mako.enable = true;
    mpris-proxy.enable = true;
    wlsunset.enable = true;
    easyeffects.enable = true;
    search-router.enable = true;
  };

  custom.services = {
    idle.enable = true;
  };

  gtk.enable = true;

  stylix.targets = {
    xresources.enable = true;
    gtk.enable = true;
    # disable because this breaks OpenCloud
    # qt.enable = true;
  };

  xdg = {
    enable = true;
    mimeApps.enable = true;
    userDirs.enable = true;
    autostart.enable = true;
  };

  home.packages = with pkgs; [
    crosspipe
    seahorse
    wl-clipboard
    pinta
    wl-mirror
    d-spy
    wdisplays
    pavucontrol
    brightnessctl
  ];

  home.shellAliases = {
    "o" = "xdg-open";
  };
}
