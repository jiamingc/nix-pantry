{ config, lib, ... }:
let
  cfg = config.programs.bat;
in
{
  stylix.targets.bat.enable = cfg.enable;
}
