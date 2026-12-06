{pkgs, ...}: {
  nix = {
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    channel.enable = false;
  };

  programs.nix-ld.enable = true;
  programs.nix-ld.libraries = with pkgs; [
    stdenv.cc.cc.lib
    zlib
    alsa-lib
    wayland
    libxkbcommon
    libglvnd
  ];

  environment.systemPackages = [pkgs.busybox];

  environment.variables.SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";

  system.stateVersion = "26.05";
}
