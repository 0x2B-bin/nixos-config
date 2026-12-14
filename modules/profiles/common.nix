{ self, ... }:
{
  flake.nixosModules.common-profile = {
    imports = with self.nixosModules; [
      core-packages
      openssh
      tailscale
      flipper
      users
      network-manager
      nix-ld
      nix-settings
    ];

    time.timeZone = "America/New_York";

  };
}
