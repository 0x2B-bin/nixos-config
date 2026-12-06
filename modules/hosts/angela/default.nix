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
      hm-server-config
      settings
    ];
  };
}
