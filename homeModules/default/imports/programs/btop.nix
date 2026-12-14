{ config, lib, ... }:
let
  cfg = config.programs.btop;
in
{
  stylix.targets.btop.enable = cfg.enable;
}
