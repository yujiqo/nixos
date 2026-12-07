{
  services.openssh.extraConfig = ''
    PermitRootLogin no
    PasswordAuthentication no
  '';
}
