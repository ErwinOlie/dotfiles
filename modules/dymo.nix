{ pkgs, ... }:

{
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "dymo-status-udev";
      destination = "/etc/udev/rules.d/70-dymo-status.rules";
      text = ''
        SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{idVendor}=="0922", ATTR{idProduct}=="0028", TAG+="uaccess"
      '';
    })
  ];

  environment.systemPackages = [
    (pkgs.writeShellApplication {
      name = "dymo-status";
      runtimeInputs = [ pkgs.cups (pkgs.python3.withPackages (ps: [ ps.pyusb ])) ];
      text = ''
        jobs=$(lpstat -W not-completed -o DYMO-LabelWriter-550)
        if [[ -n "$jobs" ]]; then
          echo "Er staan nog DYMO-afdrukopdrachten in CUPS. Probeer het later opnieuw." >&2
          exit 1
        fi
        exec python3 ${../packages/dymo-status.py}
      '';
    })
  ];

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
