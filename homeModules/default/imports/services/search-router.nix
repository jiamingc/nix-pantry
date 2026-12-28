{ ... }:
{
  config.services.search-router = {
    settings = {
      port = 28461;
      fallback = "g";
      keywords = {
        g = {
          type = "site";
          home = "https://www.google.com/?hl=en&lr=lang_en";
          search_template = "https://www.google.com/search?q={query}&hl=en&lr=lang_en";
        };
        ddg = {
          type = "site";
          home = "https://duckduckgo.com/";
          search_template = "https://duckduckgo.com/?q={query}";
        };
        w = {
          type = "site";
          home = "https://www.wikipedia.org/";
          search_template = "https://en.wikipedia.org/w/index.php?search={query}";
        };
        gmaps = {
          type = "site";
          home = "https://www.google.com/maps?hl=en";
          search_template = "https://www.google.com/maps/search/{query}?hl=en";
        };
        nixp = {
          type = "site";
          home = "https://search.nixos.org/packages?channel=unstable";
          search_template = "https://search.nixos.org/packages?channel=unstable&query={query}";
        };
        nixo = {
          type = "site";
          home = "https://search.nixos.org/options?channel=unstable";
          search_template = "https://search.nixos.org/options?channel=unstable&query={query}";
        };
        nixh = {
          type = "site";
          home = "https://search.nixos.org/options?channel=unstable&source=home_manager";
          search_template = "https://search.nixos.org/options?channel=unstable&source=home_manager&query={query}";
        };
        wra = {
          type = "site";
          home = "https://www.wolframalpha.com/";
          search_template = "https://www.wolframalpha.com/input?i={query}";
        };
        archive = {
          type = "site";
          home = "https://archive.ph/";
          search_template = "https://archive.ph/newest/{+query}";
        };
        ccc = {
          type = "site";
          home = "https://camelcamelcamel.com/";
          search_template = "https://camelcamelcamel.com/search?sq={query}";
        };
        gh = {
          type = "site";
          home = "https://github.com/";
          search_template = "https://github.com/search?q={query}";
        };
        gl = {
          type = "site";
          home = "https://gitlab.com/";
          search_template = "https://gitlab.com/search?search={query}";
        };
      };
    };
  };
}
