{
  nix.gc = {
    automatic = true;
    interval = [{Weekday = 7;}];
    options = "--delete-older-than 7d";
  };

  programs.fish.enable = true;

  time.timeZone = "Asia/Almaty";

  system.stateVersion = 7;
}
