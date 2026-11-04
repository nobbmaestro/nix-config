{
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
    { ... }:
    {
      xdg.config.files."tmux-tether/tmux-tether.yml".source = ./etc/tmux-tether.yml;
    };
}
