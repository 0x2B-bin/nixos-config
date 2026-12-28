{
  tags = [ "forgejo" ];
  module = 
  let
    domain = "git.0x2b.dev";
    httpPort = 3000;
  in
  {
    networking.firewall.allowedTCPPorts = [ 80 443 ];

    services.nginx = {
      enable = true;
      virtualHosts.${domain} = {
        forceSSL = true;
        enableACME = true;
        extraConfig = ''
          client_max_body_size 512M;
        '';
        locations."/".proxyPass = "http://localhost:${toString httpPort}";
      };
    };

    security.acme = {
      acceptTerms = true;
      defaults.email = "admin@0x2b.dev";
    };

    services.forgejo = {
      enable = true;
      database.type = "postgres";
      lfs.enable = true;
      settings = {
        server = {
          DOMAIN = domain;
          ROOT_URL = "https://${domain}";
          HTTP_PORT = httpPort;
        };
        service.DISABLE_REGISTRATION = true;
      };
    };
  };
}
