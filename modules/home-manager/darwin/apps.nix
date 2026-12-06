{
  config,
  pkgs,
  dotfile,
  ...
}: {
  # kitty and karabiner come from homebrew casks (modules/darwin/homebrew.nix)
  xdg.configFile."kitty/kitty.local.conf".text = ''
    shell ${pkgs.fish}/bin/fish
    env XDG_CONFIG_HOME=${config.xdg.configHome}
  '';

  xdg.configFile."karabiner/karabiner.json" = dotfile "karabiner/karabiner.json";
}
