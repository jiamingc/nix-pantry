{ pkgs, lib, ... }: {
  plugins.lsp.servers.nixd = {
    settings = {
      formatting = {
        command = [ (lib.getExe pkgs.nixfmt) ];
      };
    };
  };
}
