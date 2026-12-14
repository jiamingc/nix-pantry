{ config, lib, ... }:
let
  cfg = config.programs.fzf;
in
{
  stylix.targets.fzf.enable = cfg.enable;
}
