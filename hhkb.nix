{
  pkgs,
  ...
}:

{
  # HHKB Professional HYBRID Type-S (PFU 04fe:0021) — raw HID access for keymap
  # tools (hhg / happy-hacking-gnu, WebHID, hidapi).
  #
  services.udev.packages = [
    (pkgs.writeTextFile {
      name = "hhkb-udev-rules";
      destination = "/etc/udev/rules.d/50-hhkb.rules";
      text = ''
        # HHKB Professional HYBRID Type-S (PFU 04fe:0021)
        KERNEL=="hidraw*", ATTRS{idVendor}=="04fe", TAG+="uaccess"
        SUBSYSTEM=="usb", ATTRS{idVendor}=="04fe", TAG+="uaccess"
      '';
    })
  ];
}
