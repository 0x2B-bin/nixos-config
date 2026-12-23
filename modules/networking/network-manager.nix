{
  tags = [ "core" ];
  module = {
    networking.networkmanager = {
      enable = true;
      dns = "default";
    };
    networking.resolvconf.enable = true;
  };
}
