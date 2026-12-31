{
  programs.amnezia-vpn.enable = true;

  programs.firefox = {
    enable = true;
    # alt alone would open the menu bar, and alt+space is the launcher
    preferences."ui.key.menuAccessKeyFocuses" = false;
  };
}
