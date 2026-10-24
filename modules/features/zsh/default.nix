{inputs, ...}: {
  perSystem = {
    pkgs,
    lib,
    ...
  }: {
    packages.zsh = inputs.wrappers.wrappers.zsh.wrap {
      inherit pkgs;
      zshAliases = {
        some = "nvim";
        ff = lib.getExe pkgs.fastfetch;
        cat = lib.getExe pkgs.bat;
      };
      zshrc.content = ''
        export SOME=some
      '';
    };
  };
}
