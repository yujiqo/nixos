{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.yurice.nixosModules.default];

  programs.yurice = {
    enable = true;
    greeter.enable = true;
    greeter.quickshellPackage = pkgs.unstable.quickshell;

    # every linux host has its built-in panel on eDP-1
    greeter.niriExtraConfig = ''
      output "eDP-1" {
        scale 1
      }
    '';
  };

  programs.firefox = {
    enable = true;
    # alt alone would open the menu bar, and alt+space is the launcher
    preferences."ui.key.menuAccessKeyFocuses" = false;
  };
}
