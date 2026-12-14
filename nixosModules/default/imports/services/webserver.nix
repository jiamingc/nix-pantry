{
  config,
  options,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.services.webserver;
in
{
  options.custom.services.webserver = {
    enable = lib.mkEnableOption "Enable Caddy reverse proxy";
    package = lib.mkPackageOption pkgs "caddy" { };
    domainSuffix = lib.mkOption {
      type = lib.types.str;
      description = "Suffix";
    };
    virtualHosts = lib.mkOption {
      type = options.services.caddy.virtualHosts.type;
      default = { };
      description = "Caddy site blocks";
    };
    tlsType = lib.mkOption {
      type = lib.types.enum [
        "internal"
        "porkbun"
      ];
      default = "internal";
      description = "How Caddy should generate tls certificates";
    };
    environmentFiles = lib.mkOption {
      type = lib.types.listOf lib.types.path;
      default = [ ];
      description = "Environment files for caddy";
    };
  };

  config = lib.mkMerge [
    {
      services.caddy = {
        package = cfg.package;
        virtualHosts = builtins.mapAttrs (
          name: siteConfig:
          siteConfig
          // {
            hostName = "${name}.${cfg.domainSuffix}";
          }
        ) cfg.virtualHosts;
      };
    }
    (lib.mkIf cfg.enable {
      services.caddy.enable = true;
      networking.firewall.allowedTCPPorts = [
        80
        443
      ];
      systemd.services.caddy.serviceConfig.EnvironmentFile = cfg.environmentFiles;
    })
    (lib.mkIf (cfg.tlsType == "internal") {
      services.caddy.globalConfig = ''
        local_certs
      '';
    })
    (lib.mkIf (cfg.tlsType == "porkbun") {
      services.caddy.globalConfig = ''
        acme_dns porkbun {
          api_key {env.PORKBUN_API_KEY}
          api_secret_key {env.PORKBUN_API_SECRET_KEY}
        }

        cert_issuer acme {
          resolvers 1.1.1.1 1.0.0.1
        }
      '';
    })
  ];
}
