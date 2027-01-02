{
  services.mako = {
    enable = true;
    settings = {
      max-history = 5;
      on-button-left = "invoke-default-action";
      on-button-middle = "dismiss-all";
      on-button-right = "dismiss";
      on-touch = "dismiss";
      font = "IosevkaTerm Nerd Font 14";
      background-color = "#1e1e2e";
      text-color = "#cdd6f4";
      width = 300;
      height = 150;
      padding = 8;
      border-size = 2;
      border-color = "#89b4fa";
      border-radius = 0;
      progress-color = "over #313244";
      icons = true;
      max-icon-size = 64;
      default-timeout = 10000;
    };
    extraConfig = ''
      [urgency=low]
      border-color=#6c7086
      default-timeout=5000
      [urgency=critical]
      border-color=#f38ba8
      default-timeout=0
    '';
  };
}
