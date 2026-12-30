{ pkgs, ... }:

{
  home.packages = with pkgs; [
    # GUI
    thunar
    telegram-desktop
    qbittorrent
    nicotine-plus
    pineconemc
    steam-run-free

    # CLI
    android-tools
    brightnessctl
    wl-clipboard
    grim
    slurp
    libnotify
    wiremix
    ncdu

    # Fonts
    roboto
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.iosevka-term
  ];
}
