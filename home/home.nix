{ user, state, ... }:

{
  imports = [
    ./modules
    ./packages.nix
  ];

  home = {
    username = user;
    homeDirectory = "/home/${user}";
    stateVersion = state;
    sessionVariables = {
      EDITOR = "hx";
      TERMINAL = "foot";
      QT_QPA_PLATFORM = "wayland;xcb";
      QT_WAYLAND_DISABLE_WINDOWDECORATIONS = "1";
    };
  };
  programs.bash.enable = true;
  xdg = {
    enable = true;
    userDirs = {
      enable = true;
      createDirectories = true;
    };
    mimeApps = {
      enable = true;
      defaultApplications = {
        "inode/directory" = "thunar.desktop";
        "image/png" = "imv-dir.desktop";
        "image/jpeg" = "imv-dir.desktop";
        "image/webp" = "imv-dir.desktop";
        "image/gif" = "imv-dir.desktop";
        "video/mp4" = "mpv.desktop";
        "video/webm" = "mpv.desktop";
        "application/pdf" = "org.pwmt.zathura.desktop";
      };
    };
  };
}
