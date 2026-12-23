{
  tags = [ "immich" ];
  module = { config, ... }: {
    services.immich = {
      enable = true;
      database.enable = true;
      host = "0.0.0.0";
      port = 4611;
      openFirewall = true;
    };

    users.users.${config.settings.username}.extraGroups = [ "immich" ];
  };
}
