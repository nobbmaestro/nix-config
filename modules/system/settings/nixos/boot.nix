{
  flake.modules.nixos.boot =
    { lib, pkgs, ... }:
    {
      boot.loader.systemd-boot.enable = lib.mkDefault true;
      boot.loader.efi.canTouchEfiVariables = lib.mkDefault true;
      boot.kernelPackages = lib.mkDefault pkgs.linuxPackages_latest;
    };
}
