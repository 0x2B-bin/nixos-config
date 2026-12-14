{ self, ... }:

{
  flake.nixosModules.desktop-profile = {
    imports = with self.nixosModules; [
      common-profile
      desktop-packages
      gaming-profile
      noctalia-greeter 
      pipewire
      bootvine
      security-packages
      grub
      fonts
      bluetooth
      xdg
      printing
      android
      disable-ipv6
    ];

    programs.dconf.enable = true;
    hardware.opentabletdriver.enable = true;
  };
}
