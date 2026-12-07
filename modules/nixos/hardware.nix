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
  };

  services = {
    fwupd.enable = true;

    blueman.enable = true;

    pipewire = {
      enable = true;
      pulse.enable = true;
      jack.enable = true;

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

    xserver.xkb = {
      layout = "us,ru";
      options = "caps:swapescape,grp:rctrl_toggle";
    };

    thermald.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
  };

  console.useXkbConfig = true;

  powerManagement.enable = true;
}
