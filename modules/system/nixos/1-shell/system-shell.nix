{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-shell = {
    imports = with inputs.self.modules.nixos; [
      system-base
    ];

    programs.zsh.enable = true;
  };
}
