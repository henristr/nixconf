{
  config,
  pkgs,
  ...
}: {
  home.username = "henri";
  home.homeDirectory = "/home/henri";

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    alejandra
    bitwarden-desktop
    bitwarden-cli
    fetch
    go
    nerd-fonts.jetbrains-mono
    neohtop
    nodejs
    secretspec
    kdePackages.spectacle
    viu
  ];

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      source /usr/share/cachyos-fish-config/cachyos-config.fish
    '';
    shellAliases = {
      dockerinstall = "sudo pacman -S docker docker-compose docker-buildx && sudo systemctl enable --now docker && sudo usermod -aG docker henri";
      expdesktop = "cd ~/nixconf && nix run github:nix-community/plasma-manager > modules/plasma/plasma.nix";
      hms = "nh home switch";
      update = "sudo pacman -Syu";
      smt = "curl -sL https://lehrerfolg.de/host-stefan-schmit.png | viu -";
      zed = "zeditor";
    };
  };

  programs.git = {
    enable = true;
    settings = {
      user.name = "henristr";
      user.email = "strickerhenri@gmail.com";
      init.defaultBranch = "main";
    };
  };

  programs.nh = {
    enable = true;
    flake = "/home/henri/nixconf";
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    settings = fromTOML (builtins.readFile ./config/starship/starship.toml);
  };

  programs.wezterm = {
    enable = true;
    extraConfig = builtins.readFile ./config/wezterm/.wezterm.lua;
  };

  programs.zed-editor = {
    enable = true;
  };

  targets.genericLinux.enable = true;

  home.file = {
    ".config/fastfetch/config.jsonc".source = ./config/fastfetch/config.jsonc;
    ".config/fastfetch/logo/catppuccin_logo.png".source = ./config/fastfetch/logo/catppuccin_logo.png;
  };

  home.sessionVariables = {
    ZED_ALLOW_EMULATED_GPU = 1;
    SSH_AUTH_SOCK = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
  };

  systemd.user.sessionVariables = {
    ZED_ALLOW_EMULATED_GPU = 1;
    SSH_AUTH_SOCK = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
  };

  programs.home-manager.enable = true;
}
