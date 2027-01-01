{ config, pkgs, ... }:

{
  gtk = {
    enable = true;
    colorScheme = "dark";
    gtk4.theme = config.gtk.theme;
    theme = {
      name = "catppuccin-mocha-blue-standard";
      package = pkgs.catppuccin-gtk.override {
        variant = "mocha";
      };
    };
    iconTheme = {
      name = "Papirus-Dark";
      package = pkgs.papirus-icon-theme;
    };
    font = {
      name = "Roboto";
      size = 12;
    };
  };
  qt = {
    enable = true;
    platformTheme.name = "gtk3";
  };
  home.pointerCursor = {
    enable = true;
    name = "Bibata-Modern-Classic";
    package = pkgs.bibata-cursors;
    size = 24;
    gtk.enable = true;
    x11.enable = true;
    sway.enable = true;
  };
  fonts.fontconfig = {
    enable = true;
    antialiasing = true;
    hinting = "slight";
    subpixelRendering = "rgb";
    defaultFonts = {
      serif = [ "Noto Serif" ];
      sansSerif = [ "Roboto" ];
      monospace = [ "IosevkaTerm Nerd Font" ];
      emoji = [ "Noto Color Emoji" ];
    };
  };
}
