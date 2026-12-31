{
  config,
  lib,
  pkgs,
  ...
}:
let
  ini = pkgs.formats.ini {
    listToValue = lib.concatStringsSep ", ";
  };

  scheme = ini.generate "stylix-qtct.conf" {
    # Ordered by value of QPalette::ColorRole enum: https://doc.qt.io/qt-6/qpalette.html#ColorRole-enum
    ColorScheme = with config.lib.stylix.colors.withHashtag; {
      active_colors = [
        base05 # WindowText
        base02 # Button
        base03 # Light
        base02 # Midlight
        base00 # Dark
        base02 # Mid
        base05 # Text
        base07 # BrightText
        base05 # ButtonText
        base01 # Base
        base00 # Window
        base00 # Shadow
        base0D # Highlight
        base00 # HighlightedText
        base0D # Link
        base0E # LinkVisited
        base00 # AlternateBase
        base00 # NoRole
        base01 # ToolTipBase
        base05 # ToolTipText
        base04 # PlaceholderText
      ];

      inactive_colors = [
        base05 # WindowText
        base02 # Button
        base03 # Light
        base02 # Midlight
        base00 # Dark
        base02 # Mid
        base05 # Text
        base07 # BrightText
        base05 # ButtonText
        base01 # Base
        base00 # Window
        base00 # Shadow
        base0D # Highlight
        base00 # HighlightedText
        base0D # Link
        base0E # LinkVisited
        base00 # AlternateBase
        base00 # NoRole
        base01 # ToolTipBase
        base05 # ToolTipText
        base04 # PlaceholderText
      ];

      disabled_colors = [
        base03 # WindowText
        base02 # Button
        base03 # Light
        base02 # Midlight
        base00 # Dark
        base02 # Mid
        base03 # Text
        base07 # BrightText
        base03 # ButtonText
        base01 # Base
        base00 # Window
        base00 # Shadow
        base02 # Highlight
        base04 # HighlightedText
        base0D # Link
        base0E # LinkVisited
        base00 # AlternateBase
        base00 # NoRole
        base01 # ToolTipBase
        base05 # ToolTipText
        base04 # PlaceholderText
      ];
    };
  };
in
{
  options.warnings = lib.mkOption {
    apply = lib.filter (
      warning:
      warning
      != "stylix: qt: Changing `config.qt.style` is unsupported and may result in breakage! Use with caution!"
    );
  };

  config = lib.mkIf (config.stylix.enable && config.stylix.targets.qt.enable) {
    qt = {
      style.name = lib.mkForce "Fusion";
      qt5ctSettings.Appearance.color_scheme_path = "${scheme}";
      qt6ctSettings.Appearance.color_scheme_path = "${scheme}";
    };
  };
}
