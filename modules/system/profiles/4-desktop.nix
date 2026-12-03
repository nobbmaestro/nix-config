{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-desktop = {
    imports = with inputs.self.modules.nixos; [
      system-tools

      audio
      bluetooth
      i2c
      keyboard
      power

      noctalia-greeter

      firefox
      sway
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

  flake.modules.hjem.system-desktop-nixos = {
    imports = with inputs.self.modules.hjem; [
      system-desktop

      luciole
      noctalia-shell
      sway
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
