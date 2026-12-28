{ pkgs, ... }:

{
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "dymo-tray-udev";
      destination = "/etc/udev/rules.d/70-dymo-tray.rules";
      text = ''
        SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="0922", ATTR{idProduct}=="0028", TAG+="uaccess"
      '';
    })
  ];

  environment.etc."xdg/autostart/dymo-tray.desktop".text =
    let
      python = pkgs.python3.withPackages (ps: [ ps.pyqt6 ps.pyusb ]);
    in
    ''
      [Desktop Entry]
      Type=Application
      Name=DYMO LabelWriter 550
      Icon=printer
      OnlyShowIn=KDE;
      Exec=${python}/bin/python3 ${../packages/dymo-tray.py} ${pkgs.cups}/bin/lpstat
    '';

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
