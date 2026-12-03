{
  inputs,
  ...
}:
{
  flake.nixosModules.framework-13-pro =
    {
      config,
      lib,
      pkgs,
      modulesPath,
      ...
    }:
    {
      imports = [
        (modulesPath + "/installer/scan/not-detected.nix")
        inputs.nixos-hardware.nixosModules.framework-intel-core-ultra-series3
      ];

      boot.initrd.availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "nvme"
        "usb_storage"
        "sd_mod"
      ];
      boot.initrd.kernelModules = [ ];
      boot.kernelModules = [ "kvm-intel" ];
      boot.extraModulePackages = [ ];

      fileSystems."/" = {
        device = "/dev/mapper/luks-ed100142-08de-4719-b2ce-6558a8b44e8d";
        fsType = "ext4";
      };

      boot.initrd.luks.devices."luks-ed100142-08de-4719-b2ce-6558a8b44e8d".device =
        "/dev/disk/by-uuid/ed100142-08de-4719-b2ce-6558a8b44e8d";
      boot.initrd.luks.devices."luks-cdc90883-f32f-4cbc-abaa-524047bc5fc2".device =
        "/dev/disk/by-uuid/cdc90883-f32f-4cbc-abaa-524047bc5fc2";

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/C7EC-0761";
        fsType = "vfat";
        options = [
          "fmask=0077"
          "dmask=0077"
        ];
      };

      swapDevices = [
        { device = "/dev/mapper/luks-cdc90883-f32f-4cbc-abaa-524047bc5fc2"; }
      ];

      nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";
      hardware.cpu.intel.npu.enable = true;
      hardware.cpu.intel.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
    };
}
