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
  };
}
