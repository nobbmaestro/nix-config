{
  self,
  inputs,
  ...
}:
{
  flake.wrappers.noctalia-shell =
    {
      wlib,
      pkgs,
      lib,
      ...
    }:
    let
      colors = {
        version = 2;
        dark = {
          primary = "#b8bb26";
          on_primary = "#282828";
          secondary = "#fabd2f";
          on_secondary = "#282828";
          tertiary = "#83a598";
          on_tertiary = "#282828";
          error = "#fb4934";
          on_error = "#282828";
          surface = "#282828";
          on_surface = "#fbf1c7";
          surface_container = "#3c3836";
          on_surface_variant = "#ebdbb2";
          outline_variant = "#57514e";
          shadow = "#282828";
          hover = "#83a598";
          on_hover = "#282828";

          terminal = {
            foreground = "#fbf1c7";
            background = "#282828";
            cursor = "#fbf1c7";
            cursor_text = "#282828";
            selection_fg = "#282828";
            selection_bg = "#ebdbb2";
            normal = {
              black = "#282828";
              red = "#cc241d";
              green = "#98971a";
              yellow = "#d79921";
              blue = "#458588";
              magenta = "#b16286";
              cyan = "#689d6a";
              white = "#a89984";
            };

            bright = {
              black = "#928374";
              red = "#fb4934";
              green = "#b8bb26";
              yellow = "#fabd2f";
              blue = "#83a598";
              magenta = "#d3869b";
              cyan = "#8ec07c";
              white = "#ebdbb2";
            };
          };
        };
      };

      loginBoxSettings = {
        background_color = "surface_container";
        background_opacity = 0.88;
        background_radius = 12.0;
        center_password_text = false;
        input_opacity = 1.0;
        input_radius = 12.0;
        layout = "regular";
        show_caps_lock = true;
        show_keyboard_layout = true;
        show_login_button = true;
        show_media = false;
        show_media_controls = true;
        show_password_reveal = false;
        show_session_buttons = true;
        show_unlock_hint = false;
        show_weather = false;
      };

      pluginsDir = pkgs.runCommand "noctalia-plugins" { } ''
        mkdir -p $out
        ln -s ${inputs.noctalia-airpods-widget} $out/airpods
      '';

      settings = {
        shell = {
          avatar_path = "";
          clipboard_enabled = true;
          clipboard_auto_paste = "off";
          settings_show_advanced = false;
        };

        shell.greeter_sync = {
          auto_sync = true;
        };

        shell.launcher = {
          layout = "simple";
          compact = true;
          categories = false;
          category_icons_only = true;
          sort_by_usage = true;
          ignore_mouse = false;
          app_grid = false;
          search_position = "top";
          show_settings_button = false;
          pinned = [ ];
        };

        shell.launcher.providers.session = {
          global = true;
        };

        shell.screenshot = {
          directory = "~/Desktop";
        };

        wallpaper = {
          enabled = true;
          fill_mode = "crop";
          fill_color = "#000000";
          directory = self.wallpaperDir;
          transition = [
            "fade"
            "disc"
            "stripes"
            "wipe"
            "honeycomb"
          ];
        };

        wallpaper.default = {
          path = self.wallpapers.vermilionCliffs;
        };

        theme = {
          mode = "dark";
          source = "wallpaper";
          wallpaper_scheme = "m3-tonal-spot";
          builtin = "Eldritch";
          custom_palette = "custom";
        };

        theme.templates = {
          builtin_ids = [
            "luciole"
            "sway"
          ];
        };

        osd = {
          position = "bottom_center";
          background_opacity = 0.75;
          border_width = 0.0;
          hide_delay_ms = 2000;
          offset_y = 16;
        };

        lockscreen = {
          transition = [ "crt" ];
          transition_duration = 500;
        };

        lockscreen_widgets = {
          enabled = true;
          schema_version = 2;
          widget_order = [
            "lockscreen-login-box@eDP-1"
            "lockscreen-login-box@DP-1"
          ];
        };

        lockscreen_widgets.grid = {
          cell_size = 16;
          major_interval = 4;
          visible = true;
        };

        lockscreen_widgets.widget."lockscreen-login-box@eDP-1" = {
          type = "login_box";
          output = "eDP-1";
          placement_width = 1440.0;
          placement_height = 960.0;
          cx = 720.0;
          cy = 704.0;
          box_width = 800.0;
          box_height = 128.0;
          rotation = 0.0;
          settings = loginBoxSettings;
        };

        lockscreen_widgets.widget."lockscreen-login-box@DP-1" = {
          type = "login_box";
          output = "DP-1";
          placement_width = 3840.0;
          placement_height = 1600.0;
          cx = 1920.0;
          cy = 1418.0;
          box_width = 810.0;
          box_height = 196.0;
          rotation = 0.0;
          settings = loginBoxSettings;
        };

        idle = {
          pre_action_fade_seconds = 0;
          behavior_order = [
            "lock"
            "screen-off"
            "lock-and-suspend"
          ];
        };

        idle.behavior.lock = {
          action = "lock";
          enabled = false;
          timeout = 600.0;
        };

        idle.behavior.screen-off = {
          action = "screen_off";
          enabled = false;
          timeout = 660.0;
        };

        idle.behavior.lock-and-suspend = {
          action = "lock_and_suspend";
          enabled = true;
          timeout = 900.0;
        };

        brightness = {
          enable_ddcutil = true;
          sync_all_monitors = true;
        };

        nightlight = {
          enabled = true;
          temperature_day = 6500;
          temperature_night = 4000;
        };

        plugins = {
          enabled = [ "harveywuk/airpods" ];
          source = [
            {
              name = "nix";
              kind = "path";
              location = "${pluginsDir}";
              enabled = true;
            }
          ];
        };

        bar.main = {
          position = "top";
          margin_ends = 8;
          margin_edge = 8;
          padding = 10;
          thickness = 32;
          widget_spacing = 12;
          radius = 10;
          background_opacity = 0.93;
          font_scale = 1.25;
          start = [
            "control-center"
            "workspaces"
          ];
          center = [
            "notifications"
            "clock"
          ];
          end = [
            "tray"
            "airpods"
            "bluetooth"
            "network"
            "volume"
            "brightness"
            "battery"
          ];
        };

        widget.control-center = {
          custom_image = "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg";
          custom_image_colorize = true;
        };

        widget.volume = {
          show_label = false;
          scale = 1.25;
        };

        widget.bluetooth = {
          scale = 1.25;
        };

        widget.mic-volume = {
          type = "volume";
          device = "input";
        };

        widget.airpods = {
          type = "harveywuk/airpods:airpods";
        };

        widget.battery = {
          display_mode = "graphic";
          show_label = true;
          font_scale = 0.78;
        };

        widget.brightness = {
          show_label = false;
          scale = 1.25;
        };

        widget.network = {
          show_label = false;
          scale = 1.25;
        };

        widget.clock = {
          font_scale = 0.85;
        };

        widget.notifications = {
          hide_when_no_unread = true;
        };

        widget.workspaces = {
          occupied_color = "surface";
          active_pill_size = 1.75;
          inactive_pill_size = 0.9;
          change_color_on_hover = false;
        };

        widget.tray = {
          drawer = true;
          hide_passive = false;
          pinned = [ ];
        };
      };

      configHome = pkgs.runCommand "noctalia-config-home" { } ''
        mkdir -p $out/noctalia/palettes
        cp ${(pkgs.formats.toml { }).generate "config.toml" settings} $out/noctalia/config.toml
        cp ${pkgs.writeText "custom.json" (builtins.toJSON colors)} $out/noctalia/palettes/custom.json
      '';
    in
    {
      imports = [ wlib.modules.default ];

      package = lib.mkDefault (
        inputs.noctalia.packages.${pkgs.system}.default.overrideAttrs (prev: {
          patches = (prev.patches or [ ]) ++ [ ./workspaces-sort-across-monitors.patch ];
        })
      );

      wrapperImplementation = "binary";

      runtimePkgs = [ pkgs.ddcutil ];

      env = {
        NOCTALIA_CONFIG_HOME = configHome;
      };
    };

  perSystem =
    { pkgs, ... }:
    {
      wrappers.packages.noctalia-shell = pkgs.stdenv.hostPlatform.isDarwin;
    };

  flake.modules.hjem.noctalia-shell =
    { pkgs, ... }:
    {
      packages = [
        self.packages.${pkgs.system}.noctalia-shell
        pkgs.ddcutil
      ];
    };
}
