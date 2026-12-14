{ pkgs, ... }:
{
  plugins.treesitter = {
    enable = true;
    folding = {
      enable = true;
    };
    settings = {
      highlight = {
        enable = true;
      };
    };
  };

  plugins.ts-autotag = {
    enable = true;
  };
}
