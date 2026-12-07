{
  inputs,
  user,
  ...
}: {
  imports = [inputs.home-manager.nixosModules.home-manager];

  home-manager.users.${user}.imports = [../home-manager/linux];
}
