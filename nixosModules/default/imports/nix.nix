{ options, lib, ... }:
{
  nixpkgs.config = lib.mkIf (!options.nixpkgs.pkgs.isDefined) {
    allowUnfree = true;
  };

  nix.settings = {
    trusted-users = [ "@wheel" ];
    experimental-features = [
      "nix-command"
      "flakes"
    ];
  };

  nix.optimise = {
    dates = [
      "Mon 05:00"
    ];
  };
}
