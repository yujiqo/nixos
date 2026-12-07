{
  inputs,
  user,
  ...
}: {
  imports = [inputs.home-manager.darwinModules.home-manager];

  home-manager.users.${user}.imports = [../home-manager/darwin];
}
