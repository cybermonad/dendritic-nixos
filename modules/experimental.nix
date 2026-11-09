{...}: {
  flake.nixosModules."experimentalFeatures" = {pkgs, ...}: {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
