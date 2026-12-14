{ lib, ... }:
{
  plugins.lualine = {
    enable = true;
    settings =
      let
        filename = {
          __unkeyed-1 = "filename";
          path = 1;
          newfile_status = true;
        };
      in
      {
        options = {
          globalstatus = true;
          always_divide_middle = false;
        };
        sections = {
          lualine_a = [ "mode" ];
          lualine_b = [
            "branch"
            "diff"
          ];
          lualine_c = lib.nixvim.utils.emptyTable;
          lualine_x = lib.nixvim.utils.emptyTable;
          lualine_y = lib.nixvim.utils.emptyTable;
          lualine_z = [ "tabs" ];
        };
        winbar = {
          lualine_a = [ filename ];
          lualine_b = [ "filetype" ];
          lualine_c = lib.nixvim.utils.emptyTable;
          lualine_x = [ "searchcount" ];
          lualine_y = [ "diagnostics" ];
          lualine_z = [
            "location"
            "progress"
          ];
        };
        inactive_winbar = {
          lualine_a = lib.nixvim.utils.emptyTable;
          lualine_b = lib.nixvim.utils.emptyTable;
          lualine_c = [ filename ];
          lualine_x = [ "searchcount" ];
          lualine_y = lib.nixvim.utils.emptyTable;
          lualine_z = lib.nixvim.utils.emptyTable;
        };
      };
  };
  opts = {
    showtabline = 0;
  };
}
