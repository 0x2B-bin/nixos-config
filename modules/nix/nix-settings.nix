{
  flake.nixosModules.nix-settings =
    { inputs, ... }:
    {
      config = {
        nix = {
          settings = {
            experimental-features = [
              "nix-command"
              "flakes"
              "pipe-operators"
            ];

            trusted-users = [
              "root"
              "nate"
            ];

            extra-substituters = [
              "https://noctalia.cachix.org"
              "https://sonora.cachix.org"
              "https://nixos-raspberrypi.cachix.org"
            ];
            extra-trusted-public-keys = [
              "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
              "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
              "nixos-raspberrypi.cachix.org-1:4iMO9LXa8BqhU+Rpg6LQKiGa2lsNh/j2oiYLNOQ5sPI="
            ];
          };

          #registry.nixpkgs.flake = inputs.nixpkgs;
          nixPath = [ "nixpkgs=${inputs.nixpkgs}" ];
        };
      };
    };
}
