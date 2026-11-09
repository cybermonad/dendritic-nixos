{self, ...}: {
  # this module may not be imported alongside its children
  flake.nixosModules.system = {...}: let
    modules = with self.nixosModules; [
      userLain
      networking
      bootloader
      imports
    ];
  in {
    imports = modules;
  };
}
