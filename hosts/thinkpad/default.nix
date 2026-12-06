{
  pkgs,
  user,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
  ];

  networking.hostName = "thinkpad";

  home-manager.users.${user}.home.packages = with pkgs; [
    libreoffice # opensorce office
    gimp
  ];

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
