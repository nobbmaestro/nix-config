{
  inputs,
  ...
}:
{
  flake.modules.nixos.airpods = {
    imports = [ inputs.librepods.nixosModules.default ];

    services.librepods.enable = true;
  };
}
