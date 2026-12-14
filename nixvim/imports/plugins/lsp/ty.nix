{ ... }: {
  plugins.lsp.servers.ty = {
    settings = {
      ty = {
        inlayHints = {
          variableTypes = false;
          callArgumentNames = false;
        };
      };
    };
  };
}
