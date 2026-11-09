{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules."hyprland" = moduleWithSystem ({
    pkgs,
    self',
    ...
  }: {config, ...}: {
    nixpkgs.overlays = [
      (final: prev: {
        hyprland = self'.packages.wrappedHyprland;
      })
    ];
    programs.hyprland = {
      enable = true;
      withUWSM = true;
      package = pkgs.hyprland;
    };
  });
  perSystem = {
    pkgs,
    inputs',
    lib,
    ...
  }: {
    packages."wrappedHyprland" = inputs.wrappers.lib.wrapPackage {
      inherit pkgs;
      package = pkgs.hyprland;

      flags."--config" = ./hyprland.lua;
    };
  };
}
