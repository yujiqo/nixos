{pkgs, ...}: {
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;

      # every linux host has an intel igpu: video acceleration & quicksync encoding
      extraPackages = with pkgs; [
        intel-media-driver
        vpl-gpu-rt
      ];
    };

    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    opentabletdriver.enable = true;
  };

  services = {
    fwupd.enable = true;

    blueman.enable = true;

    pipewire = {
      enable = true;
      pulse.enable = true;

      alsa = {
        enable = true;
        support32Bit = true;
      };
    };

    libinput = {
      enable = true;
      touchpad = {
        tapping = true;
        naturalScrolling = true;
        scrollMethod = "twofinger";
      };
    };

    # sleep on lid close right away, even just after a resume (default holdoff is 30s)
    logind.settings.Login.HoldoffTimeoutSec = 0;

    thermald.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
  };

  powerManagement.enable = true;
}
