{
  config,
  pkgs,
  lib,
  ...
}:
{
  programs.aerc = {
    extraConfig = {
      general = {
        default-save-path = config.xdg.userDirs.download;
        unsafe-accounts-conf = true;
        default-menu-cmd = "${pkgs.fzf}/bin/fzf";
      };
      ui = {
        mouse-enabled = true;
        fuzzy-complete = true;
      };
      viewer = {
        # cha does not handle OSC 8
        # pager = "cha --type text/x-ansi";
        html-inline-images = true;
      };
      compose = {
        file-picker-cmd = "${pkgs.fzf}/bin/fzf --multi --query=%s";
      };
      filters = {
        "text/plain" = "colorize";
        "text/html" = "! ${lib.getExe config.programs.chawan.package} --type \"$AERC_MIME_TYPE\"";
        "text/calendar" = "calendar";
        "message/delivery-status" = "colorize";
        "message/rfc822" = "colorize";
      };
    };
    extraBinds = {
      "global" = {
        "<c-,>" = ":prev-tab<enter>";
        "<c-.>" = ":next-tab<enter>";
        "?" = ":help keys<enter>";
      };
      "messages" = {
        "<c-w>q" = ":quit<enter>";

        "j" = ":next<enter>";
        "<c-d>" = ":next 50%<enter>";
        "k" = ":prev<enter>";
        "<c-u>" = ":prev 50%<enter>";

        "<c-j>" = ":next-folder<enter>";
        "<c-k>" = ":prev-folder<enter>";
        "<c-h>" = ":collapse-folder<enter>";
        "<c-l>" = ":expand-folder<enter>";

        "<enter>" = ":view<enter>";
        "A" = ":archive flat<enter>";

        "C" = ":compose<enter>";

        "/" = ":search<space>";
        "n" = ":next-result<enter>";
        "N" = ":prev-result<enter>";
      };
      "messages:folder=Drafts" = {
        "<enter>" = ":recall<enter>";
      };
      "view" = {
        "<c-w>q" = ":close<enter>";
        "<c-l>" = ":open-link<space>";

        "<c-i>" = ":toggle-key-passthrough<enter>";
        "<c-j>" = ":next-part<enter>";
        "<c-k>" = ":prev-part<enter>";
      };
      "view::passthrough" = {
        "$noinherit" = true;
        "$ex" = "<c-x>";
        "<esc>" = ":toggle-key-passthrough<enter>";
      };
      "compose" = {
        "$noinherit" = true;
        "$ex" = "<c-x>";
        "$complete" = "<c-o>";
        "<c-k>" = ":prev-field<enter>";
        "<c-j>" = ":next-field<enter>";

        "<c-h>" = ":switch-account -p<enter>";
        "<c-l>" = ":switch-account -n<enter>";
      };
      "compose::editor" = {
        "$noinherit" = true;
        "$ex" = "<c-x>";

        "<c-k>" = ":prev-field<enter>";
        "<c-j>" = ":next-field<enter>";
      };
      "compose::review" = {
        "y" = ":send<enter> # Send";
        "n" = ":abort<enter> # Abort";
        "v" = ":preview<enter> # Preview Message";
        "p" = ":postpone<enter> # Postpone";
        "e" = ":edit<enter> # Edit";
        "a" = ":attach<space> # Add attachment";
        "d" = ":detach<space> # Remove attachment";
      };
      "terminal" = {
        "$noinherit" = true;
        "$ex" = "<c-x>";
      };
    };

    stylesets = {
      default = {
        global = {
          "*.selected.fg" = 0;
        };
      };
    };
  };
}
