{pkgs, ...}: {
  programs.firefoxpwa = {
    enable = true;
    package = pkgs.unstable.firefoxpwa;
    profiles."01KD8HPVE6NXHCPE6QD43T8014" = {
      name = "PWAs";
      sites = {
        "01KFHE78G3SZW1G2W25GWVV3KV" = {
          name = "iCloud";
          url = "https://www.icloud.com/";
          manifestUrl = "https://www.icloud.com/";
          desktopEntry.icon = ./pwa-icons/icloud.png;
          desktopEntry.categories = ["Network" "Office"];
        };
        "01MB5Y25ZHKETKGE130FDY7FNY" = {
          name = "iCloud Photos";
          url = "https://www.icloud.com/photos";
          manifestUrl = "https://www.icloud.com/photos";
          desktopEntry.icon = ./pwa-icons/icloud-photos.png;
          desktopEntry.categories = ["Network" "Office"];
        };
        "01MB5Y25ZHRK4HCN7SBYCCWJVD" = {
          name = "iCloud Notes";
          url = "https://www.icloud.com/notes";
          manifestUrl = "https://www.icloud.com/notes";
          desktopEntry.icon = ./pwa-icons/icloud-notes.png;
          desktopEntry.categories = ["Network" "Office"];
        };
        "01MB5Y25ZHPKSQN0Z0J1HH46V5" = {
          name = "iCloud Reminders";
          url = "https://www.icloud.com/reminders";
          manifestUrl = "https://www.icloud.com/reminders";
          desktopEntry.icon = ./pwa-icons/icloud-reminders.png;
          desktopEntry.categories = ["Network" "Office"];
        };
        "01MB5Y25ZHHJKZDPD78SFAD8BA" = {
          name = "iCloud Drive";
          url = "https://www.icloud.com/iclouddrive";
          manifestUrl = "https://www.icloud.com/iclouddrive";
          desktopEntry.icon = ./pwa-icons/icloud-drive.png;
          desktopEntry.categories = ["Network" "Office"];
        };
        "01K9YEHHRFGE0Y1QDFJBP0YKNZ" = {
          name = "Claude";
          url = "https://claude.ai/new";
          manifestUrl = "https://claude.ai/manifest.json";
          desktopEntry.icon = ./pwa-icons/claude.png;
          desktopEntry.categories = ["Network" "Utility"];
        };
        "01M79HP32Z4EJP4JP164G6HXM9" = {
          name = "ChatGPT";
          url = "https://chatgpt.com/";
          manifestUrl = "https://chatgpt.com/";
          desktopEntry.icon = ./pwa-icons/chatgpt.png;
          desktopEntry.categories = ["Network" "Utility"];
        };
      };
    };
  };
}
