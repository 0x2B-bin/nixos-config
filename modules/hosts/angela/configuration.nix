{ self, ... }:

{
  flake.nixosModules.angela-configuration =
    {
      inputs,
      config,
      pkgs,
      ...
    }:
    {
      imports = with self.nixosModules; [
        server-profile
        home-assistant 
      ];

      boot.loader.grub.enable = false;
      boot.loader.generic-extlinux-compatible.enable = true;
      boot.kernelPackages = pkgs.linuxPackages;

      settings = {
        shell = "nushell";
      };

      networking.hostName = "angela";
      system.stateVersion = "27.05";
    };
}
