{
  nix.gc.interval = [{Weekday = 7;}];

  programs.fish.enable = true;

  time.timeZone = "Asia/Almaty";

  system.stateVersion = 7;
}
