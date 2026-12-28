{
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  networking.networkmanager.enable = true;
  time.timeZone = "Europe/Amsterdam";

  services.displayManager.sddm.enable = true;
  services.desktopManager.plasma6.enable = true;

  users.users.erwin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  programs.git.enable = true;
  programs.firefox.enable = true;
}

