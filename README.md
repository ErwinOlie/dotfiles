
sudo nixos-rebuild switch --flake .#thinkpad-x1

## Resterende etiketten

Voer `dymo-status` uit in een lokale sessie op de ThinkPad. Na de eerste
rebuild moet je de USB-kabel mogelijk opnieuw aansluiten voor de toegangsrechten.

Het commando vraagt de LabelWriter 550 rechtstreeks om de printerstatus,
rolstatus, het artikelnummer en het resterende aantal etiketten. Als er nog
afdrukopdrachten staan, probeer het dan opnieuw zodra de DYMO-wachtrij leeg is.
