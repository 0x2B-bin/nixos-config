{
  tags = [ "host:angela" ];
  module =
    {
      inputs,
      config,
      pkgs,
      ...
    }:
    {
      imports = [
        inputs.nixos-raspberrypi.nixosModules.raspberry-pi-5.base
      ];

      boot.loader.grub.enable = false;
      boot.loader.raspberry-pi.bootloader = "kernel";
      #boot.loader.generic-extlinux-compatible.enable = true;

      networking.hostName = "angela";
      system.stateVersion = "27.05";
    };
}
