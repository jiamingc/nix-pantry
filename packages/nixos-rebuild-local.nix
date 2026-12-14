{ writeShellApplication }:
writeShellApplication {
  name = "nixos-rebuild-local";
  text = ''
    declare -a overrideArgs=()

    if [[ -d "$HOME/projects/base-nixos-module" ]]; then
      overrideArgs+=(--override-input base "$HOME/projects/base-nixos-module")
    fi

    exec nixos-rebuild switch --flake "$HOME/projects/workstation-nixos-configs" --sudo "''${overrideArgs[@]}" "$@"
  '';
}
