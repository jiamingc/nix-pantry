{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.programs.waybar;
in
lib.mkMerge [
  {
    programs.waybar = {
      settings = [
        {
          position = "left";
          layer = "top";
          width = 32;
          spacing = 2;
          margin = "2 0 2 2";

          modules-left = [
            "niri/workspaces"
          ];
          "niri/workspaces" = {
            format-icons = {
              default = "";
              urgent = "󱈸";
            };
            format = "{icon}";
            justify = "center";
            display-condition = "keep-named";
          };

          modules-center = [
          ];

          modules-right = [
            "group/tray"
            "group/hardware"
            "clock"
          ];

          "group/tray" = {
            orientation = "inherit";
            drawer = {
              transition-duration = 250;
              transition-left-to-right = false;
            };
            modules = [
              "custom/tray-icon"
              "tray"
            ];
          };
          "custom/tray-icon" = {
            format = "󱊖";
            justify = "center";
            tooltip = false;
          };
          tray = {
            reverse-direction = true;
          };

          "group/hardware" = {
            orientation = "inherit";
            modules = [
              "idle_inhibitor"
              "backlight"
              "wireplumber"
              "network"
              "battery"
            ];
          };
          idle_inhibitor = {
            format-icons = {
              "activated" = "󰅶";
              "deactivated" = "󰒲";
            };
            format = "{icon}";
            justify = "center";
            timeout = 30.0;
          };
          backlight = {
            format-icons = [
              "󰃚"
              "󰃛"
              "󰃜"
              "󰃝"
              "󰃞"
              "󰃟"
              "󰃠"
            ];
            format = "{icon}";
            justify = "center";
            tooltip-format = "{percent}%";
          };
          wireplumber = {
            format-icons = [
              "󰕿"
              "󰖀"
              "󰕾"
            ];
            format = "{icon}";
            format-muted = "󰖁";
            justify = "center";
            tooltip-format = "{volume}% | {node_name}";
            on-double-click = "${pkgs.pavucontrol}/bin/pavucontrol";
          };
          network = {
            format-icons = {
              ethernet = "󰈁";
              wifi = [
                "󰤯"
                "󰤟"
                "󰤢"
                "󰤨"
              ];
              linked = [
                "󰤯"
                "󰤟"
                "󰤢"
                "󰤨"
              ];
              disabled = "󰀝";
              disconnected = "󰌙";
            };
            format = "{icon}";
            justify = "center";
            tooltip-format-wifi = "{essid} | {ipaddr} | {signalStrength}%";
            tooltip-format-ethernet = "{ifname} | {ipaddr}";
            tooltip-format-linked = "{essid} | {signalStrength}%";
            tooltip-format-disabled = "disabled";
            tooltip-format-disconnected = "disconnected";
            on-double-click = "${pkgs.foot}/bin/foot -- iwctl";
          };
          battery = {
            format-icons = {
              default = [
                "󰂎"
                "󰁺"
                "󰁻"
                "󰁼"
                "󰁽"
                "󰁾"
                "󰁿"
                "󰂀"
                "󰂁"
                "󰂂"
                "󰁹"
              ];
              charging = [
                "󰢟"
                "󰢜"
                "󰂆"
                "󰂇"
                "󰂈"
                "󰢝"
                "󰂉"
                "󰢞"
                "󰂊"
                "󰂋"
                "󰂅"
              ];
              full = "󰂄";
            };
            format = "{icon}";
            justify = "center";
            tooltip-format = "{capacity}% | {time} until empty";
            tooltip-format-charging = "{capacity}% | {time} until full";
            tooltip-format-full = "{capacity}%";
          };

          clock = {
            interval = 1;
            format = "<span font_features='tnum'>{:%H\n%M}</span>";
            format-alt = "<span font_features='tnum'>{:%H\n%M\n%S}</span>";
            justify = "center";
            calendar = {
              mode = "month";
              mode-mon-col = 3;
              weeks-pos = "left";
              format = {
                months = "<b><u>{}</u></b>";
                weeks = "<b>{:%V}</b>";
                weekdays = "<b>{}</b>";
                today = "<span bgcolor='${config.lib.stylix.colors.withHashtag.base05}' fgcolor='${config.lib.stylix.colors.withHashtag.base00}'>{}</span>";
              };
            };
            actions = {
              on-click-right = "mode";
            };
            tooltip-format = "<tt>{calendar}</tt>";
          };
        }
      ];
      style = lib.mkAfter ''
        button {
          border: none;
          border-radius: 0;
          padding: 0;
        }

        button:hover {
          box-shadow: inherit;
          text-shadow: inherit;
          background: none;
          transition: none;
        }

        tooltip {
          background: @base00;
          border: 1px solid @base07;
          border-radius: 0;
        }

        tooltip label {
          color: @base05;
          text-shadow: none;
          padding: 0;
        }

        window#waybar {
          background-color: transparent;
        }

        window#waybar > box > box > widget {
          background-color: @base00;
          border: 1px solid @base07;
        }

        #taskbar button {
          margin: 1px;
        }

        #taskbar button:not(.active) {
          opacity: .5;
        }

        #hardware {
          padding: 4px 0 4px;
        }

        #tray {
          padding: 4px 0 4px;
        }

        #clock {
          padding: 2px 0 2px;
        }

        #workspaces {
          padding: 2px 0 2px;
        }

        #workspaces button {
          color: @base04;
          min-height: 0;
        }

        #workspaces button.focused {
          color: @base05;
        }

        /* workarounds for box direction issue */
        #workspaces button label {
          min-width: 32px;
        }

        #custom-tray-icon {
          min-width: 32px;
        }
      '';
      systemd = {
        enable = true;
        # enableInspect = true;
      };
    };

    stylix.targets.waybar = {
      addCss = false;
      font = "sansSerif";
    };
  }
  (lib.mkIf cfg.enable {
    stylix.targets.waybar.enable = true;
  })
]
