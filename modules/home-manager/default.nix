{
  config,
  inputs,
  ...
}: let
  repo = "${config.home.homeDirectory}/.nixos";
in {
  imports = [
    ./common
    inputs.yurice.homeModules.default
  ];

  # `dotfile "git"` -> live symlink into the dotfiles checkout (edits apply without a rebuild)
  _module.args.dotfile = path: {
    source = config.lib.file.mkOutOfStoreSymlink "${repo}/dotfiles/config/${path}";
    force = true;
  };

  home.stateVersion = "26.05";

  programs.yurice = {
    terminal.enable = true;
    configDir = "${repo}/yurice/config";
  };

  programs.home-manager.enable = true;
}
