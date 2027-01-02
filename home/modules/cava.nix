{
  programs.cava = {
    enable = true;
    settings = {
      general = {
        framerate = 60;
        autosens = 1;
        bars = 0;
        bar_width = 2;
        bar_spacing = 0;
      };
      input = {
        method = "pipewire";
        source = "auto";
      };
      output = {
        method = "noncurses";
        channels = "stereo";
      };
      color = {
        gradient = 1;
        gradient_count = 6;
        gradient_color_1 = "'#313244'";
        gradient_color_2 = "'#45475a'";
        gradient_color_3 = "'#585b70'";
        gradient_color_4 = "'#6c7086'";
        gradient_color_5 = "'#7f849c'";
        gradient_color_6 = "'#9399b2'";
      };
      smoothing = {
        monstercat = 1;
        noise_reduction = 75;
      };
    };
  };
}
