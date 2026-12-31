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
  '';
}
