{
  # Deze computer start via UEFI. systemd-boot toont de geïnstalleerde
  # NixOS-generaties, zodat je na een mislukte update terug kunt.
  boot.loader.systemd-boot.enable = true;

  # Hiermee mag de installatie de opstartvermelding in UEFI bijwerken.
  # Zo hoef je de bootloader op deze computer niet handmatig te registreren.
  boot.loader.efi.canTouchEfiVariables = true;

  # NixOS heeft een hoofdpartitie nodig voor het systeem en de gebruikersbestanden.
  # De UUID blijft gelijk als Linux de schijven in een andere volgorde vindt.
  fileSystems."/" = {
    # Dit is de bestaande hoofdpartitie van deze computer.
    # Gebruik op andere hardware de UUID van de eigen hoofdpartitie.
    device = "/dev/disk/by-uuid/fa415e11-8e0e-4159-a0ed-ae626973fbe9";

    # De hoofdpartitie is als ext4 geformatteerd.
    # De opstartomgeving moet dit bestandssysteem kunnen lezen.
    fsType = "ext4";
  };

  # systemd-boot leest de opstartbestanden van de EFI-systeempartitie.
  # NixOS moet die bij updates op /boot kunnen bijwerken.
  fileSystems."/boot" = {
    # Deze UUID wijst naar de EFI-partitie van deze computer.
    # Zo komen nieuwe kernels op de partitie die de firmware leest.
    device = "/dev/disk/by-uuid/DD03-9459";

    # De EFI-partitie gebruikt FAT. Linux koppelt die aan via vfat,
    # zodat ook de UEFI-firmware de opgeslagen bestanden kan lezen.
    fsType = "vfat";

    # FAT kent geen Unix-rechten. Deze maskers beperken de toegang tot root
    # en beschermen zo ook de inhoud van de opstartomgeving tegen meelezen.
    options = [ "fmask=0077" "dmask=0077" ];
  };

  # Sommige netwerkkaarten werken pas als de driver firmware kan laden.
  # We nemen die mee zodat ook de eerste verbinding zonder download kan werken.
  hardware.enableRedistributableFirmware = true;

  # NetworkManager beheert wifi en bekabelde verbindingen vanuit Plasma.
  # Het haalt via DHCP onder meer een IP-adres en DNS-servers op.
  networking.networkmanager.enable = true;

  # Git heeft DNS nodig om github.com naar een IP-adres te vertalen.
  # NixOS laat NetworkManager de DNS-servers per verbinding aan resolved doorgeven.
  services.resolved.enable = true;

  # Zonder bekende DNS-server kan resolved terugvallen op Cloudflare en Quad9.
  # Deze reserve helpt alleen als er al een werkende internetverbinding is.
  services.resolved.fallbackDns = [ "1.1.1.1" "9.9.9.9" ];

  # SDDM biedt na het opstarten een grafisch aanmeldscherm.
  # Na aanmelding start het de desktopsessie van de gebruiker.
  services.displayManager.sddm.enable = true;

  # Plasma levert de gewenste grafische werkplek met vensterbeheer en paneel.
  # We gebruiken de standaardinstellingen zonder extra desktopconfiguratie.
  services.desktopManager.plasma6.enable = true;

  # Dit is het bestaande account voor dagelijks gebruik.
  # Dezelfde gebruikersnaam houdt de koppeling met /home/erwin in stand.
  users.users.erwin = {
    # Een normaal gebruikersaccount krijgt een eigen thuismap en inlogshell.
    # Zo kan Erwin zich zonder rootrechten aanmelden bij Plasma.
    isNormalUser = true;

    # Via wheel kan Erwin met sudo het systeem bijwerken.
    # Via networkmanager kan hij zelf wifi en andere verbindingen beheren.
    extraGroups = [ "wheel" "networkmanager" ];
  };

  # Alle gebruikers hebben Git nodig om deze configuratie te kunnen ophalen.
  # De NixOS-module installeert Git in het systeemprofiel voor elk account.
  programs.git.enable = true;

  # Deze waarde bewaart de compatibiliteit met de oorspronkelijke installatie.
  # Verhoog haar niet automatisch bij updates, omdat opslagformaten kunnen wijzigen.
  system.stateVersion = "25.11";
}
