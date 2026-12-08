{
  flake.modules.nixos.usb =
    { pkgs, ... }:
    {
      services.udisks2.enable = true;

      services.udev.packages = with pkgs; [
        saleae-logic-2
        stlink
      ];
    };
}
