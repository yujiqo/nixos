{pkgs, ...}: {
  programs.yurice.desktop = {
    enable = true;
    quickshellPackage = pkgs.unstable.quickshell;
  };
}
