{ pkgs, ... }:

{
  services.printing = {
    enable = true;
    drivers = [ (pkgs.callPackage ../packages/dymo-lw550.nix { }) ];
  };

  hardware.printers.ensurePrinters = [
    {
      name = "DYMO-LabelWriter-550";
      deviceUri = "usb://DYMO/LabelWriter%20550";
      model = "lw550.ppd";
    }
  ];
}
