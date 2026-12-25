{ config, lib, ... }:
let
  cfg = config.programs.firefox;
in
lib.mkMerge [
  {
    programs.firefox = {
      languagePacks = [
        "en-US"
      ];
      policies = {
        # UI
        OverrideFirstRunPage = "";
        DontCheckDefaultBrowser = true;

        FirefoxHome = {
          Search = false;
          TopSites = false;
          SponsoredTopSites = false;
          Highlights = false;
          Stories = false;
          SponsoredStories = false;
          Locked = true;
        };
        FirefoxSuggest = {
          WebSuggestions = false;
          SponsoredSuggestions = false;
          ImproveSuggest = false;
          Locked = true;
        };

        DisplayBookmarksToolbar = "never";
        NoDefaultBookmarks = true;
        DisplayMenuBar = "default-off";
        DisableSetDesktopBackground = true;

        AutofillAddressEnabled = false;
        AutofillCreditCardEnabled = false;
        DisableFormHistory = true;
        PasswordManagerEnabled = false;
        OfferToSaveLogins = false;
        DisableMasterPasswordCreation = true;

        EnableTrackingProtection = {
          Category = "strict";
          Exceptions = [ ];
        };
        Cookies = {
          Behavior = "reject-foreign";
          BehaviorPrivateBrowsing = "reject-foreign";
          Locked = true;
        };
        HttpsOnlyMode = "enabled";

        # Extensions
        ExtensionSettings =
          lib.genAttrs
            [
              "uBlock0@raymondhill.net"
              "{446900e4-71c2-419f-a6a7-df9c091e268b}"
              "sponsorBlocker@ajay.app"
              "search@kagi.com"
              "keyword-commands@jiaming"
            ]
            (extensionId: {
              installation_mode = "force_installed";
              install_url = "https://addons.mozilla.org/firefox/downloads/latest/${extensionId}/latest.xpi";
            });
        "3rdparty" = {
          Extensions = {
            "uBlock0@raymondhill.net" =
              let
                formatSettings =
                  settings:
                  lib.mapAttrsToList (name: value: [
                    name
                    value
                  ]) settings;

              in
              {
                userSettings = formatSettings {
                  advancedUserEnabled = "true";
                  userFiltersTrusted = "true";
                };
                advancedSettings = formatSettings {
                  trustedListPrefixes = "ublock- https://jiamingc.github.io/ublock-filters/";
                };
                toOverwrite = {
                  filterLists = [
                    # Default filters
                    "user-filters"
                    "ublock-filters"
                    "ublock-badware"
                    "ublock-privacy"
                    "ublock-unbreak"
                    "ublock-quick-fixes"
                    "easylist"
                    "easyprivacy"
                    "urlhaus-1"
                    "plowe-0"

                    # Cookie consent forms
                    "fanboy-cookiemonster"
                    "ublock-cookies-easylist"

                    # My public list
                    "https://jiamingc.github.io/ublock-filters/filters.txt"
                  ];
                };
              };
            "keyword-commands@jiaming" = {
              settings = {
                commands = {
                  g = {
                    type = "bookmark";
                    url = "https://www.google.com/?hl=en&lr=lang_en";
                    searchUrlTemplate = "https://www.google.com/search?q={argsUriEncoded}&hl=en&lr=lang_en";
                  };
                  ddg = {
                    type = "bookmark";
                    url = "https://duckduckgo.com/";
                    searchUrlTemplate = "https://duckduckgo.com/?q={argsUriEncoded}";
                  };
                  w = {
                    type = "bookmark";
                    url = "https://www.wikipedia.org/";
                    searchUrlTemplate = "https://en.wikipedia.org/w/index.php?search={argsUriEncoded}";
                  };
                  gmaps = {
                    type = "bookmark";
                    url = "https://www.google.com/maps?hl=en";
                    searchUrlTemplate = " https://www.google.com/maps/search/{argsUriEncoded}?hl=en";
                  };
                  nixp = {
                    type = "bookmark";
                    url = "https://search.nixos.org/packages?channel=unstable";
                    searchUrlTemplate = "https://search.nixos.org/packages?channel=unstable&query={argsUriEncoded}";
                  };
                  nixo = {
                    type = "bookmark";
                    url = "https://search.nixos.org/options?channel=unstable";
                    searchUrlTemplate = "https://search.nixos.org/options?channel=unstable&query={argsUriEncoded}";
                  };
                  nixh = {
                    type = "bookmark";
                    url = "https://search.nixos.org/options?channel=unstable&source=home_manager";
                    searchUrlTemplate = "https://search.nixos.org/options?channel=unstable&source=home_manager&query={argsUriEncoded}";
                  };
                  wra = {
                    type = "bookmark";
                    url = "https://www.wolframalpha.com/";
                    searchUrlTemplate = "https://www.wolframalpha.com/input?i={argsUriEncoded}";
                  };
                  archive = {
                    type = "bookmark";
                    url = "https://archive.ph/";
                    searchUrlTemplate = "https://archive.ph/newest/{args}";
                  };
                  ccc = {
                    type = "bookmark";
                    url = "https://camelcamelcamel.com/";
                    searchUrlTemplate = "https://camelcamelcamel.com/search?sq={argsUriEncoded}";
                  };
                  gh = {
                    type = "bookmark";
                    url = "https://github.com/";
                    searchUrlTemplate = "https://github.com/search?q={argsUriEncoded}";
                  };
                  gl = {
                    type = "bookmark";
                    url = "https://gitlab.com/";
                    searchUrlTemplate = "https://gitlab.com/search?search={argsUriEncoded}";
                  };
                };
              };
            };
          };
        };

        # Downloads
        PromptForDownloadLocation = true;
        StartDownloadsInTempDirectory = true;

        # Search Engines
        SearchEngines = {
          Default = "Keyword Commands";
          Remove = [
            "Google"
            "DuckDuckGo"
            "Bing"
            "Amazon.com"
            "Wikipedia (en)"
            "eBay"
            "Perplexity"
          ];
        };

        # Other
        Preferences =
          lib.mapAttrs
            (pref: value: {
              Value = value;
              Status = "locked";
            })
            {
              # UI
              "general.autoScroll" = true;
              "extensions.activeThemeID" = "default-theme@mozilla.org";
              "browser.tabs.inTitlebar" = 0; # Let window manager handle decorations
              "browser.tabs.groups.enabled" = false; # Prevent tab group nag
              "browser.tabs.splitView.enabled" = false; # Disable split view
              "browser.uidensity" = 0; # Standard
              "browser.urlbar.showSearchTerms.enabled" = false;
              "browser.urlbar.suggest.searches" = false;
              "browser.urlbar.suggest.trending" = false;
              "browser.urlbar.suggest.engines" = false;
              "browser.urlbar.suggest.history" = false;
              "browser.urlbar.suggest.topsites" = false;
              "browser.urlbar.trimURLs" = false;
              "browser.ml.linkPreview.longPress" = false;
              "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;
              "media.videocontrols.picture-in-picture.urlbar-button.enabled" = false;
              "dom.text_fragments.create_text_fragment.enabled" = true;
              "sidebar.revamp" = true;
              "sidebar.revamp.round-content-area" = false;
              "sidebar.verticalTabs" = true;
              "sidebar.main.tools" = "";
              "browser.uiCustomization.state" = builtins.toJSON {
                placements = {
                  widget-overflow-fixed-list = [ ];
                  unified-extensions-area = [
                    "_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action"
                    "ublock0_raymondhill_net-browser-action"
                    "sponsorblocker_ajay_app-browser-action"
                    "search_kagi_com-browser-action"
                  ];
                  nav-bar = [
                    "back-button"
                    "forward-button"
                    "stop-reload-button"
                    "urlbar-container"
                    "downloads-button"
                    "unified-extensions-button"
                  ];
                  toolbar-menubar = [
                    "menubar-items"
                  ];
                  TabsToolbar = [ ];
                  vertical-tabs = [
                    "tabbrowser-tabs"
                  ];
                  PersonalToolbar = [ ];
                };
                seen = [
                  "reset-pbm-toolbar-button"
                  "search_kagi_com-browser-action"
                  "ublock0_raymondhill_net-browser-action"
                  "_446900e4-71c2-419f-a6a7-df9c091e268b_-browser-action"
                  "sponsorblocker_ajay_app-browser-action"
                  "developer-button"
                  "screenshot-button"
                ];
                dirtyAreaCache = [
                  "widget-overflow-fixed-list"
                  "unified-extensions-area"
                  "nav-bar"
                  "toolbar-menubar"
                  "TabsToolbar"
                  "vertical-tabs"
                  "PersonalToolbar"
                ];
                currentVersion = 24;
                newElementCount = 0;
              };
              "sidebar.backupState" = builtins.toJSON {
                command = "";
                panelOpen = false;
                bookmarksExpandedFolders = [ ];
                launcherWidth = 0;
                launcherExpanded = false;
                launcherVisible = true;
              };

              "devtools.chrome.enabled" = true; # Enable browser console and add-on debugging
              "devtools.toolbox.host" = "window"; # Separate window for devtools

              "datareporting.policy.firstRunURL" = ""; # Hide first run notifications
              "browser.download.panel.shown" = true; # Acknowledge download toolbar button onboarding
              "browser.toolbarbuttons.introduced.sidebar-button" = true;

              # Privacy
              "dom.private-attribution.submission.enabled" = false; # https://blog.mozilla.org/en/mozilla/privacy-preserving-attribution-for-advertising/
              "privacy.globalprivacycontrol.enabled" = true; # https://support.mozilla.org/en-US/kb/global-privacy-control
              "browser.discovery.enabled" = false; # turn off personalized extension recommendations"
              "sidebar.new-sidebar.has-used" = true;
              "sidebar.verticalTabs.dragToPinPromo.dismissed" = true;

              # Enable self hosted TLDs for URL detection
              "browser.fixup.domainsuffixwhitelist.lan" = true;
            };
      };
      profiles = {
        default = {
          settings = {
            "middlemouse.paste" = false;
            "findbar.highlightAll" = true;

            # UI Layout
            "full-screen-api.ignore-widgets" = true; # Let window manager fullscreen independently
          };
        };
      };
    };

    stylix.targets.firefox = {
      profileNames = [ "default" ];
    };
  }

  (lib.mkIf cfg.enable {
    xdg.mimeApps.defaultApplications = lib.genAttrs [
      "text/html"
      "x-scheme-handler/http"
      "x-scheme-handler/https"
      "x-scheme-handler/about"
      "x-scheme-handler/unknown"
    ] (_: "firefox.desktop");

    home.file.".mozilla/native-messaging-hosts".enable = false;

    stylix.targets.firefox.enable = true;
  })
]
