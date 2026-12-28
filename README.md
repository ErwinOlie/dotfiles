
sudo nixos-rebuild switch --flake .#thinkpad-x1

## DYMO LabelWriter 550 via USB

Bij de rebuild registreert NixOS de printer automatisch in CUPS als
[DYMO-LabelWriter-550](http://localhost:631/printers/DYMO-LabelWriter-550).
CUPS selecteert de printer op merk en model. Sluit daarom maar één
LabelWriter 550 tegelijk aan. Kies bij het afdrukken het juiste etiketformaat.
