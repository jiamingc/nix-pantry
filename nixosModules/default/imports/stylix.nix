{
  config,
  pkgs,
  ...
}:
{
  stylix = {
    autoEnable = false;
    base16Scheme = "${pkgs.base16-schemes}/share/themes/catppuccin-mocha.yaml";
    polarity = "dark";
    fonts = {
      sansSerif = {
        package = pkgs.adwaita-fonts;
        name = "Adwaita Sans";
      };
      serif = config.stylix.fonts.sansSerif;
      monospace = {
        package = pkgs.hack-font;
        name = "Hack";
      };
      emoji = {
        package = pkgs.noto-fonts-color-emoji;
        name = "Noto Color Emoji";
      };
      sizes = {
        terminal = 10;
        desktop = 12;
      };
    };
    targets = {
      console.enable = true;
    };
  };
}
