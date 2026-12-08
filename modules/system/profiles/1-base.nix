{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-base =
    { ... }:
    {
      imports = with inputs.self.modules.nixos; [
        hjem

        boot
        locale
        networking
      ];

      nix.settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 15d";
      };

      nixpkgs.config.allowUnfree = true;

      system.stateVersion = "26.05";
    };

  flake.modules.darwin.system-base =
    {
      pkgs,
      ...
    }:
    {
      imports = with inputs.self.modules.darwin; [
        hjem
        homebrew

        macos-apps-fix
      ];

      # Determinate Systems manages the Nix daemon; nix-darwin must not conflict
      nix.enable = false;

      nixpkgs.config.allowUnfree = true;

      system.stateVersion = 6;

      environment.systemPackages = with inputs.nix-darwin.packages.${pkgs.stdenv.hostPlatform.system}; [
        darwin-option
        darwin-rebuild
        darwin-version
        darwin-uninstaller
      ];
    };
}
