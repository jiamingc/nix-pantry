{
  config,
  lib,
  pkgs,
  ...
}:
{
  plugins.snacks = {
    enable = true;
    settings = {
      bigfile = {
        enabled = true;
      };
      input = {
        enabled = true;
      };
      quickfile = {
        enabled = true;
      };
      scroll = {
        enabled = true;
        animate = {
          easing = "outQuad";
          duration = {
            total = 50;
          };
        };
        animate_repeat = {
          delay = 100;
          easing = "linear";
          duration = {
            total = 25;
          };
        };
      };
      notifier = {
        enabled = true;
      };
      picker = {
        enabled = true;
      };
    };
  };

  plugins.which-key.settings.spec = [
    {
      __unkeyed-1 = "<leader>f";
      group = "Pickers";
    }
  ];

  keymaps = [
    {
      mode = "n";
      key = "<leader>ff";
      action = lib.nixvim.mkRaw ''
        function()
          require("snacks").picker.files({
            cmd = "fd",
            args = { "--type", "directory", "--no-require-git" },
          })
        end
      '';
      options = {
        silent = true;
        desc = "Search file names";
      };
    }
    {
      mode = "n";
      key = "<leader>fg";
      action = lib.nixvim.mkRaw ''
        function()
          require("snacks").picker.grep()
        end
      '';
      options = {
        silent = true;
        desc = "Search file contents";
      };
    }
    {
      mode = "n";
      key = "<leader>fb";
      action = lib.nixvim.mkRaw ''
        function()
          require("snacks").picker.buffers()
        end
      '';
      options = {
        silent = true;
        desc = "Search buffers";
      };
    }
    {
      mode = "n";
      key = "<leader>fh";
      action = lib.nixvim.mkRaw ''
        function()
          require("snacks").picker.help()
        end
      '';
      options = {
        silent = true;
        desc = "Search help tags";
      };
    }
    {
      mode = "n";
      key = "<leader>fe";
      action = lib.nixvim.mkRaw ''
        function()
          require("snacks").picker.diagnostics()
        end
      '';
      options = {
        silent = true;
        desc = "Search diagnostics";
      };
    }

    {
      mode = "n";
      key = "gD";
      action = lib.nixvim.mkRaw "require('snacks').picker.lsp_declarations";
      options = {
        silent = true;
        desc = "Go to declaration";
      };
    }
    {
      mode = "n";
      key = "gd";
      action = lib.nixvim.mkRaw "require('snacks').picker.lsp_definitions";
      options = {
        silent = true;
        desc = "Go to definition";
      };
    }
    {
      mode = "n";
      key = "gri";
      action = lib.nixvim.mkRaw "require('snacks').picker.lsp_implementations";
      options = {
        silent = true;
        desc = "Go to implementation";
      };
    }
    {
      mode = "n";
      key = "grr";
      action = lib.nixvim.mkRaw "require('snacks').picker.lsp_references";
      options = {
        silent = true;
        desc = "Go to reference";
      };
    }
    {
      mode = "n";
      key = "grt";
      action = lib.nixvim.mkRaw "require('snacks').picker.lsp_type_definitions";
      options = {
        silent = true;
        desc = "Go to type definition";
      };
    }
    {
      mode = "n";
      key = "gO";
      action = lib.nixvim.mkRaw "require('snacks').picker.lsp_symbols";
      options = {
        silent = true;
        desc = "Show symbols in the current document";
      };
    }
  ];

  extraPackages = with pkgs; [
    fd
    ripgrep
  ];

  autoCmd = lib.concatLists [
    (lib.optional config.plugins.oil.enable {
      event = "User";
      pattern = "OilActionsPost";
      callback = lib.nixvim.mkRaw ''
        function(ev)
          if ev.data.actions.type == "move" then
            require("snacks").rename.on_rename_file(
              ev.data.actions.src_url,
              ev.data.actions.dest_url
            )
          end
        end
      '';
    })
  ];
}
