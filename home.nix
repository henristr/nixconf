{
  config,
  pkgs,
  lib,
  hostname,
  ...
}: {
  imports =
    [
    ]
    ++ lib.optionals (hostname == "cachyos-vm") [
      ./modules/gui/gui.nix
    ]
    ++ lib.optionals (hostname == "wsl") [
      ./modules/wsl/wsl.nix
    ]
    ++ lib.optionals (hostname == "smtpad") [
      ./modules/gui/gui.nix
    ];

  home.username = "henri";
  home.homeDirectory = "/home/henri";

  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    alejandra
    bitwarden-cli
    fastfetch
    fetch
    go
    nerd-fonts.jetbrains-mono
    nodejs
    tack
    viu
  ];

  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      if test -f /usr/share/cachyos-fish-config/cachyos-config.fish
        source /usr/share/cachyos-fish-config/cachyos-config.fish
      end
    '';
    shellAliases = {
      dockerinstall = "sudo pacman -S docker docker-compose docker-buildx && sudo systemctl enable --now docker && sudo usermod -aG docker henri";
      expdesktop = "cd ~/nixconf && nix run github:nix-community/plasma-manager > modules/plasma/plasma.nix";
      hms = "nh home switch";
      update = "sudo pacman -Syu";
      smt = "curl -sL https://lehrerfolg.de/host-stefan-schmit.png | viu -";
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

  programs.secretspec = {
    enable = true;
    settings.defaults = {
      profile = "default";
      provider = "bw";
    };
  };

  programs.starship = {
    enable = true;
    enableFishIntegration = true;
    settings = fromTOML (builtins.readFile ./config/starship/starship.toml);
  };

  targets.genericLinux.enable = true;

  home.file = {
    ".config/fastfetch/config.jsonc".source = ./config/fastfetch/config.jsonc;
    ".config/fastfetch/logo/catppuccin_logo.png".source = ./config/fastfetch/logo/catppuccin_logo.png;
  };

  home.sessionVariables = {};

  systemd.user.sessionVariables = {};

  programs.home-manager.enable = true;
}
