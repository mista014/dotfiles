{
  programs.mpv = {
    enable = true;
    config = {
      profile = "fast";
      vo = "gpu";
      hwdec = "vaapi";
    };
  };
}
