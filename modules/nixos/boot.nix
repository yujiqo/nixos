{
  boot = {
    initrd = {
      compressor = "zstd";
    };

    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 10;
      };

      efi.canTouchEfiVariables = true;
      timeout = 5;
    };
  };
}
