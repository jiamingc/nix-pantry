{
  config,
  pkgs,
  lib,
  ...
}:
let
  cfg = config.custom.programs.niri;
  toKDL = lib.hm.generators.toKDL { escapeBackslashes = true; };
in
{
  options.custom.programs.niri = {
    enable = lib.mkEnableOption "Niri config";
    package = lib.mkPackageOption pkgs "niri" { };
    settings = lib.mkOption {
      type = lib.types.serializableValueWith { typeName = "KDL"; };
      description = "KDL settings for Niri";
    };
    notesDir = lib.mkOption {
      type = lib.types.path;
      description = "Directory for notes";
    };
  };

  config = lib.mkMerge [
    {
      custom.programs.niri.settings = {
        input = {
          keyboard = {
            xkb = {
              options = "ctrl:nocaps";
            };
          };
          touchpad = {
            tap = { };
            dwt = { };
            dwtp = { };
            natural-scroll = { };
            scroll-method = "two-finger";
            click-method = "clickfinger";
          };
          mouse = {
            accel-speed = 0;
            accel-profile = "flat";
          };
          workspace-auto-back-and-forth = { };
          disable-power-key-handling = { };
        };
        cursor = {
          hide-after-inactive-ms = 30000;
          hide-when-typing = { };
        };

        layout = {
          gaps = 2;
          background-color = "#181825";
          struts = {
            left = 0;
            right = 0;
            top = 0;
            bottom = 0;
          };
          focus-ring = {
            off = { };
          };
          border = {
            width = 1;
            urgent-color = config.lib.stylix.colors.withHashtag.base09;
            active-color = config.lib.stylix.colors.withHashtag.base07;
            inactive-color = config.lib.stylix.colors.withHashtag.base02;
          };
          tab-indicator = {
            place-within-column = { };
            gap = 2;
            width = 2;
            length = {
              _props = {
                total-proportion = 0.25;
              };
            };
            position = "left";
            gaps-between-tabs = 2;
            corner-radius = 0;
          };
          default-column-width = {
            proportion = 0.5;
          };
          preset-column-widths = {
            _children = [
              { proportion = 1. / 3.; }
              { proportion = 1. / 2.; }
              { proportion = 2. / 3.; }
            ];
          };
          center-focused-column = "on-overflow";
          always-center-single-column = { };
          empty-workspace-above-first = { };
        };

        recent-windows = {
          highlight = {
            urgent-color = config.lib.stylix.colors.withHashtag.base09;
            active-color = config.lib.stylix.colors.withHashtag.base07;
            padding = 8;
          };
          binds = {
            "Super+A".next-window = { };
            "Super+Alt+A".previous-window = { };
          };
        };

        prefer-no-csd = { };
        screenshot-path =
          if isNull config.xdg.userDirs.download then
            null
          else
            "${config.xdg.userDirs.download}/screenshot_%Y-%m-%dT%H:%M:%S.png";
        clipboard = {
          disable-primary = { };
        };
        hotkey-overlay = {
          skip-at-startup = { };
        };
        environment = {
          NIXOS_OZONE_WL = "1";
        };
        gestures = {
          hot-corners = {
            off = { };
          };
        };
        animations = {
          slowdown = 0.5;
        };
        xwayland-satellite = {
          path = lib.getExe pkgs.xwayland-satellite;
        };
        overview = {
          zoom = 0.5;
          backdrop-color = "#11111b";
        };
        binds = {
          "Super+Escape".close-window = { };
          "Super+B".screenshot._props = {
            show-pointer = false;
          };

          "Super+Return".spawn = [
            (lib.getExe pkgs.fuzzel)
            "--hide-before-typing"
          ];
          "Super+Alt+Return".spawn =
            let
              script = pkgs.writeShellScript "niri-find-window" ''
                set -euo pipefail
                id=$(${lib.getExe cfg.package} msg --json windows \
                  | ${lib.getExe pkgs.jq} -r '.[]| "\(.id)\t\(.title) | \(.app_id)"' \
                  | ${lib.getExe pkgs.fuzzel} --dmenu --with-nth=2 --accept-nth=1 --width=60 --prompt='Focus Window> ')
                ${lib.getExe cfg.package} msg action focus-window --id "$id"
              '';
            in
            [ "${script}" ];
          "Super+Alt+Escape".spawn = [ (lib.getExe pkgs.power-menu) ];
          "Super+Minus".spawn = [ (lib.getExe pkgs.foot) ];
          "Super+Equal".spawn =
            let
              script = pkgs.writeShellScript "nvim-notes" ''
                if notes_win_id=$(
                  ${lib.getExe cfg.package} msg --json windows \
                    | ${lib.getExe pkgs.jq} --exit-status '.[] | select(.app_id == "foot-nvim-notes").id'
                ); then
                  ${lib.getExe cfg.package} msg action focus-window --id "$notes_win_id"
                else
                  exec ${lib.getExe pkgs.foot} --app-id=foot-nvim-notes --working-directory="${cfg.notesDir}" -- nvim -- index.md
                fi
              '';
            in
            [ "${script}" ];
          "Super+N".spawn = [
            (lib.getExe config.programs.firefox.finalPackage)
            "--new-window"
          ];
          "Super+Alt+N".spawn = [
            (lib.getExe config.programs.firefox.finalPackage)
            "--private-window"
          ];
          "Super+F12".spawn = [
            (lib.getExe config.custom.programs.networkmanager-dmenu.package)
          ];

          # Audio
          "XF86AudioRaiseVolume".spawn =
            let
              script = pkgs.writeShellScript "raise-volume" ''
                ${lib.getExe' pkgs.wireplumber "wpctl"} set-volume @DEFAULT_AUDIO_SINK@ 5%+ \
                  && ${lib.getExe pkgs.libcanberra-gtk3} --id=audio-volume-change
              '';
            in
            [ "${script}" ];
          "XF86AudioLowerVolume".spawn =
            let
              script = pkgs.writeShellScript "lower-volume" ''
                ${lib.getExe' pkgs.wireplumber "wpctl"} set-volume @DEFAULT_AUDIO_SINK@ 5%- \
                  && ${lib.getExe pkgs.libcanberra-gtk3} --id=audio-volume-change
              '';
            in
            [ "${script}" ];
          "XF86AudioMute".spawn =
            let
              script = pkgs.writeShellScript "mute" ''
                if [[ "$(wpctl get-volume @DEFAULT_AUDIO_SINK@)" != *"[MUTED]" ]]; then
                  ${lib.getExe pkgs.libcanberra-gtk3} --id=device-removed
                fi
                ${lib.getExe' pkgs.wireplumber "wpctl"} set-mute @DEFAULT_AUDIO_SINK@ toggle
                if [[ "$(wpctl get-volume @DEFAULT_AUDIO_SINK@)" != *"[MUTED]" ]]; then
                  ${lib.getExe pkgs.libcanberra-gtk3} --id=device-added
                fi
              '';
            in
            [ "${script}" ];
          "XF86AudioMicMute".spawn =
            let
              script = pkgs.writeShellScript "mic-mute" ''
                ${lib.getExe' pkgs.wireplumber "wpctl"} set-mute @DEFAULT_AUDIO_SOURCE@ toggle
                if [[ "$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@)" == *"[MUTED]" ]]; then
                  ${lib.getExe pkgs.libcanberra-gtk3} --id=device-removed
                else
                  ${lib.getExe pkgs.libcanberra-gtk3} --id=device-added
                fi
              '';
            in
            [ "${script}" ];

          # Backlight
          "XF86MonBrightnessUp".spawn = [
            (lib.getExe pkgs.brightnessctl)
            "set"
            "5%+"
          ];
          "XF86MonBrightnessDown".spawn = [
            (lib.getExe pkgs.brightnessctl)
            "set"
            "5%-"
          ];

          # Notifications
          "Super+Backslash".spawn = [
            (lib.getExe' pkgs.mako "makoctl")
            "dismiss"
          ];
          "Super+Alt+Backslash".spawn = [
            (lib.getExe' pkgs.mako "makoctl")
            "restore"
          ];
          "Super+Apostrophe".spawn = [
            (lib.getExe' pkgs.mako "makoctl")
            "invoke"
          ];
          "Super+Alt+Apostrophe".spawn = [
            (lib.getExe' pkgs.mako "makoctl")
            "menu"
            "--"
            (lib.getExe pkgs.fuzzel)
            "--dmenu"
            "--prompt"
            "Notification Action> "
          ];

          # Focus
          # Columns in Monitor
          "Super+H".focus-column-left = { };
          "Super+J".focus-workspace-down = { };
          "Super+K".focus-workspace-up = { };
          "Super+L".focus-column-right = { };

          "Super+WheelScrollLeft".focus-column-left = { };
          "Super+WheelScrollDown".focus-workspace-down = { };
          "Super+WheelScrollUp".focus-workspace-up = { };
          "Super+WheelScrollRight".focus-column-right = { };

          # Windows in Workspace
          "Super+Ctrl+H".focus-column-left = { };
          "Super+Ctrl+J".focus-window-down = { };
          "Super+Ctrl+K".focus-window-up = { };
          "Super+Ctrl+L".focus-column-right = { };

          # Monitors
          "Super+Shift+H".focus-monitor-left = { };
          "Super+Shift+J".focus-monitor-down = { };
          "Super+Shift+K".focus-monitor-up = { };
          "Super+Shift+L".focus-monitor-right = { };

          # Move
          # Columns in Monitor
          "Super+Alt+H".move-column-left = { };
          "Super+Alt+J".move-column-to-workspace-down = { };
          "Super+Alt+K".move-column-to-workspace-up = { };
          "Super+Alt+L".move-column-right = { };

          # Windows in Workspace
          "Super+Ctrl+Alt+H".consume-or-expel-window-left = { };
          "Super+Ctrl+Alt+J".move-window-down = { };
          "Super+Ctrl+Alt+K".move-window-up = { };
          "Super+Ctrl+Alt+L".consume-or-expel-window-right = { };

          # Columns between Monitors
          "Super+Shift+Alt+H".move-column-to-monitor-left = { };
          "Super+Shift+Alt+J".move-column-to-monitor-down = { };
          "Super+Shift+Alt+K".move-column-to-monitor-up = { };
          "Super+Shift+Alt+L".move-column-to-monitor-right = { };

          "Super+W".toggle-column-tabbed-display = { };
          "Super+R".switch-focus-between-floating-and-tiling = { };
          "Super+Alt+R".toggle-window-floating = { };
          "Super+E".maximize-column = { };
          "Super+Alt+E".fullscreen-window = { };
          "Super+D".center-column = { };
          "Super+Alt+D".toggle-overview = { };
          "Super+MouseMiddle".toggle-overview = { };

          "Super+Semicolon".switch-preset-column-width = { };
        };
        _children = [
          {
            window-rule = {
              _children = [
                {
                  match._props = {
                    app-id = "^org.kde.polkit-kde-authentication-agent-1$";
                  };
                }
                {
                  match._props = {
                    app-id = "^firefox$";
                    title = "^Picture-in-Picture$";
                  };
                }
                {
                  match._props = {
                    app-id = "^firefox$";
                    title = "^Extension: .* — Mozilla Firefox$";
                  };
                }
              ];
              open-floating = true;
            };
          }
          {
            window-rule = {
              match._props = {
                app-id = "^firefox$";
                title = "^Picture-in-Picture$";
                is-floating = true;
                is-active = false;
              };
              opacity = 0.25;
              draw-border-with-background = false;
            };
          }
          {
            window-rule = {
              match._props = {
                app-id = "^steam_app_\\d+$";
              };
              variable-refresh-rate = true;
            };
          }
          {
            window-rule = {
              match._props = {
                app-id = "^Bitwarden$";
              };
              block-out-from = "screen-capture";
            };
          }
        ];
      };
    }

    (lib.mkIf cfg.enable (
      let
        configFile = pkgs.writeText "config.kdl" (toKDL cfg.settings);
      in
      {
        xdg.configFile."niri/config.kdl".source = configFile;
        home.checks = [
          (pkgs.runCommand "niri-config-validation" { } ''
            ${lib.getExe cfg.package} validate --config ${configFile}
            touch $out
          '')
        ];
      }
    ))
  ];
}
