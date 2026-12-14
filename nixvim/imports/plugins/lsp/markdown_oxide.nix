{ ... }: {
  plugins.lsp.servers.markdown_oxide = {
    settings = {
      capabilities = {
        workspace = {
          didChangeWatchedFiles = {
            dynamicRegistration = true;
          };
        };
      };
    };
    onAttach.function = ''
      vim.api.nvim_create_user_command(
        "Daily",
        function(args)
          local input = args.args

          client:exec_cmd({command="jump", arguments={input}})
        end,
        {desc = 'Open daily note', nargs = "*"}
      )
    '';
  };
}
