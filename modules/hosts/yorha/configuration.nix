{
  tags = [ "host:yorha" ];
  module =
    {
      pkgs,
      config,
      inputs,
      ...
    }:
    {
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      hardware.uinput.enable = true;
      users.users.${config.settings.username} = {
        extraGroups = [ "uinput" ];
      };

      services.udev.packages = with pkgs; [ game-devices-udev-rules ];

      boot.binfmt.emulatedSystems = [ "aarch64-linux" ];

      services.xserver.videoDrivers = [ "nvidia" ];
      hardware.nvidia.open = true;
      hardware.nvidia.modesetting.enable = true;

      networking.hostName = "yorha";

      system.stateVersion = "25.05";
    };
}
