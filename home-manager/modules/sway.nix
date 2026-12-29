{ pkgs, ... }:

{
  wayland.windowManager.sway = {
    enable = true;
    systemd.enable = true;
    config = rec {
      modifier = "Mod4";
      left = "h";
      down = "j";
      up = "k";
      right = "l";
      terminal = "foot";
      menu = "fuzzel";
      defaultWorkspace = "workspace number 1";
      bindkeysToCode = true;
      output = {
        "*" = {
          bg = "${../wallpaper.png} fill";
        };
      };
      input = {
        "type:touchpad" = {
          dwt = "enabled";
          tap = "enabled";
          natural_scroll = "enabled";
          middle_emulation = "enabled";
        };
        "type:keyboard" = {
          xkb_layout = "us,ru";
          xkb_options = "grp:alt_shift_toggle";
          repeat_delay = "200";
          repeat_rate = "35";
        };
        "type:pointer" = {
          accel_profile = "flat";
          pointer_accel = "0";
        };
      };
      keybindings = {
        "${modifier}+Return" = "exec ${terminal}";
        "${modifier}+q" = "kill";
        "${modifier}+d" = "exec ${menu}";
        "${modifier}+Shift+c" = "reload";
        "${modifier}+Shift+e" =
          "exec swaynag -t warning -m 'You pressed the exit shortcut. Do you really want to exit sway? This will end your Wayland session.' -B 'Yes, exit sway' 'swaymsg exit'";
        "${modifier}+${left}" = "focus left";
        "${modifier}+${down}" = "focus down";
        "${modifier}+${up}" = "focus up";
        "${modifier}+${right}" = "focus right";
        "${modifier}+Left" = "focus left";
        "${modifier}+Down" = "focus down";
        "${modifier}+Up" = "focus up";
        "${modifier}+Right" = "focus right";
        "${modifier}+Shift+${left}" = "move left";
        "${modifier}+Shift+${down}" = "move down";
        "${modifier}+Shift+${up}" = "move up";
        "${modifier}+Shift+${right}" = "move right";
        "${modifier}+Shift+Left" = "move left";
        "${modifier}+Shift+Down" = "move down";
        "${modifier}+Shift+Up" = "move up";
        "${modifier}+Shift+Right" = "move right";
        "${modifier}+1" = "workspace number 1";
        "${modifier}+2" = "workspace number 2";
        "${modifier}+3" = "workspace number 3";
        "${modifier}+4" = "workspace number 4";
        "${modifier}+5" = "workspace number 5";
        "${modifier}+6" = "workspace number 6";
        "${modifier}+7" = "workspace number 7";
        "${modifier}+8" = "workspace number 8";
        "${modifier}+9" = "workspace number 9";
        "${modifier}+0" = "workspace number 10";
        "${modifier}+Shift+1" = "move container to workspace number 1";
        "${modifier}+Shift+2" = "move container to workspace number 2";
        "${modifier}+Shift+3" = "move container to workspace number 3";
        "${modifier}+Shift+4" = "move container to workspace number 4";
        "${modifier}+Shift+5" = "move container to workspace number 5";
        "${modifier}+Shift+6" = "move container to workspace number 6";
        "${modifier}+Shift+7" = "move container to workspace number 7";
        "${modifier}+Shift+8" = "move container to workspace number 8";
        "${modifier}+Shift+9" = "move container to workspace number 9";
        "${modifier}+Shift+0" = "move container to workspace number 10";
        "${modifier}+b" = "splith";
        "${modifier}+v" = "splitv";
        "${modifier}+s" = "layout stacking";
        "${modifier}+w" = "layout tabbed";
        "${modifier}+e" = "layout toggle split";
        "${modifier}+f" = "fullscreen";
        "${modifier}+Shift+space" = "floating toggle";
        "${modifier}+space" = "focus mode_toggle";
        "${modifier}+a" = "focus parent";
        "${modifier}+Shift+minus" = "move scratchpad";
        "${modifier}+minus" = "scratchpad show";
        "${modifier}+r" = "mode resize";
        "--locked XF86AudioMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle";
        "--locked XF86AudioLowerVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-";
        "--locked XF86AudioRaiseVolume" = "exec wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+ -l 1.0";
        "--locked XF86AudioMicMute" = "exec wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle";
        "--locked XF86AudioPlay" = "exec playerctl play-pause";
        "--locked XF86AudioPause" = "exec playerctl play-pause";
        "--locked XF86AudioPrev" = "exec playerctl previous";
        "--locked XF86AudioNext" = "exec playerctl next";
        "--locked XF86AudioStop" = "exec playerctl stop";
        "--locked XF86MonBrightnessDown" = "exec brightnessctl set 5%-";
        "--locked XF86MonBrightnessUp" = "exec brightnessctl set 5%+";
        "Print" = "exec grim && notify-send Screenshot Saved";
        "Shift+Print" = "exec grim -g \"$(slurp -d)\" && notify-send Screenshot Saved";
        "Alt+Print" = "exec grim -g \"$(slurp -d)\" - | wl-copy && notify-send Screenshot Copied";
        "${modifier}+Escape" = "exec loginctl lock-session";
      };
      modes = {
        resize = {
          "${left}" = "resize shrink width 10px";
          "${down}" = "resize grow height 10px";
          "${up}" = "resize shrink height 10px";
          "${right}" = "resize grow width 10px";
          "Left" = "resize shrink width 10px";
          "Down" = "resize grow height 10px";
          "Up" = "resize shrink height 10px";
          "Right" = "resize grow width 10px";
          "Return" = "mode default";
          "Escape" = "mode default";
        };
      };
      fonts = {
        names = [ "IosevkaTerm Nerd Font" ];
        size = 10.0;
        style = "Regular";
      };
      window = {
        border = 2;
        titlebar = false;
        commands = [
          {
            criteria = {
              app_id = ".*";
            };
            command = "inhibit_idle fullscreen";
          }
        ];
      };
      floating = {
        border = 2;
        titlebar = false;
      };
      gaps = {
        inner = 4;
        outer = 2;
      };
      colors = {
        focused = {
          border = "#45475a"; # Surface 1
          background = "#1e1e2e"; # Base
          text = "#cdd6f4"; # Text
          indicator = "#f5e0dc"; # Rosewater
          childBorder = "#89b4fa"; # Blue
        };
        focusedInactive = {
          border = "#585b70"; # Surface 2
          background = "#313244"; # Surface 0
          text = "#cdd6f4"; # Text
          indicator = "#f5e0dc"; # Rosewater
          childBorder = "#313244"; # Surface 0
        };
        unfocused = {
          border = "#313244"; # Surface 0
          background = "#181825"; # Mantle
          text = "#cdd6f4"; # Text
          indicator = "#f5e0dc"; # Rosewater
          childBorder = "#181825"; # Mantle
        };
        urgent = {
          border = "#eba0ac"; # Maroon
          background = "#f38ba8"; # Red
          text = "#11111b"; # Crust
          indicator = "#6c7086"; # Overlay 0
          childBorder = "#f38ba8"; # Red
        };
        placeholder = {
          border = "#585b70"; # Surface 2
          background = "#313244"; # Surface 0
          text = "#cdd6f4"; # Text
          indicator = "#f5e0dc"; # Rosewater
          childBorder = "#313244"; # Surface 0
        };
      };
      bars = [
        { command = "waybar"; }
      ];
    };
  };
  services.swayidle = {
    enable = true;
    timeouts = [
      {
        timeout = 300;
        command = "${pkgs.swaylock}/bin/swaylock -f";
      }
      {
        timeout = 600;
        command = "${pkgs.sway}/bin/swaymsg 'output * power off'";
        resumeCommand = "${pkgs.sway}/bin/swaymsg 'output * power on'";
      }
      {
        timeout = 900;
        command = "${pkgs.systemd}/bin/systemctl suspend";
      }
    ];
    events = {
      "before-sleep" = "${pkgs.swaylock}/bin/swaylock -f";
      "lock" = "${pkgs.swaylock}/bin/swaylock -f";
    };
  };
  programs.swaylock = {
    enable = true;
    settings = {
      ignore-empty-password = true;
      show-failed-attempts = true;
      show-keyboard-layout = true;
      indicator-caps-lock = true;
      indicator-idle-visible = false;
      indicator-radius = 80;
      indicator-thickness = 10;
      font = "IosevkaTerm Nerd Font";
      font-size = 18;
      color = "11111b"; # Crust
      key-hl-color = "89b4fa"; # Blue
      bs-hl-color = "f9e2af"; # Yellow
      caps-lock-key-hl-color = "89b4fa"; # Blue
      caps-lock-bs-hl-color = "f9e2af"; # Yellow
      separator-color = "00000000";
      line-color = "1e1e2e"; # Base
      ring-color = "1e1e2e"; # Base
      inside-color = "181825"; # Mantle
      text-color = "cdd6f4"; # Text
      line-clear-color = "f9e2af"; # Yellow
      ring-clear-color = "f9e2af"; # Yellow
      inside-clear-color = "181825"; # Mantle
      text-clear-color = "f9e2af"; # Yellow
      line-ver-color = "a6e3a1"; # Green
      ring-ver-color = "a6e3a1"; # Green
      inside-ver-color = "181825"; # Mantle
      text-ver-color = "a6e3a1"; # Green
      line-wrong-color = "f38ba8"; # Red
      ring-wrong-color = "f38ba8"; # Red
      inside-wrong-color = "181825"; # Mantle
      text-wrong-color = "f38ba8"; # Red
      line-caps-lock-color = "1e1e2e"; # Base
      ring-caps-lock-color = "1e1e2e"; # Base
      inside-caps-lock-color = "181825"; # Mantle
      text-caps-lock-color = "cdd6f4"; # Text
      layout-bg-color = "1e1e2e"; # Base
      layout-border-color = "1e1e2e"; # Base
      layout-text-color = "cdd6f4"; # Text
    };
  };
  services = {
    playerctld.enable = true;
    polkit-gnome.enable = true;
  };
}
