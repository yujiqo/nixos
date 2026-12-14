{
  config,
  user,
  ...
}: {
  users.users.${user}.extraGroups = ["networkmanager"];

  networking = {
    nftables.enable = true;
    networkmanager = {
      enable = true;
      dns = "systemd-resolved";
      settings.connectivity.enabled = false;
    };

    firewall = {
      enable = true;

      trustedInterfaces = [config.services.tailscale.interfaceName];
    };
  };

  services.resolved = {
    enable = true;
    settings.Resolve = {
      DNSSEC = "allow-downgrade";
      fallbackDns = ["1.1.1.1" "8.8.8.8"];
    };
  };

  services.openssh.settings = {
    PermitRootLogin = "no";
    PasswordAuthentication = false;
  };

  programs.amnezia-vpn.enable = true;

  services.tailscale.openFirewall = true;
  # nftables is on, tailscale would pick iptables otherwise
  systemd.services.tailscaled.serviceConfig.Environment = ["TS_DEBUG_FIREWALL_MODE=nftables"];
  systemd.network.wait-online.enable = false;
  boot.initrd.systemd.network.wait-online.enable = false;
}
