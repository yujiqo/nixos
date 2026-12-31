{pkgs, ...}: {
  hardware = {
    graphics.enable32Bit = true;

    bluetooth = {
      enable = true;
      powerOnBoot = true;
    };

    opentabletdriver = {
      enable = true;
      # the virtual tablet keeps the desktop size from when it was created, so monitor changes shift the pen. niri maps it to a monitor instead
      package = pkgs.opentabletdriver.overrideAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            substituteInPlace OpenTabletDriver.Desktop/Interop/Input/Absolute/EvdevVirtualTablet.cs \
              --replace-fail "virtualScreen.Width" "1920" \
              --replace-fail "virtualScreen.Height" "1080"
          '';
      });
    };
  };

  services = {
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
  };
}
