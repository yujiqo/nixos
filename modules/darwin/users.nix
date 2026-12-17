{
  pkgs,
  user,
  ...
}: {
  system.primaryUser = user;

  # nix-darwin only sets the login shell for known users
  users.knownUsers = [user];

  users.users.${user} = {
    home = "/Users/${user}";
    uid = 501; # macos gives the first account uid 501
    shell = pkgs.fish;
  };
}
