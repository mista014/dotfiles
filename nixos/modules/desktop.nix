{
  hardware.graphics.enable = true;
  services = {
    upower.enable = true;
    tlp.enable = true;
    gvfs.enable = true;
    tumbler.enable = true;
  };
  security = {
    polkit.enable = true;
    pam.services.swaylock = { };
  };
  programs.dconf.enable = true;
}
