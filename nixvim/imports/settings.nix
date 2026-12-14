{ lib, ... }: {
  opts = {
    number = true;
    relativenumber = true;
    signcolumn = "number";

    showmatch = true;
    ignorecase = true;
    smartcase = true;

    winborder = "single";
    completeopt = [
      "fuzzy"
      "noinsert"
      "menuone"
      "popup"
    ];

    foldlevelstart = 99;
    foldcolumn = "1";
    foldignore = "";
    sidescrolloff = 1;
    conceallevel = 2;
    wrap = false;
    linebreak = true;
    breakindent = true;
    breakindentopt = [
      "sbr"
      "list:2"
    ];

    list = true;
    listchars = {
      tab = "│ ";
      eol = "↲";
      precedes = "◄";
      extends = "►";
      nbsp = "⎵";
      trail = "·";
    };
    fillchars = {
      eob = " ";
      lastline = ".";
    };
    display = [
      "lastline"
      "uhex"
    ];

    splitright = true;
    splitbelow = true;

    title = true;
    titlestring = "%{substitute(getcwd(), '^' . $HOME, '~', 0)} - NVIM";
    background = "dark";
    updatetime = 1000;
    confirm = true;
    modeline = false;

    expandtab = false;
    tabstop = 2;
    shiftwidth = 0;
  };

  globals = {
    mapleader = " ";
    python_indent = {
      open_paren = "shiftwidth()";
      continue = "shiftwidth()";
      closed_paren_align_last_line = false;
    };
  };

  diagnostic.settings = {
    virtual_lines = {
      current_line = true;
      severity = [
        (lib.nixvim.mkRaw "vim.diagnostic.severity.ERROR")
      ];
    };
    virtual_text = false;
  };

  editorconfig.properties = {
    filetype = ''
      function(bufnr, val, opts)
        vim.bo[bufnr].filetype = val
      end
    '';
  };

  files = {
    "after/ftplugin/python.lua" = {
      localOpts = {
        foldmethod = "indent";
      };
    };
    "after/ftplugin/markdown.lua" = {
      localOpts = {
        wrap = true;
      };
    };
    "after/ftplugin/nix.lua" = {
      localOpts = {
        expandtab = true;
      };
    };
  };
}
