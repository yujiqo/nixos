{
  inputs,
  lib,
  ...
}: {
  imports =
    [
      inputs.home-manager.darwinModules.home-manager
    ]
    ++ lib.attrValues inputs.self.darwinModules;

  nixpkgs = {
    hostPlatform = "aarch64-darwin";

    overlays = [
      inputs.self.overlays.unstable-packages
    ];

    config = {
      allowUnfree = true;
    };
  };

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    users = {
      yujiqo = import ../home-manager/home.nix;
    };
  };
}
