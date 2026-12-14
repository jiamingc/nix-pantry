{ ... }: {
  plugins.oil = {
    enable = true;
    settings = {
      skip_confirm_for_simple_edits = true;
    };
  };

  keymaps = [
    {
      mode = "n";
      key = "-";
      action = "<cmd>Oil<cr>";
      options = {
        silent = true;
        desc = "Open Oil";
      };
    }
  ];
}
