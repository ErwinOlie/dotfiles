
sudo nixos-rebuild switch --flake .#thinkpad-x1

## DYMO LabelWriter 550 via USB

De module installeert de DYMO-driver voor de 5xx-serie en het printerprofiel
voor de LabelWriter 550. Voeg de printer na de rebuild eenmalig toe.

1. Sluit de printer via USB aan en zet hem aan.
2. Open [CUPS](http://localhost:631/admin) en kies **Add Printer**.
3. Selecteer de lokale DYMO onder **Local Printers** zodat CUPS het USB-adres
   van je printer gebruikt.
4. Kies **DYMO LabelWriter 550** als model en bevestig met **Add Printer**.
5. Kies bij **Set Default Options** het formaat van de geplaatste etiketten.
