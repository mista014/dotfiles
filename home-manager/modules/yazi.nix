{ pkgs, ... }:

let
  yazi-flavors = pkgs.fetchFromGitHub {
    owner = "yazi-rs";
    repo = "flavors";
    rev = "main";
    hash = "sha256-9DePBspU+Kj/7zmPYXOQ1VmkuDp+uRsMbYExO/9Isio=";
  };
in
{
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
    settings = {
      mgr = {
        show_hidden = true;
      };
    };
    flavors = {
      catppuccin-mocha = "${yazi-flavors}/catppuccin-mocha.yazi";
    };
    theme = {
      flavor = {
        dark = "catppuccin-mocha";
      };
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
  };
}
