{
  config,
  lib,
  ...
}:
{
  config = lib.mkMerge [
    {
      programs.niri = {
        useNautilus = false;
      };
    }
    (lib.mkIf config.programs.niri.enable {
      home-manager.sharedModules = [
        {
          custom.programs.niri = {
            enable = true;
            package = config.programs.niri.package;
          };
        }
      ];
    })
  ];
}
