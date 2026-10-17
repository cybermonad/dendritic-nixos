{...}: {
  flake.nixosModules.user = {...}: {
    users.users.user01 = {
      isNormalUser = true;
      initialPassword = "password";
      extraGroups = [
        "root"
        "wheel"
      ];
    };
  };
}
