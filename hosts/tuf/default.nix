{config, ...}: {
  imports = [
    ./hardware-configuration.nix
    ../../modules/nixos
    ../../modules/nixos/server
  ];

  networking.hostName = "tuf";

  # loads the nvidia driver, there is no x server here
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  # docker run --device nvidia.com/gpu=all
  hardware.nvidia-container-toolkit.enable = true;

  # libcuda for python wheels from uv
  programs.nix-ld.libraries = [config.hardware.nvidia.package];

  # stop charging at 60%, so it runs from the charger and the battery only covers power cuts
  services.udev.extraRules = ''
    ACTION=="add|change", SUBSYSTEM=="power_supply", KERNEL=="BAT*", ATTR{charge_control_end_threshold}!="60", ATTR{charge_control_end_threshold}="60"

    # nobody types on it, and a stray key could turn wifi off. the power button and usb keyboards still work
    ACTION=="add|change", SUBSYSTEM=="input", KERNEL=="input*", ATTR{name}=="AT Translated Set 2 keyboard|Asus W*|ELAN1203:*", ATTR{inhibited}="1"
  '';
}
