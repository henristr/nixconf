{
  description = "Home Manager configuration of henri";

  inputs = {};

  outputs = {self, ...} @ args: let
    inputs = (import ./.tack) {
      overrides = args.tackOverrides or {};
    };

    system = "x86_64-linux";
    pkgs = inputs.nixpkgs.legacyPackages.${system};
  in {
    homeConfigurations = {
      "henri@cachyos-vm" = inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {hostname = "cachyos-vm";};
        modules = [
          inputs.plasma-manager.homeModules.plasma-manager
          ./home.nix
          ./modules/plasma/plasma.nix
        ];
      };

      "henri@Windows" = inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {hostname = "wsl";};
        modules = [
          inputs.plasma-manager.homeModules.plasma-manager
          ./home.nix
        ];
      };

      "henri@smtpad" = inputs.home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
        extraSpecialArgs = {hostname = "smtpad";};
        modules = [
          inputs.plasma-manager.homeModules.plasma-manager
          ./home.nix
          ./modules/plasma/plasma.nix
        ];
      };

    };
  };
}
