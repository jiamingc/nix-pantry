{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.programs.discord;
in
lib.mkMerge [
  {
    programs.discord = {
      settings = {
        SKIP_HOST_UPDATE = true;
        DANGEROUS_ENABLE_DEVTOOLS_ONLY_ENABLE_IF_YOU_KNOW_WHAT_YOURE_DOING = true;
      };
    };
  }
  (lib.mkIf cfg.enable (
    let
      configDir =
        if pkgs.stdenv.hostPlatform.isDarwin then "Library/Application Support" else config.xdg.configHome;
    in
    {
      # Workaround for discord modifying its own settings files
      home.file."${configDir}/${cfg.configName}/settings.json".force = true;
    }
  ))
]
