{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-desktop = {
    imports = with inputs.self.modules.nixos; [
      system-tools

      airpods
      audio
      bluetooth
      gvfs
      i2c
      keyboard
      power
      usb
      xdg

      noctalia-greeter

      firefox
      sway
      wireshark
    ];
  };

  flake.modules.darwin.system-desktop = {
    imports = with inputs.self.modules.darwin; [
      system-tools

      dock
      fonts
      keyboard
      macos-defaults
      security
    ];

    nixpkgs.config.segger-jlink.acceptLicense = true;

    homebrew.casks = [
      "aldente"
      "alfred"
      "dictionaries"
      "figma"
      "logi-options+"
      "monitorcontrol"
      "obsidian"
      "parallels"
      "saleae-logic"
      "spotify"
      "stremio"
      "the-unarchiver"
      "whatsapp"
      "wireshark-app"
    ];
  };

  flake.modules.hjem.system-desktop = {
    imports = with inputs.self.modules.hjem; [
      kitty
    ];
  };

  flake.modules.hjem.system-desktop-nixos =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.hjem; [
        system-desktop

        luciole
        noctalia-shell
        sway
      ];

      packages = with pkgs; [
        keepassxc
        obsidian
        saleae-logic-2
        spotify
        thunderbird
        zapzap # whatsapp wrapper
      ];
    };

  flake.modules.hjem.system-desktop-darwin =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.hjem; [
        system-desktop

        aerospace
      ];

      packages = with pkgs; [
        segger-jlink
      ];
    };
}
