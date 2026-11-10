{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules."userLain" = moduleWithSystem ({pkgs, ...}: {
    users.users."lain" = {
      isNormalUser = true;
      initialPassword = "password";

      extraGroups = [
        "networkmanager"
        "wheel"
      ];
    };

    hjem = {
      extraModules = [inputs.hjem-impure.hjemModules.default];
      users = {
        lain = {
          impure.enable = true;
          directory = "/home/lain";
          files = {
            ".dotfiles/bar" = {
              type = "copy";
              enable = false;
              source = pkgs.writeTextFile {
                name = "file-foo";
                text = ''
                  file contents
                  new contents
                '';
              };
            };
          };
        };
      };
    };
  });
}
