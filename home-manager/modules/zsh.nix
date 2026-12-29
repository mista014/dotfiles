{ config, ... }:

{
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    defaultKeymap = "emacs";
    autocd = true;
    history = {
      size = 100000;
      save = 100000;
      path = "${config.home.homeDirectory}/.histfile";
      ignoreAllDups = true;
      ignoreSpace = true;
      share = true;
    };
    setOptions = [
      "CORRECT"
    ];
    shellAliases = {
      h = "hx";
    };
    initContent = ''
      PROMPT="%F{green}%n%f@%F{green}%m%f %F{blue}%~%f %(?..%F{red}%?%f )%# "
      zstyle ':completion:*' menu select
      zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
      zstyle ':completion:*' completer _expand _complete _ignored
    '';
  };
}
