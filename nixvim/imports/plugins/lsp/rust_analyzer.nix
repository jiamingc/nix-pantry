{ ... }: {
  plugins.lsp.servers.rust_analyzer = {
    installCargo = false;
    installRustc = false;
    settings = {
      assist = {
        preferSelf = true;
      };
      inlayHints = {
        typeHints.enable = false;
      };
    };
  };
}
