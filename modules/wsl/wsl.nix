{
  pkgs,
  config,
  ...
}: {
  home.packages = with pkgs; [];

  programs.fish = {
    enable = true;
    shellAliases = {
      zed = "/mnt/c/Users/stric/AppData/Local/Programs/Zed/bin/zed";
    };
  };
}
