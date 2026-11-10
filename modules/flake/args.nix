{inputs, ...}: {
  perSystem = {system, ...}: {
    _module.args = {
      inherit inputs;

      pkgs = let
        config = {
          allowUnfree = true;
          # permittedInsecurePackages = [];
        };

        overlayUnstable = final: prev: {
          unstable = import inputs.nixpkgs-unstable {
            inherit system config;
          };
        };
      in
        import inputs.nixpkgs {
          inherit system config;

          overlays = [
            overlayUnstable
          ];
        };
    };
  };
}
