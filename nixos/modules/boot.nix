{ pkgs, ... }:

{
  boot = {
    kernelPackages = pkgs.linuxPackages_zen;
    loader = {
      efi.canTouchEfiVariables = true;
      limine = {
        enable = true;
        maxGenerations = 5;
        style = {
          wallpapers = [ ];
        };
      };
    };
  };
  console = {
    earlySetup = true;
    font = "ter-v16b";
    packages = [ pkgs.terminus_font ];
    keyMap = "us";
  };
}
