{pkgs, ...}: {
  home.packages = with pkgs; [
    # --- cli ---
    starship # fish prompt stylizer
    wimlib # for setting up windows iso on mac
  ];
}
