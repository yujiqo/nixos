{
  pkgs,
  user,
  ...
}: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
    ../../modules/nixos/desktop
  ];

  networking.hostName = "thinkpad";

  home-manager.users.${user} = {
    home.packages = with pkgs; [
      libreoffice # open source office
      gimp # image editor
    ];
    programs.yurice.desktop.libreofficePackage = pkgs.libreoffice;
  };

  # intel iris xe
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
