{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-desktop = {
    imports = with inputs.self.modules.nixos; [
      system-tools
    ];

    services.displayManager.gdm.enable = true;
    services.desktopManager.gnome.enable = true;

    services.xserver.xkb = {
      layout = "se";
      variant = "";
    };

    services.printing.enable = true;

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

  flake.modules.hjem.nixos-desktop-apps =
    { pkgs, ... }:
    {
      imports = with inputs.self.modules.hjem; [
        kitty
      ];

      packages = with inputs.self.packages.${pkgs.system}; [
        kitty
      ];
    };
}
