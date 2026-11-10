{...}: {
  flake.nixosModules."enableFlakesCommands" = {...}: {
    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
