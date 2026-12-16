{
  nixpkgs.hostPlatform = "x86_64-linux";
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  # Use legacy Intel HDA for the internal speakers.
  boot.extraModprobeConfig = ''
    options snd-intel-dspcfg dsp_driver=1
  '';

  fileSystems."/" = {
    device = "/dev/disk/by-uuid/fa415e11-8e0e-4159-a0ed-ae626973fbe9";
    fsType = "ext4";
  };

  fileSystems."/boot" = {
    device = "/dev/disk/by-uuid/DD03-9459";
    fsType = "vfat";
    options = [ "fmask=0077" "dmask=0077" ];
  };

  hardware.enableRedistributableFirmware = true;
  system.stateVersion = "25.11";
}

