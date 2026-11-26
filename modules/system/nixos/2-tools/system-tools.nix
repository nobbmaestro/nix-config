{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-tools = {
    imports = with inputs.self.modules.nixos; [
      system-shell
    ];
  };
}
