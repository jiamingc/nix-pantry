{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.services.mako;
in
lib.mkMerge [
  {
    services.mako = {
      settings = {
        margin = "-1,0";
        padding = "4";
        outer-margin = 4;
        border-size = 1;
        width = 256;
        default-timeout = 60000;

        on-notify = "exec ${lib.getExe pkgs.libcanberra-gtk3} --id=message";
        on-button-middle = "exec makoctl menu -n \"$id\" -- ${lib.getExe pkgs.fuzzel} --dmenu --prompt 'Notification Action> '";

        "app-name=\"OpenCloud Desktop\"" = {
          ignore-timeout = 1;
        };

        "app-name=\"OpenCloud\"" = {
          ignore-timeout = 1;
        };

        "app-name=\"OpenCloud Desktop\" summary=\"Sync Activity\"" = {
          invisible = 1;
          on-notify = "none";
        };

        "app-name=\"OpenCloud\" summary=\"Sync Activity\"" = {
          invisible = 1;
          on-notify = "none";
        };

        "urgency=low" = {
          on-notify = "none";
        };
      };
    };
  }
  (lib.mkIf cfg.enable {
    stylix.targets.mako.enable = true;
  })
]
