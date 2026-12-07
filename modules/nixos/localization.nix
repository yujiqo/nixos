{
  # yurice manages the time zone
  time.timeZone = null;

  i18n.defaultLocale = "en_US.UTF-8";

  services.xserver.xkb = {
    layout = "us,ru";
    options = "caps:swapescape,grp:win_space_toggle";
  };
  console.useXkbConfig = true;
}
