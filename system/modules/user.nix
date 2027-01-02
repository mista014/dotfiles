{ user, ... }:

{
  users.users.${user} = {
    isNormalUser = true;
    extraGroups = [
      "wheel"
      "networkmanager"
    ];
  };
  environment.pathsToLink = [ "/share/zsh" ];
}
