{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.11";

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.thinkpad-x1 = nixpkgs.lib.nixosSystem {
      modules = [
        ./base.nix
        ./thinkpad-x1.nix
      ];
    };
  };
}

