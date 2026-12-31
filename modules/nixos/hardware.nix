{pkgs, ...}: {
  hardware = {
    graphics = {
      enable = true;

      # every linux host has an intel igpu: video acceleration & quicksync encoding
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
      ];
    };
  };

  services = {
    fwupd.enable = true;

    thermald.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
  };

  powerManagement.enable = true;
}
