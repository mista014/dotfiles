{ state, ... }:

{
  imports = [
    ./modules
    ./hardware-configuration.nix
  ];

  system.stateVersion = state;
}
