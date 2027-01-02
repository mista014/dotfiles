{ pkgs, ... }:

{
  console = {
    earlySetup = true;
    font = "ter-v16b";
    packages = [ pkgs.terminus_font ];
    keyMap = "us";
  };
}
