{
  services.minecraft-server = {
    enable = true;
    eula = true;
    openFirewall = true;
    # leaves about half of tuf's 8gb for everything else
    jvmOpts = "-Xms1G -Xmx3G";
  };
}
