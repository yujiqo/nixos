{
  config,
  inputs,
  lib,
  ...
}: {
  imports =
    lib.attrValues inputs.self.homeModules.common
    ++ lib.attrValues inputs.self.homeModules.darwin
    ++ [inputs.yurice.homeModules.default];

  nixpkgs = {
    overlays = [
      inputs.self.overlays.unstable-packages
    ];

    config = {
      allowUnfree = true;
    };
  };

  home = {
    username = "yujiqo";
    homeDirectory = "/Users/yujiqo";
    stateVersion = "26.05";
  };

  programs.yurice = {
    terminal.enable = true;
    configDir = "${config.home.homeDirectory}/.nixos/yurice/config";
  };

  programs.man.generateCaches = false;

  programs.home-manager.enable = true;
}
