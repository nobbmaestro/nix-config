{
  self,
  inputs,
  ...
}:
{
  flake.wrappers.tmux-tether =
    {
      wlib,
      pkgs,
      lib,
      ...
    }:
    {
      imports = [ wlib.modules.default ];

      package = lib.mkDefault inputs.tmux-tether.packages.${pkgs.system}.default;
    };

  flake.modules.hjem.tmux-tether =
    { pkgs, ... }:
    {
      packages = [ self.packages.${pkgs.system}.tmux-tether ];

      xdg.config.files."tmux-tether/tmux-tether.yml".source = ./etc/tmux-tether.yml;
    };
}
