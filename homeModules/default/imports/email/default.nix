{ lib, ... }:
let
  mkEmailAccountModule = (import ../../mkEmailAccountModule.nix) { inherit lib; };
in
mkEmailAccountModule (
  { config, ... }:
  {
    options = {
      folders = {
        archive = lib.mkOption {
          type = lib.types.nullOr lib.types.str;
          default = null;
          description = ''
            Relative path of the archived mail folder.
          '';
        };
      };
    };
    config = {
      flavor = lib.mkDefault (
        let
          match = builtins.match ".*@([^@]+)" config.address;
          domain = if match == null then "" else builtins.head match;
        in
        if domain == "gmail.com" then "gmail.com" else "plain"
      );

      aerc = {
        enable = lib.mkDefault true;
        extraAccounts = {
          archive = lib.mkDefault config.folders.archive;
        };
        extraBinds = {
          "messages" = {
            "D" = ":move '${config.folders.trash}'<enter>";
          };
          "view" = {
            "D" = ":move '${config.folders.trash}'<enter>";
          };
        };
      };
    };
  }
)
