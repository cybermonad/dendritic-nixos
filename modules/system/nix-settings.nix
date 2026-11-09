{inputs, ...}: {
  perSystem = {system, ...}: let
    config.allowUnfree = true;
  in {
    _module.args = {
      inherit inputs;
      pkgs = import inputs.nixpkgs {
        inherit system;
        inherit config;

        overlays = [
          (final: prev: {
            unstable = import inputs.nixpkgs-unstable {
              inherit system;
              inherit config;
            };
          })
        ];
      };
    };
  };
}
