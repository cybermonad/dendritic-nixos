{moduleWithSystem, ...}: {
  flake.nixosModules."gnomeNoDefaultPkgs" = moduleWithSystem (
    {pkgs, ...}: {
      #completely disable all default gnome packages
      environment.gnome.excludePackages = with pkgs; [
        gnome-tour
        gnome-user-docs
        gnome-calculator
        gnome-calendar
        gnome-characters
        gnome-clocks
        gnome-contacts
        gnome-font-viewer
        gnome-logs
        gnome-maps
        gnome-music
        gnome-weather
        gnome-system-monitor
        gnome-connections
        gnome-disk-utility
        gnome-text-editor
        gnome-console
        gnome-shell-extensions # the default extensions app
        gnome-control-center # the default settings app

        # non-obvious default gnome packages
        simple-scan # document scanner
        totem # movie player
        yelp # help viewer
        showtime # video player
        decibels # audio player
        loupe # image viewer
        papers # document viewer
        seahorse # password manager
        baobab # disk usage analyzer
        epiphany # web browser
        evince # old document viewer
        geary # mail client
        snapshot # camera app
      ];
    }
  );
}
