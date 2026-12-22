{
  tags = [ "host:eve" ];
  module =
    {
      inputs,
      config,
      pkgs,
      ...
    }:
    {
      boot.loader.systemd-boot.enable = true;
      boot.supportedFilesystems = [ "zfs" ];
      boot.zfs.devNodes = "/dev/disk/by-id";

      networking.hostName = "eve";
      networking.hostId = "8425e349";
      system.stateVersion = "26.11";
    };
}
