{ ... }:
{
  flake.nixosModules.openssh = {
    services.openssh = {
      enable = true;
      openFirewall = true;
      allowSFTP = true;
    };
  };
}
