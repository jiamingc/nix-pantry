{ ... }:
{
  highlight = {
    RenderMarkdownDeferred = {
      link = "@markup.list.unchecked";
    };
  };
  plugins.render-markdown = {
    enable = true;
    settings = {
      code = {
        border = "thin";
      };
      inline_highlight = {
        enabled = false;
      };
      completions = {
        lsp = {
          enabled = true;
        };
      };
      checkbox = {
        custom = {
          deferred = {
            raw = "[>]";
            rendered = "󰧛 ";
            highlight = "RenderMarkdownDeferred";
          };
        };
      };
    };
  };
}
