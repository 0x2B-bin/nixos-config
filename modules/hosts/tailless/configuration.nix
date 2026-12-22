{
  tags = [ "host:tailless" ];
  module =
   { pkgs, ... }: {
    hardware.graphics = {
      enable = true;
      extraPackages = with pkgs; [
        intel-media-driver
        intel-compute-runtime
        vpl-gpu-rt
      ];
    };

    powerManagement.cpuFreqGovernor = "performance";
    networking.hostName = "tailless";

    system.stateVersion = "25.05";
  };
}
