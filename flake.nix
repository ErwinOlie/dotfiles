{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  inputs.home-manager = {
    url = "github:nix-community/home-manager/release-26.11";
    inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { nixpkgs, home-manager, ... }: {
    nixosConfigurations.thinkpad-x1 = nixpkgs.lib.nixosSystem {
      modules = [
        ./modules/base.nix
        ./modules/audio.nix
        ./modules/dymo.nix
        ./hosts/thinkpad-x1.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.erwin = import ./home/erwin.nix;
        }
      ];
    };
  };
}
