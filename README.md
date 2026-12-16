
sudo nixos-rebuild switch --flake .#thinkpad-x1

## DYMO-labelprinter

Na de rebuild kun je de printer toevoegen via [CUPS](http://localhost:631/admin).
Kies **Add Printer**, selecteer je printer en kies het bijbehorende DYMO-model.
Stel vervolgens bij **Set Default Options** het formaat van je etiketten in.

De module gebruikt `cups-dymo`. Staat je model niet in de lijst, controleer
dan of er voor dat model een andere driver nodig is.
