{
  lib,
  ...
}:
{
  options.flake.wallpaperDir = lib.mkOption {
    type = lib.types.path;
  };

  options.flake.wallpapers = lib.mkOption {
    type = lib.types.attrsOf lib.types.path;
    default = { };
  };

  config.flake = {
    wallpaperDir = ../assets/wallpapers;
    wallpapers = {
      vermilionCliffs = ../assets/wallpapers/vermilion-cliffs-lone-tree-night.jpg;
    };
  };
}
