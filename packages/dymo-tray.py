import subprocess
import sys

import usb.core
import usb.util
from PyQt6.QtCore import QThread, QTimer, pyqtSignal
from PyQt6.QtGui import QIcon
from PyQt6.QtWidgets import QApplication, QSystemTrayIcon


def read_roll():
    printer = usb.core.find(idVendor=0x0922, idProduct=0x0028)
    if printer is None:
        return "Niet aangesloten"

    jobs = subprocess.check_output(
        [sys.argv[1], "-W", "not-completed", "-o", "DYMO-LabelWriter-550"], timeout=3
    )
    if jobs.strip():
        return "Afdrukopdracht in de wachtrij"

    interface = printer.get_active_configuration()[(0, 0)]
    endpoints = {
        usb.util.endpoint_direction(ep.bEndpointAddress): ep
        for ep in interface
        if usb.util.endpoint_type(ep.bmAttributes) == usb.util.ENDPOINT_TYPE_BULK
    }
    if len(endpoints) != 2:
        return "Geen bidirectionele USB-interface"

    detached = printer.is_kernel_driver_active(0)
    if detached:
        printer.detach_kernel_driver(0)
    try:
        usb.util.claim_interface(printer, 0)
        # DYMO ReadStatus(lock=0), without starting a print job.
        if endpoints[usb.util.ENDPOINT_OUT].write(b"\x1bA\x00", timeout=1500) != 3:
            return "Onvolledige statusaanvraag"
        data = bytes(endpoints[usb.util.ENDPOINT_IN].read(64, timeout=2500))
    finally:
        usb.util.dispose_resources(printer)
        if detached:
            printer.attach_kernel_driver(0)

    # LabelWriter 550 Technical Reference, pp. 13–15.
    if len(data) != 32:
        return "Onvolledige printerstatus"
    roll = data[10] & 15
    if roll not in (5, 6, 7, 8):
        return {1: "Klep open", 2: "Geen rol", 9: "Vastgelopen"}.get(roll, "Rol onbekend")
    count = int.from_bytes(data[27:29], "little")
    sku = data[11:23].split(b"\0")[0].decode("ascii", "replace").strip()
    return f"{count} etiketten over\n{sku}".strip()


class RollReader(QThread):
    result = pyqtSignal(str)

    def run(self):
        try:
            status = read_roll()
        except subprocess.SubprocessError:
            status = "CUPS-wachtrij niet beschikbaar"
        except usb.core.USBError as error:
            status = f"USB-fout: {error}"
        self.result.emit("DYMO LabelWriter 550\n" + status)


app = QApplication(sys.argv)
app.setQuitOnLastWindowClosed(False)
tray = QSystemTrayIcon(QIcon.fromTheme("printer"))
reader = RollReader()
reader.result.connect(tray.setToolTip)
tray.activated.connect(lambda reason: reader.start())
tray.show()

timer = QTimer()
timer.timeout.connect(lambda: reader.start())
timer.start(60000)
reader.start()
app.exec()
reader.wait()
