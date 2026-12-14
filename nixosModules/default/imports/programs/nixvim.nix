{
  config,
  lib,
  ...
}:
let
  cfg = config.programs.nixvim;
in
lib.mkMerge [
  {
    programs.nixvim = {
      nixpkgs.useGlobalPackages = true;
    };
  }
  (lib.mkIf cfg.enable {
    environment.variables = {
      EDITOR = "nvim";
      VISUAL = "nvim";
    };
  })
]
