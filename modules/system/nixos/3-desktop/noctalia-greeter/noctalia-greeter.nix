{
  inputs,
  ...
}:
{
  flake.modules.nixos.system-desktop =
    {
      config,
      pkgs,
      ...
    }:
    {
      imports = [ inputs.noctalia-greeter.nixosModules.default ];

      services.displayManager.noctalia-greeter = {
        enable = true;

        passwordless-sync-users = [ "norbertbatiuk" ];

        settings = {
          session.default = "sway.desktop";
          user.default = "norbertbatiuk";

          appearance = {
            hide_logo = true;

            scheme = "Synced";
            theme_mode = "dark";

            wallpaper = {
              path = "${
                ../../../../../assets/wallpapers/macos-big-sur-stock-night-lone-tree-sedimentary-rocks-6016x6016-3776.jpg
              }";
              fill_mode = "crop";
            };
          };

          clock = {
            enabled = true;
            position = "above-panel";
            time_format = "{:%H:%M}";
            date_format = "%A, %x";
          };

          output = {
            layout = "DP-1:0,0; eDP-1:1200,1600";
            scales = "DP-1:1; eDP-1:2";
            refresh_rate = "DP-1:75; eDP-1:120";
          };

          cursor = {
            theme = "Adwaita";
            size = 22;
            path = "${pkgs.adwaita-icon-theme}/share/icons";
          };

          keyboard = {
            layout = config.services.xserver.xkb.layout;
            options = "ctrl:nocaps";
          };

          pointer.accel_profile = "flat";

          auth.allow_empty_password = config.services.fprintd.enable;
        };
      };
    };
}
