{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-desktop =
    { ... }:
    {
      imports = with inputs.self.modules.nixos; [
        system-tools
      ];

      services.displayManager.noctalia-greeter.enable = true;
      programs.sway.enable = true;

      services.xserver.xkb = {
        layout = "se";
        variant = "";
      };

      services.printing.enable = true;

      hardware.bluetooth.enable = true;
      hardware.bluetooth.powerOnBoot = true;

      hardware.i2c.enable = true;

      services.upower.enable = true;
      services.power-profiles-daemon.enable = true;

      services.pulseaudio.enable = false;
      security.rtkit.enable = true;
      services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        pulse.enable = true;
      };

      programs.firefox.enable = true;
    };

  flake.modules.hjem.nixos-desktop-apps = {
    imports = with inputs.self.modules.hjem; [
      kitty
      luciole
      noctalia-shell
      sway
    ];
  };
}
