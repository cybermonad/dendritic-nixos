{moduleWithSystem, ...}: {
  flake.nixosModules."naviConfiguration" = moduleWithSystem ({pkgs, ...}: {
    environment.systemPackages = with pkgs; [
      git
      unstable.kelivo # AI chat app, not available in stable
      cmatrix
      firefox
      vscodium
      exiftool # metadata extraction tool
      crosspipe
      neovim
      qbittorrent
      tree-sitter
      steam-run
      ayugram-desktop
      zathura
      tmux
      ghostty
      keepassxc
      stow
      yash
      runapp
      alejandra # nix language formatter
      mpv
      aria2
      pavucontrol
      gcc
      nixd
      spotify
      fastfetch
      obsidian
      unstable.oh-my-posh # stable version has no yash support
      trash-cli
    ];

    programs.obs-studio.enable = true;

    programs.appimage = {
      enable = true;
      binfmt = true;
    };

    time.timeZone = "Asia/Bishkek";

    fonts.packages = with pkgs; [
      nerd-fonts.ubuntu
      nerd-fonts.ubuntu-sans
      nerd-fonts.ubuntu-mono
    ];

    i18n.defaultLocale = "en_US.UTF-8";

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
