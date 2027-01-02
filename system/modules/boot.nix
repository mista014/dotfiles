{ pkgs, ... }:

{
  boot = {
    kernelPackages = pkgs.linuxPackages_zen;
    loader = {
      limine = {
        enable = true;
        maxGenerations = 5;
        style = {
          wallpapers = [ ];
        };
      };
      efi.canTouchEfiVariables = true;
    };
  };
}
