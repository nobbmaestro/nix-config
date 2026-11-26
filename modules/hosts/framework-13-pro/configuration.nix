{
  inputs,
  ...
}:
{
  flake.modules.nixos.framework-13-pro = {
    imports =
      with inputs.self.modules.nixos;
      [
        system-tools
      ]
      ++ [ inputs.self.nixosModules.framework-13-pro ];
  };

  flake.nixosConfigurations = inputs.self.lib.mkNixos "x86_64_linux" "framework-13-pro";
}
