{inputs, ...}: {
  perSystem = {system, ...}: {
    _module.args = {
      inherit inputs;

      pkgs = let
        config = {
          allowUnfree = true;

          permittedInsecurePackages = [
            "electron-40.10.5"
            "pnpm-10.29.2"
          ];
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
            inputs.helium-flake.overlays.default
          ];
        };
    };
  };
}
