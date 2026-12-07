{pkgs, ...}: {
  nix = {
    gc.dates = "weekly";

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

  environment.systemPackages = [pkgs.busybox]; # for vi

  environment.variables.SSL_CERT_FILE = "/etc/ssl/certs/ca-certificates.crt";

  system.stateVersion = "26.05";
}
