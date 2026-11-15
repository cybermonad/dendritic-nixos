{moduleWithSystem, ...}: {
  flake.nixosModules."heliumBrowser" = moduleWithSystem ({inputs, ...}: {
    imports = [
      inputs.helium-flake.nixosModules.default
    ];

    programs.helium = {
      enable = true;

      flags = [
        "--ozone-platform-hint=auto"
      ];
    };
  });
}
