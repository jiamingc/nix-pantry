{
  config,
  pkgs,
  lib,
  ...
}:
{
  programs.chawan = {
    # https://chawan.net/doc/cha/config.html
    settings = {
      buffer = {
        images = true;
        history = false;
        # mark-links = true;
      };
      external = {
        download-dir = config.xdg.userDirs.download;
        copy-cmd = lib.getExe' pkgs.wl-clipboard "wl-copy";
        paste-cmd = lib.getExe' pkgs.wl-clipboard "wl-copy";
      };
      page = {
        "gx" = "cmd.custom.openLinkExternal";
        "M-c" = "";
        ":" = "cmd.pager.enterCommand";
      };
      cmd.custom = {
        openLinkExternal = ''
          () => {
            const link = pager.buffer.hoverLink;
            if (link !== "") {
              pager.extern(
                '${lib.getExe' pkgs.coreutils "nohup"} ${lib.getExe' pkgs.xdg-utils "xdg-open"} "$CHA_LINK_URL" &',
                {
                  env: {
                    CHA_LINK_URL: link,
                  },
                  suspend: false,
                },
              );
            }
          }
        '';
      };
    };
  };
}
