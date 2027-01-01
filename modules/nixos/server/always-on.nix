{
  boot.kernelParams = [
    # nobody is there to read the screen: reboot after a panic or a failed initrd
    "panic=30"
    "boot.panic_on_fail"
    # turn the built-in panel off after a minute
    "consoleblank=60"
  ];

  # the emergency shell needs a keyboard, so boot on to ssh instead
  systemd.enableEmergencyMode = false;

  # reset the machine if the kernel freezes or a shutdown gets stuck
  systemd.settings.Manager = {
    RuntimeWatchdogSec = "30s";
    RebootWatchdogSec = "2min";
  };

  # its hardware probe turns the panel back on, and consoleblank never fires again
  systemd.timers.fwupd-refresh.enable = false;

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
