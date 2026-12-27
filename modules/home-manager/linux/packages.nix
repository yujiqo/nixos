{pkgs, ...}: {
  home.packages = with pkgs; [
    # --- browsers ---
    google-chrome # whenever i need chromium based stuff

    # --- chat ---
    telegram-desktop # messanger
    unstable.discord # chatting app from my little pony
    whatsapp-electron # the worst chatting app

    # --- media ---
    krita # og, open source, free drawing software
    obs-studio # screen recordings and streaming app
    qview # minimalist image viewer
    celluloid # minimalist video viewer

    # --- tools ---
    vscodium # open source vs code
    kitty # terminal emulator
    bitwarden-desktop # cross-platform password manager
    localsend # crossplatform air drop
    ncalayer # digital signature for kazakhstan
    oci-cli # oracle cloud cli
    unstable.llama-cpp # local llms

    # --- games ---
    steam # games
    modrinth-app # minecraft modding launcher

    # --- fonts: script coverage (latin/cyrillic/greek, cjk, emoji) ---
    noto-fonts
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts-color-emoji

    # --- fonts: microsoft ---
    corefonts # times new roman, arial, courier new, georgia, verdana, trebuchet, comic sans, impact, webdings
    vista-fonts # calibri, cambria, candara, consolas, constantia, corbel (office 2007-2019 defaults)

    # --- fonts: metric-compatible fallbacks ---
    liberation_ttf
    carlito # calibri replacement
    caladea # cambria replacement
  ];

  fonts.fontconfig.enable = true;
}
