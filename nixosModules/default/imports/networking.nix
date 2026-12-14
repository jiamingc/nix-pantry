{
  config,
  pkgs,
  lib,
  ...
}:
lib.mkMerge [
  {
    # networking.useNetworkd is not as well supported https://nixos.wiki/wiki/Systemd-networkd
    networking.useNetworkd = false;
    networking.useDHCP = false;

    systemd.network = {
      wait-online.anyInterface = true;
      networks = {
        "80-ethernet" = {
          matchConfig = {
            Type = "ether";
            Kind = "!*";
          };
          networkConfig = {
            DHCP = "yes";
            IPv6PrivacyExtensions = "kernel";
          };
        };
        "80-wifi-station" = {
          matchConfig = {
            Type = "wlan";
            WLANInterfaceType = "station";
            SSID = "*";
          };
          networkConfig = {
            DHCP = "yes";
            IPv6PrivacyExtensions = "kernel";
          };
        };
      };
    };

    networking.networkmanager = {
      wifi = {
        backend = "iwd";
        macAddress = "stable-ssid";
      };
      dns = "systemd-resolved";
      settings = {
        connection = {
          autoconnect = false;
        };
        connectivity = {
          enabled = lib.mkDefault false;
          uri = "http://nmcheck.gnome.org/check_network_status.txt";
        };
      };
      dispatcherScripts = lib.optional config.networking.networkmanager.settings.connectivity.enabled {
        type = "pre-up";
        source = pkgs.writeShellScript "nm-captive-portal-dispatcher" ''
          ${lib.getExe pkgs.captive-portal-handler}
        '';
      };
    };

    networking.wireless.iwd.settings = {
      General = {
        AddressRandomization = "network";
      };
    };

    services.resolved.settings.Resolve = {
      FallbackDNS = [ ];
    };
  }
  (lib.mkIf config.networking.networkmanager.enable {
    users.users.primary.extraGroups = [
      "networkmanager"
    ];
  })
]
