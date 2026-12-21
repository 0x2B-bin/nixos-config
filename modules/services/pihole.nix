{
  tags = [ "pi-hole" ];
  module = {
    services.pihole-ftl = {
      enable = true;
      openFirewallDNS = true;
      openFirewallWebserver = true;
      lists = [
        {
          url = "https://cdn.jsdelivr.net/gh/hagezi/dns-blocklists@latest/wildcard/pro-onlydomains.txt";
          type = "block";
          enabled = true;
          description = "Hagezi Blocklist";
        }
      ];
      settings = {
        dns = {
          listeningMode = "ALL";
          upstreams = [
            "9.9.9.9"
            "1.1.1.1"
          ];
          rateLimit = {
            count = 0;
            interval = 0;
          };
        };
      };
    };

    services.pihole-web = {
      enable = true;
      ports = [ "9999s" ];
    };
    networking.firewall.allowedTCPPorts = [ 9999 ];
  };
}
