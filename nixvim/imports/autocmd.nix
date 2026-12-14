{ lib, ... }: {
  autoCmd = [
    {
      event = "VimResized";
      callback = lib.nixvim.mkRaw ''
        function(_ev)
          if vim.o.equalalways then
            vim.cmd.wincmd("=")
          end
        end
      '';
      desc = "Equalize splits on window resize";
    }
  ];
}
