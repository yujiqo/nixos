{
  inputs,
  user,
  ...
}: {
  imports = [inputs.home-manager.darwinModules.home-manager];

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = {inherit inputs;};
    users.${user}.imports = [../home-manager ../home-manager/darwin];
  };
}
