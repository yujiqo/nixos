{inputs, ...}: {
  nix = {
    settings = {
      experimental-features = "nix-command flakes";
      auto-optimise-store = true;
      flake-registry = "";
    };

    gc = {
      automatic = true;
      interval = [{Weekday = 7;}];
      options = "--delete-older-than 7d";
    };
  };

  nixpkgs = {
    overlays = [inputs.self.overlays.unstable-packages];
    config.allowUnfree = true;
  };

  time.timeZone = "Asia/Almaty";

  system.stateVersion = 7;
}
