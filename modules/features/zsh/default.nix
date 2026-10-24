{
  inputs,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules.zsh = moduleWithSystem ({
    pkgs,
    self',
    ...
  }: {
    nixpkgs.overlays = [
      (final: prev: {
        zsh = self'.packages.zsh;
      })
    ];

    programs.zsh = {
      enable = true;
    };
  });
  perSystem = {
    pkgs,
    unstablePkgs,
    inputs',
    lib,
    ...
  }: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;
      zshAliases = {
        some = lib.getExe unstablePkgs.vim;
        v = lib.getExe inputs'.nvim.packages.default;
        ff = lib.getExe pkgs.fastfetch;
        cat = lib.getExe pkgs.bat;
      };
      zshrc.content = ''
        export SOME=some
      '';
    };
  };
}
