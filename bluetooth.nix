{
  config,
  lib,
  pkgs,
  ...
}:

{
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };

  services.udev.extraRules = ''
    # Motherboard Intel AX200 Bluetooth — deauthorize so only the ASUS
    # USB-BT500 dongle (0b05:190e) is used. Onboard Wi-Fi (PCI 8086:2723)
    # is unaffected (separate PCI function, not this USB device).
    SUBSYSTEM=="usb", ATTRS{idVendor}=="8087", ATTRS{idProduct}=="0029", ATTR{authorized}="0"
  '';
}
