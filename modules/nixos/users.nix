{
  pkgs,
  user,
  ...
}: {
  users.users.${user} = {
    isNormalUser = true;
    shell = pkgs.fish;
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIGAXjM2KIOwW/GjvGwMKH/M6clY72yDQB8fmKe9gwwq4 mac"
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDc1KJpjDXOqnBF2itwEmeIL0ESl0zHNjE+fv355cAjC thinkpad"
    ];
    extraGroups = ["wheel"];
  };
}
