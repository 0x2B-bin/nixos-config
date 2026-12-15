{
  flake.nixosModules.home-assistant = { lib, ... }: {
    services.home-assistant = {
      enable = true;
      extraComponents = [
        "analytics"
        "default_config"
        "esphome"
        "my"
        "google_translate"
        "wyoming"
        "emulated_hue"
        "shopping_list"
        "wled"
        "wiz"
      ];

      config = {
        default_config = {};
      };
    };

    services.home-assistant-matter-hub = {
      enable = true;
      accessTokenFile = "/var/lib/secrets/home-assistant-matter-hub-token";
      settings = {
        homeAssistantUrl = "http://127.0.0.1:8123";
      };
    };

    services.wyoming.faster-whisper.servers.default = {
      enable = true;
      language = "en";
      model = "tiny-int8";
      uri = "tcp://127.0.0.1:10300";
    };

    networking.enableIPv6 = lib.mkForce true;
  };
}
