{user, ...}: {
  users.users.${user}.extraGroups = ["libvirtd"];

  virtualisation.docker.enable = true;
  virtualisation.libvirtd.enable = true;
  virtualisation.spiceUSBRedirection.enable = true;
  programs.virt-manager.enable = true;
  networking.firewall.trustedInterfaces = ["virbr0"];
}
