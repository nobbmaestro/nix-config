{
  inputs,
  ...
}:
{
  flake.modules.darwin.system-desktop = {
    nixpkgs.config.segger-jlink.acceptLicense = true;

    imports = with inputs.self.modules.darwin; [
      system-tools
    ];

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

  flake.modules.hjem.macos-desktop-apps =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.hjem; [
        aerospace
        kitty
      ];

      packages = with pkgs; [
        segger-jlink
      ];
    };
}
