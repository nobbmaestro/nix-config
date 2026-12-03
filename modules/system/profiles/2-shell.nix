{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-shell = {
    imports = with inputs.self.modules.nixos; [
      system-base

      zsh
    ];
  };

  flake.modules.darwin.system-shell = {
    imports = with inputs.self.modules.darwin; [
      system-base

      zsh
    ];
  };

  flake.modules.hjem.system-shell = {
    imports = with inputs.self.modules.hjem; [
      zsh
      lazyhis
      starship
    ];
  };
}
