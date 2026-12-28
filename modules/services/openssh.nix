{
  tags = [ "core" ];
  module = {
    services.openssh = {
      enable = true;
      openFirewall = true;
      allowSFTP = true;
      settings = {
        PasswordAuthentication = false;
      };
    };
  };
}
