{
  config,
  inputs,
  ...
}: {
  imports = [
    ./common
    inputs.yurice.homeModules.default
  ];

  home.stateVersion = "26.05";

  programs.yurice = {
    terminal.enable = true;
    configDir = "${config.home.homeDirectory}/.nixos/yurice/config";
  };

  programs.home-manager.enable = true;
}
