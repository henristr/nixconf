{
  pkgs,
  config,
  ...
}: {
  home.packages = with pkgs; [
    bitwarden-desktop
    mission-center
    neohtop
    kdePackages.spectacle
  ];

  programs.wezterm = {
    enable = true;
    extraConfig = builtins.readFile ../../config/wezterm/.wezterm.lua;
  };

  programs.zed-editor = {
    enable = true;
  };

  programs.fish = {
    enable = true;
    shellAliases = {
      zed = "zeditor";
    };
  };

  home.sessionVariables = {
    ZED_ALLOW_EMULATED_GPU = 1;
    SSH_AUTH_SOCK = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
  };

  systemd.user.sessionVariables = {
    ZED_ALLOW_EMULATED_GPU = 1;
    SSH_AUTH_SOCK = "${config.home.homeDirectory}/.bitwarden-ssh-agent.sock";
  };
}
