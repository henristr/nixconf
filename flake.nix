{
  description = "Home Manager configuration of henri";

  inputs = {};

  outputs = {self, ...} @ args: let
    inputs = (import ./.tack) {
      overrides = args.tackOverrides or {};
    };

    hosts = {
      "henri@cachyos-vm" = {
        system = "x86_64-linux";
        hostname = "cachyos-vm";
        plasma = true;
      };
      "henri@Windows" = {
        system = "x86_64-linux";
        hostname = "wsl";
        plasma = false;
      };
      "henri@smtpad" = {
        system = "x86_64-linux";
        hostname = "smtpad";
        plasma = true;
      };
      "henri@henri-pi" = {
        system = "aarch64-linux";
        hostname = "henri-pi";
        plasma = false;
      };
    };

    mkHome = _name: {system, hostname, plasma ? false}:
      inputs.home-manager.lib.homeManagerConfiguration {
        pkgs = inputs.nixpkgs.legacyPackages.${system};
        extraSpecialArgs = {inherit hostname system;};
        modules =
          [
            inputs.plasma-manager.homeModules.plasma-manager
            ./home.nix
          ]
          ++ (if plasma then [./modules/plasma/plasma.nix] else []);
      };
  in {
    homeConfigurations = builtins.mapAttrs mkHome hosts;
  };
}
