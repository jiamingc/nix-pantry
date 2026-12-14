{
  config,
  pkgs,
  lib,
  ...
}:
{
  programs.claude-code = {
    configDir = "${config.xdg.configHome}/claude";
    settings = {
      theme = "auto";

      feedbackSurveyRate = 0;
      feedbackDrafts = "off";

      timeFormat = "24-hour";
      promptSuggestionEnabled = false;
      respondToBashCommands = false;
      fastModePerSessionOptIn = true;
      skipAutoPermissionPrompt = true;
      showThinkingSummaries = true;

      enableArtifact = false;
      includeGitInstructions = false;

      attribution = {
        commit = "";
        pr = "";
        sessionUrl = false;
      };

      statusLine = {
        type = "command";
        command =
          let

            claude-statusline = pkgs.writeShellApplication {
              name = "claude-statusline";
              runtimeInputs = with pkgs; [
                jq
                jujutsu
                hostname
                coreutils
              ];
              text = ''
                # Terminal formatting
                RESET=$'\e[0m'
                DIM=$'\e[2m'
                RED=$'\e[31m'
                GREEN=$'\e[32m'
                YELLOW=$'\e[33m'
                SEP="''${DIM} · ''${RESET}"

                input=$(cat)

                root=$(jq -r '.workspace.project_dir' <<<"$input")
                cd "$root" || exit

                sections=()

                sections+=("$(hostname -s)")
                sections+=("''${root/#$HOME/\~}")

                if jj root --ignore-working-copy >/dev/null 2>&1; then
                  jjlog() { jj --ignore-working-copy --color=never log --no-graph "$@"; }
                  heads='heads(::@ & bookmarks())'
                  names=$(jjlog -r "$heads" -T 'local_bookmarks.map(|b| b.name()).join("|") ++ "\n"' | paste -sd'|')
                  if [[ -n $names ]]; then
                    dist=$(jjlog -r "$heads..@" -T '"x\n"' | wc -l)
                    (( dist > 0 )) && names+="+$dist"
                    sections+=("$names")
                  fi
                fi

                sections+=("$(jq -r '.model.display_name' <<<"$input")")

                ctx=$(jq -r '.context_window.used_percentage | floor' <<<"$input")
                if   (( ctx >= 80 )); then color=$RED
                elif (( ctx >= 60 )); then color=$YELLOW
                else                       color=$GREEN
                fi
                sections+=("''${color}ctx ''${ctx}%''${RESET}")

                out=''${sections[0]}
                for s in "''${sections[@]:1}"; do
                  out+="$SEP$s"
                done
                printf '%s\n' "$out"
              '';
            };

          in
          lib.getExe claude-statusline;
        padding = 0;
      };

      env = {
        DISABLE_TELEMETRY = "1";
        DISABLE_AUTOUPDATER = "1";
        DISABLE_ERROR_REPORTING = "1";
        DISABLE_FEEDBACK_COMMAND = "1";
        CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY = "1";
        CLAUDE_CODE_SHELL = lib.getExe pkgs.bash;
      };
    };
  };
}
