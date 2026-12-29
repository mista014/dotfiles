{
  programs.firefox = {
    enable = true;
    languagePacks = [
      "en-US"
    ];
    profiles.default = {
      id = 0;
      isDefault = true;
      search = {
        force = true;
        default = "ddg";
        privateDefault = "ddg";
      };
      bookmarks = {
        force = true;
        settings = [
          {
            name = "Bookmarks Toolbar";
            toolbar = true;
            bookmarks = [
              {
                name = "NixOS Search";
                url = "https://search.nixos.org/packages";
              }
              {
                name = "GitHub";
                url = "https://github.com";
              }
              {
                name = "RuTracker";
                url = "https://rutracker.org";
              }
            ];
          }
        ];
      };
    };
    policies = {
      DisableTelemetry = true;
      AIControls = {
        Default = {
          Value = "blocked";
          Locked = true;
        };
      };
      ExtensionSettings = {
        "uBlock0@raymondhill.net" = {
          default_area = "menupanel";
          install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
          installation_mode = "force_installed";
          private_browsing = true;
        };
      };
    };
  };
}
