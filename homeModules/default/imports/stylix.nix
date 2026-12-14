{
  config,
  pkgs,
  lib,
  ...
}:
{
  config = lib.mkMerge [
    {
      stylix = {
        cursor = {
          package = pkgs.catppuccin-cursors.mochaDark;
          name = "catppuccin-mocha-dark-cursors";
          size = 24;
        };
      };
    }
    (lib.mkIf (config.stylix.enable && config.stylix.targets.gtk.enable) {
      dconf.settings = {
        "org/gnome/desktop/interface" = {
          color-scheme = lib.mkForce (
            if config.lib.stylix.colors.variant == "light" then
              "prefer-light"
            else if config.lib.stylix.colors.variant == "dark" then
              "prefer-dark"
            else
              "default"
          );
        };
      };
    })
  ];
}
