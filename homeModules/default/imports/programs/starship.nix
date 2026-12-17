{ config, lib, ... }:
let
  cfg = config.programs.starship;
in
lib.mkMerge [
  {
    programs.starship = {
      settings = {
        format = lib.concatStrings [
          "$username"
          "$hostname"
          "$localip"
          "$shlvl"
          "$directory"
          "$character"
        ];
        right_format = lib.concatStrings [
          "$vcs"

          "$nix_shell"
          "$mise"

          "$container"
          "$netns"

          "$aws"
          "$gcloud"
          "$openstack"
          "$azure"
          "$scaleway"

          "$cmd_duration"
          "$jobs"
        ];
        add_newline = false;

        line_break.disabled = true;
        battery.disabled = true;

        shlvl = {
          disabled = false;
          symbol = "󰌨 ";
        };

        directory = {
          format = "[$read_only]($read_only_style)[$path]($style) ";
          read_only = "󰌾 ";
          truncation_length = 2;
          fish_style_pwd_dir_length = 1;
        };

        nodejs = {
          symbol = "󰎙 ";
          version_format = "\${major}.\${minor}";
        };

        gcloud.disabled = true;
        aws.disabled = true;
        azure.disabled = true;

        nix_shell = {
          format = "via [$symbol$state]($style) ";
          symbol = "󱄅 ";
          impure_msg = "";
          pure_msg = "pure";
          unknown_msg = "unknown";
        };

        vcs = {
          order = [
            "jj"
            "git"
          ];
        };
      };
    };
  }
  (lib.mkIf cfg.enable {
    stylix.targets.starship.enable = true;
  })
]
