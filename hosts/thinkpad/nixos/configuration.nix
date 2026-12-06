{
  inputs,
  lib,
  pkgs,
  ...
}: {
  imports =
    [./hardware-configuration.nix]
    ++ lib.attrValues inputs.self.nixosModules;

  networking.hostName = "thinkpad";

  home-manager.users.yujiqo = import ../home-manager/home.nix;

  programs.yurice.greeter.niriExtraConfig = ''
    output "eDP-1" {
      scale 1
    }
  '';

  # intel iris xe
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
    vpl-gpu-rt
  ];
  services.xserver.videoDrivers = ["modesetting"];

  hardware.bluetooth.settings.General.Experimental = true;

  # upower battery charge limit (start, stop)
  services.udev.extraRules = ''
    SUBSYSTEM=="power_supply", KERNEL=="BAT0", ENV{CHARGE_LIMIT}="85,90"
  '';

  programs.throne = {
    enable = true;
    tunMode.enable = true;
  };
  networking.firewall.checkReversePath = "loose";
}
