{pkgs, ...}: {
  home.packages = with pkgs; [
    unstable.ytmdesktop # youtube music client
    vscodium # open source vs code
    kitty # terminal emulator
    firefox # main web browser
    google-chrome # whenever i need chromium based stuff
    telegram-desktop # messanger
    discord # chatting app from my little pony
    obs-studio # screen recordings and streaming app
    steam # games
    modrinth-app # minecraft modding launcher
    bitwarden-desktop # cross-platform password manager
    whatsapp-electron # the worst chatting app
    qview # minimalist image viewer
    celluloid # minimalist video viewer
    localsend # crossplatform air drop
  ];
}
