{
  tags = [ "kavita" ];
  module = { config, ... }: {
    services.kavita = {
      enable = true;
      settings = {
        Port = 8097;
        TokenKey = "@token_key@";
      };
      credentials."token_key" = "/var/lib/kavita/kavita-token-key";
    };

    networking.firewall.allowedTCPPorts = [ 8097 ];

    fileSystems."/var/lib/kavita/media" = {
      device = "/home/${config.settings.username}/Books";
      fsType = "none";
      options = [
        "bind"
        "ro"
        "nofail"
        "x-systemd.automount"
      ];
    };
  };
}
