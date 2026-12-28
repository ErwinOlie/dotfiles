import errno
import sys

import usb.core
import usb.util


def read_status():
    printer = usb.core.find(idVendor=0x0922, idProduct=0x0028)
    if printer is None:
        sys.exit("Geen DYMO LabelWriter 550 gevonden via USB.")

    interface = printer.get_active_configuration()[(0, 0)]
    endpoints = {
        usb.util.endpoint_direction(ep.bEndpointAddress): ep
        for ep in interface
        if usb.util.endpoint_type(ep.bmAttributes) == usb.util.ENDPOINT_TYPE_BULK
    }
    if len(endpoints) != 2:
        sys.exit("Geen bidirectionele USB-interface gevonden.")

    # Temporarily release usblp. A userspace claim by CUPS stays intact.
    detached = printer.is_kernel_driver_active(0)
    if detached:
        printer.detach_kernel_driver(0)
    try:
        usb.util.claim_interface(printer, 0)
        # Match DYMO's ReadStatus(lock=0) without starting a print job.
        if endpoints[usb.util.ENDPOINT_OUT].write(b"\x1bA\x00", timeout=1500) != 3:
            sys.exit("Onvolledige statusaanvraag.")
        return bytes(endpoints[usb.util.ENDPOINT_IN].read(64, timeout=2500))
    finally:
        usb.util.dispose_resources(printer)
        if detached:
            printer.attach_kernel_driver(0)


try:
    data = read_status()
except usb.core.USBError as error:
    if error.errno == errno.EBUSY:
        sys.exit("Printer in gebruik. Probeer het straks opnieuw.")
    sys.exit(f"Kan de DYMO niet uitlezen via USB ({error}).")

# LabelWriter 550 Technical Reference, pp. 13–15 (Print Status Response).
if len(data) != 32:
    sys.exit(f"Onverwachte statuslengte ({len(data)} bytes).")

states = ["Gereed", "Bezig met afdrukken", "Fout", "Geannuleerd", "Bezet", "Vrijgegeven"]
rolls = [
    "Onbekend", "Klep open", "Geen rol", "Verkeerd geplaatst", "Wordt gelezen",
    "Leeg", "Bijna op", "Weinig etiketten", "OK", "Vastgelopen", "Niet herkend",
]
state = data[0] & 7
roll = data[10] & 15
sku = data[11:23].split(b"\0")[0].decode("ascii", "replace").strip()
remaining = int.from_bytes(data[27:29], "little")

print("DYMO LabelWriter 550")
print("Status:", states[state] if state < len(states) else "Onbekend")
print("Rol:", rolls[roll] if roll < len(rolls) else "Onbekend")
print("Artikelnummer:", sku if sku and sku.isprintable() else "Onbekend")
print("Resterende etiketten:", remaining if roll in (5, 6, 7, 8) else "Onbekend")
