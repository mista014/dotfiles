{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 30;
        modules-left = [
          "custom/launcher"
          "sway/workspaces"
          "sway/mode"
          "idle_inhibitor"
          "mpris"
        ];
        modules-center = [
          "clock"
        ];
        modules-right = [
          "wireplumber"
          "battery"
          "network"
          "sway/language"
          "tray"
        ];
        margin-top = 6;
        margin-left = 6;
        margin-right = 6;
        spacing = 18;
        fixed-center = true;
        "custom/launcher" = {
          format = " NixOS";
          tooltip = false;
          on-click = "pkill -x fuzzel || fuzzel";
        };
        "sway/workspaces" = {
          format = "{index}";
        };
        "sway/mode" = {
          format = "{}";
        };
        "idle_inhibitor" = {
          format = "{icon}";
          format-icons = {
            activated = "󰈈";
            deactivated = "󰈉";
          };
        };
        "mpris" = {
          format = "󰝚 Playing";
          format-paused = "󰏤 Paused";
        };
        "wireplumber" = {
          format = "󰕾 {volume}";
          format-muted = "󰝟 {volume}";
          on-click = "foot -e wiremix";
          on-click-right = "wpctl set-mute @DEFAULT_SINK@ toggle";
          scroll-step = 5;
        };
        "battery" = {
          interval = 60;
          format = "{icon} {capacity}";
          format-icons = {
            default = "";
            charging = "󱐋";
          };
          states = {
            warning = 30;
            critical = 15;
          };
        };
        "network" = {
          interval = 60;
          format-wifi = "󰖩 {essid}";
          format-ethernet = "󰈀 {ifname}";
          format-disconnected = "󰖪 Offline";
          format-disabled = "󰀝 Disabled";
          tooltip-format-wifi = "󰖩 {essid} ({signalStrength}%)";
          tooltip-format-ethernet = "󰈀 {ifname}";
          tooltip-format-disconnected = "󰖪 Offline";
          tooltip-format-disabled = "󰀝 Disabled";
          on-click = "foot -e nmtui";
        };
        "clock" = {
          interval = 60;
          format = "{:%H:%M}";
          format-alt = "{:%a %d %b}";
          tooltip = false;
        };
        "sway/language" = {
          format = "{short}";
          tooltip-format = "{long}";
          on-click = "swaymsg input type:keyboard xkb_switch_layout next";
        };
        "tray" = {
          icon-size = 18;
          spacing = 4;
        };
      };
    };
    style = ''
      @define-color bg #11111b;
      @define-color bga #313244;
      @define-color fg #cdd6f4;
      @define-color blue #89b4fa;
      @define-color cyan #94e2d5;
      @define-color green #a6e3a1;
      @define-color yellow #f9e2af;
      @define-color orange #fab387;
      @define-color red #f38ba8;
      @define-color purple #cba6f7;
      @define-color magenta #f5c2e7;
      @define-color gray #6c7086;

      * {
        all: unset;
        font-family: "IosevkaTerm Nerd Font Propo", monospace;
        font-size: 18px;
      }
      window#waybar {
        background: @bg;
        color: @fg;
      }
      .modules-left,
      .modules-right {
        margin: 0 8px;
      }
      #custom-launcher {
        color: @blue;
      }
      #workspaces button {
        border-top: 2px solid @bg;
        border-bottom: 2px solid @bg;
        color: @fg;
        padding: 0px 8px;
      }
      #workspaces button.focused {
        border-bottom: 2px solid @blue;
        color: @blue;
      }
      #workspaces button.urgent {
        color: @red;
      }
      #idle_inhibitor.activated {
        color: @green;
      }
      #idle_inhibitor.deactivated {
        color: @gray;
      }
      #mpris {
        color: @purple;
      }
      #mpris.paused {
        color: @orange;
      }
      #wireplumber.muted {
        color: @red;
      }
      #network.disconnected {
        color: @gray;
      }
      #network.disabled {
        color: @red;
      }
      #battery.charging {
        color: @green;
      }
      #battery.warning:not(.charging) {
        color: @yellow;
      }
      #battery.critical:not(.charging) {
        color: @red;
      }
      tooltip {
        border: 1px solid rgba(49, 50, 68, 0.9);
        background: rgba(17, 17, 27, 0.9);
      }
      tooltip label {
        color: @fg;
        padding: 8px;
      }
      menu {
        background: @bg;
        color: @fg;
      }
      menuitem {
        padding: 8px;
      }               
      menuitem:hover {
        background: @bga;
      }
    '';
  };
}
