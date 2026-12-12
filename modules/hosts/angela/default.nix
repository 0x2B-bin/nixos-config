{ self, inputs, ... }:

{
  flake.nixosConfigurations.angela = inputs.nixpkgs.lib.nixosSystem {
    specialArgs = {
      inherit inputs;
    };

    modules = with self.nixosModules; [
      angela-configuration
      angela-hardware
      inputs.home-manager.nixosModules.home-manager
      inputs.nixos-hardware.nixosModules.raspberry-pi-5
      hm-server-config
      settings
    ];
  };
}
