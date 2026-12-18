{ writeShellApplication }:
writeShellApplication {
  name = "nixos-rebuild-local";
  text = ''
    declare -a overrideArgs=()

    if [[ -d "$HOME/projects/nix-pantry" ]]; then
      overrideArgs+=(--override-input base "$HOME/projects/nix-pantry")
    fi

    exec nixos-rebuild switch --flake "$HOME/projects/workstation-nixos-configs" --sudo "''${overrideArgs[@]}" "$@"
  '';
}
