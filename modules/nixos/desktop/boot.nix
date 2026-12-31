{
  # hides the watchdog logs, but a stuck shutdown hangs forever
  systemd.settings.Manager.RebootWatchdogSec = "0";

  boot = {
    consoleLogLevel = 3;
    kernelParams = [
      "quiet"
      "loglevel=3"
      "rd.systemd.show_status=auto"
      "systemd.show_status=false"
      "udev.log_level=3"
      "boot.shell_on_fail"
      "console=tty12"
      "vt.global_cursor_default=0"
    ];
  };
}
