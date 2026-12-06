{
  config,
  inputs,
  lib,
  pkgs,
  ...
}: {
  imports =
    lib.attrValues (import ./modules)
    ++ lib.attrValues inputs.self.homeModules.common
    ++ lib.attrValues inputs.self.homeModules.linux
    ++ [inputs.yurice.homeModules.default];

  home = {
    stateVersion = "26.05";
  };

  programs.yurice = {
    desktop.enable = true;
    desktop.quickshellPackage = pkgs.unstable.quickshell;
    terminal.enable = true;
    configDir = "${config.home.homeDirectory}/.nixos/yurice/config";
  };

  programs.home-manager.enable = true;
}
