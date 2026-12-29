{ pkgs, lib, ... }:

{
  programs.helix = {
    enable = true;
    settings = {
      theme = "catppuccin_mocha";
      editor = {
        line-number = "relative";
        cursorline = true;
        bufferline = "always";
        color-modes = true;
        popup-border = "all";
        end-of-line-diagnostics = "hint";
        clipboard-provider = "wayland";
        statusline = {
          left = [
            "mode"
            "spinner"
            "file-name"
            "read-only-indicator"
            "file-modification-indicator"
            "version-control"
          ];
          right = [
            "diagnostics"
            "selections"
            "position"
            "position-percentage"
            "file-type"
          ];
          mode = {
            normal = "NORMAL";
            insert = "INSERT";
            select = "SELECT";
          };
        };
        cursor-shape = {
          insert = "bar";
          normal = "block";
          select = "underline";
        };
        auto-save = {
          focus-lost = true;
        };
        indent-guides = {
          render = true;
          character = "│";
          skip-levels = 1;
        };
        soft-wrap = {
          enable = true;
          max-wrap = 25;
        };
        inline-diagnostics = {
          cursor-line = "hint";
        };
      };
    };
    extraPackages = with pkgs; [
      nixd
      nixfmt
    ];
    languages = {
      language = [
        {
          name = "nix";
          auto-format = true;
          formatter.command = lib.getExe pkgs.nixfmt;
        }
      ];
    };
  };
}
