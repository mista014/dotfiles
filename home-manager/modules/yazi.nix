{ pkgs, ... }:

{
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      mgr = {
        show_hidden = true;
      };
      opener = {
        play = [
          {
            run = "mpv %s";
            orphan = true;
            for = "unix";
          }
        ];
        edit = [
          {
            run = "$EDITOR %s";
            block = true;
            for = "unix";
          }
        ];
        open = [
          {
            run = "xdg-open %s1";
            desc = "open";
          }
        ];
      };
    };
    theme = {
      indicator = {
        padding = {
          open = "█";
          close = "█";
        };
      };
      tabs = {
        sep_inner = {
          open = "";
          close = "";
        };
        sep_outer = {
          open = "";
          close = "";
        };
      };
      status = {
        sep_left = {
          open = "█";
          close = "█";
        };
        sep_right = {
          open = "█";
          close = "█";
        };
      };
    };
    keymap = {
      mgr = {
        prepend_keymap = [
          {
            on = "M";
            run = "plugin mount";
            desc = "Mount disks";
          }
          {
            on = [
              "g"
              "i"
            ];
            run = "plugin lazygit";
            desc = "Open lazygit";
          }
        ];
      };
    };
    plugins = {
      mount = {
        package = pkgs.yaziPlugins.mount;
      };
      lazygit = {
        package = pkgs.yaziPlugins.lazygit;
      };
    };
  };
}
