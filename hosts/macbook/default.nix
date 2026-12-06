{
  imports = [../../modules/darwin];

  networking.hostName = "macbook";
  nixpkgs.hostPlatform = "aarch64-darwin";
}
