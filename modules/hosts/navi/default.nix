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
      # inputs.disko.nixosModules.disko
      # inputs.preservation.nixosModules.default
      inputs.hjem.nixosModules.default
    ];
  };
}
