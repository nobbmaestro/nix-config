{
  self,
  ...
}:
{
  flake.wrappers.sway =
    {
      wlib,
      lib,
      pkgs,
      ...
    }:
    {
      imports = [ wlib.modules.default ];

      package = lib.mkDefault pkgs.swayfx;
    };

  perSystem =
    { pkgs, ... }:
    {
      wrappers.packages.sway = pkgs.stdenv.hostPlatform.isDarwin;
    };

  flake.modules.hjem.sway =
    {
      pkgs,
      lib,
      ...
    }:
    let
      terminal = "kitty";

      noctaliaExe = lib.getExe self.packages.${pkgs.system}.noctalia-shell;

      udiskieExe = lib.getExe pkgs.udiskie;

      ws = builtins.elemAt [
        "0:home"
        "1:term"
        "2:web"
        "3:dev-web"
        "4:chat"
        "5:mail"
        "6:notes"
        "7:other-1"
        "8:other-2"
        "9:other-3"
      ];
    in
    {
      packages = [
        self.packages.${pkgs.system}.sway
        pkgs.adwaita-icon-theme
        pkgs.wl-clipboard
        pkgs.udiskie
      ];

      xdg.config.files."sway/config".source = pkgs.writeText "sway-config" ''
        set $mod Mod4
        set $term ${terminal}

        set $ws0 "${ws 0}"
        set $ws1 "${ws 1}"
        set $ws2 "${ws 2}"
        set $ws3 "${ws 3}"
        set $ws4 "${ws 4}"
        set $ws5 "${ws 5}"
        set $ws6 "${ws 6}"
        set $ws7 "${ws 7}"
        set $ws8 "${ws 8}"
        set $ws9 "${ws 9}"

        output "LG Electronics LG HDR WQHD 0x000A0C4F" {
            mode 3840x1600@75Hz
            scale 1
            position 0 0
        }

        output eDP-1 {
            mode 2880x1920@120Hz
            scale 1.9
            position 1200 1600
        }

        input "type:keyboard" {
            xkb_layout "se"
            repeat_rate 40
            repeat_delay 250
            xkb_options ctrl:nocaps
        }

        input "type:touchpad" {
            natural_scroll enabled
            tap enabled
            tap_button_map lrm
            click_method clickfinger
        }

        input "type:pointer" {
            accel_profile "flat"
        }

        # Cursor configuration
        seat seat0 xcursor_theme Adwaita 22

        focus_follows_mouse yes
        focus_on_window_activation focus

        # Styling of the tiled windows
        default_border pixel 1
        default_floating_border pixel 1
        corner_radius 10
        gaps inner 8
        smart_gaps off
        smart_borders on
        blur enable

        client.focused          #FFFFFF #FFFFFF #000000 #FFFFFF #FFFFFF
        client.focused_inactive #00000000 #00000000 #FFFFFF #00000000 #00000000
        client.unfocused        #00000000 #00000000 #FFFFFF #00000000 #00000000

        # See: https://man.archlinux.org/man/sway.5#COMMANDS

        # Terminal and closing the focused window
        bindsym $mod+Return exec $term
        bindsym $mod+q kill

        # Layout state of the focused window
        bindsym $mod+f fullscreen toggle
        bindsym $mod+Shift+f floating toggle

        # Move focus between windows, vim keys or arrows
        bindsym $mod+h focus left
        bindsym $mod+l focus right
        bindsym $mod+j focus down
        bindsym $mod+k focus up

        bindsym $mod+Left focus left
        bindsym $mod+Right focus right
        bindsym $mod+Down focus down
        bindsym $mod+Up focus up

        # Move the focused window within its workspace
        bindsym $mod+Shift+h move left
        bindsym $mod+Shift+l move right
        bindsym $mod+Shift+j move down
        bindsym $mod+Shift+k move up

        # Switch workspace
        bindsym $mod+1 workspace $ws1
        bindsym $mod+2 workspace $ws2
        bindsym $mod+3 workspace $ws3
        bindsym $mod+4 workspace $ws4
        bindsym $mod+5 workspace $ws5
        bindsym $mod+6 workspace $ws6
        bindsym $mod+7 workspace $ws7
        bindsym $mod+8 workspace $ws8
        bindsym $mod+9 workspace $ws9
        bindsym $mod+0 workspace $ws0

        # Send the focused window to another workspace
        bindsym $mod+Shift+1 move container to workspace $ws1
        bindsym $mod+Shift+2 move container to workspace $ws2
        bindsym $mod+Shift+3 move container to workspace $ws3
        bindsym $mod+Shift+4 move container to workspace $ws4
        bindsym $mod+Shift+5 move container to workspace $ws5
        bindsym $mod+Shift+6 move container to workspace $ws6
        bindsym $mod+Shift+7 move container to workspace $ws7
        bindsym $mod+Shift+8 move container to workspace $ws8
        bindsym $mod+Shift+9 move container to workspace $ws9
        bindsym $mod+Shift+0 move container to workspace $ws0

        # Move the current workspace to another display
        bindsym $mod+Mod1+h move workspace to output left
        bindsym $mod+Mod1+l move workspace to output right
        bindsym $mod+Mod1+j move workspace to output down
        bindsym $mod+Mod1+k move workspace to output up

        bindsym $mod+Mod1+Left move workspace to output left
        bindsym $mod+Mod1+Right move workspace to output right
        bindsym $mod+Mod1+Down move workspace to output down
        bindsym $mod+Mod1+Up move workspace to output up

        # Launcher, clipboard history and file manager
        bindsym $mod+space exec ${noctaliaExe} msg panel-toggle launcher
        bindsym $mod+y exec ${noctaliaExe} msg panel-toggle clipboard
        bindsym $mod+e exec luciole

        # Screenshot and control center
        bindsym F11 exec ${noctaliaExe} msg screenshot-region
        bindsym F12 exec ${noctaliaExe} msg panel-toggle control-center

        # Media keys
        bindsym F4 exec ${noctaliaExe} msg media previous
        bindsym F5 exec ${noctaliaExe} msg media next
        bindsym F6 exec ${noctaliaExe} msg media toggle

        bindsym XF86AudioRaiseVolume exec wpctl set-volume -l 1.2 @DEFAULT_AUDIO_SINK@ 5%+
        bindsym XF86AudioLowerVolume exec wpctl set-volume -l 1.2 @DEFAULT_AUDIO_SINK@ 5%-

        bindsym XF86MonBrightnessUp exec ${noctaliaExe} msg brightness-up
        bindsym XF86MonBrightnessDown exec ${noctaliaExe} msg brightness-down
        bindsym XF86KbdBrightnessUp exec ${noctaliaExe} msg keyboard-backlight-up
        bindsym XF86KbdBrightnessDown exec ${noctaliaExe} msg keyboard-backlight-down

        # Resize the focused tile, taking space from its siblings
        bindsym $mod+Ctrl+h resize shrink width 5 ppt
        bindsym $mod+Ctrl+l resize grow width 5 ppt
        bindsym $mod+Ctrl+j resize shrink height 5 ppt
        bindsym $mod+Ctrl+k resize grow height 5 ppt

        # Scroll wheel: focus windows, with Ctrl to cycle workspaces
        bindsym --whole-window $mod+button5 focus left
        bindsym --whole-window $mod+button4 focus right
        bindsym --whole-window $mod+Ctrl+button5 workspace next
        bindsym --whole-window $mod+Ctrl+button4 workspace prev

        # Three-finger touchpad swipe to cycle workspaces
        bindgesture swipe:3:right workspace prev
        bindgesture swipe:3:left workspace next

        # See: https://man.archlinux.org/man/sway.5#CRITERIA
        for_window [app_id="kitty"] move to workspace $ws1, workspace $ws1
        for_window [app_id="firefox"] move to workspace $ws2, workspace $ws2
        for_window [app_id="zapzap"] move to workspace $ws4, workspace $ws4
        for_window [app_id="thunderbird"] move to workspace $ws5, workspace $ws5
        for_window [app_id="obsidian"] move to workspace $ws6, workspace $ws6
        for_window [app_id="org.gnome.Papers"] move to workspace $ws7, workspace $ws7

        exec ${noctaliaExe}
        exec ${udiskieExe} --automount --notify --tray --appindicator --file-manager luciole
      '';
    };

  flake.modules.nixos.sway = {
    programs.sway.enable = true;
  };
}
