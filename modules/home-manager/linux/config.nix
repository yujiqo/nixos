{
  config,
  dotfile,
  ...
}: {
  # otd recreates settings.json on every save, so link the folder
  xdg.configFile."OpenTabletDriver" = dotfile "OpenTabletDriver";

  xdg.configFile."mimeapps.list" = dotfile "xdg/mimeapps.list";

  # pen display mapping
  home.file."${config.programs.yurice.configDir}/custom/niri/config.kdl" = dotfile "yurice/niri/config.kdl";
}
