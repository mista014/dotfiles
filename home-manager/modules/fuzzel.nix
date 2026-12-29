{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "IosevkaTerm Nerd Font:size=14";
        use-bold = true;
        placeholder = "Search...";
        icon-theme = "Papirus-Dark";
        match-counter = "yes";
        filter-desktop = "yes";
        lines = 10;
        horizontal-pad = 8;
        vertical-pad = 8;
        inner-pad = 8;
        exit-on-keyboard-focus-loss = false;
      };
      colors = {
        background = "1e1e2eff";
        text = "cdd6f4ff";
        message = "cdd6f4ff";
        prompt = "89b4faff";
        placeholder = "6c7086ff";
        input = "cdd6f4ff";
        match = "a6e3a1ff";
        selection = "313244ff";
        selection-text = "cdd6f4ff";
        selection-match = "a6e3a1ff";
        counter = "a6e3a1ff";
        border = "89b4faff";
      };
      border = {
        width = 2;
        radius = 0;
        selection-radius = 0;
      };
    };
  };
}
