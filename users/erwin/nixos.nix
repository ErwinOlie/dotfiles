{
  users.users.erwin = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" ];
  };

  home-manager.users.erwin = import ./home.nix;
}
