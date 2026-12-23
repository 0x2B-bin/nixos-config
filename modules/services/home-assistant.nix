{
  tags = [ "home-assistant" ];
  module = { lib, ... }: {
    services.home-assistant = {
      enable = true;
      openFirewallForComponents = true;
      extraComponents = [
        "analytics"
        "automation"
        "default_config"
        "esphome"
        "my"
        "google_translate"
        "wyoming"
        "emulated_hue"
        "shopping_list"
        "wled"
        "wiz"
        "tplink"
      ];

      config = {
        default_config = { };
        "automation ui" = "!include automations.yaml";
        "scene ui" = "!include scenes.yaml";
        "script ui" = "!include scripts.yaml";
      };
    };

    networking.firewall.allowedTCPPorts = [ 8123 ];

    services.home-assistant-matter-hub = {
      enable = true;
      openFirewall = true;
      accessTokenFile = "/var/lib/secrets/home-assistant-matter-hub-token";
      settings = {
        homeAssistantUrl = "http://127.0.0.1:8123";
      };
    };

    networking.enableIPv6 = lib.mkForce true;
  };
}
