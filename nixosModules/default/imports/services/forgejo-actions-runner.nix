{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.services.forgejo-actions-runner;
in
{
  options.custom.services.forgejo-actions-runner = {
    enable = lib.mkEnableOption "Enable forgejo actions runner";
  };

  config = lib.mkIf cfg.enable {
    services.gitea-actions-runner = {
      package = pkgs.forgejo-runner;
      instances.default = {
        enable = true;
        name = config.networking.hostName;
        labels = [ "docker:docker://ghcr.io/catthehacker/ubuntu:act-22.04" ];
        url = config.services.forgejo.settings.server.ROOT_URL;
        settings =
          let
            certsFile = config.environment.etc."ssl/certs/ca-certificates.crt".source;
          in
          {
            container = {
              valid_volumes = [
                certsFile
              ];
              options = "--volume=${certsFile}:/etc/ssl/certs/ca-certificates.crt:ro";
            };
          };
      };
    };
  };
}
