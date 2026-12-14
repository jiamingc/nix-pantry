{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.programs.dive;
  settingsFormat = pkgs.formats.yaml { };
in
{
  options.custom.programs.dive = {
    enable = lib.mkEnableOption "A tool for exploring a Docker image";
    package = lib.mkPackageOption pkgs "dive" { };
    settings = lib.mkOption {
      type = settingsFormat.type;
      description = "Settings written to the config file";
      default = {
        source = "podman";
        container-engine = "podman";
      };
    };
  };
  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];
    xdg.configFile."dive/config.yaml".source = settingsFormat.generate "dive-config.yaml" cfg.settings;
  };
}
