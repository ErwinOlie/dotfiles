{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  inputs.home-manager = {
    url = "github:nix-community/home-manager/release-26.11";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, ... }:
    let
      mkHost = host: nixpkgs.lib.nixosSystem {
        modules = [
          ./modules/base.nix
          ./modules/audio.nix
          host
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.erwin = import ./home/erwin.nix;
            };
          }
        ];
      };
    in {
      nixosConfigurations = {
        thinkpad-x1 = mkHost ./hosts/thinkpad-x1.nix;
      };
    };
}
