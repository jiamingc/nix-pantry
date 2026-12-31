{ inputs }:
{
  pkgs,
  ...
}:
{
  programs = {
    git.enable = true;
    bat.enable = true;
    btop.enable = true;
    fd.enable = true;
    fzf.enable = true;
    jq.enable = true;
    ssh.enable = true;
    zsh.enable = true;
    bash.enable = true;
    starship.enable = true;
  };

  home.packages = with pkgs; [
    file
    usbutils
    usbeehive
    ldns
    p7zip
  ];

  home.shellAliases = {
    # Default flags
    "du" = "du -h";
    "rm" = "rm -I";
    "cp" = "cp -i";
    "mv" = "mv -i";
    "ln" = "ln -i";
    "df" = "df -h";
    "ls" = "ls --color=auto -h";

    # Quick commands
    "ll" = "ls -l";
    "jql" = "jq -C | less";
    "sc" = "systemctl";
    "scu" = "systemctl --user";

    # Directories
    "~" = "cd ~";
    ".." = "cd ..";
    "..." = "cd ../..";
    "...." = "cd ../../..";
    "....." = "cd ../../../..";
  };
}
