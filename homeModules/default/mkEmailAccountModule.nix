{ lib }: module: {
  options.accounts.email.accounts = lib.mkOption {
    type = lib.types.attrsOf (lib.types.submodule module);
  };
}
