{ ... }:
{
  programs.chromium = {
    extensions = [
      "cjpalhdlnbpafiamejdnhcphjbkeiagm" # uBlock Origin
    ];

    # https://www.chromium.org/administrators/configuring-other-preferences/
    initialPrefs = {
      sync_promo = {
        show_on_first_run_allowed = false;
      };
      browser = {
        custom_chrome_frame = false;
      };
      extensions = {
        theme = {
          id = "";
          system_theme = 1;
        };
      };
    };

    # https://chromeenterprise.google/policies/
    extraOpts = {
      FirstPartySetsEnabled = false;
      RelatedWebsiteSetsEnabled = false;
      AIModeSettings = 1;
      GenAiDefaultSettings = 2;
      PasswordManagerEnabled = false;
      SafeBrowsingProtectionLevel = 0;
      PromotionsEnabled = false;
      MediaRecommendationsEnabled = false;
      DefaultBrowserSettingEnabled = false;
      MetricsReportingEnabled = false;

      PrivacySandboxPromptEnabled = false;
      PrivacySandboxAdMeasurementEnabled = false;
      PrivacySandboxAdTopicsEnabled = false;
      PrivacySandboxSiteEnabledAdsEnabled = false;
      PrivacySandboxIpProtectionEnabled = false;

      ShowFullUrlsInAddressBar = true;
      PromptForDownloadLocation = true;
      HttpsOnlyMode = "force_balanced_enabled";
      BackgroundModeEnabled = false;
      AutofillCreditCardEnabled = false;
      AutofillAddressEnabled = false;
    };
  };
}
