{
  self,
  inputs,
  ...
}: {
  flake.nixosConfigurations.newHost =
    inputs.nixpkgs.lib.nixosSystem {

    };
}
