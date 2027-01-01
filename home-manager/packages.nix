{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # GUI
    thunar
    telegram-desktop
    qbittorrent
    nicotine-plus
    localsend
    vesktop

    # CLI
    android-tools
    imagemagick
    fastfetch
    brightnessctl
    wl-clipboard
    grim
    slurp
    libnotify
    wiremix
    ncdu
    steam-run-free

    # Fonts
    roboto
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.iosevka-term
  ];
}
