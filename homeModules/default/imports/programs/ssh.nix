{ ... }:
{
  programs.ssh = {
    enableDefaultConfig = false; # Opt into future behavior. Remove after this becomes default
    settings = {
      "*" = {
        sendEnv = [ "COLORTERM" ];
      };
      "gitlab.com" = {
        user = "git";
      };
    };
  };
}
