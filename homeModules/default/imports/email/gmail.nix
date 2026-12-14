{
  lib,
  pkgs,
  ...
}:
let
  mkEmailAccountModule = (import ../../mkEmailAccountModule.nix) { inherit lib; };
in
mkEmailAccountModule (
  { config, ... }:
  lib.mkIf (config.flavor == "gmail.com") {
    userName = config.address;
    aerc = {
      imapAuth = "oauthbearer";
      smtpAuth = "oauthbearer";
      extraAccounts = {
        use-gmail-ext = true;
      };
    };
    passwordCommand = "${lib.getExe pkgs.gmail-oauth-token-fetcher} ${config.userName}";
    folders = {
      inbox = "INBOX";
      archive = "[Gmail]/All Mail";
      drafts = "[Gmail]/Drafts";
      sent = "[Gmail]/Sent Mail";
      trash = "[Gmail]/Trash";
    };
  }
)
