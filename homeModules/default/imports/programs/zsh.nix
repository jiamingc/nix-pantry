{ config, ... }:
{
  programs.zsh = {
    defaultKeymap = "emacs";
    initContent = ''
      function precmd {
        print -Pn "\e]0;%~ - zsh\e\\"
      }

      function preexec {
        print -Pn "\e]0;''${(q)1}\e\\"
      }

      function osc7-pwd() {
        emulate -L zsh # also sets localoptions for us
        setopt extendedglob
        local LC_ALL=C
        printf '\e]7;file://%s%s\e\' $HOST ''${PWD//(#m)([^@-Za-z&-;_~])/%''${(l:2::0:)$(([##16]#MATCH))}}
      }

      function chpwd-osc7-pwd() {
          (( ZSH_SUBSHELL )) || osc7-pwd
      }

      autoload -Uz add-zsh-hook
      add-zsh-hook -Uz chpwd chpwd-osc7-pwd

      autoload -Uz edit-command-line
      zle -N edit-command-line
      bindkey "^X^E" edit-command-line
    '';
    setOptions = [
      "RM_STAR_SILENT"
    ];
  };
}
