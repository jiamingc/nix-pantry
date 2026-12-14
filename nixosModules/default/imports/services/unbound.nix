{ ... }:
{
  services.unbound = {
    resolveLocalQueries = false;
    settings = {
      server = {
        qname-minimisation = true;
        interface = [ "tailscale0" ];
        access-control = [ "100.0.0.0/8 allow" ];
      };
    };
  };
}
