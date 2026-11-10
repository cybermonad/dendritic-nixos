{self, ...}: {
  flake.nixosModules."wayscriber" = {
    imports = [
      self.nixosModules.wayscriberDeps
    ];
  };
}
