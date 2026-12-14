{ lib, ... }: {
  keymaps = [
    {
      mode = "n";
      key = "<space>";
      action = "<nop>";
    }
    {
      mode = "n";
      key = "<c-,>";
      action = "<cmd>tabprevious<cr>";
      options = {
        silent = true;
        desc = "Go to the previous tab";
      };
    }
    {
      mode = "n";
      key = "<c-.>";
      action = "<cmd>tabnext<cr>";
      options = {
        silent = true;
        desc = "Go to the next tab";
      };
    }
    {
      mode = "n";
      key = "<c-/>";
      action = "<cmd>nohlsearch<cr>";
      options = {
        silent = true;
        desc = "Clear search highlights";
      };
    }
    {
      mode = [
        "i"
        "s"
      ];
      key = "<c-j>";
      action = lib.nixvim.mkRaw ''
        function()
          vim.snippet.jump(1)
        end
      '';
      options = {
        silent = true;
        desc = "Jump to next snippet placeholder";
      };
    }
    {
      mode = [
        "i"
        "s"
      ];
      key = "<c-k>";
      action = lib.nixvim.mkRaw ''
        function()
          vim.snippet.jump(-1)
        end
      '';
      options = {
        silent = true;
        desc = "Jump to previous snippet placeholder";
      };
    }
    {
      mode = "n";
      key = "<c-->";
      action = "<cmd>tab terminal<cr>";
      options = {
        silent = true;
        desc = "Open terminal in new tab";
      };
    }
  ];
}
