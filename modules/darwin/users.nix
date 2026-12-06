{user, ...}: {
  system.primaryUser = user;

  users.users.${user}.home = "/Users/${user}";
}
