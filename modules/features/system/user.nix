{
  moduleWithSystem,
  inputs,
  ...
}: {
  flake.nixosModules."userLain" = let
    user = "lain";
    userHome = "/home/${user}";
  in
    moduleWithSystem ({pkgs, ...}: {
      users.users."${user}" = {
        isNormalUser = true;
        initialPassword = "password";

        extraGroups = [
          "networkmanager"
          "wheel"
        ];
      };

      hjem.extraModules = [inputs.hjem-impure.hjemModules.default];

      hjem.users."${user}" = {
        impure.enable = true;
        directory = "${userHome}";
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
    });
}
