{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.programs.networkmanager-dmenu;
  settingsFormat = pkgs.formats.ini { };
in
{
  options.custom.programs.networkmanager-dmenu = {
    enable = lib.mkEnableOption "NetworkManager interface made with dmenu";
    package = lib.mkPackageOption pkgs "networkmanager_dmenu" { };
    settings = lib.mkOption {
      type = settingsFormat.type;
      description = "Settings";
    };
  };
  config = lib.mkMerge [
    {
      custom.programs.networkmanager-dmenu.settings = {
        dmenu = {
          dmenu_command = "${lib.getExe config.programs.fuzzel.package} --width 60 --font ${config.stylix.fonts.monospace.name}";
          active_chars = "󰁔";
          wifi_icons = "󰤯󰤟󰤢󰤥󰤨";
          format = "{name:<{max_len_name}s}  {sec:<{max_len_sec}s} {icon:>4}";
        };

        dmenu_passphrase = {
          obscure = true;
        };

        editor = {
          terminal = lib.getExe pkgs.foot;
        };
      };
    }
    (lib.mkIf cfg.enable {
      home.packages = [ cfg.package ];
      xdg.configFile."networkmanager-dmenu/config.ini".source =
        settingsFormat.generate "networkmanager-dmenu-config.ini" cfg.settings;
    })
  ];
}
