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

  # --- terminal ---
  # login(1) skips the "last login" line when this file exists
  home.file.".hushlogin".text = "";

  # --- karabiner (homebrew cask) ---
  xdg.configFile."karabiner/karabiner.json" = dotfile "karabiner/karabiner.json";

  # --- theme: regenerate the matugen palette when the wallpaper changes ---
  programs.yurice.wallpaperSync.enable = true;

  # --- man ---
  # fish turns this on by default, and mandb slows down every switch
  programs.man.generateCaches = false;
}
