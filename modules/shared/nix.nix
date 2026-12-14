{inputs, ...}: {
  nix.settings = {
    experimental-features = ["nix-command" "flakes"];
    auto-optimise-store = true;
    flake-registry = "";
  };

  # the schedule option differs per platform: `dates` on nixos, `interval` on darwin
  nix.gc = {
    automatic = true;
    options = "--delete-older-than 7d";
  };

  nixpkgs = {
    overlays = [
      (final: _prev: {
        unstable = import inputs.nixpkgs-unstable {
          inherit (final) config;
          system = final.stdenv.hostPlatform.system;
        };
      })
    ];
    config.allowUnfree = true;
  };
}
