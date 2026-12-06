{
  config,
  inputs,
  lib,
  ...
}: {
  imports =
    [./hardware-configuration.nix]
    ++ lib.attrValues inputs.self.nixosModules;

  networking.hostName = "tuf";

  home-manager.users.yujiqo = import ../home-manager/home.nix;

  programs.yurice.greeter.niriExtraConfig = ''
    output "eDP-1" {
      scale 1
    }
  '';

  # nvidia dgpu, rendered via prime offload from the intel igpu
  services.xserver.videoDrivers = ["nvidia"];
  hardware.nvidia = {
    open = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;

    modesetting.enable = true;

    prime = {
      offload.enable = true;

      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
    };

    powerManagement = {
      enable = false;
      finegrained = false;
    };
  };
}
