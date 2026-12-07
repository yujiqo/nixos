{
  config,
  pkgs,
  dotfile,
  ...
}: {
  # --- kitty (homebrew cask) ---
  xdg.configFile."kitty/kitty.local.conf".text = ''
    shell ${pkgs.fish}/bin/fish
    env XDG_CONFIG_HOME=${config.xdg.configHome}
  '';

  # --- karabiner (homebrew cask) ---
  xdg.configFile."karabiner/karabiner.json" = dotfile "karabiner/karabiner.json";

  # --- man ---
  programs.man.generateCaches = false;
}
