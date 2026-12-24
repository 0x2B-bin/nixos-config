{
  tags = [ "host:angela" ];
  module =
    {
      inputs,
      lib,
      ...
    }:
    {
      imports = [
        inputs.nixos-raspberrypi.nixosModules.raspberry-pi-5.base
        inputs.nixos-raspberrypi.nixosModules.sd-image
      ];

      boot.loader.grub.enable = false;
      boot.loader.raspberry-pi.bootloader = "kernel";
      #boot.loader.generic-extlinux-compatible.enable = lib.mkForce false;
      #boot.loader.generic-extlinux-compatible.enable = true;

      networking.hostName = "angela";
      system.stateVersion = "27.05";
    };
}
