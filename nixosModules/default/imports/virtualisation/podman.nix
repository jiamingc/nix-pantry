{ config, lib, ... }:
let
  cfg = config.virtualisation.podman;
in
lib.mkMerge [
  {
  }
  (lib.mkIf cfg.enable {
    users.users.primary.extraGroups = [
      "podman"
    ];
  })
]
