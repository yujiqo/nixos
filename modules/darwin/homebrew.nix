{
  homebrew = {
    enable = true;

    global = {
      brewfile = true;
    };

    onActivation = {
      autoUpdate = true;
      upgrade = true;

      cleanup = "uninstall";
    };

    taps = [
      "gromgit/fuse"
      "anomalyco/tap"
    ];

    casks = [
      "obs"
      "kitty"
      "firefox"
      "google-chrome"
      "telegram-desktop"
      "karabiner-elements"
      "keka"
      "blender"
      "gimp"
      "mos"
      "quicklook-video"
      "bitwarden"
      "discord"
      "steam"
      "vscodium"
      "modrinth"
      "mole-app"
      "logi-options+"
      "claude"
      "zotero"
      "microsoft-word"
      "microsoft-excel"
      "microsoft-powerpoint"
    ];

    masApps = {
      "WhatsApp" = 310633997;
      "Telegram" = 747648890;
      "uBlock Origin Lite" = 6745342698;
    };
  };
}
