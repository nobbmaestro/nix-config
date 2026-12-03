{
  # Required by ddcutil, which noctalia uses to control external monitor brightness.

  flake.modules.nixos.i2c = {
    hardware.i2c.enable = true;
  };
}
