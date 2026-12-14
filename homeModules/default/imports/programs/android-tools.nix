{
  config,
  pkgs,
  lib,
  ...
}:

let
  cfg = config.custom.programs.android-tools;
in
{
  options.custom.programs.android-tools = {
    enable = lib.mkEnableOption "Android tools";
    package = lib.mkPackageOption pkgs "android-tools" { };
  };
  config = lib.mkIf cfg.enable {
    home.packages = [ cfg.package ];
    home.sessionVariables = {
      "ANDROID_USER_HOME" = "${config.xdg.dataHome}/android";
    };
  };
}
