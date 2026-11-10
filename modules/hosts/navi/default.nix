{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations."navi" = inputs.nixpkgs.lib.nixosSystem {
    modules = with self.nixosModules; [
      naviConfiguration
      enableFlakesCommands
      system
      sound
      kanata
      wayscriber
      gnome
      inputs.hjem.nixosModules.default
    ];
  };
}
