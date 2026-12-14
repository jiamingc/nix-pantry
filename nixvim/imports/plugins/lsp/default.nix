{ pkgs, lib, ... }:
{
  plugins.lsp = {
    enable = true;
    servers = {
      rust_analyzer.enable = true;
      ty.enable = true;
      ruff.enable = true;
      ts_ls.enable = true;
      svelte.enable = true;
      nixd.enable = true;
      markdown_oxide.enable = true;
      gdscript.enable = true;
      just.enable = true;
    };
    inlayHints = true;
    onAttach = ''
      if client:supports_method('textDocument/formatting') then
        local augroup = vim.api.nvim_create_augroup('lsp.onAttach', { clear = false })
        vim.api.nvim_clear_autocmds({ group = augroup, buffer = bufnr })

        vim.api.nvim_create_autocmd('BufWritePre', {
          group = augroup,
          buffer = bufnr,
          callback = function()
            vim.lsp.buf.format({ async = false })
          end,
        })
      end

      if client:supports_method('textDocument/completion') then
        vim.lsp.completion.enable(true, client.id, bufnr, { autotrigger = true })
      end
    '';
    keymaps = {
      extra = [
        {
          mode = "n";
          key = "<c-k>";
          action = lib.nixvim.mkRaw "vim.diagnostic.open_float";
          options = {
            silent = true;
            desc = "Show diagnostics in a floating window";
          };
        }
        {
          mode = "n";
          key = "<leader>cf";
          action = lib.nixvim.mkRaw ''
            function()
              vim.lsp.buf.format { async = true }
            end
          '';
          options = {
            silent = true;
            desc = "Format buffer";
          };
        }
      ];
    };
  };

  plugins.which-key.settings.spec = [
    {
      __unkeyed-1 = "<leader>c";
      group = "LSP actions";
    }
  ];
}
