{ inputs }:
{
  pkgs,
  ...
}:
{
  programs = {
    aerc.enable = true;
    chawan.enable = true;
    discord.enable = true;
    foot.enable = true;
    fuzzel.enable = true;
    imv.enable = true;
    mpv.enable = true;
    waybar.enable = true;
    zathura.enable = true;
    firefox.enable = true;
    rclone.enable = true;
    chromium.enable = true;
    pimsync.enable = true;
    khal.enable = true;
    yazi.enable = true;
    anki.enable = true;
  };

  custom.programs = {
    signal-desktop.enable = true;
    opencloud-desktop.enable = true;
    networkmanager-dmenu.enable = true;
  };

  services = {
    gnome-keyring.enable = true;
    mako.enable = true;
    mpris-proxy.enable = true;
    wlsunset.enable = true;
    pimsync.enable = true;
    easyeffects.enable = true;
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
    bitwarden-desktop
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
