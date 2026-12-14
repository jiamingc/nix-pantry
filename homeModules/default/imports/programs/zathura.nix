{ config, lib, ... }:
let
  cfg = config.programs.zathura;
in
lib.mkMerge [
  {
    programs.zathura = {
      options = {
        selection-clipboard = "clipboard";
        open-first-page = true;
        recolor-keephue = true;
      };
    };
  }
  (lib.mkIf cfg.enable {
    xdg.mimeApps.defaultApplications = lib.mkMerge [
      (lib.genAttrs [
        "application/pdf"
        "application/oxps"
        "application/epub+zip"
        "application/x-fictionbook"
      ] (_: "org.pwmt.zathura-pdf-mupdf.desktop"))
      (lib.genAttrs [
        "image/vnd.djvu"
        "image/vnd.djvu+multipage"
      ] (_: "org.pwmt.zathura-djvu.desktop"))
      (lib.genAttrs [
        "application/postscript"
        "application/eps"
        "application/x-eps"
        "image/eps"
        "image/x-eps"
      ] (_: "org.pwmt.zathura-ps.desktop"))
    ];
    stylix.targets.zathura.enable = true;
  })
]
