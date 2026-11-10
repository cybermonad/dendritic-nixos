{
  self,
  moduleWithSystem,
  ...
}: {
  flake.nixosModules."gnome" = moduleWithSystem (
    {pkgs, ...}: let
      modules = with self.nixosModules; [
        gnomeNoDefaultPkgs # import this module to start with a clean slate
      ];
    in {
      services = {
        displayManager.gdm.enable = true;
        desktopManager.gnome.enable = true;
      };

      programs.dconf.enable = true;

      imports = modules;

      environment = {
        sessionVariables = {
          NIXOS_OZONE_WL = "1";
        };

        etc = {
          "xdg/qt5ct/qt5ct.conf".text = ''
            [Appearance]
            style=adwaita-dark
          '';
          "xdg/qt6ct/qt6ct.conf".text = ''
            [Appearance]
            style=adwaita-dark
          '';
        };

        systemPackages = with pkgs; [
          dconf-editor
          # gnome-extension-manager
          gnome-tweaks
          adwaita-qt
          qadwaitadecorations
          qadwaitadecorations-qt6

          gnome-control-center

          # papers
          # decibels
          # showtime
        ];
      };

      qt = {
        enable = true;
        platformTheme = "qt5ct";
      };
    }
  );
}
