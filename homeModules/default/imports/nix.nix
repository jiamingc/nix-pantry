{ ... }: {
  nix.registry = {
    n.to = {
      type = "indirect";
      id = "nixpkgs";
    };
  };
}
