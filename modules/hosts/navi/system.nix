{moduleWithSystem, ...}: {
  flake.nixosModules."naviConfiguration" = moduleWithSystem ({pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      git
      firefox
      vscodium
      crosspipe
      neovim
      qbittorrent
      tree-sitter
      ayugram-desktop
      zathura
      tmux
      ghostty
      keepassxc
      stow
      yash
      runapp
      alejandra
      mpv
      aria2
      pavucontrol
      gcc
      nixd
      spotify
      fastfetch
      obsidian
      unstable.oh-my-posh # stable version has no yash support
      chatbox
    ];

    programs.obs-studio.enable = true;

    time.timeZone = "Asia/Bishkek";

    i18n.defaultLocale = "en_US.UTF-8";

    fonts.packages = with pkgs; [
      nerd-fonts.ubuntu-sans
    ];

    i18n.extraLocaleSettings = {
      LC_ADDRESS = "en_US.UTF-8";
      LC_IDENTIFICATION = "en_US.UTF-8";
      LC_MEASUREMENT = "en_US.UTF-8";
      LC_MONETARY = "en_US.UTF-8";
      LC_NAME = "en_US.UTF-8";
      LC_NUMERIC = "en_US.UTF-8";
      LC_PAPER = "en_US.UTF-8";
      LC_TELEPHONE = "en_US.UTF-8";
      LC_TIME = "en_US.UTF-8";
    };

    services.xserver.xkb = {
      layout = "us";
      variant = "";
    };

    system.stateVersion = "26.05";
  });
}
