{
  config,
  pkgs,
  ...
}: {
  programs.yurice.desktop = {
    enable = true;
    quickshellPackage = pkgs.unstable.quickshell;
  };

  xdg.configFile."yurice/custom" = {
    source = config.lib.file.mkOutOfStoreSymlink "${config.programs.yurice.configDir}/custom";
    force = true;
  };
}
