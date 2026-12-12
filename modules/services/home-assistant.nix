{
  flake.nixosModules.home-assistant = {
    services.home-assistant = {
      enable = true;
      extraComponents = [
        "analytics"
        "default_config"
        "esphome"
        "my"
        "shopping_list"
        "wled"
        "wiz"
      ];
    };
  };
}
