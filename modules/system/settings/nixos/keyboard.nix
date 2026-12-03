{
  flake.modules.nixos.keyboard = {
    services.xserver.xkb = {
      layout = "se";
      variant = "";
    };
  };
}
