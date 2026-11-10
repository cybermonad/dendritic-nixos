{moduleWithSystem, ...}: {
  flake.nixosModules."wayscriberDeps" = moduleWithSystem ({pkgs, ...}: {
    # install dependencies
    environment.systemPackages = with pkgs; [
      wayscriber
      grim
      slurp
      wl-clipboard
    ];

    # enable systemd service
    systemd.user.services.wayscriber = {
      description = "Wayscriber Wayland screen annotation daemon";
      wantedBy = ["graphical-session.target"];
      partOf = ["graphical-session.target"];
      serviceConfig = {
        ExecStart = "${pkgs.wayscriber}/bin/wayscriber --daemon";
        Restart = "on-failure";
        RestartSec = "5s";
      };
    };
  });
}
