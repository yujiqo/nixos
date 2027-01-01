{
  boot.kernelParams = [
    # nobody is there to read the screen: reboot after a panic or a failed initrd
    "panic=30"
    "boot.panic_on_fail"
    # keep the built-in panel off. consoleblank is not enough, the panel comes back on and stays on
    "video=eDP-1:d"
  ];

  # the emergency shell needs a keyboard, so boot on to ssh instead
  systemd.enableEmergencyMode = false;

  # reset the machine if the kernel freezes or a shutdown gets stuck
  systemd.settings.Manager = {
    RuntimeWatchdogSec = "30s";
    RebootWatchdogSec = "2min";
  };

  services.logind.settings.Login.HandleLidSwitch = "ignore";
  systemd.sleep.settings.Sleep = {
    AllowSuspend = false;
    AllowHibernation = false;
  };

  # long power cut: shut down cleanly before the battery is empty
  services.upower.criticalPowerAction = "PowerOff";

  networking.networkmanager.wifi.powersave = false;

  # kill the biggest process before the machine swaps so much that ssh stops responding
  services.earlyoom = {
    enable = true;
    freeSwapThreshold = 50;
  };
}
