{ pkgs, ... }:

{
  services.printing = {
    enable = true;
    drivers = [ (pkgs.callPackage ../packages/dymo-lw550.nix { }) ];
  };
}
