{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.thinkpad-x1 = nixpkgs.lib.nixosSystem {
      modules = [
        ./modules/base.nix
        ./modules/audio.nix
        ./hosts/thinkpad-x1.nix
      ];
    };
  };
}

