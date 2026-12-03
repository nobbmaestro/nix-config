{
  inputs,
  ...
}:
{
  flake.modules.nixos.framework-13-pro = {
    imports =
      with inputs.self.modules.nixos;
      [
        system-desktop
        norbertbatiuk
      ]
      ++ [ inputs.self.nixosModules.framework-13-pro ];

    networking.hostName = "framework-13-pro";

    services.fprintd.enable = true;
  };

  flake.nixosConfigurations = inputs.self.lib.mkNixos "x86_64-linux" "framework-13-pro";
}
