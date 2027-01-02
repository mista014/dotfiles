{
  programs.dconf = {
    enable = true;
    profiles = {
      user.databases = [
        {
          settings = {
            "org/gtk/settings/file-chooser" = {
              sort-order = "ascending";
              sort-column = "name";
              sort-directories-first = true;
            };
            "org/gtk/gtk4/settings/file-chooser" = {
              sort-order = "ascending";
              sort-column = "name";
              sort-directories-first = true;
            };
          };
        }
      ];
    };
  };
}
