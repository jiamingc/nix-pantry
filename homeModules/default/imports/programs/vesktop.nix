{ config, lib, ... }:
let
  cfg = config.programs.vesktop;
in
lib.mkMerge [
  {
    programs.vesktop = {
      settings = {
        discordBranch = "stable";
        minimizeToTray = true;
        arRPC = false;
        spellCheckLanguages = [ "en-US" ];
        enableSplashScreen = true;
        splashTheming = true;
        splashColor = config.lib.stylix.colors.withHashtag.base05;
        splashBackground = config.lib.stylix.colors.withHashtag.base00;
      };
      vencord = {
        useSystem = true;
        settings = {
          autoUpdate = false;
          autoUpdateNotification = false;
          frameless = true;
        };
      };
    };
  }
  (lib.mkIf cfg.enable {
    stylix.targets.vesktop.enable = true;
    programs.vesktop.vencord.themes.stylix = ''
      /* clan tag */
      .clanTag__5d473, .clanTag__972a0 {
        display: none;
      }

      /* server booster icon */
      .nameAndDecorators__91a9d > [role="button"]:has(> .premiumIcon__5d473) {
        display: none;
      }

      /* discover tab */
      .listItemWrapper__91816:has([aria-label="Discover"]) {
        display: none;
      }

      /* shop new badge */
      .newBadge__4ed1a {
        display: none;
      }
    '';
  })
]
