{
  inputs,
  ...
}:
{
  flake.modules.darwin.hjem = {
    imports = [
      inputs.hjem.darwinModules.default
    ];

    hjem.clobberByDefault = true;
  };

  flake.modules.nixos.hjem = {
    imports = [
      inputs.hjem.nixosModules.default
    ];

    hjem.clobberByDefault = true;
  };
}
