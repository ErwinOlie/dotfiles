{
  boot.loader.systemd-boot.enable = true;

  boot.loader.efi.canTouchEfiVariables = true;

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

  networking.networkmanager.enable = true;

  services.resolved.enable = true;

  services.resolved.fallbackDns = [ "1.1.1.1" "9.9.9.9" ];

  services.displayManager.sddm.enable = true;

  services.desktopManager.plasma6.enable = true;

  users.users.erwin = {
    isNormalUser = true;

    extraGroups = [ "wheel" "networkmanager" ];
  };

  programs.git.enable = true;
  programs.firefox.enable = true;

  system.stateVersion = "25.11";
}
