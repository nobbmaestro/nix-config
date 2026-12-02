{ inputs, ... }:
{
  flake.modules.hjem.luciole = {
    imports = [ inputs.luciole.hjemModules.default ];

    programs.luciole.enable = true;
  };
}
